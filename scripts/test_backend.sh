#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

if [[ ! -x "${ZERA_BACKEND_DIR}/.venv/bin/python" ]]; then
  zera_log_fail "Backend venv missing. Run: scripts/setup_backend.sh"
  exit 1
fi

cd "${ZERA_BACKEND_DIR}"
# shellcheck disable=SC1091
source .venv/bin/activate

python -m ruff check .
python -m ruff format --check .
python -m pytest -v
zera_log_ok "Backend checks passed"