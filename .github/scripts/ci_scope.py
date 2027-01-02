"""Select advisory lint scope from the actual checked-out PR merge tree.

Full scans are preserved for non-PR events, policy changes, and uncertain diffs.
No rule, severity, or source finding is suppressed.
"""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path, PurePosixPath
import re
import subprocess


PS_ROOTS = {
    "BlueTeam-Tools", "Core-ScriptLibrary", "ITSM-Templates-SVR",
    "ITSM-Templates-WKS", "ProSuite-Hub", "SysAdmin-Tools",
}
PS_PRUNE = {".git", "node_modules", "dist", "build", "artifacts", ".next"}
PRETTIER_EXTENSIONS = {".js", ".ts", ".jsx", ".tsx", ".css", ".json", ".md", ".yml", ".yaml"}
WORKFLOWS = {
    "powershell": "psscriptanalyzer-sarif-reports.yml",
    "prettier": "prettier-code-format-check.yml",
    "editorconfig": "editorconfig-check.yml",
}


def git_paths(root: Path, *args: str) -> list[str]:
    raw = subprocess.check_output(["git", *args], cwd=root)
    return [p.decode("utf-8", errors="strict") for p in raw.split(b"\0") if p]


def policy_changed(path: str, tool: str) -> bool:
    p = PurePosixPath(path)
    name = p.name.casefold()
    if path in {".github/scripts/ci_scope.py", ".github/scripts/test_ci_scope.py",
                f".github/workflows/{WORKFLOWS[tool]}"}:
        return True
    if name in {".gitattributes", ".gitmodules", ".gitignore"}:
        return True
    if tool == "powershell":
        return name.startswith(".psscriptanalyzer") or name == "psscriptanalyzersettings.psd1"
    if tool == "prettier":
        return (name.startswith(".prettierrc") or name.startswith("prettier.config.")
                or name in {".prettierignore", ".editorconfig", "package.json",
                            "package-lock.json", "pnpm-lock.yaml", "yarn.lock", "bun.lock", "bun.lockb"})
    return name in {".editorconfig", ".ecrc", ".editorconfig-checker.json"}


def eligible(path: str, tool: str) -> bool:
    p = PurePosixPath(path)
    suffix = p.suffix.casefold()
    if tool == "powershell":
        return (len(p.parts) > 1 and p.parts[0] in PS_ROOTS
                and suffix in {".ps1", ".psm1", ".psd1"}
                and not any(x.casefold() in PS_PRUNE for x in p.parts[:-1])
                and tuple(x.casefold() for x in p.parts[:2])
                != ("sysadmin-tools", "grouppolicyobjects-templates"))
    if tool == "prettier":
        return suffix in PRETTIER_EXTENSIONS
    return True


def full(reason: str) -> dict:
    return {"mode": "full", "reason": reason, "paths": []}


def choose_scope(root: Path, tool: str, event_name: str, event: dict) -> dict:
    if event_name != "pull_request":
        return full("non-PR event")
    try:
        base = event["pull_request"]["base"]["sha"]
        if not isinstance(base, str) or not re.fullmatch(r"[0-9a-fA-F]{40,64}", base):
            return full("unverified PR base SHA")
        # actions/checkout uses the PR merge commit. Only compare its tree against
        # the event's verified ancestor, not an arbitrary branch name.
        if subprocess.run(["git", "merge-base", "--is-ancestor", base, "HEAD"],
                          cwd=root, stdout=subprocess.DEVNULL,
                          stderr=subprocess.DEVNULL).returncode != 0:
            return full("PR base is not an ancestor of checkout")
        changed = git_paths(root, "diff", "--name-only", "--no-renames", "-z", base, "HEAD", "--")
        if any(policy_changed(p, tool) for p in changed):
            return full("lint policy or workflow changed")
        tracked = set(git_paths(root, "ls-files", "-z"))
        selected = sorted({p for p in changed if p in tracked and eligible(p, tool)})
        if not selected:
            return full("no surviving eligible changed paths")
        for p in selected:
            candidate = root / p
            if not candidate.is_file() or candidate.is_symlink():
                return full("changed path is not an available regular file")
        return {"mode": "changed", "reason": "verified PR merge-tree diff", "paths": selected}
    except (KeyError, TypeError, OSError, UnicodeError, subprocess.CalledProcessError):
        return full("diff unavailable; conservatively use full scan")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("tool", choices=WORKFLOWS)
    parser.add_argument("--manifest", type=Path, required=True)
    parser.add_argument("--nul", type=Path)
    args = parser.parse_args()
    root = Path.cwd()
    try:
        event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text(encoding="utf-8"))
    except (KeyError, OSError, ValueError):
        event = {}
    scope = choose_scope(root, args.tool, os.environ.get("GITHUB_EVENT_NAME", ""), event)
    args.manifest.write_text(json.dumps(scope, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    if args.nul:
        args.nul.write_bytes(b"".join(p.encode("utf-8") + b"\0" for p in scope["paths"]))
    print(f"CI scope: {scope['mode']} ({scope['reason']}); selected paths: {len(scope['paths'])}")


if __name__ == "__main__":
    main()
