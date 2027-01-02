#requires -Version 5.1
<#
Synthetic fixture only. Loads just the reviewed XML parser function via the
PowerShell AST; does not invoke either GUI script, RSOP, or real AD.
Pass the folder containing both candidate PowerShell scripts.
#>
param([Parameter(Mandatory = $true)][string]$SourceDirectory)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Test-Assertion {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) { throw $Message }
}

$parserErrors = $null
$tokens = $null
$policyPath = Join-Path $SourceDirectory 'Retrieve-ADDomain-AuditPolicy-Configuration.ps1'
$policyAst = [System.Management.Automation.Language.Parser]::ParseFile($policyPath, [ref]$tokens, [ref]$parserErrors)
Test-Assertion ($parserErrors.Count -eq 0) 'RSOP script has parser errors.'
$parserFunction = $policyAst.Find({
    param($node)
    $node -is [System.Management.Automation.Language.FunctionDefinitionAst] -and $node.Name -eq 'Parse-GPOsForAuditPolicies'
}, $true)
Test-Assertion ($null -ne $parserFunction) 'RSOP parser definition not found.'
. ([scriptblock]::Create($parserFunction.Extent.Text))

$parserErrors = $null
$tokens = $null
$elevatedPath = Join-Path $SourceDirectory 'Retrieve-Elevated-ADForestInfo.ps1'
[void][System.Management.Automation.Language.Parser]::ParseFile($elevatedPath, [ref]$tokens, [ref]$parserErrors)
Test-Assertion ($parserErrors.Count -eq 0) 'Elevated-domain script has parser errors.'

$fixture = Join-Path ([IO.Path]::GetTempPath()) ('ad-report-synthetic-' + [guid]::NewGuid().ToString('n') + '.xml')
try {
    # Synthetic legacy XPath fixture; not evidence that production RSOP
    # emits this namespace/layout. No real domain data is used.
    $xml = @'
<Root xmlns="http://www.microsoft.com/GroupPolicy/Types">
    <Policy><GPOName>Synthetic GPO A</GPOName><PolicySettings>
        <PolicySetting><Name>Audit Logon</Name></PolicySetting>
    </PolicySettings></Policy>
    <Policy><GPOName>Synthetic GPO B</GPOName><PolicySettings>
        <PolicySetting><Name>Audit Logon</Name></PolicySetting>
    </PolicySettings></Policy>
    <Policy><PolicySettings>
        <PolicySetting><Name>Audit File System</Name></PolicySetting>
    </PolicySettings></Policy>
</Root>
'@
    [IO.File]::WriteAllText($fixture, $xml)
    $parsed = @(Parse-GPOsForAuditPolicies -GpoXmlPath $fixture)
    Test-Assertion ($parsed.Count -eq 3) 'Expected three mapping objects, not diagnostics.'
    Test-Assertion (@($parsed | Where-Object { $_ -is [string] }).Count -eq 0) 'Diagnostics leaked into parser output.'
    $logon = @($parsed | Where-Object PolicyName -eq 'Audit Logon')
    Test-Assertion ($logon.Count -eq 2) 'Duplicate mapping evidence must remain visible for caller ambiguity handling.'
    Test-Assertion ($logon[0].GPOName -eq 'Synthetic GPO A' -and $logon[1].GPOName -eq 'Synthetic GPO B') 'Synthetic GPO mappings did not parse.'
    $unmapped = @($parsed | Where-Object PolicyName -eq 'Audit File System')
    Test-Assertion ($unmapped.Count -eq 1 -and $null -eq $unmapped[0].GPOName) 'Missing GPO must remain unknown.'

    foreach ($invalidXml in @(
        '<Root/>',
        '<Root>',
        '<Root xmlns="http://www.microsoft.com/GroupPolicy/Types"><Policy><PolicySettings><PolicySetting/></PolicySettings></Policy></Root>'
    )) {
        [IO.File]::WriteAllText($fixture, $invalidXml)
        $failed = $false
        try { $null = Parse-GPOsForAuditPolicies -GpoXmlPath $fixture } catch { $failed = $true }
        Test-Assertion $failed 'Empty, malformed or unnamed policy node XML must fail rather than infer missing state.'
    }
    [IO.File]::Delete($fixture)
    $failed = $false
    try { $null = Parse-GPOsForAuditPolicies -GpoXmlPath $fixture } catch { $failed = $true }
    Test-Assertion $failed 'Missing XML file must fail.'

    Write-Output 'PASS: synthetic typed XML parsing, duplicate/missing mapping, malformed/missing/unsupported XML; no GUI, RSOP or AD execution.'
}
finally {
    if (Test-Path -LiteralPath $fixture -PathType Leaf) {
        [IO.File]::Delete($fixture)
    }
}
