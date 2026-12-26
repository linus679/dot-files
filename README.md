# dot-files

Run `./install.sh` to symlink everything into place. Existing non-symlink targets are moved to `*.bak`.

| Source | Target |
|---|---|
| `.zshrc`, `.bashrc`, `.bash_profile` | `~/` |
| `.gitconfig`, `.tmux.conf`, `.dir_colors` | `~/` |
| `alacritty/` | `~/.config/alacritty/` |
| `ghostty/` | `~/.config/ghostty/` |
| `sway/`, `waybar/`, `mako/`, `fuzzel/` | `~/.config/<name>/` |
| `gtk-3.0/gtk.css` | `~/.config/gtk-3.0/gtk.css` (thinner Sticky note title bar) |

## Alacritty theme

`alacritty/alacritty.toml` imports one file from `alacritty/themes/`. Edit the `import` line to switch between `adwaita-light`, `adwaita-dark`, and `nord`.

## Sway

Wayland tiling session with Waybar, fuzzel (launcher) and mako (notifications), all in Adwaita light. Packages:

```
sudo pacman -S --needed sway swaybg swaylock swayidle waybar fuzzel mako grim slurp wl-clipboard brightnessctl playerctl xorg-xwayland xdg-desktop-portal-wlr
```

Pick "Sway" in the session menu at the login screen. `Super` is the modifier: `Super+Return` terminal, `Super+d` launcher, `Super+Shift+e` session menu, `Super+Shift+c` reload.
