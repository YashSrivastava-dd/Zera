#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

zera_bootstrap_path

FAILURES=0
WARNINGS=0

check_cmd() {
  if command -v "$1" >/dev/null 2>&1; then
    zera_log_ok "$1 present"
    return 0
  fi
  zera_log_fail "$1 missing"
  FAILURES=$((FAILURES + 1))
  return 1
}

check_optional() {
  if command -v "$1" >/dev/null 2>&1; then
    zera_log_ok "$1 present ($($1 --version 2>&1 | head -1))"
    return 0
  fi
  zera_log_skip "$1 not installed (optional or blocked)"
  WARNINGS=$((WARNINGS + 1))
  return 1
}

echo "=== ZERA doctor ==="
echo "Repository: ${ZERA_REPO_ROOT}"

check_cmd git || true
zera_command_version flutter || FAILURES=$((FAILURES + 1))
zera_command_version dart || FAILURES=$((FAILURES + 1))
zera_command_version uv || true
zera_command_version python3 || true

if [[ -x "${ZERA_BACKEND_DIR}/.venv/bin/python" ]]; then
  zera_log_ok "backend venv: $("${ZERA_BACKEND_DIR}/.venv/bin/python" --version 2>&1)"
else
  zera_log_warn "backend .venv missing (run scripts/setup_backend.sh)"
  WARNINGS=$((WARNINGS + 1))
fi

if [[ -f "${ZERA_MOBILE_DIR}/pubspec.yaml" ]]; then
  zera_log_ok "Flutter project: apps/mobile"
else
  zera_log_fail "apps/mobile/pubspec.yaml missing"
  FAILURES=$((FAILURES + 1))
fi

echo ""
echo "--- iOS toolchain ---"
if [[ -d /Applications/Xcode.app ]]; then
  zera_log_ok "Xcode.app installed"
else
  zera_log_skip "Xcode.app not installed (Command Line Tools alone cannot build iOS)"
  WARNINGS=$((WARNINGS + 1))
fi
xcode-select -p 2>/dev/null && zera_log_ok "xcode-select: $(xcode-select -p)" || zera_log_warn "xcode-select unavailable"
check_optional pod || true
check_optional brew || true

echo ""
echo "--- Android (secondary) ---"
if [[ -n "${ANDROID_HOME:-}" ]] && [[ -d "${ANDROID_HOME}" ]]; then
  zera_log_ok "ANDROID_HOME=${ANDROID_HOME}"
else
  zera_log_skip "Android SDK not configured (secondary platform)"
fi

echo ""
echo "--- Summary ---"
echo "Failures: ${FAILURES} | Warnings/skips: ${WARNINGS}"
if [[ "${FAILURES}" -gt 0 ]]; then
  exit 1
fi
exit 0