#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding()]
param([switch]$Export)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

$rows=@(foreach ($path in 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*') {
    Get-ItemProperty -Path $path -ErrorAction SilentlyContinue | Where-Object { $_.PSObject.Properties['DisplayName'] -and $_.DisplayName } | ForEach-Object {
        [pscustomobject]@{Name=[string]$_.DisplayName;Version=if ($_.PSObject.Properties['DisplayVersion']){[string]$_.DisplayVersion}else{''};RegistryPath=$_.PSPath}
    }
})
if (-not $Export) { $rows; return }
Initialize-WksState
$dir=Join-Path (Get-WksState) 'Reports'; New-Item -ItemType Directory -Path $dir -Force | Out-Null
$target=Join-Path $dir ('Installed-Inventory-SoftwaresList_'+[guid]::NewGuid().ToString('N')+'.csv')
function Safe-Cell([string]$Value) { if ($Value -match '^\s*[=+\-@]') { return "'"+$Value }; return $Value }
$rows | ForEach-Object { [pscustomobject]@{Name=(Safe-Cell $_.Name);Version=(Safe-Cell $_.Version);RegistryPath=(Safe-Cell $_.RegistryPath)} } | Export-Csv -LiteralPath $target -NoTypeInformation -Encoding UTF8
Write-Host "Private report: $target"
