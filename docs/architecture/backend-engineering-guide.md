# Backend Engineering Guide (`upsc-tracker-backend`)

This guide defines the required structure, layering, and conventions for `upsc-tracker-backend`. All new modules must follow this architecture.

## 1. Directory Layout

```text
upsc-tracker-backend/
├── cmd/
│   ├── api/            # HTTP server entrypoint (wiring only, no route/business logic)
│   ├── migrate/        # SQL migration runner
│   └── invite/         # Local admin CLI for single-use invitations
├── internal/
│   ├── router/         # Central Chi route registration & middleware wiring
│   ├── database/       # pgxpool connection & migration runner
│   ├── httpx/          # Shared JSON request/response & error helpers
│   ├── auth/           # Authentication module
│   ├── user/           # User profile & avatar module
│   ├── challenge/      # Challenge summary & membership module
│   ├── subject/        # Study subjects module (upcoming)
│   ├── session/        # Study & test slot timer module (upcoming)
│   ├── test/           # Test attempts & one-time analysis (upcoming)
│   ├── report/         # Daily/weekly/monthly reports & heatmap (upcoming)
│   └── ranking/        # Weekly leaderboard & history (upcoming)
├── migrations/         # Versioned SQL migrations (*.up.sql / *.down.sql)
├── schema.hcl          # Declarative Atlas PostgreSQL schema
└── docker-compose.yml  # Local PostgreSQL (port 5433)
```

## 2. Clean Layered Architecture (Per Module)

Every domain module under `internal/<domain>/` MUST separate concerns into distinct files:

| File | Responsibility | Rules |
| --- | --- | --- |
| `model.go` | Domain structs, request/response DTOs, domain error variables | No SQL, no `http.Request` / `http.ResponseWriter` |
| `repository.go` | PostgreSQL queries & transactions (`pgxpool.Pool`) | Interface + `PGRepository`; no HTTP status codes or business rules |
| `service.go` | Business logic, validation, password/token hashing, time calculations | Depends on `Repository` interface; unit-testable without HTTP |
| `handler.go` | HTTP controllers: decode request, call `Service`, map errors to HTTP status | No SQL queries; no direct DB pool access |
| `middleware.go` | Module-specific HTTP middleware (e.g. `auth.RequireAuth`) | Delegates token verification to `Service` |

## 3. Routing Rules (`internal/router/`)

- **Never** define API routes or inline SQL handlers inside `cmd/api/main.go`.
- `cmd/api/main.go` only loads environment config, connects to PostgreSQL, runs migrations, constructs repositories/services/handlers, and passes them to `router.New(...)`.
- `internal/router/router.go` is the single place where `/health` and `/api/v1/*` routes, middleware groups (`RequireAuth`), and HTTP methods are mounted.

## 4. Schema & Migrations (`schema.hcl` + `migrations/`)

- `schema.hcl` (Atlas HCL) is the declarative schema design for PostgreSQL.
- All timestamps are stored as `TIMESTAMPTZ` in UTC; IST (`Asia/Kolkata`) boundaries are applied in queries/services.
- Every schema change is applied via versioned `migrations/00000X_*.up.sql` files and kept in sync with `schema.hcl`.
- Use `atlas schema fmt` to format `schema.hcl`.

## 5. Error & Transaction Conventions

- Return structured JSON errors via `httpx.WriteError(w, status, code, message)`.
- Multi-step invariants (e.g., invite consumption + participant capacity check, or starting a slot while enforcing one active slot per user) MUST run inside a single PostgreSQL transaction with row-level locking (`FOR UPDATE`) or unique partial indexes.
