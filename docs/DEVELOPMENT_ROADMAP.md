# DEVELOPMENT_ROADMAP — ZERA

Phases are sequential. Subphases may be executed one at a time per [PROJECT_STATUS.md](PROJECT_STATUS.md).

---

## Phase 1: Project Foundation

| Subphase | Title | Goal |
|----------|-------|------|
| 1.1 | Environment audit and blueprint | Toolchain audit, docs, architecture (**done**) |
| 1.2 | Environment setup, Git, monorepo init | Git feature branch, monorepo skeleton, root config, standards, Cursor rules, first push |
| 1.3 | Flutter application initialisation | `apps/mobile`, Riverpod, GoRouter, home screen, tests (**done**) |
| 1.4 | FastAPI backend initialisation | Health, capabilities, config, tests, docs (**done**) |
| 1.5 | Toolchain, local CI, env validation | Scripts, Makefile, GitHub Actions (dispatch), docs (**done**) |
| 1.6 | Flutter ↔ FastAPI integration | Dio, Riverpod, offline status, tests (**done**) |
| 1.7 | Phase 1 review / merge prep | Merge `feature/zera-foundation` → `main` when ready (optional) |

## Phase 2: Design System and User Interface

| Subphase | Title | Goal |
|----------|-------|------|
| 2.1 | Flutter app shell | `apps/mobile` create, GoRouter, theme tokens |
| 2.2 | Design system | Typography, colour, spacing, dark mode |
| 2.3 | Core navigation | Tabs/shell, settings scaffold |
| 2.4 | Accessibility and i18n scaffold | EN/HI strings structure |
| 2.5 | UI phase review | Snapshot/widget smoke tests |

## Phase 3: Database and Privacy

| Subphase | Title | Goal |
|----------|-------|------|
| 3.1 | Drift schema v0 | Users, settings, metadata |
| 3.2 | Encryption layer | Sensitive field encryption, keychain/keystore |
| 3.3 | Biometric gate | App lock, optional per-module lock |
| 3.4 | Backup/export | Local encrypted export only |
| 3.5 | Privacy phase review | Threat model doc |

## Phase 4: Voice Intelligence

| Subphase | Title | Goal |
|----------|-------|------|
| 4.1 | Speech input (on-device) | STT integration, permissions |
| 4.2 | TTS output | Hindi/English voices where available |
| 4.3 | Voice UI patterns | Push-to-talk, transcripts |
| 4.4 | Offline command routing | Deterministic intents without LLM |
| 4.5 | Voice phase review | Latency and battery notes |

## Phase 5: AI Intelligence

| Subphase | Title | Goal |
|----------|-------|------|
| 5.1 | AI abstraction | Provider interface (Ollama, future) |
| 5.2 | Ollama client | HTTP API, model config, timeouts |
| 5.3 | Structured outputs | JSON/schema for commands and summaries |
| 5.4 | RAG (optional) | Local embeddings + sqlite/vec when justified |
| 5.5 | AI phase review | Model size guidance for 8 GB RAM |

## Phase 6: Personal Memory

| Subphase | Title | Goal |
|----------|-------|------|
| 6.1 | Memory model | Facts, preferences, timeline |
| 6.2 | Capture flows | Chat and quick note to memory |
| 6.3 | Retrieval | Context builder for AI |
| 6.4 | User control | View, edit, delete, pause learning |
| 6.5 | Memory phase review | |

## Phase 7: Daily Life Management

| Subphase | Title | Goal |
|----------|-------|------|
| 7.1 | Tasks and calendar | Offline tasks, reminders |
| 7.2 | Habits | Streaks, routines |
| 7.3 | Day planner | Morning/evening flows |
| 7.4 | Notifications | Local notifications |
| 7.5 | Daily life review | |

## Phase 8: Financial Management

| Subphase | Title | Goal |
|----------|-------|------|
| 8.1 | Accounts and categories | Local ledger |
| 8.2 | Transactions | Manual entry, import scaffold |
| 8.3 | Budgets and goals | Non-advisory insights |
| 8.4 | Reports | Charts offline |
| 8.5 | Finance review | Disclaimers |

## Phase 9: Health and Recovery

| Subphase | Title | Goal |
|----------|-------|------|
| 9.1 | Health journal | Symptoms, mood (non-clinical) |
| 9.2 | Recovery tracking | Custom metrics |
| 9.3 | Wellness habits | Sleep, movement logs |
| 9.4 | Integrations (optional) | HealthKit read-only where allowed |
| 9.5 | Health review | Medical disclaimer |

## Phase 10: Spirituality and Self-Discovery

| Subphase | Title | Goal |
|----------|-------|------|
| 10.1 | Practice tracker | Meditation, gratitude |
| 10.2 | Japa counter | Mantra sessions |
| 10.3 | Gita module | Verses, references, HI/EN |
| 10.4 | Itihasa and scriptures | Curated paths |
| 10.5 | Spiritual journal | Values, purpose |
| 10.6 | Spirituality review | Content sourcing policy |

## Phase 11: Vedic Astrology and Jyotish Learning

| Subphase | Title | Goal |
|----------|-------|------|
| 11.1 | Birth chart data model | Encrypted birth details |
| 11.2 | Astronomy core | Lahiri, positions, houses |
| 11.3 | Kundli UI | Chart display |
| 11.4 | Dasha, transits, divisional | Computed tables |
| 11.5 | Panchang and nakshatras | |
| 11.6 | Curriculum and quizzes | Lessons, disclaimers |
| 11.7 | Jyotish review | Separate belief vs science UI |

## Phase 12: Career and Income

| Subphase | Title | Goal |
|----------|-------|------|
| 12.1 | Goals and skills | Local profile |
| 12.2 | Job search assistant | AI drafts, user edits |
| 12.3 | Learning plan | Courses, milestones |
| 12.4 | Income tracking | Link to finance module |
| 12.5 | Career review | |

## Phase 13: Private Diary and Documentary

| Subphase | Title | Goal |
|----------|-------|------|
| 13.1 | Rich journal | Text, voice attachments |
| 13.2 | Media | Photos local-only |
| 13.3 | Search | Encrypted index |
| 13.4 | Documentary timeline | Life events |
| 13.5 | Diary review | |

## Phase 14: Dreams and World Tour

| Subphase | Title | Goal |
|----------|-------|------|
| 14.1 | Dream board | Vision items |
| 14.2 | Travel planning | Trips, budgets offline |
| 14.3 | Dream journal | Optional link to diary |
| 14.4 | Phase 14 review | |

## Phase 15: Advanced AI and Personal Release

| Subphase | Title | Goal |
|----------|-------|------|
| 15.1 | Backend sync (optional) | FastAPI, conflict rules |
| 15.2 | Multi-device | Same LAN / optional tunnel |
| 15.3 | Model orchestration | Routing by task size |
| 15.4 | Hardening | Security pass, perf |
| 15.5 | Personal release packaging | Build, signing, docs |

---

## Backend (cross-cutting)

Backend work is **optional** until Phase 15 unless a subphase explicitly needs it:

| Subphase | Title | Goal |
|----------|-------|------|
| B.1 | FastAPI skeleton | Health, version, CORS for LAN |
| B.2 | SQLAlchemy + Alembic | Shared migrations pattern |
| B.3 | AI proxy | Optional Ollama forwarder |
| B.4 | Sync API | When mobile sync is defined |

Insert backend subphases into the roadmap when [PROJECT_STATUS.md](PROJECT_STATUS.md) schedules them.