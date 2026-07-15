# Adapter · Codex (and any AGENTS.md-compatible agent)

Codex — and a growing list of agents — read `AGENTS.md`: `~/.codex/AGENTS.md` for global instructions, plus an `AGENTS.md` at the repo root (nearest file wins, so repo-level rules override global ones).

## Install

Clone this repo somewhere stable, then put the operating contract in your global `AGENTS.md`:

```markdown
## Operating playbook

You operate under the Agents That Ship pipeline
(~/tools/agents-that-ship/playbooks/ — read the phase file when its trigger hits):

1. Session start: 01-kickoff.md — read the portfolio panel + `git log -10`
   BEFORE proposing. One recommendation, not a menu.
2. Any multi-block task: 02-spec.md — phases with executable gates, explicit
   prohibitions, spec committed to docs/plans/.
3. Implementation: 03-build.md — minimal diff, run it for real, commit+push
   closes every block without being asked.
4. Same failure twice: 04-unstick.md — stop editing, reproduce from scratch,
   distinct hypotheses, instrument before fixing.
5. Pre-release: 05-polish.md (screen-by-screen with screenshots) then
   06-fresh-eyes.md (independent validation of claims vs. the repo).
6. Release: 07-ship.md — clean build, store checklist, smoke-test PRODUCTION,
   report the exact state (submitted ≠ approved ≠ live).
7. Reports: 08-metrics.md — ACTION → EVIDENCE → METRIC → NEXT ACTION, deltas
   against the last snapshot, verdict dates enforced.
8. Killing anything automated: 09-sunset.md — sweep ALL schedulers (system
   cron, user services, app-level crons, CI schedules) before declaring dead.
```

Then keep **repo-specific** truths (build commands, gates, do-not-touch lists) in each repo's own `AGENTS.md` — the pipeline is global, the gates are local.

## Pairing Codex with a second agent

The [multi-agent contract](../multi-agent/README.md) was distilled from exactly this pairing (Codex + Claude Code on one machine):

- **Quota decides roles:** whoever has quota implements; the other validates. Both directions.
- **Handoffs** follow [02 · Spec](../playbooks/02-spec.md) + a paste-ready kickoff block.
- **Reviews** follow [06 · Fresh Eyes](../playbooks/06-fresh-eyes.md): verify the other agent's claims against the actual repo — never trust the report.
- **The lock** ([agent-lock.sh](../multi-agent/agent-lock.sh)) goes in both agents' global instructions with the same wording, e.g.:

```markdown
## Shared-machine coordination

Before editing/committing in any repo under ~/work, claim the lock:
`bash ~/tools/agents-that-ship/multi-agent/agent-lock.sh claim <repo> --agent codex "note"`.
Exit 3 = the other agent is there: pick another front, never force past it.
Release on close, together with commit+push.
```
