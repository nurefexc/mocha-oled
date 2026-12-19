#!/usr/bin/env bash
# install.sh - install the mocha-oled theme for the OpenCode CLI.
#
# The theme stays in this checkout. By default a symlink is created in the
# OpenCode themes directory, so a `git pull` updates the active theme.

set -euo pipefail

PROJECT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SOURCE=$PROJECT_DIR/opencode/mocha-oled.json
CONFIG_DIR=${XDG_CONFIG_HOME:-$HOME/.config}
THEME_DIR=$CONFIG_DIR/opencode/themes
TARGET=$THEME_DIR/mocha-oled.json
ACTION=install
MODE=link
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Install the mocha-oled theme for OpenCode.

Options:
  -n, --dry-run    Show what would be done, change nothing.
      --copy       Copy the theme instead of symlinking it.
  -u, --uninstall  Remove the installed theme file.
  -h, --help       Show this help.
EOF
}

while (( $# )); do
  case $1 in
    -n|--dry-run) DRY_RUN=1 ;;
    --copy)       MODE=copy ;;
    -u|--uninstall) ACTION=uninstall ;;
    -h|--help)    usage; exit 0 ;;
    *)            printf 'Unknown option: %s\n\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

if [[ ! -f $SOURCE ]]; then
  printf 'Error: theme file not found: %s\n' "$SOURCE" >&2
  exit 1
fi

if [[ $ACTION == uninstall ]]; then
  if (( DRY_RUN )); then
    if [[ -L $TARGET || -e $TARGET ]]; then
      printf 'would remove %s\n' "$TARGET"
    else
      printf 'nothing to remove: %s\n' "$TARGET"
    fi
    exit 0
  fi

  if [[ -L $TARGET ]]; then
    current=$(readlink -f -- "$TARGET")
    if [[ $current == $(readlink -f -- "$SOURCE") ]]; then
      rm -f -- "$TARGET"
      printf 'removed  %s\n' "$TARGET"
    else
      printf 'Warning: %s points to %s, not this checkout; leaving it untouched.\n' \
        "$TARGET" "$current" >&2
      exit 1
    fi
  elif [[ -e $TARGET ]]; then
    if cmp -s -- "$SOURCE" "$TARGET"; then
      rm -f -- "$TARGET"
      printf 'removed  %s\n' "$TARGET"
    else
      printf 'Warning: %s is not this theme; leaving it untouched.\n' "$TARGET" >&2
      exit 1
    fi
  else
    printf 'already removed: %s\n' "$TARGET"
  fi
  exit 0
fi

if (( DRY_RUN )); then
  if [[ $MODE == copy ]]; then
    printf 'would copy %s to %s\n' "$SOURCE" "$TARGET"
  else
    printf 'would link %s -> %s\n' "$TARGET" "$SOURCE"
  fi
  exit 0
fi

mkdir -p -- "$THEME_DIR"

if [[ $MODE == copy ]]; then
  if [[ -L $TARGET ]]; then
    rm -f -- "$TARGET"
  elif [[ -f $TARGET ]] && cmp -s -- "$SOURCE" "$TARGET"; then
    printf 'ok       %s (already up to date)\n' "$TARGET"
    exit 0
  fi
  cp -- "$SOURCE" "$TARGET"
  printf 'copied   %s -> %s\n' "$SOURCE" "$TARGET"
  exit 0
fi

if [[ -L $TARGET ]]; then
  if [[ $(readlink -f -- "$TARGET") == $(readlink -f -- "$SOURCE") ]]; then
    printf 'ok       %s\n' "$TARGET"
    exit 0
  fi
  rm -f -- "$TARGET"
elif [[ -e $TARGET ]]; then
  if cmp -s -- "$SOURCE" "$TARGET"; then
    printf 'ok       %s (already installed)\n' "$TARGET"
    exit 0
  fi
  printf 'Warning: %s exists and is not a symlink; leaving it untouched.\n' "$TARGET" >&2
  printf 'Run ./install.sh --copy to replace it.\n' >&2
  exit 1
fi

ln -s -- "$SOURCE" "$TARGET"
printf 'linked   %s -> %s\n' "$TARGET" "$SOURCE"
