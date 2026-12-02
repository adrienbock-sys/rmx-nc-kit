---
name: commande
description: Panier, formulaire de commande, stockage D1 et e-mails de confirmation pour rmx.nc. Utiliser aux étapes 5 et 8.
---
- Panier : îlot Astro, `localStorage` (`rmx-panier`), recalcul des prix côté serveur depuis le catalogue (ne jamais faire confiance au prix du client).
- Endpoint `src/pages/api/commande.ts` : vérifie Turnstile, valide (zod), calcule total + livraison depuis `src/config.ts`, insère dans D1 (`commandes`, `lignes`), renvoie un numéro `RMX-AAAAMMJJ-XXXX`.
- E-mails : via un service transactionnel (Resend/Brevo, clé en secret) au vendeur et au client.
- Schéma `db/schema.sql` : commandes(id, numero, cree_le, nom, telephone, email, commune, mode_livraison, total_xpf, statut), lignes(commande_id, sku, nom, prix_xpf, quantite).
- Statuts : nouvelle → confirmée → livrée / annulée.
