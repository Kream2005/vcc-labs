#!/bin/bash
# TP1 §2.4 - Supprimer l'application (ne jamais supprimer les Pods à la main :
# le Deployment les recréerait). Libère les 2 workers avant le pipeline du TP2.
set -euo pipefail
NS="${1:-default}"
for k in calc sum sub mul div; do
  kubectl -n "$NS" delete deployment "calculator-$k" --ignore-not-found
done
for s in calculator-calc addition substraction multiplication division; do
  kubectl -n "$NS" delete service "$s" --ignore-not-found
done
kubectl -n "$NS" get all
