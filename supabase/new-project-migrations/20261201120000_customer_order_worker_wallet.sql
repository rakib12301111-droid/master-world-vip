-- MASTER WORLD VIP: customer orders, payment evidence, worker queue and financial ledgers
-- Source migration only. Apply to disposable PostgreSQL for validation first.
-- Production target: arjgfuerunsxkonfkord. Never target the legacy project.
-- All operational writes are server-owned; browser roles receive no table privileges.

create schema if not exists mwvip_private;
revoke all on schema mwvip_private from public, anon, authenticated;
grant usage on schema mwvip_private to service_role;

create table if not exists public.customer_orders (
  id uuid primary key default gen_random_uuid(),
  order_code text not null unique,
  customer_request_id uuid unique,
  customer_user_id uuid references auth.users(id) on delete set null,
  customer_email text,
  customer_display_name text,
  work_type text not null check (length(btrim(work_type)) between 2 and 120),
  work_class text check (work_class is null or work_class in ('STANDARD_BDT','HIGH_VOLUME_USD')),
  description text not null check (length(btrim(description)) between 10 and 12000),
  currency text check (currency is null or currency in ('BDT','USD')),
  customer_amount numeric(20,4) check (customer_amount is null or customer_amount > 0),
  status text not null default 'submitted'
    check (status in ('submitted','awaiting_payment','payment_review','funded','queued','assigned','in_progress','submitted_for_review','accepted','settled','rejected','cancelled','refunded','disputed')),
  payment_status text not null default 'unpaid'
    check (payment_status in ('unpaid','pending','verified','settled','failed','refunded','disputed')),
  assigned_member_id uuid references auth.users(id) on delete restrict,
  created_by uuid references auth.users(id) on delete set null,
  metadata jsonb not null default '{}'::jsonb check (jsonb_typeof(metadata) = 'object'),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (customer_email is null or length(customer_email) <= 320),
  check (
    (customer_amount is null and work_class is null and currency is null)
    or (customer_amount is not null and work_class = 'STANDARD_BDT' and currency = 'BDT')
    or (customer_amount is not null and work_class = 'HIGH_VOLUME_USD' and currency = 'USD')
  )
);

create index if not exists customer_orders_status_created_idx
  on public.customer_orders(status, created_at);
create index if not exists customer_orders_customer_idx
  on public.customer_orders(customer_user_id, created_at desc);
create index if not exists customer_orders_assigned_member_idx
  on public.customer_orders(assigned_member_id, status);

create table if not exists public.payment_events (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.customer_orders(id) on delete restrict,
  provider text not null check (length(btrim(provider)) between 2 and 80),
  provider_event_id text not null check (length(btrim(provider_event_id)) between 1 and 200),
  provider_transaction_ref text,
  event_type text not null check (length(btrim(event_type)) between 2 and 100),
  event_status text not null check (event_status in ('received','verified','failed','refunded','disputed','rejected')),
  amount numeric(20,4) not null check (amount > 0),
  currency text not null check (currency in ('BDT','USD')),
  signature_verified boolean not null default false,
  idempotency_key text not null unique,
  payload_sha256 text check (payload_sha256 is null or payload_sha256 ~ '^[0-9a-f]{64}$'),
  occurred_at timestamptz,
  received_at timestamptz not null default now(),
  verified_at timestamptz,
  unique(provider, provider_event_id),
  check (event_status <> 'verified' or (signature_verified and verified_at is not null))
);

create unique index if not exists payment_events_provider_txn_unique
  on public.payment_events(provider, provider_transaction_ref)
  where provider_transaction_ref is not null;

create index if not exists payment_events_order_received_idx
  on public.payment_events(order_id, received_at desc);

create table if not exists public.worker_jobs (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null unique references public.customer_orders(id) on delete restrict,
  assigned_member_id uuid not null references auth.users(id) on delete restrict,
  status text not null default 'queued'
    check (status in ('queued','running','retry','completed','failed','cancelled')),
  priority smallint not null default 100 check (priority between 0 and 1000),
  attempt_count integer not null default 0 check (attempt_count >= 0),
  max_attempts integer not null default 5 check (max_attempts between 1 and 20),
  available_at timestamptz not null default now(),
  lease_expires_at timestamptz,
  last_heartbeat_at timestamptz,
  started_at timestamptz,
  completed_at timestamptz,
  last_error_code text,
  result_summary text check (result_summary is null or length(result_summary) <= 2000),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ((status = 'running') = (lease_expires_at is not null))
);

