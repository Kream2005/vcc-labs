#!/bin/bash
# TP3 §2.3 - Déployer UN service Calculator sur la VM courante (1 conteneur / VM).
# Prérequis : Docker installé, dépôt de l'enseignante cloné sur la VM :
#   git clone https://github.com/eakopyan/insa-labs
#
# Usage :
#   backend  : ./deploy_service.sh sum|sub|mul|div
#   frontend : SUM_IP=.. SUB_IP=.. MUL_IP=.. DIV_IP=.. ./deploy_service.sh calc
#
# Le frontend (calc-service) appelle http://addition:50001, http://substraction:50002, etc.
# Sur plusieurs VM, ces noms n'existent pas dans le DNS : on les déclare
# avec --add-host vers les IP privées des VM backend.
set -euo pipefail

SVC="${1:?service : calc|sum|sub|mul|div}"
SRC="${CALC_DIR:-$HOME/insa-labs/calculator}/${SVC}-service"
NAME="calculator-${SVC}"

declare -A PORT=( [sum]=50001 [sub]=50002 [mul]=50003 [div]=50004 )

sudo docker build -t "${NAME}:1.0" "$SRC"
sudo docker rm -f "$NAME" 2>/dev/null || true

if [[ "$SVC" == "calc" ]]; then
  : "${SUM_IP:?}" "${SUB_IP:?}" "${MUL_IP:?}" "${DIV_IP:?}"
  sudo docker run -d --name "$NAME" --restart unless-stopped \
    -p 50000:80 \
    --add-host addition:"$SUM_IP" \
    --add-host substraction:"$SUB_IP" \
    --add-host multiplication:"$MUL_IP" \
    --add-host division:"$DIV_IP" \
    "${NAME}:1.0"
else
  P="${PORT[$SVC]}"
  sudo docker run -d --name "$NAME" --restart unless-stopped -p "${P}:${P}" "${NAME}:1.0"
fi

sudo docker ps --filter "name=${NAME}"
