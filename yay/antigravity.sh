#!/bin/sh
yay -S --noconfirm --needed antigravity-ide
if ! command -v agy >/dev/null 2>&1; then
    curl -fsSL https://antigravity.google/cli/install.sh | bash
fi
