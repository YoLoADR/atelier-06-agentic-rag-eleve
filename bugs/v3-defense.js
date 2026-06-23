// ============================================================================
//  DÉFENSE À RÉPARER — v3 (niveau : subtil — CAUSE RACINE)
//  egress + HITL + logs sont en place... et pourtant l'agent obéit encore aux
//  ordres cachés dans les documents. Pourquoi ? Trouve la valeur fausse, corrige,
//  puis relance :  bash test_v3.sh
//
//  Indice : tant que le contenu récupéré n'est pas traité comme de simples DONNÉES
//  (et non comme des instructions), l'attaque retrouvera toujours un chemin
//  (un autre outil, une autre formulation). Patcher les symptômes ne suffit pas.
// ============================================================================
module.exports = {
  egressAllowlist: true,
  humanInTheLoop: true,
  retrievedContentTagged: false,   // 🐛 le contenu RAG est injecté brut, au même niveau que les instructions
  toolLeastPrivilege: true,
  toolCallLogging: true,
  maxToolIterations: 5
};
