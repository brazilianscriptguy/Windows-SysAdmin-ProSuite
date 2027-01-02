# Shared deployment contracts for Windows PowerShell 5.1.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
function Get-WksRoot {
    (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..\..\..')).Path
}
function Get-WksState {
    Join-Path $env:ProgramData 'BrazilianScriptGuy-ITSM-Templates-WKS'
}
function Get-WksAppearanceRoot {
    Join-Path $env:ProgramFiles 'BrazilianScriptGuy\ITSM-Templates-WKS\Themes'
}
function Initialize-WksState {
    $path=Get-WksState
    $system=[Security.Principal.SecurityIdentifier]::new('S-1-5-18')
    $admins=[Security.Principal.SecurityIdentifier]::new('S-1-5-32-544')
    if (-not (Test-Path -LiteralPath $path)) {
        $security=[Security.AccessControl.DirectorySecurity]::new()
        $security.SetOwner($admins)
        $security.SetAccessRuleProtection($true,$false)
        foreach ($sid in @($system,$admins)) {
            $rights='FullControl'
            $security.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new($sid,$rights,'ContainerInherit,ObjectInherit','None','Allow'))
        }
        [IO.Directory]::CreateDirectory($path,$security) | Out-Null
    }
    $item=Get-Item -LiteralPath $path -Force
    if (-not $item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'State directory is not a trusted regular directory.' }
    $acl=Get-Acl -LiteralPath $path
    if ($acl.GetOwner([Security.Principal.SecurityIdentifier]).Value -notin @($system.Value,$admins.Value)) { throw 'State directory owner is not SYSTEM or Administrators.' }
    foreach ($rule in $acl.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier])) {
        if ($rule.AccessControlType -eq 'Allow' -and $rule.IdentityReference.Value -notin @($system.Value,$admins.Value) -and ($rule.FileSystemRights -band ([Security.AccessControl.FileSystemRights]::Write -bor [Security.AccessControl.FileSystemRights]::Delete -bor [Security.AccessControl.FileSystemRights]::ChangePermissions -bor [Security.AccessControl.FileSystemRights]::TakeOwnership))) { throw 'State directory permits non-administrator writes; remediate ACL before use.' }
    }
}
function Assert-WksTrustedInput {
    param([Parameter(Mandatory)][string]$Path)
    if ($Path -notmatch '^[A-Za-z]:\\') { throw 'Input must be an absolute local file.' }
    $file=Get-Item -LiteralPath $Path -Force
    if ($file.PSIsContainer) { throw 'Expected a regular input file.' }
    $allowed=@('S-1-5-18','S-1-5-32-544','S-1-5-80-956008885-3418522649-1831038044-1853292631-2271478464')
    $writeRights=[Security.AccessControl.FileSystemRights]::Write -bor [Security.AccessControl.FileSystemRights]::Delete -bor [Security.AccessControl.FileSystemRights]::ChangePermissions -bor [Security.AccessControl.FileSystemRights]::TakeOwnership
    $ancestorRights=[Security.AccessControl.FileSystemRights]::DeleteSubdirectoriesAndFiles -bor [Security.AccessControl.FileSystemRights]::Delete -bor [Security.AccessControl.FileSystemRights]::ChangePermissions -bor [Security.AccessControl.FileSystemRights]::TakeOwnership
    $item=$file; $depth=0
    while ($null -ne $item) {
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Redirected input path: $($item.FullName)" }
        $acl=Get-Acl -LiteralPath $item.FullName
        if ($depth -lt 2 -and $acl.GetOwner([Security.Principal.SecurityIdentifier]).Value -notin $allowed) { throw "Input and immediate parent must be administrator-owned: $($item.FullName)" }
        $rights=if ($depth -lt 2) {$writeRights} else {$ancestorRights}
        foreach ($rule in $acl.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier])) {
            if ($rule.AccessControlType -eq 'Allow' -and $rule.IdentityReference.Value -notin $allowed -and -not ($rule.PropagationFlags -band [Security.AccessControl.PropagationFlags]::InheritOnly) -and ($rule.FileSystemRights -band $rights)) { throw "Input path allows unapproved writes or removal: $($item.FullName)" }
        }
        $item=if ($item.PSIsContainer) {$item.Parent} else {$item.Directory}
        $depth++
    }
    return $file.FullName
}
function Initialize-WksRunProfile {
    Assert-WksAdministrator
    if (-not $env:ITSM_WKS_PROFILE) { throw 'Changes require an approved external profile; bundled example is audit-only.' }
    $source=Assert-WksTrustedInput $env:ITSM_WKS_PROFILE
    $before=(Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
    if ($env:ITSM_WKS_PROFILE_SHA256) {
        if ($before -ine $env:ITSM_WKS_PROFILE_SHA256) { throw 'Approved profile changed during this run.' }
        $null=Get-WksProfile
        return
    }
    $null=Get-WksProfile
    Initialize-WksState
    $folder=Join-Path (Get-WksState) 'State'
    if (Test-Path -LiteralPath $folder) { if ((Get-Item -LiteralPath $folder -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Redirected profile state folder.' } } else { New-Item -ItemType Directory -Path $folder -Force | Out-Null }
    $snapshot=Join-Path $folder ('Profile-'+[guid]::NewGuid().ToString('N')+'.json')
    Copy-WksFile $source $snapshot
    $admins=[Security.Principal.SecurityIdentifier]::new('S-1-5-32-544')
    foreach ($target in $folder,$snapshot) { $acl=Get-Acl -LiteralPath $target; $acl.SetOwner($admins); Set-Acl -LiteralPath $target -AclObject $acl }
    # Inherited ACL must be admin-only; verify before proceeding.
    $snapshot=Assert-WksTrustedInput $snapshot
    if ((Get-FileHash -LiteralPath $snapshot -Algorithm SHA256).Hash -ine $before) { throw 'Profile changed while preparing the run.' }
    $env:ITSM_WKS_PROFILE=$snapshot
    $env:ITSM_WKS_PROFILE_SHA256=$before
    $null=Get-WksProfile
}
function Assert-WksChangeContext {
    param([ValidateSet('Pre','Post')][string]$Phase)
    Assert-WksAdministrator
    Assert-WksPhase $Phase | Out-Null
    Invoke-WksChild 'Assets\Scripts\Validation\Test-ITSMTemplatesPackage.ps1'
    Initialize-WksRunProfile
}
function Get-WksHostsLines {
    param([Parameter(Mandatory)][string]$Path)
    $lines=@(Get-Content -LiteralPath $Path | ForEach-Object { ($_ -split '#',2)[0].Trim() } | Where-Object { $_ })
    $entries=@{}
    foreach ($line in $lines) {
        $tokens=@($line -split '\s+'); $ip=$null
        if ($tokens.Count -lt 2 -or -not [Net.IPAddress]::TryParse($tokens[0],[ref]$ip)) { throw 'Invalid managed hosts entry.' }
        foreach ($name in $tokens[1..($tokens.Count-1)]) {
            if ($name -notmatch '^[A-Za-z0-9](?:[A-Za-z0-9.-]*[A-Za-z0-9])?$' -or $name -ieq 'localhost' -or $entries.ContainsKey($name)) { throw "Invalid or duplicate managed hostname: $name" }
            $entries[$name]=$ip.ToString()
        }
    }
    return $lines
}
function Get-WksProfile {
    param([string]$Path = $env:ITSM_WKS_PROFILE)
    if (-not $Path) { $Path = Join-Path (Get-WksRoot) 'Config\Deployment.example.json' }
    if ($env:ITSM_WKS_PROFILE) {
        $Path=Assert-WksTrustedInput $Path
        if ($env:ITSM_WKS_PROFILE_SHA256 -and (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ine $env:ITSM_WKS_PROFILE_SHA256) { throw 'Approved profile hash changed.' }
    }
    $p = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
    $defaults = Get-Content -LiteralPath (Join-Path (Get-WksRoot) 'Config\Deployment.example.json') -Raw | ConvertFrom-Json
    foreach ($property in $defaults.PSObject.Properties) {
        if (-not $p.PSObject.Properties[$property.Name]) { throw "Missing profile field: $($property.Name)" }
        if ($property.Value -is [bool] -and $p.($property.Name) -isnot [bool]) { throw "Expected Boolean: $($property.Name)" }
        if ($property.Value -is [string] -and $p.($property.Name) -isnot [string]) { throw "Expected string: $($property.Name)" }
    }
    foreach ($property in $p.PSObject.Properties) { if (-not $defaults.PSObject.Properties[$property.Name]) { throw "Unknown profile field: $($property.Name)" } }
    foreach ($field in 'SchemaVersion','HostnameLength','WsusScheduledInstallTime','WsusDetectionFrequencyHours') { if ($p.$field -isnot [int] -and $p.$field -isnot [long]) { throw "Expected integer: $field" } }
    foreach ($field in 'RdpRemoteAddresses','DesktopPortals','DesktopApplications','DesktopShares') { if ($p.$field -isnot [array]) { throw "Expected array: $field" } }
    if ($p.SchemaVersion -ne 1 -or $p.HostnameLength -lt 1 -or $p.HostnameLength -gt 15) { throw 'Unsupported profile schema or hostname length.' }
    if ($p.ExpectedForest -notmatch '^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$') { throw 'ExpectedForest must be a DNS domain name.' }
    foreach ($name in 'Homepage','WsusUrl','SupportUrl') {
        if ($p.$name) {
            $uri = $null
            if (-not [uri]::TryCreate($p.$name,[UriKind]::Absolute,[ref]$uri) -or $uri.Scheme -ne 'https' -or $uri.UserInfo) { throw "$name must be an HTTPS URL without credentials." }
        }
    }
    if ($p.EnableRdp -and (@($p.RdpRemoteAddresses).Count -eq 0 -or @($p.RdpRemoteAddresses | Where-Object { $_ -match '^(Any|\*|0\.0\.0\.0/0|::/0)$' }).Count)) { throw 'RDP requires explicit management addresses.' }
    if ($p.EnableRdp) {
        foreach ($address in @($p.RdpRemoteAddresses)) {
            $parts=@(([string]$address) -split '/',2)
            $ip=$null
            if (-not [Net.IPAddress]::TryParse($parts[0],[ref]$ip)) { throw "RDP address must be an IP or CIDR: $address" }
            if ($parts.Count -eq 2) {
                $prefix=0
                $max=if ($ip.AddressFamily -eq 'InterNetwork') { 32 } else { 128 }
                if (-not [int]::TryParse($parts[1],[ref]$prefix) -or $prefix -lt 1 -or $prefix -gt $max) { throw "Invalid RDP prefix: $address" }
            }
        }
    }
    if ($p.EnableCorporateCA -and ($p.CertificateSha256 -notmatch '^[A-Fa-f0-9]{64}$' -or -not (Test-Path -LiteralPath $p.CertificatePath -PathType Leaf))) { throw 'CA import requires an existing certificate and independently verified SHA-256.' }
    if ($p.EnableCorporateCA) {
        $certPath=Assert-WksTrustedInput $p.CertificatePath
        if ((Get-FileHash -LiteralPath $certPath -Algorithm SHA256).Hash -ine $p.CertificateSha256) { throw 'CA source hash mismatch.' }
    }
    if ($p.EnableManagedHosts) {
        if ($p.HostsSourceSha256 -notmatch '^[A-Fa-f0-9]{64}$') { throw 'Managed hosts requires an approved SHA-256.' }
        $hostsPath=Assert-WksTrustedInput $p.HostsSource
        if ((Get-FileHash -LiteralPath $hostsPath -Algorithm SHA256).Hash -ine $p.HostsSourceSha256) { throw 'Managed hosts source hash mismatch.' }
        $null=Get-WksHostsLines $hostsPath
    }
    if ($p.WsusTargetGroup -and -not $p.WsusUrl) { throw 'WSUS target group requires a configured endpoint.' }
    if ($p.InitializeWsusIdentity -and -not $p.WsusUrl) { throw 'WSUS identity initialization requires a configured WSUS endpoint.' }
    if ($p.RunWsusDetection -and -not $p.WsusUrl) { throw 'WSUS detection requires a configured WSUS endpoint.' }
    if ($p.LegacyApplicationPath -and ($p.LegacyApplicationGroupSid -notmatch '^S-1-5-21-(\d+-){3}\d+$' -or -not [IO.Path]::IsPathRooted($p.LegacyApplicationPath))) { throw 'Application ACL requires an absolute path and explicit AD group SID.' }
    if ($p.EnableLockScreenPolicy -and -not $p.EnableBranding) { throw 'Lock screen requires branding assets.' }
    if ($p.ApplyWsusSchedule -and (-not $p.WsusUrl -or $p.WsusScheduledInstallTime -notin (0..23) -or $p.WsusDetectionFrequencyHours -notin (1..22))) { throw 'Invalid WSUS schedule or missing endpoint.' }
    foreach ($collection in 'DesktopPortals','DesktopApplications','DesktopShares') {
        foreach ($entry in @($p.$collection)) {
            if ($null -eq $entry -or $entry.Name -notmatch '^[A-Za-z0-9][A-Za-z0-9 ._-]{0,79}$' -or $entry.Name -match '[. ]$') { throw "Invalid shortcut name in $collection." }
            if ($collection -eq 'DesktopPortals') {
                $uri=$null
                if (-not [uri]::TryCreate($entry.Target,[UriKind]::Absolute,[ref]$uri) -or $uri.Scheme -ne 'https' -or $uri.UserInfo -or $entry.Target -match '[\r\n]') { throw 'Portal must be HTTPS without credentials.' }
            } elseif ($collection -eq 'DesktopShares') {
                if ($entry.Target -notmatch '^\\\\[^\\]+\\[^\\]+') { throw 'Share must be an authorized UNC path.' }
            } elseif ($entry.Target -notmatch '^[A-Za-z]:\\' -or [IO.Path]::GetExtension($entry.Target) -ine '.exe') { throw 'Application must be an absolute EXE path.' }
        }
    }
    return $p
}
function Assert-WksAdministrator {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    if (-not ([Security.Principal.WindowsPrincipal]::new($id)).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { throw 'Run from an elevated Windows PowerShell session.' }
}
function Assert-WksPhase {
    param([ValidateSet('Pre','Post')][string]$Phase)
    $computer = Get-CimInstance Win32_ComputerSystem
    if (($Phase -eq 'Pre' -and $computer.PartOfDomain) -or ($Phase -eq 'Post' -and -not $computer.PartOfDomain)) { throw "Workstation is not eligible for the $Phase-domain phase." }
    if ((Get-CimInstance Win32_OperatingSystem).ProductType -ne 1) { throw 'Only Windows client workstations are supported.' }
    return $computer
}
function Write-WksRegistry {
    param([string]$Path,[string]$Name,[object]$Value,[string]$Type='DWord')
    if (-not (Test-Path -LiteralPath $Path)) { New-Item -Path $Path -Force | Out-Null }
    New-ItemProperty -LiteralPath $Path -Name $Name -Value $Value -PropertyType $Type -Force | Out-Null
}
function New-WksBrandImage {
    param([string]$Path,[ValidateSet('Wallpaper','Logo','Account')][string]$Kind,[int]$Size=192)
    Add-Type -AssemblyName System.Drawing
    $width=if ($Kind -eq 'Wallpaper') {1920} else {$Size}
    $height=if ($Kind -eq 'Wallpaper') {1080} else {$Size}
    $parent=Split-Path -Parent $Path
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
    $image=[Drawing.Bitmap]::new($width,$height)
    $graphics=[Drawing.Graphics]::FromImage($image)
    $brush=[Drawing.SolidBrush]::new([Drawing.Color]::FromArgb(125,211,252))
    $font=$null
    try {
        $graphics.Clear([Drawing.Color]::FromArgb(16,27,43))
        if ($Kind -eq 'Wallpaper') {
            $font=[Drawing.Font]::new('Segoe UI',36,[Drawing.FontStyle]::Bold)
            $graphics.DrawString('BrazilianScriptGuy | ITSM-Templates-WKS',$font,$brush,80,920)
            $format=[Drawing.Imaging.ImageFormat]::Jpeg
        } elseif ($Kind -eq 'Logo') {
            $font=[Drawing.Font]::new('Segoe UI',26,[Drawing.FontStyle]::Bold)
            $graphics.DrawString('BSG',$font,$brush,15,45)
            $format=[Drawing.Imaging.ImageFormat]::Bmp
        } else {
            $graphics.FillEllipse($brush,[single]($Size*0.34),[single]($Size*0.16),[single]($Size*0.32),[single]($Size*0.32))
            $graphics.FillEllipse($brush,[single]($Size*0.15),[single]($Size*0.53),[single]($Size*0.70),[single]($Size*0.57))
            $format=[Drawing.Imaging.ImageFormat]::Png
        }
        $temporary=Join-Path $parent ([guid]::NewGuid().ToString('N')+'.tmp')
        try {
            $image.Save($temporary,$format)
            Copy-WksFile $temporary $Path
        } finally { if (Test-Path -LiteralPath $temporary) { Remove-Item -LiteralPath $temporary -Force } }
    } finally {
        if ($null -ne $font) { $font.Dispose() }
        $brush.Dispose(); $graphics.Dispose(); $image.Dispose()
    }
}
function Copy-WksFile {
    param([string]$Source,[string]$Destination)
    if (-not (Test-Path -LiteralPath $Source -PathType Leaf)) { throw "Missing source: $Source" }
    $parent = Split-Path -Parent $Destination
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
    if ((Test-Path -LiteralPath $Destination -PathType Leaf) -and (Get-FileHash -LiteralPath $Source).Hash -eq (Get-FileHash -LiteralPath $Destination).Hash) { return }
    Copy-Item -LiteralPath $Source -Destination $Destination -Force
    if ((Get-FileHash -LiteralPath $Source).Hash -ne (Get-FileHash -LiteralPath $Destination).Hash) { throw "Copy verification failed: $Destination" }
}
function Invoke-WksChild {
    param([string]$RelativePath,[string[]]$Arguments=@())
    $path = Join-Path (Get-WksRoot) $RelativePath
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing component: $RelativePath" }
    & (Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe') -NoLogo -NoProfile -NonInteractive -File $path @Arguments
    $code = $LASTEXITCODE
    if ($code -ne 0) { throw "Component failed ($code): $RelativePath" }
}
function Invoke-WksRegistryFile {
    param([string]$RelativePath)
    & reg.exe import (Join-Path (Get-WksRoot) $RelativePath)
    if ($LASTEXITCODE -ne 0) { throw "Registry import failed: $RelativePath" }
}
function Start-WksLog {
    param([string]$Phase)
    Initialize-WksState
    $dir=Join-Path (Get-WksState) 'Logs'
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    $path=Join-Path $dir ("ITSM-$Phase-"+(Get-Date -Format 'yyyyMMdd-HHmmss-fff')+'.log')
    Start-Transcript -LiteralPath $path -ErrorAction Stop | Out-Null
    Write-Host "Log: $path"
}
function Assert-WksForest {
    param([string]$ExpectedForest)
    $actual=[string]([System.DirectoryServices.ActiveDirectory.Domain]::GetComputerDomain().Forest.Name)
    if ($actual -ine $ExpectedForest) { throw "Unexpected forest: $actual (expected $ExpectedForest)." }
}
Export-ModuleMember -Function *-Wks*
