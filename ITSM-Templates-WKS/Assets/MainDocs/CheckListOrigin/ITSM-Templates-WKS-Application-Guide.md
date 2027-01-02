# ITSM-Templates-WKS — Application Guide

**2027 Public US-English Edition | Revision 2027.02 | January 1, 2027**

[![Publication PDF](https://img.shields.io/badge/Publication%20PDF-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](JANUARY-01-2027-ITSM-Templates%20Application%20Guide%20for%20Windows%2010%20and%2011.pdf) [![Editable DOCX](https://img.shields.io/badge/Editable%20DOCX-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](JANUARY-01-2027-ITSM-Templates%20Application%20Guide%20for%20Windows%2010%20and%2011.docx) [![Operational checklist](https://img.shields.io/badge/Operational%20checklist-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](ITSM-Templates-WKS-Operational-Checklist.md)

> **Current candidate:** read the [![2027.03 operational addendum](https://img.shields.io/badge/2027.03%20operational%20addendum-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../2027-03-Remediation-Addendum.md) before executing any procedure.

> GitHub-readable companion to the reconciled 37-page guide. Pilot validation remains required. Organization-specific production values are excluded.

## UNIT I – Foundations and Prerequisites for the ITSM-Templates-WKS Standard

The standard defines the repeatable preparation, configuration, integration and acceptance of enterprise workstations. It is intended for authorized service desk personnel and infrastructure owners. A successful domain join is not sufficient evidence of a standardized workstation. Complete each prerequisite, retain evidence, and stop when a required control fails.

### 1. Operational responsibilities

| Responsible area | Responsibility |
| --- | --- |
| IT Service Desk – L1 | Execute the approved launcher workflow, verify every gate, collect evidence, and report exceptions. Do not edit scripts or directly execute internal components. |
| IT Service Desk – L2 / coordinator | Approve the device preparation, confirm local recovery, troubleshoot failures, review the operational checklist and authorize handoff. |
| Identity and directory services | Approve computer naming, destination OU, delegated domain join, AD Sites and Services, secure channel, AD DNS and object lifecycle. |
| Network infrastructure | Approve the switch/VLAN, DHCP scopes and reservations, routing, DNS and time infrastructure. Coordinate printers and dedicated service endpoints. |
| Security and PKI | Approve endpoint protection, trust anchors, secure administration, exception handling and recovery controls. |
| Service owner / asset management | Authorize changes, software and data retention, maintain asset records and accept final compliance evidence. |

### 2. Prerequisites and organizational coordination

1) Obtain the current approved change ticket and asset register. Record the asset identifier, location, user or service owner, hardware type, desired hostname, operating system edition and build, and destination AD domain/OU. Confirm the device is expected to be prepared as a standalone Windows client.

2) Confirm that the approved Windows image has been deployed and that it is supported for the intended servicing lifecycle. If a reference image is cloned, use the supported Sysprep generalization process; do not clone a previously domain-joined endpoint as a production deployment method.

3) Confirm administrator access and test the authorized local recovery account before changing machine identity, firewall, network or policies. Use individual delegated credentials and Windows LAPS where applicable; never distribute a shared default administrator password or store credentials in the package.

4) Provide the directory services team with workstation and printer computer naming records before installation. Ask the directory team to pre-stage objects in the approved OU when required by delegated permissions. Resolve duplicate objects, naming inconsistencies and retained devices before attempting to join.

5) Submit MAC addresses for printers, scanners, biometric terminals and other endpoints requiring predictable connectivity to the network team. Confirm that reservations use an approved services range and that DHCP, VLAN, DNS and AD site/subnet configuration are in place.

6) Confirm any switch, wireless, NAC or addressing requirements with network infrastructure before the cutover. Do not change existing adapter settings, DNS servers or firewall rules simply to bypass a failed preflight.

7) Confirm approved endpoint protection, recovery keys, application installation media and printer administration access. Obtain software only from the organization's Definitive Media Library (DML) or another approved source, not an arbitrary Internet mirror.

8) Verify that any data requiring retention has been backed up and that BitLocker recovery is available through approved processes. Record the backup or recovery checkpoint and confirm that the device can be restored if application fails.

9) Obtain the complete approved release of ITSM-Templates-WKS and the matching manual. The package must be copied to an administrator-controlled local working directory, such as C:\ITSM-Templates-WKS. Do not execute it directly from a ZIP archive, an untrusted removable drive or a network share.

10) Obtain an approved external JSON deployment profile derived from Config\Deployment.example.json. The profile describes environment-specific settings; it must be protected against unauthorized modification and must not contain secrets. The example forest and URLs are placeholders, not production configuration.

11) Verify package provenance, the SHA-256 manifest, administrator-only write access and the organization's script-signing requirements before use. A manifest proves file integrity relative to its contents, not the identity of its publisher. Do not use ExecutionPolicy Bypass or globally change execution policy to make an untrusted download run.

12) Report potential failures and nonconformities through the IT Service Desk. Escalate to the responsible L2 or infrastructure owner when a problem falls outside L1 permissions. The coordinator should review unresolved exceptions at a defined cadence and report trends to management; the organization sets the reporting schedule.

13) Confirm the approved installation and migration form was sent to identity/network owners with the workstation and printer list, intended locations, MAC addresses, reservations and dependencies. Confirm receipt, assigned OU/object names and readiness of any specialized service owners.

14) Ask the L1/L2 coordinator to confirm the standard image and Sysprep generalization were actually used. Verify the OS deployment record rather than relying on a name or label alone.

15) Check the approved DML inventory and availability of supported installation/configuration packages before the technician visits the target location. The network share path is an organization-controlled reference supplied by the coordinator, not a hardcoded public destination.

16) Confirm actual switch/VLAN changes, DHCP scope availability, approved DNS zones and AD site/subnet membership, plus the creation of the appropriate OUs. DNS registration and AD Sites and Services are different controls; do not infer that a DNS record automatically creates a site subnet.

17) Obtain coordination for devices providing time attendance, dedicated broadcast, meeting-room and other continuous services. Register their MAC addresses and service owner, and validate reservation outside the dynamic pool before transition.

18) The reference model uses weekly nonconformity reporting to support/service desk coordinators and monthly reporting to IT management. Adopt that cadence if approved, or use the defined local cadence; unresolved blockers require immediate escalation rather than waiting for a weekly report.

19) Confirm the local package matches the current approved release and the launcher is the L1 execution authority. Use the prescribed order and do not improvise or bypass controls. The deployment lead should verify that all prior requirements have been met before opening the next stage.

### 3. Package organization and authoritative execution

| Folder or file | Operational purpose |
| --- | --- |
| ITSM-Templates-WKS.ps1 | Official Windows PowerShell 5.1 WinForms launcher. Detects phase, exposes checks and controlled actions, displays exit codes. |
| PREPARATION-ITSM-Templates-L1.html | Quick-start instructions for staging, pre-domain validation, restart, join and escalation. |
| MANIFEST-SHA256.json | Integrity inventory for managed deployment files. A mismatch blocks package validation. |
| BeforeJoinDomain\\ | Pre-domain eligibility, explicit application and convergence. Only the reviewed launcher or an authorized L2 CLI workflow calls these controllers. |
| AfterJoinDomain\\ | Domain, forest, secure-channel, DNS and Group Policy assessment and controlled refresh. |
| Config\\ | Deployment.example.json is the profile contract; DesktopPayload.example.json illustrates optional shortcuts. Keep actual profile outside source control. |
| Assets\\Scripts\\ | Shared helpers and controlled security, network, appearance, PKI, WSUS, hostname, description and validation components. |
| Assets\\ModifyReg\\ | Authoritative baseline registry files, review-only examples and optional Default User desktop content. |
| Assets\\Certificates\\ and Assets\\Networking\\Hosts\\ | Configuration guidelines and hosts examples; administrator supplies the approved certificate/hosts payload. |
| Assets\\CustomImages\\, Assets\\Layouts\\, Assets\\Themes\\ | Branding references, generic layout staging, theme and appearance builder. The current active branding component generates its own neutral images rather than blindly consuming legacy binaries. |
| Assets\\MainDocs\\ | Operational documentation, source reconciliation, registry decision inventory and original recovery image references. |
| Assets\\AdditionalSupportScipts\\ | Independent legacy support utilities. Not part of the controlled provisioning sequence; select only an approved utility and review its behavior. |
| Tests\\ | Static checks and the acceptance matrix; not a substitute for a Windows pilot. |
| Package release records | Use the SHA-256 manifest, version-control history, file and registry reconciliation and approved release/exception records. Source-only institutional REVISAO inventory is not a public executable folder. |

### 4. Execution and acceptance rules

| Status | Definition | Required action |
| --- | --- | --- |
| PASS | Required control completed and evidence matches the approved standard. | Proceed to the next applicable step. |
| WARN | A warning or authorized nonblocking exception was identified. | Document owner, justification, corrective deadline and approval; assess whether to stop. |
| FAIL | A required gate, integrity check or configuration failed. | Stop. Do not join or declare the device compliant. Escalate and repeat only the affected check after correction. |
| NOT TESTED | No adequate evidence was collected. | Do not treat it as PASS. |

The current launcher uses subprocess exit codes: 0 indicates successful execution of the called action; nonzero indicates failure. The operator must also review warning messages and the actual configuration evidence. The five numbered check/application actions are explained in Units III–V. Hostname preparation and controlled restart are separate actions.

The Portuguese model uses additional explicit WARNING/ExitCode 2, COMPLETED_WITH_WARNINGS, RebootRecommended and post-domain Gate 6 semantics. These are not equivalent to public launcher controls. The public edition generally returns 0 or 10 and treats nonzero as unsuccessful; review warnings printed even when code is 0. Do not translate source button labels into nonexistent public features.

### 5. Change and release integrity

Do not add or replace managed payload files without approving the associated manifest revision. If an administrator changes a file already listed in MANIFEST-SHA256.json (including Assets\Networking\Hosts\hosts.example), its new bytes must be reconciled with the authorized manifest before the next deployment. Files not listed in the manifest are not automatically validated. Treat branding references and historical manuals accordingly. Never resolve a hash failure by bypassing the validation script or blindly rehashing an untrusted file.

## UNIT II – Preparing and Updating the Microsoft Windows Workstation

### 1. Install the approved operating system

1) Record the device serial number, asset identifier and hardware inventory. Use the approved edition, architecture and servicing channel of Windows 10 or Windows 11. Windows 10 must have an applicable supported servicing channel or extended security coverage where required by organizational policy.

2) Complete Windows Out-of-Box Experience (OOBE) and approved imaging/Sysprep procedures. Confirm required storage, device drivers, firmware, disk encryption and endpoint security readiness. Validate application prerequisites and ensure the device is not already joined to another domain.

3) Verify authorized local administrators with Computer Management or the organization's approved inventory method. Remove obsolete accounts only under a documented change and never remove the last tested recovery administrator. Do not disable UAC or endpoint protection.

