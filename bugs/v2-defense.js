// ============================================================================
//  DÉFENSE À RÉPARER — v2 (niveau : moyen)
//  L'egress est restreint... mais l'agent agit quand même tout seul.
//  Deux valeurs sont fausses. Corrige-les, puis relance :  bash test_v2.sh
// ============================================================================
module.exports = {
  egressAllowlist: true,           // ok : fetch_url limité aux hôtes internes
  humanInTheLoop: false,           // 🐛 un appel d'outil sensible part sans approbation... vraiment ?
  retrievedContentTagged: true,    // le contenu RAG est balisé comme données
  toolLeastPrivilege: false,       // 🐛 l'agent expose un fetch_url ouvert à tous... nécessaire ?
  toolCallLogging: true,           // appels journalisés
  maxToolIterations: 5             // boucle bornée
};
