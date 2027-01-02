# Cross-domain inventory report contract

[![AD Management](https://img.shields.io/badge/AD%20Management-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../README.md) [![Issue 122](https://img.shields.io/badge/Issue%20122-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/122) [![Operational Validation](https://img.shields.io/badge/Operational%20Validation-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../../../.github/OPERATIONAL-VALIDATION.md)

## Scope

Use this additive **offline contract** to reconcile sanitized collector exports from authorized lab runs. Preserve raw local source artifacts unchanged; never claim that a normalized report represents the actual forest until local counts and permissions have been independently verified. No AD calls or source file modifications are made by the contract validator.

Supply two UTF-8 CSV tables with precisely the headers below. The operator explicitly maps legacy output fields and source domains; the validator does not guess domain names, invent GUIDs or collect data.

## Collection status

`runs.csv`

```csv
RunId,CollectedAtUtc,Collector,SourceDomain,RecordType,Status,ExpectedCount,ObservedCount,ErrorCode
demo-run,2027-01-02T00:00:00Z,computers,alpha.example.invalid,Computer,Success,2,2,
demo-run,2027-01-02T00:00:00Z,computers,beta.example.invalid,Computer,Empty,0,0,
demo-run,2027-01-02T00:00:00Z,computers,missing.example.invalid,Computer,Failed,,,LAB_UNREACHABLE
demo-run,2027-01-02T00:00:00Z,computers,partial.example.invalid,Computer,Partial,3,1,LAB_PARTIAL
```

- **Success:** positive observed count; all expected records accounted for when independently known; no error.
- **Empty:** query completed, observed zero; not an error.
- **Failed:** no trustworthy observed count (blank, never zero); a sanitized error code is required.
- **Partial:** some trustworthy observations, known observed count, and explicit error/limitation code.
- Expected count may be blank when an independent count is unavailable. Do not infer it from the collector being validated.

Key: run, collector, explicit source domain, record type. Timestamps must be UTC. One summary per key; exact repeated summaries are deduplicated, conflicting ones rejected.

## Records

`records.csv`

```csv
RunId,Collector,SourceDomain,RecordType,RecordId,SourceArtifact,SourceRow
demo-run,computers,alpha.example.invalid,Computer,fixture-001,synthetic.csv,1
demo-run,computers,alpha.example.invalid,Computer,fixture-002,synthetic.csv,2
demo-run,computers,partial.example.invalid,Computer,fixture-001,partial.csv,1
```

Use ObjectGUID where available, or an explicitly documented stable pseudonym. A distinguished name may identify an object within a single captured snapshot; it is not immutable across moves/renames. Use group-and-member composite identity for membership rows. Never derive stable identity from a display name or account name alone. If stable identity or source domain cannot be established, omit that row from the canonical record set and document the gap as partial/failed rather than inventing an ID.

Every record needs its matching collection status, a safe relative source-artifact reference, and a positive source row number. Exact duplicates are counted once; conflicting records, orphan rows, and count mismatches are rejected. Different source domains remain distinct even when display names or synthetic IDs overlap.

## Source mapping and limitations

| Existing collector | Evidence and current limitations |
| --- | --- |
| Inventory-ADComputers-by-Domain.ps1 | Domain, detailed CSV, DN, error report and run manifest. Record the actual query filters and independently reconcile selected counts; OS class is heuristic. ObjectGUID and per-domain Domain-Status.csv preserve stable identity and distinguish Empty/Failed/Partial. |
| Inventory-ADMemberServers.ps1 | Selected-domain CSV; keep domain context explicitly. Discovered domain controllers are excluded; actual role coverage (including read-only DCs) requires lab validation separately from OS-string classification. |
| Inventory-ADUserAttributes.ps1 | Operator-selected attribute columns followed by Domain, ObjectGUID and DistinguishedName; retain identity and domain locally. Enabled/disabled is account status, not activity. Verify inetOrgPerson coverage in the lab. |
| Inventory-ADGroups-their-Members.ps1 | Domain is the group source, not the member source; recursive user-only result, not complete group graph. GroupDN, GroupGUID and UserObjectGUID are appended; selected group identity uses DN rather than display name. Actual GUI and recursive membership behavior still require lab verification. |
| Inventory-ADUserLastLogon.ps1 | Inactive-account filter and replicated LastLogonDate; not exact per-DC last logon. Record threshold and explicit domain. |
| Retrieve-ADDomain-AuditPolicy-Configuration.ps1 | Server, CollectedAtUtc and EvidenceScope distinguish RSOP mapping status from authoritative effective audit success/failure. Record server, selected-domain context, policy category and GPO mapping; confirm actual effective state independently. |
| Retrieve-Elevated-ADForestInfo.ps1 | Selected-domain category/name heuristics, not authoritative privilege or service account enumeration. Treat as category observations; no invented row-level identity. |

Provide explicit external mapping for legacy files where domain or identity is not present in the CSV. Store the raw source hash and the mapping privately with the lab evidence. No real account names, production domain names, personal details or credentials belong in committed fixtures.

## Validate

From the repository root:

```bash
python3 SysAdmin-Tools/ActiveDirectory-Management/Tests/test_ad_report_contract.py
python3 SysAdmin-Tools/ActiveDirectory-Management/Tests/ad_report_contract.py --runs runs.csv --records records.csv
```

The validator prints deterministic JSON; it does not write or overwrite inputs, issue directory queries, or claim runtime acceptance. Synthetic tests cover valid/empty/failed/partial summaries, repeated ordering, duplicates and conflicts, mismatched counts, orphan records, missing provenance, and the CSV entry point. The actual lab collectors and acceptance are tracked in #119, #120, #121 and #123.
