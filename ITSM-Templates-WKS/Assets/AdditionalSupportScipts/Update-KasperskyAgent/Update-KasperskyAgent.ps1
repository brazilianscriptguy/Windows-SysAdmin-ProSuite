#requires -Version 5.1
# BrazilianScriptGuy | ITSM-Templates-WKS | Independent support utility
[CmdletBinding(SupportsShouldProcess)]
param([string]$AgentDirectory=(Join-Path ${env:ProgramFiles(x86)} 'Kaspersky Lab\NetworkAgent'),[string]$Server,[switch]$Apply)

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\..\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator

if (-not $Apply) { Write-Host 'Audit only. Review installed vendor agent and approved server before applying.'; return }
if ($Server -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]+$') { throw 'An approved server hostname is required.' }
$move=Join-Path $AgentDirectory 'klmover.exe'
$check=Join-Path $AgentDirectory 'klnagchk.exe'
foreach ($file in $move,$check) {
    $file=Assert-WksTrustedInput $file
    $signature=Get-AuthenticodeSignature -LiteralPath $file
    if ($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch 'Kaspersky') { throw 'Vendor utility signature is not verified.' }
}
if ($PSCmdlet.ShouldProcess($env:COMPUTERNAME,"Reassign vendor agent to $Server")) {
    & $move -address $Server
    if ($LASTEXITCODE -ne 0) { throw "Vendor reassignment failed ($LASTEXITCODE)." }
    & $check
    if ($LASTEXITCODE -ne 0) { throw "Vendor diagnostic failed ($LASTEXITCODE)." }
    Write-Host 'Vendor commands succeeded. Verify management-server enrollment independently; no automatic restart.'
}
