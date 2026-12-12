#!/bin/bash
# TP3 §4.2 (pour aller plus loin) - Routes sur la VM du frontend isolé
# dans son propre réseau. À exécuter sur vm-front.
# Usage : ./frontend_routes.sh <RESEAU_INTERNE/MASQUE> <IP_PASSERELLE_ROUTEUR_COTE_FRONT>
#   ex. : ./frontend_routes.sh 192.168.20.0/24 192.168.10.1
set -euo pipefail
DEST="${1:?réseau de destination (CIDR)}"
GW="${2:?passerelle (interface du routeur sur le réseau du frontend)}"

command -v route >/dev/null || sudo apt-get install -y net-tools   # fournit la commande route
sudo route add -net "$DEST" gw "$GW"
# équivalent moderne : sudo ip route add "$DEST" via "$GW"
route -n
