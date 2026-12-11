-- OWNER verified settlement and distributable-profit evidence ledger.
-- Additive proposal only. Never apply to a hosted project without backup/restore,
-- disposable acceptance, migration review and the explicit migration approval.
create schema if not exists mwvip_private;

create table if not exists public.owner_verified_profit_evidence (
  id uuid primary key default gen_random_uuid(),
  owner_user_id uuid not null references auth.users(id) on delete restrict,
  source_order_id uuid not null references public.customer_orders(id) on delete restrict,
  payment_event_id uuid not null unique references public.payment_events(id) on delete restrict,
  provider text not null,
  provider_event_id text not null,
  provider_transaction_ref text not null,
  settlement_payload_sha256 text not null check (settlement_payload_sha256 ~ '^[0-9a-f]{64}$'),
  currency text not null check (currency in ('BDT','USD')),
  settled_gross numeric(18,2) not null check (settled_gross > 0),
  refunds numeric(18,2) not null default 0 check (refunds >= 0),
  chargebacks numeric(18,2) not null default 0 check (chargebacks >= 0),
  payment_fees numeric(18,2) not null default 0 check (payment_fees >= 0),
  direct_delivery_costs numeric(18,2) not null default 0 check (direct_delivery_costs >= 0),
  operating_costs numeric(18,2) not null default 0 check (operating_costs >= 0),
  tax_legal_reserve numeric(18,2) not null default 0 check (tax_legal_reserve >= 0),
  protected_member_liabilities numeric(18,2) not null default 0 check (protected_member_liabilities >= 0),
  required_refund_reserve numeric(18,2) not null default 0 check (required_refund_reserve >= 0),
  distributable_net_profit numeric(18,2) generated always as (
    greatest(0::numeric, settled_gross - refunds - chargebacks - payment_fees
      - direct_delivery_costs - operating_costs - tax_legal_reserve
      - protected_member_liabilities - required_refund_reserve)
  ) stored,
  owner_allocation numeric(18,2) generated always as (
    round(greatest(0::numeric, settled_gross - refunds - chargebacks - payment_fees
      - direct_delivery_costs - operating_costs - tax_legal_reserve
      - protected_member_liabilities - required_refund_reserve) * 0.20, 2)
  ) stored,
  evidence_manifest jsonb not null check (jsonb_typeof(evidence_manifest)='object'),
  idempotency_key text not null unique check (length(btrim(idempotency_key)) between 8 and 180),
  recorded_at timestamptz not null default now()
);
create index if not exists owner_verified_profit_owner_recorded_idx
  on public.owner_verified_profit_evidence(owner_user_id,recorded_at desc);
create index if not exists owner_verified_profit_currency_recorded_idx
  on public.owner_verified_profit_evidence(currency,recorded_at desc);

alter table public.owner_verified_profit_evidence enable row level security;
revoke all on public.owner_verified_profit_evidence from public,anon,authenticated;
revoke all on public.owner_verified_profit_evidence from service_role;

create or replace function mwvip_private.reject_owner_profit_evidence_mutation()
returns trigger language plpgsql security definer set search_path=''
as $$
begin
  raise exception 'Owner verified profit evidence is append-only; corrections require a new compensating evidence record';
end;
$$;
revoke all on function mwvip_private.reject_owner_profit_evidence_mutation() from public,anon,authenticated,service_role;
drop trigger if exists owner_verified_profit_evidence_immutable on public.owner_verified_profit_evidence;
create trigger owner_verified_profit_evidence_immutable
before update or delete on public.owner_verified_profit_evidence
for each row execute function mwvip_private.reject_owner_profit_evidence_mutation();

