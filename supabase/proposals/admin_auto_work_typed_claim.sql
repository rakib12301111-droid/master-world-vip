-- MASTER WORLD VIP — type-scoped Admin Auto Work claim.
-- Apply only after the existing Admin Auto Work control-plane and concurrency migrations.
-- This migration is source-only until separately reviewed, backed up, and Owner-approved.

-- Disable the legacy unscoped claim signature so it cannot bypass per-module pre-claim checks.
create or replace function public.worker_claim_admin_auto_work_job()
returns setof public.admin_auto_work_jobs
language plpgsql security definer set search_path=''
as $$
begin
  raise exception 'Unscoped Admin Auto Work claim is disabled; use the typed claim RPC';
end;
$$;

revoke all on function public.worker_claim_admin_auto_work_job()
  from public,anon,authenticated,service_role;

-- The server must evaluate provider credentials and confirm a real handler BEFORE calling this RPC.
-- This RPC adds a second, database-enforced work_type boundary and retains atomic SKIP LOCKED claim.
create or replace function public.worker_claim_admin_auto_work_job(p_work_type text)
returns setof public.admin_auto_work_jobs
language plpgsql security definer set search_path=''
as $$
declare
  v_job uuid;
begin
  if p_work_type is null or not exists (
    select 1 from public.admin_auto_work_modules
    where work_type=p_work_type
  ) then
    raise exception 'Unsupported Admin Auto Work module';
  end if;

  select j.id into v_job
  from public.admin_auto_work_jobs j
  join public.admin_auto_work_modules m
    on m.work_type=j.work_type and m.enabled
  join public.admin_auto_work_providers p
    on p.id=m.provider_id and p.status='active'
  where j.work_type=p_work_type
    and j.status='queued'
    and j.available_at<=now()
    and j.attempts<j.max_attempts
    and (case when m.daily_cost_date<current_date then 0 else m.daily_cost_bdt end)<m.daily_budget_bdt
    and (j.budget_cap_bdt-j.actual_cost_bdt) <=
        (m.daily_budget_bdt-(case when m.daily_cost_date<current_date then 0 else m.daily_cost_bdt end))
    and j.actual_cost_bdt<j.budget_cap_bdt
    and not exists (
      select 1 from public.admin_auto_work_jobs running
      where running.work_type=j.work_type and running.status='running'
    )
  order by j.created_at
  for update of j skip locked
  limit 1;

  if v_job is null then return; end if;

  update public.admin_auto_work_jobs
  set status='running',attempts=attempts+1,locked_at=now(),updated_at=now()
  where id=v_job;

  return query select * from public.admin_auto_work_jobs where id=v_job;
end;
$$;

revoke all on function public.worker_claim_admin_auto_work_job(text)
  from public,anon,authenticated;
grant execute on function public.worker_claim_admin_auto_work_job(text) to service_role;
