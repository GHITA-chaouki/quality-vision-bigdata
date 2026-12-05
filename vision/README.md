# Vision (rôle B)

- Téléchargement de MVTec AD dans `data/mvtec/` (jamais commité).
- Entraînement PatchCore (PaDiM en comparaison) avec PyTorch, OpenCV, Albumentations.
- Service d'inférence : lit `qc.images`, publie le score et la carte de chaleur dans `qc.scores`.
- Suivi des expériences dans MLflow (`http://localhost:5000`).

Commencer par 2 ou 3 catégories (ex. `bottle`, `screw`, `metal_nut`) avant d'élargir.
