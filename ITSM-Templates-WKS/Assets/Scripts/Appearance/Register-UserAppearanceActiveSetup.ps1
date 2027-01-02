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
    if (-not $Config.EnableBranding) { Write-Host '[SKIP] Active Setup not enabled.'; exit 0 }
    # Stage a self-contained script under protected Program Files. Active Setup executes at user logon.
    $programRoot=Join-Path $env:ProgramFiles 'BrazilianScriptGuy\ITSM-Templates-WKS'
    $dest=Join-Path $programRoot 'Appearance'
    $script=Join-Path $dest 'Invoke-UserAppearanceConvergence.ps1'
    Copy-WksFile (Join-Path $PSScriptRoot 'Invoke-UserAppearanceConvergence.ps1') $script
    # The user-context component imports a shared module via ../Common.
    Copy-WksFile (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') (Join-Path $programRoot 'Common\ITSM-Templates-WKS.psm1')
    $key='HKLM:\SOFTWARE\Microsoft\Active Setup\Installed Components\{2D1CC518-86DD-4F20-8E62-25EF3E1E246B}'
    New-Item -Path $key -Force | Out-Null
    Set-Item -LiteralPath $key -Value 'BrazilianScriptGuy ITSM Workstation Appearance'
    Write-WksRegistry $key Version '4,0,1,0' String
    Write-WksRegistry $key IsInstalled 1
    $stub='"'+(Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe')+'" -NoLogo -NoProfile -NonInteractive -File "'+$script+'"'
    Write-WksRegistry $key StubPath $stub String
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
