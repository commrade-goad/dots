#!/usr/bin/env bash

TMG="bin/tmg"
WD="$HOME/.local/share/tmg"

set -xe

apply_color() {
    cd "$WD"
    local input="$1"
    local output="$2"

    $TMG \
        -i "$input" \
        -o "$output"
}

HYPRLANDCOLORPATH="$HOME/.config/hypr/colorscheme.conf"
WALLPAPER="$HOME/.config/hypr/wallpaper.conf"
ROFIPATH="$HOME/.config/rofi/sel.rasi"
DUNSTPATH="$HOME/.config/dunst/dunstrc"
EWWPATH="$HOME/.config/eww/eww.scss"
# NVIMPATH="$HOME/.config/nvim/lua/colors/custom.lua"
FOOTPATH="$HOME/.config/foot/foot.ini"
QT5PATH="$HOME/.config/qt5ct/colors/custom.conf"
QT6PATH="$HOME/.config/qt6ct/colors/custom.conf"
# XRESPATH="$HOME/.Xresources"
# QSPATH="$HOME/.config/quickshell/bar/Theme.qml"
# QSGLANCEPATH="$HOME/.config/quickshell/glance/Theme.qml"
# KITTYPATH="$HOME/.config/kitty/color.conf"
# GTK3PATH="$HOME/.config/gtk-3.0/gtk.css"
# GTK4PATH="$HOME/.config/gtk-4.0/gtk.css"

apply_color \
    "$WD/config/hypr-color.tmg" \
    "$HYPRLANDCOLORPATH"

apply_color \
    "$WD/config/wallpaper.tmg" \
    "$WALLPAPER"

apply_color \
    "$WD/config/rofi-color.tmg" \
    "$ROFIPATH"

apply_color \
    "$WD/config/dunst.tmg" \
    "$DUNSTPATH"

apply_color \
    "$WD/config/eww-color-glance2.tmg" \
    "$EWWPATH"

# apply_color \
#     "$WD/config/quickshell-color.tmg" \
#     "$QSPATH"

# apply_color \
#     "$WD/config/quickshell-glance-color.tmg" \
#     "$QSGLANCEPATH"

# apply_color \
#     "$WD/config/nvim-color.tmg" \
#     "$NVIMPATH"

apply_color \
    "$WD/config/foot.tmg" \
    "$FOOTPATH"

# apply_color \
#     "$WD/config/kitty-color.tmg" \
#     "$KITTYPATH"

apply_color \
    "$WD/config/qt-color.tmg" \
    "$QT5PATH"

apply_color \
    "$WD/config/qt-color.tmg" \
    "$QT6PATH"

# apply_color \
#     "$WD/config/xresource.tmg" \
#     "$XRESPATH"

# apply_color \
#     "$WD/config/gtk.tmg" \
#     "$GTK3PATH"
#
# apply_color \
#     "$WD/config/gtk.tmg" \
#     "$GTK4PATH"

# RELOAD CONFIG
# xrdb merge "$XRESPATH"
dunstctl reload
# pkill -USR1 -x st
# hsetroot -cover "$(cat "$HOME/.local/share/tmg/wp.txt")"
swww img "$(cat "$HOME/.local/share/tmg/wp.txt")" --transition-step 15 --transition-fps 60