create index if not exists worker_jobs_claim_idx
  on public.worker_jobs(status, available_at, priority desc, created_at)
  where status in ('queued','retry','running');

create table if not exists public.worker_assignments (
  id uuid primary key default gen_random_uuid(),
  job_id uuid not null references public.worker_jobs(id) on delete restrict,
  order_id uuid not null references public.customer_orders(id) on delete restrict,
  member_user_id uuid not null references auth.users(id) on delete restrict,
  assigned_by uuid references auth.users(id) on delete set null,
  assignment_status text not null default 'assigned'
    check (assignment_status in ('assigned','accepted','declined','revoked','completed')),
  assigned_at timestamptz not null default now(),
  ended_at timestamptz
);

create index if not exists worker_assignments_member_idx
  on public.worker_assignments(member_user_id, assignment_status, assigned_at desc);

create table if not exists public.wallet_ledger (
  id uuid primary key default gen_random_uuid(),
  account_type text not null
    check (account_type in ('MEMBER_WALLET','MEMBER_REWARD','CUSTOMER_REFUND_PAYABLE')),
  account_user_id uuid references auth.users(id) on delete restrict,
  currency text not null check (currency in ('BDT','USD')),
  amount numeric(20,4) not null check (amount <> 0),
  entry_type text not null
    check (entry_type in ('task_reward','refund_credit','payout_hold','payout_release','adjustment','reversal')),
  source_type text not null check (length(btrim(source_type)) between 2 and 80),
  source_id uuid not null,
  idempotency_key text not null unique,
  description text,
  created_at timestamptz not null default now(),
  check (
    (account_type = 'CUSTOMER_REFUND_PAYABLE' and account_user_id is null)
    or (account_type <> 'CUSTOMER_REFUND_PAYABLE' and account_user_id is not null)
  )
);

create index if not exists wallet_ledger_account_idx
  on public.wallet_ledger(account_type, account_user_id, currency, created_at desc);

create table if not exists public.admin_profit_ledger (
  id uuid primary key default gen_random_uuid(),
  owner_user_id uuid references auth.users(id) on delete restrict,
  source_order_id uuid not null references public.customer_orders(id) on delete restrict,
  currency text not null check (currency in ('BDT','USD')),
  work_class text not null check (work_class in ('STANDARD_BDT','HIGH_VOLUME_USD')),
  settled_income numeric(20,4) not null check (settled_income > 0),
  commission_rate numeric(6,5) not null,

  commission_amount numeric(20,4) not null check (commission_amount > 0),
  idempotency_key text not null unique,
  settled_at timestamptz not null,
  created_at timestamptz not null default now(),
  unique(source_order_id, currency),
  check (commission_amount <= settled_income),
  check (
    (work_class = 'STANDARD_BDT' and currency = 'BDT' and commission_rate = 0.20)
    or (work_class = 'HIGH_VOLUME_USD' and currency = 'USD' and commission_rate = 0.35)
  )
);


create or replace function mwvip_private.validate_admin_profit_posting()
returns trigger
language plpgsql
set search_path = pg_catalog, public
as $function$
declare
  source_order record;
begin
  select o.currency, o.work_class, o.status, o.payment_status, o.customer_amount
    into source_order
    from public.customer_orders o
   where o.id = new.source_order_id;

  if not found then
    raise exception 'Profit source order does not exist';
  end if;
  if source_order.status <> 'settled' or source_order.payment_status <> 'settled' then
    raise exception 'Admin profit can be posted only after customer payment and order settlement';
  end if;
  if source_order.customer_amount is null or source_order.currency is null or source_order.work_class is null then
    raise exception 'Admin profit cannot be posted for an order without an approved quote';
  end if;
  if new.currency <> source_order.currency or new.work_class <> source_order.work_class then
    raise exception 'Profit currency/work class must match the source order';
  end if;
  if new.settled_income > source_order.customer_amount then
    raise exception 'Settled income cannot exceed the verified customer order amount';
  end if;
  if new.commission_amount <> round(new.settled_income * new.commission_rate, 4) then
    raise exception 'Commission amount does not match the configured rate';
  end if;
  return new;
end;
$function$;

revoke all on function mwvip_private.validate_admin_profit_posting() from public, anon, authenticated;
grant execute on function mwvip_private.validate_admin_profit_posting() to service_role;

