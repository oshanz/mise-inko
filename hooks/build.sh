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

# Inko needs LLVM 18: install it with Homebrew when missing, otherwise fail.
if ! command -v llvm-config >/dev/null 2>&1; then
    echo "llvm-config not found (Inko needs LLVM 18)."
    if command -v brew >/dev/null 2>&1; then
        echo "Installing llvm@18 with Homebrew..."
        brew install llvm@18
        # llvm@18 is keg-only, so point the build at it explicitly.
        llvm_prefix=$(brew --prefix llvm@18)
        export PATH="$llvm_prefix/bin:$PATH"
        export LLVM_SYS_180_PREFIX=$llvm_prefix
    else
        echo "Missing 'llvm-config' (Inko needs LLVM 18) and Homebrew is not available." >&2
        echo "Install LLVM 18 (e.g. 'apt install llvm-18-dev' or 'mise use conda:llvmdev@18') and retry." >&2
        exit 1
    fi
fi

# Linking against LLVM needs libffi. On macOS the Homebrew one is keg-only, so
# install it if missing and add it to the linker and pkg-config search paths.
if [ "$(uname -s)" = Darwin ] && command -v brew >/dev/null 2>&1; then
    if ! brew list libffi >/dev/null 2>&1; then
        echo "libffi not found. Installing libffi with Homebrew..."
        brew install libffi
    fi
    ffi_prefix=$(brew --prefix libffi)
    export LIBRARY_PATH="$ffi_prefix/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
    export PKG_CONFIG_PATH="$ffi_prefix/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
fi

cd "$src"
# Check that cargo runs, not just that it exists: a mise shim with no Rust version set is on PATH but fails.
if cargo --version >/dev/null 2>&1; then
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
