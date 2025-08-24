# timesleep.ps1
[CmdletBinding()]
param(
    [int]$Seconds = 3
)

$start = Get-Date
Start-Sleep -Seconds $Seconds
$end = Get-Date

$elapsed = $end - $start
Write-Output "Requested: $Seconds second(s)"
Write-Output ("Elapsed  : {0:N3} second(s)" -f $elapsed.TotalSeconds)