drop trigger if exists admin_profit_settlement_guard on public.admin_profit_ledger;
create trigger admin_profit_settlement_guard
before insert on public.admin_profit_ledger
for each row execute function mwvip_private.validate_admin_profit_posting();


create table if not exists public.refund_reserve_ledger (
  id uuid primary key default gen_random_uuid(),
  source_order_id uuid not null references public.customer_orders(id) on delete restrict,
  currency text not null check (currency in ('BDT','USD')),
  amount numeric(20,4) not null check (amount > 0),
  entry_type text not null check (entry_type in ('reserve','release','refund_paid','adjustment')),
  idempotency_key text not null unique,
  created_at timestamptz not null default now()
);

create table if not exists public.business_audit_events (
  id bigint generated always as identity primary key,
  actor_user_id uuid references auth.users(id) on delete set null,
  actor_kind text not null check (actor_kind in ('OWNER','ADMIN','MEMBER','CUSTOMER','SYSTEM','PAYMENT_PROVIDER')),
  entity_type text not null,
  entity_id uuid,
  action text not null,
  before_state jsonb,
  after_state jsonb,
  reason_code text,
  correlation_id uuid,
  created_at timestamptz not null default now()
);

create index if not exists business_audit_entity_idx
  on public.business_audit_events(entity_type, entity_id, created_at desc);

-- Every public operational table is server-only. RLS is defense in depth.
do $$
declare t text;
begin
  foreach t in array array[
    'customer_orders','payment_events','worker_jobs','worker_assignments',
    'wallet_ledger','admin_profit_ledger','refund_reserve_ledger','business_audit_events'
  ] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('alter table public.%I force row level security', t);
    execute format('revoke all on public.%I from public, anon, authenticated', t);
    execute format('grant all on public.%I to service_role', t);
  end loop;
end;
$$;

grant usage, select on sequence public.business_audit_events_id_seq to service_role;

-- Payment evidence, financial ledgers and audit records are append-only.
create or replace function mwvip_private.reject_immutable_row_change()
returns trigger
language plpgsql
set search_path = pg_catalog
as $$
begin
  raise exception 'This record is append-only; write a compensating event instead';
end;
$$;

revoke all on function mwvip_private.reject_immutable_row_change() from public, anon, authenticated;
grant execute on function mwvip_private.reject_immutable_row_change() to service_role;

drop trigger if exists payment_events_immutable on public.payment_events;
create trigger payment_events_immutable
before update or delete on public.payment_events
for each row execute function mwvip_private.reject_immutable_row_change();

drop trigger if exists wallet_ledger_immutable on public.wallet_ledger;
create trigger wallet_ledger_immutable
before update or delete on public.wallet_ledger
for each row execute function mwvip_private.reject_immutable_row_change();

drop trigger if exists admin_profit_ledger_immutable on public.admin_profit_ledger;
create trigger admin_profit_ledger_immutable
before update or delete on public.admin_profit_ledger
for each row execute function mwvip_private.reject_immutable_row_change();

drop trigger if exists refund_reserve_ledger_immutable on public.refund_reserve_ledger;
create trigger refund_reserve_ledger_immutable
before update or delete on public.refund_reserve_ledger
for each row execute function mwvip_private.reject_immutable_row_change();

drop trigger if exists business_audit_events_immutable on public.business_audit_events;
create trigger business_audit_events_immutable
before update or delete on public.business_audit_events
for each row execute function mwvip_private.reject_immutable_row_change();

-- Atomically lease one funded job assigned to the authenticated Member UUID.
-- Only service_role may call this private RPC; the Edge Function validates the caller's JWT and role first.
drop function if exists mwvip_private.claim_next_worker_job(uuid, integer);

create function mwvip_private.claim_next_worker_job(
  p_worker_id uuid,
  p_lease_seconds integer default 300
)
returns table (
  job_id uuid,
  order_id uuid,
  assigned_member_id uuid,
  attempt_count integer,
  lease_expires_at timestamptz,
  work_type text,
  task_description text,
  currency text,
  customer_amount numeric
)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $claim$
declare
  claimed public.worker_jobs%rowtype;
