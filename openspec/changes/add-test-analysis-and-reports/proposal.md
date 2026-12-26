# Proposal

## Why

With authentication, subjects, and study/test slot timers in place, aspirants need to submit one-time detailed test analysis, review daily/weekly/monthly preparation reports and challenge heatmaps, and compare progress on the weekly leaderboard and weekly history.

## What Changes

- Add PostgreSQL migration `000004_add_test_analyses` matching `schema.hcl`.
- Implement `internal/test/` (`model`, `repository`, `service`, `handler`) for listing finished test slots and submitting one-time non-editable test analysis.
- Implement `internal/report/` (`model`, `repository`, `service`, `handler`) for IST-based daily, weekly, and monthly reports, subject-wise breakdown, and challenge heatmap (viewable across challenge participants).
- Implement `internal/ranking/` (`model`, `repository`, `service`, `handler`) for Monday–Sunday IST weekly leaderboard (study-time rank + finished-slot-count filter) and previous weeks' history.
- Add `TestsPage.tsx`, `ActivityPage.tsx`, `RankingPage.tsx`, and `WeeklyHistoryPage.tsx` in `upsc-tracker-frontend/src/pages/`.

## Capabilities

- `test-analysis`: list test slots and submit one-time, immutable detailed test analysis.
- `reports-and-rankings`: IST daily/weekly/monthly reports, challenge heatmap, weekly leaderboard, and weekly history.

## Impact

- `upsc-tracker-backend`: `000004_add_test_analyses`, `internal/test/`, `internal/report/`, `internal/ranking/`, `internal/router/router.go`.
- `upsc-tracker-frontend`: `TestsPage.tsx`, `ActivityPage.tsx`, `RankingPage.tsx`, `HomePage.tsx` summary widgets, `BottomNav.tsx`.
- `upsc-tracker-sdd`: `contracts/openapi.yaml` updated with test, report, and ranking endpoints.
