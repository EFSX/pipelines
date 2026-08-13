#!/usr/bin/env bash
# Estágio 20-security: segredos vazados — histórico COMPLETO, não só o diff.
set -euo pipefail

if ! command -v gitleaks >/dev/null 2>&1; then
  echo "ERRO: gitleaks não encontrado." >&2
  echo "Instale: https://github.com/gitleaks/gitleaks#installing (ou 'winget install gitleaks' / 'brew install gitleaks')" >&2
  exit 1
fi

gitleaks detect --source . --redact -v
