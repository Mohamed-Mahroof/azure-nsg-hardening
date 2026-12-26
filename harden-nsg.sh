#!/bin/bash
# Usage: bash harden-nsg.sh <your-public-ip>
set -euo pipefail

MY_IP="${1:?Give your public IP}"
RG="azure-security-lab"
NSG="LinuxVM-nsg"

# add_rule <name> <priority> <source> <port>
add_rule() {
  az network nsg rule create -g "$RG" --nsg-name "$NSG" \
    -n "$1" --priority "$2" --direction Inbound --access Allow \
    --protocol Tcp --source-address-prefixes "$3" \
    --source-port-ranges '*' --destination-address-prefixes '*' \
    --destination-port-ranges "$4" -o none
}

# Remove open SSH and unused HTTPS rules
for rule in SSH HTTPS; do
  az network nsg rule delete -g "$RG" --nsg-name "$NSG" -n "$rule"
done

add_rule HTTP 300 '*' 80
add_rule SSH-MyIP 310 "$MY_IP/32" 22

az network nsg rule list -g "$RG" --nsg-name "$NSG" -o table
