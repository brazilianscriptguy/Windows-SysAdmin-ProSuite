"""Validate the canonical content-only ProSuite NuGet archive before publication."""
import argparse
from pathlib import Path
import xml.etree.ElementTree as ET
import zipfile

PACKAGE_ID = "sysadmin-prosuite"
MODULES = (
    "BlueTeam-Tools", "Core-ScriptLibrary", "ITSM-Templates-SVR",
    "ITSM-Templates-WKS", "ProSuite-Hub", "SysAdmin-Tools",
)
ROOT_FILES = ("README.md", "LICENSE.txt", "CHANGELOG.md", "CITATION.cff", "icon.png")


def verify(directory: Path, version: str) -> None:
    packages = list(directory.glob("*.nupkg"))
    expected = f"{PACKAGE_ID}.{version}.nupkg"
    if len(packages) != 1 or packages[0].name != expected:
        raise ValueError(f"Expected exactly {expected}; found {[p.name for p in packages]}")
    with zipfile.ZipFile(packages[0]) as archive:
        bad_entry = archive.testzip()
        if bad_entry:
            raise ValueError(f"Corrupt ZIP entry: {bad_entry}")
        members = set(archive.namelist())
        specs = [name for name in members if "/" not in name and name.endswith(".nuspec")]
        if len(specs) != 1:
            raise ValueError("Expected one root .nuspec")
        metadata = ET.fromstring(archive.read(specs[0])).find("{*}metadata")
        if metadata is None:
            raise ValueError("Missing package metadata")
        for field, expected_value in (
            ("id", PACKAGE_ID), ("version", version), ("readme", "README.md"),
            ("license", "LICENSE.txt"), ("icon", "icon.png"),
        ):
            actual = metadata.findtext(f"{{*}}{field}")
            if actual != expected_value:
                raise ValueError(f"Unexpected {field}: {actual!r}; expected {expected_value!r}")
        if metadata.findall(".//{*}dependency"):
            raise ValueError("Unexpected NuGet dependency in aggregate content/tools package")
        required = set(ROOT_FILES) | {f"tools/{module}/README.md" for module in MODULES}
        missing = required - members
        if missing:
            raise ValueError(f"Missing package entries: {sorted(missing)}")
        print(f"Verified {expected}: six module READMEs, metadata, content and ZIP integrity")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("version")
    arguments = parser.parse_args()
    verify(arguments.directory, arguments.version)
