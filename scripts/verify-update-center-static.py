#!/usr/bin/env python3
from pathlib import Path
from urllib.parse import urlsplit
import re
ROOT=Path(".")
PAGE=Path("app/update-center/index.html").read_text(encoding="utf-8")
HOME=Path("index.html").read_text(encoding="utf-8")
SW=Path("sw.js").read_text(encoding="utf-8")
required=["app/emergency/index.html","app/global-directory/index.html","app/crisis-info/index.html","app/global-news/index.html","app/offline/index.html","app/explore-services/index.html","app/explore-services/service.html"]
for path in required:
    assert (ROOT/path).is_file(), f"missing static module: {path}"
    if path.startswith("app/") and path not in ("app/explore-services/service.html",):
        assert f'href="../{path.removeprefix("app/")}' in PAGE, f"Update Center link missing: {path}"
assert 'href="./app/update-center/index.html"' in HOME
assert "./app/update-center/index.html" in SW
assert "./app/explore-services/service.html" in SW
assert "Airplane mode" in PAGE and "PASS বলা হবে না" in PAGE
assert "live flag false" in PAGE and "47688803302" in PAGE
assert "service_role" not in PAGE and "SUPABASE_SERVICE_ROLE_KEY" not in PAGE
assert "payment_webhook" not in PAGE and "wallet_ledger" not in PAGE
for f in ["app/update-center/index.html","app/global-news/index.html","app/offline/index.html","app/explore-services/index.html","app/explore-services/service.html"]:
    html=Path(f).read_text(encoding="utf-8")
    for href in re.findall(r'href="([^"]+)"',html):
        path=urlsplit(href).path
        if path.startswith(("../","./")):
            target=(Path(f).parent/path).resolve()
            assert target.is_file(), f"broken local link in {f}: {href}"
print("PASS — Update Center links to every verified static module")
print("PASS — Update Center linked from Home and included in offline shell")
print("PASS — Explore Services category route resolves to safe information page")
print("PASS — pending Android acceptance and Vercel live-flag limitation disclosed")
print("PASS — local navigation targets exist; no privileged credentials or payment hooks")
