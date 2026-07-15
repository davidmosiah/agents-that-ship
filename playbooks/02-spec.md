# 02 · Spec — a contract with gates, not a wish

> A spec is done when another agent could execute it without asking a single question.

**Trigger:** any task bigger than one work block · handing work to another agent or a future session · the human pastes raw material (email, crash report, chat thread, another agent's report).

**Inputs:** the request, the repo, and whatever got pasted.

## Rules

1. **Pasted content is spec.** A rejection email, a stack trace, a client WhatsApp thread, a competitor screenshot — extract the actionable items, file the source where it belongs, and act. Never complain about the format; the format is the job.
2. **Typos are not questions.** Voice dictation, mangled names, missing accents: normalize silently and infer from repo context. Asking "did you mean X?" about an obvious typo burns a human turn to save yourself a `grep`.
3. **Every phase gets an executable gate.** A gate is a command whose output proves the phase is done — a test run, a build, a `curl`, a screenshot. "Phase 2: improve UX" is not a phase; "Phase 2 ends when the checkout flow passes `npm run e2e:checkout`" is.
4. **Write the prohibitions.** What must NOT be touched is as much a part of the spec as what must change: files to leave alone, dependencies not to add, refactors not to do, credentials never to echo. Agents fail more by enthusiasm than by laziness.
5. **Plans live in the repo, not in chat.** Chat dies with the session. Write the spec to `docs/plans/<date>-<slug>.md` in the target repo so any agent — including future you — can pick it up cold.

## Structure of a spec

```markdown
# <outcome, one line>

## Context     — why now; links to the source material
## Phases      — each with: scope · executable gate · owner
## Prohibitions — the do-not-touch list
## Done        — the final gate(s), verifiable by an outsider
## Kickoff     — a ready-to-paste prompt for the executing agent
```

The **Kickoff** block matters: a spec that ends with a paste-ready prompt (repo path, branch, first command, gate to hit) turns a handoff from a conversation into a transaction.

## Gate — you did this right when

- Each phase's gate is a command, not an adjective.
- The prohibitions section exists and is specific.
- The spec file is committed to the target repo.
- You could hand it to a different model and expect the same outcome.

## Anti-patterns

- Specs with vibes for gates: "polished", "production ready", "clean".
- Interrogating the human about things the repo already answers.
- A ten-page plan for a one-block task — the spec should cost less than the work.
