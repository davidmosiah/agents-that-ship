# Adapter · Cursor

Cursor reads rules from `.cursor/rules/*.mdc` (project) and from *User Rules* (global settings). Each `.mdc` file has frontmatter that controls when it loads.

## Install

Copy the playbooks into a project as rules:

```bash
mkdir -p .cursor/rules
for f in path/to/agents-that-ship/playbooks/*.md; do
  slug=$(basename "$f" .md)
  {
    printf -- '---\ndescription: "Agents That Ship pipeline phase: %s"\nalwaysApply: false\n---\n\n' \
      "$slug"
    cat "$f"
  } > ".cursor/rules/$slug.mdc"
done
```

Then make two of them always-on — the ones that guard every session:

- `01-kickoff.mdc` → `alwaysApply: true` (state before proposals, one recommendation)
- `03-build.mdc` → `alwaysApply: true` (minimal diff, push on close, evidence over claims)

The rest stay `alwaysApply: false` with a good `description`, so the agent pulls them in when the situation matches (stuck twice → unstick; releasing → ship; etc.).

## Or: one compact always-on rule

If you'd rather spend fewer tokens, a single `.cursor/rules/agents-that-ship.mdc` with `alwaysApply: true` carrying just the house rules works well:

```markdown
---
description: Agents That Ship — operating contract
alwaysApply: true
---

- One recommendation, not a menu. Read git state before proposing.
- Evidence over claims: "done" requires command output, screenshot, or URL.
- Minimal diff. Extra refactors are proposals in the report, not surprises.
- Same failure twice = stop editing; reproduce from scratch, form distinct
  hypotheses, instrument before fixing.
- Pre-release: walk every screen (light+dark, phone+tablet, every locale),
  screenshots as evidence; then have a clean context verify the claims.
- Ship honestly: committed ≠ pushed ≠ submitted ≠ approved ≠ live.
- Reports: ACTION → EVIDENCE → METRIC → NEXT ACTION.
- Never echo pasted secrets into files, commits, or logs.
```

Full playbooks in the repo for when a phase needs its complete checklist.
