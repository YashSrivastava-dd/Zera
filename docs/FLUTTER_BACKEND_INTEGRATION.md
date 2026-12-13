# FLUTTER_BACKEND_INTEGRATION — ZERA

Phase 1.6 connects `apps/mobile` to the optional FastAPI backend using **Dio** and **Riverpod**, while keeping **offline-first** startup.

## Architecture

```
EnvironmentConfig (--dart-define)
        ↓
dioProvider → ApiClient → BackendService
        ↓
BackendConnectionNotifier (states)
        ↓
Home status UI + debug Diagnostics
```

## Compile-time configuration

| Define | Default | Purpose |
|--------|---------|---------|
| `ZERA_ENV` | `development` | `development` \| `testing` \| `production` |
| `API_BASE_URL` | `http://127.0.0.1:8000` | Backend origin (no path suffix) |
| `ZERA_AUTO_CONNECT` | `true` | Background check on startup |

### Example runs

```bash
# iOS Simulator / macOS loopback
flutter run --dart-define=API_BASE_URL=http://127.0.0.1:8000

# Android Emulator → host machine
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000

# Physical device (replace with YOUR Mac LAN IP — do not commit)
flutter run --dart-define=API_BASE_URL=http://192.0.2.10:8000
```

`192.0.2.10` is documentation-only (TEST-NET-1). Use your LAN IP at runtime.

**Backend** must stay on `127.0.0.1` unless you deliberately expose it; phone cannot use `127.0.0.1` to reach your Mac.

## Connection states

| UI | State |
|----|--------|
| Green | `connected` — health + capabilities succeeded |
| Amber | `checking` |
| Grey | `disconnected` / `unknown` — local mode |
| Red | `error` — user-initiated failure or hard error |

**AI chat** is enabled only when `capabilities.features.ai_chat == true` (currently always `false`). Health alone does **not** enable AI.

## Offline-first rules

- App launches immediately; health check runs in a microtask when `ZERA_AUTO_CONNECT=true`.
- No blocking splash waiting for API.
- Retry button calls `refresh(userInitiated: true)` without aggressive polling.
- Duplicate in-flight checks are suppressed.

## Diagnostics (debug only)

Route: `/dev/diagnostics` (registered only in `kDebugMode`). Button on home in debug builds.

## Testing

```bash
cd apps/mobile
flutter test --dart-define=ZERA_AUTO_CONNECT=false
```

Optional live tests (require `make backend`):

```bash
flutter test test/integration/live_backend_integration_test.dart
```

## Security

- No TLS bypass, no `NSAllowsArbitraryLoads` changes in this phase.
- Dio does not log bodies or credentials.
- Production builds hide diagnostics; use HTTPS in production when a remote API exists (future).