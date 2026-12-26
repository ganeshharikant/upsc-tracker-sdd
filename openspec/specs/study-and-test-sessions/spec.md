# study-and-test-sessions Specification

## Purpose

Provides server-authoritative study and test slot timing with single-active-slot enforcement, study pause/resume, and browser-close/refresh recovery.

## Requirements

### Requirement: Single active slot per user

The system SHALL allow at most one active (`running` or `paused`) slot per user across both study and test types.

#### Scenario: Start study slot with no active slot

- **WHEN** an authenticated user selects an owned subject and a valid duration up to 7200 seconds and has no active slot
- **THEN** the system creates a running study slot with server-side timestamps

#### Scenario: Start slot while another slot is active

- **WHEN** an authenticated user attempts to start a study or test slot while they already have an active slot
- **THEN** the system rejects the request

### Requirement: Study pause, resume, and 20-minute timeout

The system SHALL allow pausing and resuming a running study slot, exclude paused time from active study duration, and close the slot if paused for 20 minutes without resuming.

#### Scenario: Manual pause and resume

- **WHEN** an authenticated user pauses a running study slot and later resumes it within 20 minutes
- **THEN** the paused interval is excluded from active duration and the slot's expected end time extends by the paused duration

#### Scenario: Pause timeout reached

- **WHEN** a study slot remains paused for 20 minutes or longer without being resumed
- **THEN** the system automatically closes the slot and excludes the paused time

#### Scenario: Test slot pause rejected

- **WHEN** an authenticated user attempts to pause or resume a test slot
- **THEN** the system rejects the request

### Requirement: Server-authoritative expiration and recovery

The system SHALL compute recorded active duration from persisted server timestamps, automatically finalize slots at their active-time limit, and restore the active slot on refresh.

#### Scenario: Study slot reaches maximum active duration

- **WHEN** active study time reaches `max_duration_seconds`
- **THEN** the system finalizes the slot with `active_seconds` capped at `max_duration_seconds`

#### Scenario: Restore active slot on refresh

- **WHEN** an authenticated user refreshes the browser and requests the active slot
- **THEN** the system returns the current slot state and remaining active seconds computed by the server

### Requirement: Stop slot and record test attempts

The system SHALL allow an authenticated user to stop a running or paused slot early and record `questions_attempted` for test slots.

#### Scenario: Stop study slot early

- **WHEN** an authenticated user stops an active study slot before its maximum duration
- **THEN** the system finalizes the slot with the recorded active seconds

#### Scenario: Stop test slot with attempted questions

- **WHEN** an authenticated user stops a test slot and submits `questions_attempted`
- **THEN** the system finalizes the test slot and stores `questions_attempted`
