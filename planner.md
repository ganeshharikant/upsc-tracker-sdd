# UPSC Study Tracker planner

This is the shared feature and business-requirements plan. It collects the ideas from the earlier project discussion and the decisions made in this workspace. **Confirmed** means you have decided it; **proposed** means we still need to review it. This document does not authorize app implementation yet.

## Product goal

Give an initial private group of five UPSC aspirants a mobile-friendly way to record preparation and compare progress. The challenge duration is configurable; 200 days is the initial planning target, not a fixed system limit. The start date will be supplied later. Historical records remain available. A public version may follow later.

## Business requirements and feature inventory

| ID | Requirement | Status |
| --- | --- | --- |
| BR-01 | The admin generates five single-use invitation codes and emails one code to each person manually. Registration closes after five users have registered. | Confirmed |
| BR-02 | Participants register and log in with username and password. They can view their profile and change their profile picture. | Confirmed; further profile fields open |
| BR-03 | Participants can see challenge day/progress and the other participants' rankings. | Proposed |
| BR-04 | Participants can create their own study subjects freely and choose one for a study slot. | Confirmed; subject-detail fields open |
| BR-05 | A participant creates a study slot when ready to study, selects one of their registered subjects, sets a maximum duration, and starts its timer. They may create any number of slots in a day. | Confirmed; advance planning is later |
| BR-06 | A study session can start, pause, resume, and stop. A user can have only one running slot, whether study or test. | Confirmed |
| BR-07 | A **study slot** can have at most two hours of active time. Paused time does not count. If the browser closes, pause the study timer; if it remains paused for 20 minutes without being resumed, close the slot. For **each test slot**, the user enters its maximum duration before starting; there is no global two-hour cap for tests. | Confirmed direction; browser-close detection needs technical design |
| BR-08 | A timer restores after refresh/reconnect. A study slot ends automatically at its selected active-time limit. Server timestamps determine recorded time. | Proposed |
| BR-09 | Users cannot edit or delete completed sessions in the initial version. | Confirmed |
| BR-10 | A participant can start and stop a test slot with a timer; test pause/resume is not offered. The test should also end automatically after its chosen duration. They enter the number of questions **attempted** afterward and submit detailed analysis later, only once. Analysis cannot then be edited. The website does not present test questions in the first release. | Confirmed flow; browser-close behavior and analysis fields open |
| BR-11 | Participants can see daily, weekly, and monthly reports for study and test activity, subject-wise activity, and a challenge activity heatmap. Participants can see one another's daily reports and heatmaps. | Confirmed direction; report layout open |
| BR-12 | The main weekly rank uses total recorded study-slot time. A filter also shows a ranking by number of finished study slots. Every stopped or automatically ended study slot counts, even when stopped early. | Confirmed; test-time inclusion and tie rules pending |
| BR-13 | Participants can see weekly rankings and previous weeks' results. Ranking weeks run Monday to Sunday in IST. | Confirmed |
| BR-14 | Challenge days and ranking weeks use Indian Standard Time (UTC+05:30). | Confirmed |
| BR-15 | All nine functional screens are planned for the first release. Bottom navigation is Home, Tests, Activity, Ranking, Profile; other screens open from these sections. | Confirmed |

## Website screens and navigation

Your wireframe reference describes **nine functional screens**. Signup and login are entry screens as well. An earlier discussion suggested five bottom navigation labels (**Home, Tests, Activity, Ranking, Profile**); those labels can lead to the detailed screens below. The exact grouping is still a layout decision, so the nine screens should not be collapsed into only five pages.

| Screen | Information and actions from your reference |
| --- | --- |
| 1. Profile and account | New user registration and existing user login use username and password. Profile shows user information and weekly rank, and lets the user change their profile picture. |
| 2. Home dashboard | Day, date, clock, profile icon, study slots, subject selection, PYQ, tests/mock tests, edit option, and navigation. User chooses **study slot** or **test slot**. A study slot is created when ready to study, uses a registered subject, then opens the study timer. |
| 3. Study timer | Slot name, clock/timer, pause and stop controls. Start, pause, resume, stop, and automatic end at the selected slot limit. Closing the browser should pause the timer; 20 minutes without resuming closes the slot. Multiple slots may be used in one day. |
| 4. Subject details | Users create their own subjects freely and select one when starting a study slot. Exact detail fields remain open; topic, duration, session details, and notes in the reference were suggestions. |
| 5. Tests and mock analysis | Test list/status and test timer. The user enters a maximum duration for each test slot before starting; the timer has start/stop controls and automatically ends at that duration. At test end, record questions attempted. Later, return to submit detailed analysis once; editing after submission is not allowed. Exact analysis fields remain open. The website does not present questions in the first release. |
| 6. Daily study report | Selected day, individual study/test slot records, duration for each, and separate study, test, and total preparation time. Users can see one another's reports. |
| 7. Session analytics / heatmap | Calendar/challenge activity view with day/date and color intensity based on hours studied. Users can see one another's heatmaps. Opening a day to see its report remains a proposed interaction. |
| 8. Weekly ranking | Five participants, ordered ranks with first/second/third highlighted, current week, winner message, and link to week-wise records. Default rank is weekly study time; a filter shows finished study-slot count. |
| 9. Weekly history | Previous weeks (W1, W2, etc.) and their records. Hours and rank were suggested; the final fields remain open. |

