#!/usr/bin/env bash
# Checks out stb at the revision pinned in upstream.json into .upstream/stb (shallow, no history).
set -euo pipefail
revision=$(jq -r .revision upstream.json)
repository=$(jq -r .repository upstream.json)
rm -rf .upstream/stb && mkdir -p .upstream/stb
git -C .upstream/stb init -q
git -C .upstream/stb fetch -q --depth 1 "$repository" "$revision"
git -C .upstream/stb checkout -q FETCH_HEAD
