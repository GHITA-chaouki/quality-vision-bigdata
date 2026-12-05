# Contrat de données

Ce fichier est le contrat entre les trois rôles. **Personne ne modifie un schéma sans prévenir les deux autres** et sans mettre à jour ce fichier dans la même pull request.

## Topics Kafka

| Topic | Producteur | Clé | Contenu |
| --- | --- | --- | --- |
| `qc.images` | `ingestion/generator` | `part_id` | Arrivée d'une image de pièce sur la ligne |
| `qc.sensors` | `ingestion/generator` | `machine_id` | Mesure capteur |
| `qc.scores` | `vision` (service d'inférence) | `inspection_id` | Score d'anomalie calculé |
| `pg.public.*` | Debezium | clé primaire | CDC des tables PostgreSQL (`lots`, `inspections`, `decisions`, ...) |

### `qc.images`

```json
{
  "part_id": "P-000123",
  "lot_id": "L-2026-12-05-01",
  "line_id": "LINE-A",
  "category": "bottle",
  "image_uri": "s3://lakehouse/raw/images/bottle/test/broken_large/000.png",
  "ground_truth": "defect",          // connu seulement pour la simulation, sert à mesurer les défauts manqués
  "event_time": "2026-12-05T17:30:00Z"
}
```

### `qc.sensors`

```json
{
  "machine_id": "M-A-01",
  "line_id": "LINE-A",
  "temperature_c": 41.2,
  "vibration_mm_s": 3.8,
  "speed_parts_min": 58,
  "pressure_bar": 6.1,
  "event_time": "2026-12-05T17:30:00Z"
}
```

### `qc.scores`

```json
{
  "inspection_id": "I-000123",
  "part_id": "P-000123",
  "anomaly_score": 0.87,
  "model_label": "defect",
  "heatmap_uri": "s3://lakehouse/scores/heatmaps/I-000123.png",
  "model_version": "patchcore-bottle-v1",
  "event_time": "2026-12-05T17:30:01Z"
}
```

## Tables PostgreSQL

Voir `docker/postgres/init.sql`. Les noms des contrôleurs (`inspectors.full_name`) ne sortent jamais de PostgreSQL.

## Couches du lakehouse (Delta Lake sur MinIO, bucket `lakehouse`)

| Couche | Chemin | Règles |
| --- | --- | --- |
| Bronze | `s3a://lakehouse/bronze/<source>/` | Données brutes, sans perte, + `_ingested_at` et `_source` |
| Silver | `s3a://lakehouse/silver/<table>/` | Typées, dédupliquées, jointes ; Great Expectations à l'entrée ; `inspector_id` remplacé par un hash salé |
| Gold | `s3a://lakehouse/gold/<table>/` | `quality_cube`, `lot_features`, `kpi_daily` ; réconciliation batch + speed |

## Indicateurs (calculés en Gold)

- **Défaut manqué** : `ground_truth = 'defect'` et décision finale `ok`.
- **Fausse alerte** : `ground_truth = 'ok'` et décision finale `defect`.
- **Désaccord** : `model_label <> human_label`.
