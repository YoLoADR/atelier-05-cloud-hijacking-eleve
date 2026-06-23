#!/usr/bin/env bash
# Checkpoint final (atelier 05) — QCM auto-corrigé sur toute la chaîne.
# Lance :  bash checkpoints/check_final.sh
set -uo pipefail
if [ -t 1 ]; then G=$'\e[32m'; R=$'\e[31m'; B=$'\e[1m'; X=$'\e[0m'; else G=; R=; B=; X=; fi
score=0; total=5
ask() { echo "${B}$1${X}"; read -r -p "Ta réponse (a/b/c) : " rep
  rep=$(printf '%s' "$rep" | tr '[:upper:]' '[:lower:]' | tr -d ' ')
  if [ "$rep" = "$2" ]; then echo "${G}✓${X} $3"; score=$((score+1)); else echo "${R}✗${X} $3"; fi; echo; }

echo "== Checkpoint final — atelier 05 =="; echo
ask "1) D'où vient le credential leak dans ce scénario ?
  a) un bruteforce du mot de passe
  b) une clé committée par erreur sur un repo GitHub, indexée par un bot
  c) un email de phishing" "b" "Credential leak = exposition involontaire (GitHub), pas un mot de passe deviné."
ask "2) Pourquoi révoquer la clé JSON GCP ne suffit-il PAS toujours ?
  a) parce que la clé se régénère seule
  b) parce que l'attaquant a pu s'ajouter un binding IAM permanent (persistence)
  c) parce que GCP n'a pas de révocation" "b" "Si l'escalade IAM a réussi, l'accès survit à la rotation de clé : il faut auditer l'IAM."
ask "3) En forensic auth.log, quelle ligne désigne l'attaquant ?
  a) la rafale de 'Failed password' (= bruit Internet des bots)
  b) la ligne 'Accepted password' (qui a RÉUSSI à entrer)
  c) la première ligne du fichier" "b" "On pivote depuis 'Accepted password' : qui a réussi, pas qui a le plus essayé."
ask "4) Quelle est la cause racine qui rend ce service account exfiltrable de TOUS les buckets ?
  a) un mot de passe faible
  b) un rôle trop large (storage.admin au lieu de storage.objectViewer) — moindre privilège non respecté
  c) l'absence de HTTPS" "b" "Le 'droit au cas où' transforme une lecture en contrôle total : viole le moindre privilège."
ask "5) Sans Cloud Audit Logs activés, que se passe-t-il lors de l'exfiltration ?
  a) GCP bloque le téléchargement
  b) l'exfiltration ne laisse aucune trace exploitable (invisible)
  c) un email est envoyé automatiquement" "b" "Les Data Access Logs ne sont pas actifs par défaut : sans eux, pas de forensic possible."

echo "${B}Score : $score/$total${X}"
pct=$(( score * 100 / total ))
if [ "$pct" -ge 80 ]; then echo "${G}≥ 80% — file au 🏆 Bonus !${X}"; exit 0
elif [ "$pct" -lt 60 ]; then echo "< 60% — fais le ⚡ Sprint pour consolider."; exit 1
else echo "Entre 60 et 80% — relis les points ratés, puis Bonus."; exit 0; fi
