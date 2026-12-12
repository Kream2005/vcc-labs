#!/bin/bash
# TP1 §2.4 - Observer la boucle de réconciliation : supprimer un Pod,
# le Deployment en recrée un automatiquement.
set -euo pipefail
APP="${1:-calculator-calc}"
POD=$(kubectl get pods -l app="$APP" -o jsonpath='{.items[0].metadata.name}')
echo "Suppression de $POD"
kubectl delete pod "$POD"
kubectl get pods -l app="$APP"
sleep 5
kubectl get pods -l app="$APP"
