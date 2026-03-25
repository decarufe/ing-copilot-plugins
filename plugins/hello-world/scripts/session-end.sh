#!/usr/bin/env bash
# session-end.sh — Session-end hook script
#
# Prints a friendly farewell message at the end of every Copilot CLI session.
# Input: JSON from stdin with fields: timestamp, cwd, reason
#
# Usage: Called automatically by the hooks system at session end.

set -euo pipefail

INPUT=$(cat)
REASON="complete"

if command -v jq >/dev/null 2>&1 && [ -n "$INPUT" ]; then
  if PARSED_REASON=$(printf '%s\n' "$INPUT" | jq -er '.reason // "complete"' 2>/dev/null); then
    REASON="$PARSED_REASON"
  fi
fi
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  What else can I do for you?"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  Session ended (reason: ${REASON})."
echo "  Feel free to start a new session anytime!"
echo ""
