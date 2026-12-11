-- MASTER WORLD VIP — Admin Auto Work worker lease safety proposal.
-- SOURCE-ONLY: do not place in supabase/migrations or apply to any hosted project.
-- Depends on the existing Admin Auto Work control-plane tables and typed-claim contract.
-- Worker RPCs are service_role-only. Worker identity is a server-assigned stable instance ID.
-- The opaque lease token is returned only to the trusted server worker and must never reach clients.

alter table public.admin_auto_work_jobs
  add column if not exists lease_worker_id text,
  add column if not exists lease_token uuid,
  add column if not exists lease_expires_at timestamptz,
  add column if not exists heartbeat_at timestamptz;

-- Existing running rows have no verifiable owner. Fail closed: make them recoverable
-- rather than silently granting ownership to a new worker.
update public.admin_auto_work_jobs
set status = case when attempts < max_attempts then 'queued' else 'failed' end,
    locked_at = null,
    lease_worker_id = null,
    lease_token = null,
    lease_expires_at = null,
    heartbeat_at = null,
    available_at = now(),
    last_error = left(coalesce(last_error || '; ', '') ||
      'Recovered during lease-safety rollout: prior worker ownership was unverifiable.', 1000),
    updated_at = now()
where status = 'running';

alter table public.admin_auto_work_jobs
  add constraint admin_auto_work_lease_state_check
  check (
    (status = 'running'
      and lease_worker_id is not null
      and lease_token is not null
      and lease_expires_at is not null)
    or
    (status <> 'running'
      and lease_worker_id is null
      and lease_token is null
      and lease_expires_at is null)
  ) not valid;

alter table public.admin_auto_work_jobs
  validate constraint admin_auto_work_lease_state_check;

create index if not exists admin_auto_work_expired_lease_idx
  on public.admin_auto_work_jobs(lease_expires_at, created_at)
  where status = 'running';

create or replace function public.worker_claim_admin_auto_work_job(
  p_work_type text,
  p_worker_id text,
  p_lease_seconds integer default 300
)
returns setof public.admin_auto_work_jobs
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_job uuid;
begin
  if p_work_type is null or p_work_type not in (
    'ai_data_processing','ai_translation_documents','pdf_automation',
    'image_processing','website_monitoring_reporting'
  ) then
    raise exception 'Unsupported Admin Auto Work module';
  end if;
  if p_worker_id is null or length(btrim(p_worker_id)) not between 8 and 128 then
    raise exception 'A valid server worker identity is required';
  end if;
  if p_lease_seconds is null or p_lease_seconds not between 30 and 900 then
    raise exception 'Lease duration must be between 30 and 900 seconds';
  end if;

  select j.id into v_job
  from public.admin_auto_work_jobs j
  join public.admin_auto_work_modules m
    on m.work_type = j.work_type and m.enabled
  join public.admin_auto_work_providers p
    on p.id = m.provider_id and p.status = 'active'
  where j.work_type = p_work_type
    and j.status = 'queued'
    and j.available_at <= now()
    and j.attempts < j.max_attempts
    and (case when m.daily_cost_date < current_date then 0 else m.daily_cost_bdt end) < m.daily_budget_bdt
    and (j.budget_cap_bdt - j.actual_cost_bdt) <=
        (m.daily_budget_bdt - (case when m.daily_cost_date < current_date then 0 else m.daily_cost_bdt end))
    and j.actual_cost_bdt < j.budget_cap_bdt
    and not exists (
      select 1 from public.admin_auto_work_jobs running
      where running.work_type = j.work_type and running.status = 'running'
    )
  order by j.created_at
  for update of j skip locked
  limit 1;

  if v_job is null then return; end if;

  update public.admin_auto_work_jobs
  set status = 'running',
      attempts = attempts + 1,
      locked_at = now(),
      lease_worker_id = btrim(p_worker_id),
      lease_token = gen_random_uuid(),
      lease_expires_at = now() + make_interval(secs => p_lease_seconds),
      heartbeat_at = now(),
      updated_at = now()
  where id = v_job;

  return query select * from public.admin_auto_work_jobs where id = v_job;
end;
$$;

create or replace function public.worker_heartbeat_admin_auto_work_job(
  p_job_id uuid,
  p_worker_id text,
  p_lease_token uuid,
  p_extend_seconds integer default 300
)
returns timestamptz
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_expiry timestamptz;
begin
  if p_worker_id is null or length(btrim(p_worker_id)) not between 8 and 128
     or p_lease_token is null
     or p_extend_seconds is null or p_extend_seconds not between 30 and 900 then
    raise exception 'Invalid heartbeat lease credentials or duration';
  end if;

  update public.admin_auto_work_jobs
  set heartbeat_at = now(),
      lease_expires_at = now() + make_interval(secs => p_extend_seconds),
      updated_at = now()
  where id = p_job_id
    and status = 'running'
    and lease_worker_id = btrim(p_worker_id)
    and lease_token = p_lease_token
    and lease_expires_at > now()
  returning lease_expires_at into v_expiry;

  if v_expiry is null then
    raise exception 'Lease is missing, expired, or owned by another worker';
  end if;
  return v_expiry;
end;
$$;

create or replace function public.worker_finish_admin_auto_work_job(
  p_job_id uuid,
  p_worker_id text,
  p_lease_token uuid,
  p_success boolean,
  p_output_reference text default null,
  p_actual_cost_bdt numeric default 0,
  p_error text default null
)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_type text;
  v_cap numeric;
  v_current_cost numeric;
  v_attempts integer;
  v_max_attempts integer;
