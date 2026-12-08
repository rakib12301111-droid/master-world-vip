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


-- Atomic service-role RPCs keep connection metadata, encrypted credentials, and audit events consistent.
create or replace function public.owner_create_app_connection(
  p_actor_user_id uuid,
  p_provider_code text,
  p_display_name text,
  p_ciphertext text,
  p_iv text
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  new_connection public.app_connections%rowtype;
begin
  if not exists (select 1 from public.user_roles where user_id = p_actor_user_id and role = 'OWNER') then
    raise exception 'Only OWNER can create app connections';
  end if;
  if p_provider_code not in ('openai_api','slack','google_drive','github','replit','vercel','supabase','neon','cloudflare','custom_https')
     or p_display_name is null or char_length(trim(p_display_name)) not between 2 and 100
     or p_ciphertext is null or p_iv is null then
    raise exception 'Invalid connection payload';
  end if;

  insert into public.app_connections(provider_code, display_name, created_by, status)
  values (p_provider_code, trim(p_display_name), p_actor_user_id, 'connected')
  returning * into new_connection;

  insert into mwvip_private.app_connection_credentials(connection_id, ciphertext, iv, key_version)
  values (new_connection.id, p_ciphertext, p_iv, 1);

  insert into public.app_connection_audit(connection_id, actor_user_id, action, provider_code)
  values (new_connection.id, p_actor_user_id, 'connected', p_provider_code);

  return jsonb_build_object(
    'id', new_connection.id,
    'provider_code', new_connection.provider_code,
    'display_name', new_connection.display_name,
    'status', new_connection.status,
    'created_at', new_connection.created_at
  );
end;
$$;

create or replace function public.owner_revoke_app_connection(
  p_actor_user_id uuid,
  p_connection_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  existing public.app_connections%rowtype;
begin
  if not exists (select 1 from public.user_roles where user_id = p_actor_user_id and role = 'OWNER') then
    raise exception 'Only OWNER can revoke app connections';
  end if;

  select * into existing from public.app_connections where id = p_connection_id for update;
  if not found then raise exception 'Connection not found'; end if;
  if existing.status = 'revoked' then
    return jsonb_build_object('id', existing.id, 'status', 'revoked');
  end if;

  update public.app_connections
  set status = 'revoked', revoked_at = now(), updated_at = now()
  where id = p_connection_id;

  insert into public.app_connection_audit(connection_id, actor_user_id, action, provider_code)
  values (existing.id, p_actor_user_id, 'revoked', existing.provider_code);

  return jsonb_build_object('id', existing.id, 'status', 'revoked');
end;
$$;

revoke all on function public.owner_create_app_connection(uuid,text,text,text,text) from public, anon, authenticated;
revoke all on function public.owner_revoke_app_connection(uuid,uuid) from public, anon, authenticated;
grant execute on function public.owner_create_app_connection(uuid,text,text,text,text) to service_role;
grant execute on function public.owner_revoke_app_connection(uuid,uuid) to service_role;
