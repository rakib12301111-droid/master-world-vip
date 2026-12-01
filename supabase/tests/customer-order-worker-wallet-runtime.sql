-- Retest approved-quote guard: unquoted orders cannot create profit or enter the worker queue.
\set ON_ERROR_STOP on

-- The workflow creates isolated auth.users and user_roles fixtures before applying the migration.
do $$
declare
  t text;
begin
  foreach t in array array[
    'customer_orders','payment_events','worker_jobs','worker_assignments',
    'wallet_ledger','admin_profit_ledger','refund_reserve_ledger','business_audit_events','payment_method_catalog'
  ] loop
    if not coalesce((select relrowsecurity and relforcerowsecurity
                     from pg_class where oid = format('public.%I', t)::regclass), false) then
      raise exception 'RLS is not enabled and forced on %', t;
    end if;
    if has_table_privilege('anon', format('public.%I', t), 'SELECT')
       or has_table_privilege('authenticated', format('public.%I', t), 'SELECT') then
      raise exception 'Browser role unexpectedly has SELECT on %', t;
    end if;
    if not has_table_privilege('service_role', format('public.%I', t), 'SELECT')
       or not has_table_privilege('service_role', format('public.%I', t), 'INSERT') then
      raise exception 'service_role lacks expected access on %', t;
    end if;
  end loop;
  if has_schema_privilege('authenticated', 'mwvip_private', 'USAGE')
     or has_schema_privilege('anon', 'mwvip_private', 'USAGE') then
    raise exception 'Private RPC schema is exposed to browser roles';
  end if;
  if not has_schema_privilege('service_role', 'mwvip_private', 'USAGE') then
    raise exception 'service_role cannot use private RPC schema';
  end if;
  if has_function_privilege('authenticated', 'mwvip_private.claim_next_worker_job(uuid,integer)', 'EXECUTE')
     or has_function_privilege('anon', 'mwvip_private.claim_next_worker_job(uuid,integer)', 'EXECUTE')
     or not has_function_privilege('service_role', 'mwvip_private.claim_next_worker_job(uuid,integer)', 'EXECUTE') then
    raise exception 'Worker claim RPC grants are incorrect';
  end if;
  if has_function_privilege('authenticated', 'mwvip_private.recover_expired_worker_jobs(integer)', 'EXECUTE')
     or has_function_privilege('anon', 'mwvip_private.recover_expired_worker_jobs(integer)', 'EXECUTE')
     or not has_function_privilege('service_role', 'mwvip_private.recover_expired_worker_jobs(integer)', 'EXECUTE') then
    raise exception 'Expired lease recovery RPC grants are incorrect';
  end if;
  if has_function_privilege('authenticated', 'mwvip_private.verify_and_record_payment(uuid,text,text,text,text,numeric,text,text,text)', 'EXECUTE')
     or has_function_privilege('anon', 'mwvip_private.verify_and_record_payment(uuid,text,text,text,text,numeric,text,text,text)', 'EXECUTE')
     or not has_function_privilege('service_role', 'mwvip_private.verify_and_record_payment(uuid,text,text,text,text,numeric,text,text,text)', 'EXECUTE') then
    raise exception 'Verified payment RPC grants are incorrect';
  end if;
  if (select count(*) from public.payment_method_catalog) < 5 then
    raise exception 'Expected multiple payment methods in the registry';
  end if;
  if exists (select 1 from public.payment_method_catalog where enabled or status <> 'disabled') then
    raise exception 'A payment method was enabled before sandbox and owner approval';
  end if;
  if has_table_privilege('anon', 'public.payment_method_catalog', 'SELECT')
     or has_table_privilege('authenticated', 'public.payment_method_catalog', 'SELECT')
     or not has_table_privilege('service_role', 'public.payment_method_catalog', 'SELECT') then
    raise exception 'Payment method catalog grants are incorrect';
  end if;
end;
$$;

-- Exact role/member and funded order fixture.
insert into auth.users(id, email)
values ('10000000-0000-4000-8000-000000000001', 'member-fixture@example.invalid');
insert into public.user_roles(user_id, role)
values ('10000000-0000-4000-8000-000000000001', 'MEMBER');

