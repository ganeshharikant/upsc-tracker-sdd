# Tasks

## 1. Frontend repository

- [x] 1.1 Initialize sibling `upsc-tracker-frontend` Git repository with React, TypeScript, and Vite; verify `npm run build` succeeds.
- [x] 1.2 Add an API base-URL example and brief local startup instructions; verify the app starts with `npm run dev` and the example contains no secret.
- [x] 1.3 Add a CI workflow for the frontend build; verify the workflow runs the same build command used locally.

## 2. Backend repository

- [x] 2.1 Initialize sibling `upsc-tracker-backend` Git repository with a Go module and Chi router; verify `go test ./...` succeeds.
- [x] 2.2 Add a `GET /health` endpoint and a focused handler test; verify it returns HTTP 200 locally.
- [x] 2.3 Add ignored local environment settings, a non-secret example, and startup instructions; verify the documented command starts the API.
- [x] 2.4 Add a CI workflow for backend tests; verify the workflow runs `go test ./...`.

## 3. Local integration

- [x] 3.1 Add a local PostgreSQL Docker setup without product tables; verify `docker compose up` reaches a healthy database.
- [x] 3.2 Start frontend and backend together and verify the frontend can reach `GET /health` through its configured API URL.
