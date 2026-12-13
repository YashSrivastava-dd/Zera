#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

zera_bootstrap_path
cd "${ZERA_BACKEND_DIR}"

PYTHON_BIN="3.12"
if command -v uv >/dev/null 2>&1; then
  uv python install "${PYTHON_BIN}" >/dev/null 2>&1 || true
  if [[ ! -d .venv ]]; then
    uv venv .venv --python "${PYTHON_BIN}"
  fi
  # shellcheck disable=SC1091
  source .venv/bin/activate
  if [[ -f requirements.txt ]]; then
    uv pip install -r requirements.txt
  else
    uv pip install -e ".[dev]"
  fi
  zera_log_ok "Backend environment ready (.venv + uv)"
else
  zera_log_fail "uv is required for backend setup (install from https://docs.astral.sh/uv/)"
  exit 1
fi