insert into public.customer_orders(
  id, order_code, work_type, work_class, description, currency, customer_amount, status, payment_status
) values (
  '20000000-0000-4000-8000-000000000001', 'TEST-FUNDED-001',
  'document-processing', 'STANDARD_BDT', 'Disposable test order for worker queue validation.',
  'BDT', 1000, 'funded', 'verified'
);

insert into public.worker_jobs(
  id, order_id, assigned_member_id, status
) values (
  '30000000-0000-4000-8000-000000000001',
  '20000000-0000-4000-8000-000000000001',
  '10000000-0000-4000-8000-000000000001', 'queued'
);

-- Browser clients must not be able to read or mutate financial/order records.
do $$
begin
  if has_table_privilege('authenticated', 'public.customer_orders', 'INSERT')
     or has_table_privilege('authenticated', 'public.wallet_ledger', 'INSERT')
     or has_table_privilege('authenticated', 'public.admin_profit_ledger', 'INSERT')
     or has_table_privilege('authenticated', 'public.payment_events', 'INSERT') then
    raise exception 'Authenticated role can write server-owned business data';
  end if;
end;
$$;

insert into public.customer_orders(
  id, order_code, customer_request_id, customer_user_id, work_type, work_class,
  description, currency, customer_amount, status, payment_status
) values (
  '20000000-0000-4000-8000-000000000005', 'TEST-UNQUOTED-005',
  '40000000-0000-4000-8000-000000000005',
  '10000000-0000-4000-8000-000000000001',
  'document-processing', null, 'Unquoted request must not enter the funded worker queue.',
  null, null, 'submitted', 'unpaid'
);

insert into public.worker_jobs(
  id, order_id, assigned_member_id, status
) values (
  '30000000-0000-4000-8000-000000000005',
  '20000000-0000-4000-8000-000000000005',
  '10000000-0000-4000-8000-000000000001', 'queued'
);

-- Retry exhaustion and expired-lease recovery fixtures.
insert into public.customer_orders(
  id, order_code, work_type, work_class, description, currency,
  customer_amount, status, payment_status
) values
(
  '20000000-0000-4000-8000-000000000007', 'TEST-RETRY-007',
  'document-processing', 'STANDARD_BDT', 'Retry backoff and maximum attempts fixture.',
  'BDT', 300, 'funded', 'verified'
),
(
  '20000000-0000-4000-8000-000000000008', 'TEST-LEASE-RECOVER-008',
  'document-processing', 'STANDARD_BDT', 'Expired lease with attempts remaining.',
  'BDT', 400, 'in_progress', 'verified'
),
(
  '20000000-0000-4000-8000-000000000009', 'TEST-LEASE-EXHAUST-009',
  'document-processing', 'STANDARD_BDT', 'Expired lease after maximum attempts.',
  'BDT', 500, 'in_progress', 'verified'
);
insert into public.customer_orders(
  id, order_code, work_type, work_class, description, currency,
  customer_amount, status, payment_status
) values
(
  '20000000-0000-4000-8000-000000000010', 'TEST-PAYMENT-010',
  'document-processing', 'STANDARD_BDT', 'Awaiting first verified payment fixture.',
  'BDT', 250, 'awaiting_payment', 'unpaid'
),
(
  '20000000-0000-4000-8000-000000000011', 'TEST-PAYMENT-MISMATCH-011',
  'document-processing', 'STANDARD_BDT', 'Payment amount mismatch must be rejected.',
  'BDT', 500, 'awaiting_payment', 'unpaid'
);

insert into public.worker_jobs(
  id, order_id, assigned_member_id, status, max_attempts
) values (
  '30000000-0000-4000-8000-000000000007',
  '20000000-0000-4000-8000-000000000007',
  '10000000-0000-4000-8000-000000000001', 'failed', 2
);

insert into public.worker_jobs(
  id, order_id, assigned_member_id, status, attempt_count, max_attempts,
  lease_expires_at
) values
(
  '30000000-0000-4000-8000-000000000008',
  '20000000-0000-4000-8000-000000000008',
  '10000000-0000-4000-8000-000000000001', 'running', 1, 3, now() + interval '1 hour'
),
(
  '30000000-0000-4000-8000-000000000009',
  '20000000-0000-4000-8000-000000000009',
  '10000000-0000-4000-8000-000000000001', 'running', 3, 3, now() - interval '1 minute'
);

