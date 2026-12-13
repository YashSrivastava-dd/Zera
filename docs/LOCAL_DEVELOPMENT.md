# LOCAL_DEVELOPMENT — ZERA

One-machine workflow for the ZERA monorepo (zero mandatory cloud spend).

## Fresh machine prerequisites

| Tool | Purpose | Install |
|------|---------|---------|
| Git | Version control | Xcode CLT or git-scm.com |
| Flutter stable | Mobile | Clone to `~/development/flutter` |
| uv | Python 3.12 + backend venv | https://docs.astral.sh/uv/ |
| Xcode (full) | iOS Simulator/device | Mac App Store (~12 GB) |
| CocoaPods | iOS native deps (when needed) | After Homebrew or `gem install --user-install` |
| Android Studio | Optional Android | Not required for iOS-first v1 |

## PATH configuration (zsh)

`~/.local/bin` (uv) is already in many profiles. **Flutter** was added with a duplicate-safe block:

```zsh
case ":$PATH:" in
  *":$HOME/development/flutter/bin:"*) ;;
  *) export PATH="$HOME/development/flutter/bin:$PATH" ;;
esac
```

A backup of `~/.zshrc` was created as `~/.zshrc.backup-zera-YYYYMMDD` before editing.

Verify in a login shell:

```bash
zsh -l -c 'which flutter uv'
```

## Quick start

```bash
git clone https://github.com/YashSrivastava-dd/Zera.git
cd Zera
make doctor
make setup          # backend .venv
make test           # backend + mobile checks
make backend        # API on 127.0.0.1:8000
make mobile         # flutter run (needs iOS toolchain for iPhone/simulator)
```

Or use `scripts/*.sh` directly from any directory (paths resolve to repo root).

## Backend

See [BACKEND_SETUP.md](BACKEND_SETUP.md). Default bind: **127.0.0.1** only.

## Mobile

See [FLUTTER_SETUP.md](FLUTTER_SETUP.md). Phase 1.5 does **not** wire Dio to the API yet.

## iOS Simulator (after Xcode)

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
open -a Simulator
cd Zera && make mobile
```

## Physical iPhone

- USB connect → trust device
- Xcode → Runner → Signing & Capabilities → your Apple ID team
- `flutter devices` then `make mobile DEVICE=<id>`
- LAN API access to Mac: **future subphase** (not Phase 1.5)

## Makefile reference

`make help` lists targets: `doctor`, `setup`, `backend`, `mobile`, `test`, `lint`, `format`, `check`, `clean`.

`make clean` removes build/cache artefacts only — not `.venv`, databases, or `.env`.