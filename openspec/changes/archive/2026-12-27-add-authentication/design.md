# Design

## Context

See `proposal.md` and the two capability specs. The Go API and React frontend currently have only foundation code. PostgreSQL runs locally through Docker Compose. The challenge start date remains undecided and is not needed for account creation.

## Goals / Non-Goals

**Goals:** implement private registration, username/password sessions, own-profile access, and profile-picture changes across the two repositories.

**Non-Goals:** automatic email, password recovery, timer/session tracking, ranking, or public signup.

## Decisions

1. **Invitation generation:** add a local admin CLI that takes an invited email address, creates a cryptographically random code, stores only its hash, and prints the raw code once. The admin emails it manually. A CLI avoids an admin website and email-service setup for five invites. The code is bound to the invited email address and is consumed only after successful registration.
2. **Registration transaction:** create the user, challenge membership, and invitation-use mark in one PostgreSQL transaction. Lock the challenge membership limit check so concurrent registrations cannot exceed five. Keep challenge capacity configurable and start date nullable until the calendar decision is made.
3. **Passwords and login:** store password hashes, never plaintext. Issue a random server-side session token after successful username/password login. Store a hash of that token in PostgreSQL and send the token in an HttpOnly cookie. Logout invalidates the server session. For local development the cookie is same-site; deployment must put frontend and API behind a compatible origin before enabling secure cookies.
4. **Profile pictures:** for the first five users, accept a small JPEG, PNG, or WebP image (maximum 1 MB) and store its bytes in a separate PostgreSQL avatar record. This avoids depending on cloud object storage during local development. Move images to object storage if public use makes database storage inappropriate. The API checks ownership before changing a picture.
5. **API and frontend:** add registration, login, logout, own-profile, and own-avatar endpoints under `/api/v1`. Add signup, login, and profile screens; after login, route to a simple signed-in home placeholder until Home is implemented in a later change. The frontend calls the API through the local Vite proxy.

## Risks / Trade-offs

- [An emailed code can be forwarded] → bind it to the invited email and allow a single successful use.
- [Concurrent signups could exceed five] → enforce the capacity check and invitation consumption in one transaction.
- [Session cookies can be misconfigured across hosted domains] → keep local same-origin proxying, document deployment cookie/origin configuration, and test it before public hosting.
- [Images increase database size] → cap uploads at 1 MB and isolate avatar bytes from account rows.
- [A lost password cannot be self-recovered yet] → password recovery is a later product decision; the initial admin can assist manually without exposing password hashes.

## Migration Plan

Add versioned SQL migrations for users, invitations, challenges, challenge members, login sessions, and avatars. Seed the initial challenge with capacity five and a nullable start date. Apply migrations locally, then generate and manually email five invitations. Roll back only in a fresh development database; do not drop accounts after real users register.
