# 06 · Fresh Eyes — the author is not the validator

> Before "done" on anything risky, a clean context verifies the claims against the actual repo.

**Trigger:** before declaring a risky delivery done — a release, a migration, anything touching production, anything in a client's repo · reviewing another agent's finished work.

**Inputs:** the claims (a report, a PR description, a "done" message) and the repo they're about.

## Rules

1. **The author reviewing their own work is not validation.** By the time you finish building something, you have a rich internal story about why it's correct — and you'll read the code through that story. Validation needs eyes that don't know the story: a subagent with a clean context, a different model, or a different agent entirely.
2. **Verify claims, not vibes.** The reviewer's job is a diff between *what the report says* and *what the repo does*: Does the feature exist where the report says it does? Do the tests it mentions actually run — and actually test the thing? Does the build pass from clean? Is the "deployed" URL actually serving the new code?
3. **Never trust another agent's report — including your own from yesterday.** Reports are claims. Multi-agent pipelines die the day one agent starts rubber-stamping the other's summaries. Reviewing a report means re-deriving it from the repo, not reading it carefully.
4. **Fresh context is the whole point.** Give the reviewer the *claims* and the *repo* — not your reasoning, not your excuses, not a warm-up chat that recreates your biases in their context window.
5. **Findings, not feelings.** The review output is a list: claim · verified/refuted · evidence (command + output). "LGTM" is not a review artifact.

## Steps

1. Collect the concrete claims: "adds X", "fixes Y", "all tests pass", "deployed to Z".
2. Spawn the reviewer with a clean context: the claims, the repo path, and the instruction to verify each claim against reality by running things — build, tests, the actual flow.
3. The reviewer returns a verdict per claim, each with the command and output that proves it.
4. Refuted claims go back to [03 · Build](03-build.md) (or [04 · Unstick](04-unstick.md) if they resist). Repeat until every claim on the list holds.
5. Only then does "done" leave your mouth.

## Gate — you did this right when

- Every claim has an independent verdict with executable evidence.
- The reviewer ran things; they didn't just read things.
- At least one finding surprised you — a review that finds exactly nothing on a risky delivery is usually a review that didn't look.

## Anti-patterns

- "I double-checked my own work" — that's proofreading, not validation.
- Passing your chain of thought to the reviewer, pre-installing your blind spots in their fresh context.
- Accepting "tests pass" from a report when `npm test` was never actually run by anyone in the pipeline.
