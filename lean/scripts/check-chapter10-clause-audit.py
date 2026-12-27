#!/usr/bin/env python3
"""Validate the 63-record Chapter 10 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER10_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "10.md"
LEAN = ROOT / "SouthAfricaConstitution" / "PublicAdministration.lean"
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
    raise SystemExit(f"Chapter 10 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(195, 198))
    ]
    if len(indexed) != 63 or len(audit) != 63:
        fail(f"expected 63 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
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
            fail(f"line {line}: source range outside en/10.md")
        if row["source_file"] != "en/10.md":
            fail(f"line {line}: unexpected source file")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        if row["section"] == "195":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 195 must be MODELLED with separate values, scope and legislative-framework proofs")
            required_by_clause = {
                "1": {"PublicServiceStandards.compliant", "section195_public_service_standards", "section195_complete_public_service_standards_are_compliant", "section195_nine_enumerated_values", "section195_professional_ethics_is_required", "section195_efficient_economic_effective_resource_use_is_required", "section195_development_orientation_is_required", "section195_impartial_fair_equitable_service_is_required", "section195_responsiveness_to_peoples_needs_is_required", "section195_public_policy_participation_is_required", "section195_accountability_is_required", "section195_timely_accessible_accurate_information_is_required", "section195_human_resource_and_career_development_is_required", "section195_broad_representation_is_required", "section195_ability_objectivity_and_fairness_are_required", "section195_redress_of_past_imbalances_is_required"},
                "1.1": {"PublicServiceStandards.compliant", "section195_professional_ethics_is_required"},
                "1.2": {"PublicServiceStandards.compliant", "section195_efficient_economic_effective_resource_use_is_required"},
                "1.3": {"PublicServiceStandards.compliant", "section195_development_orientation_is_required"},
                "1.4": {"PublicServiceStandards.compliant", "section195_impartial_fair_equitable_service_is_required"},
                "1.5": {"PublicServiceStandards.compliant", "section195_responsiveness_to_peoples_needs_is_required", "section195_public_policy_participation_is_required"},
                "1.6": {"PublicServiceStandards.compliant", "section195_accountability_is_required"},
                "1.7": {"PublicServiceStandards.compliant", "section195_timely_accessible_accurate_information_is_required"},
                "1.8": {"PublicServiceStandards.compliant", "section195_human_resource_and_career_development_is_required"},
                "1.9": {"PublicServiceStandards.compliant", "section195_broad_representation_is_required", "section195_ability_objectivity_and_fairness_are_required", "section195_redress_of_past_imbalances_is_required"},
                "2": {"PublicAdministrationLegislativeFramework.valid", "section195_legislative_framework", "section195_principles_apply_in_every_sphere", "section195_principles_apply_to_organs_of_state", "section195_principles_apply_to_public_enterprises"},
                "2.1": {"PublicAdministrationLegislativeFramework.valid", "section195_principles_apply_in_every_sphere"},
                "2.2": {"PublicAdministrationLegislativeFramework.valid", "section195_principles_apply_to_organs_of_state"},
                "2.3": {"PublicAdministrationLegislativeFramework.valid", "section195_principles_apply_to_public_enterprises"},
                "3": {"PublicAdministrationLegislativeFramework.valid", "section195_legislative_framework", "section195_national_legislation_must_ensure_promotion"},
                "4": {"PublicAdministrationLegislativeFramework.valid", "section195_policy_appointment_rule_is_conditional", "section195_actual_policy_appointments_require_regulation", "section195_unregulated_policy_appointments_invalid"},
                "5": {"PublicAdministrationLegislativeFramework.valid", "section195_differentiation_is_permitted_not_required"},
                "6": {"PublicAdministrationLegislativeFramework.valid", "section195_legislative_framework", "section195_nature_and_functions_are_relevant_legislative_factors"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 195 clause {row['clause_path']} is missing its constitutional value or legislative-framework proof set")
        elif row["coverage_class"] != "PARTIAL":
            fail(f"line {line}: Chapter 10 records after Section 195 must remain PARTIAL until their own clause review")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 10 clause set")
    print("Validated all 63 Chapter 10 clauses: 18 modelled, 45 partial; historical-source-only.")


if __name__ == "__main__":
    main()
