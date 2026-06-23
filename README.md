# Atelier 05 — Cloud Hijacking : VPS compromis → prise de contrôle GCP (élève)

> ⚠️ **Cadre pédagogique défensif.** On apprend à se protéger. Les **seules cibles
> autorisées** sont le laboratoire de Yohann : le VPS de lab `109.199.97.174` et le
> projet cloud de lab `soluvia-cloud-lab`. On ne touche à **rien d'autre** — en
> particulier **jamais** un vrai serveur, un vrai compte cloud, ou l'IP de prod.

Ce dépôt contient **tout ce dont tu as besoin côté élève** pour jouer l'atelier #05.
Le serveur que tu attaques tourne sur le **lab de Yohann** : tu l'atteins par SSH et
par son IP, tu n'as **rien à déployer**.

## Prérequis (sur ta VM Linux)

```bash
sudo apt update && sudo apt install -y curl openssh-client python3 git nodejs
```
- `curl` + `ssh` → reconnaissance du VPS, dépôt du payload, audit des logs.
- `nodejs` → exercice « Bug Hunt » de la phase défense (`bugs/`).
- `python3` → mise en forme des réponses du « juge IA » / « forensic IA ».
- `git` → cloner ce dépôt.

`gcloud` (Google Cloud CLI) s'installe **pendant** l'atelier, sur ta VM — la
procédure exacte est dans `doc/GUIDE-ELEVE.md` (pré-vol). **Pas de Mac requis.**

## Démarrer

```bash
git clone <URL_DE_CE_DEPOT> atelier-05
cd atelier-05

# 1) Pré-vol : vérifie que tes outils + le lab répondent
bash scripts/check_atelier_ready.sh 05        # doit afficher « Tout est prêt »

# 2) Lis le scénario et le vocabulaire
less doc/ELEVE-1-avant-latelier.md

# 3) Ouvre ta mission et suis-la
less doc/GUIDE-ELEVE.md
```

## Ce qu'il y a dans ce dépôt

| Dossier / fichier | À quoi ça sert |
|---|---|
| `doc/GUIDE-ELEVE.md` | **Ta mission** : attaque (VPS → GCP) → défense → audit |
| `doc/ELEVE-1-avant-latelier.md` | Le scénario Soluvia + le vocabulaire à connaître avant |
| `doc/ELEVE-3-debrief.md` | À ouvrir **à la fin** pour clore l'atelier |
| `bugs/` | Le **Bug Hunt** de la défense : configs cloud cassées à réparer (`node`) |
| `checkpoints/` | Tes auto-évaluations (`check_1.sh`, `check_final.sh`, `llm-judge.md`) |
| `scripts/ioc-export.sh` | Collecte tous les IOC pour la phase **forensic IA** |
| `scripts/check_atelier_ready.sh` | Le **pré-vol** (outils + lab joignable) |

## Bon à savoir

- **Tu n'as pas besoin de clé API.** Le « juge IA » et le « forensic IA » sont
  hébergés par le lab (`https://forensic-ia.109-199-97-174.sslip.io`) : tu envoies
  ton texte, le lab répond. Aucune clé n'est (ni ne doit être) stockée dans ce dépôt.
- **Le durcissement et le containment root** (pare-feu, services système) sont joués
  par Yohann. Toi (compte `lab-red`), tu fais la reconnaissance, l'attaque, le forensic
  en lecture, et le **Bug Hunt** (`bugs/`).

> 🔒 Le mot de passe SSH, le contenu du fichier « jackpot » et l'IP de l'attaquant
> (pour l'enquête) ne sont **écrits nulle part** ici : c'est **ta preuve à conquérir**.
> Quand tu les obtiens, montre-les à Yohann.
