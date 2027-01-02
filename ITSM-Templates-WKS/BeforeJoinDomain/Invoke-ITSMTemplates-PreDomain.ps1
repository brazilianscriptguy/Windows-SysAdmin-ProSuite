#requires -Version 5.1
[CmdletBinding()]
param([switch]$Apply)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Assets\Scripts\Common\ITSM-Templates-WKS.psm1') -Force

$logging=$false
try {
    Assert-WksAdministrator
    Start-WksLog 'PreDomain'
    $logging=$true
    Assert-WksPhase Pre | Out-Null
    if (-not $Apply) { throw 'Explicit -Apply is required. Run pre-domain validation first.' }
    Assert-WksChangeContext Pre
    $Config=Get-WksProfile
    Invoke-WksChild 'BeforeJoinDomain\Test-ITSMTemplates-PreDomain.ps1'
    foreach ($reg in 'Domain-Ingress.reg','Local-Security-Baseline.reg','SMB-Remote-Administration.reg') {
        Invoke-WksRegistryFile ('Assets\ModifyReg\AllGeneralConfigs\'+$reg)
    }
    foreach ($step in @(
        'AllGeneralConfigs\Set-PreDomainFirewallBaseline.ps1',
        'AllGeneralConfigs\Invoke-NetworkConvergence.ps1',
        'Security\Set-PreDomainRemoteDesktopBaseline.ps1',
        'AllGeneralConfigs\Set-LegacyApplicationPermissions.ps1',
        'ComputerDescription\Set-PreDomainComputerDescription.ps1',
        'DefaultBackground\Set-InstitutionalDesktopBranding.ps1',
        'DefaultBackground\Set-InstitutionalUserImages.ps1',
        'DefaultBackground\Remove-LegacyDesktopSnapshot.ps1',
        'DefaultUser\Remove-LegacyDefaultUserStartLayout.ps1',
        'DefaultUser\Set-DefaultUserDesktop.ps1',
        'Networking\Set-ManagedHostsEntries.ps1',
        'Appearance\Set-AppearanceAssets.ps1',
        'Appearance\Register-UserAppearanceActiveSetup.ps1',
        'WSUS\Install-CorporateCARoot.ps1'
    )) { Invoke-WksChild ('Assets\Scripts\'+$step) }
    Invoke-WksChild 'Assets\Scripts\AllGeneralConfigs\Set-ProfileRegistryPolicies.ps1'
    if ($Config.WsusUrl) {
        Invoke-WksChild 'Assets\Scripts\WSUS\Initialize-WSUSClientIdentity.ps1'
        Invoke-WksChild 'Assets\Scripts\WSUS\Invoke-WSUSClientDetection.ps1'
    }
    # Legacy printer policy is reported, not deleted blindly.
    Invoke-WksChild 'Assets\Scripts\Security\Test-LegacySpoolerPublicFoldersOverrides.ps1'
    Write-Host 'FINAL STATUS: Applied. Run the convergence gate before reboot or domain join.'
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
} finally { if ($logging) { Stop-Transcript | Out-Null } }
