# UPSC Tracker progress log

This log records what we did in response to each prompt in this workspace, in order. Prompts are paraphrased for readability. It is a work history, not a second source of requirements. For current rules use [planner.md](planner.md); for unresolved choices use [decision-pending.md](decision-pending.md).

## Prompt-by-prompt history

| # | Your prompt or direction | What we did |
| --- | --- | --- |
| 1 | Shared the original UPSC Tracker discussion and said the simple first steps were done. | Read the reference and checked the workspace. Found `upsc-tracker-sdd` with an empty Git repository. |
| 2 | Said to go ahead. | Verified Git, Node, npm, Go, Docker CLI, and OpenSpec. Initialized OpenSpec and drafted `README.md`, `AGENTS.md`, requirements, and business rules in the SDD repository. |
| 3 | Asked why those files were added. | Explained each file and that the requirements were drafts. |
| 4 | Said OpenSpec agent skills were too much. | Removed OpenSpec's generated `.agents/skills` folder; kept the small `openspec/` structure. |
| 5 | Asked why the config mentioned Spanish. | Removed OpenSpec's commented examples. `openspec/config.yaml` now has only active settings; no Spanish setting was active. |
| 6 | Asked what doubts remained. | Listed the timer, ranking, invitation, timezone, and session-edit decisions. |
| 7 | Answered the first business-rule questions. | Recorded pause extension, two-hour study maximum, no editing/deleting completed sessions, IST, and admin invitations. Left unclear ranking details open. |
| 8 | Chose both study-time and slot-count ranking views. | Added the ranking filter direction to business rules. |
| 9 | Asked for clear business requirements and a separate planner. | Created `planner.md` with feature inventory, confirmed decisions, proposed work, and open questions. |
| 10 | Reminded us about page count and structure. | Added the five main navigation views from the earlier reference. |
| 11 | Shared the handwritten-wireframe discussion. | Corrected the plan to nine functional screens, plus login/signup entry screens; recorded detailed study/test flows and multiple slots per day. |
| 12 | Said to continue. | Added main user journeys to the planner. |
| 13 | Said study slots are created when studying; advance planning is later. | Updated planner and business rules accordingly. |
| 14 | Said all finished slots count, while weekly ranking is based on study hours. | Set study time as the main weekly ranking and finished-slot count as a filter. Early-stopped slots count. |
| 15 | Initially said test hours were separate. | Temporarily recorded that rule. |
| 16 | Corrected that answer and asked to keep test-time inclusion pending. | Removed the exclusion rule and created `decision-pending.md` with that question. |
| 17 | Said to decide test-time inclusion later. | Kept it pending. |
| 18 | Asked about the next ranking question, then deferred ties. | Added shared rank versus tie-breaker to pending decisions. |
| 19 | Said each invite is for one person. | Recorded single-use invitations. |
| 20 | Deferred the way invites are created and sent. | Added invitation delivery to pending decisions. |
| 21 | Clarified that tests do not share the study two-hour cap. | Split study and test timer rules; test duration details were refined later. |
| 22 | Asked for all remaining questions at once. | Collected a numbered questionnaire covering challenge, accounts, slots, tests, reports, ranking, and pages. |
| 23 | Answered the questionnaire. | Recorded username/password, profile picture, one running slot, free subject creation, one-time test analysis, daily/weekly/monthly reports, shared activity visibility, Monday–Sunday IST ranking, and all nine screens in the first release. Kept unclear answers pending. |
| 24 | Pointed out planning files were out of sync. | Made `planner.md` and `decision-pending.md` the primary sources in `AGENTS.md`; synced supporting requirement and business-rule summaries. |
| 25 | Raised the browser-close heartbeat issue and described test timing. | Checked browser lifecycle documentation, added a proposed heartbeat design, and kept test browser-close behavior pending. |
| 26 | Locked ranking weeks to Monday–Sunday. | Removed the conflicting week-start question from pending decisions. |
| 27 | Asked what to do next. | Chose page-by-page planning before implementation. |
| 28 | Asked to continue page planning. | Drafted signup/login and Home page actions. |
| 29 | Asked to continue again. | Drafted Study Timer and Tests page actions. |
| 30 | Asked for the next pages. | Drafted Subject Details, Daily Report, and Activity/Heatmap. |
| 31 | Asked to finish the pages. | Drafted Ranking, Weekly History, and Profile; checked coverage of all nine functional screens. |
| 32 | Asked for the next step. | Added a navigation map connecting the screens. |
| 33 | Asked for the next step again. | Created the draft database design for users, invitations, challenges, subjects, slots, pauses, and test analysis. |
| 34 | Accepted the database draft. | Created a draft API design mapping screens to proposed routes and server rules. |
| 35 | Asked to continue. | Created and validated the OpenSpec `initialize-project-foundation` proposal, design, and task list. Paused before app setup for approval. |
| 36 | Clarified that users enter a maximum duration for each test slot. | Updated planner, business rules, requirements, database draft, and API draft. There is no global two-hour test cap. |
| 37 | Said to go ahead. | Initialized sibling frontend and backend Git repositories; added React/TypeScript/Vite and Go/Chi scaffolds, a health endpoint, environment examples, CI checks, and a PostgreSQL Compose file. |
| 38 | Asked what to do after Docker was unavailable. | Asked you to start Docker Desktop so the remaining database check could run. |
| 39 | Said Docker's engine was running. | Started PostgreSQL, verified it became healthy and accepted a database query, marked all foundation tasks complete, and archived the OpenSpec change. |
| 40 | Asked for a separate file tracking each prompt. | Created this log. |
| 41 | Asked to continue after the foundation was complete. | Started the OpenSpec `add-authentication` change, drafted its proposal and two behavior specs (`invite-registration` and `account-access`), and passed strict validation. Invitation-email delivery remains undecided, so design and tasks are not finalized. |
| 42 | Chose manual invitation emails. | Confirmed that the admin generates five single-use codes and emails them personally. Updated the planning docs, finished the authentication design and implementation checklist, and passed strict OpenSpec validation. No authentication code has been implemented yet. |
| 43 | Approved `add-authentication` and said to start it. | Implemented PostgreSQL migrations (`000001_init_auth`), admin invite CLI (`cmd/invite`), backend auth/registration/profile/avatar APIs, frontend signup/login/profile/home screens, and `contracts/openapi.yaml`. Mapped Docker Postgres to host port `5433` to avoid colliding with local Postgres on `5432`. Verified `cmd/migrate`, `cmd/invite`, `go test -v ./...`, `npm run build`, and `npm run lint`. |
| 44 | Requested a minimalist B2B SaaS redesign for the auth page and asked to add it to SDD. | Documented the design system in `docs/design/design-system.md` (`#F8F9F4` canvas, `#0F172A` primary, `#B4F02E`/`#84CC16` lime accents, `Inter` typography) and redesigned `upsc-tracker-frontend` (`index.html`, `src/index.css`, `src/App.tsx`). Re-verified `npm run build` and `npm run lint` (0 warnings, 0 errors). |
| 45 | Asked how to sign up, hit invalid invite code, and asked if progress was logged. | Explained the `cmd/invite` flow, confirmed the existing `smoke-test@example.com` invite in PostgreSQL, and updated this progress log. |
| 46 | Requested GitHub push, separate `pages/` folder, backend engineering guide, Atlas `schema.hcl`, and `add-subjects`. | Pushed all 3 public GitHub repos; archived `add-authentication`; added `backend-engineering-guide.md` and `schema.hcl`; refactored backend (`internal/router`, `internal/challenge`) and frontend (`src/pages/`, `src/components/`); proposed and implemented `add-subjects` end-to-end. |
| 47 | Approved `add-study-and-test-sessions`. | Implemented `000003_add_slots` migration, `internal/session/` (study/test slots, pause/resume, 90s heartbeat grace, 20m pause auto-close, server-authoritative reconciliation), `TimerPage.tsx`, `contracts/openapi.yaml`, and integration tests. |
| 48 | Approved `add-test-analysis-and-reports` and asked to keep the progress log updated. | Implemented `000004_add_test_analyses` migration, `internal/test/`, `internal/report/`, `internal/ranking/` (IST daily/weekly/monthly reports, heatmap, weekly leaderboard with shared ranks, weekly history), `TestsPage.tsx`, `ActivityPage.tsx`, `RankingPage.tsx`, updated `HomePage.tsx` & `BottomNav.tsx`, updated `contracts/openapi.yaml`, and added integration tests. |
| 49 | Asked for URL routing, full mobile/Android/iPhone/tablet responsiveness, hamburger menu, and `/home` dashboard polish. | Added History API URL routing (`/signup`, `/login`, `/home`, `/timer`, `/subjects`, `/tests`, `/activity`, `/ranking`, `/profile`), safe-area responsive CSS, hamburger navigation drawer, and 2-column desktop `/home` dashboard with active-slot banner. |
| 50 | Added 4 custom illustrations in `upsc-tracker-frontend/Images/` and asked to integrate them and update SDD guides & log. | Staged `timer.png`, `study_timer.png`, `test.png`, and `weekly_rankings.png` in `public/images/`, integrated them into `Navbar`, `HomePage`, `TimerPage`, `TestsPage`, `RankingPage`, and favicon; added `docs/design/frontend-engineering-guide.md` and updated `design-system.md`. |
| 51 | Replaced desktop slide-out drawer with a floating vertical dark icon rail (`IconRail`). | Installed `lucide-react`, added `IconRail.tsx` (`#0F172A`, `#B4F02E` active state, hover tooltips, coral logout), removed the hamburger drawer from `Navbar.tsx`, added `96px` desktop left padding, kept mobile 5-tab `BottomNav`, and updated `frontend-engineering-guide.md`. |
| 52 | Refined `IconRail` to auto-hide until left-edge hover and added a live sandglass timer on `/timer`. | Updated `IconRail` to slide out from off-screen on left-edge hover (`28px` trigger + lime edge indicator), added `SandglassTimer.tsx` synced to active slot progress, and updated SDD design docs. |
| 53 | Requested visual graphs for heatmap and activity reports. | Updated `ActivityPage.tsx` with a 14-day stacked Study vs. Test bar graph, a 14-week interactive lime-intensity heatmap grid (click any day to open its Daily Report), and subject-wise horizontal bar graphs in Week/Month. |

