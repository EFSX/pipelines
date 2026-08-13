#!/usr/bin/env bash
# Estágio 20-security: SCA Node — só severidade alta+ reprova (ruído de moderate
# não bloqueia merge; a decisão de subir a régua é uma mudança neste arquivo).
set -euo pipefail

JS_DIR="${1:-.}"
cd "$JS_DIR"

npm audit --omit=dev --audit-level=high
