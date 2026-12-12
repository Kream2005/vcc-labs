# vcc-labs

Dépôt de travail des TP **Virtualisation et Cloud Computing (VCC)** et **DevOps** — INSA Toulouse, 2026–2027.

Application fil rouge : **Calculator**, une calculatrice en microservices (`calc-service` en frontend, `sum`, `sub`, `mul`, `div` en backend) que l'on fait évoluer de la VM au conteneur, du Cloud OpenStack à Kubernetes, puis jusqu'à un pipeline CI/CD.

## Organisation

```
vcc-labs/
├── TP1/                    VCC-1 : de la machine au conteneur
│   ├── Dockerfile          image de hello-api
│   ├── docker-compose.yml  déploiement de Calculator
│   └── README.md
├── TP2/                    VCC-2 : Cloud IaaS (OpenStack)
│   ├── scripts/            hello-api sur VM, création de VM en CLI
│   └── README.md
├── TP3/                    VCC-3 : application distribuée sur plusieurs VM
│   ├── scripts/            infra OpenStack, déploiement par service, tests, routes
│   ├── architecture-tp3.drawio.png
│   └── README.md
└── DevOps/
    ├── infrastructure.md   déroulé des scripts insa-labs et adresses des VM
    ├── ssh_config          configuration SSH (ProxyJump via vm-k8s)
    ├── TP1/                Kubernetes
    │   ├── configuration/  Deployments + Services des 5 microservices
    │   ├── scripts/        build/push des images, déploiement, réconciliation
    │   └── README.md
    └── TP2/                Pipeline CI/CD Jenkins
        ├── Jenkinsfile
        ├── kubernetes/     manifestes appliqués par le pipeline
        └── README.md
```

Chaque dossier de TP contient son propre `README.md` (réponses aux checkpoints, fichiers produits et marche à suivre).

## Prérequis et points d'attention

- Les **sources** (hello-api, Calculator, scripts d'infrastructure) sont fournies par l'enseignante dans `https://github.com/eakopyan/insa-labs` et ne sont pas recopiées ici : ce dépôt ne contient que les fichiers produits pendant les TP.
- `calc-service` (version `insa-labs`) appelle ses backends par leur **nom** : `addition:50001`, `substraction:50002`, `multiplication:50003`, `division:50004`. Les services Docker Compose et les Services Kubernetes du TP1 portent donc ces noms, sans modifier le code.
- Le dépôt public `Calculator-CICD` du TP DevOps-2 est une variante dont `calc-service` appelle `calculator-sum`, `calculator-sub`, `calculator-mul`, `calculator-div` : les Services de `DevOps/TP2/kubernetes/` portent ces noms-là. Y copier `DevOps/TP2/Jenkinsfile` et `DevOps/TP2/kubernetes/`.
- Les manifestes Kubernetes pointent directement vers le Registry (`192.168.10.203:5000`) : TP1 `calculator-xxx:1.0`, TP2 `calculator-xxx:latest` (images construites par Jenkins). Adapter l'IP si l'infrastructure change.
- Les TP VCC (TP1 à TP3) sont indépendants de l'infrastructure DevOps.
