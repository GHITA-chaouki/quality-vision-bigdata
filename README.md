# Quality Vision Big Data

Plateforme de contrôle qualité industriel qui combine vision par ordinateur, lakehouse Big Data en architecture médaillon et validation humaine. Elle détecte les défauts visuels, fait valider chaque décision par un contrôleur et mesure les défauts manqués et les fausses alertes.

Projet du module Processus Décisionnel Big Data. Soutenance le 25 décembre 2026.

## Architecture

Architecture **Lambda** organisée en médaillon :

```
 Images MVTec AD     Capteurs simulés     PostgreSQL (production + décisions)
        \                  |                    / (CDC Debezium)
         \                 |                   /
                  Kafka + Kafka Connect
                 /                     \
       Couche batch                 Couche speed
   (Spark, historique)     (Structured Streaming + PatchCore)
                 \                     /
        Lakehouse Delta Lake sur MinIO
        Bronze  ->  Silver (Great Expectations)  ->  Gold (réconciliation)
                              |
     Superset  |  Grafana  |  MLlib + MLflow  |  FastAPI + React (validation humaine)
                                                         |
                                     décisions -> PostgreSQL -> Debezium (boucle)

 Airflow orchestre la chaîne  ·  OpenMetadata catalogue et lignage
```

## Structure du dépôt

| Dossier | Contenu | Rôle |
| --- | --- | --- |
| `ingestion/` | Générateur de données simulées, connecteurs Debezium | A |
| `spark/` | Jobs PySpark Bronze, Silver, Gold, ML ; suites Great Expectations | A et B |
| `vision/` | PatchCore / PaDiM, service d'inférence | B |
| `app/` | Backend FastAPI, frontend React | C |
| `airflow/` | DAGs | C |
| `docker/` | Configuration des services (PostgreSQL, Prometheus, Grafana) | A |
| `docs/` | Contrat de données, schémas, rapport | Tous |
| `data/` | Données locales, jamais commitées | |

## Démarrage

Prérequis : Docker Desktop (8 Go de RAM alloués au minimum pour le profil `core`), Git.

```bash
git clone https://github.com/GHITA-chaouki/quality-vision-bigdata.git
cd quality-vision-bigdata
cp .env.example .env          # puis changer les mots de passe

# Lancer selon la mémoire disponible
docker compose --profile core up -d                              # ~6 Go
docker compose --profile core --profile ml up -d                 # ~9 Go
docker compose --profile core --profile ml --profile viz up -d   # ~11 Go
```

| Service | URL |
| --- | --- |
| Console MinIO | http://localhost:9001 |
| Spark | http://localhost:8080 |
| Kafka Connect (Debezium) | http://localhost:8083 |
| MLflow | http://localhost:5000 |
| Airflow | http://localhost:8081 |
| Superset | http://localhost:8088 |
| Grafana | http://localhost:3000 |

## Organisation

Voir [CONTRIBUTING.md](CONTRIBUTING.md) pour la façon de travailler à trois, et [docs/schemas.md](docs/schemas.md) pour le contrat de données.

## Planning

| Phase | Dates | Fin de phase |
| --- | --- | --- |
| 1. Fondations | 6 au 9 déc. | Des données arrivent en Bronze sur chaque PC |
| 2. Médaillon et modèles | 10 au 16 déc. | Une image reçoit un score, la décision arrive dans Gold |
| 3. Orchestration et restitution | 17 au 21 déc. | Démo complète de bout en bout |
| 4. Livrables | 22 au 24 déc. | Rapport, slides, vidéo de secours |