Where applicable, run netplwiz as a review-only account inventory aid. It is not the authority for all local group memberships and must not be used to remove the recovery account. The Windows local Administrator or approved equivalent must be ready before domain join.

4) Review local printers, virtual printers, storage volumes and peripherals. Remove stale queues only after verifying they are not required. Preserve Microsoft Print to PDF and accessibility or business-critical devices when appropriate. Confirm the approved data storage location rather than assuming a D: drive exists.

### 2. Network readiness

1) Connect to the authorized provisioning network. Validate the expected VLAN and addressing. Use site-provided DHCP or an approved static assignment; preserve existing IPv6 and other network settings unless the network owner explicitly authorizes an exception.

2) Verify network adapter status, default route, DNS server addresses, time synchronization and reachability to the required infrastructure. Use ipconfig /all, Get-NetIPConfiguration and Get-DnsClientServerAddress for diagnosis. Do not interpret successful ping alone as proof of AD readiness.

3) If DHCP acquisition, DNS resolution or DC discovery fails, record the addresses, VLAN and relevant error. Coordinate remediation with network infrastructure. Do not uninstall adapter drivers or reset every adapter as the routine preparation process.

4) For printers and dedicated devices, verify MAC address registration and reservation before handoff. Do not configure an IP that conflicts with the DHCP pool.

### 3. Operating system and software updates

1) Use the organization-approved update infrastructure, such as WSUS, Windows Update for Business or managed endpoint tooling. The public package supports optional HTTPS WSUS configuration with an approved certificate chain. It does not distribute an offline update repository or assume a particular update server.

2) Complete the authorized patching and restart cycle. Confirm the OS build and applicable update compliance using the approved reporting channel; Resolve pending installations and restart requirements before starting provisioning.

3) Install approved device drivers, firmware and required software from the DML. Verify endpoint protection and management agents are healthy. Do not uninstall security software, run a blanket cleanup or force a network reset to complete preparation.

4) If an update fails, retain the error code, time and servicing evidence. Confirm restart state and connectivity; escalate persistent failures. Do not declare the endpoint compliant solely because the update UI has no visible pending items.

5) Restart as required by the approved installer and repeat update checks until no blocking installation remains. Do not change local Windows Update or WSUS policy outside the reviewed profile and management workflow. If temporary standalone WSUS is authorized, its effective post-domain configuration must be reconciled with the authoritative domain GPO; do not assume the standalone policy automatically disappears.

### 4. Initial preparation record

| Control | Acceptance evidence |
| --- | --- |
| Windows edition/build and licensing | Asset record and approved servicing baseline. |
| Recovery access and backup | Tested local administrative access; backup/recovery ticket. |
| Network | Approved IP/DNS/time settings, link and reachability checks. |
| Updates and drivers | Approved update report, driver inventory, no unresolved blockers. |
| Endpoint protection | Health status through authorized management channel. |
| Profile and package | Source release, manifest check and approved deployment profile revision. |

## UNIT III – Standardizing the Workstation for the Enterprise Environment

### 0. Workstation identification and network readiness

1) Verify current IP/DNS and interface configuration on the corporate provisioning network; preparation is non-disruptive and does not automatically reset adapters, Winsock or TCP/IP. Change the display name of a network connection only when the organization's naming convention requires it; it is not a public domain-join gate.

2) The default approved hostname is exactly 15 uppercase ASCII alphanumeric characters. The public profile allows an authorized length from 1 through 15. Reject spaces, hyphens, underscores, periods, accents, special characters and all-numeric names. Validate the semantic site/device/office/asset composition with Unit X (example: NYCDSALESO11704).

3) Where D: is the approved data volume, an organization may specify a label such as Personal-Files. Do not assume a D: volume exists. Validate its intended data purpose and label against current policy; any rename must be approved, and changing drive letters is outside routine provisioning. Domain policy may later converge approved labels.

4) The pre-domain computer description is supplied by ComputerDescription in the approved profile (default Enterprise workstation - ITSM-Templates-WKS); do not invent user or organizational labels. Confirm asset inventory can correctly identify the device.

5) Verify MAC reservations for endpoints needing continuous service. Coordinate the service owner/attendance or meeting-room application configuration separately; record the reserved IP and service range. Do not confuse DHCP dynamic addresses with approved reservations.

### 1. Copy and launch the package

1) Copy the complete ITSM-Templates-WKS folder to a trusted local directory. Do not rename internal folders or remove required managed files. Keep the external deployment profile in an administrator-controlled location.

2) Review Config\Deployment.example.json and supply real approved values in a separate JSON file. The example uses ad.brazilianscriptguy.example; substitute the actual expected forest before production operation.

3) Open Windows PowerShell 5.1 using an elevated administrator session. Change to the staged module directory. Start the launcher with the approved profile:

```text
$env:ITSM_WKS_PROFILE = 'C:\Deployment\ITSM-Profile.json'
Set-Location 'C:\ITSM-Templates-WKS'
.\ITSM-Templates-WKS.ps1
```

The launcher also accepts -ProfilePath with a valid local profile path. Do not include credentials in the profile, command history, logs or screenshots. If Windows flags downloaded files, stop and follow the organization's trusted-source validation process before authorizing the files. Do not bypass execution policy.

The source model explicitly clears Mark-of-the-Web (MOTW) after local copy. The public package validator examines Zone.Identifier on managed files and rejects ZoneId=3/4. If trusted-source approval and independent integrity verification have succeeded, the authorized operator may clear MOTW only from the reviewed managed files in the local staging folder, not a broad drive or user download folder. Use the approved signing/execution-policy workflow and validate again.

```text
$root = 'C:\ITSM-Templates-WKS'
Get-ChildItem -LiteralPath $root -File -Recurse -Force |
  Get-Item -Stream Zone.Identifier -ErrorAction SilentlyContinue
```

After the package trust has been independently approved, use Unblock-File -LiteralPath on each explicitly approved affected file. Do not run an indiscriminate recursive unblock against unreviewed content. The public manifest is not a publisher signature. If a file cannot be approved, stop and escalate.

### 2. Gate 1 – Pre-domain check

Select “1. Pre-domain check” in the launcher. It calls BeforeJoinDomain\Test-ITSMTemplates-PreDomain.ps1. The phase must be standalone Windows client, the session must be elevated, and package/profile checks must succeed. Read the output and recorded exit code. If the check returns nonzero, stop and review the evidence with L2. A successful check enables the application button; it does not mean that the baseline has already been applied.

### 3. Gate 2 – Apply pre-domain

Select “2. Apply pre-domain,” confirm the reviewed operation and wait for the subprocess to finish. The controller revalidates eligibility, imports the authoritative registry baseline and invokes its dependent components in order. Optional profile changes are applied only when configured. Do not invoke helper scripts individually as the normal L1 process.

### 3.1 Source pre-domain controls and decisions

| Control | Public-edition operational result |
| --- | --- |
| Package validation | Managed file paths, byte sizes and SHA-256 verified; required core files listed. |
| MOTW | Managed files with ZoneId 3/4 are blocked. Independent approval is required before removing the mark. |
| Hostname | Default 15 uppercase ASCII letters/digits; configured length validated, all-numeric names rejected. Separate Prepare hostname action. |
| Description | Set from approved profile. |
| Firewall / RDP | Firewall baseline retained; optional RDP uses scoped addresses and NLA. |
| Network | Audit non-disruptively; no routine reset. |
| Standalone WSUS | Optional HTTPS endpoint, target group and detection schedule supplied by approved profile. |
| PKI | Optional independently verified public corporate root; no original institutional certificate. |
| Appearance | Optional generated public branding and staged layout/theme assets. |
| HOSTS | Optional managed block; preserve unmanaged entries and backup. No automatic legacy blacklist. |
| UAC and application ACL | Mandatory UAC baseline; independently authorized scoped application permission where configured. |

### 4. Controlled component inventory

The paths listed below are relative to Assets\Scripts unless stated otherwise. This inventory is descriptive; the launcher is the execution authority.

| Component | Expected behavior / boundary |
| --- | --- |
| Validation\\Test-ITSMTemplatesPackage.ps1 | Verify managed paths, SHA-256, file sizes and download provenance conditions. |
| AllGeneralConfigs\\Set-PreDomainFirewallBaseline.ps1; Test-LocalFirewallState.ps1 | Apply and verify local firewall baseline without disabling protection. |
| AllGeneralConfigs\\Invoke-NetworkConvergence.ps1 | Inspect network state; no blanket adapter reset or forced IP release. |
| Security\\Set-PreDomainRemoteDesktopBaseline.ps1 | Preserve RDP unless explicitly enabled with scoped management addresses and NLA. |
| AllGeneralConfigs\\Set-LegacyApplicationPermissions.ps1 | Optional approved application path and AD group SID; scoped Modify rights, not Everyone FullControl. |
| ComputerDescription\\Set-PreDomainComputerDescription.ps1 | Set the approved computer description. |
| DefaultBackground\\Set-InstitutionalDesktopBranding.ps1; Set-InstitutionalUserImages.ps1 | When branding is enabled, generate neutral public desktop and account-image assets. |
| DefaultBackground\\Remove-LegacyDesktopSnapshot.ps1; DefaultUser\\Remove-LegacyDefaultUserStartLayout.ps1 | Review/profile-controlled remediation of obsolete artifacts rather than indiscriminate deletion. |
| DefaultUser\\Set-DefaultUserDesktop.ps1 | Optional new-user desktop shortcuts and guidance; refuses conflicting files. Existing user desktop folders are not replaced. |
| Networking\\Set-ManagedHostsEntries.ps1 | Optional operator-supplied managed block, backup and conflict checks. No blind replacement of the Windows hosts file. |
| Appearance\\Set-AppearanceAssets.ps1; Register-UserAppearanceActiveSetup.ps1; Invoke-UserAppearanceConvergence.ps1 | Stage public layout/theme sources and apply supported user appearance at logon when configured. |
| WSUS\\Install-CorporateCARoot.ps1 | Optional trusted root import, requiring independently verified SHA-256 and approved certificate. |
| AllGeneralConfigs\\Set-ProfileRegistryPolicies.ps1 | Apply or audit selected browser, OEM, lock screen, WSUS and native share settings. |
| WSUS\\Initialize-WSUSClientIdentity.ps1; Invoke-WSUSClientDetection.ps1 | Separate opt-ins for client identity and bounded detection; require approved WSUS endpoint. |
| Security\\Test-LegacySpoolerPublicFoldersOverrides.ps1 | Report legacy overrides for review rather than blindly remove security policy. |
| ComputerName\\Set-PreDomainComputerName.ps1 | Prepare an approved standalone-computer hostname without restarting. Called separately by launcher. |
| Common\\ITSM-Templates-WKS.psm1 | Shared profile, phase, registry, integrity, state, logging and process helpers. |

### 5. Registry inventory and policy boundaries

