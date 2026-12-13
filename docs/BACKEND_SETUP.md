# BACKEND_SETUP — ZERA API

**Location:** `backend/`
**Last updated:** 2026-12-13 (Phase 1.4)

## Python environment

| Item | Value |
|------|--------|
| Required | Python **≥ 3.11** |
| Project venv | `backend/.venv` with **CPython 3.12.16** (via `uv`) |
| System Python | **Not used** for installs (3.9.6 on macOS remains untouched) |

Install `uv` (optional but used during bootstrap):

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
uv python install 3.12
```

## Setup

```bash
cd backend
uv venv .venv --python 3.12
source .venv/bin/activate
uv pip install -r requirements.txt
# or editable dev install:
uv pip install -e ".[dev]"
cp .env.example .env   # optional local overrides
```

## Run

```bash
source .venv/bin/activate
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

Default bind: **127.0.0.1** only (not exposed to LAN unless you change `HOST` deliberately).

## Quality checks

```bash
python -m pytest -v
python -m ruff check .
python -m ruff format --check .
```

## Dependency versions (Phase 1.4 lock)

See `backend/requirements.txt`. Direct runtime packages include FastAPI, Uvicorn, Pydantic v2, pydantic-settings, HTTPX.

## Security limitations (Phase 1.4)

- No authentication; localhost-only by default.
- No unrestricted CORS middleware.
- Request bodies and auth headers are not logged.
- Physical iPhone access will need explicit LAN/TLS configuration in a future subphase (not Phase 1.4).

## Flutter integration (future)

Mobile will call `GET /api/v1/capabilities` to detect optional backend features. Dio base URL will point at developer-configured host (never embed backend secrets in the app).

## Troubleshooting

| Issue | Action |
|-------|--------|
| Port 8000 in use | `lsof -i :8000` or run with `--port 8001` temporarily |
| Invalid config | Check `.env` values against `.env.example`; `PORT` must be 1–65535 |
| Wrong Python | Activate `.venv` and run `python --version` (expect 3.12.x) |