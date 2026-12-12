-- Server-side enforcement for task review and earnings accrual.
-- Source-only until separately approved. This migration is tested only on disposable PostgreSQL.
create schema if not exists mwvip_private;
revoke all on schema mwvip_private from public, anon, authenticated;
grant usage on schema mwvip_private to service_role;

-- work.execute is an OWNER-grantable execution permission, distinct from work.read.
alter table public.admin_permission_scopes
  drop constraint if exists admin_permission_scopes_scope_code_check;
alter table public.admin_permission_scopes
  add constraint admin_permission_scopes_scope_code_check check (scope_code in (
    'work.read','work.execute','work.queue.manage',
    'ads.read','ads.campaigns.manage','orders.read','orders.review',
    'subscriptions.read','wallet.read','integrations.read','international_income.read'
  ));

-- Keep the SQL RPC allowlist aligned with the scope constraint above.
create or replace function public.owner_manage_admin_permission_scope(
  p_admin_user_id uuid,
  p_scope_code text,
  p_enabled boolean
)
returns boolean
language plpgsql
security definer
set search_path = ''
as $owner$
declare target_role text;
begin
  if auth.uid() is null then
    raise exception 'A verified OWNER session is required';
  end if;
  if not exists (
    select 1 from public.user_roles
    where user_id = auth.uid() and role = 'OWNER'
  ) then
    raise exception 'Only OWNER can manage ADMIN permission scopes';
  end if;
  if p_admin_user_id is null or p_scope_code is null or p_enabled is null then
    raise exception 'Admin UUID, scope and enabled state are required';
  end if;
  if p_scope_code not in (
    'work.read','work.execute','work.queue.manage',
    'ads.read','ads.campaigns.manage','orders.read','orders.review',
    'subscriptions.read','wallet.read','integrations.read','international_income.read'
  ) then
    raise exception 'Scope is not in the approved ADMIN allowlist';
  end if;
  select role into target_role from public.user_roles where user_id=p_admin_user_id;
  if target_role is distinct from 'ADMIN' then
    raise exception 'Permission scopes can only be assigned to an existing ADMIN';
  end if;
  if p_enabled then
    insert into public.admin_permission_scopes(admin_user_id,scope_code,granted_by)
    values(p_admin_user_id,p_scope_code,auth.uid())
    on conflict(admin_user_id,scope_code) do update
      set granted_by=excluded.granted_by,created_at=now();
  else
    delete from public.admin_permission_scopes
      where admin_user_id=p_admin_user_id and scope_code=p_scope_code;
  end if;
  return p_enabled;
end;
$owner$;

-- Reassert the intended JWT-only RPC surface. PUBLIC and anon cannot invoke these
-- SECURITY DEFINER functions; authenticated calls are validated against auth.uid().
revoke all on function public.current_admin_permission_scopes() from public, anon;
revoke all on function public.owner_list_admin_permission_scopes() from public, anon;
revoke all on function public.owner_manage_admin_permission_scope(uuid,text,boolean) from public, anon;
revoke all on function public.set_designated_free_admin(uuid,bigint,uuid) from public, anon;
grant execute on function public.current_admin_permission_scopes() to authenticated;
grant execute on function public.owner_list_admin_permission_scopes() to authenticated;
grant execute on function public.owner_manage_admin_permission_scope(uuid,text,boolean) to authenticated;
grant execute on function public.set_designated_free_admin(uuid,bigint,uuid) to authenticated;

