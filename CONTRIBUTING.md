# Comment on travaille à trois

1. **Une branche par tâche**, nommée `prenom/sujet` (ex. `ghita/generateur-capteurs`). Jamais de commit direct sur `main`.
2. **Une pull request par tâche**, relue par un autre membre avant la fusion.
3. **Contrat de données** : toute modification d'un schéma passe par `docs/schemas.md`, dans la même PR, et les deux autres sont prévenus.
4. **Secrets** : uniquement dans `.env` (jamais commité). `.env.example` contient les noms des variables.
5. **Données** : rien dans Git sous `data/`. Le dataset se télécharge avec le script prévu.
6. **Point quotidien** de 15 minutes, et séance d'intégration commune les 9, 16 et 21 décembre.

## Rôles

| Rôle | Dossiers | Membre |
| --- | --- | --- |
| A. Ingestion, lakehouse et qualité | `ingestion/`, `spark/jobs/bronze_*`, `spark/jobs/silver_*`, `spark/expectations/`, `docker/` | À compléter |
| B. Vision, analytics et ML | `vision/`, `spark/jobs/gold_*`, `spark/jobs/ml_*`, `notebooks/` | À compléter |
| C. Application, orchestration, restitution et gouvernance | `app/`, `airflow/`, tableaux de bord, OpenMetadata | À compléter |