-- Service-only RPC atomically claims one assigned funded job.
set role service_role;
do $worker_test$
declare
  claimed record;
  second_claim record;
  action_result record;
begin
  select * into claimed
  from mwvip_private.claim_next_worker_job('10000000-0000-4000-8000-000000000001', 300);
  if claimed.job_id is distinct from '30000000-0000-4000-8000-000000000001'::uuid
     or claimed.attempt_count <> 1
     or claimed.work_type <> 'document-processing'
     or claimed.currency <> 'BDT' then
    raise exception 'First worker claim did not return expected assigned task';
  end if;

  select * into action_result
  from mwvip_private.worker_job_action(
    '10000000-0000-4000-8000-000000000001',
    '30000000-0000-4000-8000-000000000001',
    'heartbeat', 300, null, null
  );
  if action_result.job_status <> 'running'
     or action_result.order_status <> 'in_progress'
     or action_result.lease_expires_at is null then
    raise exception 'Worker heartbeat did not renew the lease';
  end if;

  select * into second_claim
  from mwvip_private.claim_next_worker_job('10000000-0000-4000-8000-000000000001', 300);
  if second_claim.job_id is not null then
    raise exception 'Active lease allowed duplicate job claim';
  end if;

  select * into action_result
  from mwvip_private.worker_job_action(
    '10000000-0000-4000-8000-000000000001',
    '30000000-0000-4000-8000-000000000001',
    'submit', 300, null, 'Disposable task result submitted for review.'
  );
  if action_result.job_status <> 'completed'
     or action_result.order_status <> 'submitted_for_review'
     or action_result.lease_expires_at is not null then
    raise exception 'Worker submit did not move the order to review safely';
  end if;

  select * into second_claim
  from mwvip_private.claim_next_worker_job('10000000-0000-4000-8000-000000000001', 300);
  if second_claim.job_id is not null then
    raise exception 'Unquoted and unpaid order entered the worker queue';
  end if;

  update public.worker_jobs
     set status = 'queued', available_at = now()
   where id = '30000000-0000-4000-8000-000000000007';

  select * into claimed
  from mwvip_private.claim_next_worker_job('10000000-0000-4000-8000-000000000001', 300);
  if claimed.job_id is distinct from '30000000-0000-4000-8000-000000000007'::uuid
     or claimed.attempt_count <> 1 then
    raise exception 'Retry fixture first claim failed';
  end if;

  select * into action_result
  from mwvip_private.worker_job_action(
    '10000000-0000-4000-8000-000000000001',
    '30000000-0000-4000-8000-000000000007',
    'fail', 300, 'TEMPORARY_FAILURE', null
  );
  if action_result.job_status <> 'retry'
     or action_result.order_status <> 'queued'
     or action_result.lease_expires_at is not null then
    raise exception 'Worker fail did not schedule a retry safely';
  end if;

  update public.worker_jobs set available_at = now()
   where id = '30000000-0000-4000-8000-000000000007';

  select * into claimed
  from mwvip_private.claim_next_worker_job('10000000-0000-4000-8000-000000000001', 300);
  if claimed.job_id is distinct from '30000000-0000-4000-8000-000000000007'::uuid
     or claimed.attempt_count <> 2 then
    raise exception 'Retry fixture second claim failed';
  end if;

  select * into action_result
  from mwvip_private.worker_job_action(
    '10000000-0000-4000-8000-000000000001',
    '30000000-0000-4000-8000-000000000007',
    'fail', 300, 'REPEATED_FAILURE', null
  );
  if action_result.job_status <> 'failed'
     or action_result.order_status <> 'disputed'
     or action_result.lease_expires_at is not null then
    raise exception 'Maximum-attempt failure did not move the order to dispute';
  end if;

  update public.worker_jobs
     set lease_expires_at = now() - interval '1 minute'
   where id = '30000000-0000-4000-8000-000000000008';

  select * into second_claim
  from mwvip_private.claim_next_worker_job('10000000-0000-4000-8000-000000000001', 300);
  if second_claim.job_id is distinct from '30000000-0000-4000-8000-000000000008'::uuid
     or second_claim.attempt_count <> 2 then
    raise exception 'Expired lease with attempts remaining was not reclaimed';
  end if;

  -- Expire the reclaimed lease again, then exercise the bounded recovery RPC.
  update public.worker_jobs
     set lease_expires_at = now() - interval '1 minute'
   where id in (
     '30000000-0000-4000-8000-000000000008',
     '30000000-0000-4000-8000-000000000009'
   );

  select * into action_result
  from mwvip_private.recover_expired_worker_jobs(10);
  if action_result.recovered_retry <> 1 or action_result.exhausted_failed <> 1 then
    raise exception 'Expired lease recovery counts were not correct';
  end if;

  select * into action_result
  from mwvip_private.verify_and_record_payment(
    '20000000-0000-4000-8000-000000000010',
    'sandbox-provider', 'sandbox-event-010', 'sandbox-txn-010',
    'payment.success', 250, 'BDT', 'payment-idem-010',
    repeat('a', 64)
  );
  if action_result.duplicate is distinct from false
     or action_result.order_status <> 'funded'
     or action_result.payment_status <> 'verified' then
    raise exception 'First verified payment did not atomically fund the order';
  end if;

  select * into action_result
  from mwvip_private.verify_and_record_payment(
    '20000000-0000-4000-8000-000000000010',
    'sandbox-provider', 'sandbox-event-010', 'sandbox-txn-010',
    'payment.success', 250, 'BDT', 'payment-idem-010',
    repeat('a', 64)
  );
  if action_result.duplicate is distinct from true
     or action_result.order_status <> 'funded'
     or action_result.payment_status <> 'verified' then
    raise exception 'Exact duplicate payment callback was not idempotent';
  end if;

  begin
    perform * from mwvip_private.verify_and_record_payment(
      '20000000-0000-4000-8000-000000000011',
      'sandbox-provider', 'sandbox-event-wrong-011', 'sandbox-txn-wrong-011',
      'payment.success', 501, 'BDT', 'payment-idem-wrong-011',
      repeat('b', 64)
    );
    raise exception 'Mismatched payment amount unexpectedly funded an order';
  exception when raise_exception then
    if sqlerrm = 'Mismatched payment amount unexpectedly funded an order' then
      raise;
    end if;
    if position('does not match the approved quote' in sqlerrm) = 0 then
      raise;
    end if;
  end;

  if not exists (
    select 1 from public.customer_orders
    where id = '20000000-0000-4000-8000-000000000011'
      and status = 'awaiting_payment' and payment_status = 'unpaid'
  ) then
    raise exception 'Mismatched payment changed the order state';
  end if;
