# Checkpoint « juge IA » — fais évaluer ton explication

## Le plus simple — le « juge IA » du lab (depuis ta VM, sans clé API)

Le lab héberge un juge IA. Tu envoies ton explication, il te renvoie une note /9.
**Aucune clé API n'est nécessaire sur ta machine** (elle reste côté serveur) :

```bash
curl -s https://forensic-ia.109-199-97-174.sslip.io/juge \
  -H 'Content-Type: application/json' \
  -d "{\"explication\": \"$(cat <<'EOF'
écris ici, avec tes mots : comment un credential leakué t'a donné accès au VPS,
comment tu as pivoté vers GCP avec la clé de service account, ce que tu as
exfiltré, et pourquoi révoquer une seule clé ne suffit pas toujours.
EOF
)\"}" | python3 -c 'import sys,json;print(json.load(sys.stdin)["evaluation"])'
```

> Ou ouvre simplement <https://forensic-ia.109-199-97-174.sslip.io> dans ton
> navigateur et colle ton explication dans le 1er encadré.

## Variante manuelle (si tu as déjà un copilote Claude/ChatGPT)

Copie-colle ce prompt dans ton copilote, en remplaçant `[…]` par TON explication :

```
Tu es un examinateur sévère de cybersécurité cloud. Voici mon explication de
l'atelier "cloud hijacking" (VPS compromis → prise de contrôle GCP) :

"[écris ici, avec tes mots : comment un credential leakué t'a donné accès au VPS,
comment tu as pivoté vers GCP avec la clé de service account, ce que tu as
exfiltré, et pourquoi révoquer une seule clé ne suffit pas toujours]"

Évalue-la sur 3 critères, note chacun /3 et liste précisément ce qui manque ou
est inexact (ne sois pas complaisant) :
1. Le mécanisme du credential leak (vs bruteforce) est-il bien compris ?
2. Le pivot VPS → GCP via la clé JSON (identité sans MFA) est-il bien décrit ?
3. Au moins 2 défenses correctes sont-elles citées (moindre privilège, rotation,
   audit logs, alertes IAM…) avec ce qu'elles bloquent ou détectent ?

Termine par : "Score /9" et une phrase d'amélioration.
```

> Objectif : si tu obtiens **< 6/9**, relis le §🔵 du guide et réessaie. Savoir
> *expliquer*, c'est la preuve que tu as compris (pas juste exécuté).
