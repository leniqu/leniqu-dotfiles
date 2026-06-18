#!/usr/bin/env bash

while true; do
    status=$(playerctl status 2>/dev/null)
    if [ "$status" = "Playing" ]; then
        if ! pgrep -x cava > /dev/null; then
            # Запускаем cava в терминале kitty с прозрачным фоном
            kitty --class cava --title cava -e cava -p ~/.config/cava/config &
            sleep 1
            # Перемещаем окно вниз экрана
            xdotool search --class cava windowsize 1920 200
            xdotool search --class cava windowmove 0 880
        fi
    else
        pkill cava 2>/dev/null
    fi
    sleep 1
done
