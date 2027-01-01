#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    Assert-WksAdministrator
    Initialize-WksState
    $Config = Get-WksProfile
    Assert-WksPhase Pre | Out-Null
    if (-not $Config.LegacyApplicationPath) { Write-Host '[SKIP] Legacy application ACL is not configured.'; exit 0 }
    $path=(Resolve-Path -LiteralPath $Config.LegacyApplicationPath).Path
    if ($path -eq [IO.Path]::GetPathRoot($path) -or $path -like "$env:SystemRoot*" -or $path -like "$env:ProgramFiles*" -or (Get-Item -LiteralPath $path).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Refusing to change ACL on a protected or redirected path.' }
    $sid=[Security.Principal.SecurityIdentifier]::new($Config.LegacyApplicationGroupSid)
    $acl=Get-Acl -LiteralPath $path
    $backup=Join-Path (Get-WksState) ('Backup\AppAcl-'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff')+'.sddl')
    New-Item -ItemType Directory -Path (Split-Path $backup -Parent) -Force | Out-Null
    $acl.Sddl | Set-Content -LiteralPath $backup
    $rule=[Security.AccessControl.FileSystemAccessRule]::new($sid,'Modify','ContainerInherit,ObjectInherit','None','Allow')
    $acl.SetAccessRule($rule)
    Set-Acl -LiteralPath $path -AclObject $acl
    Write-Host "Application ACL updated; previous SDDL: $backup"
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
