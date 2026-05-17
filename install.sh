#!/usr/bin/env bash
#
# install.sh — symlink dotfiles into the right XDG locations.
# Idempotent: safe to re-run.
#
set -euo pipefail

DOTS="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

mkdir -p \
  "$HOME/.local/state/zsh" \
  "$HOME/.local/share/zsh" \
  "$HOME/.cache/zsh" \
  "$HOME/.local/share/applications" \
  "$XDG_CONFIG_HOME/zsh" \
  "$XDG_CONFIG_HOME/kitty" \
  "$XDG_CONFIG_HOME/git"

# Symlink helper: backs up existing non-symlink targets.
link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ]; then
    rm "$dst"
  elif [ -e "$dst" ]; then
    mv "$dst" "${dst}.pre-dotfiles.$(date +%s)"
  fi
  ln -s "$src" "$dst"
  echo "  $dst → $src"
}

echo "Installing dotfiles from $DOTS"

# zsh — the only file that MUST stay at $HOME is .zshenv (zsh hardcodes it)
link "$DOTS/zsh/zshenv"   "$HOME/.zshenv"
link "$DOTS/zsh/.zshenv"  "$XDG_CONFIG_HOME/zsh/.zshenv"
link "$DOTS/zsh/.zshrc"   "$XDG_CONFIG_HOME/zsh/.zshrc"
link "$DOTS/zsh/aliases.zsh" "$XDG_CONFIG_HOME/zsh/aliases.zsh"

# starship
link "$DOTS/starship/starship.toml" "$XDG_CONFIG_HOME/starship.toml"

# kitty
link "$DOTS/kitty/kitty.conf"    "$XDG_CONFIG_HOME/kitty/kitty.conf"
link "$DOTS/kitty/kitty.desktop" "$HOME/.local/share/applications/kitty.desktop"

# git — XDG-native: git reads $XDG_CONFIG_HOME/git/config first
link "$DOTS/git/config"      "$XDG_CONFIG_HOME/git/config"
link "$DOTS/git/config-work" "$XDG_CONFIG_HOME/git/config-work"
link "$DOTS/git/ignore"      "$XDG_CONFIG_HOME/git/ignore"

# Remove legacy ~/.gitconfig so the XDG version is the only one in play.
if [ -f "$HOME/.gitconfig" ] && [ ! -L "$HOME/.gitconfig" ]; then
  mv "$HOME/.gitconfig" "$HOME/.gitconfig.pre-dotfiles.$(date +%s)"
  echo "  moved legacy ~/.gitconfig out of the way"
fi
if [ -f "$HOME/.gitconfig-work" ] && [ ! -L "$HOME/.gitconfig-work" ]; then
  mv "$HOME/.gitconfig-work" "$HOME/.gitconfig-work.pre-dotfiles.$(date +%s)"
fi

echo
echo "Done. Open a new shell (or run: exec zsh) to pick up changes."
