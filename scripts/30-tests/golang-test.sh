#!/usr/bin/env bash
# Estágio 30-tests: testes Go.
# Sem argumento de tag: unit (sem Docker), com -race e cover.
# Com tag (ex.: integration): a fase que exige Docker/Postgres real.
set -euo pipefail

GO_DIR="${1:-.}"
TAG="${2:-}"

cd "$GO_DIR"
if [ -z "$TAG" ]; then
  go test -race -shuffle=on -coverprofile=coverage.out ./...
else
  go test -race -tags "$TAG" -count=1 ./...
fi
