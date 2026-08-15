# Window Span: DP-6 + DP-4

An Omarchy bar-widget plugin that toggles the focused window across two adjacent portrait monitors: `DP-6` and `DP-4`.

The plugin anchors the window on `DP-6`, spans the combined logical display area, and leaves a 4px inset so its frame is still visible. Click it again to restore the window's previous workspace, geometry, floating state, pin state, and fullscreen state.

## Install

```bash
omarchy plugin add https://github.com/priyeshbhawsar15/omarchy-window-span.git --enable
```

Use the bar's plugin-placement prompt to choose where its span icon appears.

## Optional keyboard binding

Omarchy shell plugins do not automatically change your Hyprland keybindings. To use `SUPER + CTRL + SHIFT + F` as well as the bar icon, add this to `~/.config/hypr/bindings.lua`:

```lua
o.bind(
  "SUPER + CTRL + SHIFT + F",
  "Toggle window span DP-6 + DP-4",
  "~/.config/omarchy/plugins/priyesh.window-span-dp6-dp4/window-span-dp6-dp4-toggle.sh"
)
```

Then reload and validate Hyprland:

```bash
hyprctl reload
hyprctl configerrors
```

## Requirements

- Omarchy with the Quattro Lua configuration and the Omarchy shell plugin system.
- Hyprland 0.55 or later.
- `DP-6` immediately to the left of `DP-4`, with equal logical heights.
- `jq`, which is included with Omarchy.

## Remove

```bash
omarchy plugin remove priyesh.window-span-dp6-dp4 --yes
```

If you added the optional keybinding, remove that `o.bind(...)` block separately.

## Security

As with every Omarchy shell plugin, review the repository before installation. The widget runs its bundled script only when clicked; the script uses `hyprctl` to change the focused window's layout.
