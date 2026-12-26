# Design

## Context

`add-subjects` is archived and `schema.hcl` defines `slots` and `study_pauses`. This change introduces the core timer engine.

## Goals / Non-Goals

- **Goals:** server-authoritative `slots` + `study_pauses`, one-active-slot enforcement via DB partial unique index, lazy + heartbeat reconciliation (safe for sleeping free-tier servers), and clean `internal/session/` layering.
- **Non-Goals:** detailed one-time test analysis (`test_analyses`), daily/weekly/monthly reports, heatmap, or leaderboard.

## Proposed Decisions for User Confirmation

1. **Heartbeat & grace period:** frontend sends `POST /api/v1/slots/{id}/heartbeat` every 30s while a study slot is open, plus `navigator.sendBeacon` pause on `pagehide`. If no heartbeat arrives for 90s on a running study slot, reconciliation treats it as paused (`connection_lost`) from `last_seen_at` and auto-closes after 20 minutes.
2. **Test slot browser-close behavior:** test slots have no pause/resume (`BR-10`), so they remain `running` on the server across refresh/close until Stop or `max_duration_seconds` is reached.

## Technical Notes

- Reconcile active slot state on `GET /api/v1/slots/active`, `POST /api/v1/slots`, `pause`, `resume`, `stop`, and `heartbeat` inside a transaction (`SELECT ... FOR UPDATE`).
- Store all timestamps in UTC (`TIMESTAMPTZ`).
