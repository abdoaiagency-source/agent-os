#!/usr/bin/env bash
# Usage: scripts/update-vendor.sh <folder> [commit]
# Copies the upstream repo of vendor/<folder> at <commit> (default: latest)
# onto a new branch update/<folder>-<commit>, ready to test. main is untouched.
set -euo pipefail
folder="$1"; ref="${2:-HEAD}"
cd "$(git rev-parse --show-toplevel)"
url=$(grep "^| $folder |" vendor/VERSIONS.md | cut -d'|' -f3 | xargs)
[ -n "$url" ] || { echo "No row for $folder in vendor/VERSIONS.md"; exit 1; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
git clone -q "$url" "$tmp/src"
git -C "$tmp/src" checkout -q "$ref"
sha=$(git -C "$tmp/src" rev-parse HEAD); date=$(git -C "$tmp/src" log -1 --format=%cs)
old=$(grep "^| $folder |" vendor/VERSIONS.md | cut -d'|' -f4 | xargs)
olddate=$(grep "^| $folder |" vendor/VERSIONS.md | cut -d'|' -f5 | xargs)
[ "$sha" != "$old" ] || { echo "$folder is already at $sha"; exit 0; }
git switch -c "update/$folder-${sha:0:7}"
git rm -rq "vendor/$folder"; mkdir -p "vendor/$folder"
(cd "$tmp/src" && tar --exclude=.git -cf - .) | (cd "vendor/$folder" && tar -xf -)
sed -i "/^| $folder |/{s/$old/$sha/;s/$olddate/$date/}" vendor/VERSIONS.md
git add -A -f "vendor/$folder" vendor/VERSIONS.md
git commit -qm "Update $folder to ${sha:0:7}"
echo "On branch update/$folder-${sha:0:7}. Test it, then merge into main only if it works better."
