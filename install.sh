#!/usr/bin/env bash
# HIKIUVIM installer — installs dependencies, backs up any existing config,
# clones this repo into ~/.config/nvim and pre-installs all plugins.
#
#   curl -fsSL https://raw.githubusercontent.com/hikiuzrx/Hikiuvim/master/install.sh | bash
#   curl -fsSL .../install.sh | bash -s -- --full     # also install optional extras
#
# Flags:
#   --full       also install optional extras (ImageMagick, mermaid-cli, trash)
#   --no-deps    skip dependency installation, only set up the config
#   --no-font    skip installing the JetBrainsMono Nerd Font
set -euo pipefail

REPO="https://github.com/hikiuzrx/Hikiuvim.git"
NVIM_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
MIN_NVIM="0.11.0"

FULL=0; DEPS=1; FONT=1
for arg in "$@"; do
  case "$arg" in
    --full) FULL=1 ;;
    --no-deps) DEPS=0 ;;
    --no-font) FONT=0 ;;
    -h|--help) echo "usage: install.sh [--full] [--no-deps] [--no-font]"; exit 0 ;;
    *) echo "unknown flag: $arg" >&2; exit 1 ;;
  esac
done

c_pink=$'\033[38;2;255;126;182m'; c_blue=$'\033[38;2;51;177;255m'
c_green=$'\033[38;2;66;190;101m'; c_yellow=$'\033[38;2;255;233;123m'; c_off=$'\033[0m'
step() { printf '%s==>%s %s\n' "$c_pink" "$c_off" "$*"; }
ok()   { printf '  %s✓%s %s\n' "$c_green" "$c_off" "$*"; }
warn() { printf '  %s!%s %s\n' "$c_yellow" "$c_off" "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

version_ge() { [ "$(printf '%s\n%s\n' "$2" "$1" | sort -V | head -1)" = "$2" ]; }
nvim_version() { nvim --version 2>/dev/null | head -1 | sed -E 's/^NVIM v([0-9.]+).*/\1/'; }

# ---------------------------------------------------------------- platform
OS="$(uname -s)"
PM=""
if [ "$OS" = "Darwin" ]; then
  PM="brew"
elif have apt-get; then PM="apt"
elif have pacman;  then PM="pacman"
elif have dnf;     then PM="dnf"
fi

SUDO=""
if [ "$PM" != "brew" ] && [ "$(id -u)" -ne 0 ]; then SUDO="sudo"; fi

pkg_install() {
  case "$PM" in
    brew)   brew install "$@" ;;
    apt)    $SUDO apt-get install -y "$@" ;;
    pacman) $SUDO pacman -S --needed --noconfirm "$@" ;;
    dnf)    $SUDO dnf install -y "$@" ;;
    *)      warn "no supported package manager — install manually: $*"; return 1 ;;
  esac
}

# Install Neovim from the official release tarball (for distros with old packages).
install_nvim_release() {
  local arch; arch="$(uname -m)"
  case "$arch" in x86_64) arch="x86_64" ;; aarch64|arm64) arch="arm64" ;; esac
  local url="https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${arch}.tar.gz"
  step "Installing latest Neovim release into ~/.local"
  mkdir -p "$HOME/.local"
  curl -fsSL "$url" | tar -xz -C "$HOME/.local"
  mkdir -p "$HOME/.local/bin"
  ln -sf "$HOME/.local/nvim-linux-${arch}/bin/nvim" "$HOME/.local/bin/nvim"
  export PATH="$HOME/.local/bin:$PATH"
  warn "added ~/.local/bin/nvim — make sure ~/.local/bin is on your PATH"
}

