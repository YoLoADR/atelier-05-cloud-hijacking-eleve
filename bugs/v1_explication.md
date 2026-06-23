# Explication — Bug Hunt v1 (à lire APRÈS avoir cherché)

## Le défaut

`plaintextCreds: true`. Avec ce réglage, des secrets (la clé de service account
GCP, le fichier `backup-credentials.txt`) vivent **en clair** dans un endroit
accessible : un repo Git, le home d'un compte SSH, un bucket non protégé. C'est
exactement la **cause racine** de tout l'atelier : Romain a committé sa clé sur
GitHub, un bot l'a indexée, et l'attaquant s'en est servi des semaines plus tard.

## La correction

```js
plaintextCreds: false
```

On ne stocke plus de secret en clair : on passe par un gestionnaire de secrets
(Secret Manager, Vault), des variables d'environnement injectées au déploiement,
et un hook `pre-commit` qui refuse tout commit contenant un pattern de clé.

## Vrai / Faux (vérifie ta compréhension)

1. Supprimer le fichier d'un commit suffit à annuler le leak. → **Faux** (l'historique Git et les bots d'indexation l'ont déjà capturé).
2. Un secret en clair dans un repo *privé* n'est pas un risque. → **Faux** (un repo peut devenir public par erreur, et tout collaborateur compromis y a accès).
3. Un hook pre-commit qui bloque les patterns de clé API réduit le risque de leak. → **Vrai**.
