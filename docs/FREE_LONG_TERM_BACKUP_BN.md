# MASTER WORLD VIP — Zero-cost long-term backup guidance (Bangla)

**Status: Guidance committed for review; no new off-site destination has been configured or tested.**

## Verified current position

- The public GitHub repository's DB-safety workflow creates an encrypted logical backup, restores it to a disposable PostgreSQL database, compares public table and row counts, and runs a read-only migration preview.
- The latest verified run is [48786274786](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48786274786).
- Its encrypted artifact is a GitHub Actions artifact, not an independent long-term backup service.
- This repository is **public**. Never upload database dumps, even encrypted ones, as public GitHub Release assets or commit them to the repository. Keep encryption passphrases out of GitHub, chat, issues, and logs.
- Public-repository Actions artifacts have a maximum retention of 90 days; a workflow setting cannot make them permanent. GitHub storage/quota policies still apply.

## Recommended zero-recurring-cost fallback: owner-controlled offline copy

This is a manual second copy, not an automatic cloud archive:

1. After a successful backup/restore run, download the encrypted backup artifact from the run's **Artifacts** section.
2. Verify the downloaded ZIP opens and contains the encrypted dump plus non-secret restore reports. Do not decrypt it on a shared/public device.
3. Copy the encrypted ZIP to an owner-controlled external drive or other offline storage kept physically separate from the primary device.
4. Keep the encryption passphrase separately in a secure password manager or sealed offline record. Never store the passphrase beside the backup.
5. Record the run ID, date, artifact ID, checksum (if available), and restore result in the owner's backup register.
6. Periodically perform a restore drill in a disposable database. A downloaded ZIP alone is not proof of recoverability.
7. Keep at least two encrypted copies on separate media/locations where practical; replace a copy only after a newer copy is verified.

**Important:** This fallback requires the owner to download and store each backup. It does not provide automatic off-site replication, and it depends on available local storage/media. No physical copy has been created by this repository change.

## Optional cloud archive assessment

Cloudflare R2 currently documents a Standard free allowance of 10 GB-month, 1 million Class A requests, and 10 million Class B requests per month; usage above the included allowance can incur charges. The free allowance is not a guarantee of zero cost if usage exceeds it. R2 credentials/bucket are not configured in this project. Do not enable billing, create a paid plan, or add R2 secrets without a separate owner decision and a cost-control review.

## Do not use public GitHub Releases for database backups

Because this repository is public, Release assets would be publicly downloadable. Encryption reduces exposure but does not make public distribution an acceptable backup destination for production database data. Do not change the workflow to publish encrypted database dumps as release assets.

## Explicit safety boundaries

- This document change does not access or modify any Supabase database.
- No production migration is applied or authorized.
- Login Release, Worker Runtime, Wallet, and Payment remain disabled unless separately reviewed and approved.
- Mark long-term off-site backup **NOT COMPLETE** until a second destination is configured or the owner confirms a separate offline copy and a successful restore drill.
