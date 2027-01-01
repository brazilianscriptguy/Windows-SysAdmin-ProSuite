#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Assert-WksAdministrator
    Initialize-WksState
    # Do not delete arbitrary profile or public desktop content.
    $path=Join-Path (Get-WksState) 'LegacyDesktopSnapshot'
    if (Test-Path -LiteralPath $path) { Write-Warning "Legacy snapshot remains for operator-reviewed cleanup: $path" }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
