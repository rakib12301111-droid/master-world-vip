-- Persistent, role-separated work queue foundation.
-- No production data is seeded and no wallet/payment ledger is credited by this migration.
create table if not exists public.role_task_queue (
  id uuid primary key default gen_random_uuid(),
  task_code text not null unique check (task_code ~ '^[A-Z0-9_-]{3,80}$'),
  title text not null check (length(btrim(title)) between 3 and 160),
  description text not null default '' check (length(description) <= 10000),
  eligible_role text not null check (eligible_role in ('OWNER','ADMIN','MEMBER')),
  required_skills text[] not null default '{}',
  status text not null default 'draft' check (status in ('draft','queued','claimed','submitted','approved','rejected','cancelled')),
  funding_status text not null default 'unfunded' check (funding_status in ('unfunded','verified')),
  reward_amount numeric(14,2) not null default 0 check (reward_amount >= 0),
  currency text not null default 'BDT' check (currency in ('BDT','USD')),
  assigned_user_id uuid references auth.users(id),
  claimed_at timestamptz,
  due_at timestamptz,
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ((status in ('claimed','submitted','approved','rejected')) = (assigned_user_id is not null) or status in ('draft','queued','cancelled')),
  check (funding_status = 'verified' or reward_amount = 0)
);
create index if not exists role_task_queue_role_status_idx
  on public.role_task_queue(eligible_role,status,created_at,id);
create index if not exists role_task_queue_assignee_idx
  on public.role_task_queue(assigned_user_id,status);

create table if not exists public.role_task_submissions (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null references public.role_task_queue(id),
  submitted_by uuid not null references auth.users(id),
  submitter_role text not null check (submitter_role in ('OWNER','ADMIN','MEMBER')),
  result_summary text not null check (length(btrim(result_summary)) between 3 and 5000),
  evidence jsonb not null default '{}'::jsonb check (jsonb_typeof(evidence)='object'),
  review_status text not null default 'pending' check (review_status in ('pending','approved','rejected')),
  reviewed_by uuid references auth.users(id),
  reviewed_at timestamptz,
  review_note text check (review_note is null or length(review_note)<=2000),
  created_at timestamptz not null default now(),
  unique(task_id)
);
create index if not exists role_task_submissions_user_idx
  on public.role_task_submissions(submitted_by,created_at desc);

-- This is an accrual evidence ledger, not a wallet and not a payment instruction.
-- Rows are permitted only for a verified-funded task after OWNER approval.
create table if not exists public.role_earnings_ledger (
  id uuid primary key default gen_random_uuid(),
  task_id uuid not null unique references public.role_task_queue(id),
  user_id uuid not null references auth.users(id),
  role_snapshot text not null check (role_snapshot in ('OWNER','ADMIN','MEMBER')),
  amount numeric(14,2) not null check (amount > 0),
  currency text not null check (currency in ('BDT','USD')),
  funding_verified boolean not null default false check (funding_verified),
  approval_verified boolean not null default false check (approval_verified),
  payout_status text not null default 'not_payable' check (payout_status in ('not_payable','eligible_unpaid','paid')),
  created_at timestamptz not null default now(),
  check (payout_status <> 'eligible_unpaid' or (funding_verified and approval_verified))
);
create index if not exists role_earnings_ledger_user_idx
  on public.role_earnings_ledger(user_id,created_at desc);

alter table public.role_task_queue enable row level security;
alter table public.role_task_queue force row level security;
alter table public.role_task_submissions enable row level security;
alter table public.role_task_submissions force row level security;
alter table public.role_earnings_ledger enable row level security;
alter table public.role_earnings_ledger force row level security;
revoke all on public.role_task_queue, public.role_task_submissions, public.role_earnings_ledger from public, anon, authenticated;
grant all on public.role_task_queue, public.role_task_submissions, public.role_earnings_ledger to service_role;

create or replace function mwvip_private.claim_role_task(
  p_user_id uuid,
  p_role text
) returns table(task_id uuid, task_code text, title text, description text, reward_amount numeric, currency text)
language plpgsql security definer
set search_path = pg_catalog, public, mwvip_private
as $claim$
declare chosen public.role_task_queue%rowtype;
begin
  if p_user_id is null or p_role not in ('OWNER','ADMIN','MEMBER') then
    raise exception 'Invalid worker identity or role';
  end if;
  if not exists(select 1 from public.user_roles where user_id=p_user_id and role=p_role) then
    raise exception 'Role mapping mismatch';
  end if;
  -- ADMIN execution requires a distinct OWNER-granted scope; read-only scope is insufficient.
  if p_role='ADMIN' and not exists(
    select 1 from public.admin_permission_scopes
    where admin_user_id=p_user_id and scope_code='work.execute'
  ) then
    raise exception 'ADMIN work.execute scope has not been granted by OWNER';
  end if;
  -- Claim only funded tasks. Zero-reward sandbox tasks are explicitly not earnings.
  select q.* into chosen
  from public.role_task_queue q
  where q.eligible_role=p_role and q.status='queued'
    and q.funding_status='verified' and q.reward_amount>0
    and q.assigned_user_id is null
  order by (
    select count(*) from public.role_task_queue active
    where active.assigned_user_id=p_user_id and active.status in ('claimed','submitted')
  ), q.created_at, q.id
  for update skip locked limit 1;
  if not found then return; end if;
  update public.role_task_queue
    set status='claimed', assigned_user_id=p_user_id, claimed_at=now(), updated_at=now()
    where id=chosen.id;
  return query select chosen.id,chosen.task_code,chosen.title,chosen.description,chosen.reward_amount,chosen.currency;
end;
$claim$;
revoke all on function mwvip_private.claim_role_task(uuid,text) from public,anon,authenticated;
grant execute on function mwvip_private.claim_role_task(uuid,text) to service_role;

comment on table public.role_task_queue is 'Persistent role-separated task queue. Only verified-funded paid tasks can be claimed; service_role only.';
comment on table public.role_task_submissions is 'Append-oriented task submission and OWNER review evidence; service_role only.';
comment on table public.role_earnings_ledger is 'Per-user accrual evidence only; never a wallet balance or payment. Requires verified funding and approval.';
