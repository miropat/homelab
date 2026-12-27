# 002 — Deploy application configuration with Ansible

Accepted on 2026-12-27.

## Context

A separate polling container for every application would duplicate deployment logic. Moving Compose management to Ansible would also replace the existing Portainer GitOps workflow.

## Decision

Use the existing control VM to deliver application files over SSH. Start with manual runs. Use a reusable file role with application-specific validation and an explicit destination. For Homepage manage only `bookmarks.yaml`, `services.yaml`, `settings.yaml` and `widgets.yaml`. Preserve all other files and logs.

Validate the complete input set before writing. Preview changes, save timestamped backups of changed files outside the mount and preserve ownership and permissions. Limit privileges to necessary file operations. No Docker socket access is required.

## Consequences

The operator checks health and dashboard content. On failure stop, report the affected revision and restore the known-good files with a manual rollback playbook. Correct Git before the next run. Do not retry a failed release unattended.

A future control VM timer may correct low-risk configuration drift even at the same commit. Critical configuration remains manual. Coordinate dependent changes with [Portainer](003-portainer-responsibilities.md).
