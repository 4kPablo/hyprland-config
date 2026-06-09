# AGENTS.md — Hyprland Configuration

## Config format
- **Lua-based** via `hyprland.lua` which `require()`s modules in order: `monitors`, `input`, `bindings`, `looknfeel`, `autostart`.
- Omarchy framework provides `o` (high-level API: `o.bind`, `o.window`, `o.launch_on_start`) and `hl` (low-level Hyprland API: `hl.config`, `hl.monitor`, `hl.unbind`, `hl.dispatch`, `hl.env`, `hl.gesture`).
- **Never edit `~/.local/share/omarchy/`** — it is read-only, managed by `omarchy update`. Read it freely for reference (defaults, command sources).
- Pure `.conf` files still used for: `hypridle.conf`, `hyprlock.conf`, `hyprsunset.conf`, `xdph.conf`.

## Lua LSP
- `.luarc.json` declares `hl` and `o` as globals and points to `/usr/share/hypr/stubs`.

## Validation
- Hyprland auto-reloads on config save. After any change, run `hyprctl reload && hyprctl configerrors`.

## Monitors
- HDMI-A-1: bottom (1920x1080@74.97, pos 0x1080)
- DP-2: top (1920x1080@60, pos 0x0)
- Workspaces 1-2 on HDMI-A-1, workspace 3 on DP-2.

## Keybindings
- App bindings use `{ omarchy = "terminal" }` convention (dispatches to `omarchy-*` helpers).
- Web app bindings use `{ webapp = "<url>" }`.
- If re-binding an existing key, `hl.unbind()` first.

## Omarchy CLI shortcuts
```bash
omarchy commands              # list all commands
omarchy debug --no-sudo --print  # debug info (no interactive prompts)
omarchy refresh <app>         # reset config to defaults
omarchy restart <app>         # restart service
omarchy toggle <feature>      # toggle nightlight, waybar, etc.
omarchy theme set <name>      # apply theme (use display name)
```
