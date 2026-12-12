#!/bin/bash
# TP3 §3.2 - Vérifications progressives (à lancer depuis vm-front ou un poste).
# Usage : ./test_communications.sh <SUM_IP> <SUB_IP> <MUL_IP> <DIV_IP> [IP_FLOTTANTE]
set -uo pipefail
SUM=$1; SUB=$2; MUL=$3; DIV=$4; FLOAT="${5:-}"

echo "== 1. ping des VM =="
for ip in "$SUM" "$SUB" "$MUL" "$DIV"; do ping -c1 -W2 "$ip" >/dev/null && echo "OK   $ip" || echo "FAIL $ip"; done

echo "== 2. services sur le réseau privé (POST 'a b') =="
curl -s -X POST -d "6 3" "http://$SUM:50001" && echo "  <- sum"
curl -s -X POST -d "6 3" "http://$SUB:50002" && echo "  <- sub"
curl -s -X POST -d "6 3" "http://$MUL:50003" && echo "  <- mul"
curl -s -X POST -d "6 3" "http://$DIV:50004" && echo "  <- div"

if [[ -n "$FLOAT" ]]; then
  echo "== 3. application complète via l'IP flottante =="
  curl -v -X POST -d "2+3" "http://$FLOAT:50000"
fi
