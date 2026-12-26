# Product requirements — summary

This summarizes [planner.md](../../planner.md). For current rule status, use the planner and [decision-pending.md](../../decision-pending.md); this file does not create a second decision source.

## Goal

Help an initial group of five UPSC aspirants track study and test activity during a challenge and compare weekly progress. The initial target is 200 days, but duration is configurable, and historical records remain available.

## Initial platform

- Mobile-friendly website for private participants.
- Local development first; hosting decisions will be made closer to deployment.
- Separate SDD, frontend, and backend Git repositories in one workspace.

## Proposed MVP capabilities

- The admin generates five single-use invitation codes and emails one to each person manually; registration closes after five signups. Login uses username and password. Users can change their profile picture.
- Challenge participation and day progress.
- User-created subjects.
- Any number of study slots per day, created when the user is ready. Only one study or test slot can run at a time.
- Study timer with start, pause, resume, and stop. Maximum active duration is two hours. Paused time is excluded; a study slot left paused for 20 minutes closes. Browser-close detection needs technical design.
- Before each test slot starts, the user enters its maximum duration. The test timer has start and stop controls, no global two-hour cap, and automatic end at the entered duration. Browser-close behavior is pending. Record questions attempted at completion; detailed analysis is submitted once later and cannot be edited.
- Completed sessions cannot be edited or deleted in the first release.
- Daily, weekly, and monthly reports showing study, test, and total preparation time; challenge heatmap; weekly leaderboard and history. Users can view each other's daily reports and heatmaps.
- Weekly rankings run Monday–Sunday in IST. The main view ranks study time; a filter ranks finished study-slot count. Test-time inclusion and tie behavior are pending.
- All nine functional screens in the planner belong to the first release. The five main navigation entries are Home, Tests, Activity, Ranking, and Profile.

The planner labels each requirement as confirmed or proposed. Remaining questions are in `decision-pending.md`.

## Proposed technical direction

React, TypeScript, and Tailwind CSS for the frontend; Go with Chi and pgx for the API; PostgreSQL for data. OpenSpec will capture feature behavior and OpenAPI will define HTTP contracts. These choices remain subject to architecture review.
