# TP2 : Le pipeline CI/CD

## Etape 1

1. Jenkins doit communiquer avec le registre Docker pour y pousser les images construites automatiquement, et avec le cluster Kubernetes pour y appliquer les manifestes et déployer les nouvelles versions de l'application.
2. Jenkins orchestre et automatise les étapes du pipeline CI/CD à partir des dépôts de code et des workflows définis, sans remplacer Git ni Kubernetes.

## Étape 2

1. La récupération du code depuis Git, la construction des images Docker, leur publication sur le registre et l'application des manifestes sur Kubernetes.
2. Le pipeline s'arrête en échec à cette étape, interrompt les étapes suivantes et signale l'erreur sans passer à la publication ni au déploiement.
3. Exposer le serveur Jenkins de façon accessible à GitHub (par exemple via une adresse publique ou un tunnel/routage réseau adapté avec les règles de sécurité nécessaires) et configurer un webhook dans le dépôt GitHub pointant vers l'URL de webhook de Jenkins.

## Étape 3

1. Pour pouvoir envoyer les manifestes et déclencher le déploiement ou la mise à jour des ressources sur le cluster de manière automatisée.
2. La récupération du code, la construction des images et les éventuels tests correspondent à l'intégration continue (CI), tandis que la publication des images sur le registre et le déploiement sur Kubernetes correspondent à la livraison et au déploiement continus (CD).
3. Le développeur pousse le code sur le dépôt distant avec Git, Jenkins récupère la modification et exécute le pipeline, Docker construit les images et les pousse vers le registre Docker, puis Kubernetes via kubectl récupère les images depuis le registre et déploie les conteneurs dans les pods.
