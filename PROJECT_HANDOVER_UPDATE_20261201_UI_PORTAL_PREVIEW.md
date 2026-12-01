# UI portal preview update — 1 December 2026

## Completed in this update
- Added a mobile-responsive root portal page at `index.html`.
- Added direct navigation to the existing OWNER, ADMIN and MEMBER login entry pages.
- Added a visual overview of the intended Customer Order, 24/7 Automatic Work, Smart Assignment, Wallet, Plans and Security modules.
- Clearly labelled the portal and module panels as a preview/scaffold; it does not claim live order, payment, work or earning functionality.
- Corrected `README.md` to reflect the applied foundation migrations, backup scope, OWNER/ADMIN role mapping evidence and unresolved MEMBER/Auth release gates. The previous README incorrectly said no migrations had been applied.

## Current verified limits
- The root preview is committed to the `clean-rebuild-master-world-vip` branch. Whether it is visible at the public GitHub Pages URL depends on the repository's Pages publishing branch/source configuration; this update did not change that setting.
- OWNER and ADMIN role mappings were verified in provisioning run #6; MEMBER invite was rate-limited (HTTP 429) and remains incomplete.
- Invitation acceptance and password setup for each mailbox are not independently verified.
- Login remains intentionally disabled in `app/shared/config.js` (`anonKey` blank; `authReleaseEnabled: false`).
- Role dashboard pages are UI scaffolds; business modules are not yet connected to production data/actions.
- No Production migration, Auth password change, role-map mutation, invite retry, or login-release toggle was performed in this UI update.

## Next steps
1. Configure verified SMTP or wait until the Supabase Auth email quota reset is confirmed, then invite MEMBER.
2. Have each account owner accept their own invitation and set their own password.
3. Complete 3/3 positive and cross-role negative login/authorization tests.
4. Only then review whether the login release gate can be enabled.
5. Implement the real order/payment/worker/assignment/wallet services and their end-to-end tests.