The first release includes all nine screens. Bottom navigation uses Home, Tests, Activity, Ranking, Profile; the other screens open from these sections. The examples in the reference (names, hours, subject names, and scores) are illustrations, not real user data.

## Page details — first draft

### Signup and login

- The admin generates five single-use codes and emails them manually, one per person. A new user registers with a code. Registration closes after five successful signups.
- Signup creates a username and password. Login uses username and password.
- After login, open Home. The Profile screen displays the user's information and allows a profile picture change.
- Password recovery and any additional signup fields are still open.

### Home dashboard

- Show the current day, date, clock, challenge progress, and a profile shortcut.
- Show today's study slots and activity, with a clear action to create a **study slot** or a **test slot**.
- For a study slot, choose a subject already created by the user and choose a limit of up to two active hours, then open Study Timer.
- For a test slot, require the user to enter its maximum duration before starting, then open the test timer. There is no global two-hour cap for tests. The test browser-close behavior remains open.
- Show links into Tests, Activity, Ranking, and Profile through the confirmed bottom navigation.
- The exact placement of PYQ and the Home edit control from the wireframe remains open; neither implies editing completed sessions, which is disallowed in the first release.

### Study Timer

- Open from a newly created study slot. Show its subject, slot name, selected active-time limit, elapsed active time, and current state (running, paused, or ended).
- Provide start, pause, resume, and stop controls. Paused time does not count toward the recorded study duration. A user cannot start another study or test slot while one is running.
- The selected limit may be up to two hours of active time. Stop the slot automatically when that limit is reached; count the recorded active time and include the finished slot in daily activity and rankings.
- If the browser closes, the intended behavior is to pause at the last confirmed active time. If it is not resumed within 20 minutes, close the slot. A quick refresh should restore the current slot. The heartbeat and grace-period implementation is still a design decision.
- Show the saved result after stopping or automatic closure. Completed sessions cannot be edited or deleted in the first release.

### Tests and mock analysis

- Open a test slot from Home after the user enters that test's maximum duration. Show its name, entered duration, elapsed time, and running/ended state. Test slots have no global two-hour cap.
- Provide start and stop controls only. End the test automatically when its chosen duration expires. Whether closing the browser ends it immediately or lets it continue until that duration remains pending.
- After the test ends, ask for the number of questions **attempted**. Keep the test marked as *analysis pending* until detailed analysis is submitted.
- The participant may return later and submit detailed analysis once. After submission, it is read-only. The exact analysis questions and mistake categories will be supplied later.
- List previous tests with their timing, attempted-question count, and analysis status. The website records external tests; it does not present questions or calculate negative marks in the first release.

### Subject Details

- Let a participant create their own subject and select it for a study slot. Provide a list of that participant's subjects.
- Show the selected subject's recorded study slots and total study time, derived from completed sessions.
- The wireframe did not fix fields such as topic, chapter, or notes. Those fields and the ability to edit a subject's name remain to be decided. Changes to a subject must not alter the recorded duration of completed sessions.

### Daily Study Report

- Let a participant choose a day in IST and see its study slots and test slots in time order, with the duration of each.
- Show separate totals for study time, test time, and total preparation time. Do not use the combined total as the weekly study ranking without resolving the pending test-time decision.
- Show the participant whose report is being viewed. All five participants may view one another's daily reports.
- Finished slots are read-only in the first release. The exact treatment of a slot crossing midnight remains to be defined in the reporting spec.

### Activity and Heatmap

- Show study activity by date using a calendar or challenge-length heatmap. Color intensity reflects recorded study hours for that day.
- Let participants view their own and the other participants' heatmaps. Show daily, weekly, and monthly views of study time, test time, and total preparation time.
- Selecting a heatmap day to open its Daily Study Report is a proposed interaction that still needs confirmation.
- The color thresholds, treatment of test time in the heatmap, and display of days beyond the initial 200-day target remain to be defined in the reporting spec.

### Weekly Ranking

