#!/usr/bin/env bash
# Vérifie les outils nécessaires pour construire et déployer rmx.nc
ok=1
check() { if command -v "$1" >/dev/null 2>&1; then echo "✓ $1"; else echo "✗ $1 manquant — $2"; ok=0; fi; }
check node "installer Node 22 : https://nodejs.org"
check git  "installer git"
check gh   "brew install gh puis gh auth login"
check codex "npm i -g @openai/codex"
if command -v node >/dev/null && [ "$(node -p 'process.versions.node.split(".")[0]')" -lt 20 ]; then echo "✗ Node ≥ 20 requis"; ok=0; fi
if npx --yes wrangler whoami 2>/dev/null | grep -q "logged in"; then echo "✓ Cloudflare connecté"; else echo "✗ Cloudflare — lancer : npx wrangler login"; ok=0; fi
[ $ok = 1 ] && echo "Tout est prêt." || { echo "Corrige les points ✗ puis relance."; exit 1; }
