#!/usr/bin/env bash
# Estágio 10-code-check: lint Go com a config CENTRAL deste repo.
# Falha alto se a ferramenta não existe — nunca exit 0 silencioso.
set -euo pipefail

GO_DIR="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$SCRIPT_DIR/../../configs/golangci.yml"

if ! command -v golangci-lint >/dev/null 2>&1; then
  echo "ERRO: golangci-lint não encontrado." >&2
  echo "Instale: go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@latest" >&2
  exit 1
fi

cd "$GO_DIR"
golangci-lint run --config "$CONFIG" ./...
