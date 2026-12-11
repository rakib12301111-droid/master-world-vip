#!/usr/bin/env python3
"""Static safety checks for the AI Co-Administrator readiness console."""
from pathlib import Path
import sys

ui = Path("www/index.html").read_text(encoding="utf-8")
doc = Path("docs/AI_COADMIN_IMPLEMENTATION_BN.md").read_text(encoding="utf-8")
proxy = Path("supabase/functions/ai-assistant/index.ts").read_text(encoding="utf-8")
checks = {
    "AI Co-Administrator readiness console is visible in AI Center": 'id="aiCoadminReadiness"' in ui,
    "UI distinguishes ChatGPT connector access from app runtime": "ChatGPT connector" in ui and "app runtime" in ui,
    "UI clearly marks action execution as disabled": "AI action execution: NOT ENABLED" in ui,
    "UI does not claim the AI assistant is a privileged executor": "text assistant only" in ui,
    "GitHub connector status is labelled as ChatGPT-side only": "GitHub — ChatGPT connector" in ui,
    "Vercel connector status is labelled as ChatGPT-side only": "Vercel — ChatGPT connector" in ui,
    "Supabase target project visibility is accurately disclosed": "arjgfuerunsxkonfkord" in ui and "VERIFIED" in ui and "PostgreSQL 17.12" in ui,
    "Railway zero-project status is disclosed": "Railway" in ui and "0 projects" in ui,
    "No provider credential or service-role key is embedded in the page": not any(x in ui for x in ("OPENAI_API_KEY", "AI_PROVIDER_API_KEY", "SUPABASE_SERVICE_ROLE_KEY", "GITHUB_ACTIONS_TOKEN")),
    "Existing AI proxy still authenticates the Supabase session": 'sb.auth.getUser()' in proxy and 'if (error || !user)' in proxy,
    "Implementation plan preserves human Owner authority": "OWNER-এর মালিকানা" in doc and "human OWNER confirmation" in doc,
    "Implementation plan requires server-side authorization": "server-side" in doc and "client-supplied role" in doc,
    "Implementation plan requires exact-action approval and audit": "action hash" in doc and "append-only" in doc,
    "Implementation plan prohibits treating ChatGPT connector as app credentials": "অ্যাপের নিজস্ব runtime credential নয়" in doc,
    "Implementation plan keeps production and financial release gates": "Login Release, Wallet, Payment, Referral Reward" in doc,
    "AI execution remains explicitly not live": "এখনই Admin/Owner execution permission দেওয়া হয়নি" in doc,
}
for label, passed in checks.items():
    print(("PASS" if passed else "FAIL") + " — " + label)
failed = [label for label, passed in checks.items() if not passed]
if failed:
    print(f"\n{len(failed)} safety check(s) failed.", file=sys.stderr)
    sys.exit(1)
print(f"\nAll {len(checks)} AI Co-Administrator readiness checks passed.")
