#!/bin/sh
CI=1 brew install mise

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
DOTFILES_DIR=$(cd "$SCRIPT_DIR/.." && pwd)

mkdir -p "$HOME/.config/mise"
cp "$DOTFILES_DIR/mise/config.toml" "$HOME/.config/mise/config.toml"
