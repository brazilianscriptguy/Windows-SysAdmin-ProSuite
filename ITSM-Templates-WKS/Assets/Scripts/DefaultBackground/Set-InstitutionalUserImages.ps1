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
    if (-not $Config.EnableBranding) { Write-Host '[SKIP] Account picture branding not enabled.'; exit 0 }
    foreach ($size in 448,32,40,48,192) {
        $name=if ($size -eq 448) {'user.png'} else {"user-$size.png"}
        New-WksBrandImage (Join-Path $env:ProgramData ('Microsoft\User Account Pictures\'+$name)) Account $size
    }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
