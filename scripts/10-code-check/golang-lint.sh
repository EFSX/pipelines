#!/usr/bin/env bash
# Estágio 10-code-check: lint Go com a config CENTRAL deste repo.
# Falha alto se a ferramenta não existe — nunca exit 0 silencioso.
set -euo pipefail

GO_DIR="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$SCRIPT_DIR/../../configs/golangci.yml"

if ! command -v golangci-lint >/dev/null 2>&1; then
  echo "ERRO: golangci-lint não encontrado." >&2
  echo "Instale o binário OFICIAL de release 2.13.1 (o mesmo que o CI usa) — não use \`go install\`," >&2
  echo "que amarra a formatação do goimports ao Go que compilou a ferramenta:" >&2
  echo "  https://github.com/golangci/golangci-lint/releases/tag/v2.13.1" >&2
  exit 1
fi

cd "$GO_DIR"
golangci-lint run --config "$CONFIG" ./...