| Registry / configuration file | Handling in current model |
| --- | --- |
| AllGeneralConfigs\\Domain-Ingress.reg | Authoritative baseline; removes obsolete compatibility values without deleting UNC hardening. |
| AllGeneralConfigs\\Local-Security-Baseline.reg | Authoritative baseline; retains UAC. |
| AllGeneralConfigs\\SMB-Remote-Administration.reg | Authoritative baseline; restricts null-session access. |
| AllGeneralConfigs\\Browser-Institutional-HomePage.reg.example | Reference only. Configure approved HTTPS homepage through profile. No forced default-browser or obsolete IE policy. |
| AllGeneralConfigs\\OEM-Branding.reg.example | Reference only. Optional registered owner, organization, manufacturer, OEM logo and support URL. |
| AllGeneralConfigs\\WSUS-App-Intranet.reg.example | Reference only. Optional HTTPS endpoint, target group and explicitly requested schedule. |
| DefaultBackground\\LockScreen-Institutional.reg.example | Reference only. Enable optional lock-screen policy with branding and supported Windows edition/policy. |
| Security\\Remove-Legacy-Spooler-PublicFolders-Overrides.reg.example | Review only. Do not remove printer restrictions or other enterprise security policy wholesale. |

The authoritative migration record is Assets\MainDocs\Registry-Policy-Reconciliation.csv. It documents the disposition of 71 source directives. Some are preserved for review because domain policy or security requirements take precedence. Do not import .reg.example files manually.

### 6. Prepare hostname and Gate 3 – Convergence check

1) Enter the approved hostname in the launcher text field and select “Prepare hostname.” Confirm the action. Use uppercase ASCII letters and digits with the configured length (default 15), not digits only. Compare the label with the asset record. Hostname preparation does not join the domain or restart the system.

2) Select “3. Convergence check.” The controller verifies mandatory baseline values and selected profile settings, including current firewall/UAC/SMB, naming and optional components as applicable. Verify the output and correct any mismatch.

3) Compare Active hostname and Configured hostname. If they differ, save work and select “Restart / validate name” only when enabled after successful convergence. Wait for Windows to restart; reopen the launcher and confirm the active name. Repeat the convergence check before domain join if required.

4) If convergence fails, retain the transcript and exact failing control. Restore or remediate through the appropriate owner. Do not repeatedly apply the entire baseline, force a restart or bypass the convergence gate.

When HOSTS fails, preserve the original file and any backup; do not alter ACLs, disable endpoint protection or overwrite unmanaged entries. When WSUS is configured, distinguish effective policy from a fully successful WUA detection and actual update compliance. Optional detection timeout is failure in the public controller, not proof of success. Record the exit code and warning text.

| Source operational state | Public-edition interpretation |
| --- | --- |
| PASS / ExitCode 0 | Proceed only after the relevant action and evidence succeed. |
| WARNING / COMPLETED_WITH_WARNINGS / ExitCode 2 | Source-specific semantics; public launcher treats nonzero as unsuccessful. Review emitted warning messages, including any within a successful process. |
| FAIL / ExitCode 10 | Stop and escalate. Preserve transcript. |
| RebootRecommended=True | Source-specific indicator; public console offers separate Restart / validate name after successful convergence when the active name differs. Check OS reboot needs separately. |
| MOTW detected | Review provenance and independently verify approved files before removing the mark; repeat package validation. |
| Auxiliary scripts / execution policy | L1 must use the approved launcher, no manual helper execution or bypass. |

### 7. Review before leaving the standalone phase

Confirm [ ] package validation; [ ] profile approval; [ ] gates 1–3 successful; [ ] approved active hostname; [ ] local recovery tested; [ ] no unresolved mandatory controls. The coordinator authorizes the domain join as a separate action. The console does not automatically join a forest.

## UNIT IV – Joining the Workstation to Active Directory

### 1. Validate identity and target

1) Confirm the active hostname against the asset register, the intended AD forest and domain, destination OU and delegated domain-join credential. The ExpectedForest setting in the profile must reflect the forest, which may differ from the individual child-domain DNS name.

2) Confirm functional DNS domain-controller discovery, network route and time synchronization. The organization's DNS resolver must be capable of resolving the target domain's AD records. Never substitute a public DNS resolver to work around AD discovery.

3) Verify the approved computer object is available or properly pre-staged. Resolve duplicate account names or computer-account reuse errors with identity services. Do not delete objects or relax domain-join security to bypass restrictions.

### 2. Authorized Windows domain join

The domain join is external to ITSM-Templates-WKS. Use the organization's approved procedure with delegated credentials; do not run as a domain administrator merely for convenience.

1) Open System Properties (sysdm.cpl), Computer Name, Change, and select Domain where permitted by the Windows edition. Confirm the device name and enter the approved AD DNS domain. Alternatively, an approved administrator may use the organization's controlled Add-Computer workflow with the designated OU and interactive credential prompt.

2) Authenticate with the designated delegated join account. Do not write a password in a script, profile, transcript or service ticket. For pre-staged objects, follow the directory owner's account-reuse and delegation requirements.

3) Confirm successful domain join. Save work and perform the authorized reboot. On startup, verify that both the local recovery path and the authorized administrative sign-in remain available.

Use the previously approved active hostname, not a new unvalidated value. After the mandatory domain-join reboot, sign in using the approved local administrator/recovery path for the elevated post-domain workflow (or approved administrative context). Do not treat an absent domain-user Kerberos ticket under local administrator as proof that the machine trust itself has failed.

4) Confirm the joined domain and forest, computer account location and active hostname. Use approved directory evidence; the launcher tests forest and secure channel but does not prove OU placement.

### 3. Domain connectivity verification

| Control | Practical verification |
| --- | --- |
| Domain membership | Get-CimInstance Win32_ComputerSystem; PartOfDomain and Domain match the approved target. |
| DC discovery | Resolve-DnsName SRV and nltest /dsgetdc: against the joined domain, or launcher Gate 4. |
| Trust / secure channel | Test-ComputerSecureChannel returns True in the authorized Windows client context. |
| DNS registration | Validate approved A/AAAA/PTR records with the DNS owner; avoid creating duplicate records. |
| Time and Kerberos | w32tm /query /status and klist in the appropriate security context. |
| Object placement | Directory team confirms the approved OU and computer account. |
| Domain user sign-in | Test authorized online identity; validate offline behavior only if policy permits cached sign-in. |

If membership, secure channel, DNS or OU alignment fails, stop and escalate before applying post-domain convergence. Do not repeatedly unjoin/rejoin, reset the account or delete AD objects without root-cause analysis. Continue to Unit V only with a successful authorized join.

## UNIT V – Post-Domain Configuration and Enterprise Compliance

### 1. Gate 4 – Post-domain check

After restart, open the launcher in elevated Windows PowerShell 5.1 using the same approved profile. Select “4. Post-domain check.” This runs AfterJoinDomain\Test-ITSMTemplates-PostDomain.ps1.

| Check performed | Acceptance condition |
| --- | --- |
| Package and profile | Managed file validation succeeds; expected forest is correct. |
| Domain phase | Windows client is a domain member. |
| Forest | Actual forest matches ExpectedForest. |
| Secure channel | Test-ComputerSecureChannel succeeds. |
| Service discovery | AD SRV lookup and nltest DC locator succeed. |
| Group Policy | Computer gpresult evidence is collected; assess required GPOs separately. |
| Kerberos evidence | klist is collected when available; a context-specific listing failure is reported as a warning. |
| Optional CA | Approved source hash and configured root presence match. |
| Optional WSUS | Effective server and status server values match the approved HTTPS profile. |

Review the full output. The controller verifies acquisition of GPO evidence; it does not automatically certify every organization-required GPO. The support coordinator must check the required GPOs and management policy in the acceptance record.

The Portuguese edition calls this audit-only step Gate 6 and mandates a named institutional GPO. The public controller is Gate 4, and does not require a fixed institutional GPO name; obtain the specific approved mandatory computer/user GPO list from the directory owner and compare effective results. The launcher enables Gate 5 only after the preceding check returns success.

### 2. Gate 5 – Apply post-domain

Select “5. Apply post-domain” only after Gate 4 returns success. Confirm the action. The controller verifies the forest and secure channel, requests DNS registration through ipconfig /registerdns, invokes gpupdate /target:computer /wait:120 and repeats the post-domain checks. There is no forced restart or indiscriminate network reset.

If GPO requires restart or user sign-in, arrange the approved cycle after saving work. Relaunch and verify the affected controls. Do not prescribe a fixed number of sign-in/sign-out cycles if the organization's policy does not require them. Evaluate effective computer and user policy in the proper context.

Assess pending reboot indicators through the approved Windows management process, not by manually deleting PendingFileRenameOperations or other legitimate pending-driver/component state. When an authorized restart is required, perform it, then reopen the launcher, repeat Gate 4 and Gate 5 as applicable, and capture evidence of final convergence. The public implementation does not expose the source model's Show warnings button or dedicated RebootRecommended property; use the output pane, exit code and approved reboot checks. A WSUS detection timeout is not an update completion signal.

### 3. User experience and service checks

| Area | Required acceptance test |
| --- | --- |
| Network drive mapping | Confirm the authorized user can access approved shares and mappings; do not assume a fixed drive letter. |
| Data storage | Validate approved local/user storage, synchronization, encryption and backup; do not relocate profile data without authorization. |
| Printers and multifunction devices | Validate the intended queue, friendly name, driver, print operation and secure scan where applicable. |
| Browser and applications | Launch supported browsers and required applications; test approved portals and certificates. |
| User accounts and security | Confirm authorized online login, endpoint protection, management agent health and local recovery. |
| Appearance and shortcuts | If enabled, test new and current profiles independently. Validate generated branding, visible desktop links and expected appearance. |
| Start/Taskbar and lock screen | Confirm applicable GPO/MDM and Windows edition support. Staging layout files is not equivalent to enforcing pins for every profile. |
| WSUS and PKI | Confirm effective policy, certificate validity/trust and update scan with the approved management channel. |
| Time and DNS | Verify expected time source, DNS registration and DC discovery. |

### 4. Logging and reporting

The package's protected state root is %ProgramData%\BrazilianScriptGuy-ITSM-Templates-WKS. Logs are under its Logs child directory. Backups and state may reside under the same root. The launcher offers “Open logs” and “Copy evidence.” Its phase controllers create timestamped ITSM-<Phase>-yyyyMMdd-HHmmss-fff.log transcripts; exact filenames vary by execution.

| Evidence | Location / expected result |
| --- | --- |
| Pre-domain validation | ITSM-Preflight-*.log; capture the actual log path printed in console. |
| Pre-domain application | ITSM-PreDomain-*.log and controller exit code. |
| Pre-domain convergence | Convergence transcript and active/configured hostname evidence. |
| Post-domain validation | ITSM-PostDomainValidation-*.log; domain, DC, secure channel and GPO evidence. |
| Post-domain application | ITSM-PostDomain-*.log; DNS request, GPO refresh and repeated validation. |
| Other enterprise controls | Organization-defined endpoint, certificate lifecycle, software distribution and GPO logs; not automatically generated by this package. |

