# LOCAL_CI — ZERA

## On your Mac

| Command | What it runs |
|---------|----------------|
| `make check` | `scripts/check_all.sh` — doctor, backend tests, mobile tests, HTTP smoke (TestClient) |
| `make test-backend` | Ruff + Pytest |
| `make test-mobile` | dart format check, `flutter analyze`, `flutter test` |
| `scripts/doctor.sh` | Toolchain presence (failures vs optional skips) |

Skipped tools are labeled **SKIP**, not PASS.

## GitHub Actions

Workflow: `.github/workflows/ci.yml`

- **Trigger:** `workflow_dispatch` only (manual). No push/PR automation in Phase 1.5.
- **Runner:** `ubuntu-latest` (free tier).
- **Permissions:** `contents: read` only.
- **Steps:** uv + Python 3.12 backend (Ruff, Pytest); Flutter stable (format check, analyze, widget tests).
- **Not included:** iOS builds, CocoaPods, Android SDK, deploy, secrets.

### Run manually

1. Push branch to GitHub.
2. Repository → **Actions** → **CI** → **Run workflow**.

## Expected local test counts (Phase 1.5 baseline)

- Backend: **12** pytest tests
- Mobile: **7** widget tests

Report actual counts after changes; do not assume green without running commands.