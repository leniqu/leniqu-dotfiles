#!/usr/bin/env bash
swww img "$1"
wal -i "$1" -q &
sleep 0.2
pkill -USR2 waybar
pkill -USR1 cava
kitty @ set-colors -a -c ~/.cache/wal/colors-kitty.conf 2>/dev/null
