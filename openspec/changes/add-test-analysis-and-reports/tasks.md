# Tasks

## 1. Database

- [ ] 1.1 Add `migrations/000004_add_test_analyses.up.sql` and `.down.sql` matching `schema.hcl`.

## 2. Backend

- [ ] 2.1 Implement `internal/test/` (`GET /api/v1/tests`, `POST /api/v1/slots/{id}/analysis`) enforcing one-time non-editable submission.
- [ ] 2.2 Implement `internal/report/` (`GET /api/v1/reports/daily`, `/weekly`, `/monthly`, `/heatmap`) in IST with participant visibility checks.
- [ ] 2.3 Implement `internal/ranking/` (`GET /api/v1/rankings/weekly`, `GET /api/v1/rankings/history`) with `sort=hours|slots` filter.
- [ ] 2.4 Mount routes in `internal/router/router.go` and add integration tests for one-time analysis, IST reports, heatmap, and weekly rankings.

## 3. Frontend

- [ ] 3.1 Add `TestsPage.tsx`, `ActivityPage.tsx`, `RankingPage.tsx`, and update `HomePage.tsx` and `BottomNav.tsx` following `design-system.md`.

## 4. Contract & verification

- [ ] 4.1 Update `contracts/openapi.yaml` and verify `go test ./...`, `npm run build`, and `npm run lint`.
