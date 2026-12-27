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
        expected_class = "MODELLED" if row["section"] in ("83", "84", "85", "86") else "PARTIAL"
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
        elif row["section"] == "84":
            required = {
                "PresidentialFunction",
                "section84EnumeratedFunctions",
                "PresidentialPowers",
                "PresidentialPowers.valid",
                "section84_enumerated_functions_are_eleven",
                "section84_enumerated_functions_are_nodup",
                "section84_every_function_is_enumerated",
                "section84_valid_power_witness",
                "section84_every_enumerated_function_has_valid_witness",
                "section84_function_without_source_countermodel",
                "section84_every_power_requires_constitutional_or_legislative_source",
                "section84_referendum_requires_act",
                "section84_referendum_without_act",
                "section84_referendum_without_act_is_invalid",
                "section84_other_appointments_are_outside_executive_head_role",
                "section84_other_appointment_in_executive_head_capacity",
                "section84_other_appointment_in_executive_head_capacity_is_invalid",
                "Section84GeneralPower",
                "Section84GeneralPower.valid",
                "PresidentialPowers.asSection84GeneralPower",
                "section84_enumerated_responsibility_projects_to_general_power",
                "section84_unlisted_head_of_state_necessary_power_witness",
                "section84_unlisted_head_of_national_executive_necessary_power_witness",
                "section84_unlisted_necessary_power_witnesses_are_valid",
                "section84_necessity_assessments_separate_both_capacities",
                "section84_subsection2_is_not_exhaustive_of_subsection1_powers",
                "section84_necessity_without_source_countermodel",
                "section84_necessity_alone_does_not_create_presidential_power",
                "section84_general_power_requires_explicit_or_reasonable_auxiliary_source",
                "section84_assigned_but_not_reasonably_necessary_countermodel",
                "section84_assigned_but_not_reasonably_necessary_is_invalid",
                "section84_auxiliary_power_requires_reasonable_necessity",
                "ExecutiveFunctionaryMode",
                "section84FunctionaryMode",
                "section85FunctionaryMode",
                "section84_functionary_mode_is_president_alone",
                "section85_functionary_mode_is_collective",
                "section84_and_section85_functionary_modes_are_distinct",
                "Section84PardonDecisionDoctrine",
                "Section84PardonDecisionDoctrine.valid",
                "section84_chonco_pardon_doctrine_witness",
                "section84_chonco_pardon_doctrine_is_valid",
                "section84_pardon_application_right_to_decision_not_outcome",
                "section84_pardon_decision_is_presidential_and_responsibility_retained",
                "section84_pardon_decision_requires_rationality_good_faith_legality_diligence_and_no_delay",
                "section84_pardon_preparatory_steps_are_auxiliary_not_collective",
                "section84_pardon_recommendation_is_nonbinding_and_bypassable",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 84 must preserve the broad source-backed power scope and all eleven listed responsibilities")
        elif row["section"] == "85":
            required = {
                "ExecutiveFunction", "section85ExecutiveFunctions",
                "section85_executive_functions_are_nodup",
                "section85_every_executive_function_is_enumerated",
                "NationalExecutiveAuthority", "NationalExecutiveAuthority.valid",
                "NationalExecutiveAuthority.satisfiesFunction",
                "section85_validity_iff_all_enumerated_functions_satisfied",
                "section85_complete_authority_witness",
                "section85_complete_authority_witness_is_valid",
                "section85_authority_is_vested_in_president",
                "section85_default_implementation_duty",
                "section85_exception_preserves_other_executive_functions",
                "section85_authority_without_presidential_vesting",
                "section85_presidential_vesting_is_required",
                "section85_authority_without_cabinet_exercise",
                "section85_cabinet_exercise_is_required",
                "section85_constitutional_implementation_exception",
                "section85_constitutional_exception_is_valid",
                "section85_statutory_implementation_exception",
                "section85_statutory_exception_is_valid",
                "section85_no_exception_no_implementation",
                "section85_no_exception_no_implementation_is_invalid",
                "section85_other_function_without_source",
                "section85_other_function_requires_constitutional_or_national_source",
                "section85_authority_without_policy_function",
                "section85_policy_function_is_required",
                "section85_authority_without_coordination_function",
                "section85_coordination_function_is_required",
                "section85_authority_without_legislative_function",
                "section85_legislative_function_is_required",
                "section85_authority_without_residual_function",
                "section85_residual_function_is_not_compulsory",
                "ExecutiveFunctionaryMode", "section84FunctionaryMode",
                "section85FunctionaryMode",
                "section84_functionary_mode_is_president_alone",
                "section85_functionary_mode_is_collective",
                "section84_and_section85_functionary_modes_are_distinct",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 85 must preserve all five executive-function classes, the local implementation exception, and the Section 84/85 functionary boundary")
        elif row["section"] == "86":
            required = {
                "PresidentialElection", "PresidentialElection.valid",
                "section86_schedule3_presidential_contested_process",
                "section86_schedule3_presidential_contested_process_is_for_president",
                "section86_schedule3_presidential_contested_process_is_valid",
                "section86_first_sitting_contested_election_witness",
                "section86_first_sitting_contested_election_witness_is_valid",
                "schedule3_process_forum_and_meeting_binding",
                "schedule3_process_nomination_chain",
                "schedule3_process_candidate_eligibility",
                "schedule3_process_contested_candidate_branch",
                "schedule3_process_candidate_branches_exclusive",
                "schedule3_majority_winner_must_be_declared",
                "schedule3_no_majority_requires_lowest_candidate_elimination",
                "schedule3_elimination_strictly_decreases_candidate_count",
                "schedule3_final_two_candidate_tie_requires_meeting_within_seven_days",
                "section86_candidate_source_category_is_required",
                "section86_vacancy_time_and_date_are_chief_justice_determined",
                "section86_vacancy_election_within_deadline_is_valid",
                "section86_first_sitting_election_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 86 must preserve both presidential Schedule 3 election branches and all timing/eligibility boundaries")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 5 clause set")
    counts = Counter(row["coverage_class"] for row in audit)
    if counts != Counter({"MODELLED": 27, "PARTIAL": 70}):
        fail(f"unexpected Chapter 5 classification baseline: {counts}")
    print("Validated all 97 Chapter 5 clauses: 27 modelled (Sections 83–86), 70 partial; historical-source-only.")


if __name__ == "__main__":
    main()
