#!/bin/sh
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager addrepo --from-repofile=https://mise.jdx.dev/rpm/mise.repo
sudo dnf install -y mise

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
DOTFILES_DIR=$(cd "$SCRIPT_DIR/.." && pwd)

mkdir -p "$HOME/.config/mise"
cp "$DOTFILES_DIR/mise/config.toml" "$HOME/.config/mise/config.toml"
