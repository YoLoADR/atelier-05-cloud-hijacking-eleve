// check.js — vérificateur partagé du Bug Hunt atelier 05 (cloud hijacking).
// Usage : node check.js <fichier-config.js>
// Vérifie qu'une config IAM/secrets bloque réellement le scénario de l'atelier :
// credential leak → pivot GCP → exfiltration → persistence IAM.
const path = require('path');
const file = process.argv[2];
if (!file) { console.error('usage: node check.js <config.js>'); process.exit(2); }
let c;
try { c = require(path.resolve(file)); }
catch (e) { console.log('❌ Impossible de lire la config : ' + e.message); process.exit(1); }

const problems = [];

// 1. Secrets en clair dans le code / les buckets (cause racine du leak)
if (c.plaintextCreds !== false)
  problems.push("plaintextCreds doit être false — un secret en clair (clé JSON committée, backup-credentials.txt dans un bucket) est la cause racine du leak.");

// 2. Moindre privilège : pas de storage.admin/editor là où objectViewer suffit
if (c.leastPrivilege !== true)
  problems.push("leastPrivilege doit être true — un service account avec 'storage.admin' au lieu de 'storage.objectViewer' ouvre l'écriture/suppression de tous les buckets.");

// 3. MFA sur la console (la clé JSON n'a pas de MFA ; on protège au moins la console humaine)
if (c.mfaOnConsole !== true)
  problems.push("mfaOnConsole doit être true — sans MFA sur les comptes humains de la console, une compromission d'identité ne rencontre aucun second facteur.");

// 4. Rotation des clés : une clé qui ne tourne jamais reste valable indéfiniment
if (c.keyRotation !== true)
  problems.push("keyRotation doit être true — une clé de service account qui n'expire/ne tourne jamais reste exploitable des mois après un leak.");

// 5. Audit/Data Access Logs : sans logs activés, l'exfiltration est invisible
if (c.auditLogs !== true)
  problems.push("auditLogs doit être true — sans Cloud Audit Logs (Data Access), l'exfiltration depuis le bucket ne laisse aucune trace exploitable.");

// 6. Alerte sur changement IAM : détecter une escalade de privilèges en temps réel
if (c.iamChangeAlert !== true)
  problems.push("iamChangeAlert doit être true — sans alerte sur SetIamPolicy, une escalade IAM (binding ajouté par l'attaquant) passe inaperçue.");

if (problems.length === 0) {
  console.log('✅ PASS — la config tient : un credential leakué serait inutile (pivot/exfil/persistence bloqués ou détectés).');
  process.exit(0);
}
console.log('❌ ÉCHEC — la config ne tient pas encore :');
for (const p of problems) console.log('  - ' + p);
process.exit(1);
