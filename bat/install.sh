#!/usr/bin/env bash
set -euo pipefail

THEME_NAME="mocha-oled"
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SOURCE_THEME="$SCRIPT_DIR/$THEME_NAME.tmTheme"
BAT_CONFIG_DIR=$(bat --config-dir 2>/dev/null || echo "${XDG_CONFIG_HOME:-$HOME/.config}/bat")
TARGET_DIR="$BAT_CONFIG_DIR/themes"
TARGET_THEME="$TARGET_DIR/$THEME_NAME.tmTheme"

usage() {
  cat <<'USAGE'
Usage: ./bat/install.sh [--copy] [--dry-run] [--uninstall]

Install the mocha-oled bat theme.

Options:
  --copy       Copy the theme instead of symlinking it
  --dry-run    Show what would happen without changing anything
  --uninstall  Remove the installed theme
  -h, --help   Show this help
USAGE
}

MODE="link"
DRY_RUN=0
UNINSTALL=0

while [ $# -gt 0 ]; do
  case "$1" in
    --copy) MODE="copy" ;;
    --dry-run) DRY_RUN=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage >&2; exit 1 ;;
  esac
  shift
done

run() {
  if [ "$DRY_RUN" -eq 1 ]; then
    printf '[dry-run]'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

if [ "$UNINSTALL" -eq 1 ]; then
  if [ -e "$TARGET_THEME" ] || [ -L "$TARGET_THEME" ]; then
    run rm -f -- "$TARGET_THEME"
    run bat cache --build
    echo "Removed $TARGET_THEME"
  else
    echo "Nothing to uninstall at $TARGET_THEME"
  fi
  exit 0
fi

[ -f "$SOURCE_THEME" ] || { echo "Theme not found: $SOURCE_THEME" >&2; exit 1; }

run mkdir -p -- "$TARGET_DIR"

if [ "$MODE" = "link" ]; then
  run ln -sfn -- "$SOURCE_THEME" "$TARGET_THEME"
else
  run cp -f -- "$SOURCE_THEME" "$TARGET_THEME"
fi

run bat cache --build

echo "Installed $THEME_NAME bat theme to $TARGET_THEME"
echo "Use it with: bat --theme=$THEME_NAME"
