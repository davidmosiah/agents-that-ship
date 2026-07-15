#!/usr/bin/env bash
# agent-lock.sh — cooperative per-repo lock for coding agents sharing a machine.
#
# Two agents (Claude Code, Codex, Cursor, ...) editing the same repo at the
# same time end in force-pushes and tears. This is the smallest fix that works:
# one lock file per repo, claimed before editing, released when the block
# closes. It is COOPERATIVE — it works because every agent honors exit 3.
#
# Usage:
#   agent-lock.sh claim   <repo> --agent <name> ["what I'm about to do"]
#   agent-lock.sh status
#   agent-lock.sh renew   <repo> --agent <name>
#   agent-lock.sh release <repo> --agent <name>
#
# Exit codes: 0 ok · 2 usage error · 3 CONFLICT (another agent holds the lock)
#
# Config (env):
#   AGENT_LOCK_DIR      where locks live         (default: ~/.agent-locks)
#   AGENT_LOCK_TTL_MIN  orphan-lock TTL, minutes (default: 90)
#   AGENT_NAME          default for --agent
#
# Semantics worth knowing:
#   - The lock key is the repo's BASENAME: `claim ~/work/app-y` and
#     `claim app-y` land on the same lock. (Two different repos sharing a
#     basename share a lock — acceptable for a workspace of uniquely-named
#     apps, and it means worktrees of the same repo contend, as they should.)
#   - Best-effort by design: claims are check-then-write, not atomic. Two
#     claims in the same instant can both "win". Fine for human-paced agents;
#     do not use this as a mutex for parallel batch jobs.
set -euo pipefail

LOCK_DIR="${AGENT_LOCK_DIR:-$HOME/.agent-locks}"
TTL_MIN="${AGENT_LOCK_TTL_MIN:-90}"

usage() { awk 'NR==1{next} /^set -euo/{exit} {sub(/^# ?/,""); print}' "$0"; exit 2; }
now()   { date +%s; }

key_for() { # repo name or path -> flat, filesystem-safe key (basename)
  if [ -d "$1" ]; then base="$(basename "$(cd "$1" && pwd)")"; else base="$(basename "$1")"; fi
  printf '%s' "$base" | sed -e 's|[ ]|__|g'
}

field() { sed -n "s/^$2=//p" "$1" 2>/dev/null | head -n 1; }

age_min_of() { printf '%s' $(( ( $(now) - ${1:-0} ) / 60 )); }

branch_of() { # best effort: arg is a path → its branch; else cwd if it IS that repo
  if [ -d "$1" ]; then
    git -C "$1" rev-parse --abbrev-ref HEAD 2>/dev/null || printf -- '-'
  else
    top="$(git rev-parse --show-toplevel 2>/dev/null || true)"
    if [ -n "$top" ] && [ "$(basename "$top")" = "$(basename "$1")" ]; then
      git rev-parse --abbrev-ref HEAD 2>/dev/null || printf -- '-'
    else
      printf -- '-'
    fi
  fi
}

write_lock() { # $1 file, $2 repo, $3 agent, $4 note
  tmp="$1.tmp.$$"
  {
    printf 'agent=%s\n'  "$3"
    printf 'epoch=%s\n'  "$(now)"
    printf 'repo=%s\n'   "$2"
    printf 'branch=%s\n' "$(branch_of "$2")"
    printf 'note=%s\n'   "$4"
  } > "$tmp"
  mv "$tmp" "$1"
}

# ---- parse ----------------------------------------------------------------
cmd="${1:-}"; [ $# -gt 0 ] && shift
repo=""; agent="${AGENT_NAME:-}"; note=""
while [ $# -gt 0 ]; do
  case "$1" in
    --agent)
      [ $# -ge 2 ] || { echo "error: --agent requires a value" >&2; exit 2; }
      agent="$2"; shift 2 ;;
    -h|--help) usage ;;
    *) if [ -z "$repo" ]; then repo="$1"; else note="${note:+$note }$1"; fi; shift ;;
  esac
done

mkdir -p "$LOCK_DIR"

require_repo_agent() {
  [ -n "$repo" ]  || { echo "error: <repo> required" >&2; usage; }
  [ -n "$agent" ] || { echo "error: --agent <name> required (or set AGENT_NAME)" >&2; usage; }
}

case "$cmd" in
  claim)
    require_repo_agent
    f="$LOCK_DIR/$(key_for "$repo").lock"
    if [ -f "$f" ]; then
      holder="$(field "$f" agent)"; age="$(age_min_of "$(field "$f" epoch)")"
      if [ "$holder" = "$agent" ]; then
        write_lock "$f" "$repo" "$agent" "${note:-$(field "$f" note)}"
        echo "🔒 CLAIM ok — '$repo' was already yours; renewed."
      elif [ "$age" -ge "$TTL_MIN" ]; then
        write_lock "$f" "$repo" "$agent" "$note"
        echo "🔒 CLAIM ok — took over orphaned lock from '$holder' (${age}min old, TTL ${TTL_MIN}min)."
      else
        echo "⛔ CONFLICT — '$repo' is locked by '$holder' (${age}min): $(field "$f" note)" >&2
        echo "   Pick another front or coordinate with the human. Do not force past this." >&2
        exit 3
      fi
    else
      write_lock "$f" "$repo" "$agent" "$note"
      echo "🔒 CLAIM ok — '$repo' locked by '$agent'.${note:+ Note: $note}"
    fi
    ;;

  renew)
    require_repo_agent
    f="$LOCK_DIR/$(key_for "$repo").lock"
    [ -f "$f" ] || { echo "error: no lock for '$repo' — claim it first" >&2; exit 2; }
    holder="$(field "$f" agent)"
    if [ "$holder" != "$agent" ]; then
      echo "⛔ CONFLICT — '$repo' is held by '$holder', not '$agent'; cannot renew." >&2
      exit 3
    fi
    write_lock "$f" "$repo" "$agent" "${note:-$(field "$f" note)}"
    echo "🔄 RENEW ok — '$repo' TTL refreshed for '$agent'."
    ;;

  release)
    require_repo_agent
    f="$LOCK_DIR/$(key_for "$repo").lock"
    if [ ! -f "$f" ]; then
      echo "🔓 RELEASE — no lock for '$repo'; nothing to do."
      exit 0
    fi
    holder="$(field "$f" agent)"
    if [ "$holder" != "$agent" ]; then
      echo "⛔ CONFLICT — '$repo' is held by '$holder', not '$agent'; NOT released." >&2
      exit 3
    fi
    rm -f "$f"
    echo "🔓 RELEASE ok — '$repo' freed by '$agent'."
    ;;

  status)
    found=0
    printf '%-38s %-8s %-24s %-10s %s\n' "REPO" "AGENT" "BRANCH" "AGE" "NOTE"
    for f in "$LOCK_DIR"/*.lock; do
      [ -f "$f" ] || continue
      found=1
      age="$(age_min_of "$(field "$f" epoch)")"
      mark=""; [ "$age" -ge "$TTL_MIN" ] && mark=" (orphan?)"
      printf '%-38s %-8s %-24s %-10s %s\n' \
        "$(field "$f" repo)" "$(field "$f" agent)" "$(field "$f" branch)" \
        "${age}min${mark}" "$(field "$f" note)"
    done
    [ "$found" -eq 1 ] || echo "(no active locks)"
    ;;

  *) usage ;;
esac
