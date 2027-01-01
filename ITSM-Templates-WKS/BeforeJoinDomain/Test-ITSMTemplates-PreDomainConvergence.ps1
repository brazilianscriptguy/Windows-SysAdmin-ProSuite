#requires -Version 5.1
[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Assets\Scripts\Common\ITSM-Templates-WKS.psm1') -Force

$logging=$false
try {
    Assert-WksAdministrator
    Start-WksLog 'PreDomainConvergence'
    $logging=$true
    Assert-WksPhase Pre | Out-Null
    $Config=Get-WksProfile
    Invoke-WksChild 'Assets\Scripts\Validation\Test-ITSMTemplatesPackage.ps1'
    Invoke-WksChild 'Assets\Scripts\AllGeneralConfigs\Test-LocalFirewallState.ps1'
    function Assert-RegistryValue($Path,$Name,$Expected) {
        $value=(Get-ItemProperty -LiteralPath $Path -Name $Name).$Name
        if ($value -ne $Expected) { throw "Registry mismatch: $Path / $Name" }
    }
    Assert-RegistryValue 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' EnableLUA 1
    Assert-RegistryValue 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters' RestrictNullSessAccess 1
    Assert-RegistryValue 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters' srvcomment $Config.ComputerDescription
    if ($Config.EnableRdp) {
        $key='HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server'
        Assert-RegistryValue $key fDenyTSConnections 0
        Assert-RegistryValue (Join-Path $key 'WinStations\RDP-Tcp') UserAuthentication 1
        foreach ($name in 'RemoteDesktop-UserMode-In-TCP','RemoteDesktop-UserMode-In-UDP') {
            $rule=Get-NetFirewallRule -PolicyStore ActiveStore -Name $name
            if ($rule.Enabled -ne 'True' -or $rule.Action -ne 'Allow' -or $rule.Direction -ne 'Inbound') { throw "RDP rule mismatch: $name" }
            $addresses=@(($rule | Get-NetFirewallAddressFilter).RemoteAddress)
            if (@($addresses | Where-Object { $_ -in 'Any','0.0.0.0/0','::/0' }).Count) { throw 'RDP scope is unrestricted.' }
        }
    }
    if ($Config.EnableCorporateCA) {
        if ((Get-FileHash -LiteralPath $Config.CertificatePath).Hash -ine $Config.CertificateSha256) { throw 'CA file hash mismatch.' }
        $cert=[Security.Cryptography.X509Certificates.X509Certificate2]::new($Config.CertificatePath)
        if (-not (Test-Path -LiteralPath ("Cert:\LocalMachine\Root\"+$cert.Thumbprint))) { throw 'Expected CA is not trusted.' }
    }
    if ($Config.WsusUrl) {
        $wu='HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
        Assert-RegistryValue $wu WUServer $Config.WsusUrl
        Assert-RegistryValue $wu WUStatusServer $Config.WsusUrl
        Assert-RegistryValue (Join-Path $wu 'AU') UseWUServer 1
    }
    if ($Config.EnableBranding) {
        foreach ($name in 'wallpaperDefault.jpg','backgroundDefault.jpg','oemlogo.bmp','ITSM-Templates-WKS.theme','ITSM-Templates-WKS-LayoutModification.json','ITSM-Templates-WKS-LayoutModification.xml') {
            if (-not (Test-Path -LiteralPath (Join-Path (Get-WksAppearanceRoot) $name) -PathType Leaf)) { throw "Missing staged appearance asset: $name" }
        }
    }
    if ($Config.EnableManagedHosts) {
        $hosts=Get-Content -LiteralPath (Join-Path $env:SystemRoot 'System32\drivers\etc\hosts') -Raw
        if ($hosts -notmatch '(?m)^# BEGIN ITSM-Templates-WKS\r?$' -or $hosts -notmatch '(?m)^# END ITSM-Templates-WKS\r?$') { throw 'Managed hosts block missing.' }
    }
    if ($Config.EnableDesktopPayload) {
        $source=Join-Path (Get-WksRoot) 'Assets\ModifyReg\UserDesktopFolders'
        foreach ($file in Get-ChildItem -LiteralPath $source -File -Recurse | Where-Object { $_.Extension -in '.url','.lnk' }) {
            $destination=Join-Path (Join-Path $env:SystemDrive 'Users\Default\Desktop') ($file.FullName.Substring($source.Length).TrimStart('\'))
            if (-not (Test-Path -LiteralPath $destination) -or (Get-FileHash -LiteralPath $file.FullName).Hash -ne (Get-FileHash -LiteralPath $destination).Hash) { throw "Desktop payload mismatch: $destination" }
        }
    }
    $configured=(Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName').ComputerName
    if ($configured -cnotmatch ('^[A-Z0-9]{'+$Config.HostnameLength+'}$') -or $configured -match '^[0-9]+$') { throw 'Configured hostname does not meet policy.' }
    Write-Host "[PASS] Convergence gate. Active hostname=$env:COMPUTERNAME; configured hostname=$configured."
    if ($configured -ine $env:COMPUTERNAME) { Write-Warning 'A controlled reboot is required to activate the hostname.' }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
} finally { if ($logging) { Stop-Transcript | Out-Null } }