begin
  if p_worker_id is null or p_lease_seconds < 30 or p_lease_seconds > 1800 then
    raise exception 'Invalid worker identity or lease duration';
  end if;

  if not exists (
    select 1 from public.user_roles r
    where r.user_id = p_worker_id and r.role = 'MEMBER'
  ) then
    raise exception 'Only a mapped MEMBER may claim an assigned job';
  end if;

  with candidate as (
    select j.id
    from public.worker_jobs j
    join public.customer_orders o on o.id = j.order_id
    where j.assigned_member_id = p_worker_id
      and j.attempt_count < j.max_attempts
      and j.available_at <= now()
      and (
        j.status in ('queued','retry')
        or (j.status = 'running' and j.lease_expires_at < now())
      )
      and o.payment_status in ('verified','settled')
      and o.status in ('funded','queued','assigned','in_progress')
    order by j.priority desc, j.available_at, j.created_at
    for update of j skip locked
    limit 1
  )
  update public.worker_jobs j
     set status = 'running',
         attempt_count = j.attempt_count + 1,
         lease_expires_at = now() + make_interval(secs => p_lease_seconds),
         last_heartbeat_at = now(),
         started_at = coalesce(j.started_at, now()),
         updated_at = now()
    from candidate c
   where j.id = c.id
  returning j.* into claimed;

  if claimed.id is null then
    return;
  end if;

  update public.customer_orders
     set status = 'in_progress', updated_at = now()
   where id = claimed.order_id;

  insert into public.business_audit_events(
    actor_user_id, actor_kind, entity_type, entity_id, action, after_state
  ) values (
    p_worker_id, 'MEMBER', 'worker_job', claimed.id, 'job_claimed',
    jsonb_build_object('attempt_count', claimed.attempt_count, 'lease_expires_at', claimed.lease_expires_at)
  );

  return query
  select claimed.id, claimed.order_id, claimed.assigned_member_id,
         claimed.attempt_count, claimed.lease_expires_at,
         o.work_type, o.description, o.currency, o.customer_amount
    from public.customer_orders o
   where o.id = claimed.order_id;
end;
$claim$;


create or replace function mwvip_private.worker_job_action(
  p_worker_id uuid,
  p_job_id uuid,
  p_action text,
  p_lease_seconds integer default 300,
  p_error_code text default null,
  p_result_summary text default null
)
returns table (
  job_status text,
  order_status text,
  lease_expires_at timestamptz
)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $action$
declare
  current_job public.worker_jobs%rowtype;
  next_status text;
  next_order_status text;
  next_lease timestamptz;
  safe_error text;
begin
  if p_worker_id is null or p_job_id is null then
    raise exception 'Worker identity and job ID are required';
  end if;
  if not exists (
    select 1 from public.user_roles r
    where r.user_id = p_worker_id and r.role = 'MEMBER'
  ) then
    raise exception 'Only a mapped MEMBER may update an assigned job';
  end if;

  select j.* into current_job
    from public.worker_jobs j
   where j.id = p_job_id
   for update;

  if not found
     or current_job.assigned_member_id <> p_worker_id
     or current_job.status <> 'running'
     or current_job.lease_expires_at is null
     or current_job.lease_expires_at <= now() then
    raise exception 'Job is not actively leased to this Member';
  end if;

  if p_action = 'heartbeat' then
    if p_lease_seconds < 30 or p_lease_seconds > 1800 then
      raise exception 'Invalid heartbeat lease duration';
    end if;
    update public.worker_jobs j
       set lease_expires_at = now() + make_interval(secs => p_lease_seconds),
           last_heartbeat_at = now(),
           updated_at = now()
     where j.id = p_job_id
    returning j.status, j.lease_expires_at into next_status, next_lease;
    next_order_status := 'in_progress';

  elsif p_action = 'submit' then
    if p_result_summary is null or length(btrim(p_result_summary)) < 3
       or length(p_result_summary) > 2000 then
      raise exception 'A result summary between 3 and 2000 characters is required';
    end if;
    update public.worker_jobs j
       set status = 'completed',
           result_summary = p_result_summary,
           lease_expires_at = null,
           completed_at = now(),
           updated_at = now()
     where j.id = p_job_id
    returning j.status, j.lease_expires_at into next_status, next_lease;
    update public.customer_orders
       set status = 'submitted_for_review', updated_at = now()
     where id = current_job.order_id;
    next_order_status := 'submitted_for_review';

  elsif p_action = 'fail' then
    safe_error := case
      when p_error_code ~ '^[A-Z0-9_]{1,64}$' then p_error_code
      else 'WORKER_ERROR'
    end;
    if current_job.attempt_count < current_job.max_attempts then
      update public.worker_jobs j
         set status = 'retry',
             lease_expires_at = null,
             available_at = now() + interval '1 minute',
             last_error_code = safe_error,
             updated_at = now()
       where j.id = p_job_id
      returning j.status, j.lease_expires_at into next_status, next_lease;
      update public.customer_orders
         set status = 'queued', updated_at = now()
       where id = current_job.order_id;
      next_order_status := 'queued';
    else
      update public.worker_jobs j
         set status = 'failed',
             lease_expires_at = null,
             last_error_code = safe_error,
             updated_at = now()
       where j.id = p_job_id
      returning j.status, j.lease_expires_at into next_status, next_lease;
      update public.customer_orders
         set status = 'disputed', updated_at = now()
       where id = current_job.order_id;
      next_order_status := 'disputed';
    end if;

  else
    raise exception 'Unsupported worker action';
  end if;

  insert into public.business_audit_events(
    actor_user_id, actor_kind, entity_type, entity_id, action, after_state
  ) values (
    p_worker_id, 'MEMBER', 'worker_job', p_job_id, 'job_' || p_action,
    jsonb_build_object(
      'job_status', next_status,
      'order_status', next_order_status,
      'lease_expires_at', next_lease,
      'error_code', case when p_action = 'fail' then safe_error else null end
    )
  );

  return query select next_status, next_order_status, next_lease;
