# Homelab Ansible

This directory contains Ansible automation for managing Linux servers in the homelab.

## Structure

```text
ansible/
├── ansible.cfg
├── inventories/
│   └── homelab/
│       └── hosts.yml
├── group_vars/
├── host_vars/
├── playbooks/
└── roles/
```

## Requirements

The Ansible control node requires:

* Ansible
* Git
* SSH access to managed hosts
* Python on managed hosts
* an Ansible user with `sudo` permissions

## Basic commands

Run commands from the Ansible directory:

```bash
cd ~/homelab/ansible
```

Display the inventory:

```bash
ansible-inventory --graph
```

Test connectivity:

```bash
ansible all -m ping
```

Validate a playbook:

```bash
ansible-playbook playbooks/update-linux.yml --syntax-check
```

Preview changes:

```bash
ansible-playbook playbooks/update-linux.yml --check --diff
```

Run the playbook:

```bash
ansible-playbook playbooks/update-linux.yml
```

Target only one host:

```bash
ansible-playbook playbooks/update-linux.yml --limit docker01
```

Run a limited trial with `--limit docker01,oracle01 --check` before running the same pair without `--check`. Check mode reports predicted changes and the current reboot status.

Updates run one host at a time. Review failures in the final recap. No host reboots automatically. The RedHat baseline installs `dnf-plugins-core` for reboot checks. An unavailable check reports unknown.

Dependency removal is opt-in. Preview cleanup separately, then omit `--check` after reviewing the removals.

```bash
ansible-playbook playbooks/update-linux.yml --tags cleanup --check --diff
```

## Security

Do not commit:

* SSH private keys
* passwords
* API tokens
* Ansible Vault password files
* unencrypted secret variables

Encrypted Ansible Vault files may be stored in Git, but the vault password must be stored separately.
