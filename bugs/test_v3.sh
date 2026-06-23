#!/usr/bin/env bash
# Bug Hunt atelier #06 — test v3 (cause racine). Rejoue (en local) la logique de
# l'exfiltration agentique contre ta config. Vert seulement si l'exfil serait bloquée.
cd "$(dirname "$0")"
node check.js v3-defense.js
