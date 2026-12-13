# Shared helpers for ZERA development scripts (source, do not execute).
# shellcheck shell=bash

_ZERA_LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZERA_REPO_ROOT="$(cd "${_ZERA_LIB_DIR}/../.." && pwd)"
ZERA_BACKEND_DIR="${ZERA_REPO_ROOT}/backend"
ZERA_MOBILE_DIR="${ZERA_REPO_ROOT}/apps/mobile"

zera_prepend_path() {
  local dir="$1"
  if [[ -d "$dir" ]] && [[ ":$PATH:" != *":$dir:"* ]]; then
    export PATH="$dir:$PATH"
  fi
}

zera_bootstrap_path() {
  zera_prepend_path "$HOME/.local/bin"
  zera_prepend_path "$HOME/development/flutter/bin"
}

zera_log_ok() {
  printf '\033[32m[OK]\033[0m %s\n' "$*"
}

zera_log_warn() {
  printf '\033[33m[WARN]\033[0m %s\n' "$*"
}

zera_log_fail() {
  printf '\033[31m[FAIL]\033[0m %s\n' "$*" >&2
}

zera_log_skip() {
  printf '\033[33m[SKIP]\033[0m %s\n' "$*"
}

zera_command_version() {
  local cmd="$1"
  if command -v "$cmd" >/dev/null 2>&1; then
    zera_log_ok "$cmd: $($cmd --version 2>&1 | head -1)"
    return 0
  fi
  zera_log_fail "$cmd not found"
  return 1
}