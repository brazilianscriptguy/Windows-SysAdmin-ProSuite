#requires -Version 5.1
<#
.SYNOPSIS
Immediate Windows 11 endpoint protection panic-button workflow.

.DESCRIPTION
Standalone manual tool. It creates NO Scheduled Tasks and has NO deferred mode.

Workflow:
    PRE-VALIDATE -> RAPID SNAPSHOT -> CONTAIN -> SANITIZE -> STORAGE -> SHUTDOWN

The tool:
- Requires elevation.
- Records a rapid security posture snapshot before containment.
- Attempts immediate network isolation and known remote-access process termination.
- Warns interactive users briefly unless -SkipUserWarning is specified.
- Terminates supported browsers before privacy cleanup.
- Cleans selected local privacy artifacts across local user profiles.
- Cleans Windows Shell / Explorer MRU registry history across loaded and unloaded user profiles.
- Disables hibernation.
- Enables ClearPageFileAtShutdown.
- Verifies TRIM configuration.
- ReTrims eligible fixed NTFS/ReFS volumes using Windows storage APIs.
- Does NOT perform automatic free-space overwrite on SSD/NVMe.
- Does NOT run cipher /w automatically.
- Preserves Windows Event Logs, Defender history, PowerShell logs and forensic evidence.
- Initiates a full Windows shutdown.

IMPORTANT
This is an emergency endpoint privacy/hygiene workflow, not a guarantee against
wiretapping, active compromise, firmware compromise, malicious peripherals,
physical surveillance, or remote collection that already occurred.

Version : 4.1.0-HIGH-ASSURANCE
Target  : Windows 11 / Windows PowerShell 5.1+
#>

