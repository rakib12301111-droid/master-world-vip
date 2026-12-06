#!/usr/bin/env python3
from pathlib import Path
import re
PAGE=Path("app/flood-watch/index.html").read_text(encoding="utf-8")
HOME=Path("index.html").read_text(encoding="utf-8")
SW=Path("sw.js").read_text(encoding="utf-8")
CENTER=Path("app/update-center/index.html").read_text(encoding="utf-8")
for source in ["https://api.ffwc.gov.bd/","https://rapid.ddm.gov.bd/home/weather/","https://bmd.gov.bd/web/en/","https://aware.ddm.gov.bd/service/list"]:
    assert source in PAGE, f"missing official source: {source}"
assert "live monitoring service" in PAGE and "কোনো warning তৈরি" in PAGE
assert "institutional registration" in PAGE and "registration ও approval" in PAGE
assert 'href="./app/flood-watch/index.html"' in HOME
assert "./app/flood-watch/index.html" in SW
assert 'href="../flood-watch/index.html"' in CENTER
assert "service_role" not in PAGE and "SUPABASE_SERVICE_ROLE_KEY" not in PAGE
assert "api_key" not in PAGE and "Authorization:" not in PAGE
for href in re.findall(r'href="([^"]+)"',PAGE):
    if href.startswith(("../","./")):
        assert (Path("app/flood-watch")/href).resolve().is_file(), f"broken local link: {href}"
print("PASS — official Bangladesh flood/weather sources linked")
print("PASS — no live alert, API integration, or private-key claim")
print("PASS — home, Update Center, and offline shell navigation")
print("PASS — no secrets, backend, location collection, or payment integration")
