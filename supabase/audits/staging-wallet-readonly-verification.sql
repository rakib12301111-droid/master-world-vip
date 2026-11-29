-- Read-only Staging wallet schema verification. No DDL/DML and no financial RPC calls.
BEGIN READ ONLY;

DO $check$
DECLARE
  missing text[] := ARRAY[]::text[];
  obj text;
BEGIN
  FOREACH obj IN ARRAY ARRAY[
    'public.member_work_wallet_ledger',
    'public.owner_work_profit_ledger',
    'public.work_earn_payment_events',
    'public.finance_reconciliation_snapshots',
    'public.finance_journals',
    'public.finance_journal_lines',
    'public.finance_disbursement_requests'
  ] LOOP
    IF to_regclass(obj) IS NULL THEN
      missing := array_append(missing,obj);
    END IF;
  END LOOP;

  IF cardinality(missing) > 0 THEN
    RAISE EXCEPTION 'STAGING_WALLET_SCHEMA_MISSING_TABLES: %',array_to_string(missing,', ');
  END IF;

  FOREACH obj IN ARRAY ARRAY[
    'service_post_work_earn_settlement',
    'get_my_work_earn_wallet',
    'get_my_work_earn_profit_ledger',
    'finance_journal_integrity_check'
  ] LOOP
    IF NOT EXISTS (
      SELECT 1 FROM pg_proc p JOIN pg_namespace n ON n.oid=p.pronamespace
      WHERE n.nspname='public' AND p.proname=obj
    ) THEN
      missing := array_append(missing,'public.'||obj||'()');
    END IF;
  END LOOP;

  IF cardinality(missing) > 0 THEN
    RAISE EXCEPTION 'STAGING_WALLET_SCHEMA_MISSING_FUNCTIONS: %',array_to_string(missing,', ');
  END IF;

  IF EXISTS (
    SELECT 1 FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace
    WHERE n.nspname='public'
      AND c.relname IN ('member_work_wallet_ledger','owner_work_profit_ledger','finance_disbursement_requests')
      AND c.relrowsecurity IS NOT TRUE
  ) THEN
    RAISE EXCEPTION 'STAGING_WALLET_RLS_DISABLED';
  END IF;

  RAISE NOTICE 'PASS: Staging wallet core tables, RPC functions and RLS flags verified (read-only).';
END
$check$;

SELECT
  n.nspname AS schema_name,
  c.relname AS table_name,
  c.relrowsecurity AS rls_enabled,
  c.relforcerowsecurity AS rls_forced,
  (SELECT count(*) FROM pg_policies p WHERE p.schemaname=n.nspname AND p.tablename=c.relname) AS policy_count
FROM pg_class c
JOIN pg_namespace n ON n.oid=c.relnamespace
WHERE n.nspname='public'
  AND c.relname IN (
    'member_work_wallet_ledger','owner_work_profit_ledger',
    'work_earn_payment_events','finance_reconciliation_snapshots',
    'finance_journals','finance_journal_lines','member_payout_requests'
  )
ORDER BY c.relname;

SELECT
  p.proname AS function_name,
  pg_get_function_identity_arguments(p.oid) AS arguments,
  has_function_privilege('authenticated',p.oid,'EXECUTE') AS authenticated_can_execute,
  has_function_privilege('service_role',p.oid,'EXECUTE') AS service_role_can_execute
FROM pg_proc p
JOIN pg_namespace n ON n.oid=p.pronamespace
WHERE n.nspname='public'
  AND p.proname IN (
    'service_post_work_earn_settlement','get_my_work_earn_wallet',
    'get_my_work_earn_profit_ledger','finance_journal_integrity_check'
  )
ORDER BY p.proname;

COMMIT;
