# invite-registration Specification

## Purpose

Controls access to the initial private challenge so only individually invited people can register and the configured participant limit is respected.

## Requirements

### Requirement: Admin-generated invitations

The system SHALL let the admin generate a single-use invitation code for a person's email address. The admin SHALL email the code manually; the system SHALL NOT send invitation emails in the initial version.

#### Scenario: Generate an invitation

- **WHEN** the admin generates an invitation code for an unregistered participant's email address
- **THEN** the system stores a one-person invitation and shows the code to the admin for manual delivery

### Requirement: Invitation required for registration

The system SHALL require a valid, unused, one-person invitation and the invited email address when a new participant registers for the private challenge.

#### Scenario: Register with unused invitation

- **WHEN** a person submits a valid unused invitation with its invited email address, a new username, and a password
- **THEN** the system creates one participant account and marks the invitation used

#### Scenario: Reuse invitation

- **WHEN** a person submits an invitation that was already used
- **THEN** the system rejects registration and does not create another account

#### Scenario: Email does not match invitation

- **WHEN** a person submits a valid unused invitation with a different email address
- **THEN** the system rejects registration and leaves the invitation unused

### Requirement: Challenge participant limit

The system SHALL reject participant registration when the challenge's configured participant limit has been reached. The initial challenge limit is five.

#### Scenario: Five participants already registered

- **GIVEN** the initial challenge already has five registered participants
- **WHEN** another person attempts to register
- **THEN** the system rejects registration and does not consume the submitted invitation

### Requirement: Unique username

The system SHALL assign each registered account a unique username for login.

#### Scenario: Username already in use

- **WHEN** a person registers with a username already assigned to an account
- **THEN** the system rejects registration and does not consume the invitation
