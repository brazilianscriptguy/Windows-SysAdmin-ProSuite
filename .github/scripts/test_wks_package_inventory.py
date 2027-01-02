"""Exercise the WKS package verifier against inert synthetic files only."""
import hashlib
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path


def run_fixture(verifier: Path) -> tuple[int, int, str]:
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp) / "ITSM-Templates-WKS"
        (root / "Tests").mkdir(parents=True)
        shutil.copyfile(verifier, root / "Tests/verify_package.py")
        stem = "JANUARY-01-2027-ITSM-Templates Application Guide for Windows 10 and 11.pdf"
        guide = root / "Assets/MainDocs/CheckListOrigin" / stem
        guide.parent.mkdir(parents=True)
        guide.write_bytes(b"synthetic matching guide")
        (root / stem).write_bytes(guide.read_bytes())
        hosts = root / "Assets/Networking/Hosts/hosts.example"
        hosts.parent.mkdir(parents=True)
        hosts.write_text("# synthetic inert example\n", encoding="utf-8")
        rows = [
            {"path": f.relative_to(root).as_posix(),
             "sha256": hashlib.sha256(f.read_bytes()).hexdigest().upper(),
             "size": f.stat().st_size}
            for f in sorted(root.rglob("*")) if f.is_file()
        ]
        (root / "MANIFEST-SHA256.json").write_text(json.dumps(rows), encoding="utf-8")
        command = [sys.executable, str(root / "Tests/verify_package.py")]
        valid = subprocess.run(command, capture_output=True, text=True, check=False)
        nested = root / "nested/MANIFEST-SHA256.json"
        nested.parent.mkdir()
        nested.write_text("{}", encoding="utf-8")
        invalid = subprocess.run(command, capture_output=True, text=True, check=False)
        return valid.returncode, invalid.returncode, invalid.stderr


if __name__ == "__main__":
    verifier = Path(sys.argv[1]) if len(sys.argv) == 2 else Path("ITSM-Templates-WKS/Tests/verify_package.py")
    valid, invalid, details = run_fixture(verifier)
    assert valid == 0, "valid synthetic package was rejected"
    assert invalid == 1 and "nested/MANIFEST-SHA256.json" in details, "unlisted nested package manifest was accepted"
    print("PASS: valid synthetic package accepted; unlisted nested manifest refused.")
