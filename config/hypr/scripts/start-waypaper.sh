#!/bin/bash
killall waypaper 2>/dev/null
hyprctl keyword rule "float, class:^(waypaper)$"
hyprctl keyword rule "noborder, class:^(waypaper)$"
hyprctl keyword rule "center, class:^(waypaper)$"
hyprctl keyword rule "size 1300 300, class:^(waypaper)$"
hyprctl keyword rule "opacity 0.8 override, class:^(waypaper)$"
waypaper &
