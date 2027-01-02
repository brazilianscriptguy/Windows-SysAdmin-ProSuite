#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Assert-WksChangeContext Pre
    Initialize-WksState
    Assert-WksPhase Pre | Out-Null
    if ($env:SESSIONNAME -like 'RDP-*') { throw 'Use a local console to change firewall or RDP policy.' }
    foreach ($service in 'BFE','MpsSvc') {
        if ((Get-Service $service).Status -ne 'Running') { throw "Required service is not running: $service" }
    }
    Set-NetFirewallProfile -PolicyStore PersistentStore -Profile Domain,Private,Public -Enabled True
    & (Join-Path $PSScriptRoot 'Test-LocalFirewallState.ps1')
    if ($LASTEXITCODE -ne 0) { throw 'Firewall validation failed.' }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
