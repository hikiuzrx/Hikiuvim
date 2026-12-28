# Security Policy

HIKIUVIM ships an installer that people run with `curl … | bash`, and a config that runs code inside their editor. Security reports are taken seriously.

## Supported versions

| Version | Supported |
|---------|-----------|
| Latest [release](https://github.com/hikiuzrx/Hikiuvim/releases/latest) | ✅ |
| `master` | ✅ |
| Older releases | ❌ (please upgrade) |

## Reporting a vulnerability

**Please do not open a public issue.** Report it privately through GitHub:

👉 [Report a vulnerability](https://github.com/hikiuzrx/Hikiuvim/security/advisories/new)

Please include:

- what is affected (`install.sh`, a specific plugin config, a keymap…)
- steps to reproduce and the impact
- your OS, shell and Neovim version

You can expect an acknowledgement within a few days. Once a fix is ready, a patched release is published and the advisory is made public, with credit to you unless you prefer otherwise.

## In scope

- `install.sh` (e.g. unsafe downloads, command injection, destructive behavior on existing files)
- Config that executes untrusted content (e.g. from opened files, `.env` loading in `after/plugin/terminal.lua`)
- GitHub Actions workflows in `.github/workflows`

Vulnerabilities in third-party plugins themselves should be reported to those plugins' maintainers. If HIKIUVIM's configuration makes one exploitable, report it here too.
