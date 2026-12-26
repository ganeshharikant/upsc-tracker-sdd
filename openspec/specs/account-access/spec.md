# account-access Specification

## Purpose

Lets registered participants sign in securely and access their own account information and profile picture while protecting other participants' accounts.

## Requirements

### Requirement: Username and password login

The system SHALL authenticate a registered user with their username and password before granting access to private screens.

#### Scenario: Correct credentials

- **WHEN** a registered user submits the correct username and password
- **THEN** the system grants an authenticated session for that user

#### Scenario: Incorrect credentials

- **WHEN** a person submits an incorrect username or password
- **THEN** the system rejects login without granting an authenticated session

### Requirement: Logout

The system SHALL let an authenticated user end their session.

#### Scenario: User logs out

- **WHEN** an authenticated user logs out
- **THEN** the session is ended and private screens require login again

### Requirement: Own profile access

The system SHALL let an authenticated user view their own profile and change their own profile picture, without changing another user's account.

#### Scenario: View own profile

- **WHEN** an authenticated user opens their profile
- **THEN** the system displays that user's username, profile picture, and available profile information

#### Scenario: Change own picture

- **WHEN** an authenticated user submits a valid replacement profile picture
- **THEN** the system updates only that user's profile picture

#### Scenario: Attempt to change another account

- **WHEN** an authenticated user attempts to change another user's profile picture
- **THEN** the system rejects the change

### Requirement: Private access

The system SHALL require authentication to view private challenge data.

#### Scenario: Unauthenticated access

- **WHEN** a person without an authenticated session requests private challenge data
- **THEN** the system denies access
