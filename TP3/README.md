# TP3 : Déployer une application distribuée


## Étape 1

![architecture](architecture-tp3.drawio.png "architecture")

| VM | Flavor | Conteneur | Port | IP |
|---|---|---|---|---|
| vm-front | insa-small | calc-service | 50000 → 80 | privée + flottante |
| vm-sum | insa-tiny | sum-service | 50001 | privée |
| vm-sub | insa-tiny | sub-service | 50002 | privée |
| vm-mul | insa-tiny | mul-service | 50003 | privée |
| vm-div | insa-tiny | div-service | 50004 | privée |

5 VM, 6 vCPU (2 + 4×1) et 5 Go de RAM au total, pour des limites de 6 VM, 6 CPU et 6 Go. Un seul conteneur par VM.

## Étape 2

1. Elle expose le service accessible depuis l'extérieur via une adresse IP flottante, fait le lien avec les services internes sur le réseau privé et sert de point d'entrée ou de rebond (proxy/bastion) pour accéder aux machines virtuelles isolées.
2. Cela permet d'isoler chaque service et ses dépendances, de répartir la charge sur plusieurs machines, d'adapter les ressources selon les besoins de chaque service et d'éviter qu'une panne ou une saturation d'un service n'impacte tout le reste.

## Étape 3

1. Flux entrants : Internet → vm-front en TCP/50000 (HTTP, requêtes POST de l'utilisateur) et SSH/22 pour l'administration. Flux internes : vm-front → vm-sum/sub/mul/div en TCP/50001 à 50004 (HTTP), avec les réponses associées. Les règles internes sont limitées au groupe de sécurité (et non au CIDR) ; ICMP est autorisé pour les tests de ping.
2. Pour réduire la surface d'attaque, limiter l'accès aux seuls services nécessaires et empêcher l'exposition inutile de ports ou d'interfaces internes.
3. Non directement sur l'ensemble des machines virtuelles en une seule commande, car Docker Compose gère des services sur un même hôte alors que les conteneurs sont ici répartis sur plusieurs machines virtuelles distinctes (avec leurs propres réseaux, règles de sécurité et déploiements). Il faudrait un orchestrateur multi-nœuds (Docker Swarm, Kubernetes).

## Étape 4 (pour aller plus loin) : isoler le frontend

Le frontend est placé dans un deuxième réseau privé (192.168.10.0/24) relié au routeur par défaut ; les services backend restent dans un réseau interne distinct (autre CIDR, par exemple 192.168.20.0/24, pour éviter le chevauchement : si le réseau d'origine est `net-discovery` en 192.168.10.0/24 comme sur le schéma de l'Étape 1, il faut le remplacer par un autre CIDR). Le frontend ne joint plus les backends par défaut : on ajoute une route sur `vm-front` avec `scripts/frontend_routes.sh <RESEAU_BACKEND/MASQUE> <PASSERELLE_FRONT>`, puis on relance `scripts/test_communications.sh`.

```mermaid
flowchart LR
    Internet --> R[routerdefault]
    R --- N1["net-front 192.168.10.0/24"]
    R --- N2["net-internal 192.168.20.0/24"]
    N1 --- F["vm-front (calc-service)"]
    N2 --- B["vm-sum / sub / mul / div"]
```
