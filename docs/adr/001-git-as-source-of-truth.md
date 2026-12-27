# 001 — Git as source of truth

Accepted on 2026-12-27.

## Context

A Compose bind mount points at a host directory. A Git update alone cannot populate that directory. Editing live files independently caused the UniFi description in Homepage to differ from Git.

## Decision

Keep Compose definitions, managed application configuration and Ansible code in the homelab repository. Review changes through PRs. Use an approved master revision with successful validation. Treat playbook changes as privileged code.

Keep encrypted variables in Ansible Vault and the unlock credential in Bitwarden outside Git. Exclude plaintext secrets, local backups and application data. Manage persistent data recovery separately.

## Consequences

After handover, Ansible restores declared files on the next run. Preserve unmanaged host files. For Homepage only bookmarks, services, settings and widgets YAML are managed initially. Capture emergency edits in Git before the next deployment.

Before making the repository private, retire anonymous fetches, verify authenticated reads for Portainer and the control VM and review branch protection and Actions limits.
