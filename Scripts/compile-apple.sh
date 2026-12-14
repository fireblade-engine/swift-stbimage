#!/usr/bin/env bash
# Compiles the stb shim for every Apple triple at the platform floors into build/CSTBImage_Apple/.
set -euo pipefail
bash Scripts/fetch-upstream.sh
out=build/CSTBImage_Apple
rm -rf "$out"; mkdir -p "$out/include"
cp csrc/include/* .upstream/stb/stb_image.h .upstream/stb/stb_image_write.h "$out/include/"
# Triples, clang targets, SDKs and floors come from shared-actions' platforms.json (FRB_SHARED_ACTIONS is set by the build action).
while read -r triple target sdk _floor; do
  mkdir -p "$out/$triple"
  xcrun --sdk "$sdk" clang -O3 -Werror -target "$target" -I.upstream/stb -Icsrc/include -c csrc/cstb_image.c -o "$out/$triple/cstb_image.o"
  ar rcs "$out/$triple/libCSTBImage.a" "$out/$triple/cstb_image.o"
  rm "$out/$triple/cstb_image.o"
done < <(bash "${FRB_SHARED_ACTIONS:?set FRB_SHARED_ACTIONS to a shared-actions checkout}/scripts/platforms.sh" apple-triples)
