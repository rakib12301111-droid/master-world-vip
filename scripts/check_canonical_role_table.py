#!/usr/bin/env python3
"""Guard the clean-rebuild Supabase code against legacy role-table references."""

from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
SCAN_ROOTS = (
    ROOT / "supabase" / "functions",
    ROOT / "supabase" / "migrations",
    ROOT / "supabase" / "tests",
)
SUFFIXES = {".ts", ".tsx", ".js", ".jsx", ".sql"}
LEGACY = "app_user_roles"

failures = []
scanned = 0
for scan_root in SCAN_ROOTS:
    if not scan_root.exists():
        continue
    for path in sorted(scan_root.rglob("*")):
        if not path.is_file() or path.suffix.lower() not in SUFFIXES:
            continue
        scanned += 1
        try:
            lines = path.read_text(encoding="utf-8").splitlines()
        except UnicodeDecodeError:
            failures.append(f"{path.relative_to(ROOT)}: not valid UTF-8")
            continue
        for line_number, line in enumerate(lines, start=1):
            if LEGACY in line.lower():
                failures.append(
                    f"{path.relative_to(ROOT)}:{line_number}: legacy role-table reference"
                )

role_gate = ROOT / "supabase" / "functions" / "role-gate" / "index.ts"
if not role_gate.exists():
    failures.append("supabase/functions/role-gate/index.ts: missing canonical role gate")
else:
    role_gate_text = role_gate.read_text(encoding="utf-8")
    if '.from("user_roles")' not in role_gate_text:
        failures.append("role-gate must read roles from public.user_roles")
    if '.from("admin_permission_scopes")' not in role_gate_text:
        failures.append("role-gate must continue enforcing ADMIN permission scopes")

if failures:
    print("FAIL: canonical role-table guard")
    for failure in failures:
        print(f"- {failure}")
    sys.exit(1)

print(f"PASS: scanned {scanned} Supabase function, migration, and test source files.")
print("PASS: no app_user_roles references found in active clean-rebuild code.")
print("PASS: role-gate uses user_roles and retains ADMIN permission-scope checks.")
