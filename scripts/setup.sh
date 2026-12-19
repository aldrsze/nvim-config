#!/usr/bin/env bash
set -euo pipefail

target="$HOME/.config/nvim"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://github.com/aldrsze/nvim-config/archive/refs/heads/main.tar.gz" | tar -xz -C "$tmp"

mkdir -p "$HOME/.config"
if [ -e "$target" ] || [ -L "$target" ]; then
    rm -rf "$target.bak"
    mv "$target" "$target.bak"
    echo "backed up $target -> $target.bak"
fi

cp -r "$tmp/nvim-config-main/.config/nvim" "$target"
echo "installed $target"
