#!/usr/bin/env bash
# Symlink dotfiles packages into $HOME.
#
# Each top-level folder is a package laid out like $HOME (GNU Stow layout),
# e.g. nvim/.config/nvim -> ~/.config/nvim.
#
# Usage: ./install.sh [package...]   (no args = all packages)
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ $# -gt 0 ]; then
  packages=("$@")
else
  packages=()
  for dir in "$DOTFILES"/*/; do packages+=("$(basename "$dir")"); done
fi

link() {
  local src="$1" dest="$2"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok       $dest"
    return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    local backup="$dest.bak-$(date +%Y%m%d-%H%M%S)"
    mv "$dest" "$backup"
    echo "backup   $dest -> $backup"
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo "linked   $dest -> $src"
}

for pkg in "${packages[@]}"; do
  pkg_dir="$DOTFILES/$pkg"
  [ -d "$pkg_dir" ] || { echo "no such package: $pkg" >&2; exit 1; }
  # Top-level entries are linked directly, except .config whose children are linked
  for entry in "$pkg_dir"/.[!.]* "$pkg_dir"/*; do
    [ -e "$entry" ] || continue
    name="$(basename "$entry")"
    if [ "$name" = ".config" ]; then
      for child in "$entry"/*; do
        link "$child" "$HOME/.config/$(basename "$child")"
      done
    else
      link "$entry" "$HOME/$name"
    fi
  done
done