end;
$action$;

revoke all on function mwvip_private.worker_job_action(uuid, uuid, text, integer, text, text) from public, anon, authenticated;
grant execute on function mwvip_private.worker_job_action(uuid, uuid, text, integer, text, text) to service_role;

revoke all on function mwvip_private.claim_next_worker_job(uuid, integer) from public, anon, authenticated;
grant execute on function mwvip_private.claim_next_worker_job(uuid, integer) to service_role;

comment on table public.customer_orders is 'Server-managed real customer orders; no browser role may create or alter order/payment state directly.';
comment on table public.payment_events is 'Append-only provider event evidence; provider signature verification must happen before event_status=verified.';
comment on table public.worker_jobs is 'Server-managed queue; claim is atomic and requires verified/settled customer payment.';
comment on table public.wallet_ledger is 'Append-only member wallet/refund ledger; no browser balance mutation.';
comment on table public.admin_profit_ledger is 'Append-only Admin commission ledger, posted only after real settled customer income.';
comment on table public.refund_reserve_ledger is 'Append-only refund reserve liability ledger; separate from Admin profit.';
comment on function mwvip_private.claim_next_worker_job(uuid, integer) is 'Atomic skip-locked claim restricted to a mapped MEMBER assigned to a funded order; service_role only.';


-- Recover expired worker leases in bounded batches.
-- Intended for a trusted scheduler; the function is service_role-only.
create or replace function mwvip_private.recover_expired_worker_jobs(
  p_batch_size integer default 100
)
returns table (
  recovered_retry integer,
  exhausted_failed integer
)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $recover$
declare
  expired_job record;
  retry_count integer := 0;
  failed_count integer := 0;
begin
  if p_batch_size < 1 or p_batch_size > 500 then
    raise exception 'Batch size must be between 1 and 500';
  end if;

  for expired_job in
    select j.id, j.order_id, j.assigned_member_id, j.attempt_count, j.max_attempts
      from public.worker_jobs j
     where j.status = 'running'
       and j.lease_expires_at is not null
       and j.lease_expires_at <= now()
     order by j.lease_expires_at, j.created_at
     for update of j skip locked
     limit p_batch_size
  loop
    if expired_job.attempt_count < expired_job.max_attempts then
      update public.worker_jobs
         set status = 'retry',
             lease_expires_at = null,
             available_at = now() + interval '1 minute',
             last_error_code = coalesce(last_error_code, 'LEASE_EXPIRED'),
             updated_at = now()
       where id = expired_job.id;

      update public.customer_orders
         set status = 'queued', updated_at = now()
       where id = expired_job.order_id
         and payment_status in ('verified','settled')
         and status in ('funded','queued','assigned','in_progress');

      retry_count := retry_count + 1;
      insert into public.business_audit_events(
        actor_user_id, actor_kind, entity_type, entity_id, action, after_state
      ) values (
        null, 'SYSTEM', 'worker_job', expired_job.id, 'job_lease_expired_retry',
        jsonb_build_object('attempt_count', expired_job.attempt_count, 'max_attempts', expired_job.max_attempts)
      );
    else
      update public.worker_jobs
         set status = 'failed',
             lease_expires_at = null,
             last_error_code = coalesce(last_error_code, 'LEASE_EXPIRED_MAX_ATTEMPTS'),
             updated_at = now()
       where id = expired_job.id;

      update public.customer_orders
         set status = 'disputed', updated_at = now()
       where id = expired_job.order_id;

      failed_count := failed_count + 1;
      insert into public.business_audit_events(
        actor_user_id, actor_kind, entity_type, entity_id, action, after_state
      ) values (
        null, 'SYSTEM', 'worker_job', expired_job.id, 'job_lease_expired_exhausted',
        jsonb_build_object('attempt_count', expired_job.attempt_count, 'max_attempts', expired_job.max_attempts)
      );
    end if;
  end loop;

  return query select retry_count, failed_count;
