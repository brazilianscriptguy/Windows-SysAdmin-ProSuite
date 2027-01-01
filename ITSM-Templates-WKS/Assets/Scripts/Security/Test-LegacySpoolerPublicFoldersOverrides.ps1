#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    $checks=@(
        @{Path='HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Names=@('RegisterSpoolerRemoteRpcEndPoint','DisableWebPnPDownload','DisableRpcTcp')},
        @{Path='HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Names=@('ForcePublicFoldersOffline')}
    )
    foreach ($check in $checks) {
        foreach ($name in $check.Names) {
            $value=Get-ItemProperty -LiteralPath $check.Path -Name $name -ErrorAction SilentlyContinue
            if ($null -ne $value) { Write-Warning "Review effective policy: $($check.Path) / $name" }
        }
    }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
