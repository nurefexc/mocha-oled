# mocha-oled

An [OpenCode](https://opencode.ai) CLI theme that puts the Catppuccin Mocha
palette on a pitch-black OLED background, with a nod to the author's
xmonad/xmobar desktop.

The theme is **dark-only on purpose**. Every surface is anchored on `#000000`,
so it stays comfortable on OLED panels and blends into the same Alacritty,
zsh and xmobar colours used on the rest of the desktop.

## Palette

| Role | Colour | Where it comes from |
| --- | --- | --- |
| Background | `#000000` | Alacritty, xmobar |
| Text | `#cdd6f4` | Alacritty, zsh, xmobar |
| Muted | `#6c7086` | zsh `dim`, Catppuccin overlay0 |
| Raised surface | `#1e1e2e` | Catppuccin Mocha base |
| Border | `#313244` | fzf border, Catppuccin surface0 |
| Focus accent | `#00ff9d` | xmonad active workspace |
| Blue | `#89b4fa` | zsh, Alacritty selection |
| Mauve | `#cba6f7` | zsh prompt |
| Rose | `#f38ba8` | zsh prompt, xmobar clock |
| Peach | `#fab387` | zsh prompt, xmobar memory |
| Yellow | `#f9e2af` | zsh prompt, xmobar warning |
| Green | `#a6e3a1` | zsh prompt, xmobar OK |
| Teal | `#94e2d5` | zsh prompt, xmobar disk |
| Sky | `#89dceb` | zsh prompt, xmobar bluetooth |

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

## Palette source

The colours are shared with the author's dotfiles:

- `zsh/lib/15-theme.zsh` — the Catppuccin Mocha palette used by the prompt
- `xmobar/.config/xmobar/xmobarrc` — status bar colours
- `xmonad/.config/xmonad/xmonad.hs` — focus border and `#00ff9d` accent
- `alacritty/.config/alacritty/alacritty.toml` — terminal background and text

Palette inspired by [Catppuccin](https://github.com/catppuccin/catppuccin)
(MIT).

## License

[MIT](LICENSE) © 2026 nurefexc
