# Current State

## Proxmox host

- Node name: `pve`
- CPU: Intel Core i5-8400T
- CPU allocation: 6 physical cores / 6 threads
- RAM: 32 GB

## Docker VM

- VM name: `Docker`
- VM ID: `200`
- Operating system: Ubuntu Server
- IP address: `192.168.1.184`

## Reverse proxy

Traefik routes HTTPS requests for the `home.arpa` zone to container services.

All current hostnames resolve to:

`192.168.1.184`

The DNA modem at `192.168.1.1` currently provides DNS but does not support custom local records. Windows hosts-file entries are used temporarily. Pi-hole is planned as the later DNS source for wildcard local resolution.

## Shared Docker network

Reverse-proxied containers join the external Docker network:

`proxy`
