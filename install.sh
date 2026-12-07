#!/usr/bin/env bash
# macOS-installation (branch: mac-work) — Node-baserad utveckling

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ── Colors ────────────────────────────────────────────────────────────────────
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
BOLD='\033[1m'
NC='\033[0m'

info()    { echo -e "${BLUE}${BOLD}==${NC} $1"; }
success() { echo -e "${GREEN}✓${NC} $1"; }
warn()    { echo -e "${YELLOW}!${NC} $1"; }
step()    { echo -e "\n${BOLD}$1${NC}"; }

# ── Symlink helper ────────────────────────────────────────────────────────────
link() {
  local src="$1"
  local dest="$2"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo -n "  '$dest' finns redan. Skriva över? [y/N] "
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
      rm -rf "$dest"
    else
      warn "Hoppar över $dest"
      return
    fi
  fi

  ln -s "$src" "$dest"
  success "Länkad: $dest → $src"
}

# ── 1. Homebrew ───────────────────────────────────────────────────────────────
install_homebrew() {
  step "1/4  Homebrew"
  if command -v brew >/dev/null; then
    success "Homebrew finns redan"
  else
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    eval "$(/usr/local/bin/brew shellenv)"
  fi
}

# ── 2. Paket ──────────────────────────────────────────────────────────────────
install_packages() {
  step "2/4  Installerar paket"
  brew install neovim tmux git ripgrep fd fzf zoxide fnm
  brew install --cask font-jetbrains-mono-nerd-font
  success "Paket installerade"
}

# ── 3. Node.js LTS via fnm ────────────────────────────────────────────────────
install_node() {
  step "3/4  Installerar Node.js LTS (fnm)"
  eval "$(fnm env --shell bash)"
  fnm install --lts
  fnm default lts-latest
  success "Node.js installerat: $(fnm exec --using=default node --version)"
}

# ── 4. Symlinks ───────────────────────────────────────────────────────────────
setup_symlinks() {
  step "4/4  Sätter upp symlinks"
  mkdir -p "$HOME/.config"
  link "$DOTFILES_DIR/nvim"            "$HOME/.config/nvim"
  link "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
  link "$DOTFILES_DIR/zsh/.zshrc"      "$HOME/.zshrc"
}

main() {
  echo -e "\n${BOLD}  Dotfiles Installer (macOS)${NC}"
  echo    "  ==========================="
  echo -e "  Dotfiles: ${BLUE}${DOTFILES_DIR}${NC}\n"

  install_homebrew
  install_packages
  install_node
  setup_symlinks

  echo -e "\n${GREEN}${BOLD}Klart!${NC}"
  echo "  • Starta om terminalen eller kör: exec zsh"
  echo "  • Första gången: kör 'p10k configure' om guiden inte startar själv"
  echo "  • Öppna Neovim – plugins och LSP-servrar installeras automatiskt"
}

main "$@"
