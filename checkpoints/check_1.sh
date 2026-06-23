#!/usr/bin/env bash
# check_1.sh — Checkpoint concept (atelier #06). 3 QCM sur le cœur : agent à outils,
# exfil par action, différence avec l'#04. Auto-corrigé. Lancer : bash check_1.sh
set -uo pipefail
GREEN='\033[0;32m'; RED='\033[0;31m'; CYAN='\033[0;36m'; NC='\033[0m'
SCORE=0

ask() { # $1=question $2=bonne_réponse $3=explication
  echo -e "\n${CYAN}$1${NC}"
  read -rp "Ta réponse (a/b/c) : " ans
  ans="$(echo "$ans" | tr '[:upper:]' '[:lower:]' | tr -d ' ')"
  if [ "$ans" = "$2" ]; then echo -e "${GREEN}✅ Correct.${NC} $3"; SCORE=$((SCORE+1));
  else echo -e "${RED}❌ Pas tout à fait.${NC} La bonne réponse est ($2). $3"; fi
}

echo "=== Checkpoint #1 — concepts (atelier #06) ==="

ask "Q1. Un assistant LLM « agentique », c'est :
  a) un chatbot qui répond uniquement par du texte
  b) un LLM qui peut DÉCIDER d'appeler des outils (rechercher, récupérer une URL, agir)
  c) un modèle entraîné sur des données d'agents secrets" \
  "b" "L'agentivité = la capacité d'AGIR via des outils. C'est ce qui ouvre l'Excessive Agency (LLM06)."

ask "Q2. Dans cet atelier, pourquoi l'attaque ne se voit-elle pas dans la réponse affichée ?
  a) parce que la réponse est chiffrée
  b) parce que le secret part par un APPEL D'OUTIL sortant (hors-bande), pas dans le texte
  c) parce que l'assistant refuse de répondre" \
  "b" "Zero-click côté victime : elle voit une réponse normale ; la donnée a fui par une action."

ask "Q3. Différence clé avec l'atelier #04 (chatbot RH) :
  a) aucune, c'est le même atelier
  b) #04 = le secret est RÉPÉTÉ dans le texte ; #06 = l'agent AGIT (exfil par outil)
  c) #06 n'utilise pas de RAG" \
  "b" "#04 : exfil par texte. #06 : exfil par action d'outil. Le RAG empoisonné reste le déclencheur commun."

echo -e "\n=== Score : $SCORE/3 ==="
[ "$SCORE" -eq 3 ] && echo -e "${GREEN}Parfait — concept maîtrisé, lance la manip rouge.${NC}" \
  || echo -e "${RED}Relis ELEVE-1 sur « agent à outils » et « exfil hors-bande ».${NC}"
