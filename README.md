# dot-files

Run `./install.sh` to symlink everything into place. Existing non-symlink targets are moved to `*.bak`.

| Source | Target |
|---|---|
| `.zshrc`, `.bashrc`, `.bash_profile` | `~/` |
| `.gitconfig`, `.tmux.conf`, `.dir_colors` | `~/` |
| `ghostty/`, `foot/` | `~/.config/<name>/` |
| `sway/`, `waybar/`, `mako/`, `fuzzel/` | `~/.config/<name>/` |

## Sway

Wayland tiling session with Waybar, fuzzel (launcher) and mako (notifications), all in Adwaita light. Packages:

```
sudo pacman -S --needed sway swaybg swaylock swayidle waybar fuzzel mako foot grim slurp wl-clipboard brightnessctl playerctl xorg-xwayland xdg-desktop-portal-wlr
```

`foot` is the fallback terminal in case Ghostty breaks. `foot/foot.ini` gives it the same Adwaita colours and font as Ghostty; it is not bound to a key.

Pick "Sway" in the session menu at the login screen. `Super` is the modifier: `Super+Return` terminal, `Super+d` launcher, `Super+Shift+e` session menu, `Super+Shift+c` reload.
