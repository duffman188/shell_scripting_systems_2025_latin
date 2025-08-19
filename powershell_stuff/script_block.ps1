Write-Host "Before sleep"

$sw = [System.Diagnostics.Stopwatch]::StartNew()
$sleepJob = Start-Job -ScriptBlock { Start-Sleep -Seconds 5 }

Wait-Job $sleepJob | Out-Null     # wait for completion
$sw.Stop()

Write-Host ("Duration was {0:N3} s" -f $sw.Elapsed.TotalSeconds)

Remove-Job $sleepJob

