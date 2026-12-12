
create extension if not exists pg_cron with schema pg_catalog;

grant usage on schema cron to postgres;
grant all privileges on all tables in schema cron to postgres;

select cron.schedule(
  'mwvip-worker-recover-expired',
  '*/5 * * * *',
  $$select * from mwvip_private.recover_expired_worker_jobs(100);$$
);
