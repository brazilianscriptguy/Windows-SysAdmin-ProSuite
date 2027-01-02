#requires -Version 5.1
$ErrorActionPreference='Stop'
$root=(Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$errors=@()
$scripts=Get-ChildItem -LiteralPath $root -Recurse -File | Where-Object { $_.Extension -in '.ps1','.psm1' }
foreach ($file in $scripts) {
    $tokens=$null; $parseErrors=$null
    $null=[System.Management.Automation.Language.Parser]::ParseFile($file.FullName,[ref]$tokens,[ref]$parseErrors)
    foreach ($parseError in $parseErrors) { $errors += "$($file.Name): $($parseError.Message)" }
}
if ($errors.Count) { throw ($errors -join "`n") }
& (Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe') -NoProfile -NonInteractive -File (Join-Path $root 'Assets\Scripts\Validation\Test-ITSMTemplatesPackage.ps1')
if ($LASTEXITCODE -ne 0) { throw 'Manifest validation failed.' }
Write-Host "Parsed $(@($scripts).Count) files and verified managed package integrity."
