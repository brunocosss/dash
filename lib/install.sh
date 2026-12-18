#!/usr/bin/env bash
set -euo pipefail

PREFIX="/usr/local"

if [[ "${1:-}" == "--user" ]]; then
    PREFIX="$HOME/.local"
fi

SHARE_DIR="$PREFIX/share/dash"
BIN_DIR="$PREFIX/bin"

SUDO=""
if [[ ! -w "$(dirname "$BIN_DIR")" && ! -w "$BIN_DIR" ]]; then
    SUDO="sudo"
fi

$SUDO mkdir -p "$SHARE_DIR" "$BIN_DIR"

$SUDO cp -r ./* "$SHARE_DIR/"
$SUDO chmod +x "$SHARE_DIR/dash.sh"

$SUDO ln -sf "$SHARE_DIR/dash.sh" "$BIN_DIR/dash"

echo "Dash has been installed to your computer"

if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
    echo "Warning! $BIN_DIR is not on your path"
fi