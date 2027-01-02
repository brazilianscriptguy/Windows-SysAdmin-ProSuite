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
    if (-not $Config.EnableDesktopPayload) { Write-Host '[SKIP] Default User desktop payload not enabled.'; exit 0 }
    $source=Join-Path (Get-WksRoot) 'Assets\ModifyReg\UserDesktopFolders'
    $target=Join-Path $env:SystemDrive 'Users\Default\Desktop'
    foreach ($file in Get-ChildItem -LiteralPath $source -File -Recurse | Where-Object { ($_.Extension -in '.url','.lnk') -or ($_.Extension -eq '.md' -and $_.Directory.Name -eq 'IT Service Desk') }) {
        $relative=$file.FullName.Substring($source.Length).TrimStart('\')
        $destination=Join-Path $target $relative
        if (Test-Path -LiteralPath $destination) {
            if ((Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash -ne (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash) { throw "Existing desktop payload conflict: $destination" }
        } else { Copy-WksFile $file.FullName $destination }
    }
    $shell=New-Object -ComObject WScript.Shell
    try {
        foreach ($entry in @($Config.DesktopPortals)) {
            $dir=Join-Path $target 'My Corporate Web Portals'
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
            $file=Join-Path $dir ($entry.Name+'.url')
            $content="[InternetShortcut]"+[Environment]::NewLine+"URL=$($entry.Target)"+[Environment]::NewLine
            if (-not (Test-Path -LiteralPath $file)) { [IO.File]::WriteAllText($file,$content,[Text.Encoding]::ASCII) }
            elseif ((Get-Content -LiteralPath $file -Raw) -ne $content) { throw "Existing shortcut conflict: $file" }
        }
        foreach ($group in 'DesktopApplications','DesktopShares') {
            $folder=if ($group -eq 'DesktopApplications') {'My Shortcuts'} else {'Corporate Files'}
            foreach ($entry in @($Config.$group)) {
                if ($group -eq 'DesktopApplications' -and -not (Test-Path -LiteralPath $entry.Target -PathType Leaf)) { Write-Warning "Application not installed; skipped: $($entry.Name)"; continue }
                $dir=Join-Path $target $folder
                New-Item -ItemType Directory -Path $dir -Force | Out-Null
                $file=Join-Path $dir ($entry.Name+'.lnk')
                $shortcut=$shell.CreateShortcut($file)
                if (Test-Path -LiteralPath $file) {
                    if ($shortcut.TargetPath -ine $entry.Target) { throw "Existing shortcut conflict: $file" }
                } else { $shortcut.TargetPath=$entry.Target; $shortcut.Save() }
            }
        }
    } finally { [void][Runtime.InteropServices.Marshal]::ReleaseComObject($shell) }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
