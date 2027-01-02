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
            $approved=@($Config.RdpRemoteAddresses | ForEach-Object { ([string]$_) -replace '/32$','' -replace '/128$','' } | Sort-Object -Unique)
            $effective=@($addresses | ForEach-Object { ([string]$_) -replace '/32$','' -replace '/128$','' } | Sort-Object -Unique)
            if (Compare-Object $approved $effective) { throw "RDP scope differs from approved addresses: $name" }
            if ([string]$rule.Profile -match 'Public|Any') { throw "RDP firewall rule permits unapproved profile: $name" }
        }
    }
    if ($Config.EnableCorporateCA) {
        if ((Get-FileHash -LiteralPath $Config.CertificatePath).Hash -ine $Config.CertificateSha256) { throw 'CA file hash mismatch.' }
        $cert=[Security.Cryptography.X509Certificates.X509Certificate2]::new($Config.CertificatePath)
        if (-not (Test-Path -LiteralPath ("Cert:\LocalMachine\Root\"+$cert.Thumbprint))) { throw 'Expected CA is not trusted.' }
    }
    Invoke-WksChild 'Assets\Scripts\AllGeneralConfigs\Set-ProfileRegistryPolicies.ps1' @('-AuditOnly')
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
        $pattern='(?ms)^# BEGIN ITSM-Templates-WKS\r?\n(.*?)^# END ITSM-Templates-WKS(?:\r?\n|$)'
        $blocks=[regex]::Matches($hosts,$pattern)
        if ($blocks.Count -ne 1) { throw 'Managed hosts block missing or duplicated.' }
        $actual=($blocks[0].Groups[1].Value -replace '\r\n',"`n").Trim()
        $expected=(@(Get-WksHostsLines $Config.HostsSource) -join "`n").Trim()
        if ($actual -cne $expected) { throw 'Managed hosts differs from the approved payload.' }
    }
    if ($Config.EnableDesktopPayload) {
        $source=Join-Path (Get-WksRoot) 'Assets\ModifyReg\UserDesktopFolders'
        foreach ($file in Get-ChildItem -LiteralPath $source -File -Recurse | Where-Object { ($_.Extension -in '.url','.lnk') -or ($_.Extension -eq '.md' -and $_.Directory.Name -eq 'IT Service Desk') }) {
            $destination=Join-Path (Join-Path $env:SystemDrive 'Users\Default\Desktop') ($file.FullName.Substring($source.Length).TrimStart('\'))
            if (-not (Test-Path -LiteralPath $destination) -or (Get-FileHash -LiteralPath $file.FullName).Hash -ne (Get-FileHash -LiteralPath $destination).Hash) { throw "Desktop payload mismatch: $destination" }
        }
    }
    if ($Config.EnableDesktopPayload) {
        $desktop=Join-Path $env:SystemDrive 'Users\Default\Desktop'
        foreach ($entry in @($Config.DesktopPortals)) {
            $file=Join-Path $desktop ('My Corporate Web Portals\'+$entry.Name+'.url')
            if (-not (Test-Path -LiteralPath $file -PathType Leaf) -or -not ((Get-Content -LiteralPath $file) -contains ('URL='+$entry.Target))) { throw "Portal shortcut mismatch: $file" }
        }
        $shell=New-Object -ComObject WScript.Shell
        try {
            foreach ($group in 'DesktopApplications','DesktopShares') {
                $folder=if ($group -eq 'DesktopApplications') {'My Shortcuts'} else {'Corporate Files'}
                foreach ($entry in @($Config.$group)) {
                    if ($group -eq 'DesktopApplications' -and -not (Test-Path -LiteralPath $entry.Target -PathType Leaf)) { continue }
                    $file=Join-Path $desktop ($folder+'\'+$entry.Name+'.lnk')
                    if (-not (Test-Path -LiteralPath $file -PathType Leaf) -or $shell.CreateShortcut($file).TargetPath -ine $entry.Target) { throw "Shortcut mismatch: $file" }
                }
            }
        } finally { [void][Runtime.InteropServices.Marshal]::ReleaseComObject($shell) }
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
