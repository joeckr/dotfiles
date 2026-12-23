#!/bin/sh
if ! command -v yay >/dev/null 2>&1; then
    sudo pacman -S --noconfirm --needed yay
fi
