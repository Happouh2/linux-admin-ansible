# Linux admin and Ansible lab

I set up and looked after two Linux servers, users, services, disks, file sharing and backups, then automated all of it with Ansible, so I can show I can run Linux machines and keep them consistent.

Two Ubuntu 24.04 servers (srv1 and srv2) on Multipass on a Windows PC. Cost: $0.

## What I built

- People and permissions: an ops group, a setgid shared folder (2770) and a least-privilege sudo rule that lets the team restart nginx and nothing else.
- Services and logs: nginx, a custom systemd service that restarts itself after a crash, journalctl.
- Disks: a cron disk alert that logs to the journal, and an LVM volume grown live with lvextend -r.
- Two servers working together: /etc/hosts names, ed25519 SSH keys, an NFS share with root_squash, and a nightly backup script with a tested restore.
- Ansible: a control machine and three roles (users, ssh_hardening, node_exporter) that set up both servers the same way. Idempotent, validated sudo and SSH changes, check mode to catch drift.

## How to run it

From srv1, in the ansible folder:

    ansible-playbook site.yml                  # set up or fix every server
    ansible-playbook site.yml --check --diff   # show drift, change nothing

More in docs/ansible.md and docs/file-share-and-backups.md.

## Security score (Lynis)

Lynis checks hundreds of security settings and scores each server out of 100.

| Server | Before Ansible | After Ansible |
| --- | --- | --- |
| srv1 | 65 | 72 |
| srv2 | 65 | 72 |

Command: lynis audit system --quick, run on both servers at once with ansible all -b.

## Tickets I worked

Full write-ups in docs/troubleshooting.md:

1. Users can't save files to /data: the volume was full. Grew it live with LVM, no downtime.
2. Last night's backup failed: a folder owner change met NFS root_squash. Fixed the owner and kept root_squash on.
3. srv2 accepts passwords again: drift found with Ansible check mode and diff, then fixed with one playbook run.

## Screenshots

The screenshots folder has 01 to 14, in order: permissions, disk alert, LVM grown, NFS mounted, restore, backup ticket (2), Ansible ping, Lynis before, first and second playbook runs, Lynis after, drift detected and drift fixed.

## What I learned

- Give access to groups, not people, and give each team only the commands it needs.
- A backup isn't real until you've restored from it.
- Write the server down as code. A checklist that changes nothing on its second run can be run any time to check for drift.
