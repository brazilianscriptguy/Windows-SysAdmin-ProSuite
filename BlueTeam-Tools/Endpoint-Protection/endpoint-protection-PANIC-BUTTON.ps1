#requires -Version 5.1
<#
.SYNOPSIS
    Local Windows 11 notebook anti-theft readiness and emergency response.
.DESCRIPTION
    Assess security posture or explicitly request a local workstation lock or
    graceful shutdown. Assessment is the default; no browser data, registry,
    files, logs, encryption settings, or network configuration are cleared or changed.
    Action requests are recorded before execution. Failed validation, declined
    confirmation, or failed audit output never triggers a fallback shutdown.
    This tool is not a remote wipe, tracking service, or guarantee against theft.
.PARAMETER Action
    Assess (default), Lock, or Shutdown. Lock and Shutdown must be explicitly selected.
.PARAMETER ReportDirectory
    Local directory for a unique JSON audit record. Defaults to the current user's
    LocalAppData Protection Reports directory. No existing report is overwritten.
.EXAMPLE
    .\endpoint-protection-PANIC-BUTTON.ps1 -WhatIf
.EXAMPLE
    .\endpoint-protection-PANIC-BUTTON.ps1 -Action Lock -WhatIf
.NOTES
    Author: Luiz Hamilton Silva (@brazilianscriptguy)
    Version: 4.4.0-REVIEW-CANDIDATE
    Target: Windows 11, Windows PowerShell 5.1
#>
[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [ValidateSet('Assess', 'Lock', 'Shutdown')]
    [string]$Action = 'Assess',

    [ValidateNotNullOrEmpty()]
    [string]$ReportDirectory = (Join-Path $env:LOCALAPPDATA 'Protection\Reports')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$version = '4.4.0-REVIEW-CANDIDATE'

function Get-ReadinessFinding {
    param(
        [Parameter(Mandatory)][string]$Control,
        [Parameter(Mandatory)][scriptblock]$Probe
    )
    try {
        $result = & $Probe
        [pscustomobject]@{
            Control = $Control
            Status = [string]$result.Status
            Detail = [string]$result.Detail
        }
    }
    catch {
        [pscustomobject]@{
            Control = $Control
            Status = 'UNKNOWN'
            Detail = ('Read-only probe unavailable: {0}' -f $_.Exception.GetType().Name)
        }
    }
}

# Reject unsupported platforms before any audit or operational action.
if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
    throw 'This tool requires a local Windows 11 computer.'
}
$os = Get-CimInstance -ClassName Win32_OperatingSystem -ErrorAction Stop
if ([int]$os.ProductType -ne 1 -or [int]$os.BuildNumber -lt 22000) {
    throw 'This tool supports Windows 11 client editions only.'
}

# Assessment performs read-only checks. Emergency actions deliberately avoid
# waiting for slow optional readiness probes; their audit records identify scope.
$findings = @()
if ($Action -eq 'Assess') {
    $findings = @(
        Get-ReadinessFinding -Control 'Secure Boot' -Probe {
            $enabled = Confirm-SecureBootUEFI -ErrorAction Stop
            @{ Status = $(if ($enabled) { 'PASS' } else { 'WARN' }); Detail = "Enabled: $enabled" }
        }
        Get-ReadinessFinding -Control 'TPM' -Probe {
            $tpm = Get-Tpm -ErrorAction Stop
            @{ Status = $(if ($tpm.TpmPresent -and $tpm.TpmReady) { 'PASS' } else { 'WARN' })
                Detail = "Present: $($tpm.TpmPresent); ready: $($tpm.TpmReady)" }
        }
        Get-ReadinessFinding -Control 'System drive encryption' -Probe {
            $volume = Get-BitLockerVolume -MountPoint $env:SystemDrive -ErrorAction Stop
            $protected = (([string]$volume.ProtectionStatus -eq 'On') -and
                ([string]$volume.VolumeStatus -eq 'FullyEncrypted'))
            # Report protector type presence only; never export IDs, secrets or recovery keys.
            $recoveryPresent = @($volume.KeyProtector | Where-Object {
                [string]$_.KeyProtectorType -eq 'RecoveryPassword'
            }).Count -gt 0
            @{ Status = $(if ($protected) { 'PASS' } else { 'WARN' })
                Detail = "Protection: $($volume.ProtectionStatus); volume: $($volume.VolumeStatus); recovery protector present: $recoveryPresent; escrow not verified." }
        }
        Get-ReadinessFinding -Control 'Microsoft Defender' -Probe {
            $defender = Get-MpComputerStatus -ErrorAction Stop
            @{ Status = $(if ($defender.RealTimeProtectionEnabled) { 'PASS' } else { 'WARN' })
                Detail = "Defender real-time protection enabled: $($defender.RealTimeProtectionEnabled). Third-party protection not assessed." }
        }
        Get-ReadinessFinding -Control 'Windows Firewall' -Probe {
            $profiles = @(Get-NetFirewallProfile -ErrorAction Stop)
            $disabled = @($profiles | Where-Object { -not $_.Enabled })
            @{ Status = $(if ($profiles.Count -gt 0 -and $disabled.Count -eq 0) { 'PASS' } else { 'WARN' })
                Detail = "Profiles observed: $($profiles.Count); disabled: $($disabled.Count)." }
        }
    )
}

