#!/usr/bin/env bash

TMG_WALL="bin/tmg-wall-alt"
WD="$HOME/.local/share/tmg"
WALLPAPER=$1

# if [ -z "$2" ]; then
#     TMG_WALL="bin/tmg-wall"
# fi

echo "$WALLPAPER" > "$WD/wp.txt"
"$WD/$TMG_WALL" "$WALLPAPER" "$WD/lib/color-def.lua"

"$WD/apply.sh"
# swww img "$WALLPAPER" --transition-step 15 --transition-fps 60