create or replace function mwvip_private.post_verified_profit_evidence(
  p_payment_event_id uuid,
  p_refunds numeric default 0,
  p_chargebacks numeric default 0,
  p_payment_fees numeric default 0,
  p_direct_delivery_costs numeric default 0,
  p_operating_costs numeric default 0,
  p_tax_legal_reserve numeric default 0,
  p_protected_member_liabilities numeric default 0,
  p_required_refund_reserve numeric default 0,
  p_evidence_manifest jsonb default '{}'::jsonb,
  p_idempotency_key text default null
) returns jsonb
language plpgsql security definer set search_path=''
as $$
declare
  v_event public.payment_events%rowtype;
  v_order public.customer_orders%rowtype;
  v_owner uuid;
  v_id uuid;
  v_existing public.owner_verified_profit_evidence%rowtype;
begin
  if coalesce(current_setting('request.jwt.claim.role',true),'') <> 'service_role'
     and current_user <> 'service_role' then
    raise exception 'Trusted settlement service role required';
  end if;
  if p_payment_event_id is null
     or coalesce(length(btrim(p_idempotency_key)),0) not between 8 and 180 then
    raise exception 'Payment event and idempotency key are required';
  end if;
  if jsonb_typeof(coalesce(p_evidence_manifest,'{}'::jsonb)) <> 'object' then
    raise exception 'Evidence manifest must be a JSON object';
  end if;
  if jsonb_typeof(coalesce(p_evidence_manifest->'deduction_evidence','[]'::jsonb)) <> 'array' then
    raise exception 'Deduction evidence must be a JSON array';
  end if;
  if exists(
    select 1 from jsonb_array_elements(coalesce(p_evidence_manifest->'deduction_evidence','[]'::jsonb)) as evidence(item)
    where jsonb_typeof(item)<>'object'
      or coalesce(item->>'sha256','') !~ '^[0-9a-f]{64}$'
      or length(btrim(coalesce(item->>'ref',''))) < 3
  ) then
    raise exception 'Each deduction evidence reference must include a SHA-256 hash and non-secret reference';
  end if;
  if (coalesce(p_refunds,0)+coalesce(p_chargebacks,0)+coalesce(p_payment_fees,0)
      +coalesce(p_direct_delivery_costs,0)+coalesce(p_operating_costs,0)
      +coalesce(p_tax_legal_reserve,0)+coalesce(p_protected_member_liabilities,0)
      +coalesce(p_required_refund_reserve,0)) > 0
     and jsonb_array_length(coalesce(p_evidence_manifest->'deduction_evidence','[]'::jsonb)) = 0 then
    raise exception 'Deduction evidence references are required when costs or reserves are recorded';
  end if;
  if least(coalesce(p_refunds,0),coalesce(p_chargebacks,0),coalesce(p_payment_fees,0),
      coalesce(p_direct_delivery_costs,0),coalesce(p_operating_costs,0),
      coalesce(p_tax_legal_reserve,0),coalesce(p_protected_member_liabilities,0),
      coalesce(p_required_refund_reserve,0)) < 0
     or p_refunds is null or p_chargebacks is null or p_payment_fees is null
     or p_direct_delivery_costs is null or p_operating_costs is null
     or p_tax_legal_reserve is null or p_protected_member_liabilities is null
     or p_required_refund_reserve is null then
    raise exception 'All deductions must be explicit non-negative amounts';
  end if;

  select * into v_event from public.payment_events
   where id=p_payment_event_id for update;
  if not found or v_event.event_status <> 'verified'
     or v_event.signature_verified is not true or v_event.verified_at is null
     or v_event.payload_sha256 is null or v_event.provider_transaction_ref is null then
    raise exception 'Verified provider settlement evidence is missing or incomplete';
  end if;
  select * into v_order from public.customer_orders
   where id=v_event.order_id for update;
  if not found or v_order.payment_status <> 'settled' or v_order.status <> 'settled'
     or v_order.currency <> v_event.currency or v_order.customer_amount <> v_event.amount then
    raise exception 'Customer order is not fully settled or does not reconcile to provider evidence';
  end if;
  select user_id into v_owner from public.user_roles where role='OWNER';
  if v_owner is null or (select count(*) from public.user_roles where role='OWNER') <> 1 then
    raise exception 'Exactly one canonical OWNER role is required';
  end if;

  select * into v_existing from public.owner_verified_profit_evidence
   where idempotency_key=p_idempotency_key;
  if found then
    if v_existing.payment_event_id=p_payment_event_id
       and v_existing.refunds=p_refunds and v_existing.chargebacks=p_chargebacks
       and v_existing.payment_fees=p_payment_fees
       and v_existing.direct_delivery_costs=p_direct_delivery_costs
       and v_existing.operating_costs=p_operating_costs
       and v_existing.tax_legal_reserve=p_tax_legal_reserve
       and v_existing.protected_member_liabilities=p_protected_member_liabilities
       and v_existing.required_refund_reserve=p_required_refund_reserve
       and v_existing.evidence_manifest=p_evidence_manifest then
      return jsonb_build_object('evidence_id',v_existing.id,'duplicate',true);
    end if;
    raise exception 'Idempotency key collision with different evidence payload';
  end if;

  insert into public.owner_verified_profit_evidence(
    owner_user_id,source_order_id,payment_event_id,provider,provider_event_id,
    provider_transaction_ref,settlement_payload_sha256,currency,settled_gross,
    refunds,chargebacks,payment_fees,direct_delivery_costs,operating_costs,
    tax_legal_reserve,protected_member_liabilities,required_refund_reserve,
    evidence_manifest,idempotency_key
  ) values (
    v_owner,v_order.id,v_event.id,v_event.provider,v_event.provider_event_id,
    v_event.provider_transaction_ref,v_event.payload_sha256,v_event.currency,v_event.amount,
    p_refunds,p_chargebacks,p_payment_fees,p_direct_delivery_costs,p_operating_costs,
    p_tax_legal_reserve,p_protected_member_liabilities,p_required_refund_reserve,
    p_evidence_manifest,p_idempotency_key
  ) returning id into v_id;

  insert into public.business_audit_events(
    actor_kind,entity_type,entity_id,action,after_state,reason_code
  ) values (
    'SYSTEM','owner_verified_profit_evidence',v_id,'verified_settlement_profit_recorded',
    jsonb_build_object('currency',v_event.currency,'source_order_id',v_order.id,
      'payment_event_id',v_event.id,'settlement_payload_sha256',v_event.payload_sha256),
    'verified_settlement_and_reconciled_evidence'
  );
  return jsonb_build_object('evidence_id',v_id,'duplicate',false);
