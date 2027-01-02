#!/usr/bin/env python3
"""Read-only WKS release verification; no endpoint changes."""
import hashlib
import json
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path
from urllib.parse import unquote

root = Path(__file__).resolve().parents[1]
repo = root.parent
errors = []
def require(ok, message):
    if not ok:
        errors.append(message)
def digest(f):
    return hashlib.sha256(f.read_bytes()).hexdigest().upper()

manifest = json.loads((root / "MANIFEST-SHA256.json").read_text(encoding="utf-8-sig"))
actual = {f.relative_to(root).as_posix(): f for f in root.rglob("*") if f.is_file() and f != root / "MANIFEST-SHA256.json"}
seen = set()
for row in manifest:
    path = row["path"]
    require(not path.startswith("/") and ".." not in Path(path).parts and "\\" not in path, f"Unsafe manifest path: {path}")
    require(path not in seen, f"Duplicate manifest entry: {path}")
    seen.add(path)
    f = actual.get(path)
    require(f is not None and not f.is_symlink() and f.stat().st_size == row["size"] and digest(f) == row["sha256"], f"Missing or mismatched file: {path}")
require(set(actual) == seen, f"Unlisted/missing files: {sorted(set(actual) ^ seen)}")
for f in root.rglob("*"):
    require(not f.is_symlink(), f"Symlink: {f}")
    if not f.is_file():
        continue
    if f.suffix == ".json":
        json.loads(f.read_text(encoding="utf-8-sig"))
    elif f.suffix == ".xml":
        ET.parse(f)
    elif f.suffix in {".jpg", ".png", ".bmp"}:
        sig = f.read_bytes()[:8]
        require(sig.startswith({".jpg": b"\xff\xd8", ".png": b"\x89PNG\r\n\x1a\n", ".bmp": b"BM"}[f.suffix]), f"Image format mismatch: {f.name}")
    elif f.suffix in {".md", ".html"}:
        content = f.read_text(encoding="utf-8-sig")
        urls = re.findall(r"\]\(([^)]+)\)", content) if f.suffix == ".md" else re.findall(r'href="([^"]+)"', content)
        for url in urls:
            if url.startswith(("http://", "https://", "#", "mailto:")):
                continue
            path = unquote(url.split("#", 1)[0])
            if path:
                target = (f.parent / path).resolve()
                # Standalone archives may not contain external repo documentation.
                if target.is_relative_to(root) or (repo / "sysadmin-prosuite.nuspec").exists():
                    require(target.exists(), f"Missing link: {f.relative_to(root)} -> {path}")
    elif f.suffix == ".exe":
        errors.append(f"Unexpected bundled executable: {f.name}")
stem = "JANUARY-01-2027-ITSM-Templates Application Guide for Windows 10 and 11"
a = root / (stem + ".pdf")
b = root / "Assets/MainDocs/CheckListOrigin" / (stem + ".pdf")
require(a.is_file() and b.is_file() and digest(a) == digest(b), "Guide PDF copies differ or are absent")
hosts = root / "Assets/Networking/Hosts/hosts.example"
require(all(not l.strip() or l.lstrip().startswith("#") for l in hosts.read_text(encoding="utf-8").splitlines()), "Shipped hosts example must be inert")
nuspec = repo / "sysadmin-prosuite.nuspec"
if nuspec.exists():
    xml = ET.parse(nuspec)
    paths = [x.attrib["src"] for x in xml.iter() if x.tag.endswith("}file") and "src" in x.attrib and x.attrib["src"].startswith("ITSM-Templates-WKS\\")]
    for path in paths:
        if "*" not in path:
            require((repo / path.replace("\\", "/")).is_file(), f"NuGet source missing: {path}")
hub = repo / "ProSuite-Hub/Manifest.json"
if hub.exists():
    def walk(x):
        if isinstance(x, dict):
            if x.get("domain") == "ITSM-Templates-WKS" and "path" in x: yield x
            for v in x.values(): yield from walk(v)
        elif isinstance(x, list):
            for v in x: yield from walk(v)
    entries = list(walk(json.loads(hub.read_text(encoding="utf-8-sig"))))
    require(len(entries) == 1 and entries[0].get("path") == "ITSM-Templates-WKS\\ITSM-Templates-WKS.ps1", "Hub launcher catalog mismatch")
if errors:
    print("\n".join("FAIL: " + e for e in errors), file=sys.stderr)
    sys.exit(1)
print(f"PASS: {len(seen)} exact manifest entries, documentation links, image headers, guide copies and available distribution references.")
