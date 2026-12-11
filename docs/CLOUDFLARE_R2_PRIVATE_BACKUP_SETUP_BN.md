# MASTER WORLD VIP — Cloudflare R2 integration (PAUSED)

## Owner decision

Cloudflare R2 setup is paused to avoid unexpected charges. Do not activate an R2 subscription, click **Add R2 subscription to my account** or **Activate R2**, add a payment method, complete billing checkout, or accept usage-based billing authorization.

No Cloudflare bucket, API token, R2 subscription, or payment authorization is confirmed as created. The repository may contain the `R2_ACCOUNT_ID` Actions secret, but that single identifier does not activate R2 or permit the workflow to upload objects.

## Required state while paused

- Do not create or add `R2_ACCESS_KEY_ID`.
- Do not create or add `R2_SECRET_ACCESS_KEY`.
- Do not create or add `R2_BUCKET`.
- Do not run an R2 provisioning or billing action.
- Keep the optional R2 workflow branch inactive. A skipped R2 upload or restore step is **not** an off-site backup success.
- Continue using the existing GitHub Actions encrypted backup, disposable restore, row-count verification, and read-only migration preview.

## Current GitHub backup workflow

1. Create an encrypted logical backup of the approved NEW Supabase project.
2. Restore it into a disposable PostgreSQL service database.
3. Compare source and restored public table counts and row counts.
4. Run the read-only NEW-project migration preview.
5. Upload the encrypted archive and non-secret verification reports as a GitHub Actions artifact with the workflow's configured 90-day retention.

The latest confirmed successful artifact/restore run is [48786274786](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48786274786), artifact ID `16523923356`. GitHub Actions artifacts are temporary and are not permanent off-site storage.

## Optional future reactivation

R2 may be reconsidered only after a separate explicit owner decision. Before any activation, review the then-current pricing, free-tier limits, usage-based billing terms, payment-method requirements, and account spending controls. If the owner still wants R2, create a private bucket and a bucket-scoped least-privilege token, then add the required secrets directly in GitHub. Never paste access keys or secret keys into chat, issues, pull requests, or repository files.

## Safety boundaries

This document does not create a bucket or token, change Cloudflare billing, or modify Supabase. Production migrations remain unapplied. Login Release, Worker Runtime, Wallet, and Payment remain OFF.
