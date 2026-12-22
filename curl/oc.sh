#!/bin/sh
ARCH=$(uname -m)
case "$ARCH" in
    x86_64) ARCH="x86_64" ;;
    aarch64|arm64) ARCH="arm64" ;;
    *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
esac

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

curl -sSfL "https://mirror.openshift.com/pub/openshift-v4/${ARCH}/clients/ocp/stable/openshift-client-linux.tar.gz" -o "$TMP_DIR/oc.tar.gz"
tar -xzf "$TMP_DIR/oc.tar.gz" -C "$TMP_DIR" oc
sudo install -m 0755 "$TMP_DIR/oc" /usr/local/bin/oc
