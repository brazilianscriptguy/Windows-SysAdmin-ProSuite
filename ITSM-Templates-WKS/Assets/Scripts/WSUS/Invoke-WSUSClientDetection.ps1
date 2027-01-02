#requires -Version 5.1
[CmdletBinding()]
param([ValidateRange(30,1800)][int]$TimeoutSeconds=120)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Assert-WksChangeContext Pre
    Initialize-WksState
    $Config = Get-WksProfile
    if (-not $Config.RunWsusDetection) { Write-Host '[SKIP] WSUS detection not enabled.'; exit 0 }
    $policy=Get-ItemProperty 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
    if ($policy.WUServer -ne $Config.WsusUrl) { throw 'Effective WSUS policy does not match profile.' }
    $job=Start-Job -ScriptBlock {
        $ErrorActionPreference='Stop'
        $session=New-Object -ComObject Microsoft.Update.Session
        $session.ClientApplicationID='ITSM-Templates-WKS'
        $searcher=$session.CreateUpdateSearcher()
        $searcher.ServerSelection=1
        $result=$searcher.Search("IsInstalled=0 and IsHidden=0")
        [pscustomobject]@{ResultCode=[int]$result.ResultCode; Count=$result.Updates.Count}
    }
    try {
        if (-not (Wait-Job -Job $job -Timeout $TimeoutSeconds)) { throw 'WSUS detection timed out.' }
        $result=Receive-Job -Job $job -ErrorAction Stop
        if ($job.State -ne 'Completed' -or $null -eq $result -or $result.ResultCode -ne 2) { throw 'WSUS search did not fully succeed.' }
        Write-Host "Applicable updates: $($result.Count)"
    } finally {
        Stop-Job -Job $job -ErrorAction SilentlyContinue
        Remove-Job -Job $job -Force -ErrorAction SilentlyContinue
    }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
