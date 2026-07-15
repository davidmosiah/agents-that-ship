# 08 · Metrics — no number, no opinion

> Reports are deltas with verdicts, not dashboards read aloud.

**Trigger:** "how's it going?" · post-launch check-ins · campaign reviews · any recurring status report.

**Inputs:** the previous snapshot (yesterday's numbers, last week's report) and the live sources.

## Rules

1. **The report format is ACTION → EVIDENCE → METRIC → NEXT ACTION.** Four lines can carry a whole operation:
   - **ACTION** — what was done, past tense, concrete.
   - **EVIDENCE** — the proof it happened: command output, screenshot, URL, store state.
   - **METRIC** — the number that moved (or didn't), *with its delta against the last snapshot*.
   - **NEXT ACTION** — the single next step, owner named.
2. **A number without its delta is decoration.** "1,200 installs" means nothing; "1,200 installs, +80 vs. last week, first week of the new ad set" is a sentence with a decision inside it. Keep snapshots (a dated file per review is enough) so every report can diff.
3. **Every experiment is born with a verdict date.** The day you launch a test, you write the kill-or-keep date and the threshold: "if < N by <date>, kill it." Experiments without verdict dates become pets — fed forever, never evaluated.
4. **Name the real bottleneck.** Don't celebrate the metric that's easy to move while the one that matters leaks. Installs up and revenue flat means the bottleneck is monetization, and the report should say that sentence explicitly.
5. **No number, no opinion.** If the data isn't in yet, the report says "no data yet, verdict date is <date>" — not a paragraph of optimistic narrative. Feelings about a campaign are not a metric.

## Steps

1. Pull the current numbers from the real sources (store dashboard, analytics, payment provider — not memory).
2. Diff against the previous snapshot. Save the new snapshot with a date.
3. Check verdict dates: anything overdue gets resolved **now** — keep, kill, or explicitly extend with a reason. An ignored verdict date is a silent "keep" nobody decided.
4. Write the four-line report. One block per active front, not one per data source.
5. If a verdict changed a project's status, update the portfolio panel in the same block (see [01 · Kickoff](01-kickoff.md) — the panel is the source of truth someone else will read tomorrow).

## Gate — you did this right when

- Every metric in the report has a delta and a source.
- No experiment is past its verdict date without a decision.
- The NEXT ACTION is one action, not a roadmap.

## Anti-patterns

- Reading the dashboard aloud: ten numbers, zero deltas, zero decisions.
- "The trend looks promising" as a substitute for a threshold check.
- Celebrating acquisition while retention/monetization quietly dies — bottleneck misdirection is the most expensive lie an agent can tell.
