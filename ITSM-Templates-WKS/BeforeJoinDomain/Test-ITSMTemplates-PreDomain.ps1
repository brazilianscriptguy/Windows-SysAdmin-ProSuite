#requires -Version 5.1
[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Assets\Scripts\Common\ITSM-Templates-WKS.psm1') -Force

$logging=$false
try {
    Assert-WksAdministrator
    Start-WksLog 'Preflight'
    $logging=$true
    Assert-WksPhase Pre | Out-Null
    $Config=Get-WksProfile
    Invoke-WksChild 'Assets\Scripts\Validation\Test-ITSMTemplatesPackage.ps1'
    if ($env:SESSIONNAME -like 'RDP-*') { throw 'Use a local console for pre-domain application.' }
    $os=Get-CimInstance Win32_OperatingSystem
    Write-Host "Eligible workstation: $($os.Caption) / $($os.BuildNumber)"
    if ([int]$os.BuildNumber -lt 17763) { throw 'Windows build is below the minimum target. Use a supported servicing channel or approved ESU.' }
    Write-Host '[PASS] Pre-domain preflight completed without endpoint changes.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
} finally { if ($logging) { Stop-Transcript | Out-Null } }
