# Adapter · Claude Code

Two ways to install the playbooks, from lightest to deepest.

## Option A — reference the pipeline from `CLAUDE.md` (5 minutes)

Clone this repo somewhere stable, then add to your global `~/.claude/CLAUDE.md` (all projects) or a project's `CLAUDE.md`:

```markdown
## Operating playbook

You operate under the Agents That Ship pipeline
(~/tools/agents-that-ship/playbooks/). Phase rules:

- Session start → read playbooks/01-kickoff.md. One recommendation, not a menu.
- Task bigger than one block → 02-spec.md. Specs live in docs/plans/.
- Implementation → 03-build.md. Minimal diff; commit+push closes every block.
- Same failure twice → STOP and run 04-unstick.md.
- Pre-release → 05-polish.md, then 06-fresh-eyes.md (clean-context subagent
  verifies claims against the repo before "done").
- Release → 07-ship.md. Report states honestly: submitted ≠ approved ≠ live.
- Status reports → 08-metrics.md format: ACTION → EVIDENCE → METRIC → NEXT ACTION.
- Killing a project → 09-sunset.md. Sweep ALL schedulers before declaring dead.
```

Claude reads the referenced file when the trigger hits. Cheap, effective, one block of config.

## Option B — install phases as skills (the full experience)

Claude Code skills live in `~/.claude/skills/<name>/SKILL.md` (global) or `.claude/skills/<name>/SKILL.md` (per-project), and Claude invokes them by trigger — which matches how the playbooks are written.

For each playbook you want as a skill:

```bash
mkdir -p ~/.claude/skills/unstick
cat > ~/.claude/skills/unstick/SKILL.md <<'EOF'
---
name: unstick
description: Anti-loop protocol when something fails twice — same error twice,
  a fix that "didn't take", a build that keeps failing. Stop editing, reproduce
  from scratch, write distinct hypotheses, instrument before fixing.
---
EOF
cat playbooks/04-unstick.md >> ~/.claude/skills/unstick/SKILL.md
```

Repeat for the phases you use most. In practice the highest-value skills are:

| Skill | From | Why it earns its slot |
|---|---|---|
| `kickoff` | `01-kickoff.md` | kills the "what should we do today" menu ritual |
| `unstick` | `04-unstick.md` | the single biggest token/time saver |
| `polish` | `05-polish.md` | pre-release sweeps with screenshot evidence |
| `ship` | `07-ship.md` | kills the "did you push?" follow-up loop |
| `numbers` | `08-metrics.md` | reports with deltas and verdicts |

Tip: write the `description` field with the *messy real phrases* that should trigger it ("still failing", "didn't work again", "try something else") — triggers written for tidy queries never fire.

## Multi-agent on Claude Code

- Add the [lock ritual](../multi-agent/README.md) to `CLAUDE.md`: claim before editing any shared repo, release on close, exit 3 = pick another front.
- For [06 · Fresh Eyes](../playbooks/06-fresh-eyes.md), use the built-in subagent system (a clean-context agent via the Task/Agent tool) — pass it the *claims and the repo path*, not your reasoning.
