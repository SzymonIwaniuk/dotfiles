#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SYMLINKS=(
  "config/ghostty/config:.config/ghostty/config"
  "oh-my-zsh/themes/example.zsh-theme:.oh-my-zsh/custom/themes/example.zsh-theme"
  "oh-my-zsh/plugins/example/example.plugin.zsh:.oh-my-zsh/custom/plugins/example/example.plugin.zsh"
)

link_file() {
  local source="$1"
  local target="$2"

  if [ -e "$target" ] && [ ! -L "$target" ]; then
    backup="$target.backup.$(date +%Y%m%d%H%M%S)"
    mv "$target" "$backup"
  fi

  ln -sf "$source" "$target"
}

for file in "$DOTFILES_DIR"/.*; do
  [[ "$(basename "$file")" =~ ^\.(git|gitignore)$ ]] && continue
  [ -f "$file" ] && link_file "$file" "$HOME/$(basename "$file")"
done

for entry in "${SYMLINKS[@]}"; do
  src="$DOTFILES_DIR/${entry%%:*}"
  dest="$HOME/${entry##*:}"
  mkdir -p "$(dirname "$dest")"
  link_file "$src" "$dest"
done

