#!/usr/bin/env bash
# Builds paste-ready Bolna tool JSON into build/ (git-ignored) using MESA_CLASS_KEY from .env.
set -euo pipefail
cd "$(dirname "$0")/.."
[ -f .env ] || { echo "Missing .env (copy .env.example)"; exit 1; }
set -a; . ./.env; set +a
mkdir -p build
for f in tools/*.json; do
  out="build/$(basename "$f")"
  sed "s/__MESA_CLASS_KEY__/${MESA_CLASS_KEY}/" "$f" > "$out"
  jq empty "$out"
  echo "built $out"
done
