# mise-inko

A [mise](https://mise.jdx.dev) plugin for [Inko](https://inko-lang.org): the mise counterpart of
[ivm](https://codeberg.org/inko-lang/ivm).

Inko publishes source releases only, so installing a version means compiling it. This plugin does that for you:
it downloads the source tarball from `https://releases.inko-lang.org`, builds it with `cargo` and installs it into
mise's tool directory.

## Requirements

These must be installed and on your `PATH`. The plugin checks for `cargo` and `cc` before downloading anything; a missing or wrong LLVM only fails during the build.

| Tool          | Notes                                                      |
| ------------- | ---------------------------------------------------------- |
| `cargo`       | Rust toolchain                                             |
| `cc`          | A C compiler/linker                                        |
| `llvm-config` | The LLVM version Inko requires (18 for 0.22, same as ivm)  |

See the [Inko installation docs](https://docs.inko-lang.org/manual/latest/getting-started/installation/) for
platform-specific setup.

## Installation

```bash
mise plugin install inko https://github.com/oshanz/mise-inko
```

To work on a local checkout instead: `mise plugin link inko .`

## Usage

```bash
mise ls-remote inko          # list available versions
mise install inko@latest     # build and install the newest release
mise use inko@0.22.0         # install if needed and pin it in mise.toml
mise use -g inko@latest      # use it globally
inko --version
```

Or pin it in your project's `mise.toml`:

```toml
[tools]
inko = "0.22.0"
```

Builds take a few minutes. Versions must be plain `MAJOR.MINOR.PATCH`.

## What gets installed

```
<install dir>/
├── bin/inko
├── lib/inko/std/       # standard library sources
├── lib/inko/runtime/   # libinko.a
└── share/licenses/inko/LICENSE
```

`bin/` is added to `PATH` automatically. The build directory is removed after a successful install.

## Troubleshooting

- **`Missing build dependency '...'`**: install the named tool and make sure it is on `PATH`.
- **`Failed to build Inko with cargo`**: usually the wrong LLVM version. Check `llvm-config --version` against what
  the Inko release requires.
- **`Refusing to install into an unsafe path`**: the install path may only contain letters, digits and `. _ / -`.

## Development

```bash
mise run format      # stylua
mise run lint        # hk check (Lua and GitHub Actions)
mise run test        # real Inko build (slow); set INKO_TEST_VERSION to change the version
mise run ci          # lint + test
```

## License

[MIT](LICENSE)
