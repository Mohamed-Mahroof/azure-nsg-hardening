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
![nginx](screenshots/nginx.png)
![NSG before](screenshots/nsg-before.png)
![SSH removed](screenshots/nsg-ssh-removed.png)
![Scans before and after](screenshots/scan-before-after.png)
![Script output](screenshots/script-output.png)
![Scan from my IP](screenshots/scan-my-ip.png)
![Scan from hotspot](screenshots/scan-hotspot.png)