end;
$worker_test$;
reset role;

-- Append-only wallet ledger and unique idempotency key.
insert into public.wallet_ledger(
  account_type, account_user_id, currency, amount, entry_type,
  source_type, source_id, idempotency_key
) values (
  'MEMBER_WALLET', '10000000-0000-4000-8000-000000000001',
  'BDT', 25, 'task_reward', 'test_order',
  '20000000-0000-4000-8000-000000000001', 'test-wallet-credit-001'
);

do $$
begin
  begin
    update public.wallet_ledger
      set amount = 999
    where idempotency_key = 'test-wallet-credit-001';
    raise exception 'Immutable wallet ledger unexpectedly allowed UPDATE';
  exception when raise_exception then
    if sqlerrm = 'Immutable wallet ledger unexpectedly allowed UPDATE' then
      raise;
    end if;
    if position('append-only' in sqlerrm) = 0 then
      raise;
    end if;
  end;

  begin
    insert into public.wallet_ledger(
      account_type, account_user_id, currency, amount, entry_type,
      source_type, source_id, idempotency_key
    ) values (
      'MEMBER_WALLET', '10000000-0000-4000-8000-000000000001',
      'BDT', 25, 'task_reward', 'test_order',
      '20000000-0000-4000-8000-000000000001', 'test-wallet-credit-001'
    );
    raise exception 'Duplicate idempotency key unexpectedly accepted';
  exception when unique_violation then
    null;
  end;
end;
$$;


insert into public.customer_orders(
  id, order_code, work_type, work_class, description, currency,
  customer_amount, status, payment_status
) values (
  '20000000-0000-4000-8000-000000000004', 'TEST-SETTLED-BDT-RATE-001',
  'document-processing', 'STANDARD_BDT', 'Settled BDT commission constraint fixture.',
  'BDT', 100, 'settled', 'settled'
);