## Current project state

- **SDD:** `planner.md`, `decision-pending.md`, `docs/architecture/backend-engineering-guide.md`, `docs/architecture/schema.hcl`, `docs/design/design-system.md`, `contracts/openapi.yaml`, and OpenSpec are in `upsc-tracker-sdd`.
- **Frontend:** `upsc-tracker-frontend` implements all 9 MVP views (`AuthPage`, `HomePage`, `TimerPage`, `SubjectsPage`, `TestsPage`, `ActivityPage`, `RankingPage`, `ProfilePage`) under `src/pages/` with 5-tab `BottomNav`.
- **Backend:** `upsc-tracker-backend` implements layered modules (`auth`, `user`, `challenge`, `subject`, `session`, `test`, `report`, `ranking`, `router`) and 4 SQL migrations on Docker Postgres (`localhost:5433`).
- **OpenSpec:** `initialize-project-foundation`, `add-authentication`, `add-subjects`, and `add-study-and-test-sessions` are archived; `add-test-analysis-and-reports` tasks are complete and ready to archive.
- **Git:** new/updated files in the three repositories have not been committed yet.

## How to maintain this log

After each meaningful prompt, append one row with the decision or change made. Record checks and blockers in the current-state section when they change. Do not copy unresolved decisions here as if they were final; update `decision-pending.md` instead.
