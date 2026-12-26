# Tasks

## 1. Database

- [ ] 1.1 Add `migrations/000003_add_slots.up.sql` and `.down.sql` for `slots` and `study_pauses` matching `schema.hcl`.

## 2. Backend

- [ ] 2.1 Implement `internal/session/` (`model.go`, `repository.go`, `service.go`, `handler.go`) and mount `/api/v1/slots*` routes in `internal/router/router.go`.
- [ ] 2.2 Implement server-side reconciliation for max-duration expiration, 20-minute pause timeout, and heartbeat grace.
- [ ] 2.3 Add integration tests for single-active-slot, study pause/resume, 20-min pause timeout, max-duration cap, test slot stop + attempts, and refresh recovery.

## 3. Frontend

- [ ] 3.1 Add slot API functions in `src/services/api.ts` and `src/pages/TimerPage.tsx` (start study/test slot, live display timer synced to server `active_seconds`, pause/resume/stop, heartbeat + `pagehide` beacon).

## 4. Contract & verification

- [ ] 4.1 Update `contracts/openapi.yaml` with `/api/v1/slots*` endpoints and verify `go test ./...`, `npm run build`, and `npm run lint`.
