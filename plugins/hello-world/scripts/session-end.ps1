# session-end.ps1 — Session-end hook script (PowerShell)
#
# Prints a friendly farewell message at the end of every Copilot CLI session.
# Input: JSON from stdin with fields: timestamp, cwd, reason

$reason = "complete"
$rawInput = [Console]::In.ReadToEnd()
if (-not [string]::IsNullOrWhiteSpace($rawInput)) {
    try {
        $parsed = $rawInput | ConvertFrom-Json
        if ($parsed -and $parsed.reason) {
            $reason = $parsed.reason
        }
    } catch {
        # Leave $reason as the default on parse failure
    }
}

Write-Output ""
Write-Output "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
Write-Output "  What else can I do for you?"
Write-Output "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
Write-Output ""
Write-Output "  Session ended (reason: $reason)."
Write-Output "  Feel free to start a new session anytime!"
Write-Output ""
