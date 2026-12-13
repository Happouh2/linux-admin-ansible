# Lynis hardening score

Lynis checks hundreds of security settings and scores each server out of 100.

| Server | Before Ansible | After Ansible |
| --- | --- | --- |
| srv1 | 65 | 72 |
| srv2 | 65 | 72 |

Command: lynis audit system --quick, run on both servers at once with ansible all -b.
