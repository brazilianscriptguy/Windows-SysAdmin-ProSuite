#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    # Runs in the interactive user's own context; never loads another user's registry hive.
    $wallpaper=Join-Path (Get-WksAppearanceRoot) 'wallpaperDefault.jpg'
    if (-not (Test-Path -LiteralPath $wallpaper -PathType Leaf)) { Write-Host '[SKIP] No staged wallpaper.'; exit 0 }
    Set-ItemProperty -LiteralPath 'HKCU:\Control Panel\Desktop' -Name Wallpaper -Value $wallpaper
    if (-not ('Wks.NativeMethods' -as [type])) {
        Add-Type -Namespace Wks -Name NativeMethods -MemberDefinition '[System.Runtime.InteropServices.DllImport("user32.dll", CharSet=System.Runtime.InteropServices.CharSet.Unicode, SetLastError=true)] public static extern bool SystemParametersInfo(int action,int param,string value,int flags);'
    }
    if (-not [Wks.NativeMethods]::SystemParametersInfo(20,0,$wallpaper,3)) { throw 'Wallpaper refresh failed.' }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
