#!/usr/bin/env python3
"""Validate the 112-record Chapter 13 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER13_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "13.md"
LEAN = ROOT / "SouthAfricaConstitution" / "Finance.lean"
FIELDS = {
    "section", "provision_ref", "clause_path", "source_file", "source_line_start",
    "source_line_end", "coverage_class", "lean_declarations",
    "operative_rule_assessment", "unresolved_gap", "legal_currency_status",
}


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as stream:
        lines = (line for line in stream if line.strip() and not line.startswith("#"))
        return list(csv.DictReader(lines, delimiter="\t"))


def fail(message: str) -> None:
    raise SystemExit(f"Chapter 13 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(213, 231))
    ]
    if len(indexed) != 112 or len(audit) != 112:
        fail(f"expected 112 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match the required schema")

    index_by_key = {(r["provision_ref"], r["line_start"]): r for r in indexed}
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    lean_text = LEAN.read_text(encoding="utf-8")
    seen: set[tuple[str, str]] = set()

    for line, row in enumerate(audit, start=2):
        key = (row["provision_ref"], row["source_line_start"])
        if key in seen:
            fail(f"line {line}: duplicate clause key {key}")
        seen.add(key)
        indexed_row = index_by_key.get(key)
        if indexed_row is None:
            fail(f"line {line}: clause {key} is not in the generated source index")
        for audit_field, index_field in (
            ("provision_ref", "provision_ref"),
            ("clause_path", "clause_path"),
            ("source_file", "source_file"),
            ("source_line_start", "line_start"),
            ("source_line_end", "line_end"),
        ):
            if row[audit_field] != indexed_row[index_field]:
                fail(f"line {line}: {audit_field} differs from generated source index")
        start, end = int(row["source_line_start"]), int(row["source_line_end"])
        if not (1 <= start <= end <= len(source_lines)):
            fail(f"line {line}: source range outside en/13.md")
        if row["source_file"] != "en/13.md":
            fail(f"line {line}: unexpected source file")
        if row["coverage_class"] not in {"MODELLED", "PARTIAL"}:
            fail(f"line {line}: unsupported Chapter 13 coverage class")
        if indexed_row["semantic_assessment"] != row["coverage_class"]:
            fail(f"line {line}: semantic assessment differs from generated source index")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")
        if row["provision_ref"] == "230" and row["clause_path"] in ("1", "2"):
            if "ProvincialLoan" not in declarations:
                fail(f"line {line}: section 230 provincial borrowing must map to ProvincialLoan")
        if row["provision_ref"] == "230A":
            expected_paths = {"1", "1.1", "1.2", "2"}
            if row["clause_path"] not in expected_paths:
                fail(f"line {line}: invalid section 230A clause path {row['clause_path']}")
            if "MunicipalLoan" not in declarations:
                fail(f"line {line}: section 230A municipal borrowing must map to MunicipalLoan")
            if row["clause_path"] in {"1", "1.1"} and not {
                "municipal_actual_loan_is_for_the_municipality",
                "section230A_loan_must_be_for_the_municipality",
            }.issubset(set(declarations)):
                fail(f"line {line}: section 230A borrowing must be limited to the municipality")
            if row["clause_path"] == "1.2" and not {
                "municipal_future_council_commitment_uses_both_authority_capacities",
                "section230A_future_commitment_requires_both_authority_capacities",
            }.issubset(set(declarations)):
                fail(f"line {line}: section 230A future-Council binding must preserve the legislative/executive-authority condition")
        elif row["provision_ref"] != row["section"]:
            fail(f"line {line}: unexpected suffix-bearing provision reference {row['provision_ref']}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 13 clause set")
    counts = {status: sum(row["coverage_class"] == status for row in audit)
              for status in ("MODELLED", "PARTIAL")}
    print("Validated all 112 Chapter 13 clauses: "
          f"{counts['MODELLED']} modelled, {counts['PARTIAL']} partial; historical-source-only.")


if __name__ == "__main__":
    main()