end;
$recover$;

revoke all on function mwvip_private.recover_expired_worker_jobs(integer) from public, anon, authenticated;
grant execute on function mwvip_private.recover_expired_worker_jobs(integer) to service_role;

comment on function mwvip_private.recover_expired_worker_jobs(integer) is
  'Bounded service_role-only recovery of expired leases; retry eligible jobs or mark exhausted jobs failed/disputed. Requires a trusted scheduler.';



-- Provider-neutral payment finalization core.
-- A provider-specific Edge Function must validate the real signature and transaction
-- with the provider before calling this service_role-only RPC.
create or replace function mwvip_private.verify_and_record_payment(
  p_order_id uuid,
  p_provider text,
  p_provider_event_id text,
  p_provider_transaction_ref text,
  p_event_type text,
  p_amount numeric,
  p_currency text,
  p_idempotency_key text,
  p_payload_sha256 text
)
returns table (
  event_id uuid,
  order_id uuid,
  order_status text,
  payment_status text,
  duplicate boolean
)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $payment$
declare
  target_order public.customer_orders%rowtype;
  existing_event public.payment_events%rowtype;
  inserted_event public.payment_events%rowtype;
begin
  if p_order_id is null
     or p_provider is null or length(btrim(p_provider)) not between 2 and 80
     or p_provider_event_id is null or length(btrim(p_provider_event_id)) not between 1 and 200
     or p_event_type is null or length(btrim(p_event_type)) not between 2 and 100
     or p_amount is null or p_amount <= 0
     or p_currency is null or p_currency not in ('BDT','USD')
     or p_idempotency_key is null or length(btrim(p_idempotency_key)) not between 1 and 200
     or p_payload_sha256 is null or p_payload_sha256 !~ '^[0-9a-f]{64}$' then
    raise exception 'Invalid verified payment evidence';
  end if;

  select o.* into target_order
    from public.customer_orders o
   where o.id = p_order_id
   for update;

  if not found then
    raise exception 'Payment order does not exist';
  end if;

  -- Return a safe duplicate response only when the exact same verified provider event
  -- or idempotency key already belongs to this same order and same amount/currency.
  select e.* into existing_event
    from public.payment_events e
   where (e.provider = p_provider and e.provider_event_id = p_provider_event_id)
      or e.idempotency_key = p_idempotency_key
   limit 1;

  if found then
    if existing_event.order_id <> p_order_id
       or existing_event.provider <> p_provider
       or existing_event.provider_event_id <> p_provider_event_id
       or existing_event.provider_transaction_ref is distinct from p_provider_transaction_ref
       or existing_event.event_type <> p_event_type
       or existing_event.amount <> p_amount
       or existing_event.currency <> p_currency
       or existing_event.event_status <> 'verified'
       or not existing_event.signature_verified then
      raise exception 'Payment event conflicts with previously recorded evidence';
    end if;
    return query select existing_event.id, p_order_id,
      target_order.status, target_order.payment_status, true;
    return;
  end if;

  if target_order.status <> 'awaiting_payment'
     or target_order.payment_status not in ('unpaid','pending') then
    raise exception 'Order is not awaiting a first verified payment';
  end if;
  if target_order.customer_amount is null
     or target_order.currency is null
     or target_order.customer_amount <> p_amount
     or target_order.currency <> p_currency then
    raise exception 'Verified payment amount or currency does not match the approved quote';
  end if;

  insert into public.payment_events(
    order_id, provider, provider_event_id, provider_transaction_ref,
    event_type, event_status, amount, currency, signature_verified,
    idempotency_key, payload_sha256, verified_at
  ) values (
    p_order_id, p_provider, p_provider_event_id, p_provider_transaction_ref,
    p_event_type, 'verified', p_amount, p_currency, true,
    p_idempotency_key, p_payload_sha256, now()
  ) returning * into inserted_event;

  update public.customer_orders
     set status = 'funded', payment_status = 'verified', updated_at = now()
   where id = p_order_id
  returning * into target_order;

  insert into public.business_audit_events(
    actor_user_id, actor_kind, entity_type, entity_id, action, after_state
  ) values (
    null, 'PAYMENT_PROVIDER', 'customer_order', p_order_id, 'payment_verified',
    jsonb_build_object(
      'provider', p_provider,
      'provider_event_id', p_provider_event_id,
      'amount', p_amount,
      'currency', p_currency,
      'payment_event_id', inserted_event.id
    )
  );

  return query select inserted_event.id, target_order.id,
    target_order.status, target_order.payment_status, false;
