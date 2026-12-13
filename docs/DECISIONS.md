# DECISIONS — ZERA

Architecture and technology decision log. Newest entries at the top.

---

## ADR-016 — Flutter backend integration offline-first (2026-12-13)

**Status:** Accepted

**Decision:** Mobile probes backend via Dio (`/health`, `/api/v1/health`, `/api/v1/capabilities`). `BackendConnectionNotifier` never blocks `runApp`. AI features gated on `capabilities.features.ai_chat`, not health alone. Base URL from `--dart-define=API_BASE_URL`.

**Consequences:** Local mode remains default when FastAPI is off; no Flutter secrets.

---

## ADR-014 — Local dev scripts and manual CI (2026-12-13)

**Status:** Accepted

**Decision:** Add `scripts/*.sh` + root `Makefile` for doctor, setup, run, and test. GitHub Actions workflow `ci.yml` runs on **workflow_dispatch** only on `ubuntu-latest`; iOS validation remains on developer Mac.

**Consequences:** No automatic CI minutes on every push; Linux job validates Dart/Python only.

---

## ADR-015 — Shell PATH for Flutter (2026-12-13)

**Status:** Accepted

**Decision:** Append duplicate-safe `~/development/flutter/bin` to user `~/.zshrc` with backup file; `~/.local/bin` already present for `uv`.

**Consequences:** New terminal sessions find `flutter` without manual export.

---

## ADR-012 — Backend Python via uv and pinned requirements (2026-12-13)

**Status:** Accepted

**Decision:** Backend uses `backend/.venv` (Python 3.12 from `uv`), dependencies in `pyproject.toml` plus compiled `requirements.txt`. No DB/AI packages in Phase 1.4. Bind `HOST=127.0.0.1` by default; no open CORS.

**Consequences:** Install `uv` once per machine; system Python 3.9 unused for ZERA API.

---

## ADR-013 — Capabilities endpoint honesty (2026-12-13)

**Status:** Accepted

**Decision:** `GET /api/v1/capabilities` reports feature flags **only** when implemented and operational. Phase 1.4 returns all domain/AI flags `false`; `backend_available` is `true` when the API process responds.

**Consequences:** Flutter can probe safely without mocked AI.

---

## ADR-010 — Flutter SDK install location (2026-12-13)

**Status:** Accepted

**Decision:** Install Flutter stable via git clone to `~/development/flutter` (Phase 1.3). Add to PATH in shell manually; document in `docs/FLUTTER_SETUP.md`.

**Consequences:** Xcode and CocoaPods still required for iOS run; Android SDK optional.

---

## ADR-011 — Material vs material_ui (2026-12-13)

**Status:** Accepted (temporary)

**Decision:** Phase 1.3 uses `MaterialApp.router` and `package:flutter/material.dart` per product spec. Analyzer ignores `deprecated_member_use` until Phase 2 evaluates migration to `material_ui`.

**Consequences:** Clean `flutter analyze` without adopting material_ui in this subphase.

---

## ADR-008 — Git workflow and infra directory (2026-12-13)

**Status:** Accepted

**Decision:** Foundation work lands on `feature/zera-foundation` (and similar feature branches); `main` receives changes via merge/PR only. Added top-level `infra/` for future local deployment notes; no nested git repositories.

**Consequences:** First push targets the feature branch; Phase 1.3 continues on feature or new branches as needed.

---

## ADR-009 — Root environment template (2026-12-13)

**Status:** Accepted

**Decision:** Single root `.env.example` for backend/dev tooling defaults (`OLLAMA_BASE_URL`, `ENABLE_CLOUD_AI=false`, etc.). Mobile uses dart-define or non-secret config layers—not backend credentials in the Flutter tree.

**Consequences:** Copy `.env` locally; both apps document their config in Phase 1.3+.

---

## ADR-001 — Monorepo layout (2026-12-13)

**Status:** Accepted
**Context:** Greenfield project; personal scale; mobile + optional backend + docs.

**Decision:**

```
apps/mobile/     # Flutter application
backend/         # FastAPI (optional, LAN-local); app/ + tests/
docs/            # Product and engineering docs
scripts/         # Dev helpers (lint, setup, doctor)
infra/           # Local infra notes (optional Docker compose later)
```

**Consequences:** Single clone for all work; clear boundary for Phase 1.2 bootstrap. No `packages/` until shared code appears.

---

## ADR-002 — Local-first with optional Mac services (2026-12-13)

**Status:** Accepted

**Decision:** Mobile app owns authoritative offline data (Drift/SQLite). Backend and Ollama are **enhancements** contacted over configurable LAN URLs (e.g. `http://<mac-host>:11434` for Ollama, `http://<mac-host>:8000` for API).

**Mobile behaviour:**

- Offline: deterministic command handling, local DB, queued sync flags (later phases).
- Online to Mac: AI chat, heavy compute, optional backup.
- No Mac: degrade AI features; planner/journal/habits still work.

**Consequences:** Requires clear connectivity state in UI; no silent cloud dependency.

---

## ADR-003 — Feature-first modularisation (2026-12-13)

**Status:** Accepted

**Decision:** Under `apps/mobile/lib/`, organise by feature (`features/<name>/` with `data`, `domain`, `presentation` only as needed). Shared code in `core/` (routing, theme, network, crypto).

**Consequences:** Avoids premature clean-architecture boilerplate; scales with roadmap phases.

---

## ADR-004 — AI provider abstraction (2026-12-13)

**Status:** Accepted

**Decision:** Define `AiClient` interface with Ollama as first implementation; structured JSON responses via schema-validated parsing (Pydantic on backend; Dart models on mobile).

**Consequences:** Phase 5 can ship Ollama-only without blocking future local or on-device models.

---

## ADR-005 — Jyotish computation vs interpretation (2026-12-13)

**Status:** Accepted

**Decision:** Planetary positions and dashas from a **deterministic astronomy library** (language TBD in Phase 11 — e.g. Python Swiss Ephemeris on backend or vetted Dart/FFI). LLMs may explain **only** with chart JSON as input, never as ephemeris source.

**Consequences:** Phase 11 needs explicit library evaluation and licensing check (Swiss Ephemeris licensing).

---

## ADR-006 — Spiritual content sourcing (2026-12-13)

**Status:** Accepted

**Decision:** Scripture text and translations stored as curated, versioned assets with source metadata; no hallucinated verses in production paths.

**Consequences:** Content pipeline work in Phase 10; legal/licensing review for translations.

---

## ADR-007 — Phase 1.1 scope boundaries (2026-12-13)

**Status:** Accepted

**Decision:** No `flutter create`, no dependency installs, no git commit/push in subphase 1.1.

**Consequences:** Tooling gaps documented in [ENVIRONMENT_AUDIT.md](ENVIRONMENT_AUDIT.md); resolution deferred to 1.2–1.3.