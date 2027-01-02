#requires -Version 5.1
[CmdletBinding()]
param([Parameter(Mandatory)][string]$NewComputerName)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Assert-WksChangeContext Pre
    Initialize-WksState
    $Config = Get-WksProfile
    Assert-WksPhase Pre | Out-Null
    if ($NewComputerName -cnotmatch ('^[A-Z0-9]{'+$Config.HostnameLength+'}$') -or $NewComputerName -match '^[0-9]+$') { throw "Use exactly $($Config.HostnameLength) uppercase letters or digits, not digits alone." }
    $key='HKLM:\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName'
    $configured=(Get-ItemProperty -LiteralPath $key -Name ComputerName).ComputerName
    if ($configured -ine $NewComputerName) { Rename-Computer -NewName $NewComputerName -Force -ErrorAction Stop }
    if ((Get-ItemProperty -LiteralPath $key -Name ComputerName).ComputerName -ine $NewComputerName) { throw 'The pending hostname did not persist.' }
    $state=Join-Path (Get-WksState) 'State'
    New-Item -ItemType Directory -Path $state -Force | Out-Null
    @{ActiveName=$env:COMPUTERNAME;ConfiguredName=$NewComputerName;UpdatedAt=(Get-Date).ToString('o')} | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $state 'Hostname-Rename.state.json') -Encoding UTF8
    Write-Host 'Hostname prepared; reboot is not automatic.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
