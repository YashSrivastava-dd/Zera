# TROUBLESHOOTING — ZERA development

## flutter / dart not found

- Ensure `~/development/flutter/bin` is on `PATH` (see [LOCAL_DEVELOPMENT.md](LOCAL_DEVELOPMENT.md)).
- Run `zsh -l -c 'flutter --version'`.

## Xcode / iOS build failures

- **Command Line Tools alone are not enough** for Simulator or device builds.
- Install **Xcode** from the App Store.
- Point developer directory:
  ```bash
  sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
  sudo xcodebuild -runFirstLaunch
  ```
- Accept the Xcode license in the GUI when prompted (requires admin interaction).

## CocoaPods missing

- Required when Flutter iOS plugins use CocoaPods (common for production iOS).
- Preferred after Homebrew: `brew install cocoapods`
- Without Homebrew: `gem install cocoapods --user-install` (avoid modifying system Ruby with sudo).

## Android SDK missing

- Expected if Android Studio is not installed. Secondary for ZERA v1.
- `flutter doctor` Android section can be ignored until you need Android builds.

## Flutter cannot reach backend

- Simulator: `API_BASE_URL=http://127.0.0.1:8000` and `make backend`.
- Android emulator: use `http://10.0.2.2:8000`, not `127.0.0.1`.
- Physical phone: `127.0.0.1` is the phone itself — set `--dart-define=API_BASE_URL=http://<your-mac-lan-ip>:8000` and bind backend only after security review (Phase 1.6 keeps API on localhost).
- Grey **Local mode** is expected when FastAPI is not running.

## Backend port 8000 in use

```bash
lsof -i :8000
ZERA_PORT=8001 scripts/run_backend.sh
```

## Invalid backend configuration

- Compare `.env` with `backend/.env.example`.
- `PORT` must be 1–65535.

## uv / Python venv

```bash
scripts/setup_backend.sh
# or: make setup
```

## CI workflow

GitHub Actions job is **workflow_dispatch only** — run manually from the Actions tab. No macOS runner (iOS builds stay local). See [LOCAL_CI.md](LOCAL_CI.md).

## Zero-cost limitations

- No paid macOS GitHub runners.
- No Ollama models downloaded in foundation phases.
- Backend must not be bound to `0.0.0.0` during personal dev without a deliberate security review.