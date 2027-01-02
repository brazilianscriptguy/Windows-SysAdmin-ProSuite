#requires -Version 5.1
<#
Synthetic tests for selected read-only inventory/report functions. Only functions
explicitly extracted from the AST are invoked; AD and network calls are replaced
with local synthetic providers, and no GUI entry point is invoked.
#>
[CmdletBinding()]
param([Parameter(Mandatory)][string]$SourceDirectory)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Join-Path $env:TEMP ('ad-inventory-fixture-' + [guid]::NewGuid().ToString('N'))

function Test-Condition {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) { throw $Message }
}

function Get-SourceFunction {
    param([string]$File, [string]$Name)
    $tokens = $null; $errors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $SourceDirectory $File), [ref]$tokens, [ref]$errors)
    Test-Condition ($errors.Count -eq 0) "Parser failed: $File"
    $node = $ast.Find({
        param($n)
        $n -is [System.Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -eq $Name
    }, $true)
    Test-Condition ($null -ne $node) "Missing function: $Name"
    $node.Extent.Text
}

foreach ($f in @('Inventory-ADMemberServers.ps1','Inventory-ADGroups-their-Members.ps1','Inventory-ADUserLastLogon.ps1')) {
    $tokens = $null; $errors = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile((Join-Path $SourceDirectory $f), [ref]$tokens, [ref]$errors)
    Test-Condition ($errors.Count -eq 0) "Parser failed: $f"
}

. ([scriptblock]::Create((Get-SourceFunction 'Inventory-ADComputers-by-Domain.ps1' 'Invoke-Inventory')))
. ([scriptblock]::Create((Get-SourceFunction 'Inventory-ADComputers-by-Domain.ps1' 'Export-Inventory')))
. ([scriptblock]::Create((Get-SourceFunction 'Inventory-ADComputers-by-Domain.ps1' 'Write-TextFile')))
. ([scriptblock]::Create((Get-SourceFunction 'Inventory-ADUserAttributes.ps1' 'Export-ADUserAttributes')))

# Mock providers only. The function names match the calls made by the extracted
# read-only functions. A real AD module is neither imported nor used.
function Get-Domains {
    param([string]$RequestedScope,[string]$RequestedDomain)
    @('alpha.example.invalid','empty.example.invalid','failed.example.invalid','partial.example.invalid')
}
function Get-ComputerClass {
    param([string]$OperatingSystem)
    if ($OperatingSystem -eq 'SYNTHETIC-ERROR') { throw 'Synthetic row-processing failure' }
    'Workstations'
}
function Get-ParentPath { param([string]$DN) 'OU=Synthetic,DC=example,DC=invalid' }
function Write-AuditLog { param([string]$Message,[string]$Level) }
function Log-Message { param([string]$Message,[string]$Severity) }
function Resolve-ComputerIPv4 {
    param([string]$FQDN,[string]$ADIPv4,[bool]$DoResolve)
    if ($DoResolve) { throw 'DNS is not allowed in this synthetic test' }
    [pscustomobject]@{IPv4='';Source='NotResolved'}
}
function Test-ComputerICMP { throw 'ICMP is not allowed in this synthetic test' }
function Get-ADComputer {
    [CmdletBinding()]
    param([string]$Server,[string]$Filter,[int]$ResultPageSize,[object]$ResultSetSize,[string[]]$Properties)
    Test-Condition ($Properties -contains 'ObjectGUID') 'Inventory did not request stable identity.'
    if ($Server -eq 'failed.example.invalid') { throw 'Synthetic unavailable domain' }
    if ($Server -eq 'empty.example.invalid') { return }
    $id = if ($Server -eq 'alpha.example.invalid') { '00000000-0000-0000-0000-000000000001' } else { '00000000-0000-0000-0000-000000000002' }
    [pscustomobject]@{
        Name='SYNTHETIC'; DNSHostName="fixture.$Server"; IPv4Address=''; Enabled=$true
        OperatingSystem='Windows 11'; OperatingSystemVersion='synthetic'
        LastLogonDate=$null; PasswordLastSet=$null; whenCreated=$null; whenChanged=$null
        DistinguishedName="CN=fixture,DC=$($Server.Split('.')[0]),DC=example,DC=invalid"
        ObjectGUID=[guid]$id
    }
    if ($Server -eq 'partial.example.invalid') {
        [pscustomobject]@{OperatingSystem='SYNTHETIC-ERROR'}
    }
}
function Get-ADUser {
    [CmdletBinding()]
    param([string]$LDAPFilter,[string[]]$Properties,[string]$Server)
    Test-Condition ($Properties -contains 'ObjectGUID') 'User inventory did not request stable identity.'
    if ($Server -eq 'empty.example.invalid') { return }
    if ($Server -eq 'failed.example.invalid') { throw 'Synthetic denied query' }
    [pscustomobject]@{
        SamAccountName='fixture-user'
        ObjectGUID=[guid]'00000000-0000-0000-0000-000000000003'
        DistinguishedName='CN=fixture,DC=alpha,DC=example,DC=invalid'
    }
}
$ResultPageSize = 100

