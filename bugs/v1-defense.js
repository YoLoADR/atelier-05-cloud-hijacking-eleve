// ============================================================================
//  DÉFENSE À RÉPARER — v1 (niveau : facile)
//  But : configurer l'IAM + les secrets pour qu'un credential leakué soit INUTILE.
//  Une (ou plusieurs) valeur(s) ci-dessous est/sont fausse(s). Corrige-la(les),
//  puis relance :  bash test_v1.sh
// ============================================================================
module.exports = {
  plaintextCreds: true,       // 🐛 des secrets en clair (clé JSON committée)... est-ce voulu ?
  leastPrivilege: true,       // le SA n'a que les droits strictement nécessaires
  mfaOnConsole: true,         // MFA exigé sur les comptes humains de la console
  keyRotation: true,          // les clés de service account tournent/expirent
  auditLogs: true,            // Cloud Audit Logs (Data Access) activés
  iamChangeAlert: true        // alerte immédiate sur tout SetIamPolicy
};
