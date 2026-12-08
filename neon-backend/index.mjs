import pg from "pg";
import { parseTriggerDelivery } from "@neon/functions/triggers";

const { Pool } = pg;
const pool = new Pool({ connectionString: process.env.DATABASE_URL, max: 3, ssl: { rejectUnauthorized: false } });
const allowedOrigin = "https://rakib12301111-droid.github.io";
const cors = (origin) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, content-type, x-client-info",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Vary": "Origin",
});
const json = (body, status=200, headers={}) => Response.json(body, { status, headers: { "Cache-Control":"no-store", ...headers } });
const fail = (message, status, headers) => json({ success:false, error:message }, status, headers);

async function authenticate(request) {
  const token = (request.headers.get("authorization") || "").match(/^Bearer\s+(\S+)$/i)?.[1];
  if (!token) return { error: fail("Authentication required",401) };
  const base = process.env.SUPABASE_URL;
  const publicKey = process.env.SUPABASE_PUBLISHABLE_KEY;
  if (!base || !publicKey) return { error: fail("Supabase Auth bridge is not configured",503) };
  let response;
  try {
    response = await fetch(new URL("/auth/v1/user", base), {
      headers: { apikey: publicKey, Authorization: `Bearer ${token}` },
      signal: AbortSignal.timeout(8000),
    });
  } catch {
    return { error: fail("Identity provider unavailable",503) };
  }
  if (!response.ok) return { error: fail("Invalid or expired session",401) };
  const user = await response.json();
  if (!user?.id || !/^[0-9a-f-]{36}$/i.test(user.id)) return { error: fail("Invalid identity response",401) };
  const result = await pool.query("SELECT role FROM public.user_roles WHERE user_id=$1::uuid", [user.id]);
  const role = result.rows[0]?.role;
  if (!role) return { error: fail("Application role is not linked",403) };
  return { userId:user.id, role };
}
async function body(request) {
  const text = await request.text();
  if (text.length > 12000) throw new Error("Request too large");
  return text ? JSON.parse(text) : {};
}

