# ITSM-Templates-WKS
Enterprise Workstation Standardization and Operational Deployment Guide
**2027 Public US-English Edition | BrazilianScriptGuy | Draft for pilot validation**

Public adaptation of the 2025 application guide and November 2026 operational model. This is not a production certification.

## Unit I - Foundations and operational prerequisites
### Purpose
Standardize Windows client preparation, domain integration and post-domain validation using the public ITSM-Templates-WKS model. This candidate supports an administrator-controlled local workflow. A package hash is an integrity check, not publisher authentication.

### Ownership
The service desk coordinator owns the approved change, inventory and rollout schedule. Level 1 executes only the reviewed console workflow; Level 2 resolves baseline, application and endpoint exceptions. Directory, network and PKI teams approve forest, delegated join, DNS, DHCP, time, CA and update service settings.

### Before staging
Confirm a supported OS image or approved servicing channel, asset ID, local administrative recovery, delegated join credentials, current backup, intended AD computer object and OU, and network connectivity. Confirm VLAN, DHCP, DNS, AD Sites and Services and static reservations through the network team, including printer and dedicated-service endpoints.

### Package handling
Copy the entire trusted package to an administrator-controlled local folder, not directly from a ZIP or network share. Verify the manifest before proceeding. Review the file download provenance and organization signing policy. Never bypass execution policy, disable protections or publish internal configuration.

### Stop conditions
Stop for unknown infrastructure, unavailable recovery, manifest failure, wrong phase, or unapproved configuration. Document warnings and escalate unresolved failures before continuing.


## Unit II - Preparing and updating Windows
### Image
Use an approved Windows client image and properly generalized Sysprep deployment. Verify edition, build, servicing eligibility, local recovery access, endpoint security, and required application versions. Do not clone a previously joined machine using an unsupported process.

### Accounts and devices
Review local accounts, printer queues and peripheral inventory. Remove obsolete resources only under an approved change; preserve data and accessibility devices. Verify approved local administrator and endpoint protection health.

### Networking
Retain site-provided DHCP, IP and DNS configuration unless a documented exception is approved. Confirm DNS reachability, time and domain controller discovery; do not reset adapters or overwrite corporate DNS servers.

### Updates
Complete the approved OS update and restart cycle before pre-domain application. If WSUS is selected, configure the approved HTTPS endpoint and optional target group. Identity reset and search are separate explicit opt-ins. Resolve pending installations or restart requirements before changing the baseline.

### Evidence
Record image version, current hostname, build, patch compliance, approved profile revision and any unresolved exceptions. Retain the change ticket and recovery evidence.


## Unit III - Standardizing the standalone workstation
### Launch
Open elevated Windows PowerShell 5.1 from the trusted local module directory. Set ITSM_WKS_PROFILE to the administrator-controlled external JSON profile, then launch ITSM-Templates-WKS.ps1. Review the current phase and selected profile.

### Gate 1: validate
Select Pre-domain check. The workstation must be standalone, client edition, package integrity valid and profile parseable. Review network and security observations. A failure blocks application.

### Gate 2: apply
Confirm the pre-domain application. The controller imports the approved baseline and calls components for firewall, network audit, optional scoped RDP, application ACL, description, desktop, hosts, appearance, CA and profile policies. It does not join the domain or reboot automatically.

### Hostname
Prepare the approved workstation name using the separate hostname action. The default length is 15 uppercase ASCII letters/digits, not digits alone; the profile may set another length up to 15. Resolve naming collisions with directory administration.

### Gate 3: convergence
Run Convergence check. Require the baseline and selected policy checks to pass. Confirm the configured and active hostname. If a restart is required, save work, restart through the authorized control, relaunch and confirm the active name before joining.


## Unit IV - Joining Active Directory
### Eligibility
Only join after the pre-domain phase has passed and the active hostname matches the approved name. Review DNS servers received from the corporate network, time, DC discovery, delegated join account and approved destination OU.

### Join procedure
Use the organization-approved Windows domain-join procedure and delegated credential. Do not embed credentials in the deployment profile or scripts. Do not use a legacy domain compatibility bypass. Confirm forest and domain names with the directory team.

### Restart
Restart after a successful domain join as required by Windows. Sign in through the approved local or domain administrative process. Do not remove the recovery account until domain access, LAPS and operational controls are verified.

### Verification
Check domain membership, intended computer object and OU, DNS registration, secure channel and discovery of a domain controller. If membership is wrong, stop and coordinate correction with the directory team; do not repeatedly rejoin without root-cause review.

### Handoff
Open the console again in post-domain mode. Record the join outcome and initiate the post-domain validation gate.


## Unit V - Post-domain configuration and compliance
### Gate 4: validate
Run Post-domain check. Verify the expected forest, domain membership, domain controller discovery, computer secure channel and Group Policy readiness. Confirm DNS and optional CA/WSUS configuration. Resolve any blocking result before application.

### Gate 5: apply
Confirm Apply post-domain. The controller requests DNS registration and computer Group Policy refresh, then repeats validation. Corporate GPO remains authoritative. No broad network reset or forced reboot is performed.

### Management policies
Verify effective computer and user policy, approved endpoint protection, administrative access, local recovery, time synchronization, enterprise certificates, Windows Update and application availability. Registry writes alone do not establish effective policy compliance.

### Experience
Verify approved account pictures, wallpaper, optional lock screen, new-user desktop and shortcuts; deploy the staged Start/Taskbar layouts through the supported GPO or MDM channel. Check current and new user profiles independently.

