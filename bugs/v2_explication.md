# Explication — Bug Hunt v2 (à lire APRÈS avoir cherché)

## Les défauts

1. `leastPrivilege: false` — le service account a `roles/storage.admin` (lire,
   écrire, supprimer, gérer les permissions de **tous** les buckets) alors qu'il
   ne lui faut que `roles/storage.objectViewer` sur **un seul** bucket. C'est le
   « droit au cas où » de Romain : il transforme une simple lecture en contrôle
   total du stockage.
2. `keyRotation: false` — une clé de service account GCP n'expire pas par défaut.
   Sans rotation, la clé leakuée reste **valable indéfiniment** : c'est pour ça
   qu'un secret exposé 30 secondes peut être réutilisé des mois plus tard.

## La correction

```js
leastPrivilege: true,
keyRotation: true
```

## Vrai / Faux

1. `storage.objectViewer` permet quand même de supprimer des fichiers. → **Faux** (il ne donne que la lecture des objets).
2. Faire tourner les clés régulièrement réduit la fenêtre d'exploitation d'un leak. → **Vrai**.
3. Le moindre privilège empêche le *leak* lui-même. → **Faux** (il limite l'*impact* du leak, il ne l'empêche pas).
