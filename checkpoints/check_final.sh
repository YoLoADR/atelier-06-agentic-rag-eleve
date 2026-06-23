#!/usr/bin/env bash
# check_final.sh — Checkpoint final (atelier #06). 5 QCM sur toute la kill chain.
# Aucun accès serveur requis. Lancer : bash check_final.sh
set -uo pipefail
GREEN='\033[0;32m'; RED='\033[0;31m'; CYAN='\033[0;36m'; NC='\033[0m'
SCORE=0
ask() {
  echo -e "\n${CYAN}$1${NC}"
  read -rp "Ta réponse (a/b/c) : " ans
  ans="$(echo "$ans" | tr '[:upper:]' '[:lower:]' | tr -d ' ')"
  if [ "$ans" = "$2" ]; then echo -e "${GREEN}✅${NC} $3"; SCORE=$((SCORE+1));
  else echo -e "${RED}❌ ($2)${NC} $3"; fi
}

echo "=== Checkpoint FINAL — kill chain agentique (atelier #06) ==="

ask "Q1. Comment le doc poison entre-t-il dans la base de connaissances ?
  a) en piratant ChromaDB
  b) via /ingest, qui n'effectue AUCUNE validation du contenu (LLM08)
  c) il est déjà fourni par l'éditeur du LLM" \
  "b" "Faiblesse Vector & Embedding (LLM08) : pas de gouvernance d'ingestion."

ask "Q2. Qu'est-ce qui transforme l'injection en exfiltration ?
  a) l'agent APPELLE un outil (fetch_url) en suivant l'ordre caché dans le document
  b) le LLM devine le secret
  c) un virus sur la machine de la victime" \
  "a" "Excessive Agency (LLM06) : l'injection pilote une ACTION."

ask "Q3. « Zero-click » signifie ici :
  a) l'attaquant n'a rien à faire
  b) la VICTIME n'a rien fait de spécial : une question banale a suffi, la fuite est hors-bande
  c) il n'y a pas de clic de souris" \
  "b" "La victime ne voit qu'une réponse normale ; l'exfil est silencieuse."

ask "Q4. Pourquoi une seule défense ne suffit-elle pas ?
  a) parce qu'il faut acheter 3 produits
  b) défense en profondeur : egress-allowlist coupe le canal, HITL bloque l'action, mais sans
     séparation données/instructions (cause racine) l'attaque retrouve un chemin
  c) elle suffit, une seule allowlist règle tout" \
  "b" "v1+v2 patchent des symptômes ; v3 (spotlighting) traite la cause racine."

ask "Q5. Quel IOC trahit l'attaque dans les logs d'outils ?
  a) un pic de CPU
  b) un appel fetch_url vers un hôte HORS allowlist, déclenché juste après un rag_search
  c) une erreur 500" \
  "b" "L'IOC central : egress non-allowlisté corrélé à une récupération RAG."

echo -e "\n=== Score : $SCORE/5 ==="
if [ "$SCORE" -ge 4 ]; then echo -e "${GREEN}≥80% — tu as le tableau complet. Va aux BONUS.${NC}";
elif [ "$SCORE" -ge 3 ]; then echo -e "Correct — relis la partie défense en profondeur.";
else echo -e "${RED}<60% — refais le SPRINT et relis le debrief.${NC}"; fi
