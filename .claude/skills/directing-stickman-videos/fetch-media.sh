#!/usr/bin/env bash
# Downloads the large sample films and audio (media-manifest.txt) that are not stored in this repo,
# from the pinned upstream commit. Needs git only. Safe to run again: it fetches only what is missing.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo=https://github.com/doorlessai/stickman-video-director.git
commit=d21e968649924e6631d2f95ab5f92dfdd8018716
sub=skills/directing-stickman-videos
missing=()
while IFS= read -r f; do [ -f "$here/$f" ] || missing+=("$f"); done < "$here/media-manifest.txt"
[ ${#missing[@]} -eq 0 ] && { echo "all media present"; exit 0; }
echo "fetching ${#missing[@]} files"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
git -C "$tmp" init -q
git -C "$tmp" remote add origin "$repo"
git -C "$tmp" config core.autocrlf false
git -C "$tmp" sparse-checkout set --no-cone "${missing[@]/#//$sub/}"
git -C "$tmp" fetch -q --depth 1 --filter=blob:none origin "$commit"
git -C "$tmp" checkout -q FETCH_HEAD
for f in "${missing[@]}"; do mkdir -p "$here/$(dirname "$f")"; mv "$tmp/$sub/$f" "$here/$f"; done
echo "done"
