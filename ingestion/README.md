# Ingestion (rôle A)

- `generator/` : générateur Python de données simulées (capteurs, lots, décisions des contrôleurs), historique + flux continu vers Kafka et PostgreSQL. Il injecte volontairement des erreurs de contrôleurs et des anomalies de données.
- `connectors/` : configuration JSON du connecteur Debezium PostgreSQL, à enregistrer sur `http://localhost:8083/connectors`.

Schémas des messages : `docs/schemas.md`.
