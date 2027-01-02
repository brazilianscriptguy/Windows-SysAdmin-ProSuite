#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding(SupportsShouldProcess)]
param([switch]$RestartSpooler,[switch]$Apply)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

Get-Service Spooler | Select-Object Name,Status,StartType
Get-Printer -ErrorAction Stop | Select-Object Name,DriverName,PortName,PrinterStatus
Get-PrinterDriver -ErrorAction Stop | Select-Object Name,Manufacturer
if (-not $RestartSpooler) { return }
if (-not $Apply) { throw 'Explicit -Apply required; schedule a maintenance window.' }
if ((Get-Service Spooler).Status -ne 'Running') { throw 'Spooler is not running; investigate the approved service policy.' }
if ($PSCmdlet.ShouldProcess($env:COMPUTERNAME,'Restart Print Spooler (may interrupt jobs)')) {
    Restart-Service Spooler -ErrorAction Stop
    if ((Get-Service Spooler).Status -ne 'Running') { throw 'Spooler did not return to Running.' }
}
Write-Host 'No printer policies, registry keys, queues, profiles or installed drivers were removed.'