insert into public.customer_orders(
  id, order_code, work_type, work_class, description, currency,
  customer_amount, status, payment_status
) values (
  '20000000-0000-4000-8000-000000000006', 'TEST-UNQUOTED-SETTLED-006',
  'document-processing', null, 'Unquoted order cannot produce Admin profit.',
  null, null, 'settled', 'settled'
);

do $unquoted_profit_test$
begin
  begin
    insert into public.admin_profit_ledger(
      source_order_id, currency, work_class, settled_income, commission_rate,
      commission_amount, idempotency_key, settled_at
    ) values (
      '20000000-0000-4000-8000-000000000006', 'BDT', 'STANDARD_BDT',
      100, 0.20, 20, 'profit-unquoted-order-006', now()
    );
    raise exception 'Admin profit accepted for an order without an approved quote';
  exception when raise_exception then
    if sqlerrm = 'Admin profit accepted for an order without an approved quote' then
      raise;
    end if;
    if position('without an approved quote' in sqlerrm) = 0 then
      raise;
    end if;
  end;
end;
$unquoted_profit_test$;

-- Cross-currency/commission and unverified payment constraints.
do $test$
begin
  begin
    insert into public.payment_events(
      order_id, provider, provider_event_id, event_type, event_status,
      amount, currency, signature_verified, idempotency_key
    ) values (
      '20000000-0000-4000-8000-000000000001', 'test-provider', 'evt-unverified',
      'payment.success', 'verified', 1000, 'BDT', false, 'pay-unverified-001'
    );
    raise exception 'Unverified provider event was accepted as verified';
  exception when check_violation then
    null;
  end;

  begin
    insert into public.admin_profit_ledger(
      source_order_id, currency, work_class, settled_income, commission_rate,
      commission_amount, idempotency_key, settled_at
    ) values (
      '20000000-0000-4000-8000-000000000004', 'BDT', 'STANDARD_BDT', 100, 0.35,
      35, 'profit-rate-invalid-001', now()
    );
    raise exception '35 percent rate accepted for an ordinary BDT record';
  exception when check_violation then
    null;
  end;
end;
$test$;


-- Commission posting must wait for a settled order and match the order's currency/class.
do $test2$
begin
  begin
    insert into public.admin_profit_ledger(
      source_order_id, currency, work_class, settled_income, commission_rate,
      commission_amount, idempotency_key, settled_at
    ) values (
      '20000000-0000-4000-8000-000000000001', 'BDT', 'STANDARD_BDT',
      100, 0.20, 20, 'profit-before-settlement-001', now()
    );
    raise exception 'Admin profit was posted before order settlement';
  exception when raise_exception then
    if sqlerrm = 'Admin profit was posted before order settlement' then
      raise;
    end if;
    if position('only after' in sqlerrm) = 0 then
      raise;
    end if;
  end;
end;
$test2$;

insert into public.customer_orders(
  id, order_code, work_type, work_class, description, currency,
  customer_amount, status, payment_status
) values
(
  '20000000-0000-4000-8000-000000000002', 'TEST-SETTLED-BDT-001',
  'document-processing', 'STANDARD_BDT', 'Settled BDT commission test order.',
  'BDT', 200, 'settled', 'settled'
),
(
  '20000000-0000-4000-8000-000000000003', 'TEST-SETTLED-USD-001',
  'translation-processing', 'HIGH_VOLUME_USD', 'Settled USD commission test order.',
  'USD', 50, 'settled', 'settled'
);

insert into public.admin_profit_ledger(
  source_order_id, currency, work_class, settled_income, commission_rate,
  commission_amount, idempotency_key, settled_at
) values
(
  '20000000-0000-4000-8000-000000000002', 'BDT', 'STANDARD_BDT',
  200, 0.20, 40, 'profit-standard-bdt-001', now()
),
(
  '20000000-0000-4000-8000-000000000003', 'USD', 'HIGH_VOLUME_USD',
  50, 0.35, 17.5, 'profit-high-volume-usd-001', now()
);

