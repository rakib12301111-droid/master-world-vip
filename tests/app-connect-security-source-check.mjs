import { readFileSync } from "node:fs";
import assert from "node:assert/strict";

const migration = readFileSync("supabase/migrations/20261208120000_owner_controlled_app_connections.sql", "utf8");
const endpoint = readFileSync("supabase/functions/connection-admin/index.ts", "utf8");
const config = readFileSync("supabase/config.toml", "utf8");

assert.match(migration, /enable row level security/i);
assert.match(migration, /force row level security/i);
assert.match(migration, /revoke all on public\.app_connections from public, anon, authenticated/i);
assert.match(migration, /mwvip_private\.app_connection_credentials/i);
assert.match(migration, /before update or delete/i);
assert.match(endpoint, /auth\.getUser\(token\)/);
assert.match(endpoint, /role !== "OWNER"/);
assert.match(endpoint, /integrations\.read/);
assert.match(endpoint, /AES-GCM/);
assert.match(endpoint, /APP_CONNECTION_ENCRYPTION_KEY/);
assert.match(endpoint, /MEMBER cannot access App Connect/);
assert.match(endpoint, /Only OWNER can create or revoke app connections/);
assert.match(endpoint, /Cache-Control.*no-store/);
assert.match(endpoint, /owner_create_app_connection/);
assert.match(endpoint, /owner_revoke_app_connection/);
assert.match(migration, /grant execute on function public.owner_create_app_connection.*to service_role/i);
assert.match(migration, /grant execute on function public.owner_revoke_app_connection.*to service_role/i);
assert.match(config, /\[functions\.connection-admin\]\nverify_jwt = true/);
console.log("PASS: App Connect source security guards are present.");
