<!-- agents-that-ship header v1 -->
<h1 align="center">Agents That Ship</h1>

<div align="center">
  <img src="assets/banner.svg" alt="Agents That Ship — an end-to-end operating playbook for AI coding agents" width="88%" />
</div>

<h3 align="center">
  The operating playbook for AI coding agents &mdash; Claude Code, Codex, Cursor &amp; friends.<br>
  From kickoff to the App Store to the graveyard. <strong>Not a framework. A contract.</strong>
</h3>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/LICENSE-MIT-22C55E?style=for-the-badge&labelColor=0F172A" alt="License MIT" /></a>
  <a href="#install"><img src="https://img.shields.io/badge/WORKS_WITH-any_agent-7C3AED?style=for-the-badge&labelColor=0F172A" alt="Works with any agent" /></a>
  <a href="#where-this-comes-from"><img src="https://img.shields.io/badge/DISTILLED_FROM-~7.5k_real_prompts-0EA5A3?style=for-the-badge&labelColor=0F172A" alt="Distilled from ~7.5k real prompts" /></a>
  <a href="https://github.com/davidmosiah/agents-that-ship/stargazers"><img src="https://img.shields.io/github/stars/davidmosiah/agents-that-ship?style=for-the-badge&labelColor=0F172A&color=FBBF24&logo=github" alt="GitHub stars" /></a>
</p>

> ⚡ **Zero-dependency install.** It's markdown. Point your agent's config at the playbooks and start your next session:
> `git clone https://github.com/davidmosiah/agents-that-ship`

**Nine phase playbooks + one multi-agent contract that take a product from "what should we build today?" to shipped — and, when the numbers say so, to a proper burial.** Written *to the agent*, in second person, with executable gates instead of adjectives. No SDK, no YAML, no orchestrator: the same files work as Claude Code skills, `AGENTS.md` sections, or Cursor rules.

