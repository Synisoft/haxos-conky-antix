#!/bin/bash
set -e

DEST="$HOME/.config/conky/haxos"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Preparing destination directory: $DEST"
mkdir -p "$DEST"

echo "==> Copying configuration and script files..."
cp "$SRC_DIR"/*.conf "$SRC_DIR"/*.sh "$SRC_DIR"/*.pl "$DEST/" 2>/dev/null || true
[ -f "$SRC_DIR/todo.txt" ] && cp "$SRC_DIR/todo.txt" "$DEST/"

echo "==> Setting executable permissions..."
chmod +x "$DEST"/*.sh "$DEST"/*.pl

echo "==> Checking required packages..."
PACKAGES="conky-all curl iproute2 speedtest-cli x11-xserver-utils iw"
MISSING=""

for pkg in $PACKAGES; do
    if ! dpkg -s "$pkg" >/dev/null 2>&1; then
        MISSING="$MISSING $pkg"
    fi
done

if [ -n "$MISSING" ]; then
    echo "==> Installing missing packages:$MISSING"
    sudo apt update
    sudo apt install -y $MISSING
else
    echo "==> All required packages are already installed."
fi

echo "==> Starting haxOS Conky..."
"$DEST/start.sh"

echo "==> Done!"
