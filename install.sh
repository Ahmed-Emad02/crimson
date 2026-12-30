#!/bin/sh
# Builds Crimson and installs it for the current user.
# WGPU_LIB is the folder holding libwgpu_native.so; see README.md for the compiler setup.
set -eu
cd "$(dirname "$0")"
: "${WGPU_LIB:?set WGPU_LIB to the folder that holds libwgpu_native.so}"
prefix="${PREFIX:-$HOME/.local}"
mkdir -p build
blood build crimson.main --release -o build/crimson
install -Dm755 build/crimson "$prefix/bin/crimson"
install -Dm755 "$WGPU_LIB/libwgpu_native.so" "$prefix/lib/crimson/libwgpu_native.so"
mkdir -p "$prefix/share/applications"
sed "s|^Exec=.*|Exec=$prefix/bin/crimson|" crimson.desktop > "$prefix/share/applications/crimson.desktop"
echo "Installed $prefix/bin/crimson"
