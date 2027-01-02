#!/usr/bin/env python3
"""Read-only plan for replacing previously published managed ZIP releases."""
import argparse
import json
import re
import sys

MANAGED_PREFIXES = (
    "ADCS-Management-Tools", "AD-SSO-Integrations", "All-Repository-Files",
    "BlueTeam-Tools", "Core-ScriptLibrary", "GPO-Templates",
    "ITSM-Templates-SVR", "ITSM-Templates-WKS", "ProSuite-Hub",
    "READMEs-Files-Package", "SysAdmin-Tools", "WSUS-Management-Tools",
)
LEGACY_PREFIXES = ("GPOs-Templates", "AD-SSO-APIs-Integration")
TAG_PATTERN = re.compile(
    r"^(?:" + "|".join(map(re.escape, MANAGED_PREFIXES + LEGACY_PREFIXES))
    + r")-[0-9]{8}-[0-9a-fA-F]{7,40}(?:-preview)?$"
)


def plan(pages, suffix):
    if not re.fullmatch(r"[0-9]{8}-[0-9a-f]{7}", suffix):
        raise ValueError("Unexpected candidate suffix")
    if not isinstance(pages, list) or any(not isinstance(page, list) for page in pages):
        raise ValueError("Expected paginated GitHub Releases results")
    keep = {f"{prefix}-{suffix}-preview" for prefix in MANAGED_PREFIXES}
    seen = set()
    result = []
    for page in pages:
        for release in page:
            tag = release["tag_name"]
            release_id = release["id"]
            if not isinstance(tag, str) or type(release_id) is not int or release_id <= 0:
                raise ValueError("Malformed release metadata")
            if release_id in seen:
                raise ValueError("Duplicate release ID in snapshot")
            seen.add(release_id)
            if release["draft"] is False and release["published_at"] and TAG_PATTERN.fullmatch(tag) and tag not in keep:
                result.append((release_id, tag))
    return sorted(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("suffix")
    args = parser.parse_args()
    for release_id, tag in plan(json.load(sys.stdin), args.suffix):
        print(f"{release_id}\t{tag}")


if __name__ == "__main__":
    main()
