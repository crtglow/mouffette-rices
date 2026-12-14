#!/bin/sh
# kitty and foot draw images differently
case $TERM in xterm-kitty) type=kitty ;; *) type=sixel ;; esac

# square crop of your profile picture with the shell's double frame, 270x270
src="$HOME/.config/quickshell/hyprshell/assets/avatar.jpg"
pic="${XDG_CACHE_HOME:-$HOME/.cache}/hyprshell/fetch.png"
if [ -f "$src" ]; then
    mkdir -p "${pic%/*}"
    magick "$src" -resize '264x264^' -gravity center -extent 264x264 \
        -bordercolor '#000000' -border 1 -bordercolor '#6f7b7d' -border 2 "$pic" 2>/dev/null || pic=$src
else
    pic=$src
fi

exec fastfetch -c "$HOME/.config/fastfetch/hyprshell.jsonc" --logo-type $type --logo-cache regen --logo "$pic"
