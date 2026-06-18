#!/usr/bin/env bash

if [ -f /tmp/gamemode_on ]; then
    rm /tmp/gamemode_on
    waybar &
    eww daemon &
    sleep 0.5
    eww open clock &
    hyprctl keyword decoration:blur:enabled true
    hyprctl keyword animations:enabled true
    notify-send -t 2000 "Game Mode Off"
else
    touch /tmp/gamemode_on
    pkill waybar
    pkill eww
    hyprctl keyword decoration:blur:enabled false
    hyprctl keyword animations:enabled false
    notify-send -t 2000 "Game Mode On"
fi
