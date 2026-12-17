#!/bin/sh
# Downloads sdl2-compat (an SDL2.dll that runs on SDL3) for Windows into third_party/sdl3-compat/bin and checks its SHA-256.
# With it CMake ships sdl2-compat's SDL2.dll and its SDL3.dll beside ps2run.exe instead of SDL 2.32's SDL2.dll: the program is
# unchanged, but SDL3's controller drivers come along, among them the 2026 Steam Controller and its receiver (28DE:1304/1305),
# which SDL2 does not know, so it works with no Steam Input in between. The zip carries the SDL3.dll it was built against.
set -e
version=2.32.76
sha256=df6efea7551c0448cf00e598ecf99ef3cd8a499b239f4594d7e4f6ffaecb5756  # GitHub's digest for the release file, checked 2026-12-17
here=$(cd "$(dirname "$0")/.." && pwd)
target="$here/third_party/sdl3-compat"
mkdir -p "$target/bin"
url="https://github.com/libsdl-org/sdl2-compat/releases/download/release-$version/sdl2-compat-$version-win32-x64.zip"
. "$here/scripts/fetch_lib.sh"
fetch_download sdl2-compat "$target" compat.zip "$url" "$sha256" || exit 1
got=$(fetch_sha256 "$target/compat.zip")
if [ "$got" != "$sha256" ]; then rm -f "$target/compat.zip"; echo "sdl2-compat: wrong SHA-256 $got (expected $sha256)" >&2; exit 1; fi
rm -rf "$target/unpack" && mkdir -p "$target/unpack"
if command -v unzip > /dev/null; then unzip -o -q "$target/compat.zip" -d "$target/unpack"; else (cd "$target/unpack" && tar -xf ../compat.zip); fi
cp "$target/unpack/SDL2.dll" "$target/unpack/SDL3.dll" "$target/bin/"
cp "$target/unpack/LICENSE.txt" "$target/LICENSE.txt"
rm -rf "$target/unpack" "$target/compat.zip"
echo "sdl2-compat $version (with SDL3) in $target"
