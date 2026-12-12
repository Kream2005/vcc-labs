#!/bin/bash
# TP2 §5 - Création d'une VM en ligne de commande avec le client OpenStack.
# Prérequis : source <fichier>-openrc.sh  (Application Credential)
# Usage : ./openstack_cli_vm.sh <RESEAU> <CLE_SSH> <GROUPE_SECURITE>
set -euo pipefail

NETWORK="${1:?réseau privé}"
KEY="${2:?nom de la paire de clés}"
SECGROUP="${3:?groupe de sécurité}"
VM="vm-cli"

openstack token issue >/dev/null && echo "Authentification OK"

openstack keypair list
openstack security group list
openstack security group rule list "$SECGROUP"
openstack image list
openstack flavor list
openstack network list

openstack server create \
  --flavor insa-tiny-1.1.10 \
  --image ubuntu-24.04 \
  --network "$NETWORK" \
  --key-name "$KEY" \
  --security-group "$SECGROUP" \
  "$VM"

openstack server list
openstack server show "$VM"

# IP flottante : prendre une IP libre ou en libérer une
openstack floating ip list
# openstack server add floating ip "$VM" <IP_FLOTTANTE>
