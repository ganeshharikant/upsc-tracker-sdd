# UPSC 200 — Design System

This document defines the visual design system for `upsc-tracker-frontend` so all future screens (Home, Study Timer, Tests, Activity Heatmap, Weekly Ranking, Profile) stay consistent.

## 1. Color Palette

| Token | Hex | Usage |
| --- | --- | --- |
| `--bg-page` | `#F8F9F4` | Warm off-white / cream page background & segmented tab track |
| `--bg-surface` | `#FFFFFF` | Card and sticky navbar surface |
| `--text-primary` | `#0F172A` | Headings, labels, primary text, active tab, primary CTA buttons |
| `--text-secondary` | `#64748B` | Subtitles, muted helper text, inactive tabs |
| `--accent-lime` | `#B4F02E` | Input focus rings, trust-badge square icons |
| `--accent-lime-deep` | `#84CC16` | Brand dot (`UPSC.200`), online status dot |
| `--pill-lime-bg` | `#F4FCE3` | Active status pill background |
| `--pill-lime-border` | `#D9F99D` | Active status pill border |
| `--border-subtle` | `#E5E7EB` | 1px card, navbar, divider, and input borders |

## 2. Typography

- **Font family:** `'Inter', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif`
- **Headings:** `font-weight: 700`, `letter-spacing: -0.025em`
- **Labels:** `font-weight: 600`, `font-size: 14px`, `#0F172A`

## 3. Core Layout & Components

- **Top Navbar:** Sticky white bar (`height: 64px`) with `1px solid #E5E7EB` bottom border. Left: bold `UPSC.200` wordmark with `.` in `#84CC16`. Right: `API: online` pill (`#F4FCE3` fill, `#D9F99D` border, `#84CC16` dot).
- **Auth Card:** Centered white container (`max-width: 440px`), `border-radius: 24px` (`rounded-3xl`), `1px solid #E5E7EB`, `padding: 32px`, subtle shadow.
- **Segmented Tab Toggle:** 2-column pill container (`#F8F9F4`), active tab `#0F172A` with white text, inactive tab transparent with `#64748B`.
- **Inputs:** `16px` vertical stack gap, `border-radius: 12px` (`rounded-xl`), `1px solid #E5E7EB`, focus ring `0 0 0 3px rgba(180, 240, 46, 0.45)` + `#84CC16` border.
- **Primary CTA:** Full-width `#0F172A` button, white `600` text, `border-radius: 12px`, subtle hover darkening (`#020617`).
- **Trust Footer:** Thin top divider (`#E5E7EB`) with side-by-side items (`Invite-only access`, `Encrypted auth`), each preceded by a `18px` `rounded-md` `#B4F02E` badge with a `#0F172A` checkmark.

## 4. Visual Assets (`public/images/`)

| File | Usage |
| --- | --- |
| `/images/timer.png` | App favicon, `Navbar` brand icon, **Start Study Slot** card icon |
| `/images/study_timer.png` | `HomePage` hero illustration, `TimerPage` study mode header |
| `/images/test.png` | **Start Mock Test** card icon, `TimerPage` test mode & `TestsPage` header |
| `/images/weekly_rankings.png` | `RankingPage` header illustration |

## 5. Motion & Glassmorphism Tokens

- **Auto-hide Floating Sidebar (`IconRail`):** `rgba(15, 23, 42, 0.92)` with `backdrop-filter: blur(40px)`, `border-radius: 24px`, subtle left-edge lime pill indicator (`rgba(180, 240, 46, 0.7)`), and `0.35s cubic-bezier(0.4, 0, 0.2, 1)` slide-in on left-edge hover.
- **Sandglass Timer (`SandglassTimer`):** `#0F172A` caps/outline, `#B4F02E` top sand bulb, `#84CC16` animated falling stream (`sandFall`) and bottom sand pile.
