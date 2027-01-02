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
    if (-not $Config.EnableManagedHosts) { Write-Host '[SKIP] Hosts file preserved.'; exit 0 }
    $begin='# BEGIN ITSM-Templates-WKS'
    $end='# END ITSM-Templates-WKS'
    $entries=@{}
    $lines=@(Get-WksHostsLines $Config.HostsSource)
    foreach ($line in $lines) {
        $tokens=@($line -split '\s+')
        $ip=$null
        if ($tokens.Count -lt 2 -or -not [Net.IPAddress]::TryParse($tokens[0],[ref]$ip)) { throw "Invalid hosts entry: $line" }
        foreach ($hostName in $tokens[1..($tokens.Count-1)]) {
            if ($hostName -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]*$') { throw "Invalid hostname: $hostName" }
            if ($entries.ContainsKey($hostName) -and $entries[$hostName] -ne $ip.ToString()) { throw "Conflicting managed hostname: $hostName" }
            $entries[$hostName]=$ip.ToString()
        }
    }
    $target=Join-Path $env:SystemRoot 'System32\drivers\etc\hosts'
    $original=[IO.File]::ReadAllText($target)
    $pattern='(?ms)^'+[regex]::Escape($begin)+'\r?\n.*?^'+[regex]::Escape($end)+'(?:\r?\n|$)'
    if ([regex]::Matches($original,$pattern).Count -gt 1) { throw 'Duplicate managed hosts blocks.' }
    $base=[regex]::Replace($original,$pattern,'')
    if ($base.Contains($begin) -or $base.Contains($end)) { throw 'Malformed existing managed block; refusing to modify hosts.' }
    foreach ($line in ($base -split '\r?\n')) {
        $tokens=@((($line -split '#',2)[0].Trim()) -split '\s+')
        if ($tokens.Count -gt 1) { foreach ($name in $tokens[1..($tokens.Count-1)]) { if ($entries.ContainsKey($name)) { throw "Managed hostname already exists outside the managed block: $name" } } }
    }
    $new=$base.TrimEnd()+"`r`n"+$begin+"`r`n"+($lines -join "`r`n")+"`r`n"+$end+"`r`n"
    if ($new -ceq $original) { exit 0 }
    $backup=Join-Path (Get-WksState) ('Backup\hosts-'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff')+'.bak')
    Copy-WksFile $target $backup
    $temp=$target+'.itsm-'+[guid]::NewGuid().ToString('N')
    try {
        [IO.File]::WriteAllText($temp,$new,[Text.UTF8Encoding]::new($false))
        if ([IO.File]::ReadAllText($target) -cne $original) { throw 'Hosts changed during preparation; retry after review.' }
        [IO.File]::Replace($temp,$target,$null)
        if ([IO.File]::ReadAllText($target) -cne $new) { throw "Hosts verification failed; backup: $backup" }
    } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
