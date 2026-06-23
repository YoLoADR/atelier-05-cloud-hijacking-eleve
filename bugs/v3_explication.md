# Explication — Bug Hunt v3 (à lire APRÈS avoir cherché)

## Les défauts (subtils)

1. `auditLogs: false` — les Cloud Audit Logs « Data Access » ne sont **pas
   activés par défaut** sur GCP (notamment en free tier). Résultat : l'attaquant
   liste et télécharge tout le bucket… et il n'existe **aucune trace** de
   l'exfiltration. Le forensic de la manip bleue n'a rien à lire.
2. `iamChangeAlert: false` — sans alerte sur `SetIamPolicy`, une escalade de
   privilèges (l'attaquant qui s'ajoute un binding `roles/editor`) passe
   totalement inaperçue. C'est le réglage qui manque vraiment ici : la
   persistence IAM est silencieuse.

## La correction

```js
auditLogs: true,
iamChangeAlert: true
```

## Pourquoi c'est « subtil »

Les accès peuvent être parfaitement verrouillés (pas de secret en clair, moindre
privilège, MFA, rotation) et **pourtant** une compromission peut durer des
semaines : si personne ne **journalise** ni n'**alerte**, l'attaque est invisible.
La vraie parade n'est pas seulement d'empêcher — c'est de **détecter** : Audit
Logs activés + alertes (changement IAM, téléchargements en masse, création de
clé) coûtent 0 € et transforment « victime » en « détecteur ».

## Vrai / Faux

1. Si les accès sont bien verrouillés, inutile d'activer les logs. → **Faux** (sans logs, une compromission réussie reste invisible).
2. Les Data Access Logs sont activés par défaut sur GCP. → **Faux** (il faut les activer explicitement).
3. Une alerte sur `SetIamPolicy` permet de détecter une tentative de persistence IAM en temps réel. → **Vrai**.
