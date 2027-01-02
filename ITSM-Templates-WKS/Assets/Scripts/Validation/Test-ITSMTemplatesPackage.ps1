#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..\Common\ITSM-Templates-WKS.psm1') -Force
try {
    $root=Get-WksRoot
    $manifest=Get-Content -LiteralPath (Join-Path $root 'MANIFEST-SHA256.json') -Raw | ConvertFrom-Json
    $seen=@{}
    foreach ($entry in $manifest) {
        if ($entry.sha256 -notmatch '^[A-Fa-f0-9]{64}$' -or $entry.size -lt 0) { throw 'Invalid manifest entry.' }
        if ($entry.path -notmatch '^[A-Za-z0-9.][A-Za-z0-9 /_.-]+$' -or $entry.path -match '(^|/)\.\.(/|$)' -or $seen.ContainsKey($entry.path)) { throw 'Unsafe or duplicate manifest path.' }
        $seen[$entry.path]=$true
        $path=Join-Path $root $entry.path
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing package file: $($entry.path)" }
        if ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Redirected package file.' }
        if ((Get-Item -LiteralPath $path).Length -ne $entry.size -or (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ine $entry.sha256) { throw "Package integrity mismatch: $($entry.path)" }
        $zone=Get-Content -LiteralPath $path -Stream Zone.Identifier -ErrorAction SilentlyContinue
        if ($zone -match 'ZoneId=[34]') { throw "Review downloaded file and approve its provenance before use: $($entry.path)" }
    }
    foreach ($folder in Get-ChildItem -LiteralPath $root -Directory -Recurse -Force) { if ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Redirected package directory.' } }
    foreach ($file in Get-ChildItem -LiteralPath $root -File -Recurse -Force) {
        $relative=$file.FullName.Substring($root.Length).TrimStart('\').Replace('\','/')
        if ($relative -ne 'MANIFEST-SHA256.json' -and -not $seen.ContainsKey($relative)) { throw "Unlisted package file: $relative" }
    }
    $critical=@('ITSM-Templates-WKS.ps1','Config/Deployment.example.json','BeforeJoinDomain/Invoke-ITSMTemplates-PreDomain.ps1','BeforeJoinDomain/Test-ITSMTemplates-PreDomainConvergence.ps1','AfterJoinDomain/Invoke-ITSMTemplates-PostDomain.ps1')
    foreach ($path in $critical) { if (-not $seen.ContainsKey($path)) { throw "Critical file not present in manifest: $path" } }
    Write-Host "[PASS] $($seen.Count) managed files validated. All shipped files are integrity-checked; support tools remain outside automatic execution."
    exit 0
} catch {
    Write-Error $_ -ErrorAction Continue
    exit 10
}
