#!/usr/bin/env bash
# CARO DEORUM — feltöltés GitHubra (meglévő repó: Bryganti/thegame).
# Használat (tokennel):
#   TOKEN=github_pat_... bash push-to-github.sh
# A token NEM íródik fájlba; push után vond vissza GitHubon.
set -e
cd "$(dirname "$0")"
[ -d .git ] || git init
git add -A
git diff --cached --quiet || git commit -m "CARO DEORUM — 20 főküldetés (S01 vérfarkas tutorial), döntések lezárva"
git branch -M main
git remote remove origin 2>/dev/null || true
if [ -n "$TOKEN" ]; then
  git remote add origin "https://Bryganti:${TOKEN}@github.com/Bryganti/thegame.git"
else
  git remote add origin "https://github.com/Bryganti/thegame.git"
fi
git push -u origin main || { git remote set-url origin "https://github.com/Bryganti/thegame.git"; exit 1; }
git remote set-url origin "https://github.com/Bryganti/thegame.git"
echo "Kész: https://github.com/Bryganti/thegame"
