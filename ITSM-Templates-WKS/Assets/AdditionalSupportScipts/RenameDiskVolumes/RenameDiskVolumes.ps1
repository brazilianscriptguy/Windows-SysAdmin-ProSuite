#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding(SupportsShouldProcess)]
param([ValidatePattern('^[A-Za-z]$')][string]$DriveLetter='C',[string]$Label,[switch]$Apply)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

$volume=Get-Volume -DriveLetter $DriveLetter -ErrorAction Stop
$volume | Select-Object DriveLetter,FileSystem,DriveType,FileSystemLabel
if (-not $Apply) { return }
if ($volume.DriveType -ne 'Fixed' -or -not $Label -or $Label -match '[\\/:*?"<>|]' -or $Label.Length -gt 32) { throw 'Require a fixed volume and approved label.' }
if ($PSCmdlet.ShouldProcess($DriveLetter,"Set volume label to $Label")) {
    Set-Volume -DriveLetter $DriveLetter -NewFileSystemLabel $Label -ErrorAction Stop
    if ((Get-Volume -DriveLetter $DriveLetter).FileSystemLabel -cne $Label) { throw 'Volume label did not converge.' }
}
