# Frontend Engineering Guide (`upsc-tracker-frontend`)

This guide defines the structure, routing, asset management, and responsive conventions for `upsc-tracker-frontend`.

## 1. Directory Layout

```text
upsc-tracker-frontend/
├── public/
│   └── images/           # Static PNG illustrations served at /images/*.png
├── src/
│   ├── components/       # Shared UI chrome (Navbar, IconRail, BottomNav, SandglassTimer)
│   ├── pages/            # One file per screen (AuthPage, HomePage, TimerPage, SubjectsPage, TestsPage, ActivityPage, RankingPage, ProfilePage)
│   ├── services/         # Typed HTTP client (api.ts) using credentials: 'include'
│   ├── App.tsx           # Top-level session state & History API URL router
│   └── index.css         # Design system tokens & responsive breakpoints
├── index.html            # Inter font, safe-area viewport, favicon
└── vite.config.ts        # Local proxy for /health and /api -> :8080
```

## 2. Routing & Navigation Rules

- Every page has a clean URL path synchronized via `window.history.pushState` and `popstate`:
  - Public: `/signup`, `/login`
  - Authenticated: `/home`, `/timer`, `/subjects`, `/tests`, `/activity`, `/ranking`, `/profile`
- `BottomNav` exposes the 5 primary tabs (`Home`, `Tests`, `Activity`, `Ranking`, `Profile`) on mobile (`< 768px`).
- `IconRail` renders an auto-hidden floating glassmorphic sidebar (`rgba(15, 23, 42, 0.92)`, `260px` wide) off the left edge on desktop/tablet (`>= 768px`), sliding open smoothly on left-edge hover (`28px` trigger strip) to reveal `UPSC.200`, all 7 routes, and `Log out`.
- `SandglassTimer` renders a live SVG hourglass on `/timer` synchronized to `active_seconds / max_duration_seconds`.

## 3. Static Image Assets

- Place static illustrations under `public/images/` and reference them by root-relative paths (`/images/<name>.png`) so Vite includes them in both `dev` and `dist/` builds.

## 4. Mobile & Responsive Rules

- Use `viewport-fit=cover` and `env(safe-area-inset-top)` / `env(safe-area-inset-bottom)` for iPhone and Android edge-to-edge screens.
- Keep `<input>` and `<select>` at `font-size: 16px` to prevent iOS Safari zoom on focus.
- Maintain `>= 44px` touch targets and zero horizontal overflow (`overflow-x: hidden`).