- Show all five challenge participants for the current Monday–Sunday week in IST, ordered by recorded study time. Highlight the leading positions and show the weekly winner message described in the wireframe.
- Provide the agreed filter to rank by finished study-slot count instead of study time. A slot counts when stopped or automatically ended, including early stops.
- Link to Weekly History. Whether test-slot time contributes to the study-time ranking and how ties are shown are pending decisions.
- Show a participant's own position clearly. Ranking values should be calculated from saved slots, not entered manually.

### Weekly History

- List previous Monday–Sunday weeks in IST and let the user open one to view that week's ranking and their own recorded study time and finished study-slot count.
- Keep previous weeks visible after the configured challenge duration ends.
- The wireframe also suggested completed tests and average daily study time; these extra history fields are still open.

### Profile

- Show the participant's username, profile picture, and current weekly rank, with an action to change their picture.
- Provide a route to their subjects and activity. The exact placement of subject management remains a layout decision.
- Do not offer edits to completed study or test sessions. Other editable profile fields and account actions have not yet been specified.

## Main user journeys — draft

1. **Join and enter:** Admin invites a participant → participant signs up → participant logs in → Home opens.
2. **Study:** Home → create a study slot when ready → select a registered subject and duration (up to two hours) → Study Timer → pause/resume or stop; the timer also ends at the active-time limit. If the browser closes, the timer pauses and closes after 20 minutes without resuming. The finished slot appears in the daily report and activity view.
3. **Test:** Home → choose test slot and enter its maximum duration → start test timer → stop it or let its duration expire → enter number of questions attempted → result remains pending analysis → return from Tests to submit detailed analysis once. Test browser-close behavior is still pending.
4. **Review progress:** Activity/heatmap → choose a day → Daily Study Report → inspect its slots and totals. Opening a heatmap day is still a proposed interaction.
5. **Compare progress:** Ranking → see this week's five participants ranked by study time → optionally switch to finished study-slot count → Weekly History for previous weeks.
6. **Manage subjects:** Profile or Subject Details → register/manage subjects → return to Home to select one for a study slot. Exact placement of subject management is open.

These journeys describe intended movement between screens. They do not settle data fields, page layout, or the open counting rules below.

## Navigation map — draft

| From | Action | Opens | Return path |
| --- | --- | --- | --- |
| Invitation | Register with invite, username, and password | Home after login | Login if already registered |
| Home | Start a study slot after choosing subject and limit | Study Timer | Home or Daily Study Report when finished |
| Home | Start a test slot after choosing its duration | Test timer | Tests when finished |
| Home or Profile | Open a subject | Subject Details | Previous screen |
| Tests | Open a test with pending analysis | Test analysis form | Tests after one-time submission |
| Activity | Open a day on the heatmap | Daily Study Report | Activity |
| Ranking | Open a prior week | Weekly History / selected week | Ranking |
| Any main view | Tap Home, Tests, Activity, Ranking, or Profile | That main view | Bottom navigation remains available |

The first release uses the five confirmed bottom navigation entries. Timer and analysis screens can hide that navigation while an action is in progress if the final wireframes call for it. The Activity-to-Daily-Report tap is still proposed, and the exact return route after a timer finishes remains a layout detail.

## Timer reliability — design direction

Browser exit events cannot be trusted as the only signal, especially on mobile. The proposed study-timer design records a periodic client heartbeat and the last confirmed active timestamp on the server. A page visibility/pagehide signal can send a best-effort final update. If heartbeats stop, the server marks the study slot paused using the last confirmed active timestamp; after 20 minutes without resuming, it closes the slot. A quick refresh reconnects to the active slot. Exact heartbeat/grace intervals and the behavior of a test slot on browser close still need design. The server computes duration from persisted timestamps.

## Suggested build order

1. **Foundation:** confirm rules, screens, database model, and API contract in this SDD repository.
2. **Core:** private access, challenge/profile, subjects, study and test sessions, reliable timer.
3. **Progress:** daily reports, heatmap, subject views, weekly rankings and history.
4. **Extended version:** planning study slots in advance, open registration, custom challenges, group rankings, PWA, and scaled hosting.

AI recommendations, notifications, social feed, payments, and native mobile apps were discussed as later possibilities, not initial requirements.
The first release does not need to present test questions, calculate negative marks, or run a separate timer for test analysis.

The proposed [database design](docs/architecture/database-design.md) maps these requirements to records. It is a draft until the remaining data and timer rules are resolved.

## Product decisions still open

See [decision-pending.md](decision-pending.md) for the single list of unresolved decisions. We will turn approved requirements into OpenSpec changes and an API contract. The shorter [requirements summary](docs/product/requirements.md) and [business rules](docs/product/business-rules.md) are supporting notes.