[CmdletBinding()]
param(
    [switch]$ShowConsole,
    [switch]$SkipShutdown,
    [switch]$SkipUserWarning,
    [switch]$SkipNetworkIsolation
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ScriptName    = [System.IO.Path]::GetFileNameWithoutExtension($MyInvocation.MyCommand.Name)
$ScriptVersion = '4.1.0-HIGH-ASSURANCE'

$script:Root        = 'C:\ProgramData\Protection'
$script:LogsRoot    = Join-Path $script:Root 'Logs'
$script:StateRoot   = Join-Path $script:Root 'State'
$script:ReportsRoot = Join-Path $script:Root 'Reports'
$script:LogFile     = Join-Path $script:LogsRoot "$ScriptName.log"
$script:StateFile   = Join-Path $script:StateRoot 'panic-button-state.json'
$script:AssessmentFile = Join-Path $script:ReportsRoot 'panic-button-security-assessment.json'
$script:StorageReportFile = Join-Path $script:ReportsRoot 'panic-button-storage-assessment.json'
$script:ContainmentReportFile = Join-Path $script:ReportsRoot 'panic-button-containment.json'
$script:LockFile    = Join-Path $script:StateRoot 'panic-button-execution-lock.json'

$script:ExecutionLockMinutes      = 30
$script:UserWarningSeconds        = 5
$script:FinalShutdownDelaySeconds = 3

$script:RequireSecureBoot          = $true
$script:RequireTpm                 = $true
$script:RequireBitLocker           = $true
$script:RequireDefenderRealtime    = $true
$script:RequireFirewallAllProfiles = $true

$script:CleanSystemTemp           = $true
$script:CleanAllLocalUserTemp     = $true
$script:CleanBrowserPrivacyData   = $true
$script:CleanRecycleBin           = $true
$script:CleanClipboard            = $true
$script:CleanDnsCache             = $true
$script:CleanNeighborCache        = $true
$script:CleanWerTemporaryData     = $true
$script:CleanDeliveryOptimization = $true
$script:DisableHibernation        = $true
$script:ClearPageFileAtShutdown   = $true
$script:CleanUserMruRegistry       = $true

function Set-ConsoleVisibility {
    param([bool]$Visible)
    try {
        $signature = @'
using System;
using System.Runtime.InteropServices;
public static class Win32Console {
    [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
}
'@
        Add-Type -TypeDefinition $signature -ErrorAction SilentlyContinue | Out-Null
        $hWnd = [Win32Console]::GetConsoleWindow()
        if ($hWnd -ne [IntPtr]::Zero) {
            [void][Win32Console]::ShowWindow($hWnd, $(if ($Visible) { 5 } else { 0 }))
        }
    } catch {}
}

if (-not $ShowConsole) { Set-ConsoleVisibility -Visible $false }

function Ensure-Directory {
    param([Parameter(Mandatory)][string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function Initialize-Environment {
    foreach ($path in @($script:Root,$script:LogsRoot,$script:StateRoot,$script:ReportsRoot)) {
        Ensure-Directory -Path $path
    }
}

function Get-TimeStamp { (Get-Date).ToString('yyyy-MM-dd HH:mm:ss') }

function Write-Log {
    param(
        [Parameter(Mandatory)][ValidateSet('INFO','WARN','ERROR','SECURITY')][string]$Level,
        [Parameter(Mandatory)][string]$Message
    )
    try {
        Initialize-Environment
        $line = "[$(Get-TimeStamp)] [$Level] $Message`r`n"
        [System.IO.File]::AppendAllText($script:LogFile,$line,[System.Text.UTF8Encoding]::new($false))
    } catch {}
    if ($ShowConsole) { Write-Host "[$(Get-TimeStamp)] [$Level] $Message" }
}

function Test-AdministratorContext {
    try {
        $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
        $principal = New-Object Security.Principal.WindowsPrincipal($identity)
        $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    } catch { $false }
}

function Invoke-PreValidation {
    Initialize-Environment
    if (-not (Test-AdministratorContext)) {
        throw 'PANIC BUTTON requires an elevated Administrator PowerShell session.'
    }
    Write-Log -Level INFO -Message "Pre-validation OK. Version='$ScriptVersion'; Root='$script:Root'."
}

function Acquire-ExecutionLock {
    Initialize-Environment
    if (Test-Path -LiteralPath $script:LockFile) {
        try {
            $existing = Get-Content -LiteralPath $script:LockFile -Raw | ConvertFrom-Json
            $started = [datetime]::Parse([string]$existing.StartedAt)
            $age = ((Get-Date) - $started).TotalMinutes
            if ($age -lt $script:ExecutionLockMinutes) {
                Write-Log -Level WARN -Message "Panic-button execution denied by recent lock. AgeMinutes=$([math]::Round($age,1))."
                return $false
            }
        } catch {}
    }
    [ordered]@{
        Computer=$env:COMPUTERNAME
        PID=$PID
        StartedAt=(Get-Date).ToString('o')
        Version=$ScriptVersion
    } | ConvertTo-Json | Set-Content -LiteralPath $script:LockFile -Encoding UTF8 -Force
    Write-Log -Level INFO -Message "Execution lock acquired. PID=$PID."
    $true
}

function Release-ExecutionLock {
    try {
        Remove-Item -LiteralPath $script:LockFile -Force -ErrorAction SilentlyContinue
        Write-Log -Level INFO -Message 'Execution lock released.'
    } catch {}
}

function Save-RunState {
    param([Parameter(Mandatory)][string]$Outcome,[string]$Details='')
    try {
        [ordered]@{
            Computer=$env:COMPUTERNAME
            Version=$ScriptVersion
            LastRun=(Get-Date).ToString('o')
            Outcome=$Outcome
            Details=$Details
        } | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $script:StateFile -Encoding UTF8 -Force
    } catch {}
}

# ============================================================================
# SECURITY ASSESSMENT
# ============================================================================

function New-AssessmentFinding {
    param(
        [Parameter(Mandatory)][string]$Control,
        [Parameter(Mandatory)][ValidateSet('PASS','WARN','FAIL','INFO')][string]$Status,
        [Parameter(Mandatory)][string]$Details
    )

    [pscustomobject]@{
        Control = $Control
        Status  = $Status
        Details = $Details
    }
}

function Get-SecureBootAssessment {
    try {
        $value = Confirm-SecureBootUEFI -ErrorAction Stop

        if ($value -eq $true) {
            return New-AssessmentFinding `
                -Control 'SecureBoot' `
                -Status 'PASS' `
                -Details 'Secure Boot is enabled.'
        }

        return New-AssessmentFinding `
            -Control 'SecureBoot' `
            -Status $(if ($script:RequireSecureBoot) { 'FAIL' } else { 'WARN' }) `
            -Details 'Secure Boot is disabled.'
    }
    catch {
        return New-AssessmentFinding `
            -Control 'SecureBoot' `
            -Status 'WARN' `
            -Details "Unable to determine Secure Boot state: $($_.Exception.Message)"
    }
}

function Get-TpmAssessment {
    try {
        $tpm = Get-Tpm -ErrorAction Stop

        if ($tpm.TpmPresent -and $tpm.TpmReady) {
            return New-AssessmentFinding `
                -Control 'TPM' `
                -Status 'PASS' `
                -Details "TPM present and ready. Enabled=$($tpm.TpmEnabled); Activated=$($tpm.TpmActivated)."
        }

        return New-AssessmentFinding `
            -Control 'TPM' `
            -Status $(if ($script:RequireTpm) { 'FAIL' } else { 'WARN' }) `
            -Details "TPM state: Present=$($tpm.TpmPresent); Ready=$($tpm.TpmReady)."
    }
    catch {
        return New-AssessmentFinding `
            -Control 'TPM' `
            -Status 'WARN' `
            -Details "Unable to query TPM: $($_.Exception.Message)"
    }
}

function Get-BitLockerAssessment {
    try {
        $volumes = @(
            Get-BitLockerVolume -ErrorAction Stop |
                Where-Object { $_.VolumeType -eq 'OperatingSystem' }
        )

        if ($volumes.Count -eq 0) {
            return New-AssessmentFinding `
                -Control 'BitLocker' `
                -Status 'WARN' `
                -Details 'No operating-system BitLocker volume object was returned.'
        }

        $bad = @(
            $volumes |
                Where-Object {
                    $_.ProtectionStatus -ne 'On'
                }
        )

        if ($bad.Count -eq 0) {
            return New-AssessmentFinding `
                -Control 'BitLocker' `
                -Status 'PASS' `
                -Details (
                    ($volumes | ForEach-Object {
                        "$($_.MountPoint): Protection=$($_.ProtectionStatus); Encryption=$($_.EncryptionPercentage)%"
                    }) -join ' | '
                )
        }

        return New-AssessmentFinding `
            -Control 'BitLocker' `
            -Status $(if ($script:RequireBitLocker) { 'FAIL' } else { 'WARN' }) `
            -Details (
                ($volumes | ForEach-Object {
                    "$($_.MountPoint): Protection=$($_.ProtectionStatus); Encryption=$($_.EncryptionPercentage)%"
                }) -join ' | '
            )
    }
    catch {
        return New-AssessmentFinding `
            -Control 'BitLocker' `
            -Status 'WARN' `
            -Details "Unable to query BitLocker: $($_.Exception.Message)"
    }
}

function Get-DefenderAssessment {
    try {
        $status = Get-MpComputerStatus -ErrorAction Stop

        $healthy = (
            $status.AntivirusEnabled -and
            $status.RealTimeProtectionEnabled -and
            $status.AntispywareEnabled
        )

        if ($healthy) {
            return New-AssessmentFinding `
                -Control 'MicrosoftDefender' `
                -Status 'PASS' `
                -Details (
                    "AV=$($status.AntivirusEnabled); RTP=$($status.RealTimeProtectionEnabled); " +
                    "Antispyware=$($status.AntispywareEnabled); " +
                    "BehaviorMonitor=$($status.BehaviorMonitorEnabled)."
                )
        }

        return New-AssessmentFinding `
            -Control 'MicrosoftDefender' `
            -Status $(if ($script:RequireDefenderRealtime) { 'FAIL' } else { 'WARN' }) `
            -Details (
                "AV=$($status.AntivirusEnabled); RTP=$($status.RealTimeProtectionEnabled); " +
                "Antispyware=$($status.AntispywareEnabled); " +
                "BehaviorMonitor=$($status.BehaviorMonitorEnabled)."
            )
    }
    catch {
        return New-AssessmentFinding `
            -Control 'MicrosoftDefender' `
            -Status 'WARN' `
            -Details "Unable to query Microsoft Defender: $($_.Exception.Message)"
    }
}

function Get-FirewallAssessment {
    try {
        $profiles = @(Get-NetFirewallProfile -ErrorAction Stop)
        $disabled = @($profiles | Where-Object { -not $_.Enabled })

        if ($disabled.Count -eq 0) {
            return New-AssessmentFinding `
                -Control 'WindowsFirewall' `
                -Status 'PASS' `
                -Details (
                    ($profiles | ForEach-Object {
                        "$($_.Name)=Enabled"
                    }) -join '; '
                )
        }

        return New-AssessmentFinding `
            -Control 'WindowsFirewall' `
            -Status $(if ($script:RequireFirewallAllProfiles) { 'FAIL' } else { 'WARN' }) `
            -Details (
                ($profiles | ForEach-Object {
                    "$($_.Name)=$($_.Enabled)"
                }) -join '; '
            )
    }
    catch {
        return New-AssessmentFinding `
            -Control 'WindowsFirewall' `
            -Status 'WARN' `
            -Details "Unable to query Windows Firewall: $($_.Exception.Message)"
    }
}

function Get-VbsCredentialGuardAssessment {
    try {
        $dg = Get-CimInstance `
            -Namespace 'root\Microsoft\Windows\DeviceGuard' `
            -ClassName 'Win32_DeviceGuard' `
            -ErrorAction Stop

        $running = @($dg.SecurityServicesRunning)
        $configured = @($dg.SecurityServicesConfigured)

        $cgRunning = ($running -contains 1)

        return New-AssessmentFinding `
            -Control 'VBS-CredentialGuard' `
            -Status $(if ($cgRunning) { 'PASS' } else { 'WARN' }) `
            -Details (
                "VBSStatus=$($dg.VirtualizationBasedSecurityStatus); " +
                "Configured=[$($configured -join ',')]; Running=[$($running -join ',')]."
            )
    }
    catch {
        return New-AssessmentFinding `
            -Control 'VBS-CredentialGuard' `
            -Status 'WARN' `
            -Details "Unable to query Device Guard state: $($_.Exception.Message)"
    }
}

function Get-ListeningPortsAssessment {
    try {
        $connections = @(
            Get-NetTCPConnection `
                -State Listen `
                -ErrorAction Stop |
                Sort-Object LocalPort, OwningProcess
        )

        $entries = @()

        foreach ($c in $connections) {
            $procName = 'Unknown'

            try {
                $procName = (Get-Process -Id $c.OwningProcess -ErrorAction Stop).ProcessName
            }
            catch {
            }

            $entries += "$($c.LocalAddress):$($c.LocalPort) PID=$($c.OwningProcess) Process=$procName"
        }

        return New-AssessmentFinding `
            -Control 'ListeningTCPPorts' `
            -Status 'INFO' `
            -Details $(if ($entries.Count) { $entries -join ' | ' } else { 'No listening TCP sockets returned.' })
    }
    catch {
        return New-AssessmentFinding `
            -Control 'ListeningTCPPorts' `
            -Status 'WARN' `
            -Details "Unable to enumerate listening TCP ports: $($_.Exception.Message)"
    }
}

function Get-RemoteSessionAssessment {
    try {
        $raw = @(& quser.exe 2>$null)

        if ($raw.Count -le 1) {
            return New-AssessmentFinding `
                -Control 'InteractiveSessions' `
                -Status 'INFO' `
                -Details 'No additional quser session lines detected.'
        }

        return New-AssessmentFinding `
            -Control 'InteractiveSessions' `
            -Status 'INFO' `
            -Details (($raw | Select-Object -Skip 1 | ForEach-Object { ([string]$_).Trim() }) -join ' | ')
    }
    catch {
        return New-AssessmentFinding `
            -Control 'InteractiveSessions' `
            -Status 'WARN' `
            -Details "Unable to query sessions: $($_.Exception.Message)"
    }
}

function Get-AutoStartServiceAssessment {
    try {
        $services = @(
            Get-CimInstance Win32_Service -ErrorAction Stop |
                Where-Object {
                    $_.StartMode -eq 'Auto' -and
                    $_.PathName
                }
        )

        $unsigned = @()

        foreach ($svc in $services) {
            $path = [string]$svc.PathName

            if ($path.StartsWith('"')) {
                $exe = ($path -split '"')[1]
            }
            else {
                $exe = ($path -split '\s+')[0]
            }

            $exe = [Environment]::ExpandEnvironmentVariables($exe)

            if (-not (Test-Path -LiteralPath $exe)) {
                continue
            }

            try {
                $sig = Get-AuthenticodeSignature -FilePath $exe -ErrorAction Stop

                if ($sig.Status -ne 'Valid') {
                    $unsigned += "$($svc.Name) [$($sig.Status)] $exe"
                }
            }
            catch {
            }
        }

        return New-AssessmentFinding `
            -Control 'AutoStartServicesSignature' `
            -Status $(if ($unsigned.Count -eq 0) { 'PASS' } else { 'WARN' }) `
            -Details $(if ($unsigned.Count) { $unsigned -join ' | ' } else { 'No unsigned/non-valid auto-start service binaries found in best-effort scan.' })
    }
    catch {
        return New-AssessmentFinding `
            -Control 'AutoStartServicesSignature' `
            -Status 'WARN' `
            -Details "Unable to assess auto-start services: $($_.Exception.Message)"
    }
}

function Invoke-SecurityAssessment {
    Write-Log -Level SECURITY -Message '===== ASSESS PHASE START ====='

    $findings = @(
        Get-SecureBootAssessment
        Get-TpmAssessment
        Get-BitLockerAssessment
        Get-DefenderAssessment
        Get-FirewallAssessment
        Get-VbsCredentialGuardAssessment
        Get-ListeningPortsAssessment
        Get-RemoteSessionAssessment
        Get-AutoStartServiceAssessment
    )

    foreach ($finding in $findings) {
        Write-Log -Level SECURITY -Message (
            "Control='$($finding.Control)'; Status='$($finding.Status)'; Details='$($finding.Details)'"
        )
    }

    $summary = [ordered]@{
        Computer      = $env:COMPUTERNAME
        Version       = $ScriptVersion
        Timestamp     = (Get-Date).ToString('o')
        PassCount     = @($findings | Where-Object Status -eq 'PASS').Count
        WarnCount     = @($findings | Where-Object Status -eq 'WARN').Count
        FailCount     = @($findings | Where-Object Status -eq 'FAIL').Count
        InfoCount     = @($findings | Where-Object Status -eq 'INFO').Count
        Findings      = $findings
    }

    $summary |
        ConvertTo-Json -Depth 8 |
        Set-Content -LiteralPath $script:AssessmentFile -Encoding UTF8 -Force

    Write-Log -Level SECURITY -Message (
        "Assessment summary: PASS=$($summary.PassCount); WARN=$($summary.WarnCount); " +
        "FAIL=$($summary.FailCount); INFO=$($summary.InfoCount)."
    )

    Write-Log -Level SECURITY -Message '===== ASSESS PHASE END ====='

    [pscustomobject]$summary
}

# ============================================================================
# EMERGENCY CONTAINMENT
# ============================================================================

function Get-RapidSecuritySnapshot {
    Write-Log -Level SECURITY -Message '===== RAPID SNAPSHOT START ====='
    $findings = @(
        Get-SecureBootAssessment
        Get-TpmAssessment
        Get-BitLockerAssessment
        Get-DefenderAssessment
        Get-FirewallAssessment
        Get-VbsCredentialGuardAssessment
        Get-RemoteSessionAssessment
    )

    foreach ($finding in $findings) {
        Write-Log -Level SECURITY -Message (
            "RapidControl='$($finding.Control)'; Status='$($finding.Status)'; Details='$($finding.Details)'"
        )
    }

    [pscustomobject]@{
        PassCount = @($findings | Where-Object Status -eq 'PASS').Count
        WarnCount = @($findings | Where-Object Status -eq 'WARN').Count
        FailCount = @($findings | Where-Object Status -eq 'FAIL').Count
        Findings  = $findings
    }
}

function Stop-KnownRemoteAccessProcesses {
    # Conservative explicit list: processes are terminated only when present.
    $names = @(
        'TeamViewer','TeamViewer_Service',
        'AnyDesk','AnyDeskMSI',
        'RustDesk','rustdesk',
        'ScreenConnect.ClientService',
        'SplashtopRemoteService',
        'SRService','LogMeIn','LMIGuardianSvc',
        'remoting_host','dwagent','dwagsvc'
    ) | Select-Object -Unique

    $stopped = @()

    foreach ($name in $names) {
        try {
            foreach ($p in @(Get-Process -Name $name -ErrorAction SilentlyContinue)) {
                Stop-Process -Id $p.Id -Force -ErrorAction Stop
                $stopped += "$($p.ProcessName):$($p.Id)"
            }
        }
        catch {
            Write-Log -Level WARN -Message "Remote-access process stop warning for '$name': $($_.Exception.Message)"
        }
    }

    Write-Log -Level SECURITY -Message (
        "Remote-access process containment: " +
        $(if ($stopped.Count) { $stopped -join ', ' } else { 'no listed processes running' })
    )

    $stopped
}

function Disable-ActiveNetworkAdapters {
    if ($SkipNetworkIsolation) {
        Write-Log -Level WARN -Message 'Network isolation skipped by explicit parameter.'
        return @()
    }

    $disabled = @()

    try {
        $adapters = @(
            Get-NetAdapter -ErrorAction Stop |
            Where-Object {
                $_.Status -eq 'Up' -and
                -not $_.Virtual
            }
        )

        foreach ($adapter in $adapters) {
            try {
                Disable-NetAdapter -Name $adapter.Name -Confirm:$false -ErrorAction Stop
                $disabled += $adapter.Name
                Write-Log -Level SECURITY -Message "Network adapter disabled: '$($adapter.Name)'."
            }
            catch {
                Write-Log -Level WARN -Message "Unable to disable adapter '$($adapter.Name)': $($_.Exception.Message)"
            }
        }
    }
    catch {
        Write-Log -Level WARN -Message "Network adapter enumeration failed: $($_.Exception.Message)"
    }

    $disabled
}

function Invoke-EmergencyContainment {
    Write-Log -Level SECURITY -Message '===== CONTAIN PHASE START ====='

    $remote = @(Stop-KnownRemoteAccessProcesses)
    $adapters = @(Disable-ActiveNetworkAdapters)

    try {
        [ordered]@{
            Computer = $env:COMPUTERNAME
            Version = $ScriptVersion
            Timestamp = (Get-Date).ToString('o')
            RemoteProcessesStopped = $remote
            NetworkAdaptersDisabled = $adapters
            NetworkIsolationSkipped = [bool]$SkipNetworkIsolation
        } | ConvertTo-Json -Depth 6 |
            Set-Content -LiteralPath $script:ContainmentReportFile -Encoding UTF8 -Force
    }
    catch {
        Write-Log -Level WARN -Message "Unable to save containment report: $($_.Exception.Message)"
    }

    Write-Log -Level SECURITY -Message '===== CONTAIN PHASE END ====='
}

# ============================================================================
# USER PROFILE / NOTIFICATION
# ============================================================================

function Get-LocalUserProfiles {
    $excluded = @(
        'Default',
        'Default User',
        'Public',
        'All Users',
        'defaultuser0',
        'WDAGUtilityAccount'
    )

    $result = @()

    try {
        foreach ($p in @(
            Get-CimInstance Win32_UserProfile -ErrorAction Stop |
                Where-Object {
                    -not $_.Special -and
                    $_.LocalPath -and
                    (Test-Path -LiteralPath $_.LocalPath)
                }
        )) {
            $leaf = Split-Path -Path ([string]$p.LocalPath) -Leaf

            if ($leaf -in $excluded) {
                continue
            }

            $result += [pscustomobject]@{
                Path   = [string]$p.LocalPath
                SID    = [string]$p.SID
                Loaded = [bool]$p.Loaded
            }
        }
    }
    catch {
        Write-Log -Level WARN -Message "Profile enumeration failed: $($_.Exception.Message)"
    }

    @($result | Sort-Object Path -Unique)
}

function Send-ShutdownWarning {
    if ($SkipUserWarning) {
        Write-Log -Level INFO -Message 'User warning skipped by parameter.'
        return
    }

    $seconds = [int]$script:UserWarningSeconds

    $message = (
        "PROTECTION PANIC BUTTON: emergency privacy cleanup has been activated. " +
        "Save any critical work immediately. Browsers will be closed and this " +
        "computer will shut down shortly."
    )

    try {
        & "$env:WINDIR\System32\msg.exe" * /TIME:$seconds $message 2>$null | Out-Null
        Write-Log -Level INFO -Message "User warning sent. GraceSeconds=$seconds."
    }
    catch {
        Write-Log -Level WARN -Message "Unable to send user warning: $($_.Exception.Message)"
    }

    if ($seconds -gt 0) {
        Start-Sleep -Seconds $seconds
    }
}

# ============================================================================
# USER MRU / RECENT-ACTIVITY REGISTRY CLEANUP
# ============================================================================

function Remove-RegistryKeyBestEffort {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][string]$Description
    )
    if (-not (Test-Path -LiteralPath $Path)) { return }
    try {
        Remove-Item -LiteralPath $Path -Recurse -Force -ErrorAction Stop
        Write-Log -Level INFO -Message "Registry MRU removed: $Description | '$Path'."
    }
    catch {
        Write-Log -Level WARN -Message ("Unable to remove registry MRU '$Description' at '$Path': " + "$($_.Exception.Message)")
    }
}

function Clear-UserMruRegistryFromHiveRoot {
    param(
        [Parameter(Mandatory)][string]$HiveRoot,
        [Parameter(Mandatory)][string]$ProfileDescription
    )

    $relativeKeys = @(
        'Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\TypedPaths',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\WordWheelQuery',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\OpenSavePidlMRU',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\LastVisitedPidlMRU',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\ComDlg32\CIDSizeMRU',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\Map Network Drive MRU',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\MountPoints2',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\FeatureUsage\AppSwitched',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\FeatureUsage\ShowJumpView',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\FeatureUsage\ShowJumpViewAll',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\FeatureUsage\TrayButtonClicked',
        'Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband',
        'Software\Microsoft\Windows\CurrentVersion\Search\RecentApps',
        'Software\Microsoft\Windows\CurrentVersion\Search\JumplistData',
        'Software\Microsoft\Windows\CurrentVersion\Applets\Regedit\LastKey',
        'Software\Microsoft\Terminal Server Client\Default',
        'Software\Microsoft\Terminal Server Client\Servers'
    )

    foreach ($relative in $relativeKeys) {
        Remove-RegistryKeyBestEffort -Path (Join-Path $HiveRoot $relative) -Description "$ProfileDescription [$relative]"
    }
}

function Clear-LoadedUserMruRegistry {
    $processed = @()
    try {
        $loadedUserHives = @(Get-ChildItem Registry::HKEY_USERS -ErrorAction Stop | Where-Object { $_.PSChildName -match '^S-1-5-21-\d+-\d+-\d+-\d+$' })
        foreach ($hive in $loadedUserHives) {
            $sid = [string]$hive.PSChildName
            Clear-UserMruRegistryFromHiveRoot -HiveRoot "Registry::HKEY_USERS\$sid" -ProfileDescription "LoadedProfile SID=$sid"
            $processed += $sid
        }
    }
    catch { Write-Log -Level WARN -Message "Loaded-user MRU enumeration failed: $($_.Exception.Message)" }
    return @($processed)
}

function Clear-UnloadedUserMruRegistry {
    param([string[]]$AlreadyProcessedSids)
    foreach ($profile in @(Get-LocalUserProfiles)) {
        if ([string]::IsNullOrWhiteSpace([string]$profile.SID)) { continue }
        if ($AlreadyProcessedSids -contains [string]$profile.SID) { continue }
        $ntUserDat = Join-Path $profile.Path 'NTUSER.DAT'
        if (-not (Test-Path -LiteralPath $ntUserDat)) { continue }

        $safeSid = ([string]$profile.SID) -replace '[^A-Za-z0-9_-]', '_'
        $mountName = "Protection_MRU_$safeSid"
        $mountRoot = "Registry::HKEY_USERS\$mountName"
        $regExe = Join-Path $env:WINDIR 'System32\reg.exe'

        try {
            $loadOutput = & $regExe LOAD "HKU\$mountName" "$ntUserDat" 2>&1
            if ($LASTEXITCODE -ne 0) { throw "reg.exe LOAD failed rc=$LASTEXITCODE; Output='$($loadOutput -join ' ')'" }
            try {
                Clear-UserMruRegistryFromHiveRoot -HiveRoot $mountRoot -ProfileDescription "OfflineProfile '$($profile.Path)' SID=$($profile.SID)"
            }
            finally {
                [GC]::Collect(); [GC]::WaitForPendingFinalizers()
                $unloadOutput = & $regExe UNLOAD "HKU\$mountName" 2>&1
                if ($LASTEXITCODE -ne 0) { Write-Log -Level WARN -Message "Temporary user hive unload rc=$LASTEXITCODE for '$($profile.Path)'." }
            }
        }
        catch {
            Write-Log -Level WARN -Message "Offline-profile MRU cleanup failed for '$($profile.Path)': $($_.Exception.Message)"
            try { & $regExe UNLOAD "HKU\$mountName" 2>$null | Out-Null } catch {}
        }
    }
}

function Clear-AllUserMruRegistry {
    if (-not $script:CleanUserMruRegistry) { return }
    Write-Log -Level SECURITY -Message '===== USER MRU REGISTRY CLEANUP START ====='
    $loaded = @(Clear-LoadedUserMruRegistry)
    Clear-UnloadedUserMruRegistry -AlreadyProcessedSids $loaded
    Write-Log -Level SECURITY -Message 'MRU cleanup completed. Credential Manager, DPAPI material, LSA secrets, Event Logs, Defender history and PowerShell audit logs were not modified.'
    Write-Log -Level SECURITY -Message '===== USER MRU REGISTRY CLEANUP END ====='
}

# ============================================================================
# SANITIZATION HELPERS
# ============================================================================

function Remove-PathBestEffort {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][string]$Description
    )

    if (-not (Test-Path -LiteralPath $Path)) {
        return
    }

    try {
        Remove-Item `
            -LiteralPath $Path `
            -Recurse `
            -Force `
            -ErrorAction Stop

        Write-Log -Level INFO -Message "Removed: $Description | '$Path'."
    }
    catch {
        Write-Log -Level WARN -Message (
            "Partial/failed removal: $Description | '$Path' | $($_.Exception.Message)"
        )
    }
}

