#!/bin/bash
# TP1 §2.1 - Installer Docker sur VM-K8s (mêmes commandes que le TP VCC-1) et
# déclarer le Registry comme "insecure" (HTTP sans TLS).
# (install_docker.sh n'existe pas dans la version d'insa-labs utilisée.)
# Usage : ./install_docker_insecure_registry.sh [IP_REGISTRY:PORT]   (défaut : 192.168.10.203:5000)
set -euo pipefail
REGISTRY="${1:-192.168.10.203:5000}"

sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources >/dev/null <<EOT
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOT

sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# /etc/docker/daemon.json : Registry en HTTP
sudo tee /etc/docker/daemon.json >/dev/null <<EOT
{
  "insecure-registries": [
    "${REGISTRY}"
  ]
}
EOT
sudo systemctl restart docker
systemctl is-active docker
curl -s "http://${REGISTRY}/v2/" && echo " <- Registry joignable"
