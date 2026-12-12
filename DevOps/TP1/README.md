# TP1 : Déployer une application sur Kubernetes

## Étape 1

1. Elle porte le control plane du cluster Kubernetes, maintient l'état du cluster, coordonne les décisions de déploiement et sert de point d'entrée ou de rebond vers les nœuds workers, alors que les nœuds workers exécutent effectivement les charges applicatives dans des pods.
2. Pour séparer le stockage et la distribution des images conteneurisées de la gestion du control plane, éviter de surcharger le master et isoler les rôles de l'infrastructure.
3. Le script initialise le control plane et configure les composants nécessaires à l'orchestration du cluster (comme l'API server, la gestion d'état et les paramètres réseau/contrôleurs), ce qui permet au master de piloter le cluster et d'accueillir l'enregistrement des workers.

## Étape 2

1. Un déploiement définit l'état désiré d'une application (image, réplicas, labels) et gère son cycle de vie plutôt que de créer un pod isolé qui ne serait pas automatiquement recréé ou mis à jour de façon déclarative.
2. Une image est un modèle figé contenant l'application et ses dépendances, un pod exécute un ou plusieurs conteneurs avec une adresse propre, et un déploiement gère et maintient l'état souhaité des réplicas de pods.
3. La réconciliation consiste à comparer en permanence l'état réel observé du cluster à l'état désiré et à agir pour corriger tout écart, un rôle assuré par le contrôleur du control plane.

## Étape 3

1. Parce que l'adresse IP d'un pod est éphémère et peut changer lors d'un redémarrage, d'une suppression ou d'une recréation, ce qui rendrait l'accès instable.
2. Grâce aux sélecteurs d'étiquettes qui font correspondre les labels définis dans le service à ceux des pods gérés par le déploiement.
3. Le port cible est le port d'écoute du conteneur dans le pod, le port exposé est le port d'entrée du service, et le port de nœud est le port ouvert sur les nœuds du cluster pour atteindre le service depuis l'extérieur.

## Étape 4

1. Les services internes n'ont besoin d'être joints qu'à l'intérieur du cluster via une adresse interne stable, tandis que le service frontal doit être exposé vers l'extérieur du cluster.
2. Grâce au mécanisme de découverte de services et de routage réseau interne de Kubernetes, qui résout le nom du service vers son adresse de service et répartit le trafic vers les pods correspondants.
3. Parce que les adresses IP des pods peuvent changer dynamiquement et qu'il peut y avoir plusieurs réplicas, alors qu'un nom de service ou une adresse de service reste stable et gère la répartition.
