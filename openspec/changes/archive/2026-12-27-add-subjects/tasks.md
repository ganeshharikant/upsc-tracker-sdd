# Tasks

## 1. Database

- [x] 1.1 Add `migrations/000002_add_subjects.up.sql` and `.down.sql` matching `schema.hcl`; verify migration applies cleanly.

## 2. Backend

- [x] 2.1 Add `internal/subject/model.go`, `repository.go`, `service.go`, and `handler.go` and mount `/api/v1/subjects` routes in `internal/router/router.go`.
- [x] 2.2 Add integration tests covering create, duplicate rejection, list isolation, own-subject rename, and cross-user access rejection (`403`/`404`).

## 3. Frontend

- [x] 3.1 Add subject API functions in `src/services/api.ts` and `src/pages/SubjectsPage.tsx` following `design-system.md`; add Subjects tab to `BottomNav`.

## 4. Contract & verification

- [x] 4.1 Update `contracts/openapi.yaml` with subject endpoints and verify `go test ./...`, `npm run build`, and `npm run lint`.
