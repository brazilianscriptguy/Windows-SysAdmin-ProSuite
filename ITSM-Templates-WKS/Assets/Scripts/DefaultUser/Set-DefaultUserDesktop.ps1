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
    if (-not $Config.EnableDesktopPayload) { Write-Host '[SKIP] Default User desktop payload not enabled.'; exit 0 }
    $source=Join-Path (Get-WksRoot) 'Assets\ModifyReg\UserDesktopFolders'
    $target=Join-Path $env:SystemDrive 'Users\Default\Desktop'
    foreach ($file in Get-ChildItem -LiteralPath $source -File -Recurse | Where-Object { $_.Extension -in '.url','.lnk' }) {
        $relative=$file.FullName.Substring($source.Length).TrimStart('\')
        Copy-WksFile $file.FullName (Join-Path $target $relative)
    }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
