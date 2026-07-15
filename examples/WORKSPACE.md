# Example · A complete workspace contract

A fictional but realistic `WORKSPACE.md` for a solo builder ("Riverstone Apps") running two agents over a portfolio of small apps. Drop something like this at the root of your workspace and point every agent's global config at it. It composes the whole pipeline into one page — which is the point: the contract fits in a page.

---

# Riverstone Apps — shared workspace contract

This file binds **every** agent (Claude Code, Codex, anyone) working under
`~/riverstone`. Repo-level `AGENTS.md` / `CLAUDE.md` files add to it; they
don't override the safety rules.

## Reading order, every session

1. `~/riverstone/PANEL.md` — what is *focus* (max 2), *maintenance*, *frozen*,
   *dead*. Overdue verdict dates outrank new work.
2. The target repo: `git log --oneline -10` + `git status --short --branch`.
3. The repo's own `AGENTS.md` / open plan in `docs/plans/`, in full.
4. Code, tests, and external state are proof. Agent memory is a hint.

No written scope → no new front. Model capacity is not demand.

## Coordination (two agents, one machine)

Before editing any repo: claim the lock. Release on close, with the push.

    L=~/riverstone/tools/agent-lock.sh
    bash $L claim  <repo> --agent <you> "what I'm doing"   # exit 3 = other agent is there
    bash $L status                                         # who's where, doing what
    bash $L release <repo> --agent <you>

Exit 3 = pick another front. Never force past the lock.

Roles: **whoever has quota implements; the other validates** (fresh-eyes review
of claims against the repo — reports are never trusted, always re-derived).

## Definition of Done (the bar for "production ready")

- It ran for real: simulator (phone AND tablet) or production URL, light+dark,
  every supported locale.
- An outsider can see it: build number, store state, or live URL.
- Committed AND pushed. Unpushed work doesn't exist.
- Report in ACTION → EVIDENCE → METRIC → NEXT ACTION.
- Release states named honestly: submitted ≠ approved ≠ released ≠ live.

## Safety rails (no exceptions)

- Pasted secrets: use once, warn once, never echo into files/commits/logs.
- Nothing public in the owner's name — repo, post, package, site — without a
  fresh explicit yes. Public artifacts are reputation.
- Deleting anything requires a verified backup (`_archive/` first).
- New spend requires a yes. Pausing spend does not.
- Personal/private context never enters project repos.

## Killing a project

Follow the sunset playbook: sweep **all** schedulers (system cron, user
services, app-level crons, CI schedules — every machine it touched), pause and
verify spend, archive don't delete, write the verdict + return condition in
`PANEL.md`. A buried project with a live timer is an incident, not a memory.

---

*Adapted from the [Agents That Ship](../README.md) pipeline. Rename, trim,
make it yours — the only rule is that the contract exists in writing.*
