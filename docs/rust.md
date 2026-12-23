# rust.yml

Checks a Rust project with Cargo: the toolchain and components
`rust-toolchain.toml` names, then the commands of `run`. Cargo's registry
and the built dependencies are kept between runs; only the default branch
saves them, so that a pull request uploads nothing. On the organization's
runners it takes one of either architecture and installs rustup and a C
compiler first, which they lack.

```yaml
jobs:
  check:
    uses: hueske-digital/workflows/.github/workflows/rust.yml@v1
    permissions:
      contents: read
```

| Input | Default | |
|---|---|---|
| `directory` | `.` | the project's directory in the repository |
| `system-packages` | | Ubuntu packages the build needs besides a C compiler, separated by spaces |
| `run` | `cargo fmt`, `cargo clippy` with warnings as errors, `cargo test` | the commands of the check, a script of bash |
| `runner` | `self-hosted` | `github` for a public repository |
| `timeout` | `20` | minutes before the job is stopped |

The image of a Rust project is built with [image.yml](image.md).