end;
$payment$;

revoke all on function mwvip_private.verify_and_record_payment(uuid,text,text,text,text,numeric,text,text,text) from public, anon, authenticated;
grant execute on function mwvip_private.verify_and_record_payment(uuid,text,text,text,text,numeric,text,text,text) to service_role;

comment on function mwvip_private.verify_and_record_payment(uuid,text,text,text,text,numeric,text,text,text) is
  'Atomically records a provider-signature-verified payment and funds the quoted order. Must only be called after provider-specific signature and transaction verification in a trusted Edge Function.';


-- Payment method registry. Provider credentials are NEVER stored in this table;
-- keep secrets in Supabase Edge Function secrets. Methods stay disabled until
-- provider-specific sandbox tests and owner production approval are complete.
create table if not exists public.payment_method_catalog (
  method_code text primary key check (method_code ~ '^[a-z][a-z0-9_]{1,49}$'),
  display_name text not null check (length(btrim(display_name)) between 2 and 100),
  method_kind text not null check (method_kind in ('aggregator','mobile_money','crypto_wallet','bank_transfer','international_gateway')),
  supported_currencies text[] not null default '{}'::text[],
  status text not null default 'disabled'
    check (status in ('disabled','sandbox_pending','sandbox_passed','production_approved')),
  enabled boolean not null default false,
  display_order integer not null default 100 check (display_order between 0 and 10000),
  public_settings jsonb not null default '{}'::jsonb check (jsonb_typeof(public_settings) = 'object'),
  updated_at timestamptz not null default now(),
  check (enabled = (status = 'production_approved'))
);

alter table public.payment_method_catalog enable row level security;
alter table public.payment_method_catalog force row level security;
revoke all on public.payment_method_catalog from public, anon, authenticated;
grant all on public.payment_method_catalog to service_role;

insert into public.payment_method_catalog(
  method_code, display_name, method_kind, supported_currencies, status, enabled, display_order, public_settings
) values
  ('sslcommerz', 'SSLCOMMERZ', 'aggregator', array['BDT']::text[], 'disabled', false, 10, '{"integration":"hosted_checkout_ipn_validation"}'::jsonb),
  ('bkash_merchant', 'bKash Merchant', 'mobile_money', array['BDT']::text[], 'disabled', false, 20, '{"integration":"merchant_api"}'::jsonb),
  ('nagad_merchant', 'Nagad Merchant', 'mobile_money', array['BDT']::text[], 'disabled', false, 30, '{"integration":"merchant_api"}'::jsonb),
  ('trust_wallet', 'Trust Wallet', 'crypto_wallet', '{}'::text[], 'disabled', false, 40, '{"integration":"wallet_connect_onchain","network":"not_selected","token":"not_selected"}'::jsonb),
  ('bank_transfer', 'Bank Transfer (Manual Verification)', 'bank_transfer', array['BDT','USD']::text[], 'disabled', false, 50, '{"verification":"admin_manual_reconciliation"}'::jsonb)
on conflict (method_code) do update set
  display_name = excluded.display_name,
  method_kind = excluded.method_kind,
  supported_currencies = excluded.supported_currencies,
  public_settings = excluded.public_settings,
  updated_at = now();

comment on table public.payment_method_catalog is
  'Server-only payment method registry. No provider credentials. Every method disabled until sandbox validation and explicit owner production approval.';
