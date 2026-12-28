# Shortcuts

`Super` is the main modifier. From `~/.config/sway/config` and `~/.tmux.conf`.

## Apps

| Keys | Action |
|---|---|
| `Super+Return` | Terminal (Ghostty) |
| `Super+D` | Launcher (fuzzel) |
| `Super+N` | Show or hide this list |
| `Super+Shift+N` | Show or hide notes |
| `Super+Alt+W` | Firefox |
| `Super+Alt+F` | Files (Thunar) |
| `Ctrl+Shift+Esc` | Task manager |

## Session

| Keys | Action |
|---|---|
| `Super+Shift+T` | Toggle light/dark theme |
| `Super+Shift+C` | Reload Sway |
| `Ctrl+Alt+L` | Lock screen |
| `Super+Shift+E` | Session menu, then: |
| | `L` lock, `E` exit, `S` suspend, `R` reboot, `P` power off, `Esc` cancel |

The session menu acts at once, with no confirmation.

## Windows

Arrow keys work in place of `H` `J` `K` `L` (left, down, up, right).

| Keys | Action |
|---|---|
| `Super+Q` | Close window |
| `Super+H/J/K/L` | Move focus |
| `Super+Shift+H/J/K/L` | Move window |
| `Alt+Tab` / `Alt+Shift+Tab` | Next / previous window |
| `Super+F` | Fullscreen |
| `Super+Shift+Space` | Float or tile window |
| `Super+Space` | Switch focus between floating and tiled |
| `Super+A` | Focus parent container |
| `Super+R` | Resize mode: `H/J/K/L` to resize, `Esc` or `Return` to finish |
| `Super` + left drag | Move window |
| `Super` + right drag | Resize window |

## Layout

| Keys | Action |
|---|---|
| `Super+B` | Next window opens beside |
| `Super+V` | Next window opens below |
| `Super+E` | Toggle split direction |
| `Super+S` | Stacked |
| `Super+W` | Tabbed |

## Workspaces

| Keys | Action |
|---|---|
| `Super+1` to `Super+0` | Go to workspace 1 to 10 |
| `Super+Shift+1` to `Super+Shift+0` | Move window to workspace 1 to 10 |
| `Super+Tab` | Last used workspace |
| `Super+Ctrl+Left/Right` | Previous / next workspace |
| `Super+Shift+-` | Send window to the scratchpad |
| `Super+-` | Show or hide the scratchpad |

## Screenshots

| Keys | Action |
|---|---|
| `Super+Shift+S` | Select a region, copy it |
| `Super+Ctrl+S` | Select a region, save it |
| `Super+Shift+P` | Save the whole desktop |

Saved to `~/Pictures/Screenshots`.

## Media keys

Volume up, down and mute; play/pause, next, previous; screen and keyboard
brightness. They also work on the lock screen.

## Fuzzel commands

Open with `Super+D`, then type:

- `power`: Lock, Log Out, Sleep, Restart, Shut Down
- `swap`: Swap Mouse Buttons (run again to swap back)

## tmux

Press `Ctrl+A`, release, then the key.

| Keys | Action |
|---|---|
| `Ctrl+A` `\|` | Split side by side |
| `Ctrl+A` `-` | Split top and bottom |
| `Ctrl+A` `C` | New window |
| `Ctrl+A` `R` | Reload tmux config |
| `Alt+Arrows` | Switch pane (no prefix) |
| `Alt+1` to `Alt+9` | Go to window 1 to 9 (no prefix) |
