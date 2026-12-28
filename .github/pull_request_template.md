<!--
PR title must be a Conventional Commit, e.g. "feat(git): add branch compare picker".
It becomes the commit message on master and appears in the release notes.
See CONTRIBUTING.md.
-->

## What & why

<!-- What does this change and why is it needed? Link the issue: "Closes #123" -->

## How I tested it

<!-- Which files/languages/terminal did you try it in? Screenshots or GIFs help for UI changes. -->

## Checklist

- [ ] PR title follows Conventional Commits (`type(scope): summary`)
- [ ] Config starts with no errors (`nvim --headless "+Lazy! restore" +qa`, then open a file)
- [ ] New keymaps have a `desc` and don't conflict with existing ones
- [ ] `lazy-lock.json` is committed if plugins were added or changed
- [ ] README / KEYMAPS.md updated for new plugins or keymaps
- [ ] `shellcheck install.sh` passes (if the installer changed)
- [ ] Breaking change? Marked with `!` in the title and explained above
