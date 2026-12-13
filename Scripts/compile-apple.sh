#!/usr/bin/env bash
# Compiles the stb shim for every Apple triple at the platform floors into build/CSTBImage_Apple/.
set -euo pipefail
bash Scripts/fetch-upstream.sh
out=build/CSTBImage_Apple
rm -rf "$out"; mkdir -p "$out/include"
cp csrc/include/* .upstream/stb/stb_image.h .upstream/stb/stb_image_write.h "$out/include/"
while read -r triple target sdk; do
  mkdir -p "$out/$triple"
  xcrun --sdk "$sdk" clang -O3 -Werror -target "$target" -I.upstream/stb -Icsrc/include -c csrc/cstb_image.c -o "$out/$triple/cstb_image.o"
  ar rcs "$out/$triple/libCSTBImage.a" "$out/$triple/cstb_image.o"
  rm "$out/$triple/cstb_image.o"
done <<'TRIPLES'
arm64-apple-macosx arm64-apple-macosx15.0 macosx
arm64-apple-ios arm64-apple-ios18.0 iphoneos
arm64-apple-ios-simulator arm64-apple-ios18.0-simulator iphonesimulator
arm64-apple-tvos arm64-apple-tvos26.0 appletvos
arm64-apple-tvos-simulator arm64-apple-tvos26.0-simulator appletvsimulator
arm64-apple-xros arm64-apple-xros26.0 xros
arm64-apple-xros-simulator arm64-apple-xros26.0-simulator xrsimulator
TRIPLES