Built by [David Mosiah](https://github.com/davidmosiah) ([@delx369](https://x.com/delx369)).

## Why this exists

Coding agents got good enough to build almost anything — and they still ship almost nothing without supervision, because shipping was never a code problem. It's an operating problem: knowing what *not* to start, stopping after two failed fixes instead of twelve, checking dark mode on the tablet, distrusting your own "done", sweeping the forgotten cron before declaring a project dead.

Most agent instructions handle none of that. They describe the codebase and stop where the product work begins.

This repo is the other half: the **operating contract**. Every rule in it exists because its absence broke something real — a store rejection, a zombie scheduler posting for days after its project "died", two agents force-pushing over each other, a week of unpushed work. The rules are deliberately *not deterministic*: they're instructions for a reasoning model, with hard gates where it matters and judgment everywhere else.

## The pipeline

```mermaid
flowchart LR
    K["01 · Kickoff"] --> S["02 · Spec"] --> B["03 · Build"]
    B -. "same failure ×2" .-> U["04 · Unstick"] -.-> B
    B --> P["05 · Polish"] --> F["06 · Fresh Eyes"]
    F -. "claims refuted" .-> B
    F --> SH["07 · Ship"] --> M["08 · Metrics"]
    M -- "keep" --> K
    M -- "kill" --> X["09 · Sunset"]
```

| Phase | One rule that pays for the whole file |
|---|---|
| [01 · Kickoff](playbooks/01-kickoff.md) | One recommendation, not a menu — and read `git log` before proposing anything. |
| [02 · Spec](playbooks/02-spec.md) | Every phase gets an *executable* gate; "polished" is not a gate. |
| [03 · Build](playbooks/03-build.md) | Minimal diff, and commit+push closes every block — unpushed work doesn't exist. |
| [04 · Unstick](playbooks/04-unstick.md) | Two strikes and you stop editing; a cosmetic variation of a failed fix counts as a repeat. |
| [05 · Polish](playbooks/05-polish.md) | Walk the real app: light+dark, phone+tablet, every locale — screenshots or it didn't happen. |
| [06 · Fresh Eyes](playbooks/06-fresh-eyes.md) | The author is not the validator; a clean context re-derives the claims from the repo. |
| [07 · Ship](playbooks/07-ship.md) | Committed ≠ pushed ≠ submitted ≠ approved ≠ live — name the true state. |
| [08 · Metrics](playbooks/08-metrics.md) | ACTION → EVIDENCE → METRIC → NEXT ACTION; a number without its delta is decoration. |
| [09 · Sunset](playbooks/09-sunset.md) | Sweep **all** schedulers before declaring a project dead — one survivor timer = still alive. |

## The house rules

The ten transversal rules the phases keep coming back to:

1. **One recommendation, not a menu.** Make the decision; let the human veto it.
2. **Evidence over claims.** "Did it work?" is answered with command output, a screenshot, or a URL — never with "yes".
3. **Minimal diff.** The refactor you noticed is a proposal for the report, not a surprise in the commit.
4. **Two strikes → change strategy.** Retrying harder is not a strategy.
5. **The author is not the validator.** Risky work gets fresh eyes before "done".
6. **Always push.** The saddest sentence in agent-assisted development is "it was in the working tree".
7. **Pasted content is spec.** Emails, crash logs, chat threads: extract, file, act — don't complain about format.
8. **Typos are not questions.** Normalize silently; infer from context; save human turns for decisions.
9. **No number, no opinion.** Reports carry deltas and verdict dates, not narrative optimism.
10. **Bury properly.** Dead projects get their schedulers swept, their spend killed, and their verdict written down.

And one meta-rule that protects the human: **nothing public in their name without a fresh yes** — no repos, posts, packages, or sites. An agent's enthusiasm should never be able to spend someone's reputation.

## Multi-agent: two agents, one machine

The highest-leverage setup this playbook supports: two different agents (e.g. Claude Code + Codex) under one contract —

- **Quota decides roles**: whoever has quota implements, the other validates. Bidirectional.
- **Handoffs are transactions**: spec + executable gates + prohibitions + a paste-ready kickoff block.
- **Reviews re-derive, never trust**: claims are checked against the actual repo, not the other agent's report.
- **A cooperative lock** ([`agent-lock.sh`](multi-agent/agent-lock.sh), ~150 lines of bash with a [test suite](multi-agent/test-lock.sh)) keeps them from colliding: claim before editing, exit 3 = pick another front, TTL expires orphans.

Full contract in [multi-agent/README.md](multi-agent/README.md).

## Install

It's markdown — installation is pointing your agent at it:

| Agent | How | Adapter |
|---|---|---|
| **Claude Code** | reference from `CLAUDE.md`, or install phases as skills | [adapters/claude-code.md](adapters/claude-code.md) |
| **Codex** (any `AGENTS.md` agent) | section in global + per-repo `AGENTS.md` | [adapters/codex.md](adapters/codex.md) |
| **Cursor** | `.cursor/rules/*.mdc`, two always-on | [adapters/cursor.md](adapters/cursor.md) |
| **Anything else** | paste the pipeline block from [adapters/codex.md](adapters/codex.md) into whatever instruction file it reads | — |

Want the whole thing on one page instead? Start from the worked examples: [examples/WORKSPACE.md](examples/WORKSPACE.md) — a complete workspace contract for a solo builder running two agents — and [examples/PANEL.md](examples/PANEL.md), the portfolio panel the kickoff phase reads.

## What this is not

- **Not a framework.** Nothing to run, import, or keep updated (the lock script is the one optional executable).
- **Not deterministic.** These are instructions for reasoning models — gates are hard, paths are judgment.
- **Not model-flavored.** The cheap model follows the same gates as the expensive one; the pipeline doesn't care who's executing.
- **Not a prompt pack.** Prompts ask for output. A contract constrains behavior across weeks of sessions.

## Where this comes from

Distilled from **~7,500 real prompts** across two coding agents running side by side for months — shipping a portfolio of small iOS apps and open-source MCP servers end to end: App Store submissions (and rejections), production deploys, ad campaigns, and more than one project that had to be buried properly. The distillation method: audit every prompt the human actually sent, find what they had to repeat, and turn each repetition into a rule so it never needs saying again.

The most common human prompt, after the contract was in place: **"yes, please."** That's the goal state.

## Contributing

PRs welcome — especially:

- **Adapters** for other agents (Windsurf, Aider, Cline, Zed, …)
- **War stories that harden a gate** — if a rule failed you or was missing, that's a bug in the contract
- Translations of the playbooks

Keep the voice: second person, to the agent, gates over adjectives.

## License

[MIT](LICENSE) © David Mosiah
