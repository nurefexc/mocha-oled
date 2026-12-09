# mocha-oled

An [OpenCode](https://opencode.ai) CLI theme that puts the Catppuccin Mocha
palette on a pitch-black OLED background.

The theme is **dark-only on purpose**. Every surface is anchored on `#000000`,
so it stays comfortable on OLED panels and keeps the focus on text.

## Palette

| Role | Colour |
| --- | --- |
| Background | `#000000` |
| Text | `#cdd6f4` |
| Muted | `#6c7086` |
| Raised surface | `#1e1e2e` |
| Border | `#313244` |
| Focus accent | `#00ff9d` |
| Blue | `#89b4fa` |
| Mauve | `#cba6f7` |
| Rose | `#f38ba8` |
| Peach | `#fab387` |
| Yellow | `#f9e2af` |
| Green | `#a6e3a1` |
| Teal | `#94e2d5` |
| Sky | `#89dceb` |

Syntax highlighting, diffs, Markdown and the whole semantic token tree are
built from those hues. There is no light variant: if OpenCode is asked for a
light theme, it uses this one.

## Install

```sh
git clone https://github.com/nurefexc/mocha-oled.git ~/Projects/mocha-oled
~/Projects/mocha-oled/install.sh
```

The installer symlinks `mocha-oled.json` into
`${XDG_CONFIG_HOME:-$HOME/.config}/opencode/themes/`, so a later `git pull`
updates the active theme. Use `./install.sh --copy` if you prefer a real copy,
or copy `mocha-oled.json` there by hand.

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

You can also pick it from `Ctrl+P` → **Open settings** → **Theme**, or run
`/themes` in the TUI. Restart OpenCode once after adding the file; the theme
is discovered at startup.

## Uninstall

```sh
~/Projects/mocha-oled/install.sh --uninstall
```

This removes the installed theme file (or symlink) from
`${XDG_CONFIG_HOME:-$HOME/.config}/opencode/themes/`, but only if it really
belongs to this checkout. The script leaves `cli.json` untouched, so switch to
another theme there if you no longer want `mocha-oled` selected.

`./install.sh` also accepts `--dry-run` to show what it would do, and `--copy`
to install a real file instead of a symlink.

## License

[MIT](LICENSE) © 2026 nurefexc

Palette inspired by [Catppuccin](https://github.com/catppuccin/catppuccin)
(MIT).
