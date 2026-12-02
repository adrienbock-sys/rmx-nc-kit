# Roadmap rmx.nc — de zéro à la production

Codex : fais une étape à la fois, coche-la, commit, puis attends « étape suivante ».

- [ ] **0. Prérequis** — `./scripts/check-prereqs.sh` passe ; `wrangler whoami` montre le compte qui gère rmx.nc.
  Fini quand : le script affiche « Tout est prêt ».
- [ ] **1. Squelette** — `npm create astro@latest` (vide, TS strict), Tailwind, adaptateur Cloudflare, `src/config.ts` (TGC, livraison, coordonnées).
  Fini quand : `npm run build` passe et la page d'accueil s'affiche en local.
- [ ] **2. Identité** — palette, typo, logo texte, header (recherche, panier), footer (contact, mentions). Ton défini dans le brief.
  Fini quand : 🧑 VALIDATION capture d'écran mobile + desktop approuvée.
- [ ] **3. Catalogue** — skill `catalogue` : import CSV → collection Astro, pages catégorie, fiche produit, recherche, filtres (marque, prix, dispo).
  Fini quand : les produits de `brief/produits-exemple.csv` ont chacun leur page.
- [ ] **4. Premier déploiement** — skill `deploy-cloudflare` : projet Pages `rmx-nc`, déploiement de prévisualisation `*.pages.dev`.
  Fini quand : l'URL `.pages.dev` répond 200.
- [ ] **5. Panier et commande** — skill `commande` : panier (localStorage), formulaire (nom, téléphone, commune, livraison/retrait), Turnstile, enregistrement D1, e-mail au vendeur et au client.
  Fini quand : une commande test arrive en base et par e-mail.
- [ ] **6. Pages légales et SEO** — CGV, mentions légales, confidentialité, livraison & retours, sitemap, robots, JSON-LD.
  Fini quand : aucun lien cassé ; 🧑 VALIDATION textes légaux relus.
- [ ] **7. Domaine** — brancher `rmx.nc` et `www.rmx.nc` (redirection vers l'apex) sur le projet Pages, HTTPS.
  Fini quand : 🧑 VALIDATION avant toute modif DNS, puis `https://rmx.nc` répond 200.
- [ ] **8. Paiement (V2)** — proposer 2 options adaptées NC (passerelle d'une banque locale type PayZen/Lyra, ou Stripe si compte éligible) avec coûts ; n'implémenter qu'après choix.
  Fini quand : 🧑 VALIDATION du prestataire, paiement test réussi.
- [ ] **9. Automatisation et suivi** — CI GitHub (`deploy.yml`) active, analytics Cloudflare, sauvegarde D1 hebdo, page `/admin` protégée (Cloudflare Access) listant les commandes.
  Fini quand : un push sur `main` met le site à jour sans intervention.
- [ ] **10. Lancement** — Lighthouse ≥ 90, test commande réelle, checklist de lancement dans `docs/lancement.md`.
  Fini quand : 🧑 VALIDATION « on ouvre ».