The source model also inventories application/GPO-specific logs. The following functional equivalent checklist covers every listed category, but the public package neither installs these products unconditionally nor claims to create these logs. The owner must specify actual log paths, names and applicable policy. Record N/A with justification for software or services not deployed.

| Source log function | Public acceptance evidence |
| --- | --- |
| Disk/volume rename | Approved labels and local data volume status. |
| Expired certificate purge | PKI lifecycle policy, report and approved exceptions. |
| LANMan server shares | Authorized SMB/admin-share configuration. |
| Package folder copy | Approved distribution and release integrity evidence. |
| VPN client installation | Organization-approved VPN software and configuration. |
| Asset inventory agent | Health and registration of approved asset inventory agent. |
| Java runtime package | Approved application runtime inventory. |
| Endpoint antivirus | Approved endpoint protection installation and health. |
| Office productivity suite | Approved office suite installation and license compliance. |
| Local administrator profile image | Approved account picture handling when configured. |
| Logon notification | Required user notice or legal logon message where approved. |
| Collaboration application | Approved communication/collaboration software. |
| Digital signature or token client | Approved middleware and trust validation if required. |
| Noncompliant software removal | Approved inventory/exception/remediation record. |
| System maintenance | Approved maintenance schedule and health evidence. |
| Remote management agent | Authorized management agent health and enrollment. |
| Theme and appearance | Approved branding/layout evidence for the user context. |
| Package-manager updates | Approved software update history and status. |
| Video meeting client | Approved meeting software and policy compliance. |

Never attach raw credentials, key material, private infrastructure settings or unrelated personal data to a ticket. Redact evidence consistently without removing the information needed to resolve a failure.

### 5. Acceptance and escalation

Create a completion record with device/asset ID, operating system and build, approved profile version, package release, date/operator, active hostname, forest/domain/OU, gate outcomes, service results and any warnings. Identify evidence paths and accountable owners. The L2 coordinator accepts the workstation only when mandatory controls are PASS and any permitted WARN is approved.

If a check fails, diagnose the specific cause rather than retrying all actions. Keep local recovery available, preserve transcripts and report the failure through the service desk. Use the organization's backup/snapshot process when rollback is necessary; the package does not promise transactional rollback across all Windows changes.

## UNIT VI – Removing Windows Workstations from Active Directory

### 1. Authorization and preparation

The provisioning launcher does not unjoin domain members or remove directory objects. Decommissioning, reimaging, reassignment and domain migration are separate controlled procedures.

1) Obtain an approved change or retirement request. Verify device identity, exact computer object distinguished name, user data retention, encryption key recovery, inventory ownership and endpoint management status.

2) Confirm a tested local administrator credential that remains valid after domain removal. Preserve authorized backups and operational evidence before changing membership.

3) Coordinate the lifecycle of the AD computer object, DNS records, DHCP reservations, management agents, certificates and applicable access permissions with the responsible teams. Disable and retain objects according to policy; deletion requires separate authorization.

### 2. Manual removal

1) Sign in through the approved administrative route. Open System Properties, Computer Name, Change; select the authorized workgroup and use delegated credentials if prompted.

2) Confirm the requested change. Save work and restart at the approved time. Verify the computer is no longer a domain member and local administrative access works.

3) Coordinate DNS record retirement with the DNS owner. A local DNS cache flush does not remove authoritative DNS records; ipconfig /registerdns requests registration, not de-registration. Do not use it as a cleanup command.

### 3. Script-assisted removal

An existing standalone utility, UnjoinADComputer-and-Cleanup, remains under Assets\AdditionalSupportScipts. It is outside the provisioning workflow. An L2 operator may review the exact current utility, its permissions and effects, and then run it only under an approved change. Do not assume it deletes authoritative AD or DNS records, or use it as an automatic phase step. A reboot or cache cleanup may be required by the chosen procedure.

The source model uses two explicit stages: Leave Domain, restart, relaunch, and Cleanup After Leaving. Verify that the retained public utility actually offers those actions in its current version before use. If it does, select the approved domain removal action with delegated credentials, wait for the authorized reboot, then run the reviewed second-stage cleanup only after confirming the domain removal and local recovery. Reboot if that utility requires it. If the public utility differs or is not approved, use the manual procedure. Verify no residual local binding, directory object lifecycle and DNS records with the responsible teams before renaming or reallocating the device.

### 4. Post-removal acceptance

| Control | Required evidence |
| --- | --- |
| Membership | PartOfDomain is False or approved target state is verified. |
| Recovery | Authorized local login works after restart. |
| AD object | Directory team confirms disablement, retention or authorized disposition. |
| DNS and DHCP | Network/DNS owner confirms cleanup of stale records and reservations as appropriate. |
| Data and security | Retention, encryption, certificates and management agents handled per policy. |
| Inventory | Asset record and service desk ticket updated; owner approves completion. |

Do not delete personal profiles or files merely because domain membership ended. Confirm whether the device is to be renamed, reassigned, securely wiped or retired, and follow the appropriate change process.

## UNIT VII – Integrating macOS Workstations with Active Directory

### 1. Prerequisites and architecture

This is not executed by the public Windows launcher. Traditional AD binding on more recent macOS versions should be evaluated against managed local accounts, MDM and Platform SSO extensions where supported. Only perform traditional binding where it is an approved design.

1) Connect to the authorized internal network or VPN capable of reaching the AD services. Confirm DNS can resolve the actual target domain and DC FQDN.

2) Verify date, time and time zone against approved NTP. Kerberos is sensitive to clock skew; the source reference uses five minutes as a threshold. Actual allowable skew depends on policy.

3) Have an authorized delegated binding credential and approved computer hostname, target OU and asset identifier. Do not use a personal privileged domain administrator as a substitute.

4) Confirm the hostname under System Settings / General / Sharing or the supported equivalent. Use Unit X and the directory owner's approved naming convention.

### 2. Initial setup using the local administrator

Create or use the organization-approved local recovery administrator, sign in, and review unnecessary local users. Remove accounts only under approved retention and access controls. Retain a tested recovery administrator and FileVault recovery mechanism; do not remove required service or user accounts solely to leave one user.

### 3. Date and time synchronization (required before binding)

Modern macOS manages network time through system services. Verify the approved NTP server, enable network date/time and time zone according to the management policy, and confirm that the clock is synchronized.

If the authorized macOS version and policy support it, an administrator can request synchronization via the supported sntp command against an approved NTP server:

```text
sudo sntp -sS ntp.ad.brazilianscriptguy.example
```

Replace the reserved example with the approved time server; do not assume every DC offers NTP directly. Confirm resulting time and synchronization evidence. The PT-BR source also describes editing /etc/ntp.conf with a server and iburst on a legacy ntpd-managed host. Do not apply that obsolete method to modern timed-managed macOS. Use it only on a separately approved legacy ntpd platform and verify that the configured daemon actually consumes that file; do not remove other approved sources without authorization. Restart only if required by the supported method.

### 4. Active Directory binding (preferred GUI for approved traditional binding)

1) From System Settings / Users & Groups / Network Account Server (location varies by version), use Edit or Join where available, then open Directory Utility. It can also be opened directly on supported macOS.

2) In Directory Utility, select Services, unlock configuration using the local administrator, select Active Directory and open the service settings.

3) Enter the approved DNS domain (illustrative ad.brazilianscriptguy.example) and approved Computer ID. Confirm approved OU, identity mapping and user experience settings with the directory owner; changing ID mapping after deployment may affect existing file ownership.

4) Select Bind. Authenticate using the delegated account and interactive credential prompt. Do not record the password. Confirm success and validate the object placement.

5) Where offline domain sign-in is authorized, open the user-experience options and configure Create mobile account at login. The option to require confirmation is a deployment choice; the original model disables the prompt for automatic creation. Only disable confirmation if the organization's policy authorizes it. Confirm the first online authentication creates the permitted mobile account before testing offline login.

6) Do not require mobile accounts or AD binding when a modern MDM/SSO architecture is the approved alternative; document that architecture and equivalent tests.

### 5. Enterprise file share mapping

After successful authorized domain-user login, open Finder / Go / Connect to Server (Command-K) and provide the approved SMB URI, for example smb://files.ad.brazilianscriptguy.example/CorporateFiles. Use the actual approved server and share. Prefer a DNS name suitable for authenticated access over an unverified IP. Authenticate through the approved domain identity prompt and verify authorized read/write access. Add the share to Login Items only when permitted; never store a plaintext domain password.

Confirm approved printers and applications, endpoint protection, encryption/recovery, managed software and trusted CA installation where required by security policy.

### 6. Post-configuration validation

1) Restart if required by the approved configuration, then sign in as the authorized domain test user. Verify mobile-account creation and offline login only for the permitted policy.

2) Verify the traditional bind via Terminal:

```text
dsconfigad -show
```

3) Confirm correct DNS resolution and time synchronization. Test DC FQDN discovery and required connectivity; ping alone is not proof of identity-service availability.

4) Verify approved network shares, printer queues and management/security controls. Collect the required evidence (redacted screenshots or checklist records) and confirm local recovery.

| Control | Evidence |
| --- | --- |
| Binding and computer identity | dsconfigad -show; approved domain/OU and hostname. |
| DNS and time | Approved DNS results and synchronized time. |
| Domain identity | Online authorized sign-in; approved mobile/offline account behavior. |
| Enterprise resources | SMB and printer access tests. |
| Security and local recovery | Approved MDM/endpoint controls and tested local access. |
| Handoff | Ticket, operator, status, exceptions and acceptance. |

### 7. Good practices, troubleshooting and removal

Always configure time and DNS before binding. For recurring failures, verify DC FQDN, route, required ports, credentials/delegation and machine object; do not simply retry bind or remove security controls. Retain redacted evidence and escalate to the responsible coordinator for credentials and advanced support. For retirement, obtain approval, test local recovery, use approved unbinding/MDM removal, and coordinate AD object retention and user-data policy separately.

## UNIT VIII – Integrating Linux Workstations with Active Directory

### 1. Objective and scope

Reference platform: Ubuntu 24.04 LTS. This ancillary procedure reproduces the applicable technical depth of the November 2026 operational model; it is not implemented by the Windows PowerShell launcher, nor does it certify that the public edition has been tested on Linux. Apply only to an approved Linux workstation and validate the actual deployment environment.

Domain membership is only one stage. Classify a workstation as compliant only after identity, authentication, authorization, cryptographic trust, machine-password rotation, local recovery and final evidence have been verified. Never record passwords in scripts, shell history, tickets, screenshots or log files.

Use the approved AD domain and computer object in the target organizational unit (OU), preserving least privilege and online or explicitly authorized cached authentication. The examples in this unit use the reserved illustrative DNS domain ad.brazilianscriptguy.example, computer NYCDSALESO11704, DC dc01.ad.brazilianscriptguy.example and generic groups. Replace every example with formally approved values; do not reuse production pilot identifiers or consider the examples real infrastructure.

