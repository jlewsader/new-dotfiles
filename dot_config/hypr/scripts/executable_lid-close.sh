#!/usr/bin/env bash
set -euo pipefail

INTERNAL="eDP-1"

# Check currently active (enabled) monitors
edp_active=$(hyprctl monitors -j | jq -r --arg int "$INTERNAL" '.[] | select(.name == $int and .disabled == false) | .name')

if [[ -n "$edp_active" ]]; then
  systemctl suspend
else
  exit 0
fi
