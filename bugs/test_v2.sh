#!/usr/bin/env bash
# Bug Hunt atelier 05 — test v2. Rejoue (en local, hors-ligne) la logique de
# l'attaque cloud contre ta config IAM/secrets. Vert seulement si l'attaque
# serait bloquée ou détectée.
cd "$(dirname "$0")"
node check.js v2-defense.js
