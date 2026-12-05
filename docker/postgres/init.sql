-- Schéma initial de la base applicative. Debezium capte ces tables en CDC.
-- Contrat partagé : voir docs/schemas.md avant toute modification.

CREATE TABLE IF NOT EXISTS production_lines (
    line_id      TEXT PRIMARY KEY,
    site         TEXT NOT NULL,
    product_type TEXT NOT NULL          -- catégorie MVTec (bottle, screw, ...)
);

CREATE TABLE IF NOT EXISTS lots (
    lot_id      TEXT PRIMARY KEY,
    line_id     TEXT NOT NULL REFERENCES production_lines(line_id),
    team        TEXT NOT NULL,
    started_at  TIMESTAMPTZ NOT NULL,
    ended_at    TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS inspectors (
    inspector_id TEXT PRIMARY KEY,      -- pseudonymisé dès Silver
    full_name    TEXT NOT NULL,         -- ne quitte jamais cette base
    team         TEXT NOT NULL,
    role         TEXT NOT NULL CHECK (role IN ('controleur', 'responsable', 'admin'))
);

CREATE TABLE IF NOT EXISTS inspections (
    inspection_id  TEXT PRIMARY KEY,
    part_id        TEXT NOT NULL,
    lot_id         TEXT NOT NULL REFERENCES lots(lot_id),
    image_uri      TEXT NOT NULL,       -- s3://lakehouse/raw/images/...
    anomaly_score  DOUBLE PRECISION,
    model_label    TEXT CHECK (model_label IN ('ok', 'defect')),
    model_version  TEXT,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS decisions (
    decision_id    TEXT PRIMARY KEY,
    inspection_id  TEXT NOT NULL REFERENCES inspections(inspection_id),
    inspector_id   TEXT NOT NULL REFERENCES inspectors(inspector_id),
    human_label    TEXT NOT NULL CHECK (human_label IN ('ok', 'defect')),
    defect_type    TEXT,
    decision_ms    INTEGER,             -- temps de décision
    decided_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Debezium a besoin d'une publication pour le décodage logique (pgoutput)
CREATE PUBLICATION dbz_publication FOR TABLE production_lines, lots, inspectors, inspections, decisions;
