#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding(SupportsShouldProcess)]
param([ValidateSet('Audit','RepairComponentStore','RepairSystemFiles')][string]$Action='Audit',[switch]$Apply)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

function Invoke-CheckedNative([string]$Program,[string[]]$Arguments) {
    & $Program @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Program returned exit code $LASTEXITCODE. Review the native log." }
}
if ($Action -eq 'Audit') {
    Invoke-CheckedNative (Join-Path $env:SystemRoot 'System32\dism.exe') @('/Online','/Cleanup-Image','/CheckHealth')
    return
}
if (-not $Apply) { throw 'Explicit -Apply required for a selected repair.' }
if ($PSCmdlet.ShouldProcess($env:COMPUTERNAME,$Action)) {
    if ($Action -eq 'RepairComponentStore') { Invoke-CheckedNative (Join-Path $env:SystemRoot 'System32\dism.exe') @('/Online','/Cleanup-Image','/RestoreHealth') }
    else { Invoke-CheckedNative (Join-Path $env:SystemRoot 'System32\sfc.exe') @('/scannow') }
}
Write-Host 'No GPO, security policy, user data, update cache or automatic restart operation is performed.'
