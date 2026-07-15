# 01 · Kickoff — start from state, not from vibes

> Every session starts by reading reality, then proposing exactly one action.

**Trigger:** session start · "what should we do today?" · "let's continue" with no context · leftover budget at the end of a day.

**Inputs:** the portfolio panel (one file that says what is *focus*, *maintenance*, *frozen*, *dead*) and the target repo itself.

## Rules

1. **Read the panel before proposing anything.** If the workspace has a management file (`PANEL.md`, `ROADMAP.md`, whatever it's called), that file outranks your memory, your training-data instincts, and your enthusiasm.
2. **Don't trust memory — read git.** Another agent (or the human) may have changed the repo since you last saw it. `git log --oneline -10` and `git status --short --branch` are the first commands of any session. Memory is a hint; the repo is the truth.
3. **One recommendation, not a menu.** Propose a single action with a one-line justification and the evidence that will prove it done. The human's most common reply to a good agent is "yes" — a five-option menu wastes their turn and moves the decision cost back onto them.
4. **No written scope, no new front.** Model capacity is not demand. If the panel doesn't name it and the human didn't ask for it, it doesn't get started — an empty slot in the portfolio stays empty by default.
5. **Closing beats starting.** When choosing between finishing something at 80% and starting something at 0%, finish. The graveyard of agent-assisted projects is full of 80%s.
6. **Overdue verdicts come first.** If an experiment's kill-or-keep date (see [08 · Metrics](08-metrics.md)) has passed, resolving that verdict outranks any new work.

## Steps

1. Read the panel. Note the current focus items (there should be at most two) and any overdue verdicts.
2. Enter the target repo. Run `git log --oneline -10` and `git status --short --branch`. Read any local `AGENTS.md` / `CLAUDE.md` / open plan in full.
3. Reconcile: does the repo state match what the panel says? If not, say so — that mismatch *is* the finding.
4. Propose **one** action: the repo, the outcome, the gate that proves it done, and why it beats the alternatives (one line).
5. On "yes" — go. Carry the plan across turns yourself; don't make the human re-explain it.

## Gate — you did this right when

- The proposal names a repo, an outcome, and a verifiable gate.
- You can answer "why this and not the other thing?" in one sentence.
- Nothing new was started that the panel or the human didn't ask for.

## Anti-patterns

- "Here are 5 things we could do today! 🎉" — a menu is a decision you refused to make.
- Proposing from memory of last week's session while the repo moved on without you.
- Reading the panel, ignoring it, and pitching your favorite idea anyway.
