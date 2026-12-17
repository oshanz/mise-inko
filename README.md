# mise-inko

A [mise](https://mise.jdx.dev) plugin for [Inko](https://inko-lang.org): the mise counterpart of
[ivm](https://codeberg.org/inko-lang/ivm).

Like ivm, it reads versions from `https://releases.inko-lang.org/manifest.txt`, downloads the source tarball and
builds it with `cargo`, installing `bin/inko`, `lib/inko/std`, `lib/inko/runtime` and the license.

## Requirements

Rust (`cargo`), a C toolchain and the LLVM version Inko requires (18 for 0.22), the same as ivm.

## Usage

```bash
mise plugin install inko https://github.com/oshanz/mise-inko   # or: mise plugin link inko .
mise ls-remote inko
mise install inko@latest
mise use inko@0.22.0
```

## Development

```bash
mise run test   # installs and runs a real Inko build (slow); set INKO_TEST_VERSION to change version
mise run ci
```
