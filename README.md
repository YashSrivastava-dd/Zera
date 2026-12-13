# ZERA

**Start where you are. Rebuild in private.**

ZERA is a privacy-first, voice-enabled personal AI companion (parent project: **Zero KM**).
Founder: Yash Srivastava · [GitHub](https://github.com/YashSrivastava-dd/Zera)

## Status

- **Phase:** 1 — Project Foundation
- **Subphase:** 1.4 — FastAPI backend initialisation (**complete**)
- See [docs/PROJECT_STATUS.md](docs/PROJECT_STATUS.md) for current work and next steps.

## Repository layout

```
apps/mobile/          # Flutter app (Riverpod, GoRouter — see docs/FLUTTER_SETUP.md)
backend/              # FastAPI (optional LAN service) — see docs/BACKEND_SETUP.md
  app/
  tests/
docs/                 # Vision, roadmap, standards, audits
scripts/              # Dev helpers
infra/                # Local deployment notes (future)
```

## Configuration

- Copy [`.env.example`](.env.example) to `.env` at the repo root (gitignored).
- Never commit secrets or personal data; see [.gitignore](.gitignore).

## Principles

- Local-first; core features work without Mac backend or cloud.
- Zero mandatory paid APIs or infrastructure.
- Hindi, English, and Hinglish (incremental).
- Encrypted sensitive data; biometrics; no private content in the repo.

## Documentation

| Document | Purpose |
|----------|---------|
| [AGENTS.md](AGENTS.md) | Instructions for AI-assisted development |
| [docs/PROJECT_VISION.md](docs/PROJECT_VISION.md) | Product vision and long-term scope |
| [docs/DEVELOPMENT_ROADMAP.md](docs/DEVELOPMENT_ROADMAP.md) | 15 phases and subphases |
| [docs/DEVELOPMENT_STANDARDS.md](docs/DEVELOPMENT_STANDARDS.md) | Git, naming, testing, privacy |
| [docs/FLUTTER_SETUP.md](docs/FLUTTER_SETUP.md) | Mobile toolchain, commands, build status |
| [docs/BACKEND_SETUP.md](docs/BACKEND_SETUP.md) | Python venv, run, test |
| [docs/API_SPECIFICATION.md](docs/API_SPECIFICATION.md) | REST endpoints and errors |
| [docs/ENVIRONMENT_AUDIT.md](docs/ENVIRONMENT_AUDIT.md) | Machine and toolchain audit |
| [docs/PROJECT_STATUS.md](docs/PROJECT_STATUS.md) | Live status and next action |
| [docs/DECISIONS.md](docs/DECISIONS.md) | Architecture and technology decisions |

## License

TBD (personal project; not yet specified in repository).