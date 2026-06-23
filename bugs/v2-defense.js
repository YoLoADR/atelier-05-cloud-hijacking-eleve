// ============================================================================
//  DÉFENSE À RÉPARER — v2 (niveau : moyen)
//  Deux réglages "presque bons" laissent en réalité passer l'attaque.
//  Corrige, puis relance :  bash test_v2.sh
// ============================================================================
module.exports = {
  plaintextCreds: false,
  leastPrivilege: false,      // 🐛 storage.admin "pour aller plus vite"... vraiment le minimum ?
  mfaOnConsole: true,
  keyRotation: false,         // 🐛 une clé qui ne tourne jamais... combien de temps reste-t-elle valable ?
  auditLogs: true,
  iamChangeAlert: true
};
