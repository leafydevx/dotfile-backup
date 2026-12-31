#!/usr/bin/env bash
# Copy selected dotfiles into ./backup/ with a timestamped archive.
set -euo pipefail

files=(.bashrc .gitconfig .config/nvim/init.lua)
dest="${1:-$HOME/dotfile-backups}"
stamp=$(date +%Y%m%d-%H%M%S)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

for f in "${files[@]}"; do
  if [[ -e $HOME/$f ]]; then
    mkdir -p "$work/$(dirname "$f")"
    cp -a "$HOME/$f" "$work/$f"
  else
    echo "skip (missing): $f" >&2
  fi
done

mkdir -p "$dest"
tar -czf "$dest/dotfiles-$stamp.tar.gz" -C "$work" .
echo "wrote $dest/dotfiles-$stamp.tar.gz"
