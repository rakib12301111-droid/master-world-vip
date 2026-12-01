-- Atomic, append-only Member Wallet operations. This migration defines database primitives only;
-- callers must validate the authenticated session and the source business event in a server wrapper.

create or replace function mwvip_private.post_member_wallet_transaction(
  p_member_user_id uuid,
  p_currency text,
  p_amount numeric,
  p_entry_type text,
  p_source_type text,
  p_source_id uuid,
  p_idempotency_key text,
  p_description text default null
)
returns table (
  entry_id uuid,
  duplicate boolean,
  signed_amount numeric,
  balance_after numeric
)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $wallet_post$
declare
  existing_entry public.wallet_ledger%rowtype;
  next_amount numeric(20,4);
  current_balance numeric(20,4);
  outstanding_hold numeric(20,4);
  inserted_id uuid;
begin
  if p_member_user_id is null
     or p_currency is null or p_currency not in ('BDT','USD')
     or p_amount is null or p_amount <= 0
     or p_entry_type is null or p_entry_type not in ('task_reward','refund_credit','payout_hold','payout_release')
     or p_source_type is null or length(btrim(p_source_type)) not between 2 and 80
     or p_source_id is null
     or p_idempotency_key is null or length(btrim(p_idempotency_key)) not between 8 and 180 then
    raise exception 'Invalid Member Wallet transaction input';
  end if;

  if not exists (
    select 1 from public.user_roles r
    where r.user_id = p_member_user_id and r.role = 'MEMBER'
  ) then
    raise exception 'Wallet account must belong to a mapped MEMBER';
  end if;

  perform pg_advisory_xact_lock(hashtextextended(
    p_member_user_id::text || ':' || p_currency, 0
  ));

  next_amount := case when p_entry_type = 'payout_hold' then -p_amount else p_amount end;

  select * into existing_entry
  from public.wallet_ledger l
  where l.idempotency_key = btrim(p_idempotency_key);

  if found then
    if existing_entry.account_type <> 'MEMBER_WALLET'
       or existing_entry.account_user_id <> p_member_user_id
       or existing_entry.currency <> p_currency
       or existing_entry.amount <> next_amount
       or existing_entry.entry_type <> p_entry_type
       or existing_entry.source_type <> btrim(p_source_type)
       or existing_entry.source_id <> p_source_id then
      raise exception 'Wallet idempotency key conflicts with an existing transaction';
    end if;

    select coalesce(sum(l.amount), 0) into current_balance
    from public.wallet_ledger l
    where l.account_type = 'MEMBER_WALLET'
      and l.account_user_id = p_member_user_id
      and l.currency = p_currency;

    return query select existing_entry.id, true, existing_entry.amount, current_balance;
    return;
  end if;

  select coalesce(sum(l.amount), 0) into current_balance
  from public.wallet_ledger l
  where l.account_type = 'MEMBER_WALLET'
    and l.account_user_id = p_member_user_id
    and l.currency = p_currency;

  if p_entry_type = 'payout_hold' and current_balance < p_amount then
    raise exception 'Insufficient available wallet balance for payout hold';
  end if;

  if p_entry_type = 'payout_release' then
    select coalesce(-sum(l.amount), 0) into outstanding_hold
    from public.wallet_ledger l
    where l.account_type = 'MEMBER_WALLET'
      and l.account_user_id = p_member_user_id
      and l.currency = p_currency
      and l.source_type = btrim(p_source_type)
      and l.source_id = p_source_id
      and l.entry_type in ('payout_hold','payout_release');

    if p_amount > outstanding_hold then
      raise exception 'Payout release exceeds the outstanding hold';
    end if;
  end if;

  insert into public.wallet_ledger(
    account_type, account_user_id, currency, amount, entry_type,
    source_type, source_id, idempotency_key, description
  ) values (
    'MEMBER_WALLET', p_member_user_id, p_currency, next_amount, p_entry_type,
    btrim(p_source_type), p_source_id, btrim(p_idempotency_key), p_description
  )
  returning id into inserted_id;

  select coalesce(sum(l.amount), 0) into current_balance
  from public.wallet_ledger l
  where l.account_type = 'MEMBER_WALLET'
    and l.account_user_id = p_member_user_id
    and l.currency = p_currency;

  return query select inserted_id, false, next_amount, current_balance;
end;
$wallet_post$;

create or replace function mwvip_private.get_member_wallet_balances(p_member_user_id uuid)
returns table(currency text, ledger_balance numeric)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $wallet_balance$
begin
  if p_member_user_id is null then
    raise exception 'Member user id is required';
  end if;
  if not exists (
    select 1 from public.user_roles r
    where r.user_id = p_member_user_id and r.role = 'MEMBER'
  ) then
    raise exception 'Wallet account must belong to a mapped MEMBER';
  end if;

  return query
  select currencies.currency,
         coalesce(sum(l.amount), 0)::numeric as ledger_balance
  from (values ('BDT'::text), ('USD'::text)) as currencies(currency)
  left join public.wallet_ledger l
    on l.account_type = 'MEMBER_WALLET'
   and l.account_user_id = p_member_user_id
   and l.currency = currencies.currency
  group by currencies.currency
  order by currencies.currency;
end;
$wallet_balance$;

revoke all on function mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text) from public, anon, authenticated;
grant execute on function mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text) to service_role;

revoke all on function mwvip_private.get_member_wallet_balances(uuid) from public, anon, authenticated;
grant execute on function mwvip_private.get_member_wallet_balances(uuid) to service_role;

comment on function mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text)
is 'Service-role-only atomic Member Wallet ledger posting with per-member serialization, idempotency, no-overdraft payout holds and bounded hold releases. Server wrapper must verify source business events.';
comment on function mwvip_private.get_member_wallet_balances(uuid)
is 'Service-role-only BDT/USD balance read for a mapped MEMBER; balance is derived from the append-only ledger.';
