#!/bin/bash
# warns in the system log when a disk is fuller than the limit (80% unless you give a number)
LIMIT=${1:-80}
df -P -x tmpfs -x devtmpfs -x squashfs -x efivarfs | awk 'NR>1 {gsub("%","",$5); print $5, $6}' | while read used mount; do
  if [ "$used" -ge "$LIMIT" ]; then
    logger -t disk-check "WARNING: $mount is ${used}% full"
  fi
done
