# TP1 : Déployer une application sur Kubernetes


## Étape 1

1. VM-K8s porte le control plane du cluster Kubernetes (API server, etcd, scheduler, controller manager) : elle maintient l'état du cluster, coordonne les décisions de déploiement et sert aussi de point d'entrée ou de rebond SSH vers les autres VM. Les nœuds workers, eux, exécutent effectivement les charges applicatives dans des pods (kubelet + containerd).
2. Pour séparer le stockage et la distribution des images conteneurisées de la gestion du control plane, éviter de surcharger le master et isoler les rôles de l'infrastructure.
3. Le script master réalise notamment : la désactivation du swap (requise par kubelet) ; le chargement des modules noyau `overlay` et `br_netfilter` et les paramètres sysctl (`bridge-nf-call-iptables`, `ip_forward`) pour que le trafic des pods traverse correctement les règles réseau ; l'installation et la configuration de containerd (runtime de conteneurs, avec `SystemdCgroup = true`) ; l'installation de kubelet, kubeadm et kubectl ; l'initialisation du control plane avec `kubeadm init` (adresse d'annonce de l'API et plage d'adresses des pods) ; la copie du fichier `admin.conf` vers `~/.kube/config` pour utiliser `kubectl` ; l'installation du plugin réseau **Calico** (communication entre pods de nœuds différents), de Helm et du contrôleur Ingress Traefik (non utilisé dans ce TP) ; et la génération de la commande de jonction (`kubeadm token create --print-join-command`) pour les workers.

## Étape 2

1. Un Deployment définit l'état désiré d'une application (image, réplicas, labels) et gère son cycle de vie (mises à jour, recréation) plutôt que de créer un pod isolé qui ne serait pas automatiquement recréé s'il disparaissait.
2. Une image est un modèle figé contenant l'application et ses dépendances, un pod exécute un ou plusieurs conteneurs créés à partir de ces images et possède sa propre adresse IP, et un deployment gère et maintient le nombre souhaité de réplicas de pods.
3. La réconciliation consiste à comparer en permanence l'état réel observé du cluster à l'état désiré et à agir pour corriger tout écart (par exemple recréer un pod supprimé). Ce rôle est assuré par les contrôleurs du control plane, regroupés dans le kube-controller-manager (ici les contrôleurs Deployment et ReplicaSet).

## Étape 3

1. Parce que l'adresse IP d'un pod est éphémère et peut changer lors d'un redémarrage, d'une suppression ou d'une recréation, ce qui rendrait l'accès instable.
2. Grâce aux sélecteurs d'étiquettes (`selector: app: calculator-calc`) qui font correspondre le Service aux pods portant le même label, défini dans le template du Deployment.
3. Le port cible (`targetPort`, 80) est le port d'écoute du conteneur dans le pod, le port exposé (`port`, 80) est le port d'entrée du Service à l'intérieur du cluster, et le NodePort (30xxx) est le port ouvert sur chaque nœud du cluster pour atteindre le Service depuis l'extérieur.

## Étape 4

1. Les services internes n'ont besoin d'être joints qu'à l'intérieur du cluster, via une adresse stable (ClusterIP), ce qui évite de les exposer inutilement ; tandis que calc-service est le point d'entrée des utilisateurs et doit être exposé hors du cluster (NodePort).
2. Grâce à la découverte de services : le DNS interne du cluster (CoreDNS) résout le nom du Service (ex. `addition`) vers son ClusterIP, et kube-proxy répartit le trafic vers les pods correspondants.
3. Parce que les adresses IP des pods sont dynamiques (elles changent à chaque recréation) et qu'il peut y avoir plusieurs réplicas, alors qu'un nom de Service reste stable et gère la répartition de charge.
