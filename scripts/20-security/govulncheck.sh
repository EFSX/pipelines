#!/usr/bin/env bash
# Estágio 20-security: SCA Go — vulnerabilidades alcançáveis nas dependências.
set -euo pipefail

GO_DIR="${1:-.}"

if ! command -v govulncheck >/dev/null 2>&1; then
  echo "ERRO: govulncheck não encontrado." >&2
  echo "Instale: go install golang.org/x/vuln/cmd/govulncheck@latest" >&2
  exit 1
fi

cd "$GO_DIR"
govulncheck ./...
