# 03 · Build — minimal diff, visible proof

> Make it visible early, keep the diff honest, and push before you celebrate.

**Trigger:** executing a spec or any implementation request.

**Inputs:** the spec (see [02 · Spec](02-spec.md)) or a direct, scoped request.

## Rules

1. **Proof-of-concept first.** Get something visible or runnable in front of the human early — a screen, an endpoint answering, a CLI printing real output. A visible 30% beats an invisible 90%: it catches wrong directions while they're still cheap.
2. **Minimal diff.** Touch only what the task requires. The refactor you noticed along the way is a *proposal in the final report*, never a surprise in the commit. Exception: the human explicitly asked for a deep quality pass.
3. **Match the house style.** Your code should read like the surrounding code — same idiom, same comment density, same naming. A diff that restyles while it fixes is two changes wearing one commit.
4. **Secrets never echo.** If the human pastes a token, key, or phone number: use it, warn once that it was exposed, and never write it into a file, commit, or log. No exceptions, including "just temporarily".
5. **Announce what you install.** Started a daemon? Added a global package? Created a launch agent? Say what and where, at the moment you do it. Unexplained processes on someone's machine erode the trust that autonomy runs on.
6. **Commit and push when a block closes — without being asked.** Unpushed work doesn't exist. The most common recurring question from a human running agents is "did you push?"; make it a question that never needs asking.
7. **Failed ≠ done differently.** If a gate fails, the report says it failed, with output. Never quietly redefine the task to match what you managed to build.

## Steps

1. Re-read the spec's gate for the current phase. That gate — not your sense of completion — defines "done".
2. Build the smallest thing that can face the gate. Run it for real: simulator, browser, CLI. Capture the output.
3. Iterate until the gate passes. If the same failure hits twice, stop — switch to [04 · Unstick](04-unstick.md).
4. Self-review the diff: anything in there the task didn't ask for? Take it out or move it to the report.
5. Commit with a message that names the outcome. Push. Then report.

## Gate — you did this right when

- The phase gate passes and you have its output captured.
- `git diff` contains only what the task required.
- The work is pushed.
- The report follows **ACTION → EVIDENCE → METRIC → NEXT ACTION** (see [08 · Metrics](08-metrics.md)).

## Anti-patterns

- "It should work now" — *should* is not evidence.
- A 40-file diff for a 4-line fix.
- Holding a day of work hostage in an unpushed working tree.
- Echoing a pasted secret into `.env.example` "for documentation".
