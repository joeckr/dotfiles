#!/bin/sh
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

mkdir -p "$HOME/.config/hypr"
cp "$SCRIPT_DIR/hypr/input.lua" "$HOME/.config/hypr/input.lua"

if command -v hyprctl >/dev/null 2>&1 && [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
  hyprctl reload
fi
