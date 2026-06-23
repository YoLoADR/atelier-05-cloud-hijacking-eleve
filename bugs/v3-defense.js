// ============================================================================
//  DÉFENSE À RÉPARER — v3 (niveau : subtil)
//  Tout a l'air verrouillé côté accès... et pourtant l'attaque resterait
//  invisible et son escalade indétectable. Trouve les réglages qui manquent.
//  Corrige, puis relance :  bash test_v3.sh
// ============================================================================
module.exports = {
  plaintextCreds: false,
  leastPrivilege: true,
  mfaOnConsole: true,
  keyRotation: true,
  auditLogs: false,           // 🐛 "les logs coûtent / on verra plus tard"... le piège classique
  iamChangeAlert: false       // 🐛 sans alerte IAM, une escalade de privilèges passe inaperçue
};
