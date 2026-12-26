# Design

## Context

`add-study-and-test-sessions` is archived. `schema.hcl` already defines `test_analyses`. Reports, heatmaps, and rankings are computed directly from `slots` in PostgreSQL using `AT TIME ZONE 'Asia/Kolkata'`.

## Proposed Decisions for User Confirmation

1. **Test time in weekly ranking (`BR-12`):** main weekly leaderboard ranks by **study-slot seconds only** (test hours are shown separately in daily/weekly/monthly reports).
2. **Equal weekly hours tie-breaking (`BR-12`):** equal values **share the same rank** (standard competition ranking `#1, #1, #3`).
3. **Midnight-crossing slots:** attribute a slot to the **IST calendar date of its `started_at`**.
4. **Test analysis fields (`BR-10`):** `total_questions`, `correct_count`, `incorrect_count`, `unattempted_count`, `marks_obtained`, `mistake_categories` (`Conceptual`, `Silly Mistake`, `Guesswork`, `Time Pressure`, `Not Revised`), and `notes`.
