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
    ├── TP1/                Kubernetes
    │   ├── configuration/  Deployments + Services des 5 microservices
    │   ├── scripts/        build/push des images, déploiement, réconciliation
    │   └── README.md
    └── TP2/                Pipeline CI/CD Jenkins
        ├── Jenkinsfile
        ├── kubernetes/     manifestes appliqués par le pipeline
        └── README.md
```

Chaque dossier de TP contient son propre `README.md` (réponses aux checkpoints ).
