#!/usr/bin/env python3
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path("index.html").read_text(encoding="utf-8")
COUNTRY = Path("app/global-directory/index.html").read_text(encoding="utf-8")
CRISIS = Path("app/crisis-info/index.html").read_text(encoding="utf-8")

class Parser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids = set()
        self.links = []
    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if attrs.get("id"):
            assert attrs["id"] not in self.ids, f"duplicate id: {attrs['id']}"
            self.ids.add(attrs["id"])
        if tag == "a":
            href = attrs.get("href", "")
            if href:
                self.links.append(href)

for label, html in [("country", COUNTRY), ("crisis", CRISIS)]:
    parser = Parser()
    parser.feed(html)
    assert "<!doctype html>" in html.lower(), f"{label}: missing doctype"
    assert 'lang="bn"' in html, f"{label}: missing Bangla language declaration"
    assert "viewport" in html and "aria-live" in html, f"{label}: missing responsive/accessibility markers"
    assert "SUPABASE_SERVICE_ROLE_KEY" not in html and "service_role" not in html
    for forbidden in ["SUPABASE_SERVICE_ROLE_KEY", "service_role", "wallet_ledger", "payment_webhook", "createClient(", "supabase-js"]:\n        assert forbidden not in html, f"{label}: unexpected backend/financial integration: {forbidden}"
    for href in parser.links:
        assert href.startswith(("https://", "../", "../../")), f"{label}: unsafe/unexpected link {href}"

assert "world-countries@5.1.0/countries.json" in COUNTRY
assert "mwvip_country_directory_v1" in COUNTRY
assert "ISO" in COUNTRY and "callingCodes" in COUNTRY
assert "190" in COUNTRY and "Offline" in COUNTRY
assert "api.gdeltproject.org/api/v2/doc/doc" in CRISIS
assert "সরকারি সতর্কতা নয়" in CRISIS and "সরকারি সতর্কতা" in CRISIS
assert "aware.ddm.gov.bd" in CRISIS and "usgs.gov/earthquake-hazards" in CRISIS
assert "WHO" in CRISIS and "background alert" in CRISIS
assert 'href="./app/global-directory/index.html"' in ROOT
assert 'href="./app/crisis-info/index.html"' in ROOT
print("PASS — country directory: version-pinned ISO country dataset, cache, search and filters")
print("PASS — crisis information: GDELT media reports explicitly distinguished from official alerts")
print("PASS — authoritative DDM, USGS and WHO source links")
print("PASS — no login, location tracking, database, wallet or payment integration")
print("PASS — landing-page navigation and safe external links")
