# TP2 : Le pipeline CI/CD


## Étape 1

1. Jenkins doit communiquer avec VM-Registry pour y publier (`docker push`) les images construites, et avec VM-K8s (API Kubernetes, via le kubeconfig et son token) pour appliquer les manifestes et déployer les nouvelles versions. Jenkins ne fait pas partie du cluster : ces accès doivent être configurés explicitement.
2. Jenkins est l'orchestrateur de la chaîne CI/CD : il surveille le dépôt Git, puis exécute automatiquement les étapes du pipeline (build, publication, déploiement) en s'appuyant sur Git, Docker, le Registry et Kubernetes, qu'il ne remplace pas.

## Étape 2

1. Dans le TP1, on construisait à la main les images (`docker build`), on les taguait et les publiait (`docker tag`, `docker push`) puis on déployait avec `kubectl apply`. Jenkins automatise ces opérations, et y ajoute la récupération du code depuis Git ainsi que le déclenchement automatique à chaque nouveau commit.
2. Le pipeline s'arrête en échec à cette étape : les étapes suivantes (build des autres images, publication, déploiement) ne sont pas exécutées, le build est marqué en échec et le bloc `post { failure }` signale l'erreur. Rien n'est donc publié ni déployé avec une version cassée.
3. Il faut : (1) rendre le serveur Jenkins joignable par GitHub (IP flottante + règle de sécurité sur le port 8080, ou reverse proxy / tunnel) ; (2) créer un webhook dans le dépôt GitHub pointant vers `http://<IP_PUBLIQUE>:8080/github-webhook/` (événement *push*) ; (3) installer le plugin GitHub dans Jenkins et activer le trigger *GitHub hook trigger for GITScm polling* à la place du polling.

## Étape 3

1. Parce que le déploiement consiste à envoyer les manifestes à l'API Kubernetes (`kubectl apply`) : Jenkins, qui s'exécute hors du cluster, doit donc pouvoir s'y authentifier (kubeconfig avec token) et y créer ou mettre à jour les ressources de façon automatisée.
2. CI : récupération du code, construction des images (et d'éventuels tests). CD : publication des images sur le Registry (livraison de l'artefact) puis déploiement sur Kubernetes (étape `Deploy to Kubernetes`).
3. Le développeur fait un `git push` vers GitHub (Git) ; Jenkins détecte le commit par polling SCM toutes les 5 minutes (ou par webhook) et lance le pipeline défini dans le Jenkinsfile ; Docker construit les images sur VM-Jenkins ; `docker push` les publie dans le Docker Registry ; Jenkins exécute `kubectl apply` sur l'API Kubernetes ; puis les nœuds du cluster (containerd) téléchargent les images depuis le Registry et lancent les pods de l'application Calculator, accessible via le NodePort de calc-service.
