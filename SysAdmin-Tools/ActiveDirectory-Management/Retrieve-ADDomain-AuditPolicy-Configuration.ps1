<#
.SYNOPSIS
    Read-only PowerShell report of RSOP policy-name / GPO-name mappings for Microsoft Defender for Identity (MDI).

.DESCRIPTION
    This script discovers server-class computer accounts in the current domain and retrieves RSOP for one selected server. The CSV reports observed policy-name / GPO-name mappings only; it does not verify effective audit SUCCESS/FAILURE settings or write policies. Missing or unsupported XML evidence is not proof that a policy is disabled. Report files and logs are written locally.

.AUTHOR
    Luiz Hamilton Silva - @brazilianscriptguy

.VERSION
    Last Updated: November 28, 2024
#>

# Hide the PowerShell console window
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Window {
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr GetConsoleWindow();
    [DllImport("user32.dll", SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    public static void Hide() {
        var handle = GetConsoleWindow();
        ShowWindow(handle, 0); // 0 = SW_HIDE
    }
    public static void Show() {
        var handle = GetConsoleWindow();
        ShowWindow(handle, 5); // 5 = SW_SHOW
    }
}
"@
[Window]::Hide()

# Import required modules
try {
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    Import-Module GroupPolicy -ErrorAction Stop
    Import-Module ActiveDirectory -ErrorAction Stop
} catch {
    [System.Windows.Forms.MessageBox]::Show(
        "Required modules are missing or failed to load. Ensure GroupPolicy and ActiveDirectory modules are installed.",
        "Module Error",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error
    )
    exit
}

# Function to initialize script paths
function Initialize-ScriptPaths {
    $scriptName = "MDI_AuditPolicyConfig"
    $timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $documentsFolder = [Environment]::GetFolderPath("MyDocuments")
    $csvPath = Join-Path $documentsFolder "${scriptName}_AuditReport_${timestamp}.csv"
    $logDir = 'C:\Logs-TEMP'
    $logPath = Join-Path $logDir "${scriptName}_${timestamp}.log"
    $rsopDir = Join-Path $logDir "RSOP_Reports"
    
    # Ensure log and RSOP report directories exist
    foreach ($dir in @($logDir, $rsopDir)) {
        if (-not (Test-Path $dir)) {
            try {
                New-Item -Path $dir -ItemType Directory -Force | Out-Null
            } catch {
                [System.Windows.Forms.MessageBox]::Show(
                    "Failed to create directory at $dir.",
                    "Directory Creation Error",
                    [System.Windows.Forms.MessageBoxButtons]::OK,
                    [System.Windows.Forms.MessageBoxIcon]::Error
                )
                exit
            }
        }
    }

    return @{
        CsvPath = $csvPath
        LogPath = $logPath
        RsopDir = $rsopDir
    }
}

# Initialize paths
$paths = Initialize-ScriptPaths
$csvPath = $paths.CsvPath
$logPath = $paths.LogPath
$rsopDir = $paths.RsopDir

# Logging function
function Log-Message {
    param (
        [Parameter(Mandatory)][string]$Message,
        [Parameter()][ValidateSet("INFO", "ERROR", "WARNING")][string]$MessageType = "INFO"
    )
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logEntry = "[${timestamp}] [${MessageType}] " + $Message
    Add-Content -Path $logPath -Value $logEntry
}

# Unified error handling function
function Handle-Error {
    param (
        [Parameter(Mandatory = $true)][string]$ErrorMessage
    )
    Log-Message -Message $ErrorMessage -MessageType "ERROR"
    [void][System.Windows.Forms.MessageBox]::Show(
        $ErrorMessage,
        "Error",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error
    )
}

# Retrieve server-class computer accounts in the current domain, sorted alphabetically.
function Get-AllMachineServers {
    try {
        $servers = @(Get-ADComputer -Filter { OperatingSystem -like "*Server*" } -Properties Name -ErrorAction Stop |
            Select-Object -ExpandProperty Name |
            Sort-Object)
        Log-Message ("Retrieved " + $servers.Count + " server-class computers from the current domain.")
        return $servers
    } catch {
        throw ("Failed to retrieve server-class computers from the current domain: " + $_.Exception.Message)
    }
}

# Function to display GUI with an improved progress bar
function Show-MDIConfigurationForm {
    # Initialize the form
    $form = New-Object System.Windows.Forms.Form
    $form.Text = "RSOP Audit Policy Mapping Report (current domain)"
    $form.Size = New-Object System.Drawing.Size(600, 530)
    $form.StartPosition = "CenterScreen"

    # Label for server selection
    $labelServer = New-Object System.Windows.Forms.Label
    $labelServer.Text = "Select Server:"
    $labelServer.Location = New-Object System.Drawing.Point(10, 20)
    $labelServer.Size = New-Object System.Drawing.Size(100, 20)
    $form.Controls.Add($labelServer)

    # Dropdown for server selection
    $comboBoxServer = New-Object System.Windows.Forms.ComboBox
    $comboBoxServer.Location = New-Object System.Drawing.Point(120, 20)
    $comboBoxServer.Size = New-Object System.Drawing.Size(450, 20)
    $comboBoxServer.DropDownStyle = 'DropDownList'

    # Populate the dropdown with sorted server names
    try {
        $servers = @(Get-AllMachineServers)
    } catch {
        Handle-Error $_.Exception.Message
        return
    }
    if ($servers.Count -eq 0) {
        Handle-Error "No server-class computers retrieved from the current domain. The script will exit."
        return
    }
    $comboBoxServer.Items.AddRange($servers)
    $comboBoxServer.SelectedIndex = 0  # Select the first server by default
    $form.Controls.Add($comboBoxServer)

    # Progress Bar
    $progressBar = New-Object System.Windows.Forms.ProgressBar
    $progressBar.Location = New-Object System.Drawing.Point(10, 60)
    $progressBar.Size = New-Object System.Drawing.Size(560, 25)
    $progressBar.Style = 'Continuous'
    $form.Controls.Add($progressBar)

    # Label for Progress
    $labelProgress = New-Object System.Windows.Forms.Label
    $labelProgress.Text = "Progress:"
    $labelProgress.Location = New-Object System.Drawing.Point(10, 90)
    $labelProgress.Size = New-Object System.Drawing.Size(100, 20)
    $form.Controls.Add($labelProgress)

    # TextBox for Progress Details
    $textBoxProgress = New-Object System.Windows.Forms.TextBox
    $textBoxProgress.Location = New-Object System.Drawing.Point(10, 120)
    $textBoxProgress.Size = New-Object System.Drawing.Size(560, 250)
    $textBoxProgress.Multiline = $true
    $textBoxProgress.ScrollBars = 'Vertical'
    $textBoxProgress.ReadOnly = $true
    $form.Controls.Add($textBoxProgress)

    # Generate Report Button
    $buttonGenerate = New-Object System.Windows.Forms.Button
    $buttonGenerate.Text = "Generate Audit Report"
    $buttonGenerate.Location = New-Object System.Drawing.Point(10, 430)
    $buttonGenerate.Size = New-Object System.Drawing.Size(560, 30)
    $form.Controls.Add($buttonGenerate)

    # Event Handler for Button Click
    $buttonGenerate.Add_Click({
            $selectedServer = $comboBoxServer.SelectedItem
            if (-not $selectedServer) {
                [System.Windows.Forms.MessageBox]::Show("Please select a server to proceed.", "Input Error", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Error)
                return
            }

            # Disable UI elements during processing
            $buttonGenerate.Enabled = $false
            $comboBoxServer.Enabled = $false

            # Initialize Progress Bar and TextBox
            $progressBar.Minimum = 0
            $progressBar.Maximum = 100
            $progressBar.Value = 0
            $textBoxProgress.Clear()

            # Start Processing in a Background Job to Keep UI Responsive
            $job = Start-Job -ScriptBlock {
                param($ServerName, $CsvPath, $LogPath, $rsopDir)

                # Define Progress Bar sections (20% for each of 5 steps)
                function Update-Progress {
                    param ($Section)
                    Write-Output ("PROGRESS:" + ($Section * 20))
                }

                # Define Parse-GPOsForAuditPolicies function inside the job
                function Parse-GPOsForAuditPolicies {
                    param (
                        [Parameter(Mandatory = $true)][string]$GpoXmlPath
                    )

                    # Only policy objects are returned on the success stream.
                    # Invalid XML and unrecognized policy schemas are distinct failures.
                    [xml]$gpoXml = Get-Content -LiteralPath $GpoXmlPath -Raw -ErrorAction Stop
                    $namespaceManager = New-Object System.Xml.XmlNamespaceManager($gpoXml.NameTable)
                    $namespaceManager.AddNamespace("q1", "http://www.microsoft.com/GroupPolicy/Types")
                    $policies = @()
                    $auditPolicyNodes = $gpoXml.SelectNodes("//q1:Policy/q1:PolicySettings/q1:PolicySetting", $namespaceManager)
                    if ($null -eq $auditPolicyNodes -or $auditPolicyNodes.Count -eq 0) {
                        throw "No recognized policy nodes in RSOP XML; effective audit state is unknown."
                    }

                    foreach ($policyNode in $auditPolicyNodes) {
                        $policyNameNode = $policyNode.SelectSingleNode("q1:Name", $namespaceManager)
                        if ($null -eq $policyNameNode -or [string]::IsNullOrWhiteSpace($policyNameNode.InnerText)) {
                            throw "Unrecognized RSOP policy node without a policy name; report is incomplete."
                        }
                        $gpoNameNode = $policyNode.ParentNode.ParentNode.SelectSingleNode("q1:GPOName", $namespaceManager)
                        $gpoName = if ($gpoNameNode) { $gpoNameNode.InnerText } else { $null }
                        $policies += [PSCustomObject]@{
                            PolicyName = $policyNameNode.InnerText
                            GPOName = $gpoName
                        }
                    }
                    return $policies
                }

                # Function to generate RSOP report
                function Generate-RSOPReport {
                    param (
                        [string]$ServerName,
                        [string]$RsopXmlPath
                    )
                    try {
                        Write-Output ("[INFO] Generating RSOP report for server ${ServerName}...")
                        Get-GPResultantSetOfPolicy -Computer $ServerName -ReportType Xml -Path $RsopXmlPath -ErrorAction Stop | Out-Null
                        Write-Output ("[INFO] RSOP report generated at ${RsopXmlPath}.")
                    } catch {
                        $errorMessage = $_.Exception.Message
                        Write-Output ("[ERROR] Failed to generate RSOP report for ${ServerName}: ${errorMessage}")
                        throw
                    }
                }

                # Start Processing
                Write-Output ("[INFO] Starting audit report generation for server: ${ServerName}.")

                # Define CSV Output Path with timestamp to prevent overwriting
                $timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'
                $csvOutputPath = $CsvPath.Replace('.csv', "_${timestamp}.csv")

                # Define RSOP XML path within RSOP reports directory
                $rsopXmlPath = Join-Path $rsopDir "RSOP_${ServerName}_$timestamp.xml"

                # Step 1: Generate RSOP report
                try {
                    Generate-RSOPReport -ServerName $ServerName -RsopXmlPath $rsopXmlPath
                    Update-Progress -Section 1
                } catch {
                    Write-Output ("[ERROR] An error occurred during RSOP report generation.")
                    throw
                }

                # Step 2: Parse RSOP report
                try {
                    $auditPolicies = @(Parse-GPOsForAuditPolicies -GpoXmlPath $rsopXmlPath)
                    Write-Output ("[INFO] Found " + $auditPolicies.Count + " recognized policy nodes in GPO XML.")
                } catch {
                    Write-Output ("[ERROR] RSOP parse incomplete for ${ServerName}: " + $_.Exception.Message)
                    throw
                }
                Update-Progress -Section 2
                $collectedAtUtc = [DateTime]::UtcNow.ToString("o")

                # Step 3: Define required policies with categories and EventIDs
                $RequiredPolicies = @(
                    @{ Category = "Account Logon"; Policy = "Audit Credential Validation"; EventIDs = @(4776, 4625) },
                    @{ Category = "Account Management"; Policy = "Audit Security Group Management"; EventIDs = @(4728, 4729, 4732, 4733) },
                    @{ Category = "Logon/Logoff"; Policy = "Audit Logon"; EventIDs = @(4624, 4625, 4648) },
                    @{ Category = "Object Access"; Policy = "Audit File System"; EventIDs = @(4663, 4656) },
                    @{ Category = "Privilege Use"; Policy = "Audit Sensitive Privilege Use"; EventIDs = @(4672) },
                    @{ Category = "Policy Change"; Policy = "Audit Policy Change"; EventIDs = @(4719, 4907) }
                )
                Update-Progress -Section 3

                # Step 4: Process policies and create CSV data
                $csvData = @()
                foreach ($requiredPolicy in $RequiredPolicies) {
                    $Category = $requiredPolicy.Category
                    $PolicyName = $requiredPolicy.Policy
                    $EventIDs = $requiredPolicy.EventIDs -join ", "

                    # Check if the required policy exists in RSOP
                    $foundPolicy = @($auditPolicies | Where-Object { $_.PolicyName -eq $PolicyName })

                    # A policy-name/GPO-name mapping is not proof of effective audit state.
                    # Do not mark absent or ambiguous evidence as disabled or configured.
                    if ($foundPolicy.Count -eq 0) {
                        $GpoName = "Not observed"
                        $status = "NotObserved"
                    } elseif ($foundPolicy.Count -gt 1) {
                        $GpoName = (@($foundPolicy | ForEach-Object GPOName | Where-Object { $_ } | Sort-Object -Unique) -join "; ")
                        $status = "AmbiguousGpoMapping"
                    } elseif ([string]::IsNullOrWhiteSpace($foundPolicy[0].GPOName) -or $foundPolicy[0].GPOName -eq "Not Configured") {
                        $GpoName = "Unknown"
                        $status = "GpoMappingUnavailable"
                    } else {
                        $GpoName = $foundPolicy[0].GPOName
                        $status = "GpoMappingObserved"
                    }

                    $csvData += [PSCustomObject]@{
                        Category = $Category
                        Policy = $PolicyName
                        EventIDs = $EventIDs
                        ConfiguredByGPO = $GpoName
                        Status = $status
                        Server = $ServerName
                        CollectedAtUtc = $collectedAtUtc
                        EvidenceScope = "RSOP policy/GPO-name mapping only; effective audit state not verified"
                    }

                    if ($foundPolicy) {
                        Write-Output ("[INFO] Policy ${PolicyName} processed successfully.")
                    } else {
                        Write-Output ("[WARNING] Policy ${PolicyName} not found in RSOP.")
                    }
                }
                Update-Progress -Section 4

                # Step 5: Export CSV
                try {
                    $csvData | Export-Csv -LiteralPath $csvOutputPath -NoTypeInformation -Encoding UTF8 -Force -ErrorAction Stop | Out-Null
                    Write-Output ("[INFO] CSV report saved to ${csvOutputPath}.")
                    Update-Progress -Section 5
                } catch {
                    $errorMessage = $_.Exception.Message
                    Write-Output ("[ERROR] Failed to save CSV report to ${csvOutputPath}: ${errorMessage}")
                    throw
                }

                # Final Progress Update
                Write-Output ("PROGRESS:100")
                Write-Output ("[INFO] CSV report successfully saved to ${csvOutputPath}.")
                Write-Output ("RESULT:" + $csvOutputPath)
            } -ArgumentList $selectedServer, $csvPath, $logPath, $rsopDir

            # Monitor incremental job output; keep a separate machine-readable result.
            $csvPathExtract = $null
            while ($true) {
                $jobState = $job.State
                $jobOutput = Receive-Job -Job $job -ErrorAction SilentlyContinue

                foreach ($line in $jobOutput) {
                    if ($line -match "^RESULT:(.+)$") {
                        $csvPathExtract = $matches[1]
                        continue
                    }
                    # Update progress for specific steps
                    if ($line -match "^\[INFO\] Starting audit report generation for server:") {
                        $form.Invoke([Action] {
                                $progressBar.Value = 20  # Step 1 - Starting audit report generation
                            }) | Out-Null
                    } elseif ($line -match "^\[INFO\] RSOP report generated at") {
                        $form.Invoke([Action] {
                                $progressBar.Value = 40  # Step 2 - RSOP report generation completed
                            }) | Out-Null
                    } elseif ($line -match "^\[INFO\] Found [0-9]+ recognized policy nodes in GPO XML\.") {
                        $form.Invoke([Action] {
                                $progressBar.Value = 60  # Step 3 - Parsing audit policies completed
                            }) | Out-Null
                    } elseif ($line -match "^\[INFO\] CSV report saved to") {
                        $form.Invoke([Action] {
                                $progressBar.Value = 80  # Step 4 - CSV report processing completed
                            }) | Out-Null
                    }

                    # Display progress messages in the TextBox
                    if ($line -match "^\[.*\]") {
                        $lineContent = $line
                        $form.Invoke([Action] {
                                $textBoxProgress.AppendText($lineContent + "`r`n")
                                $textBoxProgress.ScrollToCaret()
                            }) | Out-Null

                        # Also log the message
                        $messageTypeMatch = $line -match "^\[(INFO|ERROR|WARNING)\]"
                        if ($messageTypeMatch) {
                            $messageType = $matches[1]
                            Log-Message -Message ($line -replace "^\[.*?\] ", "") -MessageType $messageType
                        } else {
                            Log-Message -Message ($line -replace "^\[.*?\] ", "") -MessageType "INFO"
                        }
                    }
                }

                # Break out of loop once the job is completed
                if ($jobState -eq 'Completed' -or $jobState -eq 'Failed' -or $jobState -eq 'Stopped') {
                    break
                }

                Start-Sleep -Milliseconds 500
            }

            Remove-Job -Job $job -ErrorAction SilentlyContinue
            # Success requires a completed job and the exact reported file.
            if ($jobState -eq 'Completed' -and $csvPathExtract -and (Test-Path -LiteralPath $csvPathExtract -PathType Leaf)) {
                $form.Invoke([Action] {
                        $progressBar.Value = 100
                        [System.Windows.Forms.MessageBox]::Show(
                            "RSOP mapping report saved to: `n${csvPathExtract}`nEffective audit state is not verified.",
                            "Report saved",
                            [System.Windows.Forms.MessageBoxButtons]::OK,
                            [System.Windows.Forms.MessageBoxIcon]::Information
                        )
                    }) | Out-Null
            } else {
                Handle-Error "The RSOP mapping report did not complete successfully. See the progress messages and logs."
            }

            # Enable UI elements after processing
            $form.Invoke([Action] {
                    $buttonGenerate.Enabled = $true
                    $comboBoxServer.Enabled = $true
                }) | Out-Null
        })

    # Show the form (Start the UI)
    [void]$form.ShowDialog()
}

# Start the GUI
Show-MDIConfigurationForm

# End of script
