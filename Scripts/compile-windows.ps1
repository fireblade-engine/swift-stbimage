# Compiles the stb shim for Windows x86_64 into build/CSTBImage_Windows/, against the DLL C runtime
# Swift uses (/MD). _CRT_SECURE_NO_WARNINGS: the Microsoft C runtime deprecates fopen and friends,
# which -Werror would turn into errors in stb.
$ErrorActionPreference = 'Stop'
bash Scripts/fetch-upstream.sh
if ($LASTEXITCODE -ne 0) { throw 'fetching upstream failed' }
$out = 'build/CSTBImage_Windows'; $triple = 'x86_64-unknown-windows-msvc'
Remove-Item -Recurse -Force $out -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path "$out/include", "$out/$triple" | Out-Null
Copy-Item csrc/include/*, .upstream/stb/stb_image.h, .upstream/stb/stb_image_write.h "$out/include/"
clang -O3 -Werror -D_CRT_SECURE_NO_WARNINGS -fms-runtime-lib=dll -target $triple -I.upstream/stb -Icsrc/include -c csrc/cstb_image.c -o "$out/$triple/cstb_image.o"
if ($LASTEXITCODE -ne 0) { throw 'clang failed' }
llvm-lib "/out:$out/$triple/CSTBImage.lib" "$out/$triple/cstb_image.o"
if ($LASTEXITCODE -ne 0) { throw 'llvm-lib failed' }
Remove-Item "$out/$triple/cstb_image.o"
