# Azure NSG Hardening Lab

Restricting SSH access to an Ubuntu VM running nginx, using an Azure
Network Security Group (NSG), and verifying it with Nmap.

## Tools
Azure VM, NSG, Azure CLI, nginx, Nmap, Kali Linux

## Results
| Stage | SSH (22) | HTTP (80) |
|---|---|---|
| Before hardening | open | open |
| SSH rule removed | filtered | open |
| SSH limited to my IP, scanned from it | open | open |
| Same rule, scanned from a hotspot | filtered | open |

## Script
`harden-nsg.sh` updates an existing NSG: it removes the open SSH and
HTTPS rules, allows HTTP, and allows SSH from one IP.

    bash harden-nsg.sh <your-public-ip>

## Screenshots
### 1. nginx running
![nginx](screenshots/nginx.png)

### 2. NSG before: SSH open to any source
![NSG before](screenshots/nsg-before.png)

### 3. NSG after: SSH rule removed
![SSH removed](screenshots/nsg-ssh-removed.png)

### 4. Nmap before and after removal
![Scans before and after](screenshots/scan-before-after.png)

### 5. Script limits SSH to my IP
![Script output](screenshots/script-output.png)

### 6. Scan from my IP: SSH open
![Scan from my IP](screenshots/scan-my-ip.png)

### 7. Scan from a hotspot: SSH filtered
![Scan from hotspot](screenshots/scan-hotspot.png)