-- Atomic Member Wallet RPC acceptance: credits, holds, releases, duplicate replay and no overdraft.
do $wallet_rpc_grants$
begin
  if has_function_privilege('authenticated', 'mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text)', 'EXECUTE')
     or has_function_privilege('anon', 'mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text)', 'EXECUTE')
     or not has_function_privilege('service_role', 'mwvip_private.post_member_wallet_transaction(uuid,text,numeric,text,text,uuid,text,text)', 'EXECUTE') then
    raise exception 'Member Wallet posting RPC grants are incorrect';
  end if;
  if has_function_privilege('authenticated', 'mwvip_private.get_member_wallet_balances(uuid)', 'EXECUTE')
     or has_function_privilege('anon', 'mwvip_private.get_member_wallet_balances(uuid)', 'EXECUTE')
     or not has_function_privilege('service_role', 'mwvip_private.get_member_wallet_balances(uuid)', 'EXECUTE') then
    raise exception 'Member Wallet balance RPC grants are incorrect';
  end if;
end;
$wallet_rpc_grants$;

set role service_role;
do $wallet_rpc_test$
declare
  posted record;
  balance_row record;
  payout_id uuid := '50000000-0000-4000-8000-000000000001';
begin
  select * into posted from mwvip_private.post_member_wallet_transaction(
    '10000000-0000-4000-8000-000000000001', 'BDT', 100, 'task_reward',
    'worker_order', '20000000-0000-4000-8000-000000000001',
    'wallet-task-reward-100', 'Verified disposable task reward');
  if posted.duplicate or posted.signed_amount <> 100 or posted.balance_after <> 125 then
    raise exception 'Task reward credit did not post the expected balance';
  end if;

  select * into posted from mwvip_private.post_member_wallet_transaction(
    '10000000-0000-4000-8000-000000000001', 'BDT', 100, 'task_reward',
    'worker_order', '20000000-0000-4000-8000-000000000001',
    'wallet-task-reward-100', 'Verified disposable task reward');
  if not posted.duplicate or posted.balance_after <> 125 then
    raise exception 'Exact reward replay was not idempotent';
  end if;

  select * into posted from mwvip_private.post_member_wallet_transaction(
    '10000000-0000-4000-8000-000000000001', 'BDT', 60, 'payout_hold',
    'member_payout', payout_id, 'wallet-payout-hold-60', 'Hold funds pending payout review');
  if posted.duplicate or posted.signed_amount <> -60 or posted.balance_after <> 65 then
    raise exception 'Payout hold did not debit available balance';
  end if;

  begin
    perform * from mwvip_private.post_member_wallet_transaction(
      '10000000-0000-4000-8000-000000000001', 'BDT', 70, 'payout_hold',
      'member_payout', '50000000-0000-4000-8000-000000000002',
      'wallet-payout-overdraw-70', 'Must fail due to insufficient balance');
    raise exception 'Wallet accepted a payout hold larger than the available balance';
  exception when raise_exception then
    if sqlerrm = 'Wallet accepted a payout hold larger than the available balance' then raise; end if;
    if position('Insufficient available' in sqlerrm) = 0 then raise; end if;
  end;

  select * into posted from mwvip_private.post_member_wallet_transaction(
    '10000000-0000-4000-8000-000000000001', 'BDT', 20, 'payout_release',
    'member_payout', payout_id, 'wallet-payout-release-20', 'Release part of rejected payout hold');
  if posted.duplicate or posted.signed_amount <> 20 or posted.balance_after <> 85 then
    raise exception 'Payout hold release did not credit available balance';
  end if;

  begin
    perform * from mwvip_private.post_member_wallet_transaction(
      '10000000-0000-4000-8000-000000000001', 'BDT', 50, 'payout_release',
      'member_payout', payout_id, 'wallet-payout-release-over-50', 'Must fail beyond remaining held amount');
    raise exception 'Wallet released more than the outstanding payout hold';
  exception when raise_exception then
    if sqlerrm = 'Wallet released more than the outstanding payout hold' then raise; end if;
    if position('exceeds the outstanding hold' in sqlerrm) = 0 then raise; end if;
  end;

  select * into posted from mwvip_private.post_member_wallet_transaction(
    '10000000-0000-4000-8000-000000000001', 'BDT', 10, 'refund_credit',
    'customer_refund', '20000000-0000-4000-8000-000000000001',
    'wallet-refund-credit-10', 'Approved refund credit');
  if posted.duplicate or posted.signed_amount <> 10 or posted.balance_after <> 95 then
    raise exception 'Refund credit did not post correctly';
  end if;

  select * into balance_row from mwvip_private.get_member_wallet_balances(
    '10000000-0000-4000-8000-000000000001') where currency = 'BDT';
  if balance_row.ledger_balance <> 95 then raise exception 'BDT balance read RPC returned an incorrect balance'; end if;

  select * into balance_row from mwvip_private.get_member_wallet_balances(
    '10000000-0000-4000-8000-000000000001') where currency = 'USD';
  if balance_row.ledger_balance <> 0 then raise exception 'USD balance read RPC should return zero when no USD ledger entries exist'; end if;

  begin
    perform * from mwvip_private.post_member_wallet_transaction(
      '10000000-0000-4000-8000-000000000001', 'BDT', 101, 'task_reward',
      'worker_order', '20000000-0000-4000-8000-000000000001',
      'wallet-task-reward-100', 'Conflicting replay must be rejected');
    raise exception 'Wallet accepted conflicting reuse of an idempotency key';
  exception when raise_exception then
    if sqlerrm = 'Wallet accepted conflicting reuse of an idempotency key' then raise; end if;
    if position('idempotency key conflicts' in sqlerrm) = 0 then raise; end if;
  end;
