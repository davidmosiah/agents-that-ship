# 04 · Unstick — the two-strikes rule

> The same failure twice means your model of the problem is wrong. Stop editing and go get a better model.

**Trigger:** the same error twice in a row · a fix that "didn't take" · a build/deploy/submission that keeps failing · you notice yourself about to retry a variation of the thing that just failed.

**Inputs:** the failing case and the history of what was already tried.

## Rules

1. **Two strikes and you stop.** One failed fix is information. Two failed fixes on the same problem means you're guessing — and a *cosmetic variation of the same fix counts as a repeat*, not a new attempt. Renaming the variable and retrying is strike two, not idea two.
2. **Stop editing.** The strongest urge at strike two is to type another patch. Don't. Every blind edit contaminates the crime scene and widens the diff you'll have to explain.
3. **Reproduce from scratch.** Isolate the failure in the smallest environment that shows it — a fresh clone, a scratch file, a curl against the real endpoint. If you can't reproduce it deliberately, you were never fixing it; you were rearranging it.
4. **Write distinct hypotheses.** List 2–3 explanations that are *actually different from each other* — different layers, different components, not three flavors of "the cache is stale". If all your hypotheses live in the file you've been editing, that's a sign the real cause lives somewhere else.
5. **Instrument before you fix.** Add the log line, the assertion, the bisect — whatever discriminates between hypotheses. The fix comes *after* you can name the cause, not before.
6. **Escalation means different eyes, not more effort.** If the protocol itself stalls, hand the problem to a different agent or model with a clean context (see [06 · Fresh Eyes](06-fresh-eyes.md)). A fresh context on a different model is genuinely different vision — the same context retried harder is just strike three with better lighting.

## Steps

1. Declare it out loud: "same problem, second failure — switching to unstick protocol."
2. Freeze the diff. `git stash` or commit to a branch — separate the archaeology from the guessing.
3. Reproduce the failure from zero. Write down the exact command and output.
4. Write your 2–3 distinct hypotheses. For each: what evidence would confirm or kill it?
5. Instrument, run, read. Kill hypotheses until one survives.
6. Fix the surviving cause. Re-run the *original* failing case — not a friendlier cousin of it.
7. In the report, name the cause. "It passes now" without a why is a time bomb with a green checkmark.

## Gate — you did this right when

- The original repro passes.
- You can explain *why* it failed, in one sentence, at the right layer.
- The final diff is smaller than the sum of your failed attempts would have been.

## Anti-patterns

- Strike three, four, five — "one more try" is how agents burn a day on a missing semicolon.
- Fixing the symptom in the place you happen to have open.
- Declaring victory on a test you subtly weakened along the way.
