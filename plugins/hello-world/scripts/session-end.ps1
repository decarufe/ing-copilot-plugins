# session-end.ps1 — Session-end hook script (PowerShell)
#
# Prints a friendly farewell message at the end of every Copilot CLI session.
# Input: JSON from stdin with fields: timestamp, cwd, reason

$input = [Console]::In.ReadToEnd() | ConvertFrom-Json
$reason = if ($input.reason) { $input.reason } else { "complete" }

Write-Output ""
Write-Output "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
Write-Output "  What else can I do for you?"
Write-Output "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
Write-Output ""
Write-Output "  Session ended (reason: $reason)."
Write-Output "  Feel free to start a new session anytime!"
Write-Output ""
