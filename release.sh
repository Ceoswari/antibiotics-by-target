#!/bin/sh
# Publish Antibiotics by Target to https://phaseonehub.github.io/antibiotics/ (Phase One, since Dec 23, 2026).
# This folder's history is saved on the repo's `source` branch. `main` only holds the page that forwards the old address.
set -e
cd "$(dirname "$0")"
[ "$(git branch --show-current)" = source ] || { echo "Switch to the source branch first; main holds the forwarding page."; exit 1; }
git add index.html README.md release.sh
git diff --cached --quiet || git commit -q -m "Update $(date +%Y-%m-%d)"
git push -q
exec sh ../../m1-hub/release.sh antibiotics
