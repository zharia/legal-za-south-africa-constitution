#!/usr/bin/env python3
"""Validate the 24-row Chapter 14 clause audit against the source index."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER14_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "14.md"
LEAN = ROOT / "SouthAfricaConstitution" / "GeneralProvisions.lean"
EXPECTED_COUNTS = {"MODELLED": 24, "PARTIAL": 0, "UNMODELLED": 0}
FIELDS = {
    "section", "clause_path", "source_file", "source_line_start",
    "source_line_end", "coverage_class", "lean_declarations",
    "operative_rule_assessment", "unresolved_gap", "legal_currency_status",
}


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader((line for line in stream if not line.startswith("#")), delimiter="\t"))


def fail(message: str) -> None:
    raise SystemExit(f"Chapter 14 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and 231 <= int(row["section"]) <= 243
    ]
    if len(indexed) != 24 or len(audit) != 24:
        fail(f"expected 24 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match the required schema")

    index_by_key = {(r["section"], r["line_start"]): r for r in indexed}
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    lean_text = LEAN.read_text(encoding="utf-8")
    seen: set[tuple[str, str]] = set()
    counts = {key: 0 for key in EXPECTED_COUNTS}

    for line, row in enumerate(audit, start=2):
        key = (row["section"], row["source_line_start"])
        if key in seen:
            fail(f"line {line}: duplicate clause key {key}")
        seen.add(key)
        indexed_row = index_by_key.get(key)
        if indexed_row is None:
            fail(f"line {line}: clause {key} is not in the generated source index")
        if row["clause_path"] != indexed_row["clause_path"]:
            fail(f"line {line}: clause_path differs from the generated source index")
        if row["source_file"] != indexed_row["source_file"]:
            fail(f"line {line}: source_file differs from the generated source index")
        if row["source_line_start"] != indexed_row["line_start"]:
            fail(f"line {line}: source_line_start differs from the generated source index")
        if row["source_line_end"] != indexed_row["line_end"]:
            fail(f"line {line}: source_line_end differs from the generated source index")
        try:
            start = int(row["source_line_start"])
            end = int(row["source_line_end"])
        except ValueError:
            fail(f"line {line}: invalid source line number")
        if not (1 <= start <= end <= len(source_lines)):
            fail(f"line {line}: source range is outside en/14.md")
        if row["source_file"] != "en/14.md":
            fail(f"line {line}: unexpected source file")
        coverage = row["coverage_class"]
        if coverage not in EXPECTED_COUNTS:
            fail(f"line {line}: invalid coverage class {coverage!r}")
        counts[coverage] += 1
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if coverage == "UNMODELLED" and declarations:
            fail(f"line {line}: unmodelled clause cannot claim Lean declarations")
        if coverage != "UNMODELLED" and not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        if any(d not in lean_text for d in declarations):
            fail(f"line {line}: referenced Lean declaration is missing")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 14 clause set")
    if counts != EXPECTED_COUNTS:
        fail(f"coverage counts differ from the reviewed baseline: {counts}")
    print("Validated all 24 Chapter 14 clauses: 24 modelled, 0 partial, 0 unmodelled; historical-source-only.")


if __name__ == "__main__":
    main()
