#!/bin/sh
# Link palettize into ~/.local/bin (or $1).
set -eu
here=$(cd "$(dirname "$0")" && pwd)
bin="${1:-$HOME/.local/bin}"
mkdir -p "$bin"
ln -sfn "$here/palettize" "$bin/palettize"
echo "linked $bin/palettize"
command -v magick >/dev/null || echo "note: needs ImageMagick 7 (pacman -S imagemagick)"
