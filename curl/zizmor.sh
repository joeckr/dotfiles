#!/bin/sh
if command -v mise >/dev/null 2>&1; then
    mise use -g zizmor
else
    ARCH=$(uname -m)
    case "$ARCH" in
        x86_64) ARCH="x86_64" ;;
        aarch64|arm64) ARCH="aarch64" ;;
        *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
    esac
    TMP_DIR=$(mktemp -d)
    trap 'rm -rf "$TMP_DIR"' EXIT
    curl -sSfL "https://github.com/zizmorcore/zizmor/releases/latest/download/zizmor-${ARCH}-unknown-linux-musl.tar.gz" | tar -xz -C "$TMP_DIR"
    sudo install -m 0755 "$TMP_DIR/zizmor" /usr/local/bin/zizmor
fi
