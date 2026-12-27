#!/usr/bin/env python3
"""Validate the 97-record Chapter 5 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER5_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "05.md"
LEAN = ROOT / "SouthAfricaConstitution" / "Executive.lean"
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
    raise SystemExit(f"Chapter 5 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(83, 103))
    ]
    if len(indexed) != 97 or len(audit) != 97:
        fail(f"expected 97 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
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
            fail(f"line {line}: source range outside en/05.md")
        if row["source_file"] != "en/05.md":
            fail(f"line {line}: unexpected source file")
        expected_class = "MODELLED" if row["section"] == "83" else "PARTIAL"
        if row["coverage_class"] != expected_class:
            fail(f"line {line}: expected {expected_class} for section {row['section']}, found {row['coverage_class']}")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        if row["section"] == "83":
            required = {
                "Section83ConstitutionalDuties",
                "Section83ConstitutionalDuties.valid",
                "Section83UnityAndAdvancementDuties",
                "Section83UnityAndAdvancementDuties.valid",
                "Section83PresidentialRole",
                "Section83PresidentialRole.valid",
                "section83_complete_presidential_role_witness",
                "section83_complete_presidential_role_is_valid",
                "section83_omits_uphold_duty_countermodel",
                "section83_uphold_duty_is_independent",
                "section83_omits_defend_duty_countermodel",
                "section83_defend_duty_is_independent",
                "section83_omits_respect_duty_countermodel",
                "section83_respect_as_supreme_law_is_independent",
                "section83_omits_unity_duty_countermodel",
                "section83_promotion_of_unity_is_independent",
                "section83_omits_republic_advancement_duty_countermodel",
                "section83_promotion_of_republic_advancement_is_independent",
                "Section83PresidentialRole.asPresidentialOffice",
                "section83_integrated_role_matches_office_compliance",
                "section83_office_projection_exposes_all_seven_components",
                "section83_complete_role_is_valid_in_office_projection",
                "section83_omits_head_of_state_countermodel",
                "section83_head_of_state_is_independent",
                "section83_omits_head_of_national_executive_countermodel",
                "section83_head_of_national_executive_is_independent",
                "section83_all_seven_component_countermodels_reject_role",
                "Section83PublicProtectorRemedialAction",
                "Section83PublicProtectorRemedialAction.valid",
                "section83_binding_public_protector_remedial_action_must_be_obeyed",
                "section83_invalid_noncompliance_with_binding_public_protector_action",
                "section83_noncompliance_with_binding_public_protector_action_is_invalid",
                "Section83UnityAdvancementInterpretation",
                "Section83UnityAdvancementInterpretation.recorded",
                "section83_EFF_interpretive_guideposts",
                "section83_EFF_interpretive_guideposts_are_recorded",
                "section83_c_trigger_is_case_specific",
                "section83_c_has_no_general_trigger_test",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 83 must preserve all five separate affirmative duties")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 5 clause set")
    counts = Counter(row["coverage_class"] for row in audit)
    if counts != Counter({"MODELLED": 4, "PARTIAL": 93}):
        fail(f"unexpected Chapter 5 classification baseline: {counts}")
    print("Validated all 97 Chapter 5 clauses: 4 modelled (Section 83), 93 partial; historical-source-only.")


if __name__ == "__main__":
    main()