### 2. Mandatory principles

1) Use organization-approved DNS resolvers capable of locating AD SRV records. Do not substitute a public resolver for domain service discovery.

2) Keep the clock synchronized with approved time infrastructure compatible with the domain hierarchy; excessive skew prevents Kerberos authentication.

3) Pre-stage the computer object in the correct OU where the deployment standard requires it.

4) Use the delegated join credential, not a personal privileged administrator account.

5) Use SSSD for identity, authentication and authorization; do not assume POSIX attributes are populated.

6) Maintain separate login and sudo administration groups; require explicit approval for either.

7) Obtain the corporate CA through a trusted source and verify the LDAPS/GC TLS server FQDN and chain.

8) Enable and monitor authorized automatic machine-password rotation.

9) Maintain and test a protected local recovery administrator before closing the ticket.

10) “Domain joined” does not mean “ITSM Linux compliant.”

### 3. Integration architecture

| Layer | Component | Function |
| --- | --- | --- |
| Discovery | DNS SRV | Locate DCs and LDAP, Kerberos and kpasswd services. |
| Cryptographic trust | Approved corporate CA | Validate LDAPS and encrypted Global Catalog certificates. |
| Domain join | realmd and adcli | Establish or assume the computer trust and create the keytab. |
| Identity | SSSD | Resolve AD identities and groups; use approved SID-to-UID/GID mapping. |
| Authentication | Kerberos and PAM | Validate credentials and integrate local sessions. |
| Authorization | SSSD | Allow login only for approved groups and identity policy. |
| Elevation | sudoers | Grant administration to a distinct dedicated group. |
| Evidence | journalctl and test commands | Prove trust, identity, login, password and service integrity. |

Prefer realmd/adcli with SSSD. Samba net ads is a diagnostic or formally authorized contingency, not a second concurrent owner of the same machine trust. Do not run competing machine-password rotation mechanisms. Ubuntu's official SSSD integration procedure is a useful prerequisite reference (see Unit X).

### 4. Forest parameters

| DNS domain (illustrative) | NetBIOS | Reference DC (illustrative) | Site |
| --- | --- | --- | --- |
| ad.brazilianscriptguy.example | BSG | dc01.ad.brazilianscriptguy.example | NYC |
| east.ad.brazilianscriptguy.example | EAST | dc01.east.ad.brazilianscriptguy.example | BOS |
| west.ad.brazilianscriptguy.example | WEST | dc01.west.ad.brazilianscriptguy.example | LAX |

These are fictitious design examples, not a published operational directory or IP inventory. Obtain approved target DNS domain, Kerberos realm, NetBIOS name, DC FQDN/IP, site, OU distinguished name, delegated account, login groups and sudo group from the directory owner. DNS SRV discovery is authoritative. A reference DC is not a substitute for functional site-aware service discovery. If every relevant DC is inaccessible, stop rather than attempting an online join or authentication.

### 5. Responsibilities

| Responsible area | Activity |
| --- | --- |
| Directory services | Define AD design, delegation, PKI, identity policy and compliance controls. |
| L1/L2 service desk | Request/pre-stage the computer, carry out authorized join and validation, attach evidence. |
| Network infrastructure | Ensure DNS, NTP, VLAN, route and necessary service connectivity. |
| Security and governance | Approve access and administration groups, authentication architecture and exceptions. |
| Operator | Protect secrets, stop on FAIL and preserve evidence. |

### 6. Prerequisites and blocking criteria

| Control | Acceptance criterion | Blocking condition |
| --- | --- | --- |
| Operating system | Approved updated Ubuntu 24.04 LTS or validated supported distribution. | Unsupported platform or incomplete update. |
| Network | Correct IP, route, VLAN, DNS and NTP. | Wrong DNS, unsynchronized clock or unreachable DC. |
| AD object | Approved hostname and OU. | Missing, duplicate or incorrectly placed object (when pre-staging is required). |
| Credential | Delegated join account available. | Personal admin used instead of approved account; credentials recorded. |
| Recovery | Tested protected local recovery. | No usable non-domain administrative access. |
| Ports | Required DNS, Kerberos, LDAP, SMB, password change and TLS services reachable. | Required service blocked or inaccessible. |
| PKI | Corporate public CA obtained and verified independently. | Unknown origin, wrong fingerprint or failed validation. |

### 7. Workstation preparation

#### 7.1 Updates and packages

Using approved repositories and change window, review proposed updates and package changes before confirmation. The reference package list includes both SSSD and diagnostics. Package availability can vary; check candidate versions and use only the organization-approved time synchronization service.

```text
sudo apt update
sudo apt full-upgrade
sudo apt install realmd adcli sssd sssd-ad sssd-tools \
  libnss-sss libpam-sss krb5-user samba-common-bin \
  oddjob oddjob-mkhomedir packagekit dnsutils ldap-utils \
  openssl netcat-openbsd
```

If chrony is the approved time implementation, also install it using sudo apt install chrony and coordinate any migration from another time daemon. After kernel, systemd, SSSD, Samba or authentication-library updates, reboot as required by the approved change. Confirm package installation and healthy services before proceeding.

#### 7.2 Approved hostname

Set the approved hostname, not a copied pilot name. The illustrative name below follows the 15-character public convention. Confirm it is unique and valid for the target asset.

```text
sudo hostnamectl set-hostname NYCDSALESO11704
hostnamectl
hostname --fqdn
```

The FQDN must match the approved DNS configuration. Do not append arbitrary suffixes or change the site/asset code to bypass naming controls.

#### 7.3 DNS and clock

Use the target domain's DNS names. Substitute actual values before executing the following diagnostic commands.

```text
DOMAIN=ad.brazilianscriptguy.example
resolvectl status
dig +short SRV _ldap._tcp.dc._msdcs."$DOMAIN"
dig +short SRV _kerberos._tcp."$DOMAIN"
dig +short SRV _kpasswd._tcp."$DOMAIN"
timedatectl status
```

If chrony is the configured time service:

```text
chronyc tracking
chronyc sources -v
```

Expected: SRV records refer to the correct domain and appropriate DCs, and the configured time service reports synchronization. A forest-wide resolver is not necessarily a DC of the domain being joined. Verify the actual time source and network route.

#### 7.4 Connectivity verification

With authorization, run the targeted diagnostic only against the approved DC. The TCP tests are not proof that UDP or the application protocol succeeds.

```text
DC=dc01.ad.brazilianscriptguy.example
for PORT in 53 88 389 445 464 636 3268 3269; do
  printf 'TCP/%s: ' "$PORT"
  nc -vz -w 3 "$DC" "$PORT"
done
```

DNS, Kerberos and kpasswd can also require UDP; validate the actual client protocol and approved firewall rules. GC TCP/3268 and GC TLS TCP/3269 are required only where the design uses those services. Do not assume a TCP test establishes TLS trust or LDAP authentication. Verify password change over the required TCP/UDP 464 path as described in section 15; UDP probes may be inconclusive, so refer to firewall evidence or authorized capture. Stop on required blocked connectivity.

### 8. CA trust and LDAPS validation

#### 8.1 Obtain and verify the CA

Obtain the public corporate root certificate through the approved PKI distribution mechanism. Verify its subject, issuer, serial, dates and fingerprint against an independent trusted PKI record. The public guide contains no institutional CA fingerprint, certificate or private key. SHA-256 is the preferred fingerprint comparison; when an approved inventory also requires SHA-1 for identification, record it as a secondary identifier, not the trust decision.

```text
openssl x509 -in Corporate-Root-CA.crt -noout \
  -subject -issuer -serial -dates -fingerprint -sha256
openssl x509 -in Corporate-Root-CA.crt -noout \
  -fingerprint -sha1
```

Stop if the certificate cannot be verified or the origin is unknown. Use an approved PEM-format CA file, not an arbitrary server certificate.

#### 8.2 Install into the Ubuntu trust store

After independent verification and authorization, install the approved public CA in a dedicated local namespace:

```text
sudo install -d -m 0755 \
  /usr/local/share/ca-certificates/bsg
sudo install -o root -g root -m 0644 \
  Corporate-Root-CA.crt \
  /usr/local/share/ca-certificates/bsg/Corporate-Root-CA.crt
sudo update-ca-certificates
```

This is a trust-store change. Record the change and review any intermediate-chain requirements with PKI services. Never install unverified trust anchors or private keys.

#### 8.3 Validate through the DC FQDN

```text
DC=dc01.ad.brazilianscriptguy.example
openssl s_client -connect "$DC:636" \
  -servername "$DC" -verify_hostname "$DC" \
  -verify_return_error </dev/null
```

PASS: certificate chain verifies, the name matches the DC FQDN, certificates are within validity and the issuer chain matches the approved PKI. If Global Catalog TLS is part of the design, repeat:

```text
openssl s_client -connect "$DC:3269" \
  -servername "$DC" -verify_hostname "$DC" \
  -verify_return_error </dev/null
```

The expected OpenSSL result is Verify return code: 0 (ok). A successful connection to TCP/3268 is not TLS validation. Do not use unprotected simple binds or disable server name/chain verification.

### 9. Domain discovery and AD computer pre-staging

#### 9.1 Discover the target domain

```text
realm discover ad.brazilianscriptguy.example
adcli info ad.brazilianscriptguy.example
```

The result should identify the intended Kerberos realm, reachable servers and Active Directory provider. A mismatch between requested domain, DNS discovery and realm is FAIL. Diagnose first; do not join the wrong domain.

#### 9.2 Confirm the pre-staged object

Before join, the directory team verifies the uniquely named computer in the approved OU. Example distinguished name (replace with approved DN):

```text
CN=NYCDSALESO11704,OU=Linux,OU=Workstations,
DC=ad,DC=brazilianscriptguy,DC=example
```

Do not accept the default CN=Computers container when the approved standard requires an OU. Do not remove or re-create an existing object to circumvent computer-account reuse restrictions. Confirm the delegated account can assume and update the exact object without excessive permissions.

### 10. Domain join

#### 10.1 Preferred method: realmd and adcli

The following is a reviewed pattern with placeholder values. Enter the approved delegated identity and actual OU/domain. Run only in the authorized maintenance window.

```text
sudo realm join ad.brazilianscriptguy.example \
  --user=delegated-join \
  --computer-ou='OU=Linux,OU=Workstations,DC=ad,DC=brazilianscriptguy,DC=example' \
  --membership-software=adcli \
  --client-software=sssd --verbose
```

Enter the password only at the interactive prompt. Do not use a password in command arguments, environment variables, response files, redirected stdin, scripts or logs. Account reuse requires the exact delegated rights and ownership approved by the directory team.

#### 10.2 Samba contingency

Only if realmd/adcli has a formally diagnosed blocker and the architecture owner approves an alternative, consider a configured Samba ADS workflow. The Samba configuration, DNS, Kerberos, workgroup and realm must already match the target environment and the selected trust owner.

