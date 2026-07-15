# 09 · Sunset — bury projects properly

> A project isn't dead until every scheduler that could resurrect it has been swept, and its verdict is written down.

**Trigger:** a kill verdict from [08 · Metrics](08-metrics.md) · "pause this project" · "we're done with X".

**Inputs:** the project, and — critically — a list of *every* place it might have automation.

## Rules

1. **Sweep ALL the schedulers.** Modern projects run automation in more places than anyone remembers. Before declaring a project dead, enumerate and check every scheduler on every machine it ever touched:
   - system cron (`crontab -l`, `/etc/cron.*`)
   - user-level services (`systemctl --user list-timers`, launchd agents on macOS)
   - system services (`systemctl list-timers`)
   - app-level schedulers (bot frameworks' internal cron, queue workers, agent heartbeats)
   - CI schedules (GitHub Actions `schedule:` workflows, self-hosted runners)
   - third-party crons (uptime pingers, Zapier/IFTTT, cloud functions on timers)

   The failure mode is real: a "buried" project with one forgotten `systemd --user` timer will keep posting, spending, or emailing for days — cheerfully, in your name — while everyone believes it's dead. One survivor scheduler = the project is alive.
2. **Archive, don't delete.** Move the project to `_archive/<date>-<name>/` (or flip the repo to archived). Deletion is a separate decision that requires proof of backup — a sunset is a pause with dignity, not a shredding.
3. **Write the verdict where the portfolio lives.** The panel gets: status (dead/frozen), the date, the one-line reason, and — for frozen projects — the *return condition* ("revisit if X happens"). A project that's "kind of paused, I think?" is a tax on every future session.
4. **Kill the spend.** Ad campaigns paused *and verified paused in the dashboard*, cloud resources torn down or downsized, paid APIs unsubscribed. Money leaks survive burials even better than cron jobs do.
5. **Tell the humans it touched.** If the project had users, a launch post, or a public repo: decide explicitly what happens to each (deprecation note, archive banner, redirect). Silent abandonment of public things costs reputation later.

## Steps

1. Get the kill/freeze decision confirmed — sunset is destructive-adjacent; it needs a human yes.
2. Enumerate automation across every machine and service the project touched. Write the list down *before* sweeping, then check each item off with command output as proof.
3. Pause/delete campaigns and paid resources; verify in the dashboards, not just via API responses.
4. Archive the code and assets to `_archive/<date>-<name>/`. Commit and push the removal.
5. Update the panel: status, date, reason, return condition.
6. Report the burial with the sweep list as evidence. "Dead" is a claim; the checked list is the proof.

## Gate — you did this right when

- The scheduler sweep list exists, every line checked, with output.
- Nothing was hard-deleted without a verified backup.
- The panel shows the verdict with a date and (if frozen) a return condition.
- Zero spend is still flowing to the project.

## Anti-patterns

- Killing the repo but not the cron — the zombie digest that keeps posting every morning at 08:00.
- Deleting instead of archiving because "we'll never need it" (you will, in three weeks, for one file).
- Sunsetting a project in your head and never writing it in the panel, so the next session proposes reviving it.
