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
    if (-not $Config.EnableRdp) { Write-Host '[SKIP] RDP policy was preserved.'; exit 0 }
    if ($env:SESSIONNAME -like 'RDP-*') { throw 'Use a local console to configure RDP.' }
    # Preserve existing user-right assignments and require NLA.
    $ts='HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server'
    Write-WksRegistry -Path (Join-Path $ts 'WinStations\RDP-Tcp') -Name UserAuthentication -Value 1
    foreach ($rule in 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP') {
        Set-NetFirewallRule -PolicyStore PersistentStore -Name $rule -RemoteAddress $Config.RdpRemoteAddresses -Profile Domain,Private -Enabled True
    }
    Write-WksRegistry -Path $ts -Name fDenyTSConnections -Value 0
    Write-Host 'RDP enabled with NLA and scoped Domain/Private firewall rules. Existing logon rights preserved.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
