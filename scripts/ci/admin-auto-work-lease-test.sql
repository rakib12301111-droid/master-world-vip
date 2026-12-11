\set ON_ERROR_STOP on
-- Disposable PostgreSQL integration test. Creates only synthetic fixtures.
create role anon nologin;
create role authenticated nologin;
create role service_role nologin;
create schema auth;
create table auth.users(id uuid primary key);
create table public.admin_auto_work_providers(
 id uuid primary key, status text not null
);
create table public.admin_auto_work_modules(
 work_type text primary key, enabled boolean not null, provider_id uuid not null,
 daily_budget_bdt numeric not null, daily_cost_bdt numeric not null default 0,
 daily_cost_date date not null default current_date, updated_at timestamptz not null default now()
);
create table public.admin_auto_work_jobs(
 id uuid primary key default gen_random_uuid(), work_type text not null,
 requested_by uuid not null, status text not null default 'queued',
 attempts integer not null default 0, max_attempts integer not null default 3,
 idempotency_key text not null unique, budget_cap_bdt numeric not null,
 actual_cost_bdt numeric not null default 0, output_reference text,
 last_error text, available_at timestamptz not null default now(),
 locked_at timestamptz, created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create unique index admin_auto_work_one_running_per_module_idx
 on public.admin_auto_work_jobs(work_type) where status='running';
create table public.admin_auto_work_audit(
 id bigint generated always as identity primary key,
 job_id uuid, work_type text, action text not null, details jsonb not null default '{}'::jsonb
);
-- Old signatures exist in the current deployed control-plane schema.
create function public.worker_claim_admin_auto_work_job()
returns setof public.admin_auto_work_jobs language sql as $$ select * from public.admin_auto_work_jobs where false $$;
create function public.worker_claim_admin_auto_work_job(text)
returns setof public.admin_auto_work_jobs language sql as $$ select * from public.admin_auto_work_jobs where false $$;
create function public.worker_finish_admin_auto_work_job(uuid,boolean,text,numeric,text)
returns boolean language sql as $$ select false $$;

insert into public.admin_auto_work_providers values
 ('10000000-0000-0000-0000-000000000001','active');
insert into public.admin_auto_work_modules(work_type,enabled,provider_id,daily_budget_bdt)
values ('image_processing',true,'10000000-0000-0000-0000-000000000001',100);
insert into auth.users values ('20000000-0000-0000-0000-000000000001');
insert into public.admin_auto_work_jobs(id,work_type,requested_by,budget_cap_bdt,idempotency_key)
values ('30000000-0000-0000-0000-000000000001','image_processing','20000000-0000-0000-0000-000000000001',50,'lease-test-queued');
\i supabase/proposals/admin_auto_work_lease_safety.sql

-- Claim yields worker identity, opaque token and expiry; second concurrent module claim is blocked.
create temp table claimed as
select * from public.worker_claim_admin_auto_work_job('image_processing','worker-instance-0001',60);
do $$
declare c record;
begin
 select * into c from claimed;
 if c.status <> 'running' or c.lease_worker_id <> 'worker-instance-0001'
    or c.lease_token is null or c.lease_expires_at <= now() then
   raise exception 'FAIL: claim did not establish a valid lease';
 end if;
 if exists(select 1 from public.worker_claim_admin_auto_work_job('image_processing','worker-instance-0002',60)) then
   raise exception 'FAIL: second worker claimed same module';
 end if;
 begin
   perform public.worker_heartbeat_admin_auto_work_job(c.id,'worker-instance-0002',c.lease_token,60);
   raise exception 'FAIL: wrong worker heartbeat unexpectedly succeeded';
 exception when others then
   if sqlerrm like 'FAIL:%' then raise; end if;
 end;
 begin
   perform public.worker_finish_admin_auto_work_job(c.id,'worker-instance-0002',c.lease_token,true,null,0,null);
   raise exception 'FAIL: wrong worker finish unexpectedly succeeded';
 exception when others then
   if sqlerrm like 'FAIL:%' then raise; end if;
 end;
 perform public.worker_heartbeat_admin_auto_work_job(c.id,'worker-instance-0001',c.lease_token,60);
 if not public.worker_finish_admin_auto_work_job(c.id,'worker-instance-0001',c.lease_token,true,'synthetic-output',2,null) then
   raise exception 'FAIL: valid finish returned false';
 end if;
 if not exists(select 1 from public.admin_auto_work_jobs where id=c.id and status='succeeded'
   and lease_token is null and actual_cost_bdt=2) then
   raise exception 'FAIL: successful finish did not clear lease and record cost';
 end if;
end $$;
\echo PASS — claim assigns worker identity, token and bounded expiry
\echo PASS — same-module duplicate claim is blocked
\echo PASS — wrong worker cannot heartbeat or finish
\echo PASS — valid heartbeat and finish clear lease and record bounded cost

-- Expired lease recovers to queued while attempts remain, then to failed at exhaustion.
insert into public.admin_auto_work_jobs(id,work_type,requested_by,budget_cap_bdt,idempotency_key)
values ('30000000-0000-0000-0000-000000000002','image_processing','20000000-0000-0000-0000-000000000001',50,'lease-test-recover');
update public.admin_auto_work_jobs
set status='running',attempts=1,locked_at=now(),lease_worker_id='worker-instance-0003',
    lease_token=gen_random_uuid(),lease_expires_at=now()-interval '1 minute',heartbeat_at=now()-interval '2 minutes'
where id='30000000-0000-0000-0000-000000000002';
do $$
begin
 if public.worker_recover_expired_admin_auto_work_jobs(10) <> 1 then
   raise exception 'FAIL: expected one expired lease to recover';
 end if;
 if not exists(select 1 from public.admin_auto_work_jobs where id='30000000-0000-0000-0000-000000000002'
   and status='queued' and lease_token is null and lease_worker_id is null) then
   raise exception 'FAIL: retryable expired lease did not requeue and clear lease';
 end if;
end $$;
\echo PASS — expired lease safely requeues and clears all lease ownership

insert into public.admin_auto_work_jobs(id,work_type,requested_by,status,attempts,max_attempts,
 budget_cap_bdt,idempotency_key,lease_worker_id,lease_token,lease_expires_at,heartbeat_at)
values ('30000000-0000-0000-0000-000000000003','image_processing','20000000-0000-0000-0000-000000000001',
 'running',3,3,50,'lease-test-exhausted','worker-instance-0004',gen_random_uuid(),now()-interval '1 minute',now()-interval '2 minutes');
do $$
begin
 if public.worker_recover_expired_admin_auto_work_jobs(10) <> 1 then
   raise exception 'FAIL: expected exhausted lease to recover';
 end if;
 if not exists(select 1 from public.admin_auto_work_jobs where id='30000000-0000-0000-0000-000000000003'
   and status='failed' and lease_token is null) then
   raise exception 'FAIL: exhausted lease did not fail closed';
 end if;
 begin
   perform public.worker_heartbeat_admin_auto_work_job(
    '30000000-0000-0000-0000-000000000003','worker-instance-0004',gen_random_uuid(),60);
   raise exception 'FAIL: stale lease heartbeat unexpectedly succeeded';
 exception when others then
   if sqlerrm like 'FAIL:%' then raise; end if;
 end;
end $$;
\echo PASS — exhausted attempts fail closed and stale heartbeat is rejected
\echo PASS — disposable Admin Auto Work lease safety suite complete
