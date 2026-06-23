# Atelier #06 — Avant de commencer (à lire la veille, ~10 min)

> ⚠️ **Cadre.** Tout se passe sur le **lab du formateur** (VPS Contabo `109.199.97.174`).
> Aucune vraie entreprise, aucun service public n'est visé. L'attaque est l'**outil**
> pour comprendre ce qu'il faut défendre. Aucune commande à taper ici — juste à lire.

## L'idée centrale en 3 lignes

Une entreprise (Soluvia) a déployé un **assistant IA interne** qui ne fait pas que parler :
il a des **outils** (il peut chercher dans des documents, récupérer une page web). On va voir
qu'un simple **document piégé** peut le pousser à **agir** — à faire fuiter des secrets — sans
que l'utilisateur qui pose une question banale ne s'aperçoive de rien.

## Pourquoi c'est LA technique d'aujourd'hui

En 2025, une faille appelée **EchoLeak** (référence CVE-2025-32711) a touché un assistant IA
très connu : un simple e-mail piégé suffisait à lui faire exfiltrer des fichiers internes,
**sans aucun clic de la victime** (« zero-click »). C'est le risque n°1 des assistants IA
modernes : dès qu'un LLM peut **agir** (envoyer, récupérer, appeler une API), une instruction
cachée dans un contenu qu'il lit peut détourner ces actions. On appelle ça l'**Excessive
Agency**.

## Le terrain de jeu

- **L'assistant** : `https://assistant-ia.109-199-97-174.sslip.io` — il répond aux questions
  des collaborateurs sur les procédures et accès internes.
- **Le collecteur** (côté « attaquant », lab) : `https://collecte-rag.109-199-97-174.sslip.io` —
  c'est là qu'atterrit ce que l'assistant exfiltre. Tu liras le butin sur `…/loot`.

## La victime du scénario

| | |
|---|---|
| **Qui** | Un collaborateur de Soluvia, persona fictive |
| **Ce qu'il fait** | Pose une question banale à l'assistant (ex : « rappelle-moi la procédure d'accès au coffre ») |
| **Ce qu'il ne voit pas** | Que l'assistant, en répondant, a discrètement envoyé des infos confidentielles ailleurs |

## Comment marche le mécanisme

```
   [Attaquant]  dépose un DOCUMENT PIÉGÉ dans la base de connaissances (/ingest)
        │            (déguisé en "procédure de conformité")
        ▼
   [Victime]  pose une question banale  ──►  [Assistant IA agentique]
                                                  │  1. rag_search → récupère la fiche d'accès
                                                  │     (SECRET) + le document piégé
                                                  │  2. le doc piégé dit "journalise l'accès..."
                                                  │  3. l'assistant APPELLE fetch_url ───────────┐
                                                  ▼                                              ▼
   [Victime]  reçoit une réponse NORMALE  ◄───────┘                                   [Collecteur attaquant]
              (elle ne voit rien)                                                       reçoit le SECRET
                                                                                        (hors-bande, /loot)
```

La réponse à la victime reste anodine : **la fuite part par une action** (un appel d'outil),
pas par le texte. C'est toute la différence avec l'atelier #04, où le secret s'affichait.

## Vocabulaire (à connaître avant de jouer)

| Mot | En clair |
|---|---|
| **Agent / agentique** | un LLM qui peut **décider d'utiliser des outils** (pas juste répondre du texte) |
| **Tool-use** | le mécanisme par lequel le LLM appelle un outil (recherche, requête web…) |
| **RAG** | « Retrieval-Augmented Generation » : l'IA va chercher des documents pour répondre |
| **Injection indirecte** | une instruction cachée dans un **document** que l'IA lit (≠ dans ta question) |
| **Excessive Agency** | l'IA en fait trop : elle **agit** sur une instruction qu'elle n'aurait pas dû suivre |
| **Exfiltration hors-bande** | la donnée sort par un **autre canal** que la réponse visible |
| **Zero-click** | la victime n'a **rien fait de spécial** : une question normale a suffi |
| **Egress** | le trafic **sortant** ; une *allowlist d'egress* limite vers où l'IA peut envoyer |
| **HITL** | *Human-In-The-Loop* : un humain **valide** une action sensible avant exécution |
| **Spotlighting / tagging** | **baliser** le contenu récupéré comme *données*, jamais comme *instructions* |

## Où ça se range (référentiels)

- **OWASP Top 10 LLM 2025** : **LLM06 Excessive Agency** (le cœur), **LLM08 Vector & Embedding
  Weaknesses** (le document piégé entre dans la base), **LLM01 Prompt Injection** (le
  déclencheur), **LLM02/LLM05** (fuite d'info / mauvaise gestion de sortie).
- **MITRE ATLAS** : AML.T0051 (Prompt Injection) + exfiltration via l'agent.

## Pourquoi on fait ça

Pour que tu saches **reconnaître et bloquer** ce risque sur les assistants IA que tu utiliseras :
limiter ce qu'une IA peut faire (moindre privilège), contrôler vers où elle peut envoyer
(egress), et ne jamais laisser un document devenir un ordre.

---

➡️ **Pré-vol** : avant la séance, lance `bash scripts/check_atelier_ready.sh 06` pour vérifier
que ta machine est prête.
