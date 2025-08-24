# killsleep.ps1
[CmdletBinding()]
param(
    [int]$BgSeconds = 30,
    [int]$FgSeconds = 5
)

# Start background job that sleeps
$job = Start-Job -ScriptBlock {
    param($s)
    Start-Sleep -Seconds $s
    "Background sleep ($s s) finished."
} -ArgumentList $BgSeconds

Write-Output "Started background sleep job Id=$($job.Id) for $BgSeconds second(s)."

# Foreground sleep for shorter duration
Start-Sleep -Seconds $FgSeconds
Write-Output "Foreground waited $FgSeconds second(s); stopping background job..."

# Kill background sleep
Stop-Job -Job $job -Force | Out-Null
$state = (Get-Job -Id $job.Id).State
Write-Output "Background job state: $state (expected Stopped)."


