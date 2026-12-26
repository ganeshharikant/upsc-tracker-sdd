# reports-and-rankings Specification

## Purpose

Provides IST-based daily, weekly, and monthly preparation reports, a challenge activity heatmap, and Monday–Sunday weekly rankings and history.

## Requirements

### Requirement: Daily, weekly, and monthly reports

The system SHALL calculate separate study time, test time, total preparation time, and subject-wise study time in IST (`Asia/Kolkata`) from finished slots, and allow challenge participants to view one another's daily reports and heatmaps.

#### Scenario: View daily report for a participant

- **WHEN** an authenticated challenge participant requests the daily report for a date in IST (for themselves or another participant)
- **THEN** the system returns the day's finished slots and separate study, test, and total seconds

#### Scenario: View challenge heatmap

- **WHEN** an authenticated challenge participant requests the challenge heatmap
- **THEN** the system returns per-day IST study/preparation totals for the challenge

### Requirement: Weekly leaderboard and history

The system SHALL rank challenge participants for each Monday–Sunday week in IST by total recorded study-slot time by default, and support a filter by finished study-slot count, as well as viewing previous weeks' records.

#### Scenario: View current weekly leaderboard

- **WHEN** an authenticated participant requests the weekly leaderboard
- **THEN** the system returns participants ordered by weekly study-slot time (or finished study-slot count when filtered)

#### Scenario: View weekly history

- **WHEN** an authenticated participant requests weekly history
- **THEN** the system returns completed weeks (`W1`, `W2`, etc.) with each participant's hours and rank
