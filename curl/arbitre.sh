#!/bin/sh
if command -v mise >/dev/null 2>&1; then
    mise use -g arbitre
else
    ARCH=$(uname -m)
    OS=$(uname -s | tr '[:upper:]' '[:lower:]')
    case "$ARCH" in
        x86_64) ARCH="amd64" ;;
        aarch64|arm64) ARCH="arm64" ;;
        *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
    esac
    case "$OS" in
        linux|darwin) ;;
        *) echo "Unsupported OS: $OS"; exit 1 ;;
    esac
    VERSION=$(curl -fsSL https://api.github.com/repos/jdx/arbitre/releases/latest | sed -n 's/.*"tag_name": *"v\([^"]*\)".*/\1/p')
    mkdir -p "$HOME/.local/bin"
    curl -fsSL "https://github.com/jdx/arbitre/releases/download/v${VERSION}/arbitre_${VERSION}_${OS}_${ARCH}.tar.gz" | tar -xz -C "$HOME/.local/bin" arbitre
fi
