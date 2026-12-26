# Database design — draft

This is a planning model, not a migration. It follows [planner.md](../../planner.md); unresolved rules remain in [decision-pending.md](../../decision-pending.md).

## Proposed records

| Record | Purpose | Key information |
| --- | --- | --- |
| User | One aspirant account | ID, unique username, email, password hash |
| Invitation | One-person registration access | ID, invited email, code hash, created/used/expiry timestamps; the admin emails each code manually |
| Challenge | One configurable challenge | ID, name, start date, duration days, participant limit, timezone |
| Challenge member | User's membership in a challenge | Challenge ID, user ID, join date |
| Subject | A user-created study subject | ID, owner user ID, name |
| Slot | One study or test activity and its timer | ID, user ID, challenge ID, type, subject ID for study, selected duration, start/end timestamps, status, last confirmed active time, active seconds, attempted questions for tests |
| Study pause | Pause interval belonging to a study slot | Slot ID, pause start/end timestamps, reason (manual or connection loss) |
| Test analysis | One later submission for a test slot | Test slot ID, submitted timestamp, analysis fields still to be defined |
| Login session | One authenticated login | User ID, token hash, created/expiry timestamps |
| Avatar | A participant's profile picture | User ID, image bytes, content type; proposed 1 MB limit for the initial five users |

## Proposed relationships and constraints

- One user can own many subjects and slots. One challenge can have many members and slots. The first challenge accepts five registered members, but capacity and duration belong to challenge configuration.
- A slot is the record created when someone begins a study or test activity. For the first release, **one slot corresponds to one timer session**; a separate planned-slot table is unnecessary because advance planning is deferred. This is a data-model proposal to review.
- A user may have only one running slot across study and test types. Study slots require a subject and a selected active-time limit of at most two hours. Each test slot requires a maximum duration entered by the user before starting, with no global two-hour cap.
- Study pauses do not add to active time. A study slot left paused for 20 minutes closes. Server timestamps and saved heartbeat state are used to calculate duration; a browser display is not the source of truth.
- A finished slot and a submitted test analysis are read-only in the first release. Test analysis has a one-to-one relationship with its test slot.
- Store timestamps in UTC and calculate challenge days and Monday–Sunday ranking periods in IST. Daily reports, heatmaps, and rankings can be calculated from slots rather than stored as separate report records.
- For the initial five users, store small profile-picture bytes in a separate PostgreSQL avatar record so local development does not depend on cloud object storage. Revisit this for public scale.

## Still to decide before migrations

- Whether test-slot time contributes to any study ranking or heatmap.
- Test behavior when the browser closes before the chosen duration ends.
- How to divide a slot that crosses midnight in IST.
- Exact test-analysis fields. Invitation codes are manually emailed by the admin.
- Exact heartbeat and grace intervals, including the difference between a quick refresh and a lost connection.
