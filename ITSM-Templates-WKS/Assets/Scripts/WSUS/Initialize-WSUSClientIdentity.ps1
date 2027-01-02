#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Assert-WksChangeContext Pre
    Initialize-WksState
    $Config = Get-WksProfile
    Assert-WksPhase Pre | Out-Null
    if (-not $Config.InitializeWsusIdentity) { Write-Host '[SKIP] WSUS identity initialization not enabled.'; exit 0 }
    $state=Join-Path (Get-WksState) 'State'
    New-Item -ItemType Directory -Path $state -Force | Out-Null
    $marker=Join-Path $state 'WSUS-Identity-Initialized.state'
    if (Test-Path -LiteralPath $marker) { Write-Host '[SKIP] Identity already initialized.'; exit 0 }
    $key='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate'
    $service=Get-Service wuauserv
    $wasRunning=$service.Status -eq 'Running'
    if ($wasRunning) { Stop-Service wuauserv -ErrorAction Stop }
    try {
        foreach ($name in 'SusClientId','SusClientIdValidation') { if (Get-ItemProperty -LiteralPath $key -Name $name -ErrorAction SilentlyContinue) { Remove-ItemProperty -LiteralPath $key -Name $name } }
    } finally { if ($wasRunning) { Start-Service wuauserv } }
    Set-Content -LiteralPath $marker -Value (Get-Date).ToString('o') -Encoding UTF8
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