export default {
  async fetch(request) {
    const origin = request.headers.get("origin");
    const headers = cors(origin);
    if (origin && origin !== allowedOrigin) return fail("Origin not allowed",403,headers);
    if (request.method === "OPTIONS") return new Response("ok",{headers});
    const url = new URL(request.url);
    try {
      if (request.method === "GET" && url.pathname === "/health") {
        const r = await pool.query("SELECT current_database() AS database, current_timestamp AS checked_at, current_setting('server_version') AS postgres_version");
        return json({ success:true, service:"MASTER WORLD VIP Neon Staging API", database:r.rows[0].database, postgres_version:r.rows[0].postgres_version, checked_at:r.rows[0].checked_at, supabase_auth_bridge_configured:Boolean(process.env.SUPABASE_URL && process.env.SUPABASE_PUBLISHABLE_KEY), mode:"staging" },200,headers);
      }
      if (request.method === "POST" && url.pathname === "/trigger/worker-recovery") {
        const parsed = await parseTriggerDelivery(request);
        if (!parsed.ok) return fail("Invalid scheduler delivery",parsed.error==="invalid_body"?400:401,headers);
        if (parsed.invocation.type !== "schedule" || parsed.invocation.trigger.name !== "worker-recovery-5m") return fail("Unrecognized scheduler trigger",403,headers);
        const result = await pool.query("SELECT * FROM mwvip_private.recover_expired_worker_jobs($1)",[100]);
        return json({success:true,trigger:"worker-recovery-5m",...result.rows[0]},200,headers);
      }
      if (request.method !== "POST") return fail("Method not allowed",405,headers);
      const auth = await authenticate(request);
      if (auth.error) return new Response(await auth.error.text(),{status:auth.error.status,headers:{...headers,"Content-Type":"application/json"}});
      const input = await body(request);

      if (url.pathname === "/v1/wallet/balance") {
        if (auth.role !== "MEMBER") return fail("MEMBER role required",403,headers);
        const r = await pool.query("SELECT currency,coalesce(sum(amount),0)::numeric(20,4)::text AS balance FROM public.wallet_ledger WHERE account_user_id=$1::uuid GROUP BY currency",[auth.userId]);
        const balances = { BDT:"0.0000", USD:"0.0000" };
        for (const row of r.rows) if (row.currency in balances) balances[row.currency]=row.balance;
        return json({success:true,balances,source:"append_only_ledger",read_only:true},200,headers);
      }
      if (url.pathname === "/v1/wallet/payout-request") {
        if (auth.role !== "MEMBER") return fail("MEMBER role required",403,headers);
        const amount = input.amount;
        if (!Number.isFinite(amount) || amount<=0 || !["BDT","USD"].includes(input.currency) ||
            input.method_code!=="manual_bank_review" || typeof input.idempotency_key!=="string" ||
            input.idempotency_key.length<8 || input.idempotency_key.length>160 ||
            typeof input.destination_reference!=="string" || input.destination_reference.length<8 || input.destination_reference.length>180) {
          return fail("Invalid payout request",400,headers);
        }
        const r = await pool.query("SELECT * FROM mwvip_private.request_member_payout($1::uuid,$2,$3,$4,$5,$6)",
          [auth.userId,input.currency,amount,input.method_code,input.destination_reference,input.idempotency_key]);
        return json({success:true,...r.rows[0]},201,headers);
      }
      const settlement = url.pathname.match(/^\/v1\/admin\/settlements\/([0-9a-f-]{36})\/approve$/i);
      if (settlement) {
        if (!["OWNER","ADMIN"].includes(auth.role)) return fail("OWNER or ADMIN role required",403,headers);
        if (typeof input.idempotency_key!=="string" || input.idempotency_key.length<8 || input.idempotency_key.length>180) return fail("Valid idempotency_key required",400,headers);
        const r = await pool.query("SELECT * FROM mwvip_private.approve_task_settlement($1::uuid,$2::uuid,$3)",
          [settlement[1],auth.userId,input.idempotency_key]);
        return json({success:true,...r.rows[0]},200,headers);
      }
      const payout = url.pathname.match(/^\/v1\/admin\/payouts\/([0-9a-f-]{36})\/review$/i);
      if (payout) {
        if (!["OWNER","ADMIN"].includes(auth.role)) return fail("OWNER or ADMIN role required",403,headers);
        if (!["paid","rejected","cancelled","failed"].includes(input.decision)) return fail("Unsupported payout decision",400,headers);
        const r = await pool.query("SELECT * FROM mwvip_private.review_member_payout($1::uuid,$2::uuid,$3,$4)",
          [payout[1],auth.userId,input.decision,input.provider_reference ?? null]);
        return json({success:true,...r.rows[0]},200,headers);
      }
      if (url.pathname === "/v1/worker/claim") {
        if (auth.role !== "MEMBER") return fail("MEMBER role required",403,headers);
        const lease = input.lease_seconds === undefined ? 300 : input.lease_seconds;
        if (!Number.isSafeInteger(lease) || lease<30 || lease>1800) return fail("lease_seconds must be 30..1800",400,headers);
        const r = await pool.query("SELECT * FROM mwvip_private.claim_next_worker_job($1::uuid,$2)",[auth.userId,lease]);
        return json({success:true,claimed:r.rows.length>0,job:r.rows[0] ?? null},200,headers);
      }
      const action = url.pathname.match(/^\/v1\/worker\/jobs\/([0-9a-f-]{36})\/action$/i);
      if (action) {
        if (auth.role !== "MEMBER") return fail("MEMBER role required",403,headers);
        if (!["heartbeat","submit","fail"].includes(input.action)) return fail("Unsupported worker action",400,headers);
        const lease = input.lease_seconds === undefined ? 300 : input.lease_seconds;
        if (!Number.isSafeInteger(lease) || lease<30 || lease>1800) return fail("Invalid lease_seconds",400,headers);
        const r = await pool.query("SELECT * FROM mwvip_private.worker_job_action($1::uuid,$2::uuid,$3,$4,$5,$6)",
          [auth.userId,action[1],input.action,lease,input.error_code ?? null,input.result_summary ?? null]);
        return json({success:true,...r.rows[0]},200,headers);
      }
      return fail("Route not found",404,headers);
    } catch (error) {
      const message = error instanceof SyntaxError ? "Invalid JSON body" : "Request could not be completed";
      return fail(message,error instanceof SyntaxError?400:503,headers);
    }
  }
};
