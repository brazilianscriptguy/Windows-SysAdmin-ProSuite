#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding(SupportsShouldProcess)]
param([switch]$Apply,[switch]$RecoveryVerified,[switch]$BackupVerified,[System.Management.Automation.PSCredential]$Credential)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

$computer=Get-CimInstance Win32_ComputerSystem
$computer | Select-Object Name,Domain,PartOfDomain
Get-CimInstance Win32_UserProfile | Where-Object { -not $_.Special } | Select-Object SID,LocalPath,Loaded
Write-Host 'Profile inventory only: no profile is deleted. A separate approved recovery plan is required.'
if (-not $Apply) { return }
Assert-WksPhase Post | Out-Null
if (-not $RecoveryVerified -or -not $BackupVerified -or -not $Credential) { throw 'Require verified local recovery, backup, and delegated unjoin credential.' }
if ($env:SESSIONNAME -like 'RDP-*') { throw 'Use the local console.' }
if ($PSCmdlet.ShouldProcess($computer.Name,'Unjoin workstation from domain; no automatic restart')) {
    $result=Remove-Computer -UnjoinDomainCredential $Credential -PassThru -Confirm:$false -ErrorAction Stop
    if (-not $result.HasSucceeded) { throw 'Domain removal did not succeed.' }
    Write-Host 'Unjoin accepted. Save work and schedule a separately approved restart. Preserve all profiles.'
}