### Acceptance
Collect the transcript, observed exit code, active hostname, forest and secure-channel result, policy evidence, unresolved warnings and service check. Arrange a controlled restart where required and repeat relevant validation. Do not mark a machine compliant until the deployment owner accepts the evidence.


## Unit VI - Domain removal and workstation decommissioning
### Authorization
Obtain approval for the workstation retirement, replacement, transfer or troubleshooting event. Confirm data retention, backup, encryption recovery, alternate local administrator access and inventory ownership.

### Directory and device
Coordinate AD computer object lifecycle, DNS, DHCP reservations, endpoint management and certificates with the responsible teams. Domain removal is a separate administrative workflow; it is not part of the provisioning controller.

### Procedure
Use the approved Windows system domain/workgroup controls or reviewed administrative tooling, with delegated authorization. Confirm local account access before removing domain membership and restart as required. Do not delete domain user data indiscriminately.

### Directory cleanup
Disable or remove directory objects only according to retention and ownership policy. Revoke certificates and remove management records only under the relevant lifecycle procedures; DNS and DHCP cleanup must be coordinated.

### Evidence
Record approvals, previous and current membership, recovery verification, inventory update and closure. The standalone unjoin tool in AdditionalSupportScipts requires separate review; do not run it as a normal phase.


## Unit VII - macOS integration with Active Directory
### Boundary
This is a separate reference procedure, not automation delivered by the Windows PowerShell module. Confirm the approved macOS version, management platform and identity architecture before considering traditional directory binding.

### Plan
Use an approved asset name, device inventory and network profile. Confirm DNS, time, Kerberos reachability, certificate trust and network access to the expected forest. Modern organizations may use platform SSO or MDM-supported identity integration instead of binding.

### Integration
If directory binding is explicitly approved, use the supported macOS directory service configuration with delegated rights and the intended computer object/OU. Do not store administrative credentials in scripts. Verify whether mobile accounts, directory lookup and login behavior are appropriate to the design.

### Validation
Confirm directory discovery, intended identity resolution, user authentication, local recovery, keychain and certificate trust, managed policies and approved file services. Test both connected and disconnected behavior where applicable.

### Removal
Follow the approved unbind and device-management procedure. Preserve user data and access recovery; coordinate directory object cleanup independently.


## Unit VIII - Linux integration with Active Directory
### Boundary
This is a separate reference procedure for a managed Linux workstation, not a Windows provisioning script. Use a supported distribution and approved identity mechanism; Ubuntu LTS may use realmd/adcli, SSSD, Kerberos and PAM.

### Prepare
Confirm asset naming, DNS discovery, synchronized clock, network reachability, approved repositories, local recovery and delegated join rights. Plan the intended login format, directory search boundaries, group-based access and home directory policy.

### Join
Use the distribution-supported realm discovery and join process with delegated authorization. Validate that the intended machine account is created. Configure SSSD and PAM through the approved management path; protect machine keytabs and sensitive files.

### Access control
Explicitly allow the organization's authorized workstation access groups, and delegate sudo only to approved administrative groups. Do not grant unrestricted directory-wide login or broad sudo by default. Validate identity mapping and avoid renaming directory objects to accommodate local name display.

### Acceptance
Verify realm membership, identity resolution, Kerberos tickets, password change where supported, authorized/unauthorized login, home creation and group-based sudo. Confirm time, CA trust, updates, logs and management compliance. Domain membership alone is not compliance. Removal and object disposition require separate approval.


## Unit IX - Enterprise printer and multifunction deployment
### Inventory and reservation
Record approved model, asset identifier, MAC address, site, assigned IP reservation and intended print service. Coordinate DNS and DHCP with the network team. A printer does not acquire an AD computer account merely by being advertised or named in the directory.

### Secure setup
Update device firmware through approved channels, change factory administrative credentials using secure management procedures, enable supported encrypted management where possible and restrict management access. Review SNMP, scanning, address book and protocol exposure.

### Print services
Use approved drivers and a supported print server or direct-IP model. Apply print deployment through authorized GPO/MDM where appropriate. Preserve spooler hardening and avoid unsafe driver installation exceptions.

### Scan to network
Use an approved least-privilege service identity or supported modern authentication. Verify destination ACLs, security protocol compatibility, retention and access. Do not put credentials in shared documentation.

### Acceptance
Print test page, verify queue name, duplex/color settings, scanning and access scope. Confirm device certificates where relevant; record configuration evidence and support ownership. Escalate driver, spooler and security failures.


## Unit X - Technical appendices and standards
### Naming
Default hostname format is 15 uppercase alphanumeric characters, not all numeric. Define site, asset class, organizational unit and unique asset code separately. Example: MIADSALESO11704. Printer and server naming may use independently approved standards.

### Profile fields
Review the external profile example. Forest is a reserved illustrative DNS name until replaced. HTTPS WSUS, CA hash, scoped RDP, homepage, OEM fields, optional lock-screen policy, approved shortcuts and native administrative-share restoration are explicit settings.

### Logs and recovery
Transcripts and selected backups reside below ProgramData/BrazilianScriptGuy-ITSM-Templates-WKS. The package does not implement a universal transaction rollback. Retain snapshots/backups, avoid indiscriminate reruns and document rollback decisions.

### Package and policy evidence
Use MANIFEST-SHA256.json and the registry reconciliation CSV. Preserve existing UNC hardening and domain-owned update/reboot policy. Reference REG examples are not imports. Verify effective settings and runtime behavior independently.

### Release validation
Pilot a fresh supported client and previously configured client. Check disabled and enabled optional features, adverse configuration, malformed profile, wrong phase, failed manifest, recovery, current/new user appearance, AD/PKI/WSUS and repeated execution. Release only after the owner approves evidence.

