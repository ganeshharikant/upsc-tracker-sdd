# Proposal

## Why

The SDD repository now contains product and technical drafts, but the frontend and backend repositories have not been initialized. A small foundation milestone will make local integration and later feature work reproducible.

## What Changes

- Plan initialization of separate frontend and backend repositories in the shared workspace.
- Establish local development commands, environment-variable examples, and a basic API health check.
- Establish a minimal integration check and CI checks for both repositories.
- Keep feature implementation, database migrations, and production deployment for later changes.

## Capabilities

No user-facing capability changes. This change covers tooling and repository foundation only, so `skip_specs: true` is set.

## Impact

When implemented after specification approval, this change will affect the future frontend and backend repositories, local setup documentation, and CI configuration. It does not change the current SDD product rules or API contract.
