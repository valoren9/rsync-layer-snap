#!/usr/bin/env sh
set -eu
DEST="${BACKUP_DEST:-/var/backups/layers}"
while IFS= read -r src; do
  [ -z "$src" ] && continue
  rsync -a "$src" "$DEST/" >/dev/null 2>&1
  printf '{"src":"%s","status":"ok"}\n' "$src"
done