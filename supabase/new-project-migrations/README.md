# NEW Supabase project migration history

This directory is the incremental migration history for project `arjgfuerunsxkonfkord` only.

- The legacy `supabase/migrations/` directory belongs to the older repository migration lineage and must not be pushed to the NEW project.
- The four source migrations were copied from the NEW-project rebuild branch because their versions are already present in the live NEW project's migration history.
- Three historical version-marker files are intentionally empty because those versions were applied to the NEW project before their original SQL was synchronized into this repository. They preserve version alignment only; they are not bootstrap SQL.
- A fresh project must NOT be built from these markers. Restore the encrypted verified backup first, then apply incremental migrations after exact migration-list comparison.
- Any new migration must be added here, tested against disposable PostgreSQL, and only then considered for the NEW project.
- Production push remains gated by encrypted backup, successful isolated restore, exact target URL verification, and `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.

Do not treat this directory as a complete from-zero schema bootstrap.
