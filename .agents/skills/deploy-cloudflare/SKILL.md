---
name: deploy-cloudflare
description: Déployer le site Astro rmx.nc sur Cloudflare Pages, créer la base D1, brancher le domaine rmx.nc. Utiliser aux étapes 4, 7 et 9 de la roadmap.
---
1. `npx wrangler whoami` — si non connecté : `npx wrangler login` (le propriétaire valide dans son navigateur).
2. Créer le projet une seule fois : `npx wrangler pages project create rmx-nc --production-branch main`.
3. Déployer : `npm run build && npx wrangler pages deploy dist --project-name rmx-nc`.
4. D1 : `npx wrangler d1 create rmx-db`, reporter l'id dans `wrangler.toml` (`[[d1_databases]] binding = "DB"`), schéma dans `db/schema.sql`, appliquer avec `npx wrangler d1 execute rmx-db --remote --file db/schema.sql` (création seulement).
5. Secrets : `npx wrangler pages secret put TURNSTILE_SECRET --project-name rmx-nc` (idem clés e-mail).
6. Domaine (🧑 accord obligatoire) : tableau de bord Pages → Custom domains → `rmx.nc` puis `www.rmx.nc`; ajouter une règle de redirection www → apex.
7. Vérifier : `curl -sI https://rmx.nc | head -1` doit renvoyer 200.
