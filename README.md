<div align="center">

<img src="assets/header.svg" alt="HIKIUVIM" width="100%"/>

<br/>

[![Release](https://img.shields.io/github/v/release/hikiuzrx/Hikiuvim?style=for-the-badge&color=ff7eb6&labelColor=161616&label=release)](https://github.com/hikiuzrx/Hikiuvim/releases/latest)
![Neovim](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=for-the-badge&logo=neovim&logoColor=white&labelColor=161616)
![Lua](https://img.shields.io/badge/Made%20with-Lua-be95ff?style=for-the-badge&logo=lua&logoColor=white&labelColor=161616)
![lazy.nvim](https://img.shields.io/badge/lazy.nvim-41%20plugins-33b1ff?style=for-the-badge&labelColor=161616)
![Theme](https://img.shields.io/badge/theme-oxocarbon-ff7eb6?style=for-the-badge&labelColor=161616)
[![License](https://img.shields.io/github/license/hikiuzrx/Hikiuvim?style=for-the-badge&color=42be65&labelColor=161616)](LICENSE)

Personal Neovim configuration built on [lazy.nvim](https://github.com/folke/lazy.nvim).  
Theme: [oxocarbon.nvim](https://github.com/nyoom-engineering/oxocarbon.nvim) · Leader: `Space`

</div>

---

## Showcase

<div align="center">

<img src="assets/demo.gif" alt="HIKIUVIM live session: dashboard, Telescope, nvim-tree, blink.cmp completion with docs, which-key, Neogit branch graph, Diffview history, live grep, toggleterm" width="100%"/>

<sub>Dashboard → Telescope → nvim-tree + LSP → <b>blink.cmp</b> completion &amp; docs → which-key → <b>Neogit</b> branch graph → <b>Diffview</b> history → live grep → toggleterm<br/>with the animated cursor glide throughout</sub>

</div>

<p align="center">
  <img src="assets/deck-core.png" alt="Alpha dashboard in front, with the editor and Telescope fanned out behind it" width="100%"/>
</p>
<p align="center">
  <sub>✦ <b>Alpha dashboard</b> &nbsp;·&nbsp; <b>Editor</b> with nvim-tree, LSP and inline git blame &nbsp;·&nbsp; <b>Telescope</b> with preview</sub>
</p>


---

## Workflow

<p align="center">
  <img src="assets/feature-flow.png" alt="Workflow: which-key, live grep and toggleterm windows stacked on the right, with a title and keymap list on the left" width="100%"/>
</p>


---

## Quick Install

One command installs everything (dependencies, Nerd Font, config, plugins) on **macOS** (Homebrew) or **Linux** (apt / pacman / dnf):

```bash
curl -fsSL https://raw.githubusercontent.com/hikiuzrx/Hikiuvim/master/install.sh | bash
```

Want the optional extras too (inline images, mermaid diagrams, trash support)?

```bash
curl -fsSL https://raw.githubusercontent.com/hikiuzrx/Hikiuvim/master/install.sh | bash -s -- --full
```

The script:

1. Installs `git`, `ripgrep`, `node` and Neovim **0.11+** (falls back to the official release on distros with an old package).
2. Installs the **JetBrainsMono Nerd Font**. Set it as your terminal font to see icons.
3. Backs up any existing `~/.config/nvim` (plus its data, state and cache) to `*.bak.<timestamp>`.
4. Clones this repo and runs `:Lazy sync` headlessly, so the first `nvim` launch is ready to go.

Language servers install automatically through Mason on first launch (watch the fidget spinner or open `:Mason`).

| Flag | Effect |
|------|--------|
| *(none)* | Install the [latest release](https://github.com/hikiuzrx/Hikiuvim/releases/latest) (stable, plugin versions pinned) |
| `--edge` | Follow the `master` branch instead (newest changes, may be rough) |
| `--version vX.Y.Z` | Install a specific release |
| `--full` | Also install ImageMagick, `trash`, and `mermaid-cli` |
| `--no-deps` | Skip package installs, only set up the config |
| `--no-font` | Skip the Nerd Font install |

Already installed? Re-running the script moves you to the latest release (or latest `master` with `--edge`). It won't touch a config with uncommitted local changes.

Every release pins exact plugin versions through `lazy-lock.json`, so if an update breaks something you can go back with `--version <previous tag>`. See the [changelog in Releases](https://github.com/hikiuzrx/Hikiuvim/releases).

<details>
<summary><b>Manual install</b></summary>

<br/>

| | Requirement | Why | macOS | Debian / Ubuntu |
|---|---|---|---|---|
| ✅ | **Neovim ≥ 0.11** | uses `vim.lsp.config` | `brew install neovim` | [release tarball](https://github.com/neovim/neovim/releases) |
| ✅ | **Git** | lazy.nvim bootstrap, telescope git | `brew install git` | `apt install git` |
| ✅ | **ripgrep** | telescope live grep | `brew install ripgrep` | `apt install ripgrep` |
| ✅ | **Node.js** | `ts_ls`, `html`, `cssls`, … | `brew install node` | `apt install nodejs npm` |
| ✅ | **C compiler** | treesitter parsers | Xcode CLT | `apt install build-essential` |
| ✅ | **Nerd Font** | icons everywhere | `brew install --cask font-jetbrains-mono-nerd-font` | [nerdfonts.com](https://www.nerdfonts.com/font-downloads) |
| ➕ | **ImageMagick** | `image.nvim` processing | `brew install imagemagick` | `apt install imagemagick` |
| ➕ | **mmdc** | mermaid diagrams | `npm i -g @mermaid-js/mermaid-cli` | same |
| ➕ | **trash** | nvim-tree trash | `brew install trash` | `apt install trash-cli` |
| ➕ | **Kitty** | inline markdown images | [kitty](https://sw.kovidgoyal.net/kitty/) | same |

✅ required · ➕ optional

```bash
mv ~/.config/nvim ~/.config/nvim.bak          # back up any existing config
git clone https://github.com/hikiuzrx/Hikiuvim ~/.config/nvim
nvim --headless "+Lazy! sync" +qa             # install plugins
nvim
```

</details>


---

## First Launch

1. Run the [Quick Install](#quick-install) script (or follow the manual steps).
2. Open Neovim — lazy.nvim bootstraps and installs all plugins automatically.
3. Run `:Lazy sync` if anything is missing.
4. LSP servers install via mason. Track progress with `:Mason` or watch the fidget spinner.
5. Install formatters your languages need (e.g. `npm i -g prettier`, `pip install black`).

To clean up old packer data if migrating from a packer-based config:

```bash
rm -rf ~/.local/share/nvim/site/pack/packer
```


---

## Plugin Overview

### Package Manager

| Plugin | Purpose |
|--------|---------|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager with lazy-loading, lockfile, and a built-in UI (`:Lazy`). Bootstraps itself from git on first launch. |

---

### Theme & UI

| Plugin | Purpose |
|--------|---------|
| [oxocarbon.nvim](https://github.com/nyoom-engineering/oxocarbon.nvim) | Dark IBM-inspired colorscheme. Loaded with `priority = 1000`. Transparent background applied after load. |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File-type icons. Requires a Nerd Font. Used by alpha, lualine, nvim-tree, and telescope. |
| [alpha-nvim](https://github.com/goolord/alpha-nvim) | Startup dashboard showing the HIKIUVIM ASCII header and quick-action buttons. |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Status line. Uses the `poimandres` theme. |
| [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) | Vertical indent guide lines. Pinned to `v2.20.8`. |
| [fidget.nvim](https://github.com/j-hui/fidget.nvim) | Displays LSP server progress in the bottom-right corner. |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Shows a popup of available keybindings when you pause mid-sequence. |

---

### Navigation & Search

| Plugin | Purpose |
|--------|---------|
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder for files, git files, buffers, and live grep. Preview pane uses treesitter highlighting. Ignores `node_modules` and `.git/`. |
| [harpoon](https://github.com/ThePrimeagen/harpoon) | Marks up to 4 files per project for instant switching. Faster than buffers for files you return to constantly. |
| [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | File explorer sidebar (30 cols, left side). Shows git status, dotfiles, and supports full file management. |

---

### LSP

| Plugin | Purpose |
|--------|---------|
| [mason.nvim](https://github.com/williamboman/mason.nvim) | GUI installer for LSP servers, linters, and formatters (`:Mason`). |
| [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) | Bridge between mason and nvim-lspconfig. Auto-installs servers listed in `ensure_installed`. |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Ready-to-use configs for each language server. |

**Installed servers:**

| Server | Language |
|--------|----------|
| `clangd` | C / C++ |
| `gopls` | Go |
| `pyright` | Python (auto-detects `.venv/bin/python3`) |
| `ts_ls` | TypeScript / JavaScript |
| `jdtls` | Java |
| `lua_ls` | Lua |
| `html` | HTML |
| `cssls` | CSS |
| `emmet_ls` | Emmet abbreviations |
| `dockerls` | Dockerfile |
| `yamlls` | YAML |
| `prismals` | Prisma schema |
| `sqls` | SQL |
| `zls` | Zig (with inlay hints + snippets) |

**Diagnostics:** virtual text, signs, and underlines enabled. Not updated in insert mode.

---

### Formatting

| Plugin | Purpose |
|--------|---------|
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Format-on-save (500 ms timeout, falls back to LSP if no formatter found). |

**Formatters by filetype:**

| Filetype | Formatter |
|----------|-----------|
| `lua` | `stylua` |
| `go` | `gofmt` |
| `python` | `black` |
| `javascript` / `typescript` | `prettier` |
| `javascriptreact` / `typescriptreact` | `prettier` |
| `json` / `css` / `html` | `prettier` |

Formatters must be installed separately (e.g. `npm i -g prettier`, `pip install black`, `brew install stylua`).

---

### Completion

| Plugin | Purpose |
|--------|---------|
| [blink.cmp](https://github.com/saghen/blink.cmp) | Completion engine with a Rust fuzzy matcher (typo-tolerant). Ranks exact matches first, then fuzzy score boosted by **frecency** (items you pick often float up) and **proximity** (words near the cursor). Shows a docs panel, signature help (`<C-k>`), ghost text, and completes `:` commands too. |
| [colorful-menu.nvim](https://github.com/xzbdmw/colorful-menu.nvim) | Menu items show the full signature with real syntax highlighting, VS Code style. |
| [lazydev.nvim](https://github.com/folke/lazydev.nvim) | Exact Neovim and plugin API completion/types when editing Lua (this config). |
| [blink-ripgrep.nvim](https://github.com/mikavilpas/blink-ripgrep.nvim) | Words from the whole project (git grep / ripgrep), with a preview of where they're used. Kicks in after 4 characters, ranked below local words. |
| [blink-cmp-git](https://github.com/Kaiser-Yang/blink-cmp-git) | In commit messages and PR bodies: `:` commits, `#` issues & PRs, `@` mentions (via `gh`). |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Snippet collection for most languages. Hidden right after `.`/`:` so member lists stay clean. |

<details>
<summary><b>How completion is ranked</b></summary>

<br/>

| Priority | Source | Shown as |
|----------|--------|----------|
| 1 | lazydev (Lua only) | `[LazyDev]` |
| 2 | Git (commit/PR buffers only) | `[Git]` |
| 3 | Language server | `[LSP]` |
| 4 | File paths | `[Path]` |
| 5 | Snippets | `[Snippets]` |
| 6 | Words in open windows | `[Buffer]` |
| 7 | Words anywhere in the project | `[Project]` |

Within that, an exact match always wins, then the fuzzy score (plus frecency and proximity boosts). Accepting in the middle of a word replaces the whole word.

</details>

---

### Syntax

| Plugin | Purpose |
|--------|---------|
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | AST-based syntax highlighting and incremental selection. |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Auto-closes brackets, quotes, and parens. |

**Installed parsers:** `lua`, `vimdoc`, `javascript`, `typescript`, `python`, `rust`, `go`, `html`, `css`, `tsx`, `markdown`, `markdown_inline`, `json`, `bash`, `vim`

---

### Markdown

Configured in `after/plugin/markdown.lua`. Three cooperating layers give a GitHub-style preview **inside** Neovim — no browser. Toggle with `<leader>mp`.

| Plugin | Purpose |
|--------|---------|
| [markview.nvim](https://github.com/OXY2DEV/markview.nvim) | Renders headings, tables, code blocks, and checkboxes in-buffer. Loaded eagerly (`lazy = false`). |
| [image.nvim](https://github.com/3rd/image.nvim) | Draws real images via the Kitty graphics protocol. Needs Kitty + ImageMagick (`magick`). |
| [diagram.nvim](https://github.com/3rd/diagram.nvim) | Turns ` ```mermaid ` blocks into rendered images. Needs `mmdc`. Set up after image.nvim (load order matters, hence one file). |

---

### Git

| Plugin | Purpose |
|--------|---------|
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git diff signs in the gutter, inline blame (always-on, 300 ms delay), and hunk-level stage/reset/diff. |
| [vim-fugitive](https://github.com/tpope/vim-fugitive) | Full git interface (`:Git`, `:Gdiff`, `:Gblame`, etc.). |
| [neogit](https://github.com/NeogitOrg/neogit) | Magit-style git UI: stage, commit, branch, rebase, push, and a log view with a branch graph. |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim) | Compare branches/commits side by side, file and repo history, and a 3-way merge tool for conflicts. |
| [git-conflict.nvim](https://github.com/akinsho/git-conflict.nvim) | Highlights conflict markers and resolves them inline (ours / theirs / both / none). |
| [octo.nvim](https://github.com/pwntester/octo.nvim) | GitHub pull requests inside Neovim: create, list, check out, review, comment, check CI. Uses your `gh` login. |

---

### Animations

| Plugin | Purpose |
|--------|---------|
| [smear-cursor.nvim](https://github.com/sphamba/smear-cursor.nvim) | Animated cursor: the cursor glides to its new position with a short pink trail, on every move (`j`/`k`, jumps, window and buffer switches, insert mode). Tuned for a short tail that doesn't leave afterimages. Toggle with `:SmearCursorToggle`. |
| [mini.animate](https://github.com/echasnovski/mini.animate) | Smooth scrolling (`<C-d>`, `<C-u>`, search jumps; 250 ms ease) and window resize animation (200 ms). Single-line scrolls stay instant. |

<details>
<summary><b>Tuning the cursor animation</b></summary>

<br/>

Edit `after/plugin/animate.lua`. Two values control the feel:

| Setting | Current | Lower it to… | Raise it to… |
|---------|---------|--------------|--------------|
| `stiffness` | `0.5` | glide slower and softer | snap faster |
| `trailing_stiffness` | `0.4` | get a longer trail | get a shorter, cleaner trail |

Keep `trailing_stiffness` close to `stiffness`: a tail that lags far behind is what causes ghosting.

</details>

---

### Terminal

| Plugin | Purpose |
|--------|---------|
| [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) | Persistent horizontal terminal (15-line height). Toggle with `<C-\>`. Supports multiple numbered terminals. |

On startup, if a `.env` file exists in the project root, its variables are loaded into Neovim's environment — available to LSP servers, terminal child processes, and everything else.

---

### Session

| Plugin | Purpose |
|--------|---------|
| [persistence.nvim](https://github.com/folke/persistence.nvim) | Saves and restores sessions (open files, splits, working directory) per project. |

---

### Extras

| Plugin | Purpose |
|--------|---------|
| [mbbill/undotree](https://github.com/mbbill/undotree) | Visual non-linear undo history tree. |
| [presence.nvim](https://github.com/andweeb/presence.nvim) | Discord Rich Presence — shows file and project in your Discord status. |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Lua utility library required by telescope, harpoon, and others. |


---

## Keymaps

> `<leader>` = `Space`  
> `<M-x>` = `Alt+x`

### General

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>ex` | Open netrw file explorer |
| n | `<leader>u` | Toggle undo tree |
| n | `<C-d>` | Scroll down half page (cursor stays centered) |
| n | `<C-u>` | Scroll up half page (cursor stays centered) |
| v | `J` | Move selected lines down |
| v | `K` | Move selected lines up |

### Window Management

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>vs` | Vertical split |
| n | `<leader>sp` | Horizontal split |
| n | `<C-w>h/j/k/l` | Move between splits (native) |
| n | `<leader>>` | Increase split width |
| n | `<leader><` | Decrease split width |
| n | `<leader>+` | Increase split height |
| n | `<leader>-` | Decrease split height |

### Telescope

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>fs` | Find files |
| n | `<C-p>` | Find git-tracked files |
| n | `<leader>ps` | Grep search (prompts for input) |
| n | `<leader>fb` | List open buffers |

### Harpoon

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>a` | Add current file to harpoon list |
| n | `<C-e>` | Open harpoon quick menu |
| n | `<C-h>` | Jump to harpoon slot 1 |
| n | `<C-t>` | Jump to harpoon slot 2 |
| n | `<M-3>` | Jump to harpoon slot 3 |
| n | `<M-4>` | Jump to harpoon slot 4 |
| n | `<M-p>` | Go to previous harpoon file |
| n | `<M-n>` | Go to next harpoon file |
| n | `<leader>1–4` | Open harpoon slot N in a vertical split |
| n *(in menu)* | `v` | Open selected file in vertical split |
| n *(in menu)* | `s` | Open selected file in horizontal split |

### File Tree (nvim-tree)

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>pv` | Toggle file tree |
| n | `<leader>pf` | Focus file tree |
| n | `<leader>pr` | Refresh file tree |
| n | `<leader>po` | Open file or expand folder |
| n | `<leader>pc` | Close/collapse folder |
| n | `<leader>pa` | Create file or folder |
| n | `<leader>pd` | Delete file or folder |
| n | `<leader>pR` | Rename file or folder |
| n | `<leader>py` | Copy file or folder |
| n | `<leader>px` | Cut file or folder |
| n | `<leader>pp` | Paste file or folder |
| n | `<leader>pP` | Copy absolute path to clipboard |
| n | `<leader>ph` | Toggle hidden files (dotfiles) |

### LSP *(active when a language server is attached)*

| Mode | Key | Action |
|------|-----|--------|
| n | `K` | Hover documentation |
| n | `gd` | Go to definition |
| n | `gr` | List references |
| n | `<leader>rn` | Rename symbol |
| n / x | `<leader>ca` | Code action |
| n | `<leader>d` | Open diagnostic float |
| n | `[d` | Jump to previous diagnostic |
| n | `]d` | Jump to next diagnostic |

### Completion (blink.cmp) *(insert mode)*

| Mode | Key | Action |
|------|-----|--------|
| i | `<Tab>` | Select next completion item |
| i | `<S-Tab>` | Select previous completion item |
| i | `<CR>` | Confirm selection |
| i | `<C-Space>` | Force open completion menu |
| i | `<C-b>` | Scroll docs up |
| i | `<C-f>` | Scroll docs down |
| i | `<C-e>` | Close completion menu |
| i | `<C-k>` | Toggle signature help |

### Git (gitsigns) *(active in git-tracked files)*

| Mode | Key | Action |
|------|-----|--------|
| n | `]c` | Jump to next hunk |
| n | `[c` | Jump to previous hunk |
| n | `<leader>hs` | Stage hunk |
| n | `<leader>hr` | Reset hunk |
| n | `<leader>hu` | Undo staged hunk |
| n | `<leader>hp` | Preview hunk |
| n | `<leader>hb` | Blame current line |
| n | `<leader>hd` | Diff this file |
| n | `<leader>hD` | Diff against previous commit |
| n | `<leader>tb` | Toggle inline blame |

### Git workflow (Neogit · Diffview · Octo)

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>gg` | Open Neogit status (stage with `s`, commit with `c`, push with `P`, branch with `b`) |
| n | `<leader>gc` | Commit |
| n | `<leader>gb` | Switch branch (Telescope) |
| n | `<leader>gl` | Branch graph across all branches |
| n | `<leader>gC` | Pick a branch and compare it with HEAD in Diffview |
| n | `<leader>gd` | Diff the working tree |
| n | `<leader>gq` | Close Diffview |
| n | `<leader>gh` | History of the current file |
| n | `<leader>gH` | History of the whole repo |
| n | `<leader>gm` | Merge tool: 3-way view of conflicted files (during a merge/rebase) |
| n | `<leader>gx` | List all conflicts in the quickfix list |
| n | `<leader>gpc` | Create a pull request |
| n | `<leader>gpl` | List pull requests |
| n | `<leader>gps` | Search pull requests |
| n | `<leader>gpr` | Start a review on the current PR |
| n | `<leader>gpk` | Show PR checks (CI status) |
| n | `<leader>gpb` | Open the PR in the browser |

### Merge conflicts (git-conflict) *(active in files with conflict markers)*

| Mode | Key | Action |
|------|-----|--------|
| n | `co` | Keep ours (current branch) |
| n | `ct` | Keep theirs (incoming) |
| n | `cb` | Keep both |
| n | `c0` | Keep neither |
| n | `]x` / `[x` | Next / previous conflict |

### Markdown (markview)

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>mp` | Toggle in-buffer markdown preview |

### Terminal (toggleterm)

| Mode | Key | Action |
|------|-----|--------|
| n | `<C-\>` | Toggle terminal |
| n | `<leader>t1`–`t4` | Open independent terminal #1–#4 horizontally (each its own shell) |
| n | `<leader>tv1`–`tv4` | Open independent terminal #1–#4 vertically |
| n | `<leader>tg` | Jump to terminal by number (prompts) |
| n / t | `<leader>tq` | Kill current terminal (ends its shell, frees the number) |
| t | `<Esc>` or `jk` | Exit terminal mode |
| t | `<C-k>` | Move focus to the window above |
| t | `<C-n>` | Next terminal |
| t | `<C-p>` | Previous terminal |
| t | `<leader>tn` | Toggle terminal by command |
| t | `<leader>tg` | Jump to terminal by number (prompts) |

### Session (persistence)

| Mode | Key | Action |
|------|-----|--------|
| n | `<leader>qs` | Restore session for current directory |
| n | `<leader>ql` | Restore last session |
| n | `<leader>qd` | Don't save session on exit |

### Treesitter (incremental selection)

| Mode | Key | Action |
|------|-----|--------|
| n / x | `<C-Space>` | Start / expand selection by node |
| x | `<M-Space>` | Shrink selection by node |
| x | `<C-s>` | Expand selection to scope |

### Alpha Dashboard *(startup screen)*

| Key | Action |
|-----|--------|
| `f` | Find files |
| `p` | Search text (live grep) |
| `r` | Recent files |
| `v` | Open file explorer |
| `c` | Edit `init.lua` |
| `q` | Quit Neovim |


---

## Under the hood

What happens between typing `nvim` and seeing the dashboard:

<div align="center">
<img src="assets/boot-flow.svg" alt="Startup sequence: init.lua → lua/hiki/init.lua → options, lazy, remap, colors → after/plugin configs → dashboard" width="100%"/>
</div>

> The demo GIF and screenshots are recorded from this exact config with [VHS](https://github.com/charmbracelet/vhs) — the recording script is [`assets/demo.tape`](assets/demo.tape).

### File Structure

```
nvim/
├── init.lua                     # Entry point — sets leader, enables colors, loads hiki module
├── colors.lua                   # Standalone colorscheme loader (also loaded via hiki)
├── assets/                      # README header, screenshots, demo GIF + VHS tape
├── lua/hiki/
│   ├── init.lua                 # Loads options, lazy, remap, colors in order
│   ├── lazy.lua                 # All plugin declarations (lazy.nvim)
│   ├── remap.lua                # Global keymaps
│   ├── options.lua              # Core editor settings (tabs, search, clipboard, etc.)
│   └── colors.lua               # Colorscheme + transparent background
└── after/plugin/                # Per-plugin configuration, loaded after plugins initialize
    ├── alpha.lua                # Dashboard layout and buttons
    ├── animate.lua              # Animated cursor (smear) + smooth scroll/resize
    ├── autopairs.lua            # Auto-close brackets/quotes
    ├── completion.lua           # blink.cmp: sources, ranking, menu, docs, signature help
    ├── conform.lua              # Format-on-save configuration
    ├── discord.lua              # Discord Rich Presence
    ├── fidget.lua               # LSP progress spinner
    ├── git.lua                  # Neogit, Diffview, git-conflict, Octo + <leader>g keymaps
    ├── gitsigns.lua             # Git gutter signs and hunk actions
    ├── harpoon.lua              # File marks and quick switching
    ├── lsp.lua                  # Mason + LSP servers + diagnostics
    ├── lualine.lua              # Status line theme
    ├── markdown.lua             # In-buffer markdown preview (markview + image + diagram)
    ├── nvim-tree.lua            # File explorer
    ├── persistence.lua          # Session save/restore
    ├── telescope.lua            # Fuzzy finder layout and keymaps
    ├── terminal.lua             # ToggleTerm + .env loader
    ├── treesitter.lua           # Parser list and incremental selection
    ├── undotree.lua             # Undo history visualizer
    └── whichkey.lua             # Keybinding hint popup
```


---

## Editor Settings

Configured in `lua/hiki/options.lua`:

| Setting | Value | Effect |
|---------|-------|--------|
| `number` + `relativenumber` | true | Hybrid line numbers |
| `tabstop` / `shiftwidth` | 4 | 4-space indentation |
| `expandtab` | true | Spaces instead of tabs |
| `smartindent` | true | Context-aware auto-indent |
| `wrap` | false | No line wrapping |
| `ignorecase` + `smartcase` | true | Case-insensitive search unless uppercase used |
| `hlsearch` | false | Don't highlight search matches persistently |
| `incsearch` | true | Highlight as you type |
| `termguicolors` | true | Full 24-bit color |
| `scrolloff` | 8 | Keep 8 lines of context above/below cursor |
| `signcolumn` | "yes" | Always show sign column (no layout jump) |
| `updatetime` | 50 | Faster CursorHold events (ms) |
| `clipboard` | "unnamedplus" | Sync with system clipboard |
| `undofile` | true | Persistent undo across sessions |
| `swapfile` / `backup` | false | No swap or backup files |


---

## Colorscheme

`lua/hiki/colors.lua` loads **oxocarbon** with a forced transparent background:

```lua
vim.api.nvim_set_hl(0, "Normal",      { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
```

The status line uses the `poimandres` lualine theme, which complements the oxocarbon palette.

---

## Releasing

Releases are cut from tags. Commit messages follow [Conventional Commits](https://www.conventionalcommits.org) (`feat:`, `fix:`, `docs:`…), and the [release workflow](.github/workflows/release.yml) turns the commits since the last tag into grouped release notes ([`cliff.toml`](cliff.toml)).

```bash
git tag v1.1.0 && git push origin v1.1.0     # GitHub Actions publishes the release
git cliff --unreleased                       # preview the notes locally (brew install git-cliff)
```

---

## Contributing

Pull requests are welcome. `master` is protected: changes land through a PR that passes CI (Neovim startup check, installer lint, Conventional Commit title) and gets a maintainer review. Start with [CONTRIBUTING.md](CONTRIBUTING.md); please follow the [Code of Conduct](CODE_OF_CONDUCT.md), and report security issues privately as described in [SECURITY.md](SECURITY.md).

---

## License

[MIT](LICENSE) © 2026 hikiuzrx. Use it, fork it, make it yours; just keep the copyright notice.
