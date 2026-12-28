#!/usr/bin/env python3
"""Require the remediation queue to cover every PARTIAL numbered clause exactly once.

This guard validates completeness of the work inventory, not legal completion.
"""
from __future__ import annotations
import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
QUEUE = ROOT / "CLAUSE_REMEDIATION_QUEUE.tsv"
AUDITS = [ROOT / f"CHAPTER{i}_CLAUSE_AUDIT.tsv" for i in range(1, 14)]
KEYS = ("section", "clause_path", "source_file", "source_line_start", "source_line_end")
REQUIRED = set(KEYS) | {"chapter", "provision_ref", "operative_rule_assessment",
                        "existing_lean_declarations", "unresolved_gap",
                        "legal_currency_status", "required_remediation",
                        "completion_gate", "work_status"}

def read(path: Path):
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))

def main() -> None:
    expected = {}
    for chapter, path in enumerate(AUDITS, 1):
        for row in read(path):
            if row.get("coverage_class") != "PARTIAL":
                continue
            key = tuple(row[k] for k in KEYS)
            # Sections 67, 81 and 82 are separately audited unnumbered
            # operative provisions. Keep them in the Chapter 4 audit and
            # UNNUMBERED_TEXT_REGISTER.tsv, but out of the numbered-clause
            # remediation queue.
            if key in {
                ("67", "1", "en/04.md", "295", "295"),
                ("81", "text", "en/04.md", "513", "513"),
                ("82", "text", "en/04.md", "517", "517"),
            }:
                continue
            if key in expected:
                raise ValueError(f"duplicate PARTIAL audit key: {key}")
            expected[key] = (chapter, row)
    if not QUEUE.is_file():
        raise ValueError("missing CLAUSE_REMEDIATION_QUEUE.tsv")
    with QUEUE.open(encoding="utf-8", newline="") as stream:
        reader = csv.DictReader(stream, delimiter="\\t")
        if reader.fieldnames is None or not REQUIRED.issubset(reader.fieldnames):
            raise ValueError("queue schema is incomplete")
        rows = list(reader)
    actual = {}
    for row in rows:
        key = tuple(row[k] for k in KEYS)
        if key in actual:
            raise ValueError(f"duplicate queue row: {key}")
        actual[key] = row
        if row["work_status"] not in {"OPEN", "IN_PROGRESS", "BLOCKED", "RESOLVED_PENDING_REVIEW", "COMPLETE"}:
            raise ValueError(f"invalid work_status for {key}: {row['work_status']}")
        if not row["required_remediation"] or not row["completion_gate"]:
            raise ValueError(f"missing remediation or completion gate: {key}")
        if row["legal_currency_status"] == "CURRENT_LAW_VERIFIED" and row["work_status"] != "COMPLETE":
            raise ValueError(f"currency marked verified without completion: {key}")
    missing = set(expected) - set(actual)
    extra = set(actual) - set(expected)
    if missing or extra:
        raise ValueError(f"queue mismatch: {len(missing)} missing, {len(extra)} extra")
    if len(rows) != len(expected):
        raise ValueError(f"expected {len(expected)} rows, found {len(rows)}")
    for key, (chapter, audit) in expected.items():
        q = actual[key]
        if int(q["chapter"]) != chapter:
            raise ValueError(f"wrong chapter for {key}")
        if q["existing_lean_declarations"] != audit.get("lean_declarations", ""):
            raise ValueError(f"declaration trace drift for {key}")
        if q["unresolved_gap"] != audit.get("unresolved_gap", ""):
            raise ValueError(f"gap trace drift for {key}")
        if q["legal_currency_status"] != audit.get("legal_currency_status", ""):
            raise ValueError(f"currency trace drift for {key}")
    print(f"Clause remediation queue valid: {len(rows)} PARTIAL provisions, exact audit parity; semantic completion remains separately reviewed.")

if __name__ == "__main__":
    try:
        main()
    except (OSError, KeyError, ValueError) as exc:
        print(f"Clause remediation queue validation failed: {exc}", file=sys.stderr)
        raise SystemExit(1)
