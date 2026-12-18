# mise-inko

A [mise](https://mise.jdx.dev) plugin for [Inko](https://inko-lang.org).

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

## Troubleshooting

If an install fails because of missing dependencies, see the [Inko installation docs](https://docs.inko-lang.org/manual/main/setup/installation/#dependencies) for platform-specific setup.

Still stuck, or have ideas to make installation easier? Please [open an issue](https://github.com/oshanz/mise-inko/issues).

## License

[MIT](LICENSE)
