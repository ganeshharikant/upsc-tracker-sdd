# Proposal

## Why

UPSC aspirants need a server-authoritative study and test timer that enforces one active slot at a time, tracks study pauses accurately, restores after page refresh, and prevents client-side timer tampering.

## What Changes

- Add PostgreSQL migrations for `slots` and `study_pauses` matching `schema.hcl`.
- Implement `internal/session/` (`model`, `repository`, `service`, `handler`) with:
  - Start study slot (requires owned `subject_id` and `max_duration_seconds` <= 7200) or test slot (`max_duration_seconds` > 0, no 2h cap).
  - Enforce one active (`running` or `paused`) slot per user.
  - Study-only `pause`, `resume`, and `heartbeat` (auto-pause on connection loss after grace period, auto-close after 20 minutes paused).
  - `stop` slot (recording `questions_attempted` when stopping a test slot) and `GET /api/v1/slots/active` recovery + server-side reconciliation.
- Add `StudyTimerPage` / `TestsPage` slot timer UI in `upsc-tracker-frontend/src/pages/`.

## Capabilities

- `study-and-test-sessions`: server-authoritative study and test slot lifecycle, pause/resume, heartbeat recovery, and automatic expiration.

## Impact

- `upsc-tracker-backend`: `000003_add_slots` migration, `internal/session/` module, `internal/router/router.go`.
- `upsc-tracker-frontend`: `src/pages/TimerPage.tsx` (or `StudyTimerPage.tsx`), `HomePage.tsx` quick-start actions, `src/services/api.ts`.
- `upsc-tracker-sdd`: `contracts/openapi.yaml` updated with `/api/v1/slots/*` endpoints.
