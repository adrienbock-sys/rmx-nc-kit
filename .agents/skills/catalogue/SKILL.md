---
name: catalogue
description: Importer et maintenir le catalogue produits rmx.nc depuis un CSV (colonnes sku,nom,categorie,marque,prix_xpf,stock,image,description). Utiliser à l'étape 3 et à chaque mise à jour des produits.
---
- `scripts/import-catalogue.mjs <fichier.csv>` écrit un JSON par produit dans `src/content/produits/<sku>.json`; schéma zod dans `src/content/config.ts` (prix entier ≥ 0, stock entier).
- Slug = nom en kebab-case sans accents + sku. Image absente → visuel neutre généré.
- Dispo : stock > 0 « En stock à Nouméa », sinon « Sur commande ».
- Prix affiché via `formatXPF(n)` → `12 900 F`.
- Mise à jour courante : le propriétaire remplace le CSV, lance le script, commit → la CI déploie.
