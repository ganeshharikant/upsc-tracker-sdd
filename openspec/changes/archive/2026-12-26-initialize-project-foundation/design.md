# Design

## Context

See `proposal.md`. The shared workspace currently contains only the SDD Git repository. Product rules are in `planner.md`; this foundation change does not implement them.

## Goals / Non-Goals

- Goal: make frontend and backend development start and verify locally with clear repository boundaries.
- Non-goal: implement authentication, slots, tests, reports, database tables, or deployment.

## Decisions

- Use sibling `upsc-tracker-frontend` and `upsc-tracker-backend` repositories so each has its own Git history while the SDD repository remains the planning source. A single repository was considered, but the project plan explicitly calls for three repositories.
- Scaffold frontend with React, TypeScript, and Vite; scaffold backend with Go and Chi. These follow the technical direction in the product discussion and should be reviewed before the change is applied.
- Add a backend health endpoint and a frontend API base-URL setting only. This proves local connectivity without inventing product endpoints.
- Keep PostgreSQL in local Docker setup, but do not add product migrations in this change. Database credentials belong in ignored local environment files with examples committed.
- Run lightweight repository checks in CI: frontend build and backend tests. Local integration verifies the frontend can reach the health endpoint.

## Risks / Trade-offs

- Separate repositories can drift → keep the shared plan and later OpenAPI contract in SDD; integration checks will use sibling repositories.
- Local Docker may be unavailable on some machines → document startup and verify Docker before running database-dependent work.
- A health endpoint alone does not prove product behavior → feature changes will add their own acceptance tests.

## Migration Plan

Create the two sibling repositories after this change is reviewed. Revert scaffolds independently if necessary; no user data or database migration is involved.
