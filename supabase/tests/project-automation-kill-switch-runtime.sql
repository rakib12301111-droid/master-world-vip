-- Disposable runtime test for the global project-automation kill switch.
-- All assertions run in a transaction and are rolled back; no live worker is contacted.
BEGIN;

DO $kill_switch$
DECLARE
  v_stopped boolean;
  v_enabled_unsafe integer;
  v_claimed integer;
BEGIN
  SELECT emergency_stop INTO v_stopped
  FROM public.project_automation_runtime_control
  WHERE singleton=true;

  IF v_stopped IS DISTINCT FROM true THEN
    RAISE EXCEPTION 'Global worker kill switch must default to emergency_stop=true';
  END IF;

  SELECT count(*) INTO v_enabled_unsafe
  FROM public.project_automation_task_handlers
  WHERE enabled AND side_effect_class<>'read_only';

  IF v_enabled_unsafe<>0 THEN
    RAISE EXCEPTION 'Unsafe non-read-only task handlers are enabled: %',v_enabled_unsafe;
  END IF;

  IF has_function_privilege('anon','public.worker_claim_project_automation_task(text)','EXECUTE')
     OR has_function_privilege('authenticated','public.worker_claim_project_automation_task(text)','EXECUTE') THEN
    RAISE EXCEPTION 'Browser-facing roles must not execute the worker claim function';
  END IF;

  IF NOT has_function_privilege('service_role','public.worker_claim_project_automation_task(text)','EXECUTE') THEN
    RAISE EXCEPTION 'Trusted service_role must be able to invoke the worker claim function';
  END IF;

  PERFORM set_config('request.jwt.claim.role','service_role',true);
  SELECT count(*) INTO v_claimed
  FROM public.worker_claim_project_automation_task('synthetic-ci-worker');

  IF v_claimed<>0 THEN
    RAISE EXCEPTION 'Worker claimed a task while global emergency stop is enabled';
  END IF;

  RAISE NOTICE 'PASS: kill switch defaults closed, no unsafe handlers enabled, worker claim is service-role-only, and stopped worker claims zero tasks';
END
$kill_switch$;

ROLLBACK;
