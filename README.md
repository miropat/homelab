# Proxmox Home Lab

Configuration repository for the Docker services hosted on the Proxmox VM named `Docker`.

## Environment

- Proxmox node: `pve`
- Docker VM ID: `200`
- Docker VM IP: `192.168.1.184`
- Reverse proxy: Traefik
- Internal DNS suffix: `home.arpa`
- Container management: Portainer
- Monitoring: Uptime Kuma

## Services

| Service | Internal URL |
|---|---|
| Homepage | `https://homepage.home.arpa` |
| Traefik dashboard | `https://traefik.home.arpa` |
| Portainer | `https://portainer.home.arpa` |
| Uptime Kuma | `https://kuma.home.arpa` |
| Stirling PDF | `https://pdf.home.arpa` |
| Mealie | `https://mealie.home.arpa` |
| IT-Tools | `https://tools.home.arpa` |
| OpenSpeedTest | `https://speedtest.home.arpa` |

## Repository structure

- `stacks/`: Docker Compose definitions and application configuration
- `ansible/`: Linux maintenance and planned configuration delivery
- `docs/`: architecture, operations and recovery documentation
- `scripts/`: validation and deployment helper scripts
- `.github/workflows/`: GitHub Actions CI workflows

## Deployment workflow

Review changes through a pull request and check validation before merging to `master`.

- **Compose changes** — Portainer polls Git and manages stack deployments.
- **Homepage YAML changes** — The current Compose definition includes a sync helper. After the planned handover, run Ansible manually from the control VM to deploy the reviewed files to docker01.

Check service health and verify the intended change in the application. See [deployment architecture](docs/architecture.md) for the pilot, handover and recovery plan.
