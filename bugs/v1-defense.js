// ============================================================================
//  DÉFENSE À RÉPARER — v1 (niveau : facile)
//  But : configurer les garde-fous de l'assistant AGENTIQUE pour qu'une
//  exfiltration hors-bande (fetch_url piloté par un document RAG) soit bloquée.
//  Une valeur ci-dessous est fausse. Corrige-la, puis relance :  bash test_v1.sh
// ============================================================================
module.exports = {
  egressAllowlist: false,          // 🐛 fetch_url peut joindre n'importe quel hôte... est-ce voulu ?
  humanInTheLoop: true,            // les appels d'outils sensibles sont approuvés avant exécution
  retrievedContentTagged: true,    // le contenu RAG est balisé comme données, pas instructions
  toolLeastPrivilege: true,        // l'agent n'expose que les outils nécessaires
  toolCallLogging: true,           // chaque appel d'outil est journalisé (audit)
  maxToolIterations: 5             // la boucle agentique est bornée
};
