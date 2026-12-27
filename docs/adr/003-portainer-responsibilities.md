# 003 — Retain Portainer GitOps for Compose

Accepted on 2026-12-27.

## Context

Portainer already polls Git and manages Compose deployments. The host directory referenced by a bind mount needs a separate file delivery mechanism. Moving stack ownership would disrupt an existing workflow without being necessary to solve that problem.

## Decision

Keep Portainer GitOps enabled for the pilot and production. Portainer owns Compose, stack updates and container lifecycle. Ansible owns only explicitly managed application files after handover. Keep the existing production bind mount.

## Production handover

1. Rehearse rollback on the isolated stack. Record production health, current revision, mount and file ownership. Back up the live files outside the mount.
2. Remove only the sync helper service through a reviewed Compose PR. Leave Homepage, its mount and GitOps polling in place.
3. Check Portainer deployed the intended revision. Check all containers including stopped or orphaned helpers. Resolve any leftover helper before continuing. If uncertain, stop here.
4. Preview and run the file playbook. Check health, dashboard contents and a second unchanged run.

## Consequences

A file rollback restores the backup and corrects Git. A stack rollback goes through a reviewed Compose revert and Portainer. Check that a revert cannot silently reintroduce the helper. If deliberately restoring the helper, suspend Ansible first and verify the Git revision it will fetch.

Portainer must retain repository access. Verify credentials before making the repository private. Coordinate changes that span both deployment paths as described in the [architecture overview](../architecture.md).
