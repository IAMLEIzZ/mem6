#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0

if [ "${1:-}" = "--dry-run" ] || [ "${1:-}" = "-n" ]; then
  DRY_RUN=1
fi

link_item() {
  local src="$DOTFILES_DIR/$1"
  local dest="$2"

  if [ ! -e "$src" ]; then
    echo "[warn] missing source: $src" >&2
    return 1
  fi

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "[skip] $dest"
    return 0
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    # Keep relative path under backup dir to avoid name collisions
    local rel="${dest#"$HOME"/}"
    local backup_target="$BACKUP_DIR/$rel"
    echo "[backup] $dest -> $backup_target"
    if [ "$DRY_RUN" -eq 0 ]; then
      mkdir -p "$(dirname "$backup_target")"
      mv "$dest" "$backup_target"
    fi
  fi

  echo "[link] $dest -> $src"
  if [ "$DRY_RUN" -eq 0 ]; then
    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
  fi
}

# ~/.config/*
link_item "config/nvim"      "$HOME/.config/nvim"
link_item "config/kitty"     "$HOME/.config/kitty"
link_item "config/karabiner" "$HOME/.config/karabiner"
link_item "config/hunk"      "$HOME/.config/hunk"

# ~/*
link_item "zsh/.zshrc"                "$HOME/.zshrc"
link_item "zsh/.zprofile"             "$HOME/.zprofile"
link_item "zsh/.zshenv"               "$HOME/.zshenv"
link_item "zsh/.p10k.zsh"             "$HOME/.p10k.zsh"
link_item "aerospace/.aerospace.toml" "$HOME/.aerospace.toml"
