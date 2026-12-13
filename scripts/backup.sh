#!/bin/bash
# backs up /etc and the team folder to srv2's share and keeps the newest 7
set -euo pipefail
trap 'logger -t backup "FAILED: backup did not finish, check the share"' ERR
DEST=/mnt/backups/$(hostname)
STAMP=$(date +%Y-%m-%d_%H%M)
if ! mountpoint -q /mnt/backups; then
  logger -t backup "FAILED: /mnt/backups is not mounted, is srv2 on?"
  exit 1
fi
mkdir -p "$DEST"
umask 077
tar -czf "$DEST/backup_$STAMP.tar.gz" /etc /srv/shared
ls -1t "$DEST"/backup_*.tar.gz | tail -n +8 | xargs -r rm --
logger -t backup "backup_$STAMP.tar.gz written to $DEST"
