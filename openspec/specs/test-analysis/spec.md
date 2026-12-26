# test-analysis Specification

## Purpose

Lets participants list their test slots and submit a one-time, non-editable detailed analysis after completing a test slot.

## Requirements

### Requirement: List test slots and analysis status

The system SHALL allow an authenticated participant to list their completed test slots along with `questions_attempted` and whether detailed analysis has been submitted.

#### Scenario: List pending and analyzed tests

- **WHEN** an authenticated user requests their test list
- **THEN** the system returns their finished test slots with pending or completed analysis status

### Requirement: One-time immutable test analysis

The system SHALL allow an authenticated participant to submit detailed analysis once for their own finished test slot, and SHALL reject edits or duplicate submissions afterward.

#### Scenario: Submit valid test analysis

- **WHEN** an authenticated user submits detailed analysis for their own finished test slot that has no existing analysis
- **THEN** the system stores the analysis and marks it submitted

#### Scenario: Attempt duplicate or edited analysis

- **WHEN** an authenticated user attempts to submit or modify analysis for a test slot that already has analysis
- **THEN** the system rejects the request
