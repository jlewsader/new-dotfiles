#!/usr/bin/env bash
set -euo pipefail
export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

INTERNAL="eDP-1"
ACTION="${1:-close}"

EXTERNAL=$(hyprctl monitors all -j | jq -r --arg int "$INTERNAL" '.[] | select(.name != $int) | .name' | head -n1)

if [ "$ACTION" = "close" ]; then
  if [ -n "$EXTERNAL" ]; then
    hyprctl eval "hl.monitor({ output = '$INTERNAL', disabled = true }); hl.monitor({ output = '$EXTERNAL', mode = '1920x1080@100', position = '0x0', scale = 1 })"
  else
    systemctl suspend
  fi
elif [ "$ACTION" = "open" ]; then
  if [ -n "$EXTERNAL" ]; then
    hyprctl eval "hl.monitor({ output = '$INTERNAL', mode = '1920x1080@60.05', position = '0x0', scale = 1.5, disabled = false }); hl.monitor({ output = '$EXTERNAL', mode = '1920x1080@100', position = '1280x0', scale = 1 })"
  else
    hyprctl eval "hl.monitor({ output = '$INTERNAL', mode = '1920x1080@60.05', position = '0x0', scale = 1.5, disabled = false })"
  fi
fi
