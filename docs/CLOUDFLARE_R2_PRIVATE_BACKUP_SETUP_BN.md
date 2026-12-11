# MASTER WORLD VIP — Cloudflare R2 Private Backup Setup

## Purpose
The backup workflow can upload the encrypted logical database backup to a private Cloudflare R2 bucket, download that exact object again, verify its SHA-256 checksum, decrypt it only inside the ephemeral GitHub Actions runner, and restore it into a second disposable PostgreSQL database.

## Required GitHub Actions repository secrets
Configure these four secrets in the repository's Settings → Secrets and variables → Actions:
- `R2_ACCOUNT_ID`
- `R2_ACCESS_KEY_ID`
- `R2_SECRET_ACCESS_KEY`
- `R2_BUCKET`

Also retain the existing `NEW_SUPABASE_DB_URL` and `BACKUP_ENCRYPTION_PASSPHRASE` secrets. Never paste any secret or encryption passphrase into issues, pull requests, chat, logs, or repository files.

## Bucket and access policy
Create a dedicated R2 bucket with private access (not public-read). Use an R2 token scoped only to this bucket with the minimum object read/write permissions needed by the workflow. Do not enable public access, website hosting, or broad account-wide credentials. Keep the encryption passphrase separate from the R2 access credentials.

## Workflow behavior
1. Create an encrypted backup; the plaintext dump is removed from the runner after encryption.
2. Run the existing disposable restore and compare public table counts and row counts.
3. If all four R2 secrets are present, upload the encrypted backup, its SHA-256 file, and non-secret reports.
4. Download the uploaded encrypted object into the runner and verify SHA-256 before decryption.
5. Decrypt only inside the ephemeral runner and restore to a separate disposable database named `mwvip_restore_r2`.
6. Compare source and second-restore public table counts and row counts. Any mismatch fails the job.
7. If R2 secrets are missing, R2 upload and second-copy restore are skipped and the workflow emits a warning. A skipped step is not a successful off-site backup.

## Cost and retention
Cloudflare R2 pricing/free allowances can change and usage above free allowances may incur charges. This repository workflow does not create a bucket, create an R2 token, enter billing details, or enable a paid plan. The account owner must review current Cloudflare pricing and account billing settings before configuring R2.

GitHub Actions artifacts remain a separate temporary convenience copy with the workflow's configured 90-day retention. R2 retention/lifecycle policy is controlled separately in Cloudflare. Do not claim long-term off-site protection until an actual R2 upload, checksum-verified download, and second-copy restore drill all pass.

## Safety boundaries
This workflow only reads the configured NEW Supabase database to produce a logical backup and runs restore tests in disposable PostgreSQL service databases. The migration command remains `db push --dry-run`; production migrations are not applied. Login Release, Worker Runtime, Wallet/Payment, and Billing remain OFF. No secrets or plaintext database dumps are committed to Git.
