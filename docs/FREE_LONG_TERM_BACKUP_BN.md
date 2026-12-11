# MASTER WORLD VIP — Zero-cost backup operating decision (Bangla)

**Current decision: Cloudflare R2 is paused. Do not activate an R2 subscription, add a payment method, accept usage-based billing authorization, or create a paid plan. Continue with the existing GitHub Actions encrypted-backup and disposable-restore workflow.**

## Verified backup baseline

- The DB-safety workflow creates an encrypted logical backup, restores it to a disposable PostgreSQL database, compares public table and row counts, and runs a read-only migration preview.
- Latest confirmed successful GitHub artifact/restore run: [48786274786](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48786274786).
- Its encrypted artifact ID was `16523923356`; the reported SHA-256 was `c16f0cbcbcee5e4d5b73a287d10d019f8cae3f79f661b72de13166924348a76f`.
- The artifact is a GitHub Actions artifact, not a permanent or independent off-site backup.
- The workflow uses 90-day artifact retention. This is temporary retention, not long-term archival.
- The R2-enabled workflow path remains optional in code, but R2 upload and second-copy restore must remain skipped unless the owner separately reconsiders the billing decision and completes a new explicit review. Do not interpret a skipped R2 step as success.
- A repository secret named `R2_ACCOUNT_ID` may exist, but by itself it does not configure or enable R2. Do not add the other R2 credentials while this pause is in effect.

## Operating procedure for GitHub artifact copies

1. After a successful backup/restore run, download the encrypted backup artifact from that run's **Artifacts** section.
2. Verify the downloaded ZIP opens and contains the encrypted dump plus non-secret restore reports.
3. Copy the encrypted ZIP to owner-controlled offline storage, such as an external drive, kept physically separate from the primary device.
4. Keep the encryption passphrase separately in a secure password manager or sealed offline record. Never store the passphrase beside the backup.
5. Record the run ID, date, artifact ID, checksum, and restore result in the owner's backup register.
6. Periodically perform a restore drill in a disposable database. A downloaded ZIP alone is not proof of recoverability.
7. Keep at least two encrypted copies on separate media/locations where practical; replace a copy only after a newer copy is verified.

**Important:** GitHub artifact storage is temporary. The offline copy requires the owner to download and store each backup. This repository change does not create a physical copy or an automatic independent off-site replica.

## R2 billing safety decision

- Do not click **Add R2 subscription to my account** or **Activate R2**.
- Do not add a payment method, complete billing-address checkout, or accept authorization to charge a card for usage above free limits.
- Do not create or add `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, or `R2_BUCKET` secrets while R2 is paused.
- No Cloudflare bucket, API token, subscription, or payment authorization is claimed as configured by this repository change.
- Reconsidering R2 requires a separate owner decision after reviewing current pricing, billing terms, and spending controls.

## Public repository restrictions

This repository is public. Never upload database dumps, even encrypted ones, as public GitHub Release assets or commit them to the repository. Keep encryption passphrases out of GitHub, chat, issues, and logs.

## Explicit safety boundaries

- This documentation update does not access or modify any Supabase database.
- No production migration is applied or authorized.
- Login Release, Worker Runtime, Wallet, Payment, and Billing remain disabled unless separately reviewed and approved.
- Report off-site backup as **NOT COMPLETE** until a separate destination is configured and a second-copy restore drill passes. Report offline-copy status only after the owner confirms the copy exists and has been verified.
