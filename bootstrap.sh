#!/usr/bin/env bash

# stops the script at the first failure rather than carrying on with a half-built machine
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Packages
if command -v apt >/dev/null; then
  sudo apt update
  sudo apt install -y zsh zsh-syntax-highlighting git curl unzip less man-db neovim
elif command -v pacman >/dev/null; then
  COMMON=(zsh zsh-syntax-highlighting git curl unzip less man-db man-pages neovim openssh)
  DESKTOP=(
    hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk
    kitty fuzzel waybar swaybg mako libnotify wl-clipboard firefox
    ttf-jetbrains-mono-nerd
    pipewire pipewire-pulse pipewire-jack wireplumber
  )

  # Hardware: depends on what this machine is
  HARDWARE=()
  VIRT="$(systemd-detect-virt || true)"   # "none" on a physical machine
  case "$VIRT" in
    vmware)   HARDWARE+=(open-vm-tools fuse3) ;;
    oracle)   HARDWARE+=(virtualbox-guest-utils) ;;
    kvm|qemu) HARDWARE+=(qemu-guest-agent) ;;
    none)
      HARDWARE+=(linux-firmware)
      # 0x10de is NVIDIA's ID. nvidia-open needs a GTX 16 / RTX 20 series card or newer
      if grep -qs 0x10de /sys/bus/pci/devices/*/vendor; then
        HARDWARE+=(nvidia-open nvidia-utils egl-wayland)
      fi
      ;;
  esac

  sudo pacman -Syu --needed "${COMMON[@]}" "${DESKTOP[@]}" "${HARDWARE[@]}"

  if [ "$VIRT" = vmware ]; then
    sudo systemctl enable --now vmtoolsd
    # Lets fstab mount VMware shared folders: fuse3 has no plain mount.fuse
    if ! command -v mount.fuse >/dev/null; then
      sudo ln -s /usr/bin/mount.fuse3 /usr/local/bin/mount.fuse
    fi
  elif [ "$VIRT" = oracle ]; then
    sudo systemctl enable --now vboxservice
  fi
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
link "$DOTFILES/hypr/wallpaper.sh"              "$HOME/.config/hypr/wallpaper.sh"

# 4. Generate the color files for every tool
"$DOTFILES/theme/apply.sh"

# 5. Make zsh the login shell
sudo chsh -s "$(command -v zsh)" "$(id -un)"

echo "Done. Log out and back in."
