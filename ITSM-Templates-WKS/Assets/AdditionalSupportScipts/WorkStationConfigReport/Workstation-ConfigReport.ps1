#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding()]
param([switch]$Export,[switch]$IncludeIdentifiers)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

$cs=Get-CimInstance Win32_ComputerSystem
$row=[ordered]@{Manufacturer=$cs.Manufacturer;Model=$cs.Model;RAMGB=[math]::Round($cs.TotalPhysicalMemory/1GB,2);Joined=$cs.PartOfDomain}
if ($IncludeIdentifiers) {
    $row.Hostname=$cs.Name; $row.Domain=$cs.Domain; $row.Serial=(Get-CimInstance Win32_BIOS).SerialNumber
    $row.IPv4=(@(Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | Select-Object -ExpandProperty IPAddress) -join ';')
}
$obj=[pscustomobject]$row
if (-not $Export) { $obj; return }
Initialize-WksState
$dir=Join-Path (Get-WksState) 'Reports'; New-Item -ItemType Directory -Path $dir -Force | Out-Null
foreach ($field in $obj.PSObject.Properties) { if ([string]$field.Value -match '^\s*[=+\-@]') { $field.Value="'"+$field.Value } }
$target=Join-Path $dir ('Workstation-Data-Report-'+[guid]::NewGuid().ToString('N')+'.csv')
$obj | Export-Csv -LiteralPath $target -NoTypeInformation -Encoding UTF8
Write-Host "Private report: $target"
