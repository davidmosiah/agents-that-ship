# Example · The portfolio panel

The panel is the one hand-maintained file that [01 · Kickoff](../playbooks/01-kickoff.md) reads before proposing anything, and [08 · Metrics](../playbooks/08-metrics.md) / [09 · Sunset](../playbooks/09-sunset.md) write verdicts back to. One page, four statuses, dates on everything. This is a filled-in example — copy it, gut it, keep the shape.

---

# PANEL — Riverstone Apps

*Updated: 2026-07-12 · Rule: max 2 focuses. An empty slot stays empty.*

## 🎯 Focus (max 2)

| Project | Current push | Verdict date |
|---|---|---|
| tidewatch | paywall redesign → measure trial-start rate | 2026-07-25: keep if trials ≥ 3/day, else roll back |
| reefnotes | v1.2 store submission (in review since 07-10) | — release state, not an experiment |

## 🔧 Maintenance (touch only when something breaks)

- driftlog — live, ~40 DAU, crash-free 99.8%. No active work.
- shorecast-api — serves both apps. Renew TLS cert by 2026-09-01.

## 🧊 Frozen (with return condition)

- kelpmail — frozen 2026-06-20. **Return if:** driftlog crosses 200 DAU
  (shared audience) or a partner asks for it by name.

## ⚰️ Dead (date + one-line reason)

- pierboard — killed 2026-05-30: 6 weeks, 9 installs, CPI 11× target.
  Schedulers swept 2026-05-30 (cron, user timers, CI schedules — proof in
  repo `docs/sunset.md`). Code in `_archive/2026-05-30-pierboard/`.

## ⏰ Overdue verdicts

*(none — an entry here outranks all new work)*
