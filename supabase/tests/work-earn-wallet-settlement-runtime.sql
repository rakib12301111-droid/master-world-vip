-- Disposable end-to-end test for the Work & Earn member wallet settlement.
-- Uses synthetic identities and provider fixtures only; transaction rolls back.
\\set ON_ERROR_STOP on
BEGIN;

INSERT INTO auth.users(id,email,email_confirmed_at,confirmed_at)
VALUES
 ('20000000-0000-4000-8000-000000000001','wallet-owner@mwvip.invalid',now(),now()),
 ('20000000-0000-4000-8000-000000000002','wallet-member@mwvip.invalid',now(),now())
ON CONFLICT(id) DO NOTHING;

INSERT INTO public.app_user_roles(user_id,role)
VALUES
 ('20000000-0000-4000-8000-000000000001','owner'),
 ('20000000-0000-4000-8000-000000000002','member')
ON CONFLICT(user_id) DO UPDATE SET role=excluded.role;

INSERT INTO public.work_posts(owner_id,title,category,description,pay_type,pay_amount,currency)
VALUES (
 '20000000-0000-4000-8000-000000000001',
 'Synthetic wallet settlement test',
 'Other',
 'Disposable test post used only to verify member wallet settlement safely.',
 'fixed',600,'BDT'
);

INSERT INTO public.work_earn_payment_events(
 provider,provider_event_id,provider_transaction_id,currency,gross_amount,status,
 member_user_id,client_accepted_at,provider_verified_at,provider_payload_hash
) VALUES (
 'other_approved','WALLET-TEST-EVENT-001','WALLET-TEST-TXN-001','BDT',700,'settled',
 '20000000-0000-4000-8000-000000000002',now(),now(),repeat('a',64)
);

INSERT INTO public.finance_reconciliation_snapshots(
 source_reference,ledger_reconciled,refund_reserves_fully_covered,
 operating_budget_sufficient,verified_at,valid_until,verified_by_service
) VALUES (
 'WALLET-TEST-RECON-001',true,true,true,now(),now()+interval '10 minutes','disposable-ci-fixture'
);

DO $wallet$
DECLARE
 v_event uuid;
 v_snapshot uuid;
 v_first jsonb;
 v_retry jsonb;
 v_wallet jsonb;
 v_owner_ledger jsonb;
 v_count integer;
 v_amount numeric;
BEGIN
 SELECT id INTO v_event FROM public.work_earn_payment_events
 WHERE provider_event_id='WALLET-TEST-EVENT-001';
 SELECT id INTO v_snapshot FROM public.finance_reconciliation_snapshots
 WHERE source_reference='WALLET-TEST-RECON-001';

 PERFORM set_config('request.jwt.claim.role','service_role',true);
 v_first:=public.service_post_work_earn_settlement(
  v_event,600,100,5,3,2,10,v_snapshot,'wallet-settlement-test-0001'
 );
 IF coalesce((v_first->>'duplicate')::boolean,true) THEN
  RAISE EXCEPTION 'First settlement unexpectedly reported duplicate';
 END IF;
 v_retry:=public.service_post_work_earn_settlement(
  v_event,600,100,5,3,2,10,v_snapshot,'wallet-settlement-test-0001'
 );
 IF coalesce((v_retry->>'duplicate')::boolean,false) IS NOT TRUE THEN
  RAISE EXCEPTION 'Repeated settlement did not return duplicate=true';
 END IF;

 SELECT count(*),coalesce(sum(amount),0) INTO v_count,v_amount
 FROM public.member_work_wallet_ledger
 WHERE user_id='20000000-0000-4000-8000-000000000002' AND entry_type='credit';
 IF v_count<>1 OR v_amount<>600 THEN
  RAISE EXCEPTION 'Member wallet credit mismatch: rows %, amount %',v_count,v_amount;
 END IF;

 SELECT count(*),coalesce(sum(profit_amount),0) INTO v_count,v_amount
 FROM public.owner_work_profit_ledger
 WHERE owner_user_id='20000000-0000-4000-8000-000000000001';
 IF v_count<>1 OR v_amount<>16 THEN
  RAISE EXCEPTION 'Owner profit ledger mismatch: rows %, amount %',v_count,v_amount;
 END IF;

 PERFORM set_config('request.jwt.claim.sub','20000000-0000-4000-8000-000000000002',true);
 PERFORM set_config('request.jwt.claim.role','authenticated',true);
 v_wallet:=public.get_my_work_earn_wallet();
 IF (v_wallet->>'earned_total')::numeric<>600
    OR (v_wallet->>'available_balance')::numeric<>600 THEN
  RAISE EXCEPTION 'Member wallet RPC returned unexpected balance: %',v_wallet;
 END IF;

 PERFORM set_config('request.jwt.claim.sub','20000000-0000-4000-8000-000000000001',true);
 v_owner_ledger:=public.get_my_work_earn_profit_ledger();
 IF (v_owner_ledger->>'profit_total')::numeric<>16
    OR (v_owner_ledger->>'unpaid_accrued')::numeric<>16 THEN
  RAISE EXCEPTION 'Owner profit RPC returned unexpected totals: %',v_owner_ledger;
 END IF;

 RAISE NOTICE 'PASS: verified settlement, single member credit, duplicate retry, Member balance RPC and Owner profit reconciliation';
END
$wallet$;

ROLLBACK;
