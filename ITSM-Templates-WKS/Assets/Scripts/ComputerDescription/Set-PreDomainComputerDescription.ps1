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
    Write-WksRegistry -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters' -Name srvcomment -Value $Config.ComputerDescription -Type String
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
