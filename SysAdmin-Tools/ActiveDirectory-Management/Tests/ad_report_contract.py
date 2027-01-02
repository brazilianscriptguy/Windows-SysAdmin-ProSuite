"""Validate and consolidate sanitized AD inventory summaries and record IDs.

No directory connection, credential handling, or raw collector-schema inference.
The caller supplies explicit source-domain mapping and independently obtained
counts. Output is deterministic JSON to stdout; no input file is modified.
"""
from __future__ import annotations

import argparse
import csv
from datetime import datetime, timezone
import json
from pathlib import Path, PurePosixPath


RUN_FIELDS = (
    "RunId", "CollectedAtUtc", "Collector", "SourceDomain", "RecordType",
    "Status", "ExpectedCount", "ObservedCount", "ErrorCode",
)
RECORD_FIELDS = (
    "RunId", "Collector", "SourceDomain", "RecordType", "RecordId",
    "SourceArtifact", "SourceRow",
)
KEY_FIELDS = ("RunId", "Collector", "SourceDomain", "RecordType")


def read_rows(path: Path, fields: tuple[str, ...]) -> list[dict[str, str]]:
    with path.open(encoding="utf-8-sig", newline="") as stream:
        reader = csv.DictReader(stream)
        if tuple(reader.fieldnames or ()) != fields:
            raise ValueError(f"Unexpected CSV schema: {path.name}")
        rows = list(reader)
    if any(None in row or any(v is None for v in row.values()) for row in rows):
        raise ValueError(f"Incomplete or extra CSV fields: {path.name}")
    return rows


def key(row: dict) -> tuple[str, ...]:
    return tuple(row[field] for field in KEY_FIELDS)


def normalized(row: dict, fields: tuple[str, ...]) -> dict[str, str]:
    if set(row) != set(fields):
        raise ValueError("Unexpected fields in input row")
    if any(not isinstance(row[field], str) for field in fields):
        raise ValueError("CSV values must be strings")
    value = {field: row[field].strip() for field in fields}
    value["SourceDomain"] = value["SourceDomain"].casefold()
    if any(not value[field] for field in KEY_FIELDS):
        raise ValueError("Missing run, collector, explicit source domain or type")
    return value


def count(value: str) -> int | None:
    if value == "":
        return None
    if not value.isascii() or not value.isdecimal():
        raise ValueError("Counts must be nonnegative integers or blank")
    return int(value)


def utc(value: str) -> str:
    try:
        parsed = datetime.fromisoformat(value.replace("Z", "+00:00"))
    except ValueError as exc:
        raise ValueError("CollectedAtUtc must be an ISO 8601 UTC timestamp") from exc
    if parsed.tzinfo is None or parsed.utcoffset() != timezone.utc.utcoffset(parsed):
        raise ValueError("CollectedAtUtc must be UTC")
    return parsed.isoformat().replace("+00:00", "Z")


def validate_summary(row: dict[str, str]) -> dict:
    value = normalized(row, RUN_FIELDS)
    value["CollectedAtUtc"] = utc(value["CollectedAtUtc"])
    expected, observed = count(value["ExpectedCount"]), count(value["ObservedCount"])
    status, code = value["Status"], value["ErrorCode"]
    if status == "Success":
        if observed is None or observed <= 0 or code or (expected is not None and expected != observed):
            raise ValueError("Success requires positive observed count, no error, and matching known expected count")
    elif status == "Empty":
        if observed != 0 or code or expected not in (None, 0):
            raise ValueError("Empty requires observed zero and no error")
    elif status == "Failed":
        if observed is not None or not code:
            raise ValueError("Failed requires blank observed count and an error code")
    elif status == "Partial":
        if observed is None or not code:
            raise ValueError("Partial requires a known observed count and an error code")
    else:
        raise ValueError("Unknown collection status")
    return {**value, "ExpectedCount": expected, "ObservedCount": observed}


def validate_record(row: dict[str, str]) -> dict:
    value = normalized(row, RECORD_FIELDS)
    source = PurePosixPath(value["SourceArtifact"])
    if not value["RecordId"]:
        raise ValueError("Missing stable or explicitly snapshot-scoped RecordId")
    if (not value["SourceArtifact"] or source.is_absolute() or
            ".." in source.parts or ":" in value["SourceArtifact"] or
            "\\" in value["SourceArtifact"]):
        raise ValueError("SourceArtifact must be a safe relative artifact reference")
    row_number = count(value["SourceRow"])
    if row_number is None or row_number < 1:
        raise ValueError("SourceRow must be positive")
    return {**value, "SourceRow": row_number}


def consolidate(runs: list[dict], records: list[dict]) -> dict:
    summaries = {}
    for raw in runs:
        summary = validate_summary(raw)
        k = key(summary)
        if k in summaries:
            if summary != summaries[k]:
                raise ValueError("Conflicting duplicate collection summary")
        else:
            summaries[k] = summary
    if not summaries:
        raise ValueError("No collection summaries supplied")
    distinct = {}
    counts = {k: 0 for k in summaries}
    for raw in records:
        record = validate_record(raw)
        group = key(record)
        if group not in summaries:
            raise ValueError("Orphan record has no collection summary")
        identity = (*group, record["RecordId"])
        if identity in distinct:
            if record != distinct[identity]:
                raise ValueError("Conflicting duplicate source record")
            continue  # exact repeated row is harmless, counted only once
        distinct[identity] = record
        counts[group] += 1
    for group, summary in summaries.items():
        actual = counts[group]
        if summary["Status"] in {"Failed", "Empty"} and actual:
            raise ValueError("Failed or empty collection must not contain records")
        if summary["ObservedCount"] is not None and summary["ObservedCount"] != actual:
            raise ValueError("Observed count does not match distinct mapped records")
    return {
        "collections": [summaries[k] for k in sorted(summaries)],
        "records": [distinct[k] for k in sorted(distinct)],
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--runs", type=Path, required=True)
    parser.add_argument("--records", type=Path, required=True)
    args = parser.parse_args()
    print(json.dumps(consolidate(read_rows(args.runs, RUN_FIELDS), read_rows(args.records, RECORD_FIELDS)), indent=2))


if __name__ == "__main__":
    main()
