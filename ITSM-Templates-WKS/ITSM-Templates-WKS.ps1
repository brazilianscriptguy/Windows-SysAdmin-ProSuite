#requires -Version 5.1
<#
.SYNOPSIS
    BrazilianScriptGuy workstation provisioning console (US English).
.DESCRIPTION
    Local console with phase-aware gates, explicit application confirmation,
    hostname preparation, controlled restart and operational evidence.
#>
[CmdletBinding()]
param([string]$ProfilePath=$env:ITSM_WKS_PROFILE)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'Assets\Scripts\Common\ITSM-Templates-WKS.psm1') -Force
Assert-WksAdministrator
if ($ProfilePath) { $env:ITSM_WKS_PROFILE=(Resolve-Path -LiteralPath $ProfilePath).Path; $env:ITSM_WKS_PROFILE_SHA256='' }
Invoke-WksChild 'Assets\Scripts\Validation\Test-ITSMTemplatesPackage.ps1'
if ($env:ITSM_WKS_PROFILE) { Initialize-WksRunProfile }
$null=Get-WksProfile
Add-Type -AssemblyName System.Windows.Forms,System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
$form=New-Object Windows.Forms.Form
$form.Text='BrazilianScriptGuy | ITSM-Templates-WKS'
$form.Size=[Drawing.Size]::new(1040,700)
$form.MinimumSize=$form.Size
$form.AutoScaleMode='Dpi'
$form.StartPosition='CenterScreen'
$form.Font=[Drawing.Font]::new('Segoe UI',10)
$header=New-Object Windows.Forms.Label
$header.Text='Workstation Standardization | Operator Console'
$header.Font=[Drawing.Font]::new('Segoe UI',16,[Drawing.FontStyle]::Bold)
$header.SetBounds(20,15,970,38)
$form.Controls.Add($header)
$status=New-Object Windows.Forms.Label
$status.SetBounds(20,60,970,65)
$form.Controls.Add($status)
$name=New-Object Windows.Forms.TextBox
$name.SetBounds(20,135,200,28)
$form.Controls.Add($name)
function Add-Button([string]$Text,[int]$X,[int]$Y,[int]$Width,[scriptblock]$Handler) {
    $b=New-Object Windows.Forms.Button
    $b.Text=$Text; $b.SetBounds($X,$Y,$Width,36); $b.Add_Click($Handler)
    $form.Controls.Add($b)
    return $b
}
$output=New-Object Windows.Forms.TextBox
$output.Multiline=$true; $output.ReadOnly=$true; $output.ScrollBars='Both'; $output.WordWrap=$false
$output.Font=[Drawing.Font]::new('Consolas',10)
$output.SetBounds(20,270,980,340); $output.Anchor='Top,Bottom,Left,Right'
$form.Controls.Add($output)
$script:preflight=$false
$script:converged=$false
$script:postflight=$false
function Refresh-State {
    $cs=Get-CimInstance Win32_ComputerSystem
    $configured=(Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName').ComputerName
    $status.Text="Active hostname: $env:COMPUTERNAME | Configured: $configured`r`nDomain/workgroup: $($cs.Domain) | Joined: $($cs.PartOfDomain)"
    $rename.Enabled=(-not $cs.PartOfDomain -and [bool]$env:ITSM_WKS_PROFILE)
    $restart.Enabled=(-not $cs.PartOfDomain -and $script:converged -and $configured -ine $env:COMPUTERNAME)
    $pre.Enabled=-not $cs.PartOfDomain
    $apply.Enabled=(-not $cs.PartOfDomain -and $script:preflight -and [bool]$env:ITSM_WKS_PROFILE)
    $validate.Enabled=-not $cs.PartOfDomain
    $post.Enabled=$cs.PartOfDomain
    $postApply.Enabled=($cs.PartOfDomain -and $script:postflight -and [bool]$env:ITSM_WKS_PROFILE)
}
function Run-Action([string]$Path,[string[]]$Arguments=@()) {
    $form.UseWaitCursor=$true
    $output.AppendText("`r`n--- $Path ---`r`n")
    try {
        $lines=@(& (Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe') -NoProfile -NonInteractive -File (Join-Path $PSScriptRoot $Path) @Arguments 2>&1)
        $code=$LASTEXITCODE
        foreach ($line in $lines) { $output.AppendText(([string]$line)+"`r`n") }
        $output.AppendText("Exit code: $code`r`n")
        return ($code -eq 0)
    } catch { $output.AppendText($_.Exception.Message+"`r`n"); return $false }
    finally { $form.UseWaitCursor=$false }
}
function Confirm-Action([string]$Message) {
    [Windows.Forms.MessageBox]::Show($Message,'Confirm workstation change','YesNo','Warning') -eq 'Yes'
}
$rename=Add-Button 'Prepare hostname' 230 130 190 {
    if (Confirm-Action 'Prepare hostname without restarting?') {
        $script:converged=$false
        $null=Run-Action 'Assets\Scripts\ComputerName\Set-PreDomainComputerName.ps1' @('-NewComputerName',$name.Text.Trim())
        Refresh-State
    }
}
$restart=Add-Button 'Restart / validate name' 430 130 220 {
    if ($script:converged -and (Confirm-Action 'Restart the workstation now? Save work first.')) { Restart-Computer }
}
$pre=Add-Button '1. Pre-domain check' 20 180 190 { $script:preflight=Run-Action 'BeforeJoinDomain\Test-ITSMTemplates-PreDomain.ps1'; Refresh-State }
$apply=Add-Button '2. Apply pre-domain' 220 180 190 {
    if (Confirm-Action 'Apply the reviewed profile to this workstation?') {
        $script:converged=$false
        $script:preflight=$false
        $null=Run-Action 'BeforeJoinDomain\Invoke-ITSMTemplates-PreDomain.ps1' @('-Apply')
        Refresh-State
    }
}
$validate=Add-Button '3. Convergence check' 420 180 190 { $script:converged=Run-Action 'BeforeJoinDomain\Test-ITSMTemplates-PreDomainConvergence.ps1'; Refresh-State }
$post=Add-Button '4. Post-domain check' 620 180 190 { $script:postflight=Run-Action 'AfterJoinDomain\Test-ITSMTemplates-PostDomain.ps1'; Refresh-State }
$postApply=Add-Button '5. Apply post-domain' 820 180 180 {
    if (Confirm-Action 'Refresh DNS registration and computer Group Policy?') {
        $script:postflight=$false
        $null=Run-Action 'AfterJoinDomain\Invoke-ITSMTemplates-PostDomain.ps1' @('-Apply'); Refresh-State
    }
}
$null=Add-Button 'Refresh state' 20 225 150 { Refresh-State }
$null=Add-Button 'Open logs' 180 225 145 {
    $logs=Join-Path (Get-WksState) 'Logs'; if (Test-Path -LiteralPath $logs) { Start-Process explorer.exe $logs }
}
$null=Add-Button 'Copy evidence' 335 225 150 { if ($output.Text) { [Windows.Forms.Clipboard]::SetText($output.Text) } }
Refresh-State
[void]$form.ShowDialog()
