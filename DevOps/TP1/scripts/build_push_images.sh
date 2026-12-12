#!/bin/bash
# TP1 §2.2 / §4.1 - Construire et publier les 5 images Calculator dans le Registry.
# À lancer sur VM-K8s (Docker installé, Registry déclaré "insecure" dans daemon.json).
# Usage : ./build_push_images.sh [IP_REGISTRY] [PORT] [VERSION]   (défaut : 192.168.10.203 5000 1.0)
#   Source : ~/workspace/insa-labs/calculator (ou CALC_DIR=...)
set -euo pipefail

IP="${1:-192.168.10.203}"   # VM-Registry (voir env.sh)
PORT="${2:-5000}"
VERSION="${3:-1.0}"
CALC_DIR="${CALC_DIR:-$HOME/workspace/insa-labs/calculator}"   # dépôt insa-labs de l'enseignante
REGISTRY="${IP}:${PORT}"

for svc in calc sum sub mul div; do
  img="calculator-${svc}"
  sudo docker build -t "${img}:${VERSION}" "${CALC_DIR}/${svc}-service"
  sudo docker tag  "${img}:${VERSION}" "${REGISTRY}/${img}:${VERSION}"
  sudo docker push "${REGISTRY}/${img}:${VERSION}"
done

echo "--- Contenu du Registry ---"
curl -s "http://${REGISTRY}/v2/_catalog"
echo
