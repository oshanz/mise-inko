#!/usr/bin/env bash
# Builds Inko from the source extracted into $1 and lays it out as bin/, lib/inko/{std,runtime}
# and share/licenses/inko, then removes the source. Needs cargo (or mise-managed Rust) and a C toolchain.
set -euo pipefail

path=$1
src=$path/.src
export INKO_STD=$path/lib/inko/std
export INKO_RT=$path/lib/inko/runtime

# Stage the source in a subdirectory so it can't clash with the final layout.
mkdir -p "$src"
find "$path" -mindepth 1 -maxdepth 1 ! -name .src -exec mv {} "$src"/ \;

cd "$src"
if command -v cargo >/dev/null 2>&1; then
    cargo build --release --locked
else
    mise exec rust@stable -- cargo build --release --locked
fi

mkdir -p "$path/bin" "$INKO_STD" "$INKO_RT" "$path/share/licenses/inko"
cp target/release/inko "$path/bin/inko"
cp target/release/libinko.a "$INKO_RT/libinko.a"
cp LICENSE "$path/share/licenses/inko/LICENSE"
cp -R std/src/. "$INKO_STD/"

cd "$path"
rm -rf "$src"
"$path/bin/inko" --version >/dev/null 2>&1
