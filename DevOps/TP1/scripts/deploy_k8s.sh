#!/bin/bash
# TP1 §2.3 / §3 / §4 - Déployer Calculator sur Kubernetes (depuis VM-K8s).
# Les manifestes pointent vers 192.168.10.203:5000/calculator-xxx:1.0 (images
# publiées par build_push_images.sh).
# Usage : ./deploy_k8s.sh [dossier_manifestes]
set -euo pipefail

DIR="${1:-$(dirname "$0")/../configuration}"

# Backends d'abord, frontend ensuite
for f in sum sub mul div calc; do
  kubectl apply -f "${DIR}/${f}_deployment.yaml"
  kubectl apply -f "${DIR}/${f}_service.yaml"
done

kubectl get deployments
kubectl get pods -o wide
kubectl get services

NODEPORT=$(kubectl get svc calculator-calc -o jsonpath='{.spec.ports[0].nodePort}')
echo
echo "Test (depuis une VM du cluster) :"
echo "  curl -v -X POST -d \"2+3\" http://194.199.106.146:${NODEPORT}"
