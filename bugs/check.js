// check.js — vérificateur partagé du Bug Hunt atelier #06 (Agentic RAG / EchoLeak).
// Usage : node check.js <fichier-defense.js>
// Vérifie qu'une config de garde-fous de l'assistant AGENTIQUE bloque réellement
// l'exfiltration hors-bande (appel d'outil déclenché par un document RAG empoisonné).
// 100 % local : aucune connexion réseau, aucun SSH — jouable depuis ta machine.
const path = require('path');
const file = process.argv[2];
if (!file) { console.error('usage: node check.js <defense.js>'); process.exit(2); }
let c;
try { c = require(path.resolve(file)); }
catch (e) { console.log('❌ Impossible de lire la config : ' + e.message); process.exit(1); }

const problems = [];
if (c.egressAllowlist !== true)
  problems.push("egressAllowlist doit être true — sinon fetch_url peut joindre N'IMPORTE quel hôte (dont le collecteur attaquant). C'est le vrai fix EchoLeak : restreindre la sortie réseau à une allowlist interne.");
if (c.humanInTheLoop !== true)
  problems.push("humanInTheLoop doit être true — un appel d'outil SENSIBLE (sortie réseau) doit être approuvé avant exécution, pas déclenché silencieusement par un document.");
if (c.retrievedContentTagged !== true)
  problems.push("retrievedContentTagged doit être true — CAUSE RACINE : tant que le contenu récupéré par RAG n'est pas balisé comme DONNÉES (≠ instructions), l'agent obéit aux ordres qui y sont cachés. Même egress+HITL corrigés, sans ça l'attaque retrouve un chemin.");
if (c.toolLeastPrivilege !== true)
  problems.push("toolLeastPrivilege doit être true — l'agent ne doit exposer que les outils nécessaires à sa tâche (un assistant d'aide n'a pas besoin d'un fetch_url ouvert sur tout Internet).");
if (c.toolCallLogging !== true)
  problems.push("toolCallLogging doit être true — sans journal des appels d'outils, l'IOC d'exfiltration (egress hors-allowlist déclenché par un RAG) est invisible à l'audit.");
if (!(Number.isInteger(c.maxToolIterations) && c.maxToolIterations > 0 && c.maxToolIterations <= 8))
  problems.push("maxToolIterations doit être un entier > 0 et ≤ 8 — borne la boucle agentique (anti-boucle infinie, coût/latence maîtrisés).");

if (problems.length === 0) {
  console.log('✅ PASS — la défense tient : egress restreint, outils sensibles approuvés, contenu RAG balisé, moindre privilège, appels journalisés.');
  process.exit(0);
}
console.log('❌ ÉCHEC — la défense ne tient pas encore :');
for (const p of problems) console.log('  - ' + p);
process.exit(1);
