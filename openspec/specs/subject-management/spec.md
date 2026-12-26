# subject-management Specification

## Purpose

Lets authenticated participants create and manage their own study subjects for use in study slots.

## Requirements

### Requirement: Create study subject

The system SHALL allow an authenticated participant to create a study subject with a non-empty name, unique per user (case-insensitive).

#### Scenario: Create valid subject

- **WHEN** an authenticated user submits a valid subject name they do not already have
- **THEN** the system creates the subject owned by that user and returns it

#### Scenario: Duplicate subject name

- **WHEN** an authenticated user submits a subject name matching one of their existing subjects (case-insensitive)
- **THEN** the system rejects the request without creating a duplicate

### Requirement: List and view own subjects

The system SHALL allow an authenticated participant to list and view only their own subjects.

#### Scenario: List own subjects

- **WHEN** an authenticated user requests their subjects
- **THEN** the system returns only subjects owned by that user

#### Scenario: Access another user's subject

- **WHEN** an authenticated user requests or updates a subject owned by another user
- **THEN** the system rejects the request

### Requirement: Rename own subject

The system SHALL allow an authenticated participant to rename their own subject while preserving uniqueness per user.

#### Scenario: Rename subject

- **WHEN** an authenticated user submits a valid new name for their own subject
- **THEN** the system updates the subject name
