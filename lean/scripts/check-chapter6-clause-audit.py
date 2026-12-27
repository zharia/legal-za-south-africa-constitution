#!/usr/bin/env python3
"""Validate the 288-record Chapter 6 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER6_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "06.md"
LEAN = ROOT / "SouthAfricaConstitution" / "Provinces.lean"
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
    raise SystemExit(f"Chapter 6 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(103, 151))
    ]
    if len(indexed) != 288 or len(audit) != 288:
        fail(f"expected 288 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match the required schema")

    index_by_key = {(r["section"], r["line_start"]): r for r in indexed}
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    # Chapter 6 models are intentionally distributed across domain modules:
    # sections 139 and parts of the local-government interface are formalised
    # in LocalGovernment.lean, while the provincial legislature/conflict rules
    # are in Provinces.lean. Validate references against the full Lean source
    # tree rather than silently assuming every Chapter 6 declaration lives in
    # a single module.
    lean_text = "\n".join(
        path.read_text(encoding="utf-8")
        for path in sorted((ROOT / "SouthAfricaConstitution").rglob("*.lean"))
    )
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
            fail(f"line {line}: source range outside en/06.md")
        if row["source_file"] != "en/06.md":
            fail(f"line {line}: unexpected source file")
        expected_class = "MODELLED" if row["section"] in ("103", "104", "105") else "PARTIAL"
        if row["coverage_class"] != expected_class:
            fail(f"line {line}: expected {expected_class} for section {row['section']}, found {row['coverage_class']}")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if row["section"] == "103":
            required = {
                "section103_provinces_are_distinct",
                "section103_provinces_match_constitutional_order",
                "section103_geographical_area_uses_schedule1a_maps",
                "section103_consequence_measures_preserve_all_express_categories",
                "section103_transfer_waits_for_amendment",
                "section103_advance_implementing_act_is_permitted",
                "section103_no_consequence_measures_act_is_permitted",
                "section103_all_transfers_after_amendment_are_valid",
                "section103_transfer_before_amendment_effect_is_invalid",
                "section103_transfer_outside_implementing_act_is_invalid",
                "section103_transfer_without_enacted_act_is_invalid",
                "section103_transfer_without_implemented_act_is_invalid",
                "section103_transfer_without_redetermination_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 103 must preserve the nine-province catalogue, map-based areas, permissive measures power and transfer timing/Act gates")
        if row["section"] == "104":
            required_by_clause = {
                "1": {"section104_all_four_provincial_legislative_subject_routes"},
                "1.1": {"section104_may_pass_or_amend_provincial_constitution",
                        "section104_provincial_constitution_constraints_are_conditional"},
                "1.2": {"section104_all_four_provincial_legislative_subject_routes"},
                "1.2.1": {"section104_may_legislate_on_schedule4_matters"},
                "1.2.2": {"section104_may_legislate_on_schedule5_matters"},
                "1.2.3": {"section104_outside_schedule_matter_requires_express_national_assignment"},
                "1.2.4": {"section104_may_legislate_where_constitution_envisages_provincial_law"},
                "1.3": {"section104_municipal_assignment_power_is_explicit"},
                "2": {"section104_name_change_request_requires_two_thirds",
                      "section104_name_change_votes_cannot_exceed_members"},
                "3": {"section104_provincial_constitution_constraints_are_conditional"},
                "4": {"section104_schedule4_incidental_legislation_classification"},
                "5": {"section104_recommendation_powers_are_distinct"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 104 clause {row['clause_path']} is missing its clause-specific semantic declarations")
        if row["section"] == "105":
            required_by_clause = {
                "1": {"section105_members_are_elected_under_that_system",
                      "section105_electoral_system_is_nationally_prescribed",
                      "section105_electoral_system_uses_provincial_common_roll_segment",
                      "section105_minimum_voting_age_is_eighteen",
                      "section105_system_generally_proportional"},
                "1.1": {"section105_electoral_system_is_nationally_prescribed"},
                "1.2": {"section105_electoral_system_uses_provincial_common_roll_segment"},
                "1.3": {"section105_minimum_voting_age_is_eighteen"},
                "1.4": {"section105_system_generally_proportional"},
                "2": {"section105_membership_between_thirty_and_eighty",
                      "section105_membership_numbers_may_differ_between_provinces",
                      "section105_membership_formula_is_prescribed_by_national_law",
                      "section105_thirty_member_boundary_is_valid",
                      "section105_eighty_member_boundary_is_valid",
                      "section105_twenty_nine_members_is_invalid",
                      "section105_eighty_one_members_is_invalid",
                      "section105_seventeen_year_minimum_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 105 clause {row['clause_path']} is missing its clause-specific election or membership proof coverage")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 6 clause set")
    print("Validated all 288 Chapter 6 clauses: 32 modelled (Sections 103–105), 256 partial; historical-source-only.")


if __name__ == "__main__":
    main()
