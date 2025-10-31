# Mythic Extension

- Extension Name: mythic
- Description: Add Mythic C2 server to the lab
- Machine name: {{lab_name}}-MYTHIC
- IP Address: {{ip_range}}.200
- Compatible with labs: * (all labs)

## Description

This extension adds a Mythic C2 (Command and Control) server to your GOAD lab environment.

The extension automatically:
- Deploys an Ubuntu 22.04 VM with Mythic C2 installed
- Configures the domain name `mythic.lab` for easy access
- Generates and distributes trusted TLS certificates to all lab machines
- Creates a `mythic` user for SSH access and server management
- Installs C2 profiles: HTTP (SSL-enabled), SMB, TCP, DNS
- Installs agents: Poseidon (cross-platform), Apollo (Windows)

## Prerequisites

- At least 8GB RAM available for the Mythic VM
- Docker support on the hypervisor
- 20GB disk space for Mythic and Docker images

## Installation

- Place this folder in `GOAD/extensions` and rename it to `mythic`
- Launch `goad.sh` and use the command `install_extension mythic`

## Access Information

### SSH Access
- **From lab machines**: `ssh mythic@mythic.lab` or `ssh mythic@192.168.56.200`
- **Username**: mythic
- **Password**: mythic

### Mythic Web Interface
- **From lab machines**: https://mythic.lab:7443 or https://192.168.56.200:7443
- **Username**: mythic_admin
- **Password**: Check the ansible output during provisioning, or run `sudo cat /opt/Mythic/.env | grep MYTHIC_ADMIN_PASSWORD` on the mythic server

### TLS Certificates
- All lab machines automatically trust the "GOAD Lab CA" certificate
- The mythic.lab certificate is signed by this CA
- HTTPS beacons can connect without TLS errors

## Usage

### Pre-installed Components

This extension comes with the following C2 profiles and agents pre-installed:

**C2 Profiles:**
- **HTTP** - SSL-enabled on port 80 using the lab's trusted CA certificate
- **SMB** - Peer-to-peer communication over named pipes
- **TCP** - Direct TCP socket communication
- **DNS** - Communication over DNS queries

**Agents:**
- **Poseidon** - Cross-platform agent (Linux, macOS)
- **Apollo** - Windows agent with advanced post-exploitation capabilities

All profiles and agents are ready to use through the Mythic web interface. The HTTP profile is pre-configured with SSL using the lab's trusted certificates.