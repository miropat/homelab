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

- `stacks/`: Docker Compose definitions
- `docs/`: architecture, operations and recovery documentation
- `scripts/`: validation and deployment helper scripts
- `.github/workflows/`: GitHub Actions CI workflows

## Deployment workflow

1. Create a branch.
2. Edit a Compose file or documentation.
3. Open a pull request.
4. Allow GitHub Actions to validate the Compose files.
5. Review and merge the pull request.
6. Portainer retrieves the updated repository state and redeploys the affected stack.
7. Confirm availability in Uptime Kuma.
