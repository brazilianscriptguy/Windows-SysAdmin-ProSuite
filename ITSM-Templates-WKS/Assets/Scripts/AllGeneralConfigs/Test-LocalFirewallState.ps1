#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    foreach ($store in 'ActiveStore','PersistentStore') {
        $Configs=@(Get-NetFirewallProfile -PolicyStore $store)
        if ($Configs.Count -ne 3 -or @($Configs | Where-Object { $_.Enabled -ne 'True' }).Count) { throw "Firewall is not enabled for all profiles in $store." }
        $Configs | Select-Object Name,Enabled,DefaultInboundAction,DefaultOutboundAction | Format-Table
    }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
