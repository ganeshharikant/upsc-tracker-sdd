# API design — draft

This is a screen-to-API plan, not a final OpenAPI contract. It follows [planner.md](../../planner.md) and the [database draft](database-design.md). Unresolved behavior is listed in [decision-pending.md](../../decision-pending.md).

All routes below use `/api/v1`. Authenticated routes act on the signed-in user unless a participant ID is provided for shared reports.

| Area | Proposed route | Screen or action |
| --- | --- | --- |
| Account | `POST /auth/register` | Register using one single-use invitation, invited email, username, and password |
| Account | `POST /auth/login`, `POST /auth/logout` | Enter or leave the website |
| Account | `GET /users/me`, `PUT /users/me/avatar`, `GET /users/me/avatar` | Own profile and picture |
| Challenge | `GET /challenges/current` | Home progress and participants |
| Subjects | `GET /subjects`, `POST /subjects`, `GET /subjects/{id}` | Subject list, creation, and details |
| Slots | `POST /slots`, `GET /slots/active`, `GET /slots/{id}` | Start a study/test slot, restore timer, show result |
| Study timer | `POST /slots/{id}/pause`, `/resume`, `/stop` | Study controls; study-only pause/resume |
| Timer presence | `POST /slots/{id}/heartbeat` | Record last confirmed active time for study slots |
| Test result | `POST /slots/{id}/attempts`, `POST /slots/{id}/analysis` | Record attempted count, then submit one-time analysis |
| Reports | `GET /reports/daily`, `/weekly`, `/monthly`, `/heatmap` | Personal or permitted participant reports |
| Ranking | `GET /rankings/weekly`, `GET /rankings/history` | Current week and earlier weeks; rank filter |

## Expected rules at the API boundary

- Registration consumes one invitation and cannot exceed the challenge's configured participant limit. The initial limit is five.
- Starting a slot while another slot is running fails. Study starts require a subject and selected limit of at most two active hours. Test starts require a maximum duration entered for that test slot; there is no global two-hour cap for tests.
- The server computes duration from persisted timestamps. It automatically finalizes a study slot at its active limit and a test slot at its chosen duration. A completed slot is read-only.
- Study pause and resume exclude paused time. If presence is lost, the intended behavior is to pause at the last confirmed active timestamp and close after 20 minutes without resuming. Exact heartbeat/grace timing remains to be set.
- Test analysis can be submitted once for a finished test slot. Attempts are recorded immediately after finishing; detailed analysis fields remain open.
- Report and ranking date boundaries use IST. A signed-in participant can view another participant's daily report and heatmap. Authorization for other report views still needs review.

## Contract details to settle before OpenAPI

- Request and response schemas, authentication session format, error codes, and pagination.
- Exact registration request/response schema. A local admin CLI generates codes; the admin emails them manually.
- Test behavior when the browser closes and whether test time enters study ranking.
- Midnight allocation, tie ranking, and detailed test-analysis fields.
