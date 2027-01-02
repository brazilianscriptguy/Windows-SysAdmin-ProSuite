# Release readiness and distribution

The weekly release workflow builds ZIP archives and SHA-256 sidecars from a specific commit. Pull requests that modify the workflow also exercise the build without publication. Scheduled builds do not publish or prune releases.

A maintainer can explicitly dispatch the workflow with `publish_preview: true` on main to publish verified prerelease candidates. Each package receives a source commit and readiness notice, and all candidate archives are checked before publication begins. Existing release artifacts and tags are retained; no automatic deletion or overwrite occurs.

ITSM-Templates-WKS and Active Directory SSO Integrations require documented operational acceptance before stable production distribution. ITSM-Templates-SVR is documentation-only until its implementation is added and validated. The aggregate package includes these components and must not be labeled production-ready on the strength of static checks alone.

NuGet manual dispatch builds a package artifact by default. Explicitly set `publish_package: true` to publish from main; stable versions additionally require `confirm_operational_acceptance: true` after documented operational acceptance. A prerelease version remains a candidate. The build job has read-only repository permissions; only the explicit publication job receives package write access after downloading and verifying the candidate artifact.

Stable publication and retention policy require a separate maintainer review, including operational test records, source commit, release notes and package integrity. Review CHANGELOG previews and merge relevant entries before publication.
