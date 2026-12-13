#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

zera_bootstrap_path
SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

BACKEND_OK=0
MOBILE_OK=0
DOCTOR_OK=0
HTTP_OK=0

echo "=== ZERA check_all ==="

if bash "${SCRIPTS_DIR}/doctor.sh"; then
  DOCTOR_OK=1
  zera_log_ok "doctor"
else
  zera_log_fail "doctor reported required failures"
fi

if bash "${SCRIPTS_DIR}/test_backend.sh"; then
  BACKEND_OK=1
  zera_log_ok "backend tests"
else
  zera_log_fail "backend tests"
fi

set +e
bash "${SCRIPTS_DIR}/test_mobile.sh"
MOBILE_EXIT=$?
set -e
if [[ "${MOBILE_EXIT}" -eq 0 ]]; then
  MOBILE_OK=1
  zera_log_ok "mobile tests"
elif [[ "${MOBILE_EXIT}" -eq 2 ]]; then
  zera_log_skip "mobile tests unavailable"
else
  zera_log_fail "mobile tests failed"
fi

if [[ -x "${ZERA_BACKEND_DIR}/.venv/bin/python" ]]; then
  cd "${ZERA_BACKEND_DIR}"
  # shellcheck disable=SC1091
  source .venv/bin/activate
  python <<'PY'
import sys

from fastapi.testclient import TestClient

from app.main import create_app

client = TestClient(create_app())
for path in ("/health", "/api/v1/health", "/api/v1/capabilities"):
    response = client.get(path)
    if response.status_code != 200:
        print(f"HTTP check failed: {path} -> {response.status_code}")
        sys.exit(1)
print("HTTP smoke checks OK")
PY
  if [[ $? -eq 0 ]]; then
    HTTP_OK=1
    zera_log_ok "HTTP smoke checks"
  else
    zera_log_fail "HTTP smoke checks"
  fi
else
  zera_log_skip "HTTP smoke checks (no backend venv)"
fi

echo ""
echo "=== Summary ==="
printf 'doctor:        %s\n' "$([[ ${DOCTOR_OK} -eq 1 ]] && echo PASS || echo FAIL)"
printf 'backend tests: %s\n' "$([[ ${BACKEND_OK} -eq 1 ]] && echo PASS || echo FAIL)"
printf 'mobile tests:  %s\n' "$([[ ${MOBILE_OK} -eq 1 ]] && echo PASS || echo SKIP/FAIL)"
printf 'http smoke:    %s\n' "$([[ ${HTTP_OK} -eq 1 ]] && echo PASS || echo SKIP/FAIL)"

if [[ ${BACKEND_OK} -ne 1 ]]; then
  exit 1
fi
if [[ ${MOBILE_OK} -ne 1 ]]; then
  exit 1
fi
exit 0