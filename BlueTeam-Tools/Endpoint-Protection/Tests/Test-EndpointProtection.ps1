#requires -Version 5.1
<#
.SYNOPSIS
    Synthetic acceptance checks for endpoint readiness and action approval.
.DESCRIPTION
    Runs only read-only mock assessments and WhatIf action requests. No workstation
    lock, actual shutdown, or real endpoint cleanup is executed.
#>
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$tool = Join-Path (Split-Path -Parent $PSScriptRoot) 'endpoint-protection-PANIC-BUTTON.ps1'
$root = Join-Path $env:TEMP ('ep-test-' + [guid]::NewGuid().ToString('N'))
$env:EP_SYNTHETIC_PRODUCT_TYPE = '1'

function Assert-Condition {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) { throw $Message }
}

# Synthetic Windows 11 and posture providers for the disposable CI runner.
function Get-CimInstance {
    param([string]$ClassName)
    Assert-Condition ($ClassName -eq 'Win32_OperatingSystem') 'Unexpected CIM query'
    [pscustomobject]@{ ProductType = [int]$env:EP_SYNTHETIC_PRODUCT_TYPE; BuildNumber = '26100' }
}
function Confirm-SecureBootUEFI { $true }
function Get-Tpm { [pscustomobject]@{ TpmPresent = $true; TpmReady = $true } }
function Get-BitLockerVolume {
    param([string]$MountPoint)
    [pscustomobject]@{
        ProtectionStatus = 'On'; VolumeStatus = 'FullyEncrypted'
        KeyProtector = @([pscustomobject]@{
            KeyProtectorType = 'RecoveryPassword'
            RecoveryPassword = 'SYNTHETIC-SECRET-DO-NOT-EXPORT'
        })
    }
}
function Get-MpComputerStatus { throw 'Synthetic provider failure' }
function Get-NetFirewallProfile {
    [pscustomobject]@{ Enabled = $true }
    [pscustomobject]@{ Enabled = $true }
    [pscustomobject]@{ Enabled = $false }
}

$tokens = $null
$errors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($tool, [ref]$tokens, [ref]$errors)
Assert-Condition ($errors.Count -eq 0) 'PowerShell parser reported errors.'
Assert-Condition ($null -ne $ast.ParamBlock) 'Expected a script parameter block.'

try {
    $first = & $tool -ReportDirectory $root
    Assert-Condition ($first.RequestedAction -eq 'Assess') 'Default action must be assessment.'
    Assert-Condition ($first.ActionDisposition -eq 'NotPerformed') 'Assessment must not request hardware action.'
    Assert-Condition (Test-Path -LiteralPath $first.ReportPath -PathType Leaf) 'Missing assessment audit.'
    $audit = Get-Content -LiteralPath $first.ReportPath -Raw | ConvertFrom-Json
    Assert-Condition (@($audit.Findings).Count -eq 5) 'Expected five synthetic findings.'
    Assert-Condition (@($audit.Findings | Where-Object { $_.Status -eq 'UNKNOWN' }).Count -eq 1) 'Mocked probe failure must remain visible.'
    Assert-Condition (@($audit.Findings | Where-Object { $_.Status -eq 'WARN' }).Count -eq 1) 'Expected one firewall warning.'
    Assert-Condition (-not ((Get-Content -LiteralPath $first.ReportPath -Raw).Contains('SYNTHETIC-SECRET-DO-NOT-EXPORT'))) 'A secret leaked into the audit.'

    $second = & $tool -ReportDirectory $root
    Assert-Condition ($second.ReportPath -ne $first.ReportPath) 'Second assessment must not overwrite the first report.'
    Assert-Condition (Test-Path -LiteralPath $first.ReportPath -PathType Leaf) 'Original report disappeared.'

    foreach ($action in @('Assess', 'Lock', 'Shutdown')) {
        $dryPath = Join-Path $root ("dry-$action")
        $dry = & $tool -Action $action -ReportDirectory $dryPath -WhatIf
        Assert-Condition ($dry.ActionDisposition -eq 'ReportNotWritten') "WhatIf was not respected for $action."
        Assert-Condition (-not (Test-Path -LiteralPath $dryPath)) "WhatIf created files for $action."
    }

    $env:EP_SYNTHETIC_PRODUCT_TYPE = '3'
    $invalid = Join-Path $root 'unsupported'
    $rejected = $false
    try {
        & $tool -Action Shutdown -ReportDirectory $invalid -WhatIf | Out-Null
    }
    catch { $rejected = $true }
    Assert-Condition $rejected 'Unsupported platform must be rejected.'
    Assert-Condition (-not (Test-Path -LiteralPath $invalid)) 'Validation failure created audit output.'
    $env:EP_SYNTHETIC_PRODUCT_TYPE = '1'

    $invalidDirectory = Join-Path $root 'not-a-directory'
    [IO.File]::WriteAllText($invalidDirectory, 'synthetic fixture')
    $rejected = $false
    try { & $tool -ReportDirectory $invalidDirectory | Out-Null }
    catch { $rejected = $true }
    Assert-Condition $rejected 'Unwritable audit destination must be reported as failure.'
    Assert-Condition ((Get-Content -LiteralPath $invalidDirectory -Raw) -eq 'synthetic fixture') 'Fixture was modified.'

    Write-Output 'PASS: syntax, synthetic readiness, redaction, unique reports, three WhatIf modes, platform rejection, audit failure.'
}
finally {
    Remove-Item Env:EP_SYNTHETIC_PRODUCT_TYPE -ErrorAction SilentlyContinue
    # The only removal here is the uniquely named synthetic CI fixture directory.
    if (Test-Path -LiteralPath $root) {
        Remove-Item -LiteralPath $root -Recurse -Force -ErrorAction Stop
    }
}
