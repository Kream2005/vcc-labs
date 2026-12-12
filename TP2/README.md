# TP2 : Le Cloud Infrastructure (IaaS)


## Étape 1

1. Un réseau privé isole les ressources d'un projet et permet aux machines virtuelles de communiquer entre elles en interne. Un routeur externe relie le réseau privé au réseau public du Cloud pour gérer le routage et l'accès extérieur.
2. Pour adapter chaque ressource (calcul, stockage, réseau) aux besoins réels, éviter le gaspillage, optimiser les coûts et isoler les charges de travail.
3. Le paquet arrive sur le réseau public vers l'IP flottante, traverse le routeur externe vers la passerelle du réseau privé, est filtré par le groupe de sécurité, puis atteint l'interface réseau virtuelle de la machine virtuelle sur son adresse privée.

## Étape 2

1. Créer une paire de clés SSH et récupérer la clé privée, créer la machine virtuelle sur un réseau privé relié au routeur externe avec cette clé et un groupe de sécurité autorisant SSH, associer une IP flottante, puis se connecter en SSH avec la clé privée et l'IP flottante.
2. L'adresse IP privée identifie la machine virtuelle dans le réseau interne, l'IP flottante permet l'accès depuis l'extérieur via le routeur, et les groupes de sécurité filtrent le trafic entrant et sortant autorisé.
3. Pour économiser les adresses IP publiques, limiter l'exposition directe des machines sur Internet, préserver l'isolation réseau et permettre de réaffecter dynamiquement une IP flottante.

## Étape 3

1. Parce qu'une IP publique rend la machine joignable depuis l'extérieur, mais ne contrôle pas quels ports ou protocoles sont autorisés ; les groupes de sécurité bloquent le reste par défaut pour réduire la surface d'attaque.
2. La requête HTTP part de l'ordinateur vers l'IP flottante et le port de l'application, passe par le routeur externe qui la redirige vers l'adresse privée de la machine virtuelle, traverse le groupe de sécurité autorisant le port, arrive sur l'interface réseau de la machine puis est traitée par l'application en écoute sur ce port.

## Étape 4

1. Une image officielle est un modèle de base propre avec un système d'exploitation préinstallé, alors qu'un snapshot sauvegarde l'état d'une machine virtuelle à un instant donné avec ses configurations, paquets et applications installées.
2. Adapter la puissance de calcul, la mémoire ou le stockage aux besoins sans réinstaller le système ni recréer l'environnement.
3. Pour déployer rapidement des machines déjà configurées, éviter de refaire des installations manuelles et réduire les erreurs, ou pour restaurer et conserver un état précis du système.
