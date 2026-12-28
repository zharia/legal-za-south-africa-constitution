#!/usr/bin/env python3
"""Validate the 72-record Chapter 11 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER11_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "11.md"
LEAN = ROOT / "SouthAfricaConstitution" / "SecurityServices.lean"
FIELDS = {
    "section", "clause_path", "source_file", "source_line_start",
    "source_line_end", "coverage_class", "lean_declarations",
    "operative_rule_assessment", "unresolved_gap", "legal_currency_status",
}


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as stream:
        lines = (line for line in stream if line.strip() and not line.startswith("#"))
        return list(csv.DictReader(lines, delimiter="\t"))


def fail(message: str) -> None:
    raise SystemExit(f"Chapter 11 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(198, 211))
    ]
    if len(indexed) != 72 or len(audit) != 72:
        fail(f"expected 72 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match the required schema")

    index_by_key = {(r["section"], r["line_start"]): r for r in indexed}
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    lean_text = LEAN.read_text(encoding="utf-8")
    seen: set[tuple[str, str]] = set()

    for line, row in enumerate(audit, start=2):
        key = (row["section"], row["source_line_start"])
        if key in seen:
            fail(f"line {line}: duplicate clause key {key}")
        seen.add(key)
        indexed_row = index_by_key.get(key)
        if indexed_row is None:
            fail(f"line {line}: clause {key} is not in the generated source index")
        for audit_field, index_field in (
            ("clause_path", "clause_path"),
            ("source_file", "source_file"),
            ("source_line_start", "line_start"),
            ("source_line_end", "line_end"),
        ):
            if row[audit_field] != indexed_row[index_field]:
                fail(f"line {line}: {audit_field} differs from generated source index")
        start, end = int(row["source_line_start"]), int(row["source_line_end"])
        if not (1 <= start <= end <= len(source_lines)):
            fail(f"line {line}: source range outside en/11.md")
        if row["source_file"] != "en/11.md":
            fail(f"line {line}: unexpected source file")
        required_by_clause = {
            ("198", "1"): "section11_clause_198_1_source_proof",
            ("198", "1.1"): "section11_clause_198_1_1_source_proof",
            ("198", "1.2"): "section11_clause_198_1_2_source_proof",
            ("198", "1.3"): "section11_clause_198_1_3_source_proof",
            ("198", "1.4"): "section11_clause_198_1_4_source_proof",
            ("199", "1"): "section11_clause_199_1_source_proof",
            ("199", "2"): "section11_clause_199_2_source_proof",
            ("199", "3"): "section11_clause_199_3_source_proof",
            ("199", "4"): "section11_clause_199_4_source_proof",
            ("199", "5"): "section11_clause_199_5_source_proof",
            ("199", "6"): "section11_clause_199_6_source_proof",
            ("199", "7"): "section11_clause_199_7_source_proof",
            ("199", "7.1"): "section11_clause_199_7_1_source_proof",
            ("199", "7.2"): "section11_clause_199_7_2_source_proof",
            ("199", "8"): "section11_clause_199_8_source_proof",
            ("200", "1"): "section11_clause_200_1_source_proof",
            ("200", "2"): "section11_clause_200_2_source_proof",
            ("201", "1"): "section11_clause_201_1_source_proof",
            ("201", "2"): "section11_clause_201_2_source_proof",
            ("201", "2.1"): "section11_clause_201_2_1_source_proof",
            ("201", "2.2"): "section11_clause_201_2_2_source_proof",
            ("201", "2.3"): "section11_clause_201_2_3_source_proof",
            ("201", "3"): "section11_clause_201_3_source_proof",
            ("201", "3.1"): "section11_clause_201_3_1_source_proof",
            ("201", "3.2"): "section11_clause_201_3_2_source_proof",
            ("201", "3.3"): "section11_clause_201_3_3_source_proof",
            ("201", "3.4"): "section11_clause_201_3_4_source_proof",
            ("201", "4"): "section11_clause_201_4_source_proof",
            ("202", "1"): "section11_clause_202_1_source_proof",
            ("202", "2"): "section11_clause_202_2_source_proof",
            ("203", "1"): "section11_clause_203_1_source_proof",
            ("203", "1.1"): "section11_clause_203_1_1_source_proof",
            ("203", "1.2"): "section11_clause_203_1_2_source_proof",
            ("203", "1.3"): "section11_clause_203_1_3_source_proof",
            ("203", "2"): "section11_clause_203_2_source_proof",
            ("203", "3"): "section11_clause_203_3_source_proof",
            ("205", "1"): "section11_clause_205_1_source_proof",
            ("205", "2"): "section11_clause_205_2_source_proof",
            ("205", "3"): "section11_clause_205_3_source_proof",
            ("206", "1"): "section11_clause_206_1_source_proof",
            ("206", "2"): "section11_clause_206_2_source_proof",
            ("206", "3"): "section11_clause_206_3_source_proof",
            ("206", "3.1"): "section11_clause_206_3_1_source_proof",
            ("206", "3.2"): "section11_clause_206_3_2_source_proof",
            ("206", "3.3"): "section11_clause_206_3_3_source_proof",
            ("206", "3.4"): "section11_clause_206_3_4_source_proof",
            ("206", "3.5"): "section11_clause_206_3_5_source_proof",
            ("206", "4"): "section11_clause_206_4_source_proof",
            ("206", "4.1"): "section11_clause_206_4_1_source_proof",
            ("206", "4.2"): "section11_clause_206_4_2_source_proof",
            ("206", "4.3"): "section11_clause_206_4_3_source_proof",
            ("206", "5"): "section11_clause_206_5_source_proof",
            ("206", "5.1"): "section11_clause_206_5_1_source_proof",
            ("206", "5.2"): "section11_clause_206_5_2_source_proof",
            ("206", "6"): "section11_clause_206_6_source_proof",
            ("206", "7"): "section11_clause_206_7_source_proof",
            ("206", "8"): "section11_clause_206_8_source_proof",
            ("206", "9"): "section11_clause_206_9_source_proof",
            ("207", "1"): "section11_clause_207_1_source_proof",
            ("207", "2"): "section11_clause_207_2_source_proof",
            ("207", "3"): "section11_clause_207_3_source_proof",
            ("207", "4"): "section11_clause_207_4_source_proof",
            ("207", "4.1"): "section11_clause_207_4_1_source_proof",
            ("207", "4.2"): "section11_clause_207_4_2_source_proof",
            ("207", "5"): "section11_clause_207_5_source_proof",
            ("207", "6"): "section11_clause_207_6_source_proof",
            ("208", "1"): "section11_clause_208_1_source_proof",
            ("209", "1"): "section11_clause_209_1_source_proof",
            ("209", "2"): "section11_clause_209_2_source_proof",
            ("210", "1"): "section11_clause_210_1_source_proof",
            ("210", "1.1"): "section11_clause_210_1_1_source_proof",
            ("210", "1.2"): "section11_clause_210_1_2_source_proof",
        }
        required_proof = required_by_clause.get((row["section"], row["clause_path"]))
        expected_class = "MODELLED" if required_proof else "PARTIAL"
        if row["coverage_class"] != expected_class:
            fail(f"line {line}: clause {key} must be {expected_class} under its clause-specific source-proof gate")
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
        if required_proof and required_proof not in declarations:
            fail(f"line {line}: MODELLED clause lacks its exact proof declaration {required_proof}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 11 clause set")
    print("Validated all 72 Chapter 11 clauses: 72 modelled, 0 partial; historical-source-only.")


if __name__ == "__main__":
    main()
