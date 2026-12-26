# Proposal

## Why

Before aspirants can start study slots, they need to create and manage their own personal study subjects (such as Indian Polity, Geography, or Current Affairs).

## What Changes

- Add user-owned subject creation, listing, renaming, and detail viewing.
- Enforce per-user unique subject names (case-insensitive) in PostgreSQL.
- Add backend `internal/subject/` module (`model`, `repository`, `service`, `handler`) and mount routes in `internal/router/router.go`.
- Add `SubjectsPage` and navigation entry in `upsc-tracker-frontend/src/pages/`.

## Capabilities

- `subject-management`: authenticated participants can create, list, view, and rename their own study subjects.

## Impact

- `upsc-tracker-backend`: new migration (`000002_add_subjects`), `internal/subject/` package, router wiring.
- `upsc-tracker-frontend`: `src/pages/SubjectsPage.tsx` and API client methods.
- `upsc-tracker-sdd`: `contracts/openapi.yaml` updated with subject endpoints.
