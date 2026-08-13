#!/usr/bin/env bash
# Estágio 10-code-check: lint + type-check + dead-code do projeto Node/TS.
# eslint/knip/tsc rodam com as configs do projeto (que estendem a base da casa).
set -euo pipefail

JS_DIR="${1:-.}"
cd "$JS_DIR"

if [ ! -d node_modules ]; then
  echo "ERRO: node_modules ausente — rode 'make setup' antes." >&2
  exit 1
fi

npx tsc -b --pretty false
npx eslint . --max-warnings 0
# knip é gate de arquitetura: export que ninguém importa está morto por definição.
if [ -f knip.json ] || [ -f knip.jsonc ]; then
  npx knip
else
  echo "AVISO: knip.json ausente — o gate de dead code não está ativo neste projeto." >&2
fi
