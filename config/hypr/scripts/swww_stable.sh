#!/usr/bin/env bash
pkill swww-daemon-stable 2>/dev/null
sleep 0.2
swww-daemon-stable 2>/dev/null &
sleep 0.3
swww-stable img "$1"
(wal -i "$1" -q &)
sleep 0.5
pkill -USR2 waybar
pkill -USR1 cava
kitty @ set-colors -a -c ~/.cache/wal/colors-kitty.conf 2>/dev/null
