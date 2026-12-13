# Architecture

```mermaid
flowchart LR
  PC["Windows PC: Multipass"] --> S1
  subgraph S1["srv1: control machine"]
    A["Ansible: site.yml and 3 roles"]
  end
  A -- "SSH key" --> T1["srv1 itself"]
  A -- "SSH key" --> S2["srv2"]
  T1 -- "nightly backup over NFS" --> S2
```

srv1 runs Ansible and sets up both servers over SSH with its ed25519 key. srv2 shares /srv/backups over NFS, and srv1 backs up /etc and /srv/shared to it every night.
