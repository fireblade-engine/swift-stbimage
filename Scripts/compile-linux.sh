#!/usr/bin/env bash
# Compiles the stb shim for Linux x86_64 into build/CSTBImage_Linux/ (built on Ubuntu 24.04, glibc 2.39).
set -euo pipefail
bash Scripts/fetch-upstream.sh
out=build/CSTBImage_Linux; triple=x86_64-unknown-linux-gnu
rm -rf "$out"; mkdir -p "$out/include" "$out/$triple"
cp csrc/include/* .upstream/stb/stb_image.h .upstream/stb/stb_image_write.h "$out/include/"
clang -O3 -Werror -fPIC -I.upstream/stb -Icsrc/include -c csrc/cstb_image.c -o "$out/$triple/cstb_image.o"
ar rcs "$out/$triple/libCSTBImage.a" "$out/$triple/cstb_image.o"
rm "$out/$triple/cstb_image.o"
