#requires -Version 5.1
[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Assets\Scripts\Common\ITSM-Templates-WKS.psm1') -Force

$logging=$false
try {
    Assert-WksAdministrator
    Start-WksLog 'PostDomainValidation'
    $logging=$true
    Assert-WksPhase Post | Out-Null
    $Config=Get-WksProfile
    Invoke-WksChild 'Assets\Scripts\Validation\Test-ITSMTemplatesPackage.ps1'
    Assert-WksForest $Config.ExpectedForest
    if (-not (Test-ComputerSecureChannel -ErrorAction Stop)) { throw 'Domain secure channel is unhealthy.' }
    $domain=(Get-CimInstance Win32_ComputerSystem).Domain
    Resolve-DnsName -Type SRV "_ldap._tcp.dc._msdcs.$domain" -ErrorAction Stop | Format-Table
    & nltest.exe "/dsgetdc:$domain"
    if ($LASTEXITCODE -ne 0) { throw 'DC discovery failed.' }
    Get-DnsClientServerAddress | Format-Table
    & klist.exe
    if ($LASTEXITCODE -ne 0) { Write-Warning 'Kerberos ticket listing failed in the current execution context.' }
    & gpresult.exe /scope computer /r
    if ($LASTEXITCODE -ne 0) { throw 'Computer Group Policy evidence could not be collected.' }
    if ($Config.EnableCorporateCA) {
        if ((Get-FileHash -LiteralPath $Config.CertificatePath).Hash -ine $Config.CertificateSha256) { throw 'CA source hash mismatch.' }
        $cert=[Security.Cryptography.X509Certificates.X509Certificate2]::new($Config.CertificatePath)
        if (-not (Test-Path -LiteralPath ("Cert:\LocalMachine\Root\"+$cert.Thumbprint))) { throw 'Configured CA not found in LocalMachine Root.' }
    }
    if ($Config.WsusUrl) {
        $wu=Get-ItemProperty 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
        if ($wu.WUServer -ne $Config.WsusUrl -or $wu.WUStatusServer -ne $Config.WsusUrl) { throw 'Effective WSUS server does not match the approved profile; review domain policy.' }
    }
    Write-Host '[PASS] Domain membership, forest, secure channel, DNS and Group Policy evidence.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
} finally { if ($logging) { Stop-Transcript | Out-Null } }
