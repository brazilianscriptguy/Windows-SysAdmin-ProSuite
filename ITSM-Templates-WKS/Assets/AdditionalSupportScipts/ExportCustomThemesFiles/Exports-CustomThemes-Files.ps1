#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding()]
param([Parameter(Mandatory)][string]$OutputDirectory)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$builder=Join-Path $PSScriptRoot '..\..\Themes\Build-PublicAppearanceAssets.ps1'
& $builder -OutputDirectory $OutputDirectory
if (-not (Test-Path -LiteralPath (Join-Path $OutputDirectory 'ITSM-Templates-WKS.deskthemepack') -PathType Leaf)) { throw 'Native cabinet was not produced.' }
Write-Host 'Generated the public neutral theme; no private wallpaper or proprietary visual style exported.'
