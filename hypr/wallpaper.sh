#!/usr/bin/env bash
# hypr/wallpaper.sh
# Shows the first wallpaper it can find. With none, uses the theme's background color.

set -euo pipefail

FOLDER="$HOME/wallpaper"
FAVORITE="moon-poppies-1440p.png"

# This file is run through a link, so find the real one to reach the theme
REPO="$(dirname "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")")"
source "$REPO/theme/colors.sh"

# 1. The favorite   2. Any other image in the folder
shopt -s nullglob nocaseglob
for image in "$FOLDER/$FAVORITE" "$FOLDER"/*.{png,jpg,jpeg}; do
  if [[ -r "$image" ]]; then
    exec swaybg -c "#$BG" -i "$image" -m fill
  fi
done

# 3. No image: a plain background
exec swaybg -c "#$BG"
