#requires -Version 5.1
[CmdletBinding()]
param([switch]$AuditOnly)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    if ($AuditOnly) { Assert-WksAdministrator } else { Assert-WksChangeContext Pre }
    Assert-WksPhase Pre | Out-Null
    Initialize-WksState
    $config=Get-WksProfile
    $wu='HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
    $au=Join-Path $wu 'AU'
    $lan='HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'
    $owner='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
    $oem='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation'
    $policies=@()
    if ($config.Homepage) {
        foreach ($key in 'HKLM:\SOFTWARE\Policies\Microsoft\Edge','HKLM:\SOFTWARE\Policies\Google\Chrome') {
            $policies+=@(@{Path=$key;Name='HomepageLocation';Value=$config.Homepage;Type='String'},@{Path=$key;Name='HomepageIsNewTabPage';Value=0;Type='DWord'},@{Path=$key;Name='ShowHomeButton';Value=1;Type='DWord'})
        }
    }
    if ($config.EnableBranding) {
        $policies+=@(@{Path=$owner;Name='RegisteredOwner';Value=$config.RegisteredOwner;Type='String'},@{Path=$owner;Name='RegisteredOrganization';Value=$config.Organization;Type='String'},@{Path=$oem;Name='Manufacturer';Value=$config.ComputerDescription;Type='String'})
        $policies+=@{Path=$oem;Name='Logo';Value=(Join-Path (Get-WksAppearanceRoot) 'oemlogo.bmp');Type='String'}
        if ($config.SupportUrl) { $policies+=@{Path=$oem;Name='SupportURL';Value=$config.SupportUrl;Type='String'} }
    }
    if ($config.EnableLockScreenPolicy) {
        $path=Join-Path (Get-WksAppearanceRoot) 'backgroundDefault.jpg'
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'Lock screen image missing.' }
        $policies+=@{Path='HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization';Name='LockScreenImage';Value=$path;Type='String'}
    }
    if ($config.WsusUrl) {
        $policies+=@(@{Path=$wu;Name='WUServer';Value=$config.WsusUrl;Type='String'},@{Path=$wu;Name='WUStatusServer';Value=$config.WsusUrl;Type='String'},@{Path=$au;Name='UseWUServer';Value=1;Type='DWord'})
        if ($config.WsusTargetGroup) { $policies+=@(@{Path=$wu;Name='TargetGroupEnabled';Value=1;Type='DWord'},@{Path=$wu;Name='TargetGroup';Value=$config.WsusTargetGroup;Type='String'}) }
        if ($config.ApplyWsusSchedule) {
            $policies+=@(@{Path=$au;Name='AUOptions';Value=4;Type='DWord'},@{Path=$au;Name='ScheduledInstallTime';Value=$config.WsusScheduledInstallTime;Type='DWord'},@{Path=$au;Name='DetectionFrequencyEnabled';Value=1;Type='DWord'},@{Path=$au;Name='DetectionFrequency';Value=$config.WsusDetectionFrequencyHours;Type='DWord'})
        }
    }
    foreach ($item in $policies) {
        if ($AuditOnly) {
            $actual=Get-ItemPropertyValue -LiteralPath $item.Path -Name $item.Name -ErrorAction Stop
            if ($actual -ne $item.Value) { throw "Policy mismatch: $($item.Path) / $($item.Name)" }
        } else { Write-WksRegistry $item.Path $item.Name $item.Value $item.Type }
    }
    if ($config.RestoreNativeAdminShares) {
        foreach ($n in 'AutoShareWks','AutoShareServer') {
            $value=Get-ItemProperty -LiteralPath $lan -Name $n -ErrorAction SilentlyContinue
            if ($null -ne $value) {
                if ($AuditOnly) { throw "Native share override remains: $n" }
                $backup=Join-Path (Get-WksState) ('Backup\AdminShares-'+$n+'-'+(Get-Date -Format 'yyyyMMddHHmmssfff')+'.clixml')
                New-Item -ItemType Directory -Path (Split-Path $backup -Parent) -Force | Out-Null
                $value | Export-Clixml -LiteralPath $backup
                Remove-ItemProperty -LiteralPath $lan -Name $n -ErrorAction Stop
            }
        }
    }
    Write-Host '[PASS] Profile registry policy evaluation complete.'
    exit 0
} catch { Write-Error $_ -ErrorAction Continue; exit 10 }
