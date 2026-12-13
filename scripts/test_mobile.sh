#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=lib/common.sh
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

zera_bootstrap_path

if ! command -v flutter >/dev/null 2>&1; then
  zera_log_skip "flutter not available — mobile tests skipped"
  exit 2
fi

cd "${ZERA_MOBILE_DIR}"
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test --dart-define=ZERA_AUTO_CONNECT=false
zera_log_ok "Mobile checks passed"