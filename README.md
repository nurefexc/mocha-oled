# mocha-oled

Catppuccin Mocha palette on a pitch-black OLED background.

This repository contains theme variants for different tools:

- `opencode/mocha-oled.json` - [OpenCode](https://opencode.ai) theme
- `bat/mocha-oled.tmTheme` - [bat](https://github.com/sharkdp/bat) syntax theme

The themes are dark-only on purpose. Surfaces are anchored on `#000000`, so they
stay comfortable on OLED panels and match black terminal setups.

## Palette

| Role | Color |
| --- | --- |
| Background | `#000000` |
| Text | `#cdd6f4` |
| Muted | `#6c7086` |
| Raised surface | `#1e1e2e` |
| Border / selection | `#313244` |
| Focus accent | `#00ff9d` |
| Blue | `#89b4fa` |
| Mauve | `#cba6f7` |
| Rose | `#f38ba8` |
| Peach | `#fab387` |
| Yellow | `#f9e2af` |
| Green | `#a6e3a1` |
| Teal | `#94e2d5` |
| Sky | `#89dceb` |

## OpenCode

Install:

```sh
git clone https://github.com/nurefexc/mocha-oled.git ~/Projects/mocha-oled
~/Projects/mocha-oled/install.sh
```

The installer symlinks `opencode/mocha-oled.json` into
`${XDG_CONFIG_HOME:-$HOME/.config}/opencode/themes/`. Use `./install.sh --copy`
for a real copy.

Then select it in `~/.config/opencode/cli.json`:

```json
{
  "$schema": "https://opencode.ai/v2/cli.json",
  "theme": {
    "name": "mocha-oled",
    "mode": "dark"
  }
}
```

You can also pick it from `Ctrl+P` -> **Open settings** -> **Theme**, or run
`/themes` in the TUI.

## bat

Install:

```sh
~/Projects/mocha-oled/bat/install.sh
```

The installer symlinks `bat/mocha-oled.tmTheme` into
`$(bat --config-dir)/themes/` and rebuilds bat's cache.

Set it in `~/.config/bat/config`:

```conf
--theme="mocha-oled"
```

## Uninstall

```sh
~/Projects/mocha-oled/install.sh --uninstall      # OpenCode
~/Projects/mocha-oled/bat/install.sh --uninstall  # bat
```

## License

[MIT](LICENSE) (c) 2026 nurefexc

Palette inspired by [Catppuccin](https://github.com/catppuccin/catppuccin)
(MIT).
