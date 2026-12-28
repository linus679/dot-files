# dot-files

Run `./install.sh` to symlink everything into place. Existing non-symlink targets are moved to `*.bak`.

| Source | Target |
|---|---|
| `.zshrc`, `.bashrc`, `.bash_profile` | `~/` |
| `.gitconfig`, `.tmux.conf`, `.dir_colors` | `~/` |
| `ghostty/`, `foot/` | `~/.config/<name>/` |
| `sway/`, `waybar/`, `mako/`, `fuzzel/` | `~/.config/<name>/` |
| `applications/*.desktop` (fuzzel entries) | `~/.local/share/applications/` |

## Sway

Wayland tiling session with Waybar, fuzzel (launcher) and mako (notifications), all in Adwaita, light or dark. Packages:

```
sudo pacman -S --needed sway swaybg awww variety swaylock swayidle waybar fuzzel mako foot grim slurp wl-clipboard brightnessctl playerctl xorg-xwayland xdg-desktop-portal-wlr
```

`foot` is the fallback terminal in case Ghostty breaks. `foot/foot.ini` gives it the same Adwaita colours and font as Ghostty; it is not bound to a key.

Pick "Sway" in the session menu at the login screen. `Super` is the modifier: `Super+Return` terminal, `Super+d` launcher, `Super+Shift+e` session menu, `Super+Shift+c` reload, `Super+Shift+t` light/dark toggle (`sway/theme`), `Super+n` list of all shortcuts (`sway/shortcuts.md`), `Super+Shift+n` private notes (`~/notes.md`).

Icons are [Nordzy](https://github.com/alvatip/Nordzy-icon), installed separately: run its `./install.sh -t default` for the light and dark variants.

The launcher also lists Lock, Log Out, Sleep, Restart and Shut Down (`applications/power-*.desktop`); typing `power` shows all five. Restart and Shut Down ask for confirmation first (`fuzzel/confirm`); the others run immediately.

"Swap Mouse Buttons" in the launcher swaps left and right click, or swaps them back (`sway/swap-mouse`). The choice is kept across logins.
