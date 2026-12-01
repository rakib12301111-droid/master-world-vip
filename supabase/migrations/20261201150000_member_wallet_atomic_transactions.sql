-- MASTER WORLD VIP: atomic Member Wallet transaction RPCs
-- Source-only migration. Validate on disposable PostgreSQL before any Staging application.
-- No browser role can call these RPCs or write wallet_ledger directly.
-- Edge Functions must authenticate the caller and validate the business event before invoking.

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
  signed_amount numeric,
  balance_after numeric,
  duplicate boolean
)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $wallet$
declare
  prior public.wallet_ledger%rowtype;
  new_entry public.wallet_ledger%rowtype;
  v_signed_amount numeric(20,4);
  v_balance numeric(20,4);
  v_held numeric(20,4);
  v_released numeric(20,4);
begin
  if p_member_user_id is null
     or p_currency is null or p_currency not in ('BDT','USD')
     or p_amount is null or p_amount <= 0
     or p_entry_type is null or p_entry_type not in ('task_reward','refund_credit','payout_hold','payout_release')
     or p_source_type is null or length(btrim(p_source_type)) not between 2 and 80
     or p_source_id is null
     or p_idempotency_key is null or length(btrim(p_idempotency_key)) not between 1 and 200
     or (p_description is not null and length(p_description) > 500) then
    raise exception 'Invalid Member Wallet transaction input';
  end if;

  if not exists (
    select 1 from public.user_roles r
    where r.user_id = p_member_user_id and r.role = 'MEMBER'
  ) then
    raise exception 'Wallet transactions require a mapped MEMBER account';
  end if;

  -- Serialize all balance-affecting writes for this member/currency.
  perform pg_advisory_xact_lock(hashtextextended(p_member_user_id::text || ':' || p_currency, 0));

  v_signed_amount := case
    when p_entry_type in ('task_reward','refund_credit','payout_release') then p_amount
    else -p_amount
  end;

  select l.* into prior
    from public.wallet_ledger l
   where l.idempotency_key = p_idempotency_key;

  if found then
    if prior.account_type <> 'MEMBER_WALLET'
       or prior.account_user_id <> p_member_user_id
       or prior.currency <> p_currency
       or prior.amount <> v_signed_amount
       or prior.entry_type <> p_entry_type
       or prior.source_type <> p_source_type
       or prior.source_id <> p_source_id then
      raise exception 'Wallet idempotency key conflicts with a different transaction';
    end if;

    select coalesce(sum(l.amount), 0)::numeric(20,4) into v_balance
      from public.wallet_ledger l
     where l.account_type = 'MEMBER_WALLET'
       and l.account_user_id = p_member_user_id
       and l.currency = p_currency;

    return query select prior.id, prior.amount, v_balance, true;
    return;
  end if;

  select coalesce(sum(l.amount), 0)::numeric(20,4) into v_balance
    from public.wallet_ledger l
   where l.account_type = 'MEMBER_WALLET'
     and l.account_user_id = p_member_user_id
     and l.currency = p_currency;

  if p_entry_type = 'payout_hold' then
    if v_balance < p_amount then
      raise exception 'Insufficient available Member Wallet balance';
    end if;
  elsif p_entry_type = 'payout_release' then
    select
      coalesce(sum(case when l.entry_type = 'payout_hold' then -l.amount else 0 end), 0),
      coalesce(sum(case when l.entry_type = 'payout_release' then l.amount else 0 end), 0)
      into v_held, v_released
      from public.wallet_ledger l
     where l.account_type = 'MEMBER_WALLET'
       and l.account_user_id = p_member_user_id
       and l.currency = p_currency
       and l.source_type = p_source_type
       and l.source_id = p_source_id;

    if coalesce(v_held,0) - coalesce(v_released,0) < p_amount then
      raise exception 'Payout release exceeds the outstanding hold for this payout';
    end if;
  end if;

  insert into public.wallet_ledger(
    account_type, account_user_id, currency, amount, entry_type,
    source_type, source_id, idempotency_key, description
  ) values (
    'MEMBER_WALLET', p_member_user_id, p_currency, v_signed_amount, p_entry_type,
    p_source_type, p_source_id, p_idempotency_key, p_description
  ) returning * into new_entry;

  v_balance := v_balance + v_signed_amount;
  return query select new_entry.id, new_entry.amount, v_balance, false;
end;
$wallet$;

create or replace function mwvip_private.get_member_wallet_balances(
  p_member_user_id uuid
)
returns table (
  currency text,
  ledger_balance numeric
)
language plpgsql
security definer
set search_path = pg_catalog, public, mwvip_private
as $balance$
begin
  if p_member_user_id is null then
    raise exception 'Member user ID is required';
  end if;
  if not exists (
    select 1 from public.user_roles r
    where r.user_id = p_member_user_id and r.role = 'MEMBER'
  ) then
    raise exception 'Wallet balance is available only for a mapped MEMBER account';
  end if;

  return query
  select c.currency,
         coalesce(sum(l.amount), 0)::numeric(20,4) as ledger_balance
    from (values ('BDT'::text), ('USD'::text)) as c(currency)
    left join public.wallet_ledger l
      on l.account_type = 'MEMBER_WALLET'
     and l.account_user_id = p_member_user_id
     and l.currency = c.currency
   group by c.currency
   order by c.currency;
end;
$balance$;

revoke all on function mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text)
  from public, anon, authenticated;
grant execute on function mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text)
  to service_role;

revoke all on function mwvip_private.get_member_wallet_balances(uuid)
  from public, anon, authenticated;
grant execute on function mwvip_private.get_member_wallet_balances(uuid)
  to service_role;

comment on function mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text) is
  'Atomic, idempotent server-only Member Wallet posting. Credits task rewards/refunds, debits payout holds, and releases only the matching outstanding payout hold. Does not execute a real payout.';
comment on function mwvip_private.get_member_wallet_balances(uuid) is
  'Server-only BDT/USD Member Wallet ledger balance read. Edge Function must authorize the requesting member before returning the result.';
