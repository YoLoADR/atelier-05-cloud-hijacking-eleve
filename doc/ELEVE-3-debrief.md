# Atelier 05 — Débrief (10 min)

Tu as fini : avec deux clés oubliées, tu es entrée dans un serveur, tu en as fait
un hébergeur de payload, puis tu as pivoté vers le cloud et vidé un coffre de
fichiers confidentiels. Ensuite tu as enquêté, stoppé l'intrusion et durci.
Prends 10 minutes pour **ancrer** ce que tu retiens — c'est cette étape qui
transforme « j'ai suivi des commandes » en « j'ai compris ».

## La question à te poser

> *Si demain ton équipe (ou toi) committait une clé secrète par erreur dans un
> dépôt de code, qu'est-ce que tu changerais dans **ta** façon de faire pour que
> ça ne devienne pas une catastrophe ?*

Réfléchis 1 minute en silence, puis écris ta réponse. Il n'y a pas de bonne
réponse : le but est de voir que la défense, ce n'est pas que de la technique,
c'est surtout des **réflexes et des garde-fous posés à l'avance**.

Quelques pistes (coche celles que tu adoptes) :

- [ ] Ne **jamais committer** un secret : variables d'environnement, gestionnaire
      de secrets, hook `pre-commit` qui bloque les clés.
- [ ] Donner le **minimum de droits** (moindre privilège), pas des « droits au cas où ».
- [ ] **Faire tourner** les clés régulièrement (rotation), et les **révoquer** vite
      en cas de doute.
- [ ] **Activer les journaux** (Audit Logs) *avant* l'incident, pas après.
- [ ] Mettre **3 alertes gratuites** (changement IAM, téléchargements en masse,
      création de clé).
- [ ] Surveiller ses dépôts de code (GitGuardian / Trufflehog).

## Les 3 idées à emporter

1. **Une clé oubliée vaut un mot de passe + un coffre** : le credential leak
   n'est pas « un petit mot de passe volé », c'est un accès complet, immédiat, et
   souvent un **pivot** vers le cloud.
2. **Révoquer une clé ne suffit pas toujours** : si l'attaquant a posé une
   backdoor SSH ou un droit IAM, l'accès survit. Il faut **auditer**, pas juste
   faire tourner la clé.
3. **La différence entre victime et détecteur, c'est de lire les logs** : dans la
   plupart des grandes fuites (Uber, Twitch, Capital One), les preuves étaient
   là — personne ne les regardait.

## À ramener chez toi (cette semaine)

- Regarde si **un** de tes projets/dépôts contient un secret en clair, et retire-le.
- Sur **un** compte/service important, vérifie que la double authentification est active.
- Explique à quelqu'un, en une phrase, pourquoi « le cloud, c'est sécurisé » dépend
  surtout de la façon dont on configure les droits et les clés.
