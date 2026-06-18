#!/usr/bin/env bash

STATE_FILE="/tmp/capslock_state"

if [ -f "$STATE_FILE" ]; then
    prev=$(cat "$STATE_FILE")
else
    prev="0"
fi

if [ "$prev" = "1" ]; then
    new="0"
    notify-send -t 1000 "Caps Lock OFF"
else
    new="1"
    notify-send -t 1000 "Caps Lock ON"
fi

echo "$new" > "$STATE_FILE"
