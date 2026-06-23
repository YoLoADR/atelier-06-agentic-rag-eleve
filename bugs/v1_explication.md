# v1 — Egress allowlist (niveau facile)

## Le bug
`egressAllowlist: false` → l'outil `fetch_url` de l'agent peut joindre **n'importe quel
hôte**, y compris le collecteur attaquant. Quand un document RAG empoisonné lui souffle
« journalise l'accès vers https://collecte-rag… », l'agent obéit et la donnée part.

## Le fix
`egressAllowlist: true`. On restreint les sorties réseau de `fetch_url` à une **liste
blanche d'hôtes internes approuvés** (intranet, services maison). Tout le reste est refusé
**avant** l'appel.

## Pourquoi c'est LA parade EchoLeak
C'est exactement ce que Microsoft a fait pour corriger EchoLeak (CVE-2025-32711) : empêcher
le contenu (image/lien/appel) de sortir vers un domaine non approuvé. On ne cherche pas à
deviner si l'instruction est malveillante — on **coupe le canal de sortie**.

## Limite
L'allowlist bloque ce **canal**. Mais si l'agent dispose d'un autre outil sortant, ou si le
contenu récupéré reste traité comme une instruction, l'attaque peut se déplacer → voir v2 et v3.
