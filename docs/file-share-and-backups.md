# File share and backups

- srv2 shares /srv/backups with srv1 only (NFS). Export line on srv2: /srv/backups srv1(rw,sync,no_subtree_check). root_squash is on.
- srv1 mounts it at /mnt/backups. fstab line: srv2:/srv/backups /mnt/backups nfs defaults,_netdev,nofail 0 0
- Backup: /usr/local/bin/backup.sh (copy in scripts/), every night at 2am (/etc/cron.d/backup). Packs /etc and /srv/shared, keeps the newest 7, files readable by owner only.
- Logs: journalctl -t backup. A FAILED line means it didn't finish.
- Restore one file: sudo tar -xzf BACKUP_FILE -C / path/inside/backup
- srv1 logs in to srv1 and srv2 with its SSH key (~/.ssh/id_ed25519). Ansible uses this in session 3.
- Start order: srv2 first, then srv1, so the share is there when srv1 boots. If it isn't, run sudo mount -a on srv1.
