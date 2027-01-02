#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding(SupportsShouldProcess)]
param([switch]$Apply,[string]$StandalonePeer,[string]$TimeZoneId)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

$cs=Get-CimInstance Win32_ComputerSystem
function Invoke-Time([string[]]$Arguments) { & (Join-Path $env:SystemRoot 'System32\w32tm.exe') @Arguments; if ($LASTEXITCODE -ne 0) { throw "w32tm failed ($LASTEXITCODE)." } }
if (-not $Apply) { Invoke-Time @('/query','/source'); Invoke-Time @('/query','/status'); return }
if ($cs.PartOfDomain -and $StandalonePeer) { throw 'Manual peers are not permitted on domain members.' }
if (-not $cs.PartOfDomain -and $StandalonePeer -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]+$') { throw 'Specify an approved standalone NTP hostname.' }
if ($TimeZoneId) { $null=[TimeZoneInfo]::FindSystemTimeZoneById($TimeZoneId) }
if ($PSCmdlet.ShouldProcess($cs.Name,'Update approved time source and synchronize')) {
    if ($TimeZoneId) { Set-TimeZone -Id $TimeZoneId }
    if ($cs.PartOfDomain) { Invoke-Time @('/config','/syncfromflags:domhier','/update') }
    else { Invoke-Time @('/config',"/manualpeerlist:$StandalonePeer,0x8",'/syncfromflags:manual','/update') }
    Invoke-Time @('/resync','/rediscover')
    Invoke-Time @('/query','/source'); Invoke-Time @('/query','/status')
}
