#!/bin/bash
# ioc-export.sh — Collecte tous les IOC de l'atelier Cloud Hijacking
#
# Usage : bash ioc-export.sh > /tmp/ioc-export.txt
# Ou   : sudo bash ioc-export.sh  (pour accéder aux logs system)
#
# Output : fichier texte structuré, prêt à être collé dans ChatGPT/Claude
# avec le prompt ANSSI PRIS (voir doc/manip-bleu.md)

set -uo pipefail

AUTH_LOG="/var/log/auth.log"
# Le port 80 est servi par CADDY (pas nginx) → access-log Caddy au format JSON.
CADDY_LOG="/var/log/caddy/access.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "════════════════════════════════════════════════════════════════════"
echo "  EXPORT IOC — Atelier Cloud Hijacking Soluvia"
echo "  Généré le : $TIMESTAMP"
echo "  VPS : 109.199.97.174 (Contabo — propriété du formateur)"
echo "════════════════════════════════════════════════════════════════════"
echo ""

# ── Section 1 : Tentatives d'authentification SSH ────────────────────────────
echo "=== [1] TENTATIVES SSH ÉCHOUÉES (auth.log) ==="
if [[ -r "$AUTH_LOG" ]]; then
    grep "Failed password" "$AUTH_LOG" 2>/dev/null | tail -30 || echo "(aucune)"
else
    echo "(auth.log non lisible — lancer avec sudo)"
fi
echo ""

# ── Section 2 : Connexions SSH réussies ──────────────────────────────────────
echo "=== [2] CONNEXIONS SSH RÉUSSIES (auth.log) ==="
if [[ -r "$AUTH_LOG" ]]; then
    grep "Accepted password" "$AUTH_LOG" 2>/dev/null || echo "(aucune)"
else
    echo "(auth.log non lisible — lancer avec sudo)"
fi
echo ""

# ── Section 3 : Accès web suspects (payloads, usurpation, beacon) ────────────
echo "=== [3] ACCÈS WEB SUSPECTS (access-log Caddy) ==="
if [[ -r "$CADDY_LOG" ]]; then
    grep -E "payloads|soluvia-secure|c2/beacon" "$CADDY_LOG" 2>/dev/null | tail -20 || echo "(aucun)"
else
    echo "(access-log Caddy non lisible — lancer le setup formateur)"
fi
echo ""

# ── Section 4 : Pattern cron beacon (toutes les 5 min) ───────────────────────
echo "=== [4] PATTERN BEACON CRON (intervalle 5 min) ==="
if [[ -r "$CADDY_LOG" ]]; then
    BEACON_HITS=$(grep -c "c2/beacon" "$CADDY_LOG" 2>/dev/null || echo 0)
    echo "Nombre total d'appels /c2/beacon.php détectés : $BEACON_HITS"
    echo "(un beacon toutes les ~5 min ⇒ régularité = signature C2)"
else
    echo "(access-log Caddy non lisible)"
fi
echo ""

# ── Section 5 : Services de persistence ──────────────────────────────────────
echo "=== [5] SERVICES SYSTEMD SUSPECTS ==="
systemctl list-units --type=service --state=running 2>/dev/null | grep -v "^$" | grep -v "UNIT" | grep -E "sys-updater|lab-" || echo "(aucun service suspect détecté)"
echo ""

# ── Section 6 : Crontabs suspects ────────────────────────────────────────────
echo "=== [6] CRONTABS ==="
for user in $(cut -d: -f1 /etc/passwd); do
    CRON=$(crontab -u "$user" -l 2>/dev/null)
    if [[ -n "$CRON" ]]; then
        echo "--- User: $user ---"
        echo "$CRON"
    fi
done
echo ""

# ── Section 7 : Fichiers suspects dans le webroot (servi par Caddy) ──────────
echo "=== [7] FICHIERS SUSPECTS DANS /var/www/html/ ==="
find /var/www/html/ -type f 2>/dev/null | grep -E "\.sh$|\.bin$|\.php$|beacon|payload|secure" || echo "(aucun fichier suspect)"
echo ""

# ── Section 8 : Authorized_keys actifs ───────────────────────────────────────
echo "=== [8] AUTHORIZED_KEYS ==="
for home in /home/* /root; do
    KEY_FILE="$home/.ssh/authorized_keys"
    if [[ -f "$KEY_FILE" ]]; then
        echo "--- $KEY_FILE ---"
        cat "$KEY_FILE" 2>/dev/null || echo "(non lisible)"
    fi
done
echo ""

# ── Section 9 : Résumé IP sources uniques (pour le rapport) ─────────────────
echo "=== [9] RÉSUMÉ IP SOURCES UNIQUES ==="
if [[ -r "$AUTH_LOG" ]]; then
    echo "IPs avec tentatives d'authentification :"
    grep "Failed password" "$AUTH_LOG" 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' | sort | uniq -c | sort -rn | head -5 || echo "(aucune)"
fi
echo ""

echo "════════════════════════════════════════════════════════════════════"
echo "  FIN DE L'EXPORT IOC"
echo ""
echo "  Prochaine étape — fais générer un brouillon de rapport par le Forensic-IA"
echo "  du lab (depuis ta VM, SANS clé API). Enregistre cet export puis envoie-le :"
echo ""
echo "    bash ioc-export.sh > /tmp/ioc-export.txt"
echo "    curl -s https://forensic-ia.109-199-97-174.sslip.io/forensic \\"
echo "      -H 'Content-Type: application/json' \\"
echo "      --data-binary \"\$(python3 -c 'import json,sys;print(json.dumps({\"ioc\":open(\"/tmp/ioc-export.txt\").read()}))')\" \\"
echo "      | python3 -c 'import sys,json;print(json.load(sys.stdin)[\"rapport\"])'"
echo ""
echo "  Puis CRITIQUE le rapport : repère ses approximations / hallucinations."
echo "  (alternative : coller le contenu dans ton propre ChatGPT/Claude)"
echo "════════════════════════════════════════════════════════════════════"
