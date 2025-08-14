$start = Get-Date
Start-Sleep -Seconds 10
$end = Get-Date

$elapsed = $end - $start   
Write-Host ("Duration was $elapsed.TotalSeconds")

