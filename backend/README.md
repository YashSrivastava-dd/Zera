# ZERA API (backend)

Optional local FastAPI service for ZERA. Runs on **127.0.0.1** by default; no database or Ollama required.

## Requirements

- Python **3.11+** (project venv uses **3.12** via `uv`)
- Virtual environment: `backend/.venv` (not committed)

## Setup

```bash
cd backend
export PATH="$HOME/.local/bin:$PATH"   # if using uv-managed Python

uv venv .venv --python 3.12
source .venv/bin/activate
uv pip install -e ".[dev]"
```

Copy `.env.example` to `.env` for local overrides (optional).

## Run

```bash
source .venv/bin/activate
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

## Test and lint

```bash
python -m pytest -v
python -m ruff check .
python -m ruff format --check .
```

See [docs/BACKEND_SETUP.md](../docs/BACKEND_SETUP.md) and [docs/API_SPECIFICATION.md](../docs/API_SPECIFICATION.md).