# Resolve only a local filesystem path. Use a unique create-new file, never
# overwrite or delete an existing object.
$fullDirectory = [IO.Path]::GetFullPath($ReportDirectory)
if ($fullDirectory -notmatch '^[A-Za-z]:\\') {
    throw 'ReportDirectory must be a local drive path.'
}
$drive = [IO.DriveInfo]::new([IO.Path]::GetPathRoot($fullDirectory))
if ($drive.DriveType -ne [IO.DriveType]::Fixed) {
    throw 'ReportDirectory must reside on a local fixed drive.'
}
$runId = [guid]::NewGuid().ToString('N')
$reportPath = Join-Path $fullDirectory ("endpoint-readiness-{0}-{1}.json" -f (Get-Date -Format 'yyyyMMdd-HHmmss'), $runId)
$record = [pscustomobject][ordered]@{
    Version = $version
    RunId = $runId
    ObservedAtUtc = [datetime]::UtcNow.ToString('o')
    WindowsBuild = [string]$os.BuildNumber
    RequestedAction = $Action
    AssessmentScope = $(if ($Action -eq 'Assess') { 'ReadOnlyReadiness' } else { 'EmergencyPrevalidationOnly' })
    ActionDisposition = 'NotPerformed'
    Findings = $findings
    ReportPath = $reportPath
}

# A declined or simulated report write must not cause an operational action.
if (-not $PSCmdlet.ShouldProcess($reportPath, 'Write unique local audit record')) {
    if ($WhatIfPreference -and $Action -ne 'Assess') {
        [void]$PSCmdlet.ShouldProcess('this local workstation', "Proposed action: $Action (not executed without an audit record)")
    }
    $record.ActionDisposition = 'ReportNotWritten'
    return $record
}

$approved = $false
if ($Action -ne 'Assess') {
    $approved = $PSCmdlet.ShouldProcess('this local workstation', "Request $Action")
}
if ($approved) {
    if ($Action -eq 'Lock' -and -not [Environment]::UserInteractive) {
        throw 'Workstation locking requires an interactive local Windows session.'
    }
    $record.ActionDisposition = 'ApprovedPendingExecution'
}

# Audit failures terminate here; no action or shutdown fallback follows any error.
[void][IO.Directory]::CreateDirectory($fullDirectory)
$json = ConvertTo-Json -InputObject $record -Depth 6
$bytes = [Text.UTF8Encoding]::new($false).GetBytes($json)
$stream = [IO.File]::Open($reportPath, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
try {
    $stream.Write($bytes, 0, $bytes.Length)
    $stream.Flush($true)
}
finally {
    $stream.Dispose()
}

if (-not $approved) {
    return $record
}

# No force, automatic fallback, process termination, data deletion, or configuration changes.
switch ($Action) {
    'Lock' {
        if (-not ('EndpointProtection.Workstation' -as [type])) {
            $definition = @'
using System;
using System.Runtime.InteropServices;
namespace EndpointProtection {
    public static class Workstation {
        [DllImport("user32.dll", SetLastError = true)]
        [return: MarshalAs(UnmanagedType.Bool)]
        public static extern bool LockWorkStation();
    }
}
'@
            Add-Type -TypeDefinition $definition -ErrorAction Stop
        }
        if (-not [EndpointProtection.Workstation]::LockWorkStation()) {
            throw 'Windows did not accept the workstation lock request.'
        }
        # The Windows API is asynchronous; this is not proof that the screen locked.
        $record.ActionDisposition = 'LockRequestAccepted'
    }
    'Shutdown' {
        # Standard local shutdown; do not force applications to close.
        Microsoft.PowerShell.Management\Stop-Computer -Confirm:$false -ErrorAction Stop
        $record.ActionDisposition = 'ShutdownRequestReturned'
    }
}
return $record
