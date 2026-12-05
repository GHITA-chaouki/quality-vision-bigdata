# Application de validation humaine (rôle C)

- `backend/` : FastAPI, authentification JWT, rôles `controleur`, `responsable`, `admin`. Lit les inspections et écrit les décisions dans PostgreSQL (captées ensuite par Debezium).
- `frontend/` : React + TypeScript + Tailwind. File d'inspection, image avec carte de chaleur, boutons conforme / défectueux, type de défaut.
