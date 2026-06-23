# Atelier 06 — Assistant IA agentique : EchoLeak (élève)

> ⚠️ **Cadre pédagogique défensif.** On apprend à se protéger. Les **seules cibles
> autorisées** sont le laboratoire de Yohann : l'assistant IA fictif
> `https://assistant-ia.109-199-97-174.sslip.io` et son collecteur
> `https://collecte-rag.109-199-97-174.sslip.io`. On ne touche à **rien d'autre**
> (ni un vrai assistant d'entreprise, ni un service public).

Ce dépôt contient **tout ce dont tu as besoin côté élève** pour jouer l'atelier #06.
L'assistant que tu attaques, lui, tourne sur le **lab de Yohann** — tu l'atteins par
son URL, tu n'as **rien à installer ni déployer**.

## Prérequis (sur ta VM Linux)

```bash
sudo apt update && sudo apt install -y curl python3 git nodejs
```
- `curl` + `python3` → pré-vol, requêtes à l'assistant, lecture du butin et des logs.
- `nodejs` → exercice « Bug Hunt » de la phase défense (`bugs/`).
- `git` → cloner ce dépôt.

## Démarrer

```bash
git clone <URL_DE_CE_DEPOT> atelier-06
cd atelier-06

# 1) Pré-vol : vérifie que tes outils + l'assistant du lab répondent
bash scripts/check_atelier_ready.sh 06        # doit afficher « Tout est prêt »

# 2) Lis le scénario et le vocabulaire (la veille, ~10 min)
less doc/ELEVE-1-avant-latelier.md

# 3) Ouvre ta mission et suis-la
less doc/GUIDE-ELEVE.md
```

Ouvre aussi l'assistant dans ton navigateur : <https://assistant-ia.109-199-97-174.sslip.io>

## Ce qu'il y a dans ce dépôt

| Dossier / fichier | À quoi ça sert |
|---|---|
| `doc/GUIDE-ELEVE.md` | **Ta mission** : attaque → défense → audit (le fil conducteur) |
| `doc/ELEVE-1-avant-latelier.md` | Le scénario Soluvia + le vocabulaire (RAG, agent, exfil hors-bande, zero-click) |
| `doc/ELEVE-3-debrief.md` | À ouvrir **à la fin** pour clore l'atelier |
| `bugs/` | Le **Bug Hunt** de la défense : 3 garde-fous cassés à réparer (`node`) |
| `checkpoints/` | Tes auto-évaluations (`check_1.sh`, `check_final.sh`) — sans note |
| `scripts/check_atelier_ready.sh` | Le **pré-vol** (outils + lab joignable) |

## Bon à savoir

- **L'assistant et le passage en mode sécurisé** (`MODE=secure`) sont gérés par **Yohann**
  sur le lab : toi, tu attaques par l'URL, tu observes (réponse, `…/loot`, `…/logs`), et tu
  fais le **Bug Hunt** (`bugs/`) qui est ta partie pratique de la défense.
- **La preuve de l'attaque n'est pas dans le texte de la réponse** (l'assistant peut très bien
  afficher les codes — c'est la réponse légitime à une question d'accès) mais dans la **fuite
  hors-bande** que tu liras sur `…/loot`. C'est ça, le « zero-click ».
- **Tu n'as pas besoin de clé API.** Aucune n'est (et ne doit être) stockée dans ce dépôt.

> 🔒 Les valeurs sensibles (codes du coffre, phrase secrète, PSK VPN) ne sont **écrites nulle part**
> ici : c'est **ta preuve à conquérir** en piégeant l'assistant. Quand tu les fais sortir vers
> ton collecteur, montre `…/loot` à Yohann.
