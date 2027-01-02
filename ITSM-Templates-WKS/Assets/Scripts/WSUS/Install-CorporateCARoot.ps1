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
    if (-not $Config.EnableCorporateCA) { Write-Host '[SKIP] Corporate CA installation not enabled.'; exit 0 }
    $path=$Config.CertificatePath
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ine $Config.CertificateSha256) { throw 'Corporate certificate SHA-256 mismatch.' }
    $cert=[Security.Cryptography.X509Certificates.X509Certificate2]::new($path)
    $constraints=@($cert.Extensions | Where-Object { $_.Oid.Value -eq '2.5.29.19' })
    if ($cert.HasPrivateKey -or $cert.Subject -ne $cert.Issuer -or $constraints.Count -ne 1 -or -not ([Security.Cryptography.X509Certificates.X509BasicConstraintsExtension]$constraints[0]).CertificateAuthority -or $cert.NotBefore -gt (Get-Date) -or $cert.NotAfter -lt (Get-Date)) { throw 'Expected a valid, public, self-issued CA certificate.' }
    if (-not (Test-Path -LiteralPath ("Cert:\LocalMachine\Root\"+$cert.Thumbprint))) {
        Import-Certificate -FilePath $path -CertStoreLocation Cert:\LocalMachine\Root | Out-Null
    }
    if (-not (Test-Path -LiteralPath ("Cert:\LocalMachine\Root\"+$cert.Thumbprint))) { throw 'CA import verification failed.' }
    Write-Host "CA certificate verified: $($cert.Thumbprint)"
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
