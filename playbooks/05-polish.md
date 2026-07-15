# 05 · Polish — screen by screen, with receipts

> Quality passes happen in the running app, not in the source code.

**Trigger:** pre-release · "make it perfect" · "do a full UI/UX sweep" · a store rejection for quality.

**Inputs:** a build that runs. If it doesn't run, you're in [03 · Build](03-build.md), not here.

## Rules

1. **Navigate the real thing.** Open the app in the simulator/browser and walk every screen like a user. Reading the code and declaring the UI fine is the #1 way agents ship broken screens with confidence.
2. **Screenshots are the evidence.** Every screen you claim to have checked has a screenshot. No screenshot, no check.
3. **Sweep the full matrix, not the happy path.** The minimum grid:
   - **Appearance:** light **and** dark mode.
   - **Devices:** phone **and** tablet — store reviewers test tablets, and a broken iPad layout is a real, common rejection reason (Apple guideline 4.0 exists and it is watching).
   - **Locales:** every language the app claims to support, end to end — not just the home screen. Overflowing German buttons and untranslated empty states live deep in the flow.
   - **Web:** desktop and mobile viewports; the browsers users actually use.
4. **Empty, loading, error.** Every list has an empty state, every fetch has a failure state, every form has a validation state. Visit them deliberately; they never appear on the happy path.
5. **Log first, fix in batches.** Complete the sweep and write every finding down before fixing anything — fixing as you go loses the map and leaves the far screens unvisited. Then fix in batches and **re-screenshot after**; a fix without a re-check is a claim, not a fix.

## Steps

1. Enumerate the screens (routes, tabs, modals, sheets). This list is your checklist — write it down.
2. Walk the matrix: screens × (light/dark) × (phone/tablet) × locales. Screenshot each cell that matters.
3. Record findings in a table: screen · state · problem · severity.
4. Fix in batches, smallest diff per fix ([03 · Build](03-build.md) rules apply).
5. Re-walk what you touched. Re-screenshot. Update the table to ✅.

## Gate — you did this right when

- There's a table of screens × states, each checked, with before/after screenshots for what changed.
- Dark mode, tablet, and every locale were actually opened — not assumed.
- Empty/loading/error states were visited on purpose.

## Anti-patterns

- "The code looks correct, UI should be fine."
- Polishing the first three screens and extrapolating to the other twelve.
- Fixing the light-mode bug and never re-opening dark mode where the fix broke contrast.
