# MASTER WORLD VIP — Clean Rebuild

This branch is the clean implementation workspace. The previous branch and Git history remain available as an archive; this branch intentionally contains no copied legacy application implementation.

## Delivery gates
1. New database architecture and security review.
2. Separate OWNER, ADMIN, MEMBER authentication entry points and server-enforced authorization.
3. Password recovery with verified email flow.
4. Three distinct accounts, isolated sessions, positive and negative permission tests (3/3 PASS).
5. Only after the role gate: 24/7 worker, customer order intake, validation, assignment, execution, completion verification and audit trails.

## Important status
The SQL migration is a draft and has not been applied. The HTML pages are UI scaffolds and are not connected to Supabase Auth. Do not treat them as working authentication. No production resources are changed.

## Scale target
Long-term architecture target: 900M+ customers and 500M+ projects/work items. This is a capacity goal, not current deployed capacity. It requires staged infrastructure, partitioning/sharding, queues, regional deployment, cost modelling and load testing.