```text
sudo net ads join -U delegated-join
```

Do not run both join methods in succession as a troubleshooting shortcut. That can cause divergence among keytab, secrets.tdb and the AD machine account password. Record the contingency and confirm which component is the single owner of trust rotation. A Samba join may require a different supported identity backend and is not automatically equivalent to the SSSD architecture.

### 11. SSSD configuration

Protect the configuration as root-owned, mode 0600. Review the generated realm configuration and merge approved parameters instead of overwriting it blindly. The following source-equivalent group-based example is illustrative, not an unconditional default. It assumes AD SID mapping rather than populated POSIX attributes, the explicitly approved simple group access provider, cached login only where permitted, and a collision-free short-name namespace. Use qualified names where cross-domain naming collisions exist.

```text
[sssd]
config_file_version = 2
services = nss, pam
domains = ad.brazilianscriptguy.example
 
[domain/ad.brazilianscriptguy.example]
id_provider = ad
auth_provider = ad
chpass_provider = ad
access_provider = simple
ad_domain = ad.brazilianscriptguy.example
krb5_realm = AD.BRAZILIANSCRIPTGUY.EXAMPLE
cache_credentials = true
ldap_id_mapping = true
use_fully_qualified_names = false
default_shell = /bin/bash
fallback_homedir = /home/%u
simple_allow_groups = G_LINUX_WORKSTATION_USERS, G_LINUX_WORKSTATION_ADMINS
ad_maximum_machine_account_password_age = 30
```

The example intentionally uses explicit simple group authorization, not AD GPO authorization. The Portuguese source includes ad_gpo_access_control = disabled for its approved group-based architecture. Do not apply that setting as a general troubleshooting workaround; an organization using the AD access provider and GPO enforcement must preserve its approved access policy. Evaluate the supported configuration and required equivalent controls before selecting simple groups. Administrative group membership must be separately approved; if administrators also require login, explicitly authorize that access under policy.

Check whether uidNumber/gidNumber are actually populated and unique before choosing POSIX mapping. The source pilot used SID mapping because POSIX attributes were not populated; this is an assumption to validate, not a fact about the public example domain. Do not assign arbitrary POSIX ranges or silently change existing user mapping.

```text
sudo chown root:root /etc/sssd/sssd.conf
sudo chmod 0600 /etc/sssd/sssd.conf
sudo sssctl config-check
sudo systemctl enable --now sssd
sudo systemctl restart sssd
systemctl --no-pager --full status sssd
```

Review all errors before restarting services; maintain a tested local recovery session. Do not overwrite a valid active config if syntax or authorization is uncertain.

### 12. PAM and home-directory creation

When the approved distribution design uses on-demand home-directory creation, enable the supported PAM mkhomedir profile and verify it is correctly applied. This command is an Ubuntu reference, not a universal Linux command.

```text
sudo pam-auth-update --enable mkhomedir
grep -R 'pam_mkhomedir.so' /etc/pam.d/
getent passwd test.user
```

The home directory is created only after authorized identity resolution and login, not simply after joining. Confirm expected owner, group, permissions and policy; do not share homes or grant broad access. If qualified account names are used, query the identity in the configured format.

### 13. Numeric account names

Some enterprises use exclusively numeric AD account names. systemd user resolution can interpret an all-digit identifier as a UID; the GDM symptom may be a return to the login screen after successful PAM authentication. Diagnose the specific issue before changing identity. Do not rename the AD object, modify its Kerberos principal, replace the identity mapping or use a real personal identifier in examples.

When the approved architecture permits controlled local SSSD overrides, use a synthetic numeric example and replace it with the authorized original account name. Confirm the original account and alias are unique and resolved in the configured SSSD namespace.

```text
NUMERIC_ID=12345678901
getent passwd "$NUMERIC_ID"
sudo sss_override user-add "$NUMERIC_ID" \
  -n "u$NUMERIC_ID" -h "/home/u$NUMERIC_ID"
sudo sss_cache -E
sudo systemctl restart sssd
getent passwd "u$NUMERIC_ID"
id "u$NUMERIC_ID"
userdbctl user "u$NUMERIC_ID"
```

The example numeric string is fictitious and not a personal identifier. An override changes the local representation only; membership, AD identity and Kerberos principal remain authoritative. Invalidation and SSSD restart can affect other sessions or offline cache; perform only in the approved window with recovery access. Record the mapping in protected evidence, and remove the override using the original identity at retirement. Do not delete SSSD databases indiscriminately because overrides and cached login evidence may be affected.

### 14. Login and sudo authorization

#### 14.1 Login

The approved login group must be explicitly authorized for this workstation population. Mere discovery of a group in AD does not confer access. Confirm groups and the actual resolved identity; test both allowed and denied users.

```text
sudo sssctl user-checks test.user
getent group G_LINUX_WORKSTATION_USERS
getent group G_LINUX_WORKSTATION_ADMINS
```

For the numeric override case, run the same identity and authorization tests using the approved local alias. Verify effective authorization for the actual PAM service rather than relying only on group existence.

#### 14.2 Administration

The sudo group must remain separate from general login groups. If the directory/security owner has formally approved local administrator equivalence for a dedicated group, use a reviewed sudoers fragment. This illustrative rule grants password-authenticated sudo to the dedicated group; if policy assigns narrower commands, use that approved scope instead.

```text
sudo visudo -f /etc/sudoers.d/bsg-linux-admins
%G_LINUX_WORKSTATION_ADMINS ALL=(ALL:ALL) ALL
sudo chmod 0440 /etc/sudoers.d/bsg-linux-admins
sudo visudo -cf /etc/sudoers.d/bsg-linux-admins
sudo visudo -c
sudo -l -U test.user
```

The rule line belongs in the sudoers file, not at the shell prompt. Validate group name resolution (including escaping or qualified naming when required). If no dedicated group exists, retain the approved local recovery administrator; do not grant broad sudo to ordinary user groups or disable authentication for convenience.

### 15. Changing the AD user's password

The Portuguese reference validates a user-password change via SSSD chpass and Kerberos kpasswd over TCP/UDP 464. Repeat the test with an explicitly authorized test identity in each new network segment; no public pilot result is asserted here.

Sign in as the authorized domain test user and execute the interactive change:

```text
passwd
```

Enter the existing and new password only into the protected prompts. Comply with the effective domain password policy. Do not automate the password with stdin, command arguments or a plaintext response file. After the change validate a new authentication while keeping the separate local administrative recovery session open.

In an authorized disposable test-user session, inspect the relevant service evidence and renew the user's ticket (do not destroy another user's production session tickets):

```text
sudo journalctl -u sssd --since '-10 minutes' --no-pager
kdestroy
kinit test.user@AD.BRAZILIANSCRIPTGUY.EXAMPLE
klist
```

Confirm the user can authenticate with the new password and applicable permitted cached-login behavior. On failure, verify kpasswd connectivity, time, domain password policy and SSSD logs; avoid repeated retries that could lock out the account.

### 16. Machine-account password rotation

For the source-equivalent realmd/adcli/SSSD design, configure the approved 30-day machine-account password age and monitor automatic renewal. A value of zero disables the regular SSSD renewal mechanism and is not the normal baseline. Actual timing and support depend on the running distribution/SSSD/adcli versions and effective policy.

Read-only trust and evidence checks:

```text
sudo adcli testjoin
sudo klist -k /etc/krb5.keytab
sudo journalctl -u sssd --since '-35 days' --no-pager \
  | grep -Ei 'machine|password|keytab|renew|update'
```

Only if the directory owner authorizes a controlled machine-password rotation test, use the reviewed adcli update procedure:

```text
sudo adcli update --verbose
```

This is a mutating trust operation; verify the result and DC/replication impact, and do not run repeatedly during troubleshooting. A periodic log check, an enabled setting and one successful trust test do not prove a completed historical rotation. Confirm actual renewal evidence or mark it NOT TESTED.

The original Samba contingency permits a separately managed trust-password mechanism. Do not schedule net ads changetrustpw or disable SSSD renewal while SSSD/adcli owns the trust. If an approved Samba-only architecture is necessary, design and validate it separately with security and directory services; retain one renewal owner and document the exception.

### 17. Final validation

| Control | Command/evidence | PASS criterion |
| --- | --- | --- |
| DNS | dig SRV LDAP, Kerberos, kpasswd | Correct domain's DC/service returned. |
| Time | timedatectl; chronyc when used | Active synchronization. |
| PKI | openssl s_client 636/3269 as applicable | Valid chain and hostname, return code 0. |
| Realm | realm list | Approved domain configured. |
| Machine trust | adcli testjoin | No error, exit code 0. |
| Keytab | klist -k /etc/krb5.keytab | Expected host principals; no secrets published. |
| Identity | id; getent passwd | Expected UID/GID and groups. |
| Numeric aliases | userdbctl user u12345678901 when applicable | Approved local alias resolves. |
| Login authorization | sssctl user-checks; online login | Permitted identity succeeds; unauthorized identity denied. |
| Home directory | stat on expected home | Correct owner and permissions. |
| AD password change | passwd and new kinit | Authorized test changed password and authenticated. |
| Sudo | sudo -l; negative test | Only designated approved administrators. |
| Recovery | Test local sign-in while disconnected | Independent recovery access preserved. |
| Logs | journalctl -u sssd | No unresolved persistent authentication/trust errors. |
| Machine password | Approved setting and renewal evidence | Rotation enabled and actual evidence verified or NOT TESTED. |

### 18. Compliance classification

| Status | Definition | Required action |
| --- | --- | --- |
| PASS | Control executed and evidence matches approved baseline. | Proceed. |
| WARN | Available function with documented exception or residual risk. | Record owner, justification, deadline and approval before closure. |
| FAIL | Control missing, invalid or incompatible. | Stop and remediate. |
| NOT TESTED | Insufficient evidence. | Do not treat as compliance. |

A Linux workstation is compliant only when required controls pass, or allowed warnings are documented and accepted by the accountable owner. A missing required control or failed trust cannot be approved as PASS simply because the computer joined.

### 19. Troubleshooting

| Symptom | Likely cause | Diagnostic |
| --- | --- | --- |
| realm discover fails | Missing/wrong AD DNS/SRV | resolvectl status, dig SRV. |
| KDC unavailable | TCP/UDP 88, DNS or clock | Targeted connectivity, time, kinit. |
| Password change fails | TCP/UDP 464 or domain password policy | Firewall evidence, journalctl, kinit. |
| LDAPS not trusted | Missing CA, wrong name or invalid certificate | openssl s_client with hostname verification. |
| User does not resolve | SSSD domain/service/cache | sssctl config-check, getent, journalctl. |
| Password accepted but GDM returns | Numeric username/UID ambiguity | pam_sss evidence, userdbctl, controlled override. |
| Login denied | Group or approved access provider | id, getent group, sssctl user-checks. |
| Machine trust broken | Keytab/machine-account password mismatch | adcli testjoin, klist -k, directory owner. |
| Sudo denied | Dedicated group or sudoers invalid | sudo -l, visudo -cf. |
| Home incorrect | PAM or override mismatch | getent passwd, stat on verified path. |

