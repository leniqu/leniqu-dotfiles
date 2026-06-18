#!/usr/bin/env bash

# Убиваем старый mpvpaper
pkill mpvpaper 2>/dev/null

# Запускаем новый с переданным файлом
mpvpaper -o "no-audio" HDMI-A-1 "$1" &

# Тема в фоне
wal -i "$1" -q &
sleep 0.2
pkill -USR2 waybar
pkill -USR1 cava
kitty @ set-colors -a -c ~/.cache/wal/colors-kitty.conf 2>/dev/null
