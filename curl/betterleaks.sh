#!/bin/sh
if command -v mise >/dev/null 2>&1; then
    mise use -g betterleaks
elif command -v go >/dev/null 2>&1; then
    go install github.com/betterleaks/betterleaks@latest
else
    echo "Please install mise or go to install betterleaks"
    exit 1
fi
