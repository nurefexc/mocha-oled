#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
STATUS=0

run_installer() {
  local name=$1 script=$2
  if [[ ! -x $script ]]; then
    printf 'skip  %s (missing %s)\n' "$name" "$script" >&2
    STATUS=1
    return
  fi
  if "$script" "$@"; then
    :
  else
    STATUS=1
  fi
}

run_installer opencode "$SCRIPT_DIR/install.sh" "$@"
for tool in bat alacritty dunst mpv nvim yazi; do
  run_installer "$tool" "$SCRIPT_DIR/$tool/install.sh" "$@"
done

exit "$STATUS"