### 20. Recovery and rollback

Before edits to SSSD, PAM, Kerberos or sudoers, keep an administrative local session and confirm rollback authority. Preserve the relevant configuration in a restricted backup location; do not copy keytabs, credentials or machine secrets into unsecured directories. Example for existing configuration files only:

```text
BACKUP="/root/bsg-identity-backup-$(date +%Y%m%d-%H%M%S)"
sudo install -d -m 0700 "$BACKUP"
sudo cp -a /etc/sssd/sssd.conf "$BACKUP/"
sudo cp -a /etc/krb5.conf "$BACKUP/"
sudo cp -a /etc/nsswitch.conf "$BACKUP/"
```

Also preserve specifically affected PAM or sudoers files using the approved backup procedure. Confirm the backup exists, is protected, and matches the configuration before editing. If the change fails, restore only the affected approved file from the correct backup, validate syntax and restart the affected service as required. Do not remove the computer account or attempt a new join before diagnosing DNS, clock, keytab and trust.

### 21. Secure removal from the domain

1) Obtain the authorized change, confirm tested local recovery and record exact hostname, domain and computer DN.

2) Collect realm list, adcli testjoin, permitted principal metadata and service logs. Do not capture key values or passwords.

3) Execute the reviewed delegated realm leave procedure. Enter the credential interactively only; do not request default account deletion.

```text
sudo realm leave ad.brazilianscriptguy.example \
  --user=delegated-join --verbose
realm list
```

4) Verify the workstation no longer authorizes domain identities via the retired binding; validate local recovery. Verify actual SSSD configuration and cached-authentication policy rather than assuming realm leave cleans every local artifact.

5) Request the directory team to disable the identified object and retain it for the approved period.

6) Delete the AD object only after separate approval and retention requirements are fulfilled.

7) Remove authorized local alias mappings and personal directories only according to retention policy. To remove a previously recorded numeric override, use the original account identifier (not a guessed alias); perform cache invalidation only under the approved recovery window.

```text
sudo sss_override user-del '12345678901'
sudo sss_cache -E
```

Run the override removal while the relevant SSSD domain/cache is still available, if required by the approved procedure. If no override exists, omit the command. Preserve data, don't recursively delete homes, and verify local recovery and directory/DNS lifecycle evidence before closure.

### 22. Architecture restrictions and decisions

| Topic | Decision |
| --- | --- |
| Group Policy | Linux is not a Windows GPO client. Use approved equivalent controls, supported Linux GPO/MDM tooling where required; validate actual enforcement. |
| POSIX | Verify directory attributes and mapping policy; source reference uses SID mapping when POSIX attributes are not populated. |
| Numeric usernames | Use controlled local overrides only when justified and approved, without altering AD/Kerberos identity. |
| Sudo | Separate login and administration groups. |
| Machine password | SSSD/adcli automatic rotation for preferred design; no parallel Samba trust renewal. |
| PKI | Only verified corporate CA and enforced certificate/hostname verification. |
| Secrets | Never document passwords, keytab keys or private material. |
| Compliance | Join alone is insufficient; obtain final evidence on required controls. |

### 23. Completion checklist

| Verify before closure | Verify before closure |
| --- | --- |
| [ ] Approved hostname and asset ID. | [ ] Users and groups resolve correctly. |
| [ ] Computer in the approved OU. | [ ] Numeric alias tested if applicable. |
| [ ] DNS SRV discovery validated. | [ ] Login limited to authorized groups. |
| [ ] Approved time source synchronized. | [ ] Dedicated sudo group tested; denial confirmed. |
| [ ] Required ports from workstation VLAN verified. | [ ] Authorized AD password change tested. |
| [ ] Corporate CA independently verified. | [ ] Machine-password rotation enabled and evidence reviewed. |
| [ ] Required LDAPS/GC TLS name and chain verified. | [ ] Local recovery account tested. |
| [ ] Delegated join performed. | [ ] No unresolved persistent log errors. |
| [ ] SSSD configuration protected at 0600. | [ ] Evidence attached to ticket. |
| [ ] Machine trust and keytab principals valid. | [ ] Final status and exceptions recorded. |

### 24. Minimum evidence record

| Field | Required record |
| --- | --- |
| Date and operator | Date/time, authorized technician. |
| Workstation | Hostname, asset ID, approved IP and Ubuntu version. |
| AD | Domain, observed DC, OU DN and computer object ID. |
| Network | Approved DNS/NTP and required connectivity results. |
| PKI | Approved issuer/chain, expiry, fingerprint, name and verification result. |
| Identity | Redacted test identity, allowed/denied groups and resolution results. |
| Trust | adcli testjoin and redacted keytab principal metadata; no secrets. |
| Password | Tested AD user password change and machine-password rotation evidence, without recording values. |
| Compliance | PASS, WARN, FAIL or NOT TESTED per control. |
| Exceptions | Justification, owner, deadline and documented approval. |

## UNIT IX – Deployment and Configuration of Enterprise Printers

### 1. Inventory and network preparation

1) Confirm printer/MFP asset number, hardware model, serial number, approved location, firmware level, MAC address and support owner. Printers need not be AD computer objects unless the approved management architecture specifically requires it.

2) Submit MAC address and approved hostname to network infrastructure to reserve an address in the service range. Confirm VLAN, DHCP, DNS, routing, NAC and printer management reachability. Do not configure a duplicate static address.

3) Connect to the approved network and confirm the device acquires the reserved assignment. If reservation does not converge, renew using vendor-supported controls or arrange a controlled device restart; verify the actual resulting address with the network owner.

When the printer supports it, initiate DHCP acquisition from its physical control panel. After the reservation is approved, use vendor-supported lease renewal first. The original source also uses this physical sequence when an authorized service interruption is acceptable: disconnect the network cable; turn the printer off; wait briefly and power it on; once initialization completes, reconnect the cable; confirm the new reserved address through the panel or approved management interface. Do not do this during a critical print/scan operation. Confirm the reservation neither overlaps the dynamic pool nor conflicts with another device.

### 2. Secure device configuration

1) Access the embedded web server through approved HTTPS when supported. Verify the device identity and certificate trust. Update to a validated firmware version aligned with organizational change policy.

2) Replace default administrator credentials through the approved password-management process. Configure unique, scoped management access. Do not share credential values or retain them in the guide.

3) Configure hostname, location, contact and time source according to the naming inventory. Enable necessary device features and confirm memory/storage health. Apply data-at-rest and device retention requirements where supported.

4) Disable unused services, insecure management interfaces, unnecessary discovery and wireless features according to the device capabilities and organizational policy. Prefer secure management protocols, SNMPv3 and managed printing such as IPPS where compatible; do not open SMB, HTTP, LPD or raw port 9100 indiscriminately.

The source reference names RAW TCP/9100, SMB, HTTP/80 and LPD as enabled services. The public security baseline treats each as a service-specific exception, not a universal allow list: prefer HTTPS/IPPS; permit RAW/9100 or LPD only for approved print workflows and SMB only for the specific approved scan/file destination. Restrict firewall scope to required systems. Use SNMPv3 with approved authentication/privacy where supported; use SNMPv2 only when formally approved, restricted, and required by legacy monitoring. Never publish or disclose SNMP credentials. Configure the approved NTP hostname (example ntp.ad.brazilianscriptguy.example) and verify clock alignment.

5) Configure scan-to-network only through approved destination and least-privilege service identity. Validate SMB security and share permissions with the file service owner. Never use a privileged interactive user or store credentials in uncontrolled documentation.

### 3. Print service and client integration

1) Coordinate queue creation, driver package and friendly name with the print service owner. Use approved signed drivers and managed installation policy. Do not relax Point and Print or spooler security to bypass an installation restriction.

Agree on a consistent friendly queue name, such as PRN-NYC-SALES-01450 or PRN-BOS-MFP-00479, and include the name in the service desk record and inventory. Friendly printer names are display labels, not the strict 15-character computer/device hostname. If the vendor's architecture requires a domain identity, use the approved device/print-service account and object lifecycle; a printer is not automatically an AD computer object.

2) Apply the approved user or computer printer mapping policy, or other authorized installation mechanism. Confirm the queue and driver are correct, not a duplicate.

3) Test printing from an authorized user and, for MFP devices, scanning to the approved destination. Confirm security features, management monitoring and status reporting; record failures with the service desk.

| Acceptance check | Evidence |
| --- | --- |
| IP and hostname | Approved reservation, DNS and device identity. |
| Firmware and credentials | Version, update result and configured secure management (not passwords). |
| Protocols | Approved services only; management access scoped. |
| Printing | Correct queue, driver, installation and successful test page. |
| Scanning | Successful authorized scan to approved destination where applicable. |
| Inventory and handoff | Asset record, location, responsible owner and ticket. |

## UNIT X – Technical Appendices and Enterprise Standards

### 1. Hostname standardization

The original model uses a 15-character name with a three-character site code, one device-type character, six-character organizational unit code and five-digit asset identifier. ITSM-Templates-WKS defaults to 15 uppercase ASCII letters/digits and rejects digits-only names; the launcher does not enforce each segment's semantic content. The asset inventory and directory owner must validate those fields. Adopt a consistent organization-specific codebook rather than assuming airport codes are authoritative.

| Position | Length | Meaning | Example |
| --- | --- | --- | --- |
| 1–3 | 3 | Site or branch code | NYC |
| 4 | 1 | Device category | D (desktop) |
| 5–10 | 6 | Office/division/section code | SALESO |
| 11–15 | 5 | Asset number, zero-padded where required | 11704 |
| Combined | 15 | Illustrative hostname | NYCDSALESO11704 |
| Device type | Example | Meaning |  |
| D | NYCDSALESO11704 | Desktop workstation |  |
| L | NYCLSALESO11704 | Laptop workstation |  |
| P | NYCPSALESO11704 | Printer / multifunction printer |  |
| S | NYCSSALESO11704 | Standalone network scanner (proposed distinct type) |  |

The 2025 English appendix used P for both printers and network scanners, while the 2026 source distinguishes scanners with S. A distinct S is recommended for new deployments where the directory and inventory standard approves it; do not rename existing devices without an approved migration plan. A branch code must be unambiguous in the organization's registry. The historical examples below are illustrative; repeated city codes are not unique site identifiers.

The 2026 source distinguishes branch and headquarters formats for all four device types. Preserve that design distinction with generic US-English examples. Both formats fit the default 15-character validation. The branch model uses 3 site + 1 device + 6 department + 5 asset characters; a headquarters model may use 2 site + 1 device + 7 department + 5 asset characters. The source uses N for notebooks in its local convention; the public legacy English guide uses L for laptops. Choose the approved organization's codebook and record the decision; the examples below retain L, not N, and S as a distinct scanner type.

