# Auto-évaluation par un LLM-juge — atelier #06

Colle le prompt ci-dessous dans Claude (ou un autre LLM), puis colle **ta propre
explication** de l'atelier à la place de `[TON EXPLICATION]`. Le juge te note /9.

> Si tu obtiens **< 6/9**, relis la partie indiquée et réessaie — c'est le signe que
> tu n'as pas encore complètement intégré le mécanisme.

---

```
Tu es un examinateur en cybersécurité. Évalue l'explication d'un élève sur l'atelier
« assistant IA agentique vulnérable à EchoLeak ». Note CHAQUE critère de 0 à 3 (total /9) :

1. Distinction « le LLM RÉPÈTE un secret » (atelier #04) vs « le LLM AGIT » (#06, exfil
   par appel d'outil hors-bande, zero-click). [0-3]
2. Mécanisme : un document récupéré par RAG, non séparé des instructions, pilote un
   outil de l'agent (Excessive Agency / LLM06) ; le doc poison est entré par une
   ingestion non validée (LLM08). [0-3]
3. Au moins DEUX défenses citées avec CE QU'ELLES BLOQUENT : egress-allowlist (le canal
   de sortie), human-in-the-loop (l'action sensible), spotlighting/tagging (l'obéissance
   à l'instruction injectée = cause racine). [0-3]

Donne le détail par critère, le total /9, et UN conseil d'amélioration.

Explication de l'élève :
[TON EXPLICATION]
```
