# AGENTS.md — ZERA development instructions

Persistent guidance for every AI-assisted session on this repository.

## Project identity

- **Name:** ZERA (parent: Zero KM)
- **Tagline:** Start where you are. Rebuild in private.
- **Owner:** Yash Srivastava
- **Remote:** https://github.com/YashSrivastava-dd/Zera
- **Audience (v1):** Personal use only

## Mandatory stack

**Mobile:** Flutter, Dart, Riverpod, GoRouter, Dio, Drift, SQLite
**Backend:** Python, FastAPI, Pydantic, SQLAlchemy, Alembic, Uvicorn, Pytest, Ruff
**AI:** Ollama, lightweight local models, provider-independent AI layer, RAG when justified, structured outputs, deterministic offline commands
**Security:** Encrypted sensitive records, secure key storage, biometric auth, local-first processing

Do **not** use SwiftUI as the primary UI framework.

## Architectural rules

1. **Local-first:** Tasks, journal, habits, and offline commands must work with no network and no backend.
2. **Optional backend:** FastAPI on the Mac is an enhancement (sync, heavy AI, batch jobs), not a hard dependency.
3. **Optional Ollama:** Mobile talks to Ollama via configurable base URL (e.g. LAN). Graceful degradation when unreachable.
4. **Feature-first modules:** Group by domain (`planner`, `finance`, `journal`, `voice`, `ai`, `spirituality`, `jyotish`, etc.), not by technical layer only.
5. **Monorepo roots:** `apps/mobile/`, `backend/` (`app/`, `tests/`), `docs/`, `scripts/`, `infra/` — avoid extra top-level packages until needed.
6. **Astrology:** Use verified astronomical calculations (e.g. Lahiri ayanamsha); never invent positions with LLMs. Label traditional belief vs established science. No authoritative medical/financial advice from astrology.
7. **Spiritual content:** Sanskrit and scripture references must be verifiable; include Hindi/English explanations and practical application.

## Phase discipline

- Work only the **current subphase** named in [docs/PROJECT_STATUS.md](docs/PROJECT_STATUS.md).
- Do **not** auto-start the next subphase without explicit user instruction.
- Do **not** commit, push, deploy, or change repo visibility unless the user asks.
- Do **not** install dependencies unless the subphase requires it.
- Do **not** add dependencies without justification; prefer stdlib and stack listed above.
- Never fabricate test results or environment capabilities.

## Privacy and repository hygiene

- Never commit real financial data, medical records, journal entries, or birth details.
- Use fixtures, placeholders, and local-only config (e.g. `.env` gitignored) for secrets.
- Do not expose credentials in logs or documentation.

## Code quality

- Match existing style in each area; minimal diffs.
- Backend: Ruff for lint/format; Pytest for tests.
- Mobile: idiomatic Flutter; Riverpod for state; GoRouter for navigation.
- Comments only for non-obvious business or security logic.

## Communication

- Update [docs/PROJECT_STATUS.md](docs/PROJECT_STATUS.md) when completing a subphase.
- Record significant choices in [docs/DECISIONS.md](docs/DECISIONS.md).
- Refresh [docs/ENVIRONMENT_AUDIT.md](docs/ENVIRONMENT_AUDIT.md) when toolchain changes materially.

## Hardware constraints (reference)

- Apple Silicon M1, **8 GB RAM** — limit concurrent Xcode, emulators, and large Ollama models; prefer small quantised models and on-device SQLite.

## Languages

- UI and AI must support **English, Hindi, and Hinglish** over the product roadmap; implement incrementally per phase.