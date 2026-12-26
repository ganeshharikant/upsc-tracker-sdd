# Business rules — decisions in progress

This is a readable summary of confirmed and proposed rules in [planner.md](../../planner.md). Unresolved decisions live in [decision-pending.md](../../decision-pending.md); the planner's status labels control what is confirmed.

## Session behavior proposed in the discussion

- Require a subject and maximum duration to start a study session.
- Allow only one active session per user.
- Keep the session record on the server when a browser closes.
- Exclude paused time from recorded study duration.
- Stop counting a study slot when its selected maximum active duration is reached.
- Restore the current session after refresh or reconnect.
- Allow test analysis to be completed after the test session.

## Confirmed decisions

- Pausing a study slot extends its end time by the paused duration, subject to the 20-minute pause timeout. The maximum applies to active time.
- A study slot may be set for at most two hours of active time. Before each test slot starts, the user enters that test's maximum duration; there is no global two-hour cap for tests. The test ends when stopped or when its entered duration expires.
- Users cannot edit or delete completed sessions in the initial version.
- Challenge days and ranking weeks use Indian Standard Time (IST, UTC+05:30).
- The owner/admin invites the initial users.
- Each invitation can be used by only one person in the initial version.
- The admin generates five single-use invitation codes and emails one code to each person manually; registration closes after five users have registered.
- The main weekly ranking uses total recorded study time. A filter also offers a ranking by finished study-slot count. Every stopped or automatically ended slot counts, even if stopped early.
- A user creates a study slot when ready to study; they may have multiple slots in a day. Each study slot selects a registered subject and opens a timer. Advance slot planning belongs to the extended version.
- A test slot opens a timer. Questions attempted are entered when it ends; detailed analysis can be added later.
- A test timer has start and stop controls only; it cannot be paused or resumed.
- When the browser closes during a study slot, the timer should pause. Paused time is excluded from recorded study time. If it is not resumed within 20 minutes, the slot closes.
- Only one study or test slot may be running for a user at a time.
- Users create their own subjects freely.
- Test slots record questions attempted immediately after the test. Detailed analysis is submitted later, only once, and cannot be edited after submission. The initial website does not present test questions.
- Users log in with username and password and may change their profile picture.
- Weekly rankings run Monday to Sunday in IST.
- Users may see one another's daily reports and heatmaps.
- Reports include separate study time, test time, and total preparation time for daily, weekly, and monthly views.
- Historical records remain available; challenge duration is configurable rather than fixed at 200 days.

## Open decisions

See [decision-pending.md](../../decision-pending.md). No implementation should depend on an assumed answer.