end;
$$;
revoke all on function mwvip_private.post_verified_profit_evidence(uuid,numeric,numeric,numeric,numeric,numeric,numeric,numeric,numeric,jsonb,text)
  from public,anon,authenticated;
grant usage on schema mwvip_private to service_role;
grant execute on function mwvip_private.post_verified_profit_evidence(uuid,numeric,numeric,numeric,numeric,numeric,numeric,numeric,numeric,jsonb,text)
  to service_role;

create or replace function public.owner_get_verified_profit_summary()
returns jsonb language plpgsql stable security definer set search_path=''
as $$
declare
  v_owner uuid := auth.uid();
  v_result jsonb;
begin
  if v_owner is null or not exists(
    select 1 from public.user_roles where user_id=v_owner and role='OWNER'
  ) then
    raise exception 'Verified OWNER access required';
  end if;

  select jsonb_build_object(
    'status',case when count(*)=0 then 'NOT_VERIFIED' else 'VERIFIED' end,
    'currency_totals',coalesce((
      select jsonb_object_agg(c.currency,jsonb_build_object(
        'settled_gross',c.gross,'refunds',c.refunds,'chargebacks',c.chargebacks,
        'payment_fees',c.fees,'direct_delivery_costs',c.delivery,
        'operating_costs',c.operating,'tax_legal_reserve',c.tax_reserve,
        'protected_member_liabilities',c.member_liability,'required_refund_reserve',c.refund_reserve,
        'distributable_net_profit',c.net_profit,'owner_allocation',c.owner_allocation,
        'evidence_count',c.evidence_count
      )) from (
        select currency,sum(settled_gross) gross,sum(refunds) refunds,
          sum(chargebacks) chargebacks,sum(payment_fees) fees,
          sum(direct_delivery_costs) delivery,sum(operating_costs) operating,
          sum(tax_legal_reserve) tax_reserve,sum(protected_member_liabilities) member_liability,
          sum(required_refund_reserve) refund_reserve,sum(distributable_net_profit) net_profit,
          sum(owner_allocation) owner_allocation,count(*) evidence_count
        from public.owner_verified_profit_evidence where owner_user_id=v_owner group by currency
      ) c
    ),'{}'::jsonb),
    'available_owner_withdrawal',jsonb_build_object('BDT',0,'USD',0),
    'withdrawal_status','SEPARATE_SETTLEMENT_AND_OWNER_APPROVAL_REQUIRED',
    'evidence',coalesce((
      select jsonb_agg(jsonb_build_object(
        'evidence_id',e.id,'order_id',e.source_order_id,'payment_event_id',e.payment_event_id,
        'provider',e.provider,'provider_event_id',e.provider_event_id,
        'provider_transaction_ref',e.provider_transaction_ref,
        'settlement_payload_sha256',e.settlement_payload_sha256,'currency',e.currency,
        'settled_gross',e.settled_gross,'refunds',e.refunds,'chargebacks',e.chargebacks,
        'payment_fees',e.payment_fees,'direct_delivery_costs',e.direct_delivery_costs,
        'operating_costs',e.operating_costs,'tax_legal_reserve',e.tax_legal_reserve,
        'protected_member_liabilities',e.protected_member_liabilities,
        'required_refund_reserve',e.required_refund_reserve,
        'distributable_net_profit',e.distributable_net_profit,
        'owner_allocation',e.owner_allocation,'recorded_at',e.recorded_at
      ) order by e.recorded_at desc) from (
        select * from public.owner_verified_profit_evidence
        where owner_user_id=v_owner order by recorded_at desc limit 50
      ) e
    ),'[]'::jsonb)
  ) into v_result
  from public.owner_verified_profit_evidence
  where owner_user_id=v_owner;
  return v_result;
