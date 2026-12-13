# Troubleshooting log

## Ticket: users can't save files to /data

- Symptom: saves to /data failed.
- What I checked: df -h /data showed it over 90% full, and my disk-check alert had logged a warning (journalctl -t disk-check).
- Cause: the logical volume (600M) was too small for the data on it.
- Fix: added a second disk to the datavg pool (pvcreate, vgextend), then grew the volume and its filesystem in one step (lvextend -r -L +800M).
- Result: /data went from about 570M to about 1.3G, usage dropped to about 40%, and the alert cleared.
- Downtime: none. Nobody unmounted /data.

## Ticket: last night's backup failed

- Symptom: the backup log (journalctl -t backup) showed FAILED, and tar said Permission denied writing to /mnt/backups/srv1.
- What I checked: df showed the NFS share was mounted, so srv2 was up. A test write with sudo also failed. ls -ln showed the srv1 backup folder owned by root (0 0). On srv2, exportfs -v showed root_squash.
- Cause: someone changed the folder's owner to root on srv2. NFS root_squash turns root on srv1 into nobody, and nobody can't write in a root-owned folder.
- Fix: on srv2, chown nobody:nogroup /srv/backups/srv1. Reran the backup and checked the log.
- Result: backup written, log clean. I kept root_squash on instead of switching it off.

## Ticket: srv2 accepts password logins again

- Symptom: a security scan flagged srv2 for accepting password logins. sshd -T on srv2 showed passwordauthentication yes.
- What I checked: ran the Ansible playbook in check mode (ansible-playbook site.yml --check --diff --limit srv2). The diff showed PasswordAuthentication changed from no to yes in the SSH settings file, and carlos was missing from the ops group.
- Cause: drift. A teammate turned passwords on by hand while debugging and removed carlos from ops by mistake.
- Fix: confirmed with the teammate, then reran the playbook on srv2. It put both back and restarted SSH after checking the settings with sshd -t.
- Result: a second check-mode run showed changed=0. sshd -T showed passwordauthentication no, and carlos was back in ops.
- Prevention: run the playbook in check mode regularly, and if a hand change is really needed, add it to the playbook so it becomes the new normal.
