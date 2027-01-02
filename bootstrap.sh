#!/usr/bin/env bash

# stops the script at the first failure rather than carrying on with a half-built machine
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Packages
if command -v apt >/dev/null; then
  sudo apt update
  sudo apt install -y zsh zsh-syntax-highlighting git curl unzip less man-db neovim
elif command -v pacman >/dev/null; then
  sudo pacman -Syu --needed zsh zsh-syntax-highlighting git curl unzip less man-db neovim
else
  echo "Unsupported distro: this script needs apt or pacman" >&2
  exit 1
fi

# 2. Oh My Posh (skip if already installed)
mkdir -p "$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"
# below condition checks if oh-my-posh was already installed and is in PATH
if ! command -v oh-my-posh >/dev/null; then
  curl -fsSL https://ohmyposh.dev/install.sh | bash -s -- -d "$HOME/.local/bin"
fi

# 3. Link config, backing up any real file already there
link() {
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    mv "$2" "$2.bak.$(date +%s)"
  fi
  ln -sfn "$1" "$2"
}

link "$DOTFILES/zshrc"              "$HOME/.zshrc"
link "$DOTFILES/kitty/kitty.conf"   "$HOME/.config/kitty/kitty.conf"
link "$DOTFILES/fuzzel/fuzzel.ini"  "$HOME/.config/fuzzel/fuzzel.ini"
link "$DOTFILES/nvim/init.lua"      "$HOME/.config/nvim/init.lua"
link "$DOTFILES/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
link "$DOTFILES/waybar/style.css"   "$HOME/.config/waybar/style.css"

# Hyprland: shared config, plus the file for this kind of machine
if systemd-detect-virt --quiet; then MACHINE=vm; else MACHINE=desktop; fi
link "$DOTFILES/hypr/hyprland.lua"              "$HOME/.config/hypr/hyprland.lua"
link "$DOTFILES/hypr/machines/$MACHINE.lua"     "$HOME/.config/hypr/machine.lua"

# 4. Generate the color files for every tool
"$DOTFILES/theme/apply.sh"

# 5. Make zsh the login shell
sudo chsh -s "$(command -v zsh)" "$(id -un)"

echo "Done. Log out and back in."