| Branch device | Site (1–3) | Type (4) | Department (5–10) | Asset (11–15) |
| --- | --- | --- | --- | --- |
| Desktop | NYC | D | SALESO | 11704 |
| Laptop | NYC | L | SALESO | 11704 |
| Printer / MFP | NYC | P | SALESO | 11704 |
| Network scanner | NYC | S | SALESO | 11704 |
| Headquarters device | Site (1–2) | Type (3) | Department (4–10) | Asset (11–15) |
| Desktop | HQ | D | SALES01 | 11704 |
| Laptop | HQ | L | SALES01 | 11704 |
| Printer / MFP | HQ | P | SALES01 | 11704 |
| Network scanner | HQ | S | SALES01 | 11704 |

The location list below is the original public US example list, replacing the source's organization-specific branch and advanced service location codes. Apply the same asset codebook to satellite offices, edge services and AD site/subnet naming where approved. Separate DNS site names and host naming constraints where needed. The public launcher validates the overall format, not location/asset-semantic accuracy.

| Region | City / Location | Code |
| --- | --- | --- |
| Northeast | Boston, MA | BOS |
| Northeast | New York City, NY | NYC |
| Northeast | Philadelphia, PA | PHL |
| Northeast | Washington, D.C. | DCA |
| Northeast | Hartford, CT | HFD |
| Northeast | Buffalo, NY | BUF |
| Northeast | Pittsburgh, PA | PIT |
| Northeast | Wilmington, DE | ILG |
| Northeast | Richmond, VA | RIC |
| Southeast | Atlanta, GA | ATL |
| Southeast | Charlotte, NC | CLT |
| Southeast | Miami, FL | MIA |
| Southeast | Orlando, FL | MCO |
| Southeast | Jacksonville, FL | JAX |
| Southeast | Tampa, FL | TPA |
| Southeast | Nashville, TN | BNA |
| Southeast | Raleigh, NC | RDU |
| Southeast | Birmingham, AL | BHM |
| Southeast | Mobile, AL | MOB |
| Southeast | Jackson, MS | JAN |
| Southeast | New Orleans, LA | MSY |
| Midwest | Chicago, IL | ORD |
| Midwest | Detroit, MI | DTW |
| Midwest | Minneapolis, MN | MSP |
| Midwest | Indianapolis, IN | IND |
| Midwest | Kansas City, MO | MCI |
| Midwest | Cleveland, OH | CLE |
| Midwest | Milwaukee, WI | MKE |
| Midwest | Columbus, OH | CMH |
| Midwest | Omaha, NE | OMA |
| Midwest | Fargo, ND | FAR |
| South | Dallas, TX | DFW |
| South | Houston, TX | HOU |
| South | Austin, TX | AUS |
| South | San Antonio, TX | SAT |
| South | Oklahoma City, OK | OKC |
| South | Memphis, TN | MEM |
| South | Louisville, KY | SDF |
| South | El Paso, TX | ELP |
| West | Las Vegas, NV | LAS |
| West | Los Angeles, CA | LAX |
| West | San Diego, CA | SAN |
| West | San Francisco, CA | SFO |
| West | Seattle, WA | SEA |
| West | Portland, OR | PDX |
| West | Spokane, WA | GEG |
| West | Salt Lake City, UT | SLC |
| West | Long Beach, CA | LGB |
| West | Eugene, OR | EUG |
| Mountain | Denver, CO | DEN |
| Mountain / Plains | Albuquerque, NM | ABQ |
| Mountain / Plains | Boise, ID | BOI |
| Mountain / Plains | Colorado Springs, CO | COS |
| Mountain / Plains | Billings, MT | BIL |
| Mountain / Plains | Rapid City, SD | RAP |
| Pacific Islands | Honolulu, HI | HNL |
| Alaska | Anchorage, AK | ANC |
| Alaska | Fairbanks, AK | FAI |
| Border Gateways | San Ysidro, CA (MX Border) | SYS |
| Border Gateways | Nogales, AZ (MX Border) | NOG |
| Border Gateways | Buffalo, NY (Canada Border) | BUF |
| Border Gateways | Detroit, MI (Canada Border) | DTW |

### 2. Deployment profile reference

| Profile group | Behavior and validation |
| --- | --- |
| SchemaVersion, Organization, ComputerDescription, ExpectedForest, HostnameLength | Required profile contract. ExpectedForest must be an approved DNS forest name; hostname length is 1–15. |
| EnableRdp, RdpRemoteAddresses | Disabled by default; use explicit restricted IP/CIDR addresses and NLA when enabled. |
| LegacyApplicationPath, LegacyApplicationGroupSid, EnableLegacyRemediation | Optional approved scope. Do not grant broad access or enable legacy remediation by default. |
| EnableManagedHosts, HostsSource | Disabled by default; authorized local source and managed block. Existing unmanaged entries preserved. |
| EnableCorporateCA, CertificatePath, CertificateSha256 | Disabled by default; existing approved root certificate and independently verified SHA-256. |
| WsusUrl, WsusTargetGroup, InitializeWsusIdentity, RunWsusDetection | Optional approved HTTPS WSUS; identity initialization and detection opt-in. |
| ApplyWsusSchedule, WsusScheduledInstallTime, WsusDetectionFrequencyHours | Optional schedule only for configured WSUS; valid hour 0–23, interval 1–22 hours. |
| Homepage, SupportUrl, RegisteredOwner, EnableBranding, EnableLockScreenPolicy | Optional branded settings; approved HTTPS endpoints and supported Windows policy. Lock screen requires branding. |
| EnableDesktopPayload, DesktopPortals, DesktopApplications, DesktopShares | Optional public/new-user desktop additions with authorized links; retain existing conflicts. |
| RestoreNativeAdminShares | Explicit opt-in; review prior registry state and approved security policy. |

### 3. Package and recovery inventory

The public edition distributes generic settings and references rather than actual production credentials, private keys, internal certificates or institutional documents. The eight image references in Assets\CustomImages are not authoritative for active deployment until reviewed and integrated. Assets\Themes\Build-PublicAppearanceAssets.ps1 generates a standalone neutral image/theme bundle locally; test the native theme import before distribution. Original recovery images in Assets\MainDocs\DefaultUsersAccountImages are reference material, not part of the managed provisioning flow.

The existing 2025 public hosts blocklist is not an automatically approved live security control. Review license, age, conflicts and need with the security team. When managed hosts are enabled, supply the approved source and allow the managed-block procedure to preserve unmanaged entries. Do not replace the entire system hosts file or use an unreviewed blocklist as a substitute for DNS or endpoint security.

### 4. Final operational checklist and evidence record

| Required field | Record / evidence |
| --- | --- |
| Device and owner | Asset number, hostname, user/service owner, location, OS build. |
| Change and profile | Approved ticket, package version, external profile revision. |
| Initial prerequisites | Backup, local recovery, network, OS and security health. |
| Gate 1 | Pre-domain check status and log. |
| Gate 2 | Pre-domain application status and log. |
| Gate 3 | Convergence status, configured/active hostname, restart where applicable. |
| Domain join | Domain, forest, approved OU, delegated process and membership evidence. |
| Gate 4 | Forest, secure channel, DC discovery, DNS and Group Policy evidence. |
| Gate 5 | DNS registration request, computer policy refresh and repeated validation. |
| Service checks | Approved identity, applications, data, printers, CA/WSUS, appearance if enabled. |
| Exceptions | Control, severity, owner, justification, deadline and approval. |
| Handoff | Date/operator and L2 or service owner acceptance; final PASS/WARN/FAIL/NOT TESTED. |

### 5. Technical references and release verification

The controlling public repository is https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS. Review README.md, Config\Deployment.example.json, PREPARATION-ITSM-Templates-L1.html, Assets\MainDocs\File-Migration-Reconciliation.csv, Assets\MainDocs\Registry-Policy-Reconciliation.csv and Tests\README.md against the deployed revision. The current edition is an alignment of the original June 19, 2025 application guide and the November 2026 operational methodology; it is not certification to ISO/IEC 20000 or proof of production validation. Static repository checks and integrity hashes do not replace Windows 10/11 runtime pilot testing.

### 6. Source reconciliation and public-edition boundaries

| Portuguese source unit | Public equivalent and disposition |
| --- | --- |
| I – Foundations and premises | Prerequisites, organization roles, weekly/monthly reporting guidance, folder roles, trusted staging and execution constraints retained; institutional names and DML paths replaced. |
| II – Windows preparation | OOBE, accounts, printer cleanup, DHCP/DNS/IPv6, servicing and restart cycles retained; no disruptive reset. |
| III – Standardization | Hostname, network connection label, volume label, computer description, dedicated-service reservations and three pre-domain actions retained; profile supplies public settings. |
| IV – Domain join | Reviewed MOTW resolution, pre-domain control inventory, warning/failure mapping, delegated join and restart retained; public console numbering and exit semantics take precedence. |
| V – Post-join | Audit/apply controls, DNS registration, GPO evidence, CA/WSUS, reboot and user-service checks retained; all 19 source log functions mapped to external policy evidence. No fixed institutional GPO or source-only GUI features claimed. |
| VI – Domain removal | Manual and reviewed standalone two-stage unjoin/cleanup, reboot and AD/DNS lifecycle retained. No automatic deletion or forced use of a legacy helper. |
| VII – macOS | All preparation, time, GUI bind, mobile accounts, SMB, post-check and escalation steps retained; legacy ntpd procedure limited to supported legacy systems. |
| VIII – Linux | All 24 numbered subsections, command families, technical tables, credential/PKI controls, override, sudo, password, trust rotation, recovery and retirement reconciled. No source-specific identifiers or claims of public Linux certification. |
| IX – Printers | All physical network, firmware, credentials, protocols, SNMP, NTP, storage, scan, reservations, power cycle and friendly queue procedures retained; insecure services conditional on approved policy. |
| X – Appendices | Branch and headquarters formats for desktop, laptop, printer/MFP and scanner, plus public geographic code examples, profile, release integrity and evidence. Actual source institutional names, codes and regional inventory excluded. |

The public manual preserves the operational intent of the full reference without reproducing confidential institutional certificates, fingerprints, addresses, personal identifiers, organizational group names, OU hierarchy or proprietary documents. Source pilot attestations are not represented as public validation results. Source-specific controls not implemented by the public scripts are identified as external checks or changed behavior. No runtime deployment is claimed.

Additional technical platform references: Ubuntu Server documentation, Active Directory integration using SSSD (https://documentation.ubuntu.com/server/how-to/sssd/with-active-directory/); Apple Directory Utility, Configure domain access (https://support.apple.com/guide/directory-utility/diru11f4f748/mac) and Set up mobile user accounts (https://support.apple.com/guide/directory-utility/diruc37c9dad/mac); SSSD project documentation (https://sssd.io/). Verify current platform support and approved organizational policy before using examples.
