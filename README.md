# rmx.nc — kit de déploiement de A à Z avec Codex

Ce dépôt ne contient pas (encore) le site : il contient **tout ce qu'il faut pour que Codex le construise et le mette en ligne sur `rmx.nc`**, étape par étape, en partant de zéro.

rmx.nc = boutique en ligne d'électronique en Nouvelle-Calédonie (prix en XPF, TGC, livraison Nouméa / Brousse / Îles).

## Démarrer (5 minutes)

1. Cloner : `git clone https://github.com/adrienbock-sys/rmx-nc-kit && cd rmx-nc-kit`
2. Vérifier les prérequis : `./scripts/check-prereqs.sh`
3. Ouvrir le dossier dans Codex (CLI `codex`, app ou extension IDE).
4. Écrire à Codex : **« Lis AGENTS.md puis lance l'étape suivante de ROADMAP.md »**.
5. Répéter la phrase à chaque étape. Codex coche la roadmap et s'arrête à chaque point de validation humaine.

## Contenu

| Fichier | Rôle |
| --- | --- |
| `AGENTS.md` | Règles que Codex suit (stack, sécurité, style) |
| `ROADMAP.md` | Les 10 étapes, de la page blanche au site en production |
| `brief/BRIEF.md` | Ce qu'est rmx.nc : offre, clients, marques, ton, contraintes NC |
| `brief/produits-exemple.csv` | Format du catalogue (à remplacer par le vrai) |
| `.agents/skills/` | Savoir-faire réutilisables : déploiement Cloudflare, catalogue, commande |
| `.github/workflows/deploy.yml` | Mise en ligne automatique à chaque push sur `main` |
| `scripts/check-prereqs.sh` | Vérifie node, git, gh, wrangler, connexion Cloudflare |

## Stack retenue

Astro (site rapide, SEO) + Cloudflare Pages (le domaine `rmx.nc` est déjà chez Cloudflare) + D1 (commandes) + Turnstile (anti-spam). Paiement : commande + paiement à la livraison / virement en V1, carte bancaire en V2 (voir ROADMAP étape 8).

## Secrets à créer (jamais dans le code)

Dans GitHub → Settings → Secrets → Actions :
- `CLOUDFLARE_API_TOKEN` (droits : Pages Edit, D1 Edit, DNS Edit sur rmx.nc)
- `CLOUDFLARE_ACCOUNT_ID`
