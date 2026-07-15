# Multi-agent — two agents, one machine, zero collisions

Running two coding agents side by side (say, Claude Code and Codex) is the cheapest quality upgrade available today — *if* they operate under a contract. Without one, you get two enthusiastic interns overwriting each other's commits.

This is the contract.

## Roles: quota decides who builds

**Whoever has quota implements; the other one validates.** The pipeline is bidirectional:

- Agent A builds → Agent B reviews A's claims against the repo ([06 · Fresh Eyes](../playbooks/06-fresh-eyes.md)).
- A's quota runs out mid-week → B takes over implementation, A becomes the reviewer.
- Bulk low-stakes content goes to the cheapest model available; review of anything risky goes to the strongest.

Two different models reviewing each other is *structurally* better than one model double-checking itself: different training, different blind spots, genuinely fresh eyes. Self-review is proofreading; cross-review is validation.

## Handoffs are transactions, not conversations

A handoff between agents is a spec ([02 · Spec](../playbooks/02-spec.md)) with three extra requirements:

1. **Phases with executable gates** — the receiving agent must be able to prove each phase done with a command.
2. **Explicit prohibitions** — the do-not-touch list matters *more* across agents, because the receiver has none of your context about what's fragile.
3. **A ready-to-paste kickoff block** — repo path, branch, first command, final gate. The human should be able to relay the handoff with a single copy-paste.

And the receiving side's iron rule: **don't trust the other agent's memory — or its report.** Run `git log --oneline -10` before planning anything in a shared repo (the other agent may have moved it), and review by re-deriving claims from the repo, never by reading the report carefully ([06 · Fresh Eyes](../playbooks/06-fresh-eyes.md)).

## The lock: cooperative anti-collision

Two agents editing the same repo at the same time end in force-pushes and tears. The fix is a tiny cooperative lock — one file per repo, claimed before editing, released on close:

```bash
L=multi-agent/agent-lock.sh

bash $L claim   my-app --agent claude "fixing the paywall crash"   # exit 3 = other agent is there
bash $L status                                                     # board: who's where, doing what
bash $L renew   my-app --agent claude                              # long task? refresh the TTL
bash $L release my-app --agent claude                              # done — part of closing the block
```

The semantics that make it work:

- **Conflict (exit 3) = pick another front.** The other agent holds the repo: work on something else or ask the human to coordinate. *Never force past the lock* — the lock only has value because both agents honor a non-zero exit.
- **The note is the async channel.** `status` shows each lock's note — "what I'm doing here" — so agents coordinate without a message bus, a queue, or a meeting.
- **TTL beats deadlock.** An orphaned lock (agent crashed, session died) expires after 90 minutes; the next `claim` takes over and says so. No permanent deadlocks, no manual cleanup.
- **One lock per repo.** When every app is its own repo, the common case — one agent per app — never conflicts. The lock only bites on real collisions, which is exactly when you want teeth.

Two implementation notes so the teeth stay sharp: the lock key is the repo's **basename** — `claim ~/work/app-y` and `claim app-y` land on the same lock, so both agents can use whichever form they like (and worktrees of one repo contend, as they should). And the lock is **best-effort by design** — check-then-write, not atomic. That's the right trade for human-paced agents; don't reuse it as a mutex for parallel batch jobs.

Install: copy [`agent-lock.sh`](agent-lock.sh) somewhere both agents can run it, and add the claim/release ritual to both agents' instruction files (see [adapters](../adapters/)). Sanity-check it on your machine with [`test-lock.sh`](test-lock.sh).

## Rules of the shared machine

1. **Claim before you edit, release when you close.** The release belongs in the same closing ritual as commit + push ([03 · Build](../playbooks/03-build.md)).
2. **Exit 3 is an answer, not an obstacle.** Pick another front. Forcing past the lock once destroys it forever.
3. **Shared truths live in repos, not in either agent's memory.** Each agent has its own memory system; anything both need (decisions, gotchas, state) gets written to the repo or the shared panel, and memory points at that file.
4. **Same rules for every model.** The playbooks don't care which model is executing. If the cheap model is implementing today, it follows the same gates the expensive one would.
