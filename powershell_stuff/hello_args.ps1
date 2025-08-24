# hello_args.ps1
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Name
)

Write-Output "Hello, $Name!"

