# Adresses de l'infrastructure DevOps (réseau privé 192.168.10.0/24).
export REGISTRY_IP=192.168.10.203
export REGISTRY_PORT=5000
export REGISTRY="${REGISTRY_IP}:${REGISTRY_PORT}"
export K8S_MASTER_FLOATING_IP=194.199.106.146   # IP flottante de VM-K8s
export JENKINS_IP=192.168.10.119
export JENKINS_PORT=8080
