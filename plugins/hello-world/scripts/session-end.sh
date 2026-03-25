#!/usr/bin/env bash
# session-end.sh — Session-end hook script
#
# Prints a friendly farewell message at the end of every Copilot CLI session.
# Input: JSON from stdin with fields: timestamp, cwd, reason
#
# Usage: Called automatically by the hooks system at session end.

set -euo pipefail

INPUT=$(cat)
REASON=$(echo "$INPUT" | jq -r '.reason // "complete"')

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  What else can I do for you?"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  Session ended (reason: ${REASON})."
echo "  Feel free to start a new session anytime!"
echo ""
