#!/bin/bash
# TP3 §2.1 / §3.1 - Création de l'infrastructure (5 VM) en CLI OpenStack.
# Architecture : 1 VM frontend (insa-small, IP flottante) + 4 VM backend (insa-tiny).
# Total : 5 VM, 6 vCPU, 6 Go RAM max (limites : 6 VM / 6 CPU / 6 Go).
# Prérequis : source <fichier>-openrc.sh ; réseau net-discovery et clé SSH existants.
# Usage : ./create_infra.sh <RESEAU> <CLE_SSH> <FLAVOR_SMALL>
#   ex. : ./create_infra.sh net-discovery vm-discovery-key insa-small-2.1.10
set -euo pipefail

NETWORK="${1:?réseau}"
KEY="${2:?clé SSH}"
SMALL="${3:?flavor insa-small}"
TINY="insa-tiny-1.1.10"
IMAGE="ubuntu-24.04"
SG="sg-calc"

# --- Groupe de sécurité ---
openstack security group create "$SG" || true
# Accès externe : SSH + frontend (CIDR)
openstack security group rule create --protocol tcp --dst-port 22    --remote-ip 0.0.0.0/0 "$SG"
# Ping : uniquement entre VM du groupe (tests de communication, §3.2)
openstack security group rule create --protocol icmp --remote-group "$SG" "$SG"
openstack security group rule create --protocol tcp --dst-port 50000 --remote-ip 0.0.0.0/0 "$SG"
# Flux internes : uniquement entre VM du même groupe (pas de CIDR)
openstack security group rule create --protocol tcp --dst-port 50001:50004 --remote-group "$SG" "$SG"

# --- VM ---
openstack server create --flavor "$SMALL" --image "$IMAGE" --network "$NETWORK" --key-name "$KEY" --security-group "$SG" vm-front
for s in sum sub mul div; do
  openstack server create --flavor "$TINY" --image "$IMAGE" --network "$NETWORK" --key-name "$KEY" --security-group "$SG" "vm-$s"
done

openstack server list
echo "Associer ensuite une IP flottante à vm-front :"
echo "  openstack server add floating ip vm-front <IP_FLOTTANTE>"
