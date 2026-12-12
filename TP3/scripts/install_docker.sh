#!/bin/bash
# TP3 §2.3 - Installer Docker sur une VM (mêmes commandes que le TP VCC-1)
# et cloner le dépôt de l'enseignante. À lancer sur CHAQUE VM.
set -euo pipefail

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
systemctl is-active docker

[ -d "$HOME/insa-labs" ] || git clone https://github.com/eakopyan/insa-labs "$HOME/insa-labs"
