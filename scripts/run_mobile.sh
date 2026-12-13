#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

zera_bootstrap_path

if ! command -v flutter >/dev/null 2>&1; then
  zera_log_fail "flutter not found (add ~/development/flutter/bin to PATH)"
  exit 1
fi

cd "${ZERA_MOBILE_DIR}"
flutter pub get

DEVICE_ARGS=()
if [[ -n "${1:-}" ]]; then
  DEVICE_ARGS=(-d "$1")
  zera_log_ok "Using device: $1"
else
  zera_log_ok "No device specified; flutter will prompt or pick default"
fi

exec flutter run "${DEVICE_ARGS[@]}"