#!/bin/bash
current_layout=$(hyprctl getoption general:layout -j | jq -r '.str')

if [ "$current_layout" = "dwindle" ]; then
  hyprctl keyword general:layout master
  notify-send "Hyprland Layout" "Switched to Master"
elif [ "$current_layout" = "master" ]; then
  hyprctl keyword general:layout scrolling
  notify-send "Hyprland Layout" "Switched to Scrolling"
else
  hyprctl keyword general:layout dwindle
  notify-send "Hyprland Layout" "Switched to Dwindle"
fi
