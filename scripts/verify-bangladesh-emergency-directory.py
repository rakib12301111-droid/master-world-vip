#!/usr/bin/env python3
from html.parser import HTMLParser
from pathlib import Path

PAGE = Path("app/emergency/index.html")
ROOT = Path("index.html")
source = PAGE.read_text(encoding="utf-8")
root = ROOT.read_text(encoding="utf-8")

class DirectoryParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.cards = 0
        self.links = []
        self.in_card = False
        self.text = []
    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "article" and "card" in attrs.get("class", "").split():
            self.cards += 1
            self.in_card = True
        if tag == "a":
            self.links.append(attrs.get("href", ""))
    def handle_endtag(self, tag):
        if tag == "article":
            self.in_card = False

parser = DirectoryParser()
parser.feed(source)
assert parser.cards == 9, f"expected 9 verified service cards, found {parser.cards}"
assert "999" in source and 'href="tel:999"' in source
assert "102" in source and 'href="tel:102"' in source
assert "16163" in source and 'href="tel:16163"' in source
assert "16263" in source and 'href="tel:16263"' in source
assert "1090" in source and 'href="tel:1090"' in source
assert "1098" in source and 'href="tel:1098"' in source
assert "16430" in source and 'href="tel:16430"' in source
assert "16123" in source and 'href="tel:16123"' in source
assert all(h.startswith("https://") for h in parser.links if not h.startswith("tel:"))
assert 'href="./app/emergency/index.html"' in root
assert "সরকারি উৎস" in source and "সংশ্লিষ্ট সরকারি উৎসে যাচাই করুন" in source
assert "No login, location tracking or personal data collection" in source
for forbidden in ["SUPABASE_SERVICE_ROLE_KEY", "service_role", "wallet_ledger", "payment_webhook"]:
    assert forbidden not in source, f"unexpected backend/financial reference: {forbidden}"
print("PASS — 9 official-source emergency directory cards")
print("PASS — direct tel links and HTTPS source links")
print("PASS — landing-page navigation")
print("PASS — no login, tracking, database, wallet or payment integration")
