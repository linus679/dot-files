#!/usr/bin/env bash
# Symlink dotfiles to home directory

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Each entry: "<source-relative-to-repo>|<target-absolute-path>"
links=(
  ".zshrc|$HOME/.zshrc"
  ".gitconfig|$HOME/.gitconfig"
  ".bashrc|$HOME/.bashrc"
  ".bash_profile|$HOME/.bash_profile"
  ".tmux.conf|$HOME/.tmux.conf"
  ".dir_colors|$HOME/.dir_colors"
  "notes.md|$HOME/notes.md"
  "ghostty|$HOME/.config/ghostty"
  "foot|$HOME/.config/foot"
  "sway|$HOME/.config/sway"
  "waybar|$HOME/.config/waybar"
  "mako|$HOME/.config/mako"
  "fuzzel|$HOME/.config/fuzzel"
  "applications/power-lock.desktop|$HOME/.local/share/applications/power-lock.desktop"
  "applications/power-logout.desktop|$HOME/.local/share/applications/power-logout.desktop"
  "applications/power-sleep.desktop|$HOME/.local/share/applications/power-sleep.desktop"
  "applications/power-restart.desktop|$HOME/.local/share/applications/power-restart.desktop"
  "applications/power-shutdown.desktop|$HOME/.local/share/applications/power-shutdown.desktop"
  "applications/swap-mouse.desktop|$HOME/.local/share/applications/swap-mouse.desktop"
  "cursors/NoHand|$HOME/.local/share/icons/NoHand"
)

for entry in "${links[@]}"; do
  src="${entry%%|*}"
  target="${entry#*|}"
  mkdir -p "$(dirname "$target")"
  if [[ -e "$target" && ! -L "$target" ]]; then
    echo "Backing up existing $target to $target.bak"
    mv "$target" "$target.bak"
  fi
  ln -sfn "$DOTFILES_DIR/$src" "$target"
  echo "Linked $src -> $target"
done

# fuzzel and foot will not start without these; sway/theme repoints them.
mkdir -p "$HOME/.local/state/theme"
for app in fuzzel foot; do
  link="$HOME/.local/state/theme/$app.ini"
  [[ -e "$link" ]] || ln -sfn "$HOME/.config/$app/light.ini" "$link"
done

echo "Done! Restart your shell or run: source ~/.zshrc"
