#!/usr/bin/env bash

set -e

TMG_WALL="bin/tmg-wall"
WD="$HOME/.local/share/tmg"
WALLPAPER=$1
THEME=$2

echo "$WALLPAPER" > "$WD/wp.txt"
cp "$WD/lib/$THEME.lua" "$WD/lib/color-def.lua"

"$WD/apply.sh"
# swww img "$WALLPAPER" --transition-step 15 --transition-fps 60
