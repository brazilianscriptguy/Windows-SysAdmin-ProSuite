"""Synthetic contract tests; no AD or production data."""
import csv
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

from ad_report_contract import consolidate, RUN_FIELDS, RECORD_FIELDS


def run(domain, status, expected, observed, error=""):
    return dict(zip(RUN_FIELDS, ("demo-run", "2027-01-02T00:00:00Z", "computers", domain, "Computer", status, expected, observed, error)))


def rec(domain, identifier, source_row):
    return dict(zip(RECORD_FIELDS, ("demo-run", "computers", domain, "Computer", identifier, "synthetic.csv", source_row)))


class ContractTests(unittest.TestCase):
    def setUp(self):
        self.runs = [
            run("alpha.example.invalid", "Success", "2", "2"),
            run("beta.example.invalid", "Empty", "0", "0"),
            run("unreachable.example.invalid", "Failed", "", "", "LAB_UNREACHABLE"),
            run("partial.example.invalid", "Partial", "3", "1", "LAB_PARTIAL"),
        ]
        self.records = [rec("alpha.example.invalid", "fixture-001", "1"),
                        rec("alpha.example.invalid", "fixture-002", "2"),
                        rec("partial.example.invalid", "fixture-001", "3")]

    def test_success_empty_failed_partial_and_repeat(self):
        first = consolidate(self.runs, self.records)
        second = consolidate(list(reversed(self.runs)), list(reversed(self.records)))
        self.assertEqual(json.dumps(first), json.dumps(second))
        self.assertEqual(len(first["records"]), 3)
        statuses = {r["Status"]: r["ObservedCount"] for r in first["collections"]}
        self.assertEqual(statuses, {"Success": 2, "Empty": 0, "Failed": None, "Partial": 1})

    def test_exact_duplicate_dedup_and_conflict(self):
        self.assertEqual(len(consolidate(self.runs + self.runs[:1], self.records + self.records[:1])["records"]), 3)
        conflict = dict(self.records[0], SourceRow="99")
        with self.assertRaisesRegex(ValueError, "Conflicting duplicate"):
            consolidate(self.runs, self.records + [conflict])

    def test_conflicting_summary(self):
        with self.assertRaisesRegex(ValueError, "Conflicting duplicate"):
            consolidate(self.runs + [dict(self.runs[0], ExpectedCount="")], self.records)

    def test_count_discrepancy(self):
        with self.assertRaisesRegex(ValueError, "Observed count"):
            consolidate(self.runs, self.records[1:])

    def test_orphan_record(self):
        with self.assertRaisesRegex(ValueError, "Orphan"):
            consolidate(self.runs, self.records + [rec("unknown.example.invalid", "fixture-7", "7")])

    def test_failed_cannot_be_zero(self):
        bad = [dict(r, ObservedCount="0") if r["Status"] == "Failed" else r for r in self.runs]
        with self.assertRaisesRegex(ValueError, "Failed"):
            consolidate(bad, self.records)

    def test_partial_must_identify_error(self):
        bad = [dict(r, ErrorCode="") if r["Status"] == "Partial" else r for r in self.runs]
        with self.assertRaisesRegex(ValueError, "Partial"):
            consolidate(bad, self.records)

    def test_empty_with_records_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "empty"):
            consolidate(self.runs, self.records + [rec("beta.example.invalid", "fixture-0", "4")])

    def test_missing_provenance_or_invalid_utc(self):
        with self.assertRaises(ValueError):
            consolidate([dict(self.runs[0], SourceDomain="")], [])
        with self.assertRaisesRegex(ValueError, "UTC"):
            consolidate([dict(self.runs[0], CollectedAtUtc="2027-01-02T00:00:00")], [])

    def test_csv_cli(self):
        with tempfile.TemporaryDirectory() as tmp:
            d = Path(tmp)
            for name, rows, fields in (("runs.csv", self.runs, RUN_FIELDS), ("records.csv", self.records, RECORD_FIELDS)):
                with (d / name).open("w", encoding="utf-8", newline="") as f:
                    writer = csv.DictWriter(f, fieldnames=fields)
                    writer.writeheader()
                    writer.writerows(rows)
            script = Path(__file__).with_name("ad_report_contract.py")
            result = subprocess.run([sys.executable, str(script), "--runs", str(d / "runs.csv"),
                                     "--records", str(d / "records.csv")], capture_output=True, text=True, check=True)
            self.assertEqual(json.loads(result.stdout), consolidate(self.runs, self.records))


if __name__ == "__main__":
    unittest.main()
