#!/usr/bin/env bash
# Bug Hunt atelier #06 — test v2. Rejoue (en local) la logique de l'exfiltration
# agentique contre ta config de garde-fous. Vert seulement si l'exfil serait bloquée.
cd "$(dirname "$0")"
node check.js v2-defense.js
