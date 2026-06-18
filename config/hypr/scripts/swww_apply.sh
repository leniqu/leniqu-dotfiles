#!/usr/bin/env bash

# Запускаем демон (если ещё не запущен)
swww-daemon 2>/dev/null &
sleep 0.2

# Меняем обои
swww img "$1"

# Тема в фоне
(wal -i "$1" -q &)
sleep 0.2
pkill -USR2 waybar
pkill -USR1 cava
kitty @ set-colors -a -c ~/.cache/wal/colors-kitty.conf 2>/dev/null