create or replace function mwvip_private.guard_role_task_submission()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare q record;
begin
  if tg_op = 'INSERT' then
    if new.review_status <> 'pending' or new.reviewed_by is not null or new.reviewed_at is not null then
      raise exception 'A new task submission must enter pending review';
    end if;
    select id,status,assigned_user_id,eligible_role
      into q from public.role_task_queue where id=new.task_id for update;
    if not found or q.status <> 'claimed' or q.assigned_user_id <> new.submitted_by
       or q.eligible_role <> new.submitter_role then
      raise exception 'Submission must match the currently assigned task and role';
    end if;
    if not exists(select 1 from public.user_roles r
      where r.user_id=new.submitted_by and r.role=new.submitter_role) then
      raise exception 'Submitter role mapping is invalid';
    end if;
    return new;
  end if;

  if tg_op = 'UPDATE' then
    if new.id is distinct from old.id
       or new.task_id is distinct from old.task_id
       or new.submitted_by is distinct from old.submitted_by
       or new.submitter_role is distinct from old.submitter_role
       or new.result_summary is distinct from old.result_summary
       or new.evidence is distinct from old.evidence
       or new.created_at is distinct from old.created_at
       or old.review_status <> 'pending'
       or new.review_status not in ('approved','rejected')
       or new.reviewed_by is null or new.reviewed_at is null then
      raise exception 'Submission evidence is immutable and review is a one-time transition';
    end if;
    if not exists(select 1 from public.user_roles r
      where r.user_id=new.reviewed_by and r.role='OWNER') then
      raise exception 'Only a mapped OWNER may review a task submission';
    end if;
    return new;
  end if;

  raise exception 'Task submissions cannot be deleted';
end;
$$;
revoke all on function mwvip_private.guard_role_task_submission() from public,anon,authenticated,service_role;

create or replace function mwvip_private.sync_task_status_from_submission()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if tg_op='INSERT' then
    update public.role_task_queue
      set status='submitted', updated_at=now()
      where id=new.task_id and status='claimed' and assigned_user_id=new.submitted_by;
    if not found then raise exception 'Task state changed before submission'; end if;
    return new;
  end if;
  update public.role_task_queue
    set status=case when new.review_status='approved' then 'approved' else 'rejected' end,
        updated_at=now()
    where id=new.task_id and status='submitted' and assigned_user_id=new.submitted_by;
  if not found then raise exception 'Task state changed before OWNER review'; end if;
  return new;
end;
$$;
revoke all on function mwvip_private.sync_task_status_from_submission() from public,anon,authenticated,service_role;

drop trigger if exists role_task_submission_guard on public.role_task_submissions;
create trigger role_task_submission_guard
before insert or update or delete on public.role_task_submissions
for each row execute function mwvip_private.guard_role_task_submission();

drop trigger if exists role_task_submission_sync on public.role_task_submissions;
create trigger role_task_submission_sync
after insert or update of review_status on public.role_task_submissions
for each row execute function mwvip_private.sync_task_status_from_submission();

create or replace function mwvip_private.guard_role_earnings_ledger()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare q record; s record;
begin
  if tg_op <> 'INSERT' then
    raise exception 'Earnings ledger is append-only; updates and deletes are prohibited';
  end if;

  select id,status,funding_status,reward_amount,currency,assigned_user_id,eligible_role
    into q from public.role_task_queue where id=new.task_id;
  if not found or q.status <> 'approved' or q.funding_status <> 'verified'
     or q.reward_amount <= 0 or q.assigned_user_id <> new.user_id
     or q.eligible_role <> new.role_snapshot
     or q.reward_amount <> new.amount or q.currency <> new.currency then
    raise exception 'Earnings must exactly match an OWNER-approved, funded task assignment';
  end if;

  select submitted_by,submitter_role,review_status,reviewed_by,reviewed_at
    into s from public.role_task_submissions where task_id=new.task_id;
  if not found or s.submitted_by <> new.user_id or s.submitter_role <> new.role_snapshot
     or s.review_status <> 'approved' or s.reviewed_by is null or s.reviewed_at is null
     or not exists(select 1 from public.user_roles r where r.user_id=s.reviewed_by and r.role='OWNER') then
    raise exception 'Earnings require a matching submission approved by a mapped OWNER';
  end if;

  if new.payout_status <> 'eligible_unpaid' then
    raise exception 'Only verified eligible-unpaid accrual evidence may be posted';
  end if;
  new.funding_verified := true;
  new.approval_verified := true;
  return new;
end;
$$;
revoke all on function mwvip_private.guard_role_earnings_ledger() from public,anon,authenticated,service_role;

drop trigger if exists role_earnings_ledger_guard on public.role_earnings_ledger;
create trigger role_earnings_ledger_guard
before insert or update or delete on public.role_earnings_ledger
for each row execute function mwvip_private.guard_role_earnings_ledger();

comment on function mwvip_private.guard_role_earnings_ledger() is
  'Rejects forged, unfunded, unapproved, mismatched or mutable earnings ledger entries; no wallet or payout side effects.';
