# Tasks

## 1. Database and admin invitations

- [x] 1.1 Add versioned PostgreSQL migrations for the initial challenge, users, challenge members, invitations, login sessions, and avatars; verify migrations apply to a fresh local database.
- [x] 1.2 Add a local admin CLI that creates a single-use code bound to an invited email and prints it once; verify only its hash is persisted and document how the admin manually emails it.

## 2. Backend account access

- [x] 2.1 Implement atomic registration with invitation validation, unique username, and capacity enforcement; verify integration tests cover success, reused/wrong-email codes, duplicate usernames, and concurrent registration at the five-user limit.
- [x] 2.2 Implement password hashing, username/password login, server-side cookie sessions, logout, and authentication middleware; verify tests cover correct and incorrect credentials, private access, and session invalidation.
- [x] 2.3 Implement own-profile read and 1 MB JPEG/PNG/WebP avatar upload and retrieval; verify tests reject another user's update, unsupported content, and oversized files.
- [x] 2.4 Document account routes and local environment settings in the backend README; verify the documented commands and `go test ./...` run successfully.

## 3. Frontend account screens

- [x] 3.1 Add signup and login screens with invitation code, invited email, username, and password inputs; verify successful and rejected registration/login states in the running app.
- [x] 3.2 Add authenticated navigation, logout, and a signed-in Home placeholder; verify private views redirect to login after logout.
- [x] 3.3 Add Profile with own username and picture upload; verify the updated picture is visible after refresh and `npm run build` passes.

## 4. Shared contract and integration

- [x] 4.1 Write the account and invitation registration API in `contracts/openapi.yaml`; verify request, response, and error schemas match the implemented routes.
- [x] 4.2 Exercise the complete local flow against PostgreSQL: generate a test invite, register, log in, view/update profile, log out, and reject invite reuse; verify results against both OpenSpec capability specs.

## Workflow follow-up

- Archive the OpenSpec change after implementation and review.
