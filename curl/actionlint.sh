#!/bin/sh
if command -v mise >/dev/null 2>&1; then
    mise use -g actionlint
else
    mkdir -p "$HOME/.local/bin"
    curl -sSfL https://raw.githubusercontent.com/rhysd/actionlint/main/scripts/download-actionlint.bash | bash -s -- latest "$HOME/.local/bin"
fi
