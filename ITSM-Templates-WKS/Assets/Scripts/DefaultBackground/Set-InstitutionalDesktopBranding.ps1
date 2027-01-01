#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Assert-WksAdministrator
    Initialize-WksState
    $Config = Get-WksProfile
    if (-not $Config.EnableBranding) { Write-Host '[SKIP] Branding not enabled.'; exit 0 }
    $dest=Get-WksAppearanceRoot
    New-WksBrandImage (Join-Path $dest 'wallpaperDefault.jpg') Wallpaper
    New-WksBrandImage (Join-Path $dest 'backgroundDefault.jpg') Wallpaper
    New-WksBrandImage (Join-Path $dest 'oemlogo.bmp') Logo 160
    Write-WksRegistry 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation' Manufacturer $Config.Organization String
    Write-WksRegistry 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation' Logo (Join-Path $dest 'oemlogo.bmp') String
    if ($Config.Homepage) { Write-WksRegistry 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation' SupportURL $Config.Homepage String }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
