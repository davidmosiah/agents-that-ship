#!/usr/bin/env bash
# test-lock.sh — exercises agent-lock.sh end to end in a throwaway directory.
# Run: bash multi-agent/test-lock.sh   (exit 0 = all green)
set -u

HERE="$(cd "$(dirname "$0")" && pwd)"
L="$HERE/agent-lock.sh"
export AGENT_LOCK_DIR="$(mktemp -d)"
WORK="$(mktemp -d)"
mkdir -p "$WORK/repos/demo-app"

pass=0; fail=0
check() { # $1 description, $2 expected exit, $3... command
  desc="$1"; want="$2"; shift 2
  out="$("$@" 2>&1)"; got=$?
  if [ "$got" -eq "$want" ]; then
    pass=$((pass+1)); printf 'ok   %-52s (exit %s)\n' "$desc" "$got"
  else
    fail=$((fail+1)); printf 'FAIL %-52s (want %s, got %s)\n%s\n' "$desc" "$want" "$got" "$out"
  fi
}

check "claim a free repo"                    0 bash "$L" claim demo-app --agent claude "fixing the paywall"
check "conflicting claim by another agent"   3 bash "$L" claim demo-app --agent codex "i want it too"
check "same repo claimed BY PATH conflicts"  3 bash "$L" claim "$WORK/repos/demo-app" --agent codex "path form"
check "release by non-holder is refused"     3 bash "$L" release demo-app --agent codex
check "renew by holder"                      0 bash "$L" renew demo-app --agent claude
check "release by holder"                    0 bash "$L" release demo-app --agent claude
check "release when no lock exists"          0 bash "$L" release demo-app --agent claude
check "re-claim after release"               0 bash "$L" claim demo-app --agent claude "old task"
check "TTL 0 lets the other agent take over" 0 env AGENT_LOCK_TTL_MIN=0 bash "$L" claim demo-app --agent codex "takeover"
check "status runs"                          0 bash "$L" status
check "--agent with no value is usage error" 2 bash "$L" claim demo-app --agent
check "missing repo is usage error"          2 bash "$L" claim --agent claude
check "unknown command is usage error"       2 bash "$L" frobnicate

echo "----"
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
