#!/usr/bin/env bash
# Prints the upstream version of the pinned stb commit: stb has no tags, so it is the version in the
# first line of stb_image.h ("stb_image - v2.30 - ..."), fetched for the pinned revision.
set -euo pipefail
revision=$(jq -r .revision upstream.json)
header=$(curl -fsSL "https://raw.githubusercontent.com/nothings/stb/${revision}/stb_image.h")
line="${header%%$'\n'*}"
[[ "$line" =~ stb_image\ -\ v([0-9]+\.[0-9]+(\.[0-9]+)?) ]] || { echo "error: no version in stb_image.h at $revision" >&2; exit 1; }
echo "${BASH_REMATCH[1]}"
