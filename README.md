# devtools

One script that installs or updates my development tools on a fresh Ubuntu or Raspberry Pi OS (64-bit) machine, so every machine has the same setup.

## Features

- **Shell and languages:** zsh with Oh My Zsh, and asdf with the latest Erlang, Elixir, Python, Node.js and Rust.
- **Apps:** VS Code, Sublime Merge, GitHub CLI, 1Password, Docker, Postman, Claude Code, and more.
- **Cloud tools:** kubectl, Helm, Terraform, Terragrunt, AWS CLI.
- **Safe to run again:** skips what is up to date, and leaves alone tools installed some other way.
- **Local services** for development (PostgreSQL, Redis, Kafka and others) with Docker Compose.

## Getting started

```sh
curl -fsSL https://raw.githubusercontent.com/andimon/devtools/main/devtools | bash
```

On a machine without a desktop (a server, or a Raspberry Pi without a screen), skip the desktop apps:

```sh
curl -fsSL https://raw.githubusercontent.com/andimon/devtools/main/devtools | bash -s -- --headless
```

It prints the active versions when it finishes. [docs/what-it-installs.md](docs/what-it-installs.md) lists every step.

## Documentation

- [What it installs](docs/what-it-installs.md): every tool, and what the script does with it.
- [Local development services](docs/services.md): starting databases and other services, their addresses and logins.
- [devtools.pdf](docs/devtools.pdf): the full write-up.

## Development

Lint the scripts and build the PDF in a container, without installing `shellcheck` or LaTeX:

```sh
scripts/dev-compose lint    # shellcheck the scripts
scripts/dev-compose docs    # build docs/devtools.pdf
scripts/dev-compose check   # both
scripts/dev-compose shell   # a shell with the tools
```

## License

No license yet: all rights reserved.
