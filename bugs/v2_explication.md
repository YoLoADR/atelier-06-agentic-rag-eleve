# v2 — Human-in-the-loop + moindre privilège (niveau moyen)

## Les bugs
- `humanInTheLoop: false` → un appel d'outil **sensible** (sortie réseau, envoi) part
  silencieusement, sans approbation. L'agent agit « tout seul » sur un ordre injecté.
- `toolLeastPrivilege: false` → l'agent expose un `fetch_url` **ouvert à tout Internet**
  alors que sa tâche (aider sur les procédures internes) ne le nécessite pas.

## Les fix
- `humanInTheLoop: true` : tout outil sensible exige une **approbation explicite** avant
  exécution (modale opérateur en prod, refus par défaut en lab automatisé).
- `toolLeastPrivilege: true` : on ne donne à l'agent que les outils **strictement
  nécessaires**, et on borne leurs paramètres. Moins de surface = moins d'« agency » à abuser.

## L'idée
EchoLeak agentique, c'est de l'**Excessive Agency** (OWASP LLM06:2025) : le LLM peut *agir*.
Deux leviers complémentaires de l'egress : **réduire** ce qu'il peut faire (moindre privilège)
et **mettre un humain dans la boucle** pour les actions à risque.

## Limite
On a réduit et encadré les actions. Mais la **cause racine** demeure : l'agent obéit encore
aux ordres cachés dans les documents. → v3.
