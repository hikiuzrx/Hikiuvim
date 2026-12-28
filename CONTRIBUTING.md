# Contributing to HIKIUVIM

Thanks for wanting to improve HIKIUVIM! This is a personal Neovim config that others use too, so changes are welcome as long as they keep it fast, stable and easy to install.

## Before you start

- **Bugs:** open an issue with the [bug report form](https://github.com/hikiuzrx/Hikiuvim/issues/new?template=bug_report.yml). Include your Neovim version, OS, terminal and the output of `:checkhealth` for the affected plugin.
- **New plugins or bigger changes:** open a [feature request](https://github.com/hikiuzrx/Hikiuvim/issues/new?template=feature_request.yml) first so we can agree on the approach before you spend time on it. New plugins need a clear reason to exist; overlapping functionality usually won't be accepted.
- **Typos and small fixes:** go straight to a pull request.

## Workflow

1. Fork the repo and clone your fork to `~/.config/nvim` (back up your own config first), or use `NVIM_APPNAME`:
   ```bash
   git clone https://github.com/<you>/Hikiuvim ~/.config/hikiuvim-dev
   NVIM_APPNAME=hikiuvim-dev nvim
   ```
2. Create a branch from `master`: `git switch -c feat/short-description`.
3. Make your change, following the guidelines below.
4. Test it (see [Testing](#testing)).
5. Open a pull request against `master` and fill in the template.

`master` is protected: every change lands through a pull request that passes CI and is approved by the maintainer. PRs are **squash-merged**, so your branch can have as many commits as you like.

## Pull request titles

The PR title becomes the commit message on `master` and is used to generate the [release notes](https://github.com/hikiuzrx/Hikiuvim/releases), so it must follow [Conventional Commits](https://www.conventionalcommits.org). A CI check enforces this.

```
<type>(<optional scope>): <lowercase summary>
```

| Type | Use for | Shows up in release notes as |
|------|---------|------------------------------|
| `feat` | New behavior, keymaps or plugins | ✨ Features |
| `fix` | Bug fixes | 🐛 Fixes |
| `perf` | Faster startup or editing | ⚡ Performance |
| `refactor` | Restructuring without behavior change | ♻️ Refactors |
| `docs` | README, KEYMAPS, comments | 📝 Documentation |
| `plugin` | Adding/removing/pinning a plugin | 🔌 Plugins |
| `chore` / `ci` | Tooling, CI, housekeeping | *(hidden)* |

Use the area as the scope: `lsp`, `completion`, `git`, `ui`, `animate`, `telescope`, `install`, `readme`…

Examples: `feat(git): add branch compare picker`, `fix(lsp): attach yamlls to compose files`.

Breaking changes (removed keymaps, renamed commands, a higher minimum Neovim version) need a `!` after the type, e.g. `feat(lsp)!: require Neovim 0.12`, plus a note in the PR description.

## Guidelines

- **Where things go:** plugin declarations live in `lua/hiki/lazy.lua`; each plugin's setup goes in its own file under `after/plugin/`. Global keymaps are in `lua/hiki/remap.lua`.
- **Keymaps:** check for conflicts (`:verbose map <key>`), give every mapping a `desc` so it shows in which-key, and keep related maps under one leader prefix (`<leader>g` git, `<leader>f` find, `<leader>t` terminal…).
- **Plugins:** commit the updated `lazy-lock.json` whenever you add or update plugins. Don't run a blanket `:Lazy update` in a feature PR; update plugins in their own `chore` PR so regressions are easy to trace.
- **Startup time:** lazy-load where it makes sense (`ft`, `cmd`, `keys`, `event`). Check with `:Lazy profile`.
- **Style:** 4-space indentation in Lua, double quotes, no trailing whitespace. Match the surrounding code.
- **Docs:** update `README.md` (plugin tables and keymap tables) and `KEYMAPS.md` when you add or change keymaps or plugins.
- **No AI completion plugins** or anything that sends code to remote services by default.

## Testing

CI runs these on every PR, but please run them locally first:

```bash
# 1. The config starts with no errors
nvim --headless "+Lazy! restore" +qa
nvim --headless after/plugin/lsp.lua "+lua vim.defer_fn(function() vim.cmd('qa!') end, 4000)"

# 2. The installer is clean (if you touched install.sh)
shellcheck install.sh
```

Then actually use your change in a real terminal for a bit, and mention what you tested in the PR.

## Releases

Maintainers cut releases by pushing a tag (`git tag v1.2.0 && git push origin v1.2.0`). Notes are generated from the commit messages on `master`, which is why PR titles matter. Versions follow [SemVer](https://semver.org): fixes bump the patch, features the minor, breaking changes the major.

## License

By submitting a pull request, you agree that your contribution is licensed under the project's [MIT License](LICENSE).

## Code of conduct

By participating you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).
