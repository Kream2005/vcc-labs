## Étape 1
![architecture](architecture-tp3.drawio.png "architecture")

## Étape 2

1. Elle expose le service accessible depuis l'extérieur via une adresse IP flottante, fait le lien avec les services internes sur le réseau privé et sert de point d'entrée ou de rebond (proxy/bastion) pour accéder aux machines virtuelles isolées.
2. Cela permet d'isoler chaque service et ses dépendances, de répartir la charge sur plusieurs machines, d'adapter les ressources selon les besoins de chaque service et d'éviter qu'une panne ou une saturation d'un service n'impacte tout le reste.

## Étape 3

1. Les flux entrants vers le service exposé depuis l'extérieur, les appels internes entre les microservices sur le réseau privé, ainsi que les flux de réponse associés.
2. Pour réduire la surface d'attaque, limiter l'accès aux seuls services nécessaires et empêcher l'exposition inutile de ports ou d'interfaces internes.
3. Non directement sur l'ensemble des machines virtuelles en une seule commande, car Docker Compose gère des services sur un même hôte alors que les conteneurs sont ici répartis sur plusieurs machines virtuelles distinctes (avec leurs propres réseaux, règles de sécurité et déploiements).
