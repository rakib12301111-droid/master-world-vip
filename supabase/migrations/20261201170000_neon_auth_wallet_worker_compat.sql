-- MASTER WORLD VIP Neon Staging compatibility migration.
-- Supabase Auth remains the identity provider. The API verifies Supabase access tokens
-- with /auth/v1/user and uses the stable Supabase UUID in these role/ledger tables.
-- No password, OTP, access token, or Supabase secret is copied into Neon.
CREATE SCHEMA IF NOT EXISTS mwvip_private;
REVOKE ALL ON SCHEMA mwvip_private FROM PUBLIC;

CREATE TABLE IF NOT EXISTS public.user_roles (
  user_id uuid PRIMARY KEY,
  role text NOT NULL CHECK (role IN ('OWNER','ADMIN','MEMBER')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS public.profiles (
  user_id uuid PRIMARY KEY,
  display_name text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS public.auth_identity_links (
  auth_provider text NOT NULL CHECK (auth_provider='supabase'),
  provider_user_id uuid NOT NULL,
  local_user_id uuid NOT NULL,
  linked_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY(auth_provider,provider_user_id),
  UNIQUE(auth_provider,local_user_id)
);
CREATE TABLE IF NOT EXISTS public.customer_orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_code text NOT NULL UNIQUE,
  work_type text NOT NULL CHECK (length(btrim(work_type)) BETWEEN 2 AND 120),
  description text NOT NULL CHECK (length(btrim(description)) BETWEEN 10 AND 12000),
  work_class text CHECK (work_class IN ('STANDARD_BDT','HIGH_VOLUME_USD')),
  currency text CHECK (currency IN ('BDT','USD')),
  customer_amount numeric(20,4) CHECK (customer_amount > 0),
  status text NOT NULL DEFAULT 'submitted' CHECK (status IN ('submitted','awaiting_payment','funded','queued','assigned','in_progress','submitted_for_review','accepted','settled','rejected','cancelled','refunded','disputed')),
  payment_status text NOT NULL DEFAULT 'unpaid' CHECK (payment_status IN ('unpaid','pending','verified','settled','failed','refunded','disputed')),
  assigned_member_id uuid,
  customer_user_id uuid,
  metadata jsonb NOT NULL DEFAULT '{}'::jsonb CHECK (jsonb_typeof(metadata)='object'),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CHECK ((customer_amount IS NULL AND work_class IS NULL AND currency IS NULL) OR (customer_amount IS NOT NULL AND work_class='STANDARD_BDT' AND currency='BDT') OR (customer_amount IS NOT NULL AND work_class='HIGH_VOLUME_USD' AND currency='USD'))
);
CREATE TABLE IF NOT EXISTS public.worker_jobs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid NOT NULL UNIQUE REFERENCES public.customer_orders(id) ON DELETE RESTRICT,
  assigned_member_id uuid NOT NULL,
  status text NOT NULL DEFAULT 'queued' CHECK (status IN ('queued','running','retry','completed','failed','cancelled')),
  attempt_count integer NOT NULL DEFAULT 0 CHECK (attempt_count>=0),
  max_attempts integer NOT NULL DEFAULT 5 CHECK (max_attempts BETWEEN 1 AND 20),
  available_at timestamptz NOT NULL DEFAULT now(),
  lease_expires_at timestamptz,
  last_heartbeat_at timestamptz,
  completed_at timestamptz,
  last_error_code text,
  result_summary text CHECK (result_summary IS NULL OR length(result_summary)<=2000),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CHECK ((status='running')=(lease_expires_at IS NOT NULL))
);
CREATE INDEX IF NOT EXISTS worker_jobs_recovery_idx ON public.worker_jobs(lease_expires_at,created_at) WHERE status='running';
CREATE TABLE IF NOT EXISTS public.task_settlements (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  job_id uuid NOT NULL UNIQUE REFERENCES public.worker_jobs(id) ON DELETE RESTRICT,
  member_user_id uuid NOT NULL,
  currency text NOT NULL CHECK (currency IN ('BDT','USD')),
  reward_amount numeric(20,4) NOT NULL CHECK (reward_amount>0),
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','settled','reversed')),
  approved_by uuid,
  settled_at timestamptz,
  created_at timestamptz NOT NULL DEFAULT now(),
  CHECK ((status='settled')=(settled_at IS NOT NULL))
);
CREATE TABLE IF NOT EXISTS public.wallet_ledger (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  account_user_id uuid NOT NULL,
  currency text NOT NULL CHECK (currency IN ('BDT','USD')),
  amount numeric(20,4) NOT NULL CHECK (amount<>0),
  entry_type text NOT NULL CHECK (entry_type IN ('task_reward','payout_hold','payout_release','refund_credit','reversal')),
  source_type text NOT NULL CHECK (length(btrim(source_type)) BETWEEN 2 AND 80),
  source_id uuid NOT NULL,
  idempotency_key text NOT NULL UNIQUE,
  description text,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS wallet_ledger_balance_idx ON public.wallet_ledger(account_user_id,currency,created_at);
CREATE TABLE IF NOT EXISTS public.payout_requests (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  member_user_id uuid NOT NULL,
  currency text NOT NULL CHECK (currency IN ('BDT','USD')),
  amount numeric(20,4) NOT NULL CHECK (amount>0),
  method_code text NOT NULL CHECK (length(btrim(method_code)) BETWEEN 2 AND 50),
  destination_reference text,
  status text NOT NULL DEFAULT 'requested' CHECK (status IN ('requested','under_review','approved','held','paid','rejected','cancelled','failed')),
  idempotency_key text NOT NULL UNIQUE,
  reviewed_by uuid,
  reviewed_at timestamptz,
  settled_at timestamptz,
  provider_reference text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS public.payment_events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid NOT NULL REFERENCES public.customer_orders(id) ON DELETE RESTRICT,
  provider text NOT NULL,
  provider_event_id text NOT NULL,
  amount numeric(20,4) NOT NULL CHECK (amount>0),
  currency text NOT NULL CHECK (currency IN ('BDT','USD')),
  signature_verified boolean NOT NULL DEFAULT false,
  status text NOT NULL DEFAULT 'received' CHECK (status IN ('received','verified','failed','refunded','disputed','rejected')),
  idempotency_key text NOT NULL UNIQUE,
  payload_sha256 text CHECK (payload_sha256 IS NULL OR payload_sha256 ~ '^[0-9a-f]{64}$'),
  verified_at timestamptz,
  received_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE(provider,provider_event_id),
  CHECK (status<>'verified' OR (signature_verified AND verified_at IS NOT NULL))
);
CREATE TABLE IF NOT EXISTS public.admin_profit_ledger (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  source_order_id uuid NOT NULL REFERENCES public.customer_orders(id) ON DELETE RESTRICT,
  currency text NOT NULL CHECK (currency IN ('BDT','USD')),
  work_class text NOT NULL CHECK (work_class IN ('STANDARD_BDT','HIGH_VOLUME_USD')),
  settled_income numeric(20,4) NOT NULL CHECK (settled_income>0),
  commission_rate numeric(6,5) NOT NULL,
  commission_amount numeric(20,4) NOT NULL CHECK (commission_amount>0),
  idempotency_key text NOT NULL UNIQUE,
  settled_at timestamptz NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE(source_order_id,currency),
  CHECK (commission_amount<=settled_income),
  CHECK ((work_class='STANDARD_BDT' AND currency='BDT' AND commission_rate=0.20) OR (work_class='HIGH_VOLUME_USD' AND currency='USD' AND commission_rate=0.35))
);
CREATE TABLE IF NOT EXISTS public.refund_reserve_ledger (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  source_order_id uuid NOT NULL REFERENCES public.customer_orders(id) ON DELETE RESTRICT,
  currency text NOT NULL CHECK (currency IN ('BDT','USD')),
  amount numeric(20,4) NOT NULL CHECK (amount>0),
  idempotency_key text NOT NULL UNIQUE,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS public.audit_events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  actor_user_id uuid,
  actor_kind text NOT NULL CHECK (actor_kind IN ('OWNER','ADMIN','MEMBER','SYSTEM','PAYMENT_PROVIDER')),
  entity_type text NOT NULL,
  entity_id uuid,
  action text NOT NULL,
  metadata jsonb NOT NULL DEFAULT '{}'::jsonb CHECK (jsonb_typeof(metadata)='object'),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE OR REPLACE FUNCTION mwvip_private.post_member_wallet_transaction(
 p_member_user_id uuid,p_currency text,p_amount numeric,p_entry_type text,p_source_type text,p_source_id uuid,p_idempotency_key text,p_description text DEFAULT NULL
) RETURNS TABLE(entry_id uuid,duplicate boolean,signed_amount numeric,balance_after numeric)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE old public.wallet_ledger%ROWTYPE; signed numeric(20,4); bal numeric(20,4); hold numeric(20,4); new_id uuid;
BEGIN
 IF p_member_user_id IS NULL OR p_currency IS NULL OR p_currency NOT IN ('BDT','USD') OR p_amount IS NULL OR p_amount<=0
 OR p_entry_type IS NULL OR p_entry_type NOT IN ('task_reward','refund_credit','payout_hold','payout_release')
 OR p_source_id IS NULL OR length(btrim(coalesce(p_idempotency_key,''))) NOT BETWEEN 8 AND 180
 THEN RAISE EXCEPTION 'Invalid wallet transaction'; END IF;
 IF NOT EXISTS(SELECT 1 FROM public.user_roles r WHERE r.user_id=p_member_user_id AND r.role='MEMBER')
 THEN RAISE EXCEPTION 'Wallet owner is not an authorized MEMBER'; END IF;
 PERFORM pg_advisory_xact_lock(hashtextextended(p_member_user_id::text||':'||p_currency,0));
 signed := CASE WHEN p_entry_type='payout_hold' THEN -p_amount ELSE p_amount END;
 SELECT * INTO old FROM public.wallet_ledger l WHERE l.idempotency_key=btrim(p_idempotency_key);
 IF FOUND THEN
  IF old.account_user_id<>p_member_user_id OR old.currency<>p_currency OR old.amount<>signed OR old.entry_type<>p_entry_type OR old.source_type<>p_source_type OR old.source_id<>p_source_id
  THEN RAISE EXCEPTION 'Idempotency key conflict'; END IF;
  SELECT coalesce(sum(amount),0) INTO bal FROM public.wallet_ledger WHERE account_user_id=p_member_user_id AND currency=p_currency;
  RETURN QUERY SELECT old.id,true,old.amount,bal; RETURN;
 END IF;
 SELECT coalesce(sum(amount),0) INTO bal FROM public.wallet_ledger WHERE account_user_id=p_member_user_id AND currency=p_currency;
 IF p_entry_type='payout_hold' AND bal<p_amount THEN RAISE EXCEPTION 'Insufficient available balance'; END IF;
 IF p_entry_type='payout_release' THEN
  SELECT coalesce(-sum(amount),0) INTO hold FROM public.wallet_ledger
  WHERE account_user_id=p_member_user_id AND currency=p_currency AND source_type=p_source_type AND source_id=p_source_id
    AND entry_type IN ('payout_hold','payout_release');
  IF p_amount>hold THEN RAISE EXCEPTION 'Payout release exceeds outstanding hold'; END IF;
 END IF;
 INSERT INTO public.wallet_ledger(account_user_id,currency,amount,entry_type,source_type,source_id,idempotency_key,description)
 VALUES(p_member_user_id,p_currency,signed,p_entry_type,p_source_type,p_source_id,btrim(p_idempotency_key),p_description)
 RETURNING id INTO new_id;
 SELECT coalesce(sum(amount),0) INTO bal FROM public.wallet_ledger WHERE account_user_id=p_member_user_id AND currency=p_currency;
 RETURN QUERY SELECT new_id,false,signed,bal;
END $$;

CREATE OR REPLACE FUNCTION mwvip_private.approve_task_settlement(p_settlement_id uuid,p_actor_user_id uuid,p_idempotency_key text)
RETURNS TABLE(settlement_id uuid,wallet_entry_id uuid,balance_after numeric)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE s public.task_settlements%ROWTYPE; actor_role text; posted record;
BEGIN
 SELECT role INTO actor_role FROM public.user_roles WHERE user_id=p_actor_user_id;
 IF actor_role NOT IN ('OWNER','ADMIN') THEN RAISE EXCEPTION 'Only OWNER or ADMIN may approve task settlement'; END IF;
 SELECT * INTO s FROM public.task_settlements WHERE id=p_settlement_id FOR UPDATE;
 IF NOT FOUND OR s.status NOT IN ('pending','approved') THEN RAISE EXCEPTION 'Settlement is not pending'; END IF;
 IF NOT EXISTS(SELECT 1 FROM public.worker_jobs j JOIN public.customer_orders o ON o.id=j.order_id
   WHERE j.id=s.job_id AND j.status='completed' AND o.payment_status IN ('verified','settled') AND o.status IN ('submitted_for_review','accepted','settled'))
 THEN RAISE EXCEPTION 'Completed work and verified customer payment required'; END IF;
 UPDATE public.task_settlements SET status='approved',approved_by=p_actor_user_id WHERE id=s.id AND status='pending';
 SELECT * INTO posted FROM mwvip_private.post_member_wallet_transaction(s.member_user_id,s.currency,s.reward_amount,'task_reward','task_settlement',s.id,p_idempotency_key,'Verified task reward');
 UPDATE public.task_settlements SET status='settled',settled_at=coalesce(settled_at,now()) WHERE id=s.id;
 RETURN QUERY SELECT s.id,posted.entry_id,posted.balance_after;
END $$;

CREATE OR REPLACE FUNCTION mwvip_private.request_member_payout(
 p_member_user_id uuid,p_currency text,p_amount numeric,p_method_code text,p_destination_reference text,p_idempotency_key text
) RETURNS TABLE(request_id uuid,status text,balance_after numeric)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE existing public.payout_requests%ROWTYPE; rid uuid; posted record;
BEGIN
 IF NOT EXISTS(SELECT 1 FROM public.user_roles WHERE user_id=p_member_user_id AND role='MEMBER') THEN RAISE EXCEPTION 'Member role required'; END IF;
 SELECT * INTO existing FROM public.payout_requests WHERE idempotency_key=p_idempotency_key;
 IF FOUND THEN
  IF existing.member_user_id<>p_member_user_id OR existing.currency<>p_currency OR existing.amount<>p_amount OR existing.method_code<>p_method_code OR existing.destination_reference IS DISTINCT FROM p_destination_reference THEN RAISE EXCEPTION 'Payout idempotency conflict'; END IF;
  SELECT coalesce(sum(amount),0) INTO posted.balance_after FROM public.wallet_ledger WHERE account_user_id=p_member_user_id AND currency=p_currency;
  RETURN QUERY SELECT existing.id,existing.status,posted.balance_after; RETURN;
 END IF;
 INSERT INTO public.payout_requests(member_user_id,currency,amount,method_code,destination_reference,idempotency_key)
 VALUES(p_member_user_id,p_currency,p_amount,p_method_code,p_destination_reference,p_idempotency_key) RETURNING id INTO rid;
 SELECT * INTO posted FROM mwvip_private.post_member_wallet_transaction(p_member_user_id,p_currency,p_amount,'payout_hold','payout_request',rid,p_idempotency_key||':hold','Payout amount held pending review');
 RETURN QUERY SELECT rid,'requested'::text,posted.balance_after;
END $$;

CREATE OR REPLACE FUNCTION mwvip_private.review_member_payout(p_request_id uuid,p_actor_user_id uuid,p_decision text,p_provider_reference text DEFAULT NULL)
RETURNS TABLE(request_id uuid,status text,balance_after numeric)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE p public.payout_requests%ROWTYPE; actor_role text; posted record;
BEGIN
 SELECT role INTO actor_role FROM public.user_roles WHERE user_id=p_actor_user_id;
 IF actor_role NOT IN ('OWNER','ADMIN') THEN RAISE EXCEPTION 'Owner/Admin role required'; END IF;
 SELECT * INTO p FROM public.payout_requests WHERE id=p_request_id FOR UPDATE;
 IF NOT FOUND THEN RAISE EXCEPTION 'Payout request not found'; END IF;
 IF p.status IN ('paid','rejected','cancelled','failed') THEN RAISE EXCEPTION 'Payout request is final'; END IF;
 IF p_decision='paid' THEN
  IF length(btrim(coalesce(p_provider_reference,'')))<4 THEN RAISE EXCEPTION 'Verified provider settlement reference required'; END IF;
  UPDATE public.payout_requests SET status='paid',reviewed_by=p_actor_user_id,reviewed_at=now(),settled_at=now(),provider_reference=p_provider_reference,updated_at=now() WHERE id=p.id;
 ELSIF p_decision IN ('rejected','cancelled','failed') THEN
  SELECT * INTO posted FROM mwvip_private.post_member_wallet_transaction(p.member_user_id,p.currency,p.amount,'payout_release','payout_request',p.id,'payout-release:'||p.id::text,'Release held payout after rejection/failure');
  UPDATE public.payout_requests SET status=p_decision,reviewed_by=p_actor_user_id,reviewed_at=now(),updated_at=now() WHERE id=p.id;
 ELSE RAISE EXCEPTION 'Unsupported payout decision'; END IF;
 SELECT coalesce(sum(amount),0) INTO posted.balance_after FROM public.wallet_ledger WHERE account_user_id=p.member_user_id AND currency=p.currency;
 RETURN QUERY SELECT p.id,p_decision,posted.balance_after;
END $$;

CREATE OR REPLACE FUNCTION mwvip_private.recover_expired_worker_jobs(p_batch_size integer DEFAULT 100)
RETURNS TABLE(recovered_retry integer,exhausted_failed integer)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE j record; r integer:=0; f integer:=0;
BEGIN
 IF p_batch_size<1 OR p_batch_size>500 THEN RAISE EXCEPTION 'Batch size must be 1..500'; END IF;
 FOR j IN SELECT id,order_id,attempt_count,max_attempts FROM public.worker_jobs
  WHERE status='running' AND lease_expires_at<=now() ORDER BY lease_expires_at FOR UPDATE SKIP LOCKED LIMIT p_batch_size
 LOOP
  IF j.attempt_count<j.max_attempts THEN
   UPDATE public.worker_jobs SET status='retry',lease_expires_at=NULL,available_at=now()+interval '1 minute',last_error_code=coalesce(last_error_code,'LEASE_EXPIRED'),updated_at=now() WHERE id=j.id;
   UPDATE public.customer_orders SET status='queued',updated_at=now() WHERE id=j.order_id AND payment_status IN ('verified','settled') AND status IN ('funded','queued','assigned','in_progress');
   r:=r+1;
  ELSE
   UPDATE public.worker_jobs SET status='failed',lease_expires_at=NULL,last_error_code=coalesce(last_error_code,'LEASE_EXPIRED_MAX_ATTEMPTS'),updated_at=now() WHERE id=j.id;
   UPDATE public.customer_orders SET status='disputed',updated_at=now() WHERE id=j.order_id;
   f:=f+1;
  END IF;
  INSERT INTO public.audit_events(actor_kind,entity_type,entity_id,action,metadata) VALUES('SYSTEM','worker_job',j.id,'lease_recovered',jsonb_build_object('attempt_count',j.attempt_count));
 END LOOP;
 RETURN QUERY SELECT r,f;
END $$;

CREATE OR REPLACE FUNCTION mwvip_private.record_verified_payment(p_order_id uuid,p_provider text,p_provider_event_id text,p_amount numeric,p_currency text,p_idempotency_key text,p_payload_sha256 text)
RETURNS TABLE(payment_event_id uuid,order_status text,payment_status text,duplicate boolean)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE o public.customer_orders%ROWTYPE; e public.payment_events%ROWTYPE;
BEGIN
 IF p_payload_sha256 !~ '^[0-9a-f]{64}$' OR p_provider IS NULL OR p_provider_event_id IS NULL THEN RAISE EXCEPTION 'Invalid payment evidence'; END IF;
 SELECT * INTO o FROM public.customer_orders WHERE id=p_order_id FOR UPDATE;
 IF NOT FOUND THEN RAISE EXCEPTION 'Order not found'; END IF;
 SELECT * INTO e FROM public.payment_events WHERE provider=p_provider AND provider_event_id=p_provider_event_id;
 IF FOUND THEN
  IF e.order_id<>p_order_id OR e.amount<>p_amount OR e.currency<>p_currency OR e.status<>'verified' THEN RAISE EXCEPTION 'Payment event conflict'; END IF;
  RETURN QUERY SELECT e.id,o.status,o.payment_status,true; RETURN;
 END IF;
 IF o.status<>'awaiting_payment' OR o.customer_amount<>p_amount OR o.currency<>p_currency THEN RAISE EXCEPTION 'Payment quote mismatch'; END IF;
 INSERT INTO public.payment_events(order_id,provider,provider_event_id,amount,currency,signature_verified,status,idempotency_key,payload_sha256,verified_at)
 VALUES(p_order_id,p_provider,p_provider_event_id,p_amount,p_currency,true,'verified',p_idempotency_key,p_payload_sha256,now()) RETURNING * INTO e;
 UPDATE public.customer_orders SET status='funded',payment_status='verified',updated_at=now() WHERE id=p_order_id RETURNING * INTO o;
 RETURN QUERY SELECT e.id,o.status,o.payment_status,false;
END $$;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL FUNCTIONS IN SCHEMA mwvip_private FROM PUBLIC;


CREATE OR REPLACE FUNCTION mwvip_private.claim_next_worker_job(p_worker_id uuid,p_lease_seconds integer DEFAULT 300)
RETURNS TABLE(job_id uuid,order_id uuid,assigned_member_id uuid,attempt_count integer,lease_expires_at timestamptz,work_type text,task_description text,currency text,customer_amount numeric)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE j public.worker_jobs%ROWTYPE;
BEGIN
 IF p_worker_id IS NULL OR p_lease_seconds<30 OR p_lease_seconds>1800 THEN RAISE EXCEPTION 'Invalid worker identity or lease duration'; END IF;
 IF NOT EXISTS(SELECT 1 FROM public.user_roles WHERE user_id=p_worker_id AND role='MEMBER') THEN RAISE EXCEPTION 'Mapped MEMBER required'; END IF;
 WITH candidate AS (
  SELECT w.id FROM public.worker_jobs w JOIN public.customer_orders o ON o.id=w.order_id
  WHERE w.assigned_member_id=p_worker_id AND w.attempt_count<w.max_attempts AND w.available_at<=now()
   AND (w.status IN ('queued','retry') OR (w.status='running' AND w.lease_expires_at<now()))
   AND o.payment_status IN ('verified','settled') AND o.status IN ('funded','queued','assigned','in_progress')
  ORDER BY w.available_at,w.created_at FOR UPDATE OF w SKIP LOCKED LIMIT 1
 )
 UPDATE public.worker_jobs w SET status='running',attempt_count=w.attempt_count+1,
  lease_expires_at=now()+make_interval(secs=>p_lease_seconds),last_heartbeat_at=now(),
  updated_at=now() FROM candidate c WHERE w.id=c.id RETURNING w.* INTO j;
 IF j.id IS NULL THEN RETURN; END IF;
 UPDATE public.customer_orders SET status='in_progress',updated_at=now() WHERE id=j.order_id;
 RETURN QUERY SELECT j.id,j.order_id,j.assigned_member_id,j.attempt_count,j.lease_expires_at,o.work_type,o.description,o.currency,o.customer_amount
 FROM public.customer_orders o WHERE o.id=j.order_id;
END $$;

CREATE OR REPLACE FUNCTION mwvip_private.worker_job_action(p_worker_id uuid,p_job_id uuid,p_action text,p_lease_seconds integer DEFAULT 300,p_error_code text DEFAULT NULL,p_result_summary text DEFAULT NULL)
RETURNS TABLE(job_status text,order_status text,lease_expires_at timestamptz)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE j public.worker_jobs%ROWTYPE; ns text; no text; nl timestamptz;
BEGIN
 IF p_worker_id IS NULL OR p_job_id IS NULL OR NOT EXISTS(SELECT 1 FROM public.user_roles WHERE user_id=p_worker_id AND role='MEMBER') THEN RAISE EXCEPTION 'Mapped MEMBER and job ID required'; END IF;
 SELECT * INTO j FROM public.worker_jobs WHERE id=p_job_id FOR UPDATE;
 IF NOT FOUND OR j.assigned_member_id<>p_worker_id OR j.status<>'running' OR j.lease_expires_at IS NULL OR j.lease_expires_at<=now() THEN RAISE EXCEPTION 'Job is not actively leased to this Member'; END IF;
 IF p_action='heartbeat' THEN
  IF p_lease_seconds<30 OR p_lease_seconds>1800 THEN RAISE EXCEPTION 'Invalid lease duration'; END IF;
  UPDATE public.worker_jobs SET lease_expires_at=now()+make_interval(secs=>p_lease_seconds),last_heartbeat_at=now(),updated_at=now() WHERE id=j.id RETURNING status,lease_expires_at INTO ns,nl;
  no:='in_progress';
 ELSIF p_action='submit' THEN
  IF p_result_summary IS NULL OR length(btrim(p_result_summary))<3 OR length(p_result_summary)>2000 THEN RAISE EXCEPTION 'Valid result summary required'; END IF;
  UPDATE public.worker_jobs SET status='completed',result_summary=p_result_summary,lease_expires_at=NULL,completed_at=now(),updated_at=now() WHERE id=j.id RETURNING status,lease_expires_at INTO ns,nl;
  UPDATE public.customer_orders SET status='submitted_for_review',updated_at=now() WHERE id=j.order_id; no:='submitted_for_review';
 ELSIF p_action='fail' THEN
  IF j.attempt_count<j.max_attempts THEN
   UPDATE public.worker_jobs SET status='retry',lease_expires_at=NULL,available_at=now()+interval '1 minute',last_error_code=CASE WHEN p_error_code ~ '^[A-Z0-9_]{1,64}$' THEN p_error_code ELSE 'WORKER_ERROR' END,updated_at=now() WHERE id=j.id RETURNING status,lease_expires_at INTO ns,nl;
   UPDATE public.customer_orders SET status='queued',updated_at=now() WHERE id=j.order_id; no:='queued';
  ELSE
   UPDATE public.worker_jobs SET status='failed',lease_expires_at=NULL,last_error_code='MAX_ATTEMPTS',updated_at=now() WHERE id=j.id RETURNING status,lease_expires_at INTO ns,nl;
   UPDATE public.customer_orders SET status='disputed',updated_at=now() WHERE id=j.order_id; no:='disputed';
  END IF;
 ELSE RAISE EXCEPTION 'Unsupported worker action'; END IF;
 INSERT INTO public.audit_events(actor_user_id,actor_kind,entity_type,entity_id,action,metadata)
 VALUES(p_worker_id,'MEMBER','worker_job',j.id,'job_'||p_action,jsonb_build_object('job_status',ns,'order_status',no));
 RETURN QUERY SELECT ns,no,nl;
END $$;

CREATE OR REPLACE FUNCTION mwvip_private.post_admin_profit(p_order_id uuid,p_actor_user_id uuid)
RETURNS TABLE(profit_entry_id uuid,currency text,commission_amount numeric,commission_rate numeric)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
DECLARE o public.customer_orders%ROWTYPE; actor_role text; rate numeric(6,5); amount numeric(20,4); new_id uuid;
BEGIN
 SELECT role INTO actor_role FROM public.user_roles WHERE user_id=p_actor_user_id;
 IF actor_role NOT IN ('OWNER','ADMIN') THEN RAISE EXCEPTION 'OWNER or ADMIN role required'; END IF;
 SELECT * INTO o FROM public.customer_orders WHERE id=p_order_id FOR UPDATE;
 IF NOT FOUND OR o.status<>'settled' OR o.payment_status<>'settled' OR o.customer_amount IS NULL THEN
  RAISE EXCEPTION 'Only real settled customer income can create Admin profit';
 END IF;
 rate:=CASE WHEN o.work_class='HIGH_VOLUME_USD' AND o.currency='USD' THEN 0.35 WHEN o.work_class='STANDARD_BDT' AND o.currency='BDT' THEN 0.20 ELSE NULL END;
 IF rate IS NULL THEN RAISE EXCEPTION 'Unsupported commission class'; END IF;
 amount:=round(o.customer_amount*rate,4);
 INSERT INTO public.admin_profit_ledger(source_order_id,currency,work_class,settled_income,commission_rate,commission_amount,idempotency_key,settled_at)
 VALUES(o.id,o.currency,o.work_class,o.customer_amount,rate,amount,'admin-profit:'||o.id::text,now())
 ON CONFLICT(source_order_id,currency) DO NOTHING
 RETURNING id INTO new_id;
 IF new_id IS NULL THEN
  SELECT id,commission_amount,commission_rate INTO new_id,amount,rate FROM public.admin_profit_ledger WHERE source_order_id=o.id AND currency=o.currency;
 END IF;
 RETURN QUERY SELECT new_id,o.currency,amount,rate;
END $$;


CREATE OR REPLACE FUNCTION mwvip_private.get_member_wallet_balances(p_member_user_id uuid)
RETURNS TABLE(currency text,ledger_balance numeric)
LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public,mwvip_private AS $$
BEGIN
 IF p_member_user_id IS NULL OR NOT EXISTS(SELECT 1 FROM public.user_roles WHERE user_id=p_member_user_id AND role='MEMBER') THEN
  RAISE EXCEPTION 'Mapped MEMBER required';
 END IF;
 RETURN QUERY SELECT c.currency,coalesce(sum(w.amount),0)::numeric
 FROM (VALUES('BDT'::text),('USD'::text)) c(currency)
 LEFT JOIN public.wallet_ledger w ON w.account_user_id=p_member_user_id AND w.currency=c.currency
 GROUP BY c.currency ORDER BY c.currency;
END $$;

REVOKE ALL ON ALL FUNCTIONS IN SCHEMA mwvip_private FROM PUBLIC;
