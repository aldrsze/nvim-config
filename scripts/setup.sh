#!/usr/bin/env bash
# Links the neovim config into $HOME.
set -eu

scripts="$(cd "$(dirname "$0")" && pwd)"
repo="$(dirname "$scripts")"
target="$HOME/.config/nvim"

mkdir -p "$(dirname "$target")"

# Move real files out of the way, never delete your work.
if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.bak"
    echo "backed up $target -> $target.bak"
fi

ln -sfn "$repo/.config/nvim" "$target"
echo "linked $target -> $repo/.config/nvim"
read -r -p "Press Enter to close..."
