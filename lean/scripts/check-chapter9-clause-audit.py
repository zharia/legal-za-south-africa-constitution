#!/usr/bin/env python3
"""Validate the 84-record Chapter 9 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER9_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "09.md"
LEAN = ROOT / "SouthAfricaConstitution" / "Chapter9.lean"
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
    raise SystemExit(f"Chapter 9 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(181, 195))
    ]
    if len(indexed) != 84 or len(audit) != 84:
        fail(f"expected 84 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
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
            fail(f"line {line}: source range outside en/09.md")
        if row["source_file"] != "en/09.md":
            fail(f"line {line}: unexpected source file")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if row["section"] == "181":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 181 must be MODELLED with institution enumeration and universal guarantee proofs")
            required_by_clause = {
                "1": {"section181_establishes_six_institutions", "section181_six_institutions_are_distinct", "section181_public_protector_is_named_institution", "section181_human_rights_commission_is_named_institution", "section181_cultural_religious_linguistic_commission_is_named_institution", "section181_gender_equality_commission_is_named_institution", "section181_auditor_general_is_named_institution", "section181_electoral_commission_is_named_institution"},
                "1.1": {"section181_public_protector_is_named_institution"},
                "1.2": {"section181_human_rights_commission_is_named_institution"},
                "1.3": {"section181_cultural_religious_linguistic_commission_is_named_institution"},
                "1.4": {"section181_gender_equality_commission_is_named_institution"},
                "1.5": {"section181_auditor_general_is_named_institution"},
                "1.6": {"section181_electoral_commission_is_named_institution"},
                "2": {"InstitutionalIndependence.compliant", "AllInstitutionalIndependence.compliant", "section181_common_institutional_guarantees", "section181_common_guarantees_apply_to_each_institution", "section181_independence_and_impartiality_guarantees", "section181_all_six_guarantees_have_a_consistent_witness"},
                "3": {"InstitutionalIndependence.compliant", "AllInstitutionalIndependence.compliant", "section181_common_guarantees_apply_to_each_institution", "section181_assistance_and_protection_measures", "section181_effectiveness_is_a_distinct_protection_end"},
                "4": {"InstitutionalIndependence.compliant", "AllInstitutionalIndependence.compliant", "section181_common_guarantees_apply_to_each_institution", "section181_noninterference_prohibitions", "section181_person_interference_is_separately_prohibited", "section181_organ_interference_is_separately_prohibited"},
                "5": {"InstitutionalIndependence.compliant", "AllInstitutionalIndependence.compliant", "section181_common_guarantees_apply_to_each_institution", "section181_accountability_and_annual_reporting"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 181 clause {row['clause_path']} is missing its exact institution or guarantee proof set")
        elif row["section"] == "182":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 182 must be MODELLED with the Public Protector's powers and constitutional limits")
            required_by_clause = {
                "1": {"PublicProtectorFunctions.compliant", "section182_three_core_functions", "section182_power_does_not_compel_exercise", "section182_primary_powers_require_national_legislative_regulation"},
                "1.1": {"PublicProtectorInvestigationScope.withinPower", "section182_investigation_scope_is_limited", "section182_provincial_public_administration_is_within_scope", "section182_alleged_or_suspected_condition_is_required", "section182_investigation_requires_state_affairs_or_public_administration", "section182_investigation_requires_impropriety_or_prejudice", "section182_court_decisions_are_excluded_from_investigative_power"},
                "1.2": {"PublicProtectorFunctions.compliant", "section182_three_core_functions", "section182_reporting_power_is_regulated"},
                "1.3": {"PublicProtectorFunctions.compliant", "section182_three_core_functions", "section182_remedial_action_power_is_regulated"},
                "2": {"PublicProtectorFunctions.additionalPowersRule", "section182_additional_statutory_powers"},
                "3": {"PublicProtectorFunctions.compliant", "section182_judicial_decisions_excluded", "PublicProtectorInvestigationScope.withinPower", "section182_court_decisions_are_excluded_from_investigative_power"},
                "4": {"PublicProtectorFunctions.compliant", "section182_accessibility_and_public_reports", "section182_accessibility_is_mandatory"},
                "5": {"PublicProtectorFunctions.compliant", "section182_accessibility_and_public_reports", "section182_reports_are_public_unless_exceptional_confidentiality"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 182 clause {row['clause_path']} is missing its investigation, power or disclosure proof set")
        elif row["coverage_class"] != "PARTIAL":
            fail(f"line {line}: Chapter 9 records after Section 182 must remain PARTIAL until their own clause review")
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

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 9 clause set")
    print("Validated all 84 Chapter 9 clauses: 19 modelled, 65 partial; historical-source-only.")


if __name__ == "__main__":
    main()
