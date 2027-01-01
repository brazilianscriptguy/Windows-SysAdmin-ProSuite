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
    $Config=Get-WksProfile
    if (-not $Apply) { throw 'Explicit -Apply is required. Run pre-domain validation first.' }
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
    if ($Config.Homepage) {
        foreach ($browser in 'Microsoft\Edge','Google\Chrome') {
            $key='HKLM:\SOFTWARE\Policies\'+$browser
            Write-WksRegistry $key HomepageLocation $Config.Homepage String
            Write-WksRegistry $key HomepageIsNewTabPage 0
            Write-WksRegistry $key ShowHomeButton 1
        }
    }
    if ($Config.WsusUrl) {
        $wu='HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
        Write-WksRegistry $wu WUServer $Config.WsusUrl String
        Write-WksRegistry $wu WUStatusServer $Config.WsusUrl String
        Write-WksRegistry (Join-Path $wu 'AU') UseWUServer 1
        if ($Config.WsusTargetGroup) {
            Write-WksRegistry $wu TargetGroupEnabled 1
            Write-WksRegistry $wu TargetGroup $Config.WsusTargetGroup String
        }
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
