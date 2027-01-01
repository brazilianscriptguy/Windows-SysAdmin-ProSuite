#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Get-NetIPConfiguration | Format-List
    Get-DnsClientServerAddress | Format-Table
    Get-NetConnectionProfile | Format-Table
    if (-not @(Get-NetRoute -DestinationPrefix '0.0.0.0/0' -ErrorAction SilentlyContinue).Count -and -not @(Get-NetRoute -DestinationPrefix '::/0' -ErrorAction SilentlyContinue).Count) { Write-Warning 'No default route found.' }
    Write-Host 'Network audit only: IP, DNS, adapter and DHCP settings were preserved.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
