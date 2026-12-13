.PHONY: help doctor setup backend mobile test test-backend test-mobile lint format check clean

REPO_ROOT := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
SCRIPTS := $(REPO_ROOT)scripts
export PATH := $(HOME)/.local/bin:$(HOME)/development/flutter/bin:$(PATH)

help:
	@echo "ZERA development targets:"
	@echo "  make doctor        - Toolchain and environment checks"
	@echo "  make setup         - Backend virtualenv and dependencies"
	@echo "  make backend       - Run FastAPI on 127.0.0.1:8000"
	@echo "  make mobile        - Run Flutter app (optional DEVICE=id)"
	@echo "  make test          - Backend + mobile test suites"
	@echo "  make test-backend  - Pytest, Ruff"
	@echo "  make test-mobile   - flutter analyze/test"
	@echo "  make lint          - Ruff check + flutter analyze"
	@echo "  make format        - Ruff format + dart format (write)"
	@echo "  make check         - scripts/check_all.sh"
	@echo "  make clean         - Remove generated build/cache artefacts"

doctor:
	@bash "$(SCRIPTS)/doctor.sh"

setup:
	@bash "$(SCRIPTS)/setup_backend.sh"

backend:
	@bash "$(SCRIPTS)/run_backend.sh"

mobile:
	@bash "$(SCRIPTS)/run_mobile.sh" $(DEVICE)

test: test-backend test-mobile

test-backend:
	@bash "$(SCRIPTS)/test_backend.sh"

test-mobile:
	@bash "$(SCRIPTS)/test_mobile.sh"

lint:
	@cd "$(REPO_ROOT)backend" && . .venv/bin/activate && python -m ruff check .
	@cd "$(REPO_ROOT)apps/mobile" && flutter pub get && flutter analyze

format:
	@cd "$(REPO_ROOT)backend" && . .venv/bin/activate && python -m ruff format .
	@cd "$(REPO_ROOT)apps/mobile" && dart format lib test

check:
	@bash "$(SCRIPTS)/check_all.sh"

clean:
	@rm -rf "$(REPO_ROOT)apps/mobile/build"
	@rm -rf "$(REPO_ROOT)backend/.pytest_cache" "$(REPO_ROOT)backend/.ruff_cache"
	@find "$(REPO_ROOT)backend" -type d -name __pycache__ -prune -exec rm -rf {} + 2>/dev/null || true
	@echo "Cleaned generated artefacts (venv, user data, and DB files preserved)."