try {
    $data = Invoke-Inventory -SelectedScope Forest -Type All -State All -DNS $false -Ping $false -Timeout 100
    Test-Condition (@($data.Rows).Count -eq 2) 'Expected two synthetic records.'
    Test-Condition (@($data.Errors).Count -eq 2) 'Expected failed and partial domain evidence.'
    $status = @{}; foreach($row in $data.DomainStatus) { $status[$row.Domain] = $row }
    Test-Condition ($status['alpha.example.invalid'].Status -eq 'Success') 'Success classification incorrect.'
    Test-Condition ($status['empty.example.invalid'].Status -eq 'Empty' -and $status['empty.example.invalid'].SelectedCount -eq 0) 'Empty classification incorrect.'
    Test-Condition ($status['failed.example.invalid'].Status -eq 'Failed' -and $null -eq $status['failed.example.invalid'].SelectedCount) 'Failed must not claim zero.'
    Test-Condition ($status['partial.example.invalid'].Status -eq 'Partial' -and $status['partial.example.invalid'].SelectedCount -eq 1) 'Partial records lost.'
    Export-Inventory -Inventory $data -TargetDirectory $root
    $records = @(Import-Csv -LiteralPath (Join-Path $root 'Forest-Computers-Detailed.csv'))
    $domainStatus = @(Import-Csv -LiteralPath (Join-Path $root 'Domain-Status.csv'))
    Test-Condition ($records.Count -eq 2 -and @($records | Where-Object { -not $_.ObjectGUID }).Count -eq 0) 'Stable IDs missing from CSV.'
    Test-Condition ($domainStatus.Count -eq 4) 'Expected all four domain outcomes.'
    $failed = @($domainStatus | Where-Object Status -eq 'Failed')
    Test-Condition ($failed.Count -eq 1 -and [string]::IsNullOrEmpty($failed[0].SelectedCount)) 'Failed CSV count must remain blank.'

    $userReport = Join-Path $root 'users.csv'
    Test-Condition (Export-ADUserAttributes -Attributes @('SamAccountName') -DomainFQDN 'alpha.example.invalid' -OutputPath $userReport -UserStatus Enabled -IncludeInetOrgPerson $false) 'Synthetic user export failed.'
    $rows = @(Import-Csv -LiteralPath $userReport)
    Test-Condition ($rows.Count -eq 1 -and $rows[0].Domain -eq 'alpha.example.invalid' -and $rows[0].ObjectGUID) 'User provenance or identity missing.'
    $emptyReport = Join-Path $root 'empty-users.csv'
    Test-Condition (Export-ADUserAttributes -Attributes @('SamAccountName') -DomainFQDN 'empty.example.invalid' -OutputPath $emptyReport -UserStatus Disabled -IncludeInetOrgPerson $false) 'Empty source should be a valid empty export.'
    Test-Condition ((Get-Content -LiteralPath $emptyReport -Raw).Contains('"Domain","ObjectGUID","DistinguishedName"')) 'Empty export missing headers.'
    $failedReport = Join-Path $root 'denied-users.csv'
    Test-Condition (-not (Export-ADUserAttributes -Attributes @('SamAccountName') -DomainFQDN 'failed.example.invalid' -OutputPath $failedReport -UserStatus Enabled -IncludeInetOrgPerson $false)) 'Failed query masqueraded as an empty success.'
    Test-Condition (-not (Test-Path -LiteralPath $failedReport)) 'Denied query wrote a success artifact.'
    Write-Output 'PASS: synthetic computer success/empty/failed/partial outcomes, stable IDs, and user provenance/empty/denied report evidence.'
}
finally {
    if (Test-Path -LiteralPath $root) { Remove-Item -LiteralPath $root -Recurse -Force -ErrorAction Stop }
}
