#!/usr/bin/env bash

# stops the script at the first failure rather than carrying on with a half-built machine
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Packages
if command -v apt >/dev/null; then
  sudo apt update
  sudo apt install -y zsh zsh-syntax-highlighting git curl unzip
elif command -v pacman >/dev/null; then
  sudo pacman -Syu --needed zsh zsh-syntax-highlighting git curl unzip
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

link "$DOTFILES/zshrc" "$HOME/.zshrc"
link "$DOTFILES/colors.sh" "$HOME/.config/palette/colors.sh"

# Run a loop to link every oh-my-posh theme file
# *.omp.yaml is a glob: the shell expands it into a list of every matching file
# basename strips the folders from a path, leaving just "preset1.omp.yaml" for example
for theme in "$DOTFILES"/*.omp.yaml; do
  [ -e "$theme" ] || continue
  link "$theme" "$HOME/.config/oh-my-posh/$(basename "$theme")"
done

# 4. Make zsh the login shell
sudo chsh -s "$(command -v zsh)" "$(id -un)"

echo "Done. Log out and back in."
