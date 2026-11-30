# MASTER WORLD VIP — New App (Fresh Start)

This is a clean, isolated starter for the new MASTER WORLD VIP application.

## Safety boundary
- Work is on branch: `new-master-world-vip-app`.
- The existing `main` branch and published GitHub Pages site are unchanged.
- No Supabase project, Auth user, database, payment, wallet, or production resource is modified.
- This first delivery is a front-end foundation only. Login buttons are intentionally not connected to authentication until the new auth design and environment are verified.

## Open the preview
Open `index.html` in a browser, or enable GitHub Pages for this folder only after review. Do not change the existing Pages source yet.

## Initial scope
1. New luxury dark/navy/gold app shell.
2. Separate OWNER, ADMIN, MEMBER entry points.
3. Responsive layout for Android/mobile and desktop.
4. Clear placeholder states; no fake login success.

## Next build gates
- Agree the new app name/brand text and role permissions.
- Create a fresh Staging backend, separate from Production.
- Implement and test OWNER, ADMIN, MEMBER authentication independently.
- Add automation/work engine only after role access and security tests pass.

## Not included yet
Real authentication, database writes, customer orders, worker execution, payments, wallet balances, payouts, or earnings. These must never be represented as live until implemented and tested.


## Built-in update system (v0.2.0)
- The app checks the branch's `new-app/version.json` manifest without caching.
- A newer semantic version is announced in the app; the user chooses when to reload.
- Release notes are stored in `new-app/CHANGELOG_BN.md`.
- Updates are not silently installed. Publish the new app build and manifest to the configured hosting target before users can receive it.
- This is a release-notification/reload mechanism, not yet an automatic deployment pipeline. GitHub Pages deployment must be configured separately after the new app is approved.
