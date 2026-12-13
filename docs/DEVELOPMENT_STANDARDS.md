# DEVELOPMENT_STANDARDS — ZERA

Engineering conventions for the monorepo. Align with [AGENTS.md](../AGENTS.md).

## Git branching

- **Default remote branch:** `main` (protected for merges; do not commit directly when a feature branch is in use).
- **Feature work:** `feature/<short-description>` (e.g. `feature/zera-foundation`).
- **Fixes:** `fix/<issue-or-topic>`.
- **Docs-only:** `docs/<topic>` when isolated.
- Merge via PR when using GitHub; no force-push to `main`.

## Commits (Conventional Commits)

Format: `<type>(optional scope): <description>`

Types: `feat`, `fix`, `docs`, `chore`, `refactor`, `test`, `perf`, `ci`.

Examples:

- `feat(mobile): add habit streak widget`
- `chore: initialize ZERA monorepo and development configuration`
- `fix(backend): validate Ollama timeout config`

Use imperative mood; keep subject ≤ 72 characters when practical.

## Flutter / Dart naming

- **Files:** `snake_case.dart`
- **Classes / enums / typedefs:** `PascalCase`
- **Members / variables / parameters:** `lowerCamelCase`
- **Constants:** `lowerCamelCase` or `kPascalCase` for compile-time constants
- **Features:** `lib/features/<feature_name>/`
- **Tests:** `*_test.dart` next to or under `test/`

## Python naming

- **Packages / modules:** `snake_case`
- **Classes:** `PascalCase`
- **Functions / variables:** `snake_case`
- **Constants:** `UPPER_SNAKE_CASE`
- Backend root package under `backend/app/` when scaffolded (Phase 1.3+).

## Environment configuration

- Root `.env.example` documents safe defaults; copy to `.env` locally (gitignored).
- Mobile reads non-secret config via build flavors / `--dart-define` or secure remote config **never** embedding backend secrets in the app.
- Backend loads from environment variables; no secrets in source.

## Dependency management

- **Mobile:** `pubspec.yaml` lockfile (`pubspec.lock`) **committed** once the app exists.
- **Backend:** `requirements.txt` or `pyproject.toml` + lock/pins in Phase 1.3; use project `.venv` only.
- Add dependencies only when a subphase requires them; prefer mandatory stack in AGENTS.md.

## Testing requirements

- **Backend:** Pytest for API and domain logic; run before marking subphases complete when code exists.
- **Mobile:** Unit/widget tests for non-trivial logic; `flutter test` when Flutter project exists.
- Never claim passing tests without running them; record results in [PROJECT_STATUS.md](PROJECT_STATUS.md).

## Privacy-first development

- No real journal, medical, financial, or birth data in the repo.
- Encrypt sensitive columns at rest (Phase 3+).
- Minimum data in logs and crash reports.
- User content stays on device unless explicit opt-in sync (later phases).

## Error handling

- Fail closed on auth/crypto errors.
- User-facing errors: clear, non-technical; no stack traces in UI.
- Network/AI unavailable: graceful degradation with offline paths.
- Validate external input (API, AI JSON, imports).

## Logging

- No PII, tokens, or encryption keys in logs.
- Structured logs on backend; `debugPrint` / logger with levels on mobile.
- Redact URLs with credentials.

## Offline-first

- Core planner, journal, and habits must work without network.
- Queue sync operations when backend sync exists; resolve conflicts explicitly.
- Deterministic offline commands must not require LLM inference.