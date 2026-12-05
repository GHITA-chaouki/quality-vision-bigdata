# Orchestration (rôle C)

`dags/` contiendra le DAG principal : ingestion batch → Bronze → Silver (Great Expectations) → Gold → entraînement et évaluation MLlib → enregistrement MLflow → purge RGPD.

Interface Airflow : `http://localhost:8081` (mode standalone, le mot de passe admin s'affiche dans les logs du conteneur au premier lancement).
