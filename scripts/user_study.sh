#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${OUT:-$ROOT/report/evidence/e6-user-study.md}"
EXPECTED="6"

if [[ $# -lt 1 ]]; then
  echo "usage: bash scripts/user_study.sh <user-id> [background]" >&2
  exit 2
fi

USER_ID="$1"
BACKGROUND="${2:-external}"
START="$(date +%s)"

cat <<'TASK'
== VeriIndex user study ==
Give the participant ONLY the repository README and this task:

  1. Run the project demo.
  2. Change the metric to event_count.
  3. Report the resulting value.

Do not help. Stop at 10 minutes or when they give up.
TASK

read -r -p "Press Enter when the participant finishes or stops... " _
END="$(date +%s)"
ELAPSED="$((END - START))"

read -r -p "Did the participant complete the task? [y/N] " DONE
read -r -p "What value did they report for event_count? " ANSWER
read -r -p "Notes (blockers, questions, suggestions; commas ok): " NOTES

COMPLETED="no"
[[ "${DONE,,}" == "y" ]] && COMPLETED="yes"
CORRECT="no"
[[ "$ANSWER" == "$EXPECTED" ]] && CORRECT="yes"

if [[ ! -f "$OUT" ]]; then
  printf '# E6 User study\n\n| User | Background | Completed | Time (s) | Answer | Correct | Notes |\n|------|-----------|-----------|----------|--------|---------|-------|\n' > "$OUT"
fi

printf '| %s | %s | %s | %s | %s | %s | %s |\n' \
  "$USER_ID" "$BACKGROUND" "$COMPLETED" "$ELAPSED" "$ANSWER" "$CORRECT" "$NOTES" >> "$OUT"

echo "recorded: $OUT"
