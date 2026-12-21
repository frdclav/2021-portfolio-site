#!/usr/bin/env bash
# Static checks for the site/ folder. Run by the "build" CI job and before
# deploy. No dependencies beyond bash and python3.
set -euo pipefail

cd "$(dirname "$0")/.."

fail() { echo "check-site: $*" >&2; exit 1; }

[ -f site/index.html ] || fail "site/index.html is missing"
[ -f site/CNAME ] || fail "site/CNAME is missing"
[ "$(tr -d '[:space:]' < site/CNAME)" = "frdc.info" ] || fail "site/CNAME must contain frdc.info"

for page in site/*.html; do
  grep -q '<html lang=' "$page" || fail "$page has no lang attribute"
  grep -q '<title>' "$page" || fail "$page has no <title>"
  grep -q 'name="viewport"' "$page" || fail "$page has no viewport meta tag"
done

# Every opened tag must be closed, in order (void elements excepted).
python3 - site/*.html <<'PY'
import sys
from html.parser import HTMLParser

VOID = {"area", "base", "br", "col", "embed", "hr", "img", "input", "link",
        "meta", "source", "track", "wbr"}

class Checker(HTMLParser):
    def __init__(self):
        super().__init__()
        self.stack = []
    def handle_starttag(self, tag, attrs):
        if tag not in VOID:
            self.stack.append((tag, self.getpos()[0]))
    def handle_startendtag(self, tag, attrs):
        pass
    def handle_endtag(self, tag):
        if not self.stack or self.stack[-1][0] != tag:
            raise SystemExit(f"{self.name}:{self.getpos()[0]}: unexpected </{tag}>")
        self.stack.pop()

for name in sys.argv[1:]:
    c = Checker()
    c.name = name
    with open(name, encoding="utf-8") as f:
        c.feed(f.read())
    c.close()
    if c.stack:
        tag, line = c.stack[-1]
        raise SystemExit(f"{name}:{line}: <{tag}> is never closed")
PY

echo "check-site: OK"
