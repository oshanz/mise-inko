# mise-inko

A [mise](https://mise.jdx.dev) plugin for [Inko](https://inko-lang.org).

## Requirements

| Tool / library                  | Notes                                                                 |
| ------------------------------- | --------------------------------------------------------------------- |
| `cargo`                         | Rust toolchain                                                        |
| `cc`                            | A C compiler/linker                                                   |
| `make`, `git`                   | Build tools used during install                                       |
| `llvm-config`                   | The LLVM version Inko requires (18 for 0.22)                          |
| LLVM dev + static libs          | e.g. `llvm-devel` / `llvm-static` on Linux, `llvm@18` on macOS (brew) |
| libstdc++ dev + static          | Linux only                                                            |
| libffi, zlib, libxml2, zstd     | Development packages                                                  |

See the [Inko installation docs](https://docs.inko-lang.org/manual/main/setup/installation/#dependencies) for platform-specific setup.

## Installation

```bash
mise plugin install inko https://github.com/oshanz/mise-inko
```

## Usage

```bash
# list available versions
mise ls-remote inko
# install and pin the version in mise.toml
mise use inko@0.22.0
inko --version
```

## License

[MIT](LICENSE)
