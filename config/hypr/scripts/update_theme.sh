#!/usr/bin/env bash
wal -i "$(cat ~/.cache/wal/wal)" && pkill -USR2 waybar && pkill -USR1 cava && kitty @ set-colors -a -c ~/.cache/wal/colors-kitty.conf
