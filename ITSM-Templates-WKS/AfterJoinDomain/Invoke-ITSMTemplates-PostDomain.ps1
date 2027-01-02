#requires -Version 5.1
[CmdletBinding()]
param([switch]$Apply)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Assets\Scripts\Common\ITSM-Templates-WKS.psm1') -Force

$logging=$false
try {
    Assert-WksAdministrator
    Start-WksLog 'PostDomain'
    $logging=$true
    Assert-WksPhase Post | Out-Null
    if (-not $Apply) { throw 'Explicit -Apply is required.' }
    Assert-WksChangeContext Post
    $Config=Get-WksProfile
    Invoke-WksChild 'AfterJoinDomain\Test-ITSMTemplates-PostDomain.ps1'
    Assert-WksForest $Config.ExpectedForest
    if (-not (Test-ComputerSecureChannel -ErrorAction Stop)) { throw 'Domain secure channel is unhealthy.' }
    & ipconfig.exe /registerdns
    if ($LASTEXITCODE -ne 0) { throw 'DNS registration request failed.' }
    & gpupdate.exe /target:computer /wait:120
    if ($LASTEXITCODE -ne 0) { throw 'Computer Group Policy refresh failed or timed out.' }
    Invoke-WksChild 'AfterJoinDomain\Test-ITSMTemplates-PostDomain.ps1'
    Write-Host 'FINAL STATUS: Post-domain validation passed. No automatic restart or network reset.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
} finally { if ($logging) { Stop-Transcript | Out-Null } }
