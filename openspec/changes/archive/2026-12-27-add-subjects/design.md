# Design

## Context

`add-authentication` is archived and `schema.hcl` already defines the `subjects` table (`id`, `user_id`, `name`, `created_at`, `updated_at` with unique index on `(user_id, lower(name))`).

## Goals / Non-Goals

- **Goals:** per-user subject CRUD (`GET /api/v1/subjects`, `POST /api/v1/subjects`, `GET /api/v1/subjects/{id}`, `PATCH /api/v1/subjects/{id}`), clean `internal/subject/` layering, and `src/pages/SubjectsPage.tsx`.
- **Non-Goals:** subject-level study hours aggregation (belongs to `add-study-and-test-sessions` and `add-reports`), deleting subjects referenced by existing slots.

## Decisions

1. **Ownership & uniqueness:** enforce `user_id = authUser.ID` on all queries and a unique index on `(user_id, lower(name))` in PostgreSQL.
2. **Backend layering:** follow `docs/architecture/backend-engineering-guide.md` (`model.go`, `repository.go`, `service.go`, `handler.go`) and mount in `internal/router/router.go`.
3. **Frontend pages:** add `src/pages/SubjectsPage.tsx` using the `docs/design/design-system.md` tokens and `BottomNav` entry.
