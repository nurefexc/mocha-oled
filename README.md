# mocha-oled

Catppuccin Mocha palette on a pitch-black OLED background.

This repository contains theme variants for different tools:

- `opencode/mocha-oled.json` - [OpenCode](https://opencode.ai) theme
- `bat/mocha-oled.tmTheme` - [bat](https://github.com/sharkdp/bat) syntax theme
- `alacritty/mocha-oled.toml` - [Alacritty](https://alacritty.org) terminal colours
- `dunst/mocha-oled.conf` - [Dunst](https://dunst-project.org) notification colours
- `mpv/mocha-oled.conf` - [mpv](https://mpv.io) OSD/subtitle colours
- `nvim/mocha-oled.lua` - [Neovim](https://neovim.io) Catppuccin Mocha override module
- `yazi/theme.toml` - [Yazi](https://yazi-rs.github.io) file manager theme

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

## Alacritty

Import the theme file from `alacritty/alacritty.toml`:

```toml
[general]
import = ["~/Projects/mocha-oled/alacritty/mocha-oled.toml"]
```

## Dunst

Symlink the colour drop-in into the Dunst config directory:

```sh
mkdir -p ~/.config/dunst/dunstrc.d
ln -sfn ~/Projects/mocha-oled/dunst/mocha-oled.conf ~/.config/dunst/dunstrc.d/50-mocha-oled.conf
```

Keep behaviour and rules in `~/.config/dunst/dunstrc`.

## mpv

Include the theme file from `mpv/mpv.conf`:

```conf
include=~/Projects/mocha-oled/mpv/mocha-oled.conf
```

## Neovim

Symlink the module into the Neovim config and require it from your
Catppuccin setup:

```sh
mkdir -p ~/.config/nvim/lua/theme
ln -sfn ~/Projects/mocha-oled/nvim/mocha-oled.lua ~/.config/nvim/lua/theme/mocha_oled.lua
```

## Yazi

Symlink the theme file into the Yazi config directory:

```sh
mkdir -p ~/.config/yazi
ln -sfn ~/Projects/mocha-oled/yazi/theme.toml ~/.config/yazi/theme.toml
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
