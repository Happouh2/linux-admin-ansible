# Running the servers with Ansible

- Control machine: srv1. Everything lives in ~/linux-admin-ansible/ansible. Ansible logs in to srv1 and srv2 as ubuntu with srv1's SSH key.
- Set up or fix every server: cd ~/linux-admin-ansible/ansible, then ansible-playbook site.yml. Safe to run any time: a clean server reports changed=0.
- Check for drift without changing anything: ansible-playbook site.yml --check --diff
- Add or remove a person on the ops team: edit ops_users in group_vars/all.yml, put their .pub key in roles/users/files/, then run the playbook.
- Roles: users (ops team, accounts, keys, /srv/shared, the sudo rule), ssh_hardening (key-only SSH, warning sign, security tools), node_exporter (health numbers on port 9100).
- Security score: docs/lynis.md. Private lab keys stay in ~/lab-keys on srv1 and never go in the project folder.
