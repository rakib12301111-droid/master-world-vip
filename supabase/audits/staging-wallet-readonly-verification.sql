-- Read-only Staging Wallet diagnostic. No DDL/DML and no financial RPC calls.
BEGIN READ ONLY;

SELECT current_database() AS database_name,
       current_schema() AS current_schema,
       current_user AS connected_role,
       now() AS checked_at;

SELECT n.nspname AS schema_name, c.relname AS table_name,
       c.relrowsecurity AS rls_enabled, c.relforcerowsecurity AS rls_forced
FROM pg_class c
JOIN pg_namespace n ON n.oid=c.relnamespace
WHERE c.relkind IN ('r','p')
  AND n.nspname NOT IN ('pg_catalog','information_schema')
ORDER BY n.nspname,c.relname;

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema='supabase_migrations'
ORDER BY table_name;

SELECT to_regclass('supabase_migrations.schema_migrations') AS migration_history_table;

SELECT table_name, column_name
FROM information_schema.columns
WHERE table_schema='supabase_migrations'
  AND table_name='schema_migrations'
ORDER BY ordinal_position;

SELECT n.nspname AS schema_name,
       c.relname AS table_name,
       c.relrowsecurity AS rls_enabled,
       c.relforcerowsecurity AS rls_forced,
       (SELECT count(*) FROM pg_policies p
        WHERE p.schemaname=n.nspname AND p.tablename=c.relname) AS policy_count
FROM pg_class c
JOIN pg_namespace n ON n.oid=c.relnamespace
WHERE n.nspname='public'
  AND c.relname IN (
    'member_work_wallet_ledger','owner_work_profit_ledger',
    'work_earn_payment_events','finance_reconciliation_snapshots',
    'finance_accounts','finance_journals','finance_journal_lines',
    'finance_disbursement_requests','work_earn_settlements'
  )
ORDER BY c.relname;

SELECT p.proname AS function_name,
       pg_get_function_identity_arguments(p.oid) AS arguments,
       has_function_privilege('authenticated',p.oid,'EXECUTE') AS authenticated_can_execute,
       has_function_privilege('service_role',p.oid,'EXECUTE') AS service_role_can_execute
FROM pg_proc p
JOIN pg_namespace n ON n.oid=p.pronamespace
WHERE n.nspname='public'
  AND p.proname IN (
    'service_post_work_earn_settlement','get_my_work_earn_wallet',
    'get_my_work_earn_profit_ledger','finance_journal_integrity_check',
    'service_post_double_entry_journal','service_create_member_payout_request',
    'service_create_customer_refund_request'
  )
ORDER BY p.proname;

COMMIT;
