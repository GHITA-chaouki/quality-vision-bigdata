# Spark (rôles A et B)

- `jobs/` : jobs PySpark. Convention de nommage : `bronze_*.py`, `silver_*.py`, `gold_*.py`, `ml_*.py`. Chaque transformation métier est une fonction partagée entre le chemin batch et le chemin streaming (limite de Lambda).
- `expectations/` : suites Great Expectations appliquées à l'entrée de Silver.

Stack : Spark 3.5, Delta Lake 3.2, stockage S3 sur MinIO (`s3a://lakehouse/...`).
