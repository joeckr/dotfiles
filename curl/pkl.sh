#!/bin/sh
if command -v mise >/dev/null 2>&1; then
    mise use -g pkl
else
    ARCH=$(uname -m)
    case "$ARCH" in
        x86_64) ARCH="amd64" ;;
        aarch64|arm64) ARCH="aarch64" ;;
        *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
    esac
    TMP_FILE=$(mktemp)
    trap 'rm -f "$TMP_FILE"' EXIT
    curl -sSfL "https://github.com/apple/pkl/releases/latest/download/pkl-linux-${ARCH}" -o "$TMP_FILE"
    sudo install -m 0755 "$TMP_FILE" /usr/local/bin/pkl
fi
