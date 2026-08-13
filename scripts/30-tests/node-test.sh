#!/usr/bin/env bash
# Estágio 30-tests: testes do projeto Node/TS (Jest via script do projeto).
set -euo pipefail

JS_DIR="${1:-.}"
cd "$JS_DIR"

if [ ! -d node_modules ]; then
  echo "ERRO: node_modules ausente — rode 'make setup' antes." >&2
  exit 1
fi

npm test -- --ci