end;
$wallet_rpc_test$;
reset role;

select 'PASS: RLS/grants, private RPC access, funded-order worker claim, heartbeat/submit, retry/exhaustion and expired-lease recovery, atomic verified-payment/idempotency and quote matching, disabled multi-provider catalog, unquoted-order queue denial, immutable ledger, atomic Member Wallet reward/refund credit, payout hold/release, overdraft rejection, balance read and idempotent replay, payment evidence and settlement-only profit constraints.' as disposable_test_result;


-- Negative-path Member Wallet checks: invalid amounts/currency, non-member targets and unbacked releases.
insert into auth.users(id, email)
values ('10000000-0000-4000-8000-000000000099', 'admin-fixture@example.invalid');
insert into public.user_roles(user_id, role)
values ('10000000-0000-4000-8000-000000000099', 'ADMIN');

set role service_role;
do $wallet_negative_tests$
begin
  begin
    perform * from mwvip_private.post_member_wallet_transaction(
      '10000000-0000-4000-8000-000000000001', 'BDT', 0, 'task_reward',
      'worker_order', '20000000-0000-4000-8000-000000000001',
      'wallet-invalid-zero-amount', 'Zero amount must be rejected');
    raise exception 'Wallet accepted a zero-value transaction';
  exception when raise_exception then
    if sqlerrm = 'Wallet accepted a zero-value transaction' then raise; end if;
    if position('Invalid Member Wallet transaction input' in sqlerrm) = 0 then raise; end if;
  end;

  begin
    perform * from mwvip_private.post_member_wallet_transaction(
      '10000000-0000-4000-8000-000000000001', 'EUR', 1, 'task_reward',
      'worker_order', '20000000-0000-4000-8000-000000000001',
      'wallet-invalid-currency', 'Unsupported currency must be rejected');
    raise exception 'Wallet accepted an unsupported currency';
  exception when raise_exception then
    if sqlerrm = 'Wallet accepted an unsupported currency' then raise; end if;
    if position('Invalid Member Wallet transaction input' in sqlerrm) = 0 then raise; end if;
  end;

  begin
    perform * from mwvip_private.post_member_wallet_transaction(
      '10000000-0000-4000-8000-000000000099', 'BDT', 1, 'task_reward',
      'worker_order', '20000000-0000-4000-8000-000000000001',
      'wallet-nonmember-credit', 'Admin must not receive a member wallet credit');
    raise exception 'Wallet accepted a non-MEMBER target';
  exception when raise_exception then
    if sqlerrm = 'Wallet accepted a non-MEMBER target' then raise; end if;
    if position('mapped MEMBER' in sqlerrm) = 0 then raise; end if;
  end;

  begin
    perform * from mwvip_private.post_member_wallet_transaction(
      '10000000-0000-4000-8000-000000000001', 'BDT', 1, 'payout_release',
      'member_payout', '50000000-0000-4000-8000-000000000099',
      'wallet-release-without-hold', 'Cannot release funds never held');
    raise exception 'Wallet released funds without an outstanding hold';
  exception when raise_exception then
    if sqlerrm = 'Wallet released funds without an outstanding hold' then raise; end if;
    if position('exceeds the outstanding hold' in sqlerrm) = 0 then raise; end if;
  end;
end;
$wallet_negative_tests$;
reset role;