# ---------------------------------------------------------------- deps
if [ "$DEPS" -eq 1 ]; then
  step "Installing dependencies (${PM:-unknown package manager})"

  if [ "$PM" = "brew" ] && ! have brew; then
    warn "Homebrew not found — installing it"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
  fi
  [ "$PM" = "apt" ] && $SUDO apt-get update -qq

  # core: git, ripgrep, node, a C compiler (treesitter), curl/unzip (mason)
  case "$PM" in
    brew)   pkg_install git ripgrep node neovim ;;
    apt)    pkg_install git ripgrep nodejs npm build-essential curl unzip ;;
    pacman) pkg_install git ripgrep nodejs npm base-devel curl unzip neovim ;;
    dnf)    pkg_install git ripgrep nodejs npm gcc make curl unzip neovim ;;
  esac

  if ! have nvim || ! version_ge "$(nvim_version)" "$MIN_NVIM"; then
    if [ "$PM" = "brew" ]; then brew upgrade neovim || true
    else install_nvim_release
    fi
  fi

  if [ "$FULL" -eq 1 ]; then
    step "Installing optional extras"
    case "$PM" in
      brew)   pkg_install imagemagick trash ;;
      apt)    pkg_install imagemagick trash-cli ;;
      pacman) pkg_install imagemagick trash-cli ;;
      dnf)    pkg_install ImageMagick trash-cli ;;
    esac
    if have npm; then npm i -g @mermaid-js/mermaid-cli || warn "mermaid-cli install failed (try with sudo)"; fi
  fi
fi

# ---------------------------------------------------------------- font
if [ "$FONT" -eq 1 ]; then
  step "Installing JetBrainsMono Nerd Font"
  if [ "$OS" = "Darwin" ] && have brew; then
    brew install --cask font-jetbrains-mono-nerd-font || warn "font install failed"
  else
    FONT_DIR="$HOME/.local/share/fonts/JetBrainsMonoNerd"
    if [ ! -d "$FONT_DIR" ]; then
      mkdir -p "$FONT_DIR"
      tmp="$(mktemp -d)"
      curl -fsSL -o "$tmp/f.zip" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip \
        && unzip -qo "$tmp/f.zip" -d "$FONT_DIR" && have fc-cache && fc-cache -f >/dev/null
      rm -rf "$tmp"
    fi
  fi
  ok "set your terminal font to \"JetBrainsMono Nerd Font\" to see icons"
fi

# ---------------------------------------------------------------- checks
have nvim || { echo "Neovim is not installed — aborting." >&2; exit 1; }
v="$(nvim_version)"
if version_ge "$v" "$MIN_NVIM"; then ok "Neovim $v"
else echo "Neovim $v is too old (need >= $MIN_NVIM)." >&2; exit 1
fi
for t in git rg node; do have "$t" && ok "$t" || warn "$t missing"; done

# ---------------------------------------------------------------- config
step "Setting up config in $NVIM_DIR"
if [ -d "$NVIM_DIR/.git" ] && git -C "$NVIM_DIR" remote get-url origin 2>/dev/null | grep -qi hikiuvim; then
  ok "HIKIUVIM already installed — pulling latest"
  git -C "$NVIM_DIR" pull --ff-only || warn "could not fast-forward; leaving as is"
else
  stamp="$(date +%Y%m%d-%H%M%S)"
  for d in "$NVIM_DIR" "$HOME/.local/share/nvim" "$HOME/.local/state/nvim" "$HOME/.cache/nvim"; do
    if [ -e "$d" ]; then mv "$d" "$d.bak.$stamp"; warn "backed up $d → $d.bak.$stamp"; fi
  done
  git clone --depth 1 "$REPO" "$NVIM_DIR"
fi

# ---------------------------------------------------------------- plugins
step "Installing plugins (lazy.nvim)"
nvim --headless "+Lazy! sync" +qa >/dev/null 2>&1 || warn "plugin sync reported errors — run :Lazy inside nvim"
ok "plugins installed (LSP servers install via Mason on first launch)"

printf '\n%s  HIKIUVIM is ready.%s Run %snvim%s\n\n' "$c_pink" "$c_off" "$c_blue" "$c_off"
