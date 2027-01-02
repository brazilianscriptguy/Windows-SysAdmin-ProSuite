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
    if (-not $Config.EnableBranding) { Write-Host '[SKIP] Appearance staging not enabled.'; exit 0 }
    $dest=Get-WksAppearanceRoot
    foreach ($name in 'ITSM-Templates-WKS.theme') { Copy-WksFile (Join-Path (Get-WksRoot) ('Assets\Themes\'+$name)) (Join-Path $dest $name) }
    foreach ($name in 'ITSM-Templates-WKS-LayoutModification.json','ITSM-Templates-WKS-LayoutModification.xml') {
        Copy-WksFile (Join-Path (Get-WksRoot) ('Assets\Layouts\'+$name)) (Join-Path $dest $name)
    }
    Write-Host 'Theme and layout files staged. Deploy Start/Taskbar policy through supported management channels.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