function Clear-DirectoryContentsBestEffort {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][string]$Description
    )

    if (-not (Test-Path -LiteralPath $Path)) {
        return
    }

    try {
        Get-ChildItem `
            -LiteralPath $Path `
            -Force `
            -ErrorAction SilentlyContinue |
            Remove-Item `
                -Recurse `
                -Force `
                -ErrorAction SilentlyContinue

        Write-Log -Level INFO -Message "Cleanup attempted: $Description | '$Path'."
    }
    catch {
        Write-Log -Level WARN -Message (
            "Cleanup warning: $Description | $($_.Exception.Message)"
        )
    }
}

function Stop-SupportedBrowsers {
    foreach ($name in @('msedge','chrome','firefox')) {
        try {
            Get-Process -Name $name -ErrorAction SilentlyContinue |
                Stop-Process -Force -ErrorAction SilentlyContinue
        }
        catch {
        }
    }

    Start-Sleep -Seconds 2
    Write-Log -Level INFO -Message 'Browser termination attempted.'
}

function Clear-ChromiumProfileData {
    param(
        [Parameter(Mandatory)][string]$BrowserUserDataRoot,
        [Parameter(Mandatory)][string]$BrowserName
    )

    if (-not (Test-Path -LiteralPath $BrowserUserDataRoot)) {
        return
    }

    foreach ($profile in @(
        Get-ChildItem `
            -LiteralPath $BrowserUserDataRoot `
            -Directory `
            -ErrorAction SilentlyContinue |
            Where-Object {
                $_.Name -eq 'Default' -or
                $_.Name -like 'Profile *' -or
                $_.Name -eq 'Guest Profile'
            }
    )) {
        foreach ($relative in @(
            'Cache',
            'Code Cache',
            'GPUCache',
            'DawnCache',
            'GrShaderCache',
            'GraphiteDawnCache',
            'Network\Cookies',
            'Network\Cookies-journal',
            'History',
            'History-journal',
            'Visited Links',
            'Web Data',
            'Web Data-journal',
            'Session Storage',
            'Sessions'
        )) {
            Remove-PathBestEffort `
                -Path (Join-Path $profile.FullName $relative) `
                -Description "$BrowserName [$($profile.Name)\$relative]"
        }
    }
}

function Clear-FirefoxProfileData {
    param([Parameter(Mandatory)][string]$UserProfilePath)

    $roaming = Join-Path $UserProfilePath 'AppData\Roaming\Mozilla\Firefox\Profiles'
    $local   = Join-Path $UserProfilePath 'AppData\Local\Mozilla\Firefox\Profiles'

    if (Test-Path -LiteralPath $roaming) {
        foreach ($profile in @(
            Get-ChildItem -LiteralPath $roaming -Directory -ErrorAction SilentlyContinue
        )) {
            foreach ($relative in @(
                'cookies.sqlite',
                'cookies.sqlite-shm',
                'cookies.sqlite-wal',
                'places.sqlite',
                'places.sqlite-shm',
                'places.sqlite-wal',
                'sessionstore.jsonlz4',
                'sessionstore-backups'
            )) {
                Remove-PathBestEffort `
                    -Path (Join-Path $profile.FullName $relative) `
                    -Description "Firefox [$($profile.Name)\$relative]"
            }
        }
    }

    if (Test-Path -LiteralPath $local) {
        foreach ($profile in @(
            Get-ChildItem -LiteralPath $local -Directory -ErrorAction SilentlyContinue
        )) {
            foreach ($relative in @('cache2','startupCache')) {
                Remove-PathBestEffort `
                    -Path (Join-Path $profile.FullName $relative) `
                    -Description "Firefox [$($profile.Name)\$relative]"
            }
        }
    }
}

function Clear-BrowserPrivacyDataAllProfiles {
    if (-not $script:CleanBrowserPrivacyData) {
        return
    }

    Stop-SupportedBrowsers

    foreach ($profile in @(Get-LocalUserProfiles)) {
        $root = $profile.Path

        Clear-ChromiumProfileData `
            -BrowserUserDataRoot (Join-Path $root 'AppData\Local\Microsoft\Edge\User Data') `
            -BrowserName 'Microsoft Edge'

        Clear-ChromiumProfileData `
            -BrowserUserDataRoot (Join-Path $root 'AppData\Local\Google\Chrome\User Data') `
            -BrowserName 'Google Chrome'

        Clear-FirefoxProfileData -UserProfilePath $root
    }
}

function Clear-SystemTemp {
    if (-not $script:CleanSystemTemp) {
        return
    }

    foreach ($path in @(
        "$env:WINDIR\Temp"
    )) {
        Clear-DirectoryContentsBestEffort `
            -Path $path `
            -Description 'Windows TEMP'
    }
}

function Clear-AllUserTemp {
    if (-not $script:CleanAllLocalUserTemp) {
        return
    }

    foreach ($profile in @(Get-LocalUserProfiles)) {
        Clear-DirectoryContentsBestEffort `
            -Path (Join-Path $profile.Path 'AppData\Local\Temp') `
            -Description "User TEMP [$($profile.Path)]"
    }
}

function Clear-WerData {
    if (-not $script:CleanWerTemporaryData) {
        return
    }

    foreach ($path in @(
        "$env:ProgramData\Microsoft\Windows\WER\Temp",
        "$env:ProgramData\Microsoft\Windows\WER\ReportQueue"
    )) {
        Clear-DirectoryContentsBestEffort `
            -Path $path `
            -Description 'WER temporary/queued data'
    }

    foreach ($profile in @(Get-LocalUserProfiles)) {
        Clear-DirectoryContentsBestEffort `
            -Path (Join-Path $profile.Path 'AppData\Local\Microsoft\Windows\WER') `
            -Description "User WER [$($profile.Path)]"
    }
}

function Clear-DeliveryOptimization {
    if (-not $script:CleanDeliveryOptimization) {
        return
    }

    try {
        if (Get-Command Delete-DeliveryOptimizationCache -ErrorAction SilentlyContinue) {
            Delete-DeliveryOptimizationCache -Force -ErrorAction Stop
            Write-Log -Level INFO -Message 'Delivery Optimization cache cleared.'
        }
    }
    catch {
        Write-Log -Level WARN -Message (
            "Delivery Optimization cleanup failed: $($_.Exception.Message)"
        )
    }
}

function Clear-RecycleBins {
    if (-not $script:CleanRecycleBin) {
        return
    }

    try {
        Clear-RecycleBin -Force -ErrorAction Stop
        Write-Log -Level INFO -Message 'Recycle Bin cleared.'
    }
    catch {
        Write-Log -Level WARN -Message (
            "Clear-RecycleBin failed/bypassed: $($_.Exception.Message)"
        )
    }
}

function Clear-ClipboardBestEffort {
    if (-not $script:CleanClipboard) {
        return
    }

    try {
        if (Get-Command Set-Clipboard -ErrorAction SilentlyContinue) {
            Set-Clipboard -Value $null -ErrorAction Stop
            Write-Log -Level INFO -Message 'SYSTEM-session clipboard cleared best-effort.'
        }
    }
    catch {
        Write-Log -Level WARN -Message (
            "Clipboard cleanup failed/bypassed: $($_.Exception.Message)"
        )
    }
}

function Clear-NetworkRuntimeCaches {
    if ($script:CleanDnsCache) {
        try {
            Clear-DnsClientCache -ErrorAction Stop
            Write-Log -Level INFO -Message 'DNS cache cleared.'
        }
        catch {
            Write-Log -Level WARN -Message "DNS cache cleanup failed: $($_.Exception.Message)"
        }
    }

    if ($script:CleanNeighborCache) {
        try {
            & "$env:WINDIR\System32\netsh.exe" interface ip delete arpcache 2>$null | Out-Null
            Write-Log -Level INFO -Message 'IPv4 neighbor/ARP cache clear requested.'
        }
        catch {
            Write-Log -Level WARN -Message (
                "Neighbor cache cleanup failed: $($_.Exception.Message)"
            )
        }
    }
}

function Disable-Hibernation {
    if (-not $script:DisableHibernation) {
        return
    }

    try {
        $p = Start-Process `
            -FilePath "$env:WINDIR\System32\powercfg.exe" `
            -ArgumentList '/hibernate','off' `
            -Wait `
            -PassThru `
            -WindowStyle Hidden `
            -ErrorAction Stop

        if ($p.ExitCode -eq 0) {
            Write-Log -Level INFO -Message (
                'Hibernation disabled. hiberfil.sys is managed by Windows.'
            )
        }
        else {
            Write-Log -Level WARN -Message "powercfg returned rc=$($p.ExitCode)."
        }
    }
    catch {
        Write-Log -Level WARN -Message (
            "Unable to disable hibernation: $($_.Exception.Message)"
        )
    }
}

function Enable-PageFileClearAtShutdown {
    if (-not $script:ClearPageFileAtShutdown) {
        return
    }

    $path = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management'

    try {
        $current = Get-ItemPropertyValue `
            -LiteralPath $path `
            -Name 'ClearPageFileAtShutdown' `
            -ErrorAction SilentlyContinue

        if ([int]$current -ne 1) {
            Set-ItemProperty `
                -LiteralPath $path `
                -Name 'ClearPageFileAtShutdown' `
                -Type DWord `
                -Value 1 `
                -Force `
                -ErrorAction Stop

            Write-Log -Level INFO -Message 'ClearPageFileAtShutdown set to 1.'
        }
        else {
            Write-Log -Level INFO -Message 'ClearPageFileAtShutdown already enabled.'
        }
    }
    catch {
        Write-Log -Level WARN -Message (
            "Unable to configure ClearPageFileAtShutdown: $($_.Exception.Message)"
        )
    }
}

function Invoke-Sanitization {
    Write-Log -Level SECURITY -Message '===== SANITIZE PHASE START ====='

    Enable-PageFileClearAtShutdown
    Disable-Hibernation

    Clear-BrowserPrivacyDataAllProfiles
    Clear-AllUserMruRegistry
    Clear-AllUserTemp
    Clear-SystemTemp
    Clear-WerData
    Clear-DeliveryOptimization
    Clear-RecycleBins
    Clear-ClipboardBestEffort
    Clear-NetworkRuntimeCaches

    Write-Log -Level SECURITY -Message (
        'Security/audit evidence intentionally preserved: Event Logs, Defender history, ' +
        'PowerShell logs, credential stores and security telemetry were not deleted. ' +
        'Only explicitly selected user MRU/activity-history registry keys were sanitized.'
    )

    Write-Log -Level SECURITY -Message '===== SANITIZE PHASE END ====='
}


# ============================================================================
# STORAGE-AWARE SANITIZATION
# ============================================================================

function Get-TrimConfiguration {
    try {
        $output = @(& "$env:WINDIR\System32\fsutil.exe" behavior query DisableDeleteNotify 2>&1)
        return ($output -join ' ')
    }
    catch {
        return "Unable to query TRIM configuration: $($_.Exception.Message)"
    }
}

function Invoke-StorageSanitization {
    Write-Log -Level SECURITY -Message '===== STORAGE SANITIZATION START ====='

    $trimState = Get-TrimConfiguration
    Write-Log -Level SECURITY -Message "TRIM configuration: $trimState"

    $physical = @()
    try {
        $physical = @(Get-PhysicalDisk -ErrorAction Stop | Select-Object FriendlyName,MediaType,BusType,HealthStatus,OperationalStatus,Size)
    }
    catch {
        Write-Log -Level WARN -Message "Unable to enumerate physical disks: $($_.Exception.Message)"
    }

    $volumes = @()
    try {
        $volumes = @(
            Get-Volume -ErrorAction Stop |
            Where-Object {
                $_.DriveLetter -and
                $_.DriveType -eq 'Fixed' -and
                $_.FileSystem -in @('NTFS','ReFS')
            } |
            Select-Object DriveLetter,FileSystem,FileSystemLabel,HealthStatus,Size,SizeRemaining
        )
    }
    catch {
        Write-Log -Level WARN -Message "Unable to enumerate fixed volumes: $($_.Exception.Message)"
    }

    $report = [ordered]@{
        Computer      = $env:COMPUTERNAME
        Timestamp     = (Get-Date).ToString('o')
        TrimState     = $trimState
        PhysicalDisks = $physical
        Volumes       = $volumes
        Operations    = @()
    }

    $ops = @()

    foreach ($v in $volumes) {
        $letter = [char]$v.DriveLetter
        try {
            # ReTrim is safe for supported thin-provisioned/flash-backed volumes.
            # Windows/storage drivers decide whether the operation is applicable.
            Optimize-Volume -DriveLetter $letter -ReTrim -ErrorAction Stop | Out-Null

            $msg = "$letter`: ReTrim completed."
            $ops += $msg
            Write-Log -Level SECURITY -Message $msg
        }
        catch {
            $msg = "$letter`: ReTrim unavailable/not applicable: $($_.Exception.Message)"
            $ops += $msg
            Write-Log -Level WARN -Message $msg
        }
    }

    $report.Operations = $ops

    try {
        $report | ConvertTo-Json -Depth 8 |
            Set-Content -LiteralPath $script:StorageReportFile -Encoding UTF8 -Force
    }
    catch {
        Write-Log -Level WARN -Message "Unable to save storage report: $($_.Exception.Message)"
    }

    Write-Log -Level SECURITY -Message (
        'Automatic free-space overwrite was intentionally NOT performed. ' +
        'No cipher /w operation was run. SSD/NVMe overwrite loops are avoided.'
    )
    Write-Log -Level SECURITY -Message '===== STORAGE SANITIZATION END ====='
}

# ============================================================================
# SHUTDOWN
# ============================================================================

function Invoke-ControlledShutdown {
    if ($SkipShutdown) {
        Save-RunState `
            -Outcome 'COMPLETED_NO_SHUTDOWN' `
            -Details 'SkipShutdown specified.'

        Write-Log -Level WARN -Message 'Shutdown skipped by parameter.'
        return
    }

    $seconds = [int]$script:FinalShutdownDelaySeconds
    $comment = 'Protection Panic Button cleanup completed.'

    try {
        $args = @(
            '/s',
            '/f',
            '/t', [string]$seconds,
            '/d', 'p:0:0',
            '/c', "`"$comment`""
        )

        $p = Start-Process `
            -FilePath "$env:WINDIR\System32\shutdown.exe" `
            -ArgumentList $args `
            -Wait `
            -PassThru `
            -WindowStyle Hidden `
            -ErrorAction Stop

        if ($p.ExitCode -ne 0) {
            throw "shutdown.exe returned rc=$($p.ExitCode)."
        }

        Save-RunState `
            -Outcome 'SHUTDOWN_SCHEDULED' `
            -Details "shutdown.exe accepted request; delay=${seconds}s."

        Write-Log -Level SECURITY -Message (
            "Shutdown accepted. DelaySeconds=$seconds."
        )
    }
    catch {
        Save-RunState `
            -Outcome 'SHUTDOWN_FAILED' `
            -Details $_.Exception.Message

        Write-Log -Level ERROR -Message (
            "Controlled shutdown failed: $($_.Exception.Message)"
        )

        Release-ExecutionLock
        throw
    }
}



# ============================================================================
# MAIN - MANUAL PANIC BUTTON ONLY
# ============================================================================

try {
    Initialize-Environment
    Invoke-PreValidation

    Write-Log -Level SECURITY -Message (
        "===== PANIC BUTTON START | Version=$ScriptVersion | Computer=$env:COMPUTERNAME ====="
    )

    if (-not (Acquire-ExecutionLock)) {
        Save-RunState -Outcome 'SKIPPED_EXECUTION_LOCK' -Details 'Recent panic-button execution lock exists.'
        exit 2
    }

    try {
        # Emergency path: minimal delay, snapshot first, then containment.
        Send-ShutdownWarning

        $rapid = Get-RapidSecuritySnapshot
        Invoke-EmergencyContainment

        # Browsers are terminated and privacy artifacts are sanitized only after
        # network isolation has been attempted.
        Invoke-Sanitization
        Invoke-StorageSanitization

        Save-RunState -Outcome 'SANITIZATION_COMPLETED' -Details (
            "RapidSnapshot PASS=$($rapid.PassCount); WARN=$($rapid.WarnCount); FAIL=$($rapid.FailCount); " +
            "NetworkIsolationSkipped=$([bool]$SkipNetworkIsolation)."
        )

        Invoke-ControlledShutdown

        Write-Log -Level SECURITY -Message '===== PANIC BUTTON SHUTDOWN REQUESTED ====='
    }
    catch {
        Release-ExecutionLock
        throw
    }
}
catch {
    try {
        Write-Log -Level ERROR -Message "Fatal panic-button error: $($_.Exception.Message)"
        Save-RunState -Outcome 'FATAL_ERROR' -Details $_.Exception.Message
    } catch {}
    exit 1
}
