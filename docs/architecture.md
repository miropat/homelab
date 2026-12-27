# Portainer GitOps and Ansible configuration delivery

[Roadmap #16](https://github.com/miropat/homelab/issues/16) · [Architecture review #18](https://github.com/miropat/homelab/issues/18)

**Portainer keeps the stack running. Ansible puts the application files where the stack expects them.** Both read reviewed changes from the same Git repository.

## Follow a change from Git to Homepage

After the planned handover, these paths operate independently.

| Change on master | Who applies it? | What to verify |
| --- | --- | --- |
| Change the image or port in `stacks/homepage/compose.yaml` | Portainer polls Git every five minutes and reconciles the Compose stack | Check the deployed stack, port and container health in Portainer |
| Add a service in `stacks/homepage/config/services.yaml` | An operator runs Ansible on the control VM to copy the file over SSH | Check the host file and the new dashboard entry |
| Change the layout in `stacks/homepage/config/settings.yaml` | The same Ansible workflow | Verify the layout in Homepage |

Docker maps one directory on docker01 into the Homepage container. Both paths below refer to the same file.

```text
docker01    /opt/docker/homepage/config/services.yaml
Homepage    /app/config/services.yaml
```

A Portainer poll can see a commit without changing that host file. Ansible never runs Compose or takes ownership of the stack. If a configuration change requires a restart, use Portainer and verify the result.

## Current state and rollout

The [current stack](../stacks/homepage/compose.yaml) defines a second service, `homepage-config-sync`. It fetches public master every five minutes independently of Portainer. Verify its runtime status before handover. Never let it and Ansible write to the same directory.

1. **Prepare.** Verify control VM access to Git and docker01. Rehearse Vault with a dummy value. Keep secrets out of logs and Git.
2. **Test.** Stage the four validated files in `/opt/docker/homepage-test/config/`. Use Portainer to deploy a separate Git-backed test stack with a unique name, free port and correct allowed host. Exclude production mounts, routes and the helper.
3. **Rehearse.** Verify a second run makes no changes. Reject invalid input before writing. Apply a visible test change and restore it from a timestamped backup without Git. Verify production remains unchanged.
4. **Hand over file delivery.** Follow [ADR 003](adr/003-portainer-responsibilities.md). Keep Portainer GitOps enabled. Confirm the helper is gone before the first production Ansible run.
5. **Operate manually.** Pull the approved revision on the control VM, check validation for that commit, preview changes, deploy and verify. Record the revision. Drift persists until the next run.
6. **Later.** Consider a control VM timer for low-risk file playbooks after manual recovery succeeds. Keep critical file changes manual. The timer has no control over Portainer polling.

## When both files and Compose change

Portainer can deploy before an operator runs Ansible. Split dependent changes into compatible steps. For example, stage a new required file while the old image still works, then merge the image update. Verify health before removing obsolete files. If versions cannot coexist, plan a maintenance window and rollback before merging.

## Decisions

- [001 — Git as source of truth](adr/001-git-as-source-of-truth.md)
- [002 — Ansible configuration delivery](adr/002-ansible-configuration-delivery.md)
- [003 — Portainer responsibilities](adr/003-portainer-responsibilities.md)
