#!/bin/sh
# Bump the app version: every open phone reloads by itself within about a minute (./version.json).
# Usage: ./bump-version.sh live-20261212a   (run from the repo root, then commit and push)
set -e
new="$1"; [ -n "$new" ] || { echo "usage: $0 NEW_VERSION"; exit 1; }
old=$(sed -n 's/.*"v":"\([^"]*\)".*/\1/p' ./version.json)
sed -i "s/$old/$new/g" ./index.html
printf '{"v":"%s"}\n' "$new" > ./version.json
echo "$old -> $new"
