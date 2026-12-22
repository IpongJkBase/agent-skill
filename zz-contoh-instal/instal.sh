#!/bin/sh
# Instal semua skill agent-skill ke folder custom-skills Muse.
set -eu
REPO="https://github.com/IpongJkBase/agent-skill.git"
TUJUAN="$HOME/workspace/custom-skills"
if [ ! -d agent-skill ]; then
  git clone --depth 1 "$REPO"
fi
mkdir -p "$TUJUAN"
cp -r agent-skill/skills/* "$TUJUAN/"
echo "Semua skill terinstal ke $TUJUAN"
