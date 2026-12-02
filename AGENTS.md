# Instructions pour Codex — projet rmx.nc

Tu construis et déploies **rmx.nc**, boutique en ligne d'électronique en Nouvelle-Calédonie. Le propriétaire n'est pas développeur : explique en français simple, une phrase par décision.

## Méthode
1. Lis `brief/BRIEF.md` avant tout.
2. Ouvre `ROADMAP.md`, prends la **première étape non cochée**, et seulement celle-là.
3. Avant de coder une étape, lis le skill concerné dans `.agents/skills/<nom>/SKILL.md`.
4. Termine chaque étape par : build OK (`npm run build`), vérification du critère « Fini quand », case cochée `[x]`, commit `etape-N: <résumé>`.
5. Aux étapes marquées 🧑 VALIDATION, arrête-toi et demande l'accord avant de continuer.

## Stack (ne pas changer sans accord)
- Astro + TypeScript, Tailwind CSS, adaptateur `@astrojs/cloudflare`.
- Cloudflare Pages (projet `rmx-nc`), D1 (`rmx-db`), Turnstile, Email Routing.
- Catalogue : `src/content/produits/` (Markdown/JSON) généré depuis un CSV par `scripts/import-catalogue.mjs`.
- Pas de framework lourd côté client ; îlots Astro seulement pour le panier.

## Règles Nouvelle-Calédonie
- Prix en **XPF** entiers, format `12 900 F`. Afficher « TTC, TGC incluse ». Taux TGC dans `src/config.ts` (défaut 22 % électronique — à confirmer par le propriétaire).
- Livraison : Nouméa / Grand Nouméa / Brousse / Îles, tarifs dans `src/config.ts`. Retrait en magasin possible.
- Mentions légales : RIDET, adresse, CGV adaptées NC. Laisser des `TODO(rmx)` visibles si l'info manque, ne jamais inventer.

## Sécurité
- Aucun secret dans le dépôt. Variables via `wrangler secret put` ou secrets GitHub.
- Ne jamais exécuter `wrangler d1 execute --remote` destructif, supprimer un projet ou modifier le DNS sans accord.
- Valider côté serveur toute entrée de formulaire ; Turnstile sur commande et contact.

## Qualité
- Lighthouse mobile ≥ 90 (perf, accessibilité, SEO). Images en WebP, `loading="lazy"`.
- SEO : `title`/`description` par page, `sitemap.xml`, `robots.txt`, données structurées `Product` et `LocalBusiness`.
- Code minimal, lisible, commenté en français uniquement là où ce n'est pas évident.
