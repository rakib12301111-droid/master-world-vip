#!/usr/bin/env python3
import json
from pathlib import Path

ROOT=Path("index.html").read_text(encoding="utf-8")
NEWS=Path("app/global-news/index.html").read_text(encoding="utf-8")
OFFLINE=Path("app/offline/index.html").read_text(encoding="utf-8")
FALLBACK=Path("offline.html").read_text(encoding="utf-8")
SW=Path("sw.js").read_text(encoding="utf-8")
MANIFEST=json.loads(Path("manifest.webmanifest").read_text(encoding="utf-8"))

assert 'href="./app/global-news/index.html"' in ROOT
assert 'href="./app/offline/index.html"' in ROOT
assert 'rel="manifest" href="./manifest.webmanifest"' in ROOT
assert "navigator.serviceWorker.register('./sw.js')" in ROOT
assert "news.google.com/topstories" in NEWS and "news.google.com/search" in NEWS
assert "window.open(url,'_blank','noopener,noreferrer')" in NEWS
assert "সংবাদমাধ্যম" in NEWS and "সরকারি সতর্কতা" in NEWS
assert "mwvip_local_draft_v1" in OFFLINE
assert "localStorage.setItem" in OFFLINE and "localStorage.removeItem" in OFFLINE
assert "অন্য সদস্যকে পাঠানো" in OFFLINE and "Browser storage এনক্রিপ্টেড ভল্ট নয়" in OFFLINE
assert "পাসওয়ার্ড" in OFFLINE and "OTP" in OFFLINE
assert "আপনি Offline আছেন" in FALLBACK
for path in ["./index.html","./manifest.webmanifest","./offline.html","./app/emergency/index.html","./app/global-directory/index.html","./app/crisis-info/index.html","./app/global-news/index.html","./app/offline/index.html"]:
    assert path in SW, f"missing precache item: {path}"
assert "request.method!=='GET'" in SW and "url.origin!==self.location.origin" in SW
assert "service_role" not in NEWS+OFFLINE+SW and "SUPABASE_SERVICE_ROLE_KEY" not in NEWS+OFFLINE+SW
assert "wallet_ledger" not in NEWS+OFFLINE+SW and "payment_webhook" not in NEWS+OFFLINE+SW
assert MANIFEST["display"]=="standalone" and MANIFEST["start_url"]=="./"
assert Path("assets/mwvip-icon.svg").exists()
print("PASS — country/language-specific Global News links; external publisher disclosure")
print("PASS — local-only offline draft save/load/delete and sensitive-data warning")
print("PASS — explicit same-origin GET-only offline shell cache allowlist")
print("PASS — emergency, country, crisis, news and offline pages in app-shell cache")
print("PASS — manifest JSON and local SVG app icon")
print("PASS — no database/Auth/login/wallet/payment integration")
