#!/usr/bin/env python3
"""Validate suffix-bearing constitutional provision references."""

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "PROVISION_VARIANTS.tsv"
FIELDS = {
    "record_type", "provision_ref", "canonical_section", "clause_path",
    "title", "source_file", "line_start", "line_end", "lean_module",
    "model_reference", "source_note",
}


def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames is None or set(reader.fieldnames) != FIELDS:
            raise SystemExit("Invalid suffix-bearing provision index header")
        rows = list(reader)

    if len(rows) != 5:
        raise SystemExit(f"Expected one section and four clauses for s 230A; found {len(rows)}")
    if any(row["provision_ref"] != "230A" or row["canonical_section"] != "230" for row in rows):
        raise SystemExit("Suffix-bearing provision identity/canonical section is inconsistent")
    if rows[0]["record_type"] != "section" or rows[0]["clause_path"] or rows[0]["line_start"] != "243":
        raise SystemExit("Section 230A heading reference is malformed")
    clauses = [row for row in rows if row["record_type"] == "clause"]
    if [row["clause_path"] for row in clauses] != ["1", "1.1", "1.2", "2"]:
        raise SystemExit("Section 230A clause paths must be 1, 1.1, 1.2 and 2")
    if [row["line_start"] for row in clauses] != ["245", "246", "247", "248"]:
        raise SystemExit("Section 230A source spans do not match the pinned source corpus")
    if any(not row["model_reference"] or not row["source_note"] for row in rows):
        raise SystemExit("Section 230A index rows require model links and provenance notes")

    source = (ROOT.parent / "en/13.md").read_text(encoding="utf-8").splitlines()
    for row in rows:
        start, end = int(row["line_start"]), int(row["line_end"])
        if start < 1 or end < start or end > len(source):
            raise SystemExit(f"Invalid source bounds for s 230A {row['clause_path']}")
    expected_source = {
        243: "### 230A. Municipal loans",
        245: "1.\tA Municipal Council may",
        246: "\t1.\traise loans for capital or current expenditure",
        247: "\t1.\tbind itself and a future Council",
        248: "1.\tNational legislation referred to in subsection (1)",
    }
    for line_number, prefix in expected_source.items():
        if not source[line_number - 1].startswith(prefix):
            raise SystemExit(f"Section 230A source line {line_number} no longer matches the pinned provision")
    finance = (ROOT / "SouthAfricaConstitution/Finance.lean").read_text(encoding="utf-8")
    for declaration in ("structure MunicipalLoan where", "def MunicipalLoan.valid", "structure MunicipalLoanFramework where"):
        if declaration not in finance:
            raise SystemExit(f"Finance model missing section 230A declaration: {declaration}")
    legacy = (ROOT / "PROVISION_COVERAGE.tsv").read_text(encoding="utf-8")
    if "230\tProvincial loans\t" not in legacy:
        raise SystemExit("Legacy section 230 index still conflates provincial and municipal loans")

    print("Validated suffix-preserving section 230A heading and four clause references; provincial s 230 remains separately labelled.")


if __name__ == "__main__":
    main()