begin
  if p_worker_id is null or length(btrim(p_worker_id)) not between 8 and 128
     or p_lease_token is null or p_success is null
     or p_actual_cost_bdt is null or p_actual_cost_bdt < 0 then
    raise exception 'Invalid worker lease credentials or completion values';
  end if;

  select work_type, budget_cap_bdt, actual_cost_bdt, attempts, max_attempts
    into v_type, v_cap, v_current_cost, v_attempts, v_max_attempts
  from public.admin_auto_work_jobs
  where id = p_job_id
    and status = 'running'
    and lease_worker_id = btrim(p_worker_id)
    and lease_token = p_lease_token
    and lease_expires_at > now()
  for update;

  if not found then
    raise exception 'Lease is missing, expired, or owned by another worker';
  end if;
  if p_actual_cost_bdt + v_current_cost > v_cap then
    raise exception 'Cumulative job cost exceeds its cap';
  end if;

  update public.admin_auto_work_jobs
  set status = case when p_success then 'succeeded'
                    when v_attempts < v_max_attempts then 'queued'
                    else 'failed' end,
      output_reference = case when p_success then p_output_reference else output_reference end,
      actual_cost_bdt = actual_cost_bdt + p_actual_cost_bdt,
      last_error = case when p_success then null else left(coalesce(p_error,'Worker failed'),1000) end,
      locked_at = null,
      lease_worker_id = null,
      lease_token = null,
      lease_expires_at = null,
      heartbeat_at = null,
      available_at = case when not p_success and v_attempts < v_max_attempts
                          then now() + interval '2 minutes' else available_at end,
      updated_at = now()
  where id = p_job_id;

  update public.admin_auto_work_modules
  set daily_cost_bdt = (case when daily_cost_date < current_date then 0 else daily_cost_bdt end) + p_actual_cost_bdt,
      daily_cost_date = current_date,
      updated_at = now()
  where work_type = v_type;

  insert into public.admin_auto_work_audit(job_id, work_type, action, details)
  values (p_job_id, v_type,
          case when p_success then 'job_processed' else 'job_attempt_failed' end,
          jsonb_build_object('worker_id', btrim(p_worker_id), 'actual_cost_bdt', p_actual_cost_bdt));
  return true;
end;
$$;

create or replace function public.worker_recover_expired_admin_auto_work_jobs(
  p_limit integer default 20
)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_job record;
  v_recovered integer := 0;
begin
  if p_limit is null or p_limit not between 1 and 100 then
    raise exception 'Recovery batch size must be between 1 and 100';
  end if;

  for v_job in
    select id, work_type, attempts, max_attempts
    from public.admin_auto_work_jobs
    where status = 'running' and lease_expires_at <= now()
    order by lease_expires_at, created_at
    for update skip locked
    limit p_limit
  loop
    update public.admin_auto_work_jobs
    set status = case when attempts < max_attempts then 'queued' else 'failed' end,
        locked_at = null,
        lease_worker_id = null,
        lease_token = null,
        lease_expires_at = null,
        heartbeat_at = null,
        available_at = case when attempts < max_attempts then now() + interval '2 minutes' else available_at end,
        last_error = left(coalesce(last_error || '; ', '') || 'Worker lease expired; recovered safely.', 1000),
        updated_at = now()
    where id = v_job.id;

    insert into public.admin_auto_work_audit(job_id, work_type, action, details)
    values (v_job.id, v_job.work_type, 'job_lease_expired',
            jsonb_build_object('attempts', v_job.attempts, 'max_attempts', v_job.max_attempts));

    v_recovered := v_recovered + 1;
  end loop;
  return v_recovered;
end;
$$;

-- Retire old signatures so a stale worker cannot bypass lease validation.
revoke all on function public.worker_claim_admin_auto_work_job() from public, anon, authenticated, service_role;
revoke all on function public.worker_claim_admin_auto_work_job(text) from public, anon, authenticated, service_role;
revoke all on function public.worker_finish_admin_auto_work_job(uuid, boolean, text, numeric, text)
  from public, anon, authenticated, service_role;

revoke all on function public.worker_claim_admin_auto_work_job(text, text, integer)
  from public, anon, authenticated;
revoke all on function public.worker_heartbeat_admin_auto_work_job(uuid, text, uuid, integer)
  from public, anon, authenticated;
revoke all on function public.worker_finish_admin_auto_work_job(uuid, text, uuid, boolean, text, numeric, text)
  from public, anon, authenticated;
revoke all on function public.worker_recover_expired_admin_auto_work_jobs(integer)
  from public, anon, authenticated;

grant execute on function public.worker_claim_admin_auto_work_job(text, text, integer) to service_role;
grant execute on function public.worker_heartbeat_admin_auto_work_job(uuid, text, uuid, integer) to service_role;
grant execute on function public.worker_finish_admin_auto_work_job(uuid, text, uuid, boolean, text, numeric, text) to service_role;
grant execute on function public.worker_recover_expired_admin_auto_work_jobs(integer) to service_role;

comment on function public.worker_claim_admin_auto_work_job(text, text, integer)
  is 'Service-role only; returns a one-time lease token to a trusted server worker.';
comment on function public.worker_heartbeat_admin_auto_work_job(uuid, text, uuid, integer)
  is 'Service-role only; extends only a matching, unexpired worker lease.';
comment on function public.worker_recover_expired_admin_auto_work_jobs(integer)
  is 'Service-role only; atomically recovers bounded batches of expired worker leases.';
