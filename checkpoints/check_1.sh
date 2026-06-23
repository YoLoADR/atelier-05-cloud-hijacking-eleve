#!/usr/bin/env bash
# Checkpoint 1 (atelier 05) — petit QCM auto-corrigé sur l'intrusion VPS + pivot.
# Lance :  bash checkpoints/check_1.sh   et réponds par la lettre (a/b/c).
set -uo pipefail
if [ -t 1 ]; then G=$'\e[32m'; R=$'\e[31m'; B=$'\e[1m'; X=$'\e[0m'; else G=; R=; B=; X=; fi
score=0; total=3

ask() { # $1 question, $2 bonne réponse, $3 explication
  echo "${B}$1${X}"; read -r -p "Ta réponse (a/b/c) : " rep
  rep=$(printf '%s' "$rep" | tr '[:upper:]' '[:lower:]' | tr -d ' ')
  if [ "$rep" = "$2" ]; then echo "${G}✓ Correct.${X} $3"; score=$((score+1))
  else echo "${R}✗ Pas tout à fait.${X} $3"; fi
  echo
}

echo "== Checkpoint 1 — intrusion VPS & pivot cloud =="; echo
ask "1) Pourquoi une connexion SSH avec un credential leakué est-elle difficile à détecter ?
  a) parce qu'elle exploite une faille 0-day
  b) parce que le système te voit comme l'utilisateur légitime (Valid Accounts)
  c) parce qu'elle chiffre le trafic" "b" "Un identifiant valide = aucune anomalie technique : c'est la technique T1078 Valid Accounts."

ask "2) Qu'est-ce qu'un cron 'beacon' toutes les 5 min révèle ?
  a) une sauvegarde planifiée
  b) un implant C2 qui 'téléphone à la maison' (persistence)
  c) une mise à jour système" "b" "Le pattern régulier vers une URL externe est une signature de persistence/C2 automatisée."

ask "3) Une fois sur le VPS, à quoi sert le fichier service-account.json trouvé dans ~/.config/gcloud/ ?
  a) à configurer le serveur web
  b) c'est l'identité GCP : l'avoir = être ce compte de service (pivot cloud, sans MFA)
  c) à stocker les logs" "b" "La clé JSON EST l'identité du service account : pas de 2FA, elle ouvre le pivot vers GCP."

echo "${B}Score : $score/$total${X}"
if [ "$score" -eq "$total" ]; then echo "${G}Parfait — tu peux continuer.${X}"; exit 0
else echo "Relis le §🔴 du GUIDE-ELEVE (étapes 1-3) et réessaie."; exit 1; fi
