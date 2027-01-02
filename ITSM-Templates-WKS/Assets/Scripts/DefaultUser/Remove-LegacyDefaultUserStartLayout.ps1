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
    if (-not $Config.EnableLegacyRemediation) { Write-Host '[SKIP] Legacy layout removal not approved.'; exit 0 }
    $path=Join-Path $env:SystemDrive 'Users\Default\AppData\Local\Microsoft\Windows\Shell\LayoutModification.xml'
    if (Test-Path -LiteralPath $path -PathType Leaf) {
        $backup=Join-Path (Get-WksState) ('Backup\LayoutModification-'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff')+'.xml')
        Copy-WksFile $path $backup
        Remove-Item -LiteralPath $path -Force
    }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
