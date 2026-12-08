-- MASTER WORLD VIP: OWNER-controlled App Connect registry and encrypted credential vault.
-- Target project: arjgfuerunsxkonfkord only.
-- Does not touch roles, authentication, wallet, payments, subscriptions, or referral data.
-- Credentials are encrypted by the Edge Function before storage; plaintext is never stored.

create schema if not exists mwvip_private;
revoke all on schema mwvip_private from public, anon, authenticated;
grant usage on schema mwvip_private to service_role;

create table if not exists public.app_connections (
  id uuid primary key default gen_random_uuid(),
  provider_code text not null check (provider_code in (
    'openai_api', 'slack', 'google_drive', 'github', 'replit',
    'vercel', 'supabase', 'neon', 'cloudflare', 'custom_https'
  )),
  display_name text not null check (char_length(display_name) between 2 and 100),
  status text not null default 'connected' check (status in ('connected', 'revoked')),
  created_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  revoked_at timestamptz
);

create index if not exists app_connections_status_provider_idx
  on public.app_connections(status, provider_code);

create table if not exists mwvip_private.app_connection_credentials (
  connection_id uuid primary key references public.app_connections(id) on delete restrict,
  ciphertext text not null,
  iv text not null,
  key_version smallint not null default 1 check (key_version = 1),
  updated_at timestamptz not null default now()
);

create table if not exists public.app_connection_audit (
  id bigint generated always as identity primary key,
  connection_id uuid not null references public.app_connections(id) on delete restrict,
  actor_user_id uuid not null references auth.users(id) on delete restrict,
  action text not null check (action in ('connected', 'revoked')),
  provider_code text not null,
  occurred_at timestamptz not null default now(),
  metadata jsonb not null default '{}'::jsonb
);

create index if not exists app_connection_audit_connection_time_idx
  on public.app_connection_audit(connection_id, occurred_at desc);

alter table public.app_connections enable row level security;
alter table public.app_connections force row level security;
alter table public.app_connection_audit enable row level security;
alter table public.app_connection_audit force row level security;
alter table mwvip_private.app_connection_credentials enable row level security;
alter table mwvip_private.app_connection_credentials force row level security;

revoke all on public.app_connections from public, anon, authenticated;
revoke all on public.app_connection_audit from public, anon, authenticated;
revoke all on mwvip_private.app_connection_credentials from public, anon, authenticated;
grant all on public.app_connections to service_role;
grant all on public.app_connection_audit to service_role;
grant all on mwvip_private.app_connection_credentials to service_role;
grant usage, select on sequence public.app_connection_audit_id_seq to service_role;

create or replace function public.prevent_app_connection_audit_mutation()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  raise exception 'App connection audit records are immutable';
end;
$$;

drop trigger if exists app_connection_audit_immutable on public.app_connection_audit;
create trigger app_connection_audit_immutable
before update or delete on public.app_connection_audit
for each row execute function public.prevent_app_connection_audit_mutation();

comment on table public.app_connections is
  'OWNER-approved provider connection metadata. All direct browser access is revoked; use the connection-admin Edge Function.';
comment on table mwvip_private.app_connection_credentials is
  'Encrypted provider credentials only. Ciphertext is produced server-side using APP_CONNECTION_ENCRYPTION_KEY; never store plaintext.';
comment on table public.app_connection_audit is
  'Append-only audit trail for OWNER connection creation and revocation.';