end;
$$;
revoke all on function public.owner_get_verified_profit_summary() from public,anon;
grant execute on function public.owner_get_verified_profit_summary() to authenticated;

comment on table public.owner_verified_profit_evidence is
  'Append-only OWNER profit evidence. Rows require a signed verified payment event and a fully settled matching customer order. Not a payout ledger.';

         or length(btrim(coalesce(item->>'ref',''))) < 3
     ) then
    raise exception 'Each deduction evidence reference must include a SHA-256 hash and non-secret reference';
  end if;
  if (coalesce(p_refunds,0)+coalesce(p_chargebacks,0)+coalesce(p_payment_fees,0)
      +coalesce(p_direct_delivery_costs,0)+coalesce(p_operating_costs,0)
      +coalesce(p_tax_legal_reserve,0)+coalesce(p_protected_member_liabilities,0)
      +coalesce(p_required_refund_reserve,0)) > 0
     and (jsonb_typeof(p_evidence_manifest->'deduction_evidence') <> 'array'
       or jsonb_array_length(p_evidence_manifest->'deduction_evidence') = 0) then
    raise exception 'Deduction evidence references are required when costs or reserves are recorded';
  end if;
  if least(coalesce(p_refunds,0),coalesce(p_chargebacks,0),coalesce(p_payment_fees,0),
      coalesce(p_direct_delivery_costs,0),coalesce(p_operating_costs,0),
      coalesce(p_tax_legal_reserve,0),coalesce(p_protected_member_liabilities,0),
      coalesce(p_required_refund_reserve,0)) < 0
     or p_refunds is null or p_chargebacks is null or p_payment_fees is null
     or p_direct_delivery_costs is null or p_operating_costs is null
     or p_tax_legal_reserve is null or p_protected_member_liabilities is null
     or p_required_refund_reserve is null then
    raise exception 'All deductions must be explicit non-negative amounts';
  end if;

  select * into v_event from public.payment_events
   where id=p_payment_event_id for update;
  if not found or v_event.event_status <> 'verified'
     or v_event.signature_verified is not true or v_event.verified_at is null
     or v_event.payload_sha256 is null or v_event.provider_transaction_ref is null then
    raise exception 'Verified provider settlement evidence is missing or incomplete';
  end if;
  select * into v_order from public.customer_orders
   where id=v_event.order_id for update;
  if not found or v_order.payment_status <> 'settled' or v_order.status <> 'settled'
     or v_order.currency <> v_event.currency or v_order.customer_amount <> v_event.amount then
    raise exception 'Customer order is not fully settled or does not reconcile to provider evidence';
  end if;
  select user_id into v_owner from public.user_roles where role='OWNER';
  if v_owner is null or (select count(*) from public.user_roles where role='OWNER') <> 1 then
    raise exception 'Exactly one canonical OWNER role is required';
  end if;

  select * into v_existing from public.owner_verified_profit_evidence
   where idempotency_key=p_idempotency_key;
  if found then
    if v_existing.payment_event_id=p_payment_event_id
       and v_existing.refunds=p_refunds and v_existing.chargebacks=p_chargebacks
       and v_existing.payment_fees=p_payment_fees
       and v_existing.direct_delivery_costs=p_direct_delivery_costs
       and v_existing.operating_costs=p_operating_costs
       and v_existing.tax_legal_reserve=p_tax_legal_reserve
       and v_existing.protected_member_liabilities=p_protected_member_liabilities
       and v_existing.required_refund_reserve=p_required_refund_reserve
       and v_existing.evidence_manifest=p_evidence_manifest then
      return jsonb_build_object('evidence_id',v_existing.id,'duplicate',true);
    end if;
    raise exception 'Idempotency key collision with different evidence payload';
  end if;

  insert into public.owner_verified_profit_evidence(
    owner_user_id,source_order_id,payment_event_id,provider,provider_event_id,
    provider_transaction_ref,settlement_payload_sha256,currency,settled_gross,
    refunds,chargebacks,payment_fees,direct_delivery_costs,operating_costs,
    tax_legal_reserve,protected_member_liabilities,required_refund_reserve,
    evidence_manifest,idempotency_key
  ) values (
    v_owner,v_order.id,v_event.id,v_event.provider,v_event.provider_event_id,
    v_event.provider_transaction_ref,v_event.payload_sha256,v_event.currency,v_event.amount,
    p_refunds,p_chargebacks,p_payment_fees,p_direct_delivery_costs,p_operating_costs,
    p_tax_legal_reserve,p_protected_member_liabilities,p_required_refund_reserve,
    p_evidence_manifest,p_idempotency_key
  ) returning id into v_id;

  insert into public.business_audit_events(
    actor_kind,entity_type,entity_id,action,after_state,reason_code
  ) values (
    'SYSTEM','owner_verified_profit_evidence',v_id,'verified_settlement_profit_recorded',
    jsonb_build_object('currency',v_event.currency,'source_order_id',v_order.id,
      'payment_event_id',v_event.id,'settlement_payload_sha256',v_event.payload_sha256),
    'verified_settlement_and_reconciled_evidence'
  );
  return jsonb_build_object('evidence_id',v_id,'duplicate',false);
