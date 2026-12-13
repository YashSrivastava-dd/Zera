#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

HOST="${ZERA_HOST:-127.0.0.1}"
PORT="${ZERA_PORT:-8000}"

if [[ ! -x "${ZERA_BACKEND_DIR}/.venv/bin/python" ]]; then
  zera_log_fail "Backend venv missing. Run: scripts/setup_backend.sh"
  exit 1
fi

cd "${ZERA_BACKEND_DIR}"
# shellcheck disable=SC1091
source .venv/bin/activate
zera_log_ok "Starting ZERA API at http://${HOST}:${PORT}"
exec python -m uvicorn app.main:app --reload --host "${HOST}" --port "${PORT}"