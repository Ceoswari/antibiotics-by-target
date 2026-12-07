#!/bin/sh
# Push edits to the public GitHub Pages site (Ceoswari/antibiotics-by-target). Run: sh release.sh
set -e
cd "$(dirname "$0")"
git add index.html README.md
git diff --cached --quiet && { echo "Already up to date."; exit 0; }
git commit -q -m "Update $(date +%Y-%m-%d)"
git push -q
echo "Live in about a minute at https://ceoswari.github.io/antibiotics-by-target/"
