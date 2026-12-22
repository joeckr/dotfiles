#!/bin/sh
if command -v mise >/dev/null 2>&1; then
    mise use -g tombi
elif command -v cargo >/dev/null 2>&1; then
    cargo install tombi-cli
else
    echo "Please install mise or cargo to install tombi"
    exit 1
fi
