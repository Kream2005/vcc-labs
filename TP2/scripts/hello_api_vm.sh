#!/bin/bash
# TP2 §3.2 - Lancer hello-api directement sur la VM OpenStack (sans Docker).
# Usage : ./hello_api_vm.sh   (depuis la VM, après git clone de insa-labs)
set -euo pipefail

sudo apt update
sudo apt install -y python3.12-venv

cd ~/workspace/insa-labs/hello-api
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python3 app.py