end;
$$;
revoke all on function mwvip_private.post_verified_profit_evidence(uuid,numeric,numeric,numeric,numeric,numeric,numeric,numeric,numeric,jsonb,text)
  from public,anon,authenticated;
grant usage on schema mwvip_private to service_role;
grant execute on function mwvip_private.post_verified_profit_evidence(uuid,numeric,numeric,numeric,numeric,numeric,numeric,numeric,numeric,jsonb,text)
  to service_role;

create or replace function public.owner_get_verified_profit_summary()
returns jsonb language plpgsql stable security definer set search_path=''
as $$
declare
  v_owner uuid := auth.uid();
  v_result jsonb;
begin
  if v_owner is null or not exists(
    select 1 from public.user_roles where user_id=v_owner and role='OWNER'
  ) then
    raise exception 'Verified OWNER access required';
  end if;

  select jsonb_build_object(
    'status',case when count(*)=0 then 'NOT_VERIFIED' else 'VERIFIED' end,
    'currency_totals',coalesce((
      select jsonb_object_agg(c.currency,jsonb_build_object(
        'settled_gross',c.gross,'refunds',c.refunds,'chargebacks',c.chargebacks,
        'payment_fees',c.fees,'direct_delivery_costs',c.delivery,
        'operating_costs',c.operating,'tax_legal_reserve',c.tax_reserve,
        'protected_member_liabilities',c.member_liability,'required_refund_reserve',c.refund_reserve,
        'distributable_net_profit',c.net_profit,'owner_allocation',c.owner_allocation,
        'evidence_count',c.evidence_count
      )) from (
        select currency,sum(settled_gross) gross,sum(refunds) refunds,
          sum(chargebacks) chargebacks,sum(payment_fees) fees,
          sum(direct_delivery_costs) delivery,sum(operating_costs) operating,
          sum(tax_legal_reserve) tax_reserve,sum(protected_member_liabilities) member_liability,
          sum(required_refund_reserve) refund_reserve,sum(distributable_net_profit) net_profit,
          sum(owner_allocation) owner_allocation,count(*) evidence_count
        from public.owner_verified_profit_evidence where owner_user_id=v_owner group by currency
      ) c
    ),'{}'::jsonb),
    'available_owner_withdrawal',jsonb_build_object('BDT',0,'USD',0),
    'withdrawal_status','SEPARATE_SETTLEMENT_AND_OWNER_APPROVAL_REQUIRED',
    'evidence',coalesce((
      select jsonb_agg(jsonb_build_object(
        'evidence_id',e.id,'order_id',e.source_order_id,'payment_event_id',e.payment_event_id,
        'provider',e.provider,'provider_event_id',e.provider_event_id,
        'provider_transaction_ref',e.provider_transaction_ref,
        'settlement_payload_sha256',e.settlement_payload_sha256,'currency',e.currency,
        'settled_gross',e.settled_gross,'refunds',e.refunds,'chargebacks',e.chargebacks,
        'payment_fees',e.payment_fees,'direct_delivery_costs',e.direct_delivery_costs,
        'operating_costs',e.operating_costs,'tax_legal_reserve',e.tax_legal_reserve,
        'protected_member_liabilities',e.protected_member_liabilities,
        'required_refund_reserve',e.required_refund_reserve,
        'distributable_net_profit',e.distributable_net_profit,
        'owner_allocation',e.owner_allocation,'recorded_at',e.recorded_at
      ) order by e.recorded_at desc) from (
        select * from public.owner_verified_profit_evidence
        where owner_user_id=v_owner order by recorded_at desc limit 50
      ) e
    ),'[]'::jsonb)
  ) into v_result
  from public.owner_verified_profit_evidence
  where owner_user_id=v_owner;
  return v_result;
end;
$$;
revoke all on function public.owner_get_verified_profit_summary() from public,anon;
grant execute on function public.owner_get_verified_profit_summary() to authenticated;

comment on table public.owner_verified_profit_evidence is
  'Append-only OWNER profit evidence. Rows require a signed verified payment event and a fully settled matching customer order. Not a payout ledger.';
