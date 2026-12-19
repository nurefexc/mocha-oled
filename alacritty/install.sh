#!/usr/bin/env bash
set -euo pipefail

THEME_NAME="mocha-oled"
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SOURCE="$SCRIPT_DIR/$THEME_NAME.toml"
CONFIG_DIR=${XDG_CONFIG_HOME:-$HOME/.config}
TARGET_DIR="$CONFIG_DIR/alacritty"
TARGET="$TARGET_DIR/$THEME_NAME.toml"

usage() {
  cat <<'USAGE'
Usage: ./alacritty/install.sh [--copy] [--dry-run] [--uninstall]

Install the mocha-oled Alacritty theme.

Options:
  --copy       Copy the theme instead of symlinking it
  --dry-run    Show what would happen without changing anything
  --uninstall  Remove the installed theme
  -h, --help   Show this help
USAGE
}

MODE="link"; DRY_RUN=0; UNINSTALL=0
while [ $# -gt 0 ]; do
  case "$1" in
    --copy) MODE="copy" ;; --dry-run) DRY_RUN=1 ;; --uninstall) UNINSTALL=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage >&2; exit 1 ;;
  esac
  shift
done
run() { if [ "$DRY_RUN" -eq 1 ]; then printf '[dry-run]'; printf ' %q' "$@"; printf '\n'; else "$@"; fi; }

if [ "$UNINSTALL" -eq 1 ]; then
  if [ -L "$TARGET" ] || [ -e "$TARGET" ]; then run rm -f -- "$TARGET"; echo "Removed $TARGET"; else echo "Nothing to uninstall at $TARGET"; fi
  exit 0
fi
[ -f "$SOURCE" ] || { echo "Theme not found: $SOURCE" >&2; exit 1; }
run mkdir -p -- "$TARGET_DIR"
if [ "$MODE" = "link" ]; then run ln -sfn -- "$SOURCE" "$TARGET"; else run cp -f -- "$SOURCE" "$TARGET"; fi
echo "Installed $THEME_NAME Alacritty theme to $TARGET"
