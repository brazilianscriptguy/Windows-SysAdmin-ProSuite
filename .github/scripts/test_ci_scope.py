"""Exercise the selector using synthetic Git repositories, never real user scripts."""
import subprocess
import tempfile
import unittest
from pathlib import Path

from ci_scope import choose_scope


class ScopeTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.git("init", "-q")
        self.git("config", "user.email", "ci-test@example.invalid")
        self.git("config", "user.name", "CI Test")
        self.write("BlueTeam-Tools/old.ps1")
        self.write("BlueTeam-Tools/unchanged.ps1")
        self.write("README.md")
        self.write(".editorconfig")
        self.write("package.json")
        self.base = self.commit()
        self.event = {"pull_request": {"base": {"sha": self.base}}}

    def git(self, *args):
        return subprocess.check_output(["git", *args], cwd=self.root, text=True).strip()

    def write(self, path, data="original"):
        f = self.root / path
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text(data, encoding="utf-8")

    def commit(self):
        self.git("add", "-A")
        self.git("commit", "-qm", "test")
        return self.git("rev-parse", "HEAD")

    def scope(self, tool, name="pull_request", event=None):
        return choose_scope(self.root, tool, name, self.event if event is None else event)

    def test_only_changed_files_with_spaces(self):
        self.write("BlueTeam-Tools/new file.ps1")
        self.write("README.md", "changed")
        self.commit()
        self.assertEqual(self.scope("powershell")["paths"], ["BlueTeam-Tools/new file.ps1"])
        self.assertEqual(self.scope("prettier")["paths"], ["README.md"])
        self.assertEqual(self.scope("editorconfig")["paths"], ["BlueTeam-Tools/new file.ps1", "README.md"])

    def test_rename_destination_selected_deletion_ignored(self):
        self.git("mv", "BlueTeam-Tools/old.ps1", "BlueTeam-Tools/renamed.ps1")
        self.commit()
        self.assertEqual(self.scope("powershell")["paths"], ["BlueTeam-Tools/renamed.ps1"])

    def test_deleted_only_is_full(self):
        (self.root / "BlueTeam-Tools/old.ps1").unlink()
        self.commit()
        self.assertEqual(self.scope("powershell")["mode"], "full")

    def test_config_change_full(self):
        self.write(".editorconfig", "changed")
        self.write("README.md", "changed")
        self.commit()
        self.assertEqual(self.scope("editorconfig")["mode"], "full")
        self.assertEqual(self.scope("prettier")["mode"], "full")

    def test_analyzer_config_and_helper_change_full(self):
        self.write(".psscriptanalyzer.psd1")
        self.write("BlueTeam-Tools/old.ps1", "changed")
        self.commit()
        self.assertEqual(self.scope("powershell")["mode"], "full")
        self.write(".github/scripts/ci_scope.py")
        self.commit()
        self.assertEqual(self.scope("editorconfig")["mode"], "full")

    def test_exclusions_retained(self):
        self.write("SysAdmin-Tools/GroupPolicyObjects-Templates/x.ps1")
        self.write("BlueTeam-Tools/node_modules/x.ps1")
        self.write("BlueTeam-Tools/old.ps1", "changed")
        self.commit()
        self.assertEqual(self.scope("powershell")["paths"], ["BlueTeam-Tools/old.ps1"])

    def test_main_dispatch_or_invalid_event_full(self):
        for name in ("push", "workflow_dispatch", "schedule"):
            self.assertEqual(self.scope("powershell", name)["mode"], "full")
        self.assertEqual(self.scope("prettier", event={})["mode"], "full")
        self.assertEqual(self.scope("editorconfig", event={"pull_request": {"base": {"sha": "f"*40}}})["mode"], "full")


if __name__ == "__main__":
    unittest.main()
