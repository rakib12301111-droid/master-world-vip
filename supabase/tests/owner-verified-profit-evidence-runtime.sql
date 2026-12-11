-- Disposable PostgreSQL acceptance test for OWNER verified profit evidence.
\set ON_ERROR_STOP on
create extension if not exists pgcrypto;
do $$ begin
 if not exists(select 1 from pg_roles where rolname='anon') then create role anon nologin; end if;
 if not exists(select 1 from pg_roles where rolname='authenticated') then create role authenticated nologin; end if;
 if not exists(select 1 from pg_roles where rolname='service_role') then create role service_role nologin bypassrls; end if;
end $$;
create schema if not exists auth;
create or replace function auth.uid() returns uuid language sql stable as
$$ select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid $$;
create table auth.users(id uuid primary key,email text);
create table public.user_roles(user_id uuid primary key references auth.users(id),role text not null check(role in ('OWNER','ADMIN','MEMBER')));
create table public.customer_orders(
 id uuid primary key, status text not null, payment_status text not null,
 currency text, customer_amount numeric(18,2)
);
create table public.payment_events(
 id uuid primary key, order_id uuid not null references public.customer_orders(id),
 provider text not null,provider_event_id text not null,provider_transaction_ref text,
 event_type text not null,event_status text not null,amount numeric(18,2) not null,
 currency text not null,signature_verified boolean not null default false,
 payload_sha256 text,verified_at timestamptz
);
create table public.business_audit_events(
 id bigint generated always as identity primary key,actor_kind text not null,
 entity_type text not null,entity_id uuid,action text not null,
 after_state jsonb,reason_code text,created_at timestamptz not null default now()
);
insert into auth.users values
 ('00000000-0000-4000-8000-000000000001','owner@example.invalid'),
 ('00000000-0000-4000-8000-000000000002','admin@example.invalid'),
 ('00000000-0000-4000-8000-000000000003','member@example.invalid');
insert into public.user_roles values
 ('00000000-0000-4000-8000-000000000001','OWNER'),
 ('00000000-0000-4000-8000-000000000002','ADMIN'),
 ('00000000-0000-4000-8000-000000000003','MEMBER');
\i supabase/new-project-migrations/20261211130000_owner_verified_profit_evidence.sql
insert into public.customer_orders values
 ('10000000-0000-4000-8000-000000000001','settled','settled','BDT',10000);
insert into public.payment_events values
 ('20000000-0000-4000-8000-000000000001','10000000-0000-4000-8000-000000000001',
  'synthetic_test_provider','test-event-1','test-txn-1','capture','verified',10000,'BDT',true,repeat('a',64),now());
select set_config('request.jwt.claim.role','service_role',false);
do $$
declare first_result jsonb; retry_result jsonb; evidence_id uuid; row_count integer;
begin
 first_result:=mwvip_private.post_verified_profit_evidence(
  '20000000-0000-4000-8000-000000000001',100,0,100,500,300,200,1000,500,
  '{"settlement":[{"sha256":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"}],"deduction_evidence":[{"ref":"synthetic-receipt-1","sha256":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"}]}'::jsonb,
  'profit-evidence-test-0001');
 if (first_result->>'duplicate')::boolean then raise exception 'First insert unexpectedly duplicate'; end if;
 retry_result:=mwvip_private.post_verified_profit_evidence(
  '20000000-0000-4000-8000-000000000001',100,0,100,500,300,200,1000,500,
  '{"settlement":[{"sha256":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"}],"deduction_evidence":[{"ref":"synthetic-receipt-1","sha256":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"}]}'::jsonb,
  'profit-evidence-test-0001');
 if (retry_result->>'duplicate')::boolean is not true then raise exception 'Idempotent retry failed'; end if;
 evidence_id:=(first_result->>'evidence_id')::uuid;
 select count(*) into row_count from public.owner_verified_profit_evidence;
 if row_count<>1 then raise exception 'Expected one evidence row, got %',row_count; end if;
 if (select distributable_net_profit from public.owner_verified_profit_evidence where id=evidence_id)<>7300
    or (select owner_allocation from public.owner_verified_profit_evidence where id=evidence_id)<>1460 then
   raise exception 'Net profit or Owner 20 percent calculation mismatch';
 end if;
 begin
  update public.owner_verified_profit_evidence set refunds=0 where id=evidence_id;
  raise exception 'Expected immutable ledger update rejection';
 exception when others then if sqlerrm='Expected immutable ledger update rejection' then raise; end if;
 end;
 begin
  delete from public.owner_verified_profit_evidence where id=evidence_id;
  raise exception 'Expected immutable ledger delete rejection';
 exception when others then if sqlerrm='Expected immutable ledger delete rejection' then raise; end if;
 end;
end $$;

select set_config('request.jwt.claim.sub','00000000-0000-4000-8000-000000000001',false);
select set_config('request.jwt.claim.role','authenticated',false);
do $$
declare summary jsonb;
begin
 summary:=public.owner_get_verified_profit_summary();
 if summary->>'status'<>'VERIFIED' then raise exception 'Owner summary should be VERIFIED'; end if;
 if summary#>>'{currency_totals,BDT,distributable_net_profit}'<>'7300.00'
   or summary#>>'{currency_totals,BDT,owner_allocation}'<>'1460.00' then
   raise exception 'Owner summary totals mismatch: %',summary;
 end if;
 if summary#>>'{available_owner_withdrawal,BDT}'<>'0' then
   raise exception 'Withdrawal must remain zero';
 end if;
end $$;

select set_config('request.jwt.claim.sub','00000000-0000-4000-8000-000000000002',false);
do $$
begin
 begin
  perform public.owner_get_verified_profit_summary();
  raise exception 'Expected Admin access rejection';
 exception when others then if sqlerrm='Expected Admin access rejection' then raise; end if;
 end;
end $$;

-- A payment event without signature verification must not be recognized.
insert into public.customer_orders values
 ('10000000-0000-4000-8000-000000000002','settled','settled','BDT',500);
insert into public.payment_events values
 ('20000000-0000-4000-8000-000000000002','10000000-0000-4000-8000-000000000002',
  'synthetic_test_provider','test-event-2','test-txn-2','capture','verified',500,'BDT',false,repeat('b',64),now());
select set_config('request.jwt.claim.role','service_role',false);
do $$
begin
 begin
  perform mwvip_private.post_verified_profit_evidence(
   '20000000-0000-4000-8000-000000000002',0,0,0,0,0,0,0,0,'{}'::jsonb,'profit-evidence-test-0002');
  raise exception 'Expected unverified signature rejection';
 exception when others then if sqlerrm='Expected unverified signature rejection' then raise; end if;
 end;
end $$;
