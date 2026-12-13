#!/usr/bin/env bash
set -e

WORKDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DXVK_DIR="$WORKDIR/dxvk_src"
BUILD_DIR="$WORKDIR/dxvk_build"
PKG_DIR="$WORKDIR/dxvk-sd685-winlator"

if [ ! -d "$DXVK_DIR" ]; then
    git clone --depth=1 --recursive https://github.com/doitsujin/dxvk.git "$DXVK_DIR"
fi

git -C "$DXVK_DIR" checkout -- .
git -C "$DXVK_DIR" apply "$WORKDIR/dxvk_sd685_lowmem.patch" 2>/dev/null || true

rm -rf "$BUILD_DIR" "$PKG_DIR"
mkdir -p "$PKG_DIR/x64" "$PKG_DIR/x32"

# Build 64-bit DLLs
meson setup "$BUILD_DIR/64" "$DXVK_DIR" --cross-file "$DXVK_DIR/build-win64.txt" --buildtype release --strip
ninja -C "$BUILD_DIR/64"
cp "$BUILD_DIR/64/src/d3d9/d3d9.dll" "$BUILD_DIR/64/src/d3d10/d3d10core.dll" "$BUILD_DIR/64/src/d3d11/d3d11.dll" "$BUILD_DIR/64/src/dxgi/dxgi.dll" "$PKG_DIR/x64/"

# Build 32-bit DLLs
meson setup "$BUILD_DIR/32" "$DXVK_DIR" --cross-file "$DXVK_DIR/build-win32.txt" --buildtype release --strip
ninja -C "$BUILD_DIR/32"
cp "$BUILD_DIR/32/src/d3d9/d3d9.dll" "$BUILD_DIR/32/src/d3d10/d3d10core.dll" "$BUILD_DIR/32/src/d3d11/d3d11.dll" "$BUILD_DIR/32/src/dxgi/dxgi.dll" "$PKG_DIR/x32/"

# Generate dxvk.conf via C++ tool
g++ -O2 "$WORKDIR/dxvk_config_generator.cpp" -o "$BUILD_DIR/gen_conf"
"$BUILD_DIR/gen_conf"
mv "$WORKDIR/dxvk.conf" "$PKG_DIR/"

# Package for Winlator 11.x (.tzst)
tar -I zstd -cf "$WORKDIR/DXVK-SD685-Winlator11.tzst" -C "$PKG_DIR" .
rm -rf "$BUILD_DIR" "$PKG_DIR"
echo "Selesai: $WORKDIR/DXVK-SD685-Winlator11.tzst"
