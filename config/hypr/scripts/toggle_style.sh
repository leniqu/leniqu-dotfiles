#!/usr/bin/env bash

STYLE_FILE="/tmp/hypr_style"

if [ -f "$STYLE_FILE" ]; then
    rm "$STYLE_FILE"
    hyprctl keyword decoration:rounding 10
    hyprctl keyword general:border_size 2
    hyprctl keyword general:gaps_in 3
    hyprctl keyword general:gaps_out 5
    cp ~/.config/waybar/style_rounded.css ~/.config/waybar/style.css
    pkill waybar && waybar &
    cp ~/.config/eww/eww_rounded.scss ~/.config/eww/eww.scss
    eww reload
    notify-send -t 1000 "Rounded Mode"
else
    touch "$STYLE_FILE"
    hyprctl keyword decoration:rounding 0
    hyprctl keyword general:border_size 1
    hyprctl keyword general:gaps_in 0
    hyprctl keyword general:gaps_out 0
    cp ~/.config/waybar/style_sharp.css ~/.config/waybar/style.css
    pkill waybar && waybar &
    cp ~/.config/eww/eww_sharp.scss ~/.config/eww/eww.scss
    eww reload
    notify-send -t 1000 "Sharp Mode"
fi
