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
        expected_class = "MODELLED" if row["section"] in ("103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150") else "PARTIAL"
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
        if row["section"] == "107":
            required = {"ProvincialLegislatorOath.valid",
                        "section107_functions_require_prior_constitutional_oath",
                        "section107_schedule2_commitment_must_match_legislative_office",
                        "section107_schedule2_event_requires_both_constitutional_commitments"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 107 oath timing or Schedule 2 linkage proof is missing")
        if row["section"] == "108":
            required_by_clause = {
                "1": {"ProvincialLegislatureElectionCycle.valid",
                      "section108_provincial_legislature_term_is_five_years"},
                "2": {"section108_premier_must_call_election_within_90_days",
                      "section108_premier_proclamation_may_precede_or_follow_term_expiry",
                      "section108_ninetieth_day_is_within_premier_deadline",
                      "section108_ninety_first_day_exceeds_premier_deadline"},
                "3": {"section108_presidential_repeat_election_preserves_both_trigger_deadlines",
                      "section108_court_set_aside_uses_its_own_ninety_day_clock"},
                "4": {"section108_caretaker_competence_runs_until_day_before_polling"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 108 election cycle clause-specific proof coverage is missing")
        if row["section"] == "119":
            required = {"ProvincialBillIntroductionEligibility.valid",
                        "section119_only_enumerated_introducers_are_permitted",
                        "section119_money_bill_requires_finance_mec",
                        "section119_nonmoney_bill_need_not_be_introduced_by_finance_mec",
                        "section119_committee_cannot_introduce_money_bill"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 119 introducer-class and money-Bill restriction proof coverage is missing")
        if row["section"] == "120":
            required_by_clause = {
                "1": {"ProvincialMoneyBillClassification.isMoneyBill",
                      "section120_money_bill_classification_has_four_express_grounds",
                      "section120_appropriation_is_money_bill",
                      "section120_tax_imposition_is_money_bill",
                      "section120_tax_reduction_or_exemption_is_money_bill",
                      "section120_direct_charge_is_money_bill",
                      "section120_no_ground_is_not_money_bill"},
                "1.1": {"section120_appropriation_is_money_bill"},
                "1.2": {"section120_tax_imposition_is_money_bill"},
                "1.3": {"section120_tax_reduction_or_exemption_is_money_bill"},
                "1.4": {"section120_direct_charge_is_money_bill"},
                "2": {"section120_ancillary_matter_catalogue_is_closed_and_complete",
                      "section120_money_bill_must_be_confined_to_permitted_matter",
                      "section120_each_ancillary_matter_must_be_in_closed_catalogue",
                      "section120_compliant_money_bill_scope_is_valid",
                      "section120_other_matter_is_forbidden"},
                "2.1": {"section120_subordinate_appropriation_is_permitted_ancillary"},
                "2.2": {"section120_tax_change_is_permitted_ancillary"},
                "2.3": {"section120_tax_exemption_is_permitted_ancillary"},
                "2.4": {"section120_direct_charge_is_permitted_ancillary"},
                "3": {"section120_provincial_act_must_provide_amendment_procedure",
                      "section120_amendment_procedure_is_mandatory"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 120 clause-specific money-Bill proof coverage is missing")
        if row["section"] == "127":
            required_by_clause = {
                "1": {"PremierFunctionAuthority", "PremierFunctionExercise.valid",
                      "section127_premier_function_requires_constitutional_or_legislative_source",
                      "section127_other_entrusted_function_exercise_is_valid",
                      "section127_premier_function_without_source_is_invalid"},
                "2": {"premier_has_six_enumerated_function_classes",
                      "premier_enumerated_function_classes_are_distinct",
                      "section127_premier_function_catalogue_is_exhaustive"},
                "2.1": {"section127_assent_and_signing_is_enumerated"},
                "2.2": {"section127_bill_reconsideration_is_enumerated"},
                "2.3": {"section127_constitutional_court_referral_is_enumerated"},
                "2.4": {"section127_extraordinary_sitting_is_enumerated"},
                "2.5": {"section127_commission_of_inquiry_is_enumerated"},
                "2.6": {"section127_referendum_power_is_enumerated",
                        "section127_referendum_must_follow_national_legislation",
                        "section127_referendum_contrary_to_national_legislation_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 127 clause {row['clause_path']} is missing its source-domain, catalogue or function-specific proof coverage")
        if row["section"] == "128":
            required_by_clause = {
                "1": {"PremierElection.valid",
                      "section128_election_is_by_provincial_legislature",
                      "section128_candidate_is_woman_or_man",
                      "section128_candidate_outside_textual_class_is_invalid",
                      "section128_premier_is_elected_from_legislature_members",
                      "section128_election_occurs_at_first_sitting_or_to_fill_vacancy",
                      "section128_election_not_by_provincial_legislature_is_invalid",
                      "section128_premier_not_from_legislature_is_invalid",
                      "section128_election_without_required_occasion_is_invalid"},
                "2": {"section128_judge_designated_by_chief_justice_presides",
                      "section128_schedule3_part_a_procedure_applies",
                      "section128_valid_premier_election_is_valid",
                      "section128_valid_premier_schedule3_process_is_valid",
                      "section128_valid_premier_schedule3_rules_are_valid",
                      "section128_premier_election_uses_wrong_schedule3_forum_is_invalid",
                      "section128_election_without_designated_judge_is_invalid"},
                "3": {"section128_vacancy_election_date_is_determined_by_chief_justice",
                      "section128_vacancy_election_within_thirty_days",
                      "section128_vacancy_election_on_day_30_is_valid",
                      "section128_vacancy_election_on_day_31_is_invalid",
                      "section128_vacancy_election_without_chief_justice_date_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 128 clause {row['clause_path']} is missing its election, candidate, judicial or Schedule 3 proof coverage")
        if row["section"] == "129":
            required = {"PremierAssumptionOfOffice.valid",
                        "section129_assumption_within_five_days",
                        "section129_oath_event_must_match_premier_schedule2_office",
                        "section129_schedule2_oath_form_required",
                        "section129_valid_premier_schedule2_oath_event_is_valid",
                        "section129_valid_premier_schedule2_affirmation_event_is_valid",
                        "section129_valid_premier_assumption_is_valid",
                        "section129_valid_premier_affirmation_assumption_is_valid",
                        "section129_late_premier_assumption_is_invalid",
                        "section129_mismatched_minister_oath_event_is_valid_schedule2_event",
                        "section129_premier_uses_minister_oath_event_is_invalid",
                        "section129_premier_assumes_before_oath_is_invalid",
                        "Schedule2OathEvent.valid",
                        "Schedule2OathCommitment.matchesOffice",
                        "Schedule2OathCommitment.compliant",
                        "ExecutiveOfficeOathCommitment.compliant",
                        "Schedule2Invocation.valid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 129 is missing its five-day, Schedule 2, oath/affirmation or precedence proof coverage")
        if row["section"] == "130":
            required_by_clause = {
                "1": {"PremierTermBoundary.valid",
                      "section130_term_begins_on_assumption",
                      "section130_term_ends_on_vacancy_or_successor_assumption"},
                "2": {"PremierTermLimit.valid",
                      "section130_term_count_is_reconciled_to_full_and_partial_periods",
                      "section130_no_more_than_two_terms",
                      "section130_vacancy_period_is_not_a_term",
                      "section130_two_terms_plus_vacancy_period_is_valid",
                      "section130_three_full_terms_is_invalid",
                      "section130_vacancy_period_wrongly_counted_is_invalid",
                      "section130_unreconciled_term_total_is_invalid"},
                "3": {"PremierRemovalResolution.valid",
                      "section130_removal_requires_legislature_resolution",
                      "section130_removal_requires_two_thirds_support",
                      "section130_removal_ground_is_constitutional_violation_misconduct_or_inability",
                      "section130_removal_ground_catalogue_is_exhaustive",
                      "section130_removal_at_exactly_two_thirds_is_valid",
                      "section130_removal_below_two_thirds_is_invalid_proof"},
                "3.1": {"section130_serious_violation_ground_is_enumerated"},
                "3.2": {"section130_serious_misconduct_ground_is_enumerated"},
                "3.3": {"section130_inability_ground_is_enumerated"},
                "4": {"PremierRemovalConsequences.valid",
                      "section130_consequence_requires_adopted_resolution",
                      "section130_consequence_model_requires_two_thirds_only_when_removed",
                      "section130_serious_violation_or_misconduct_removal_bars_benefits_and_public_office",
                      "section130_no_removal_below_two_thirds_is_valid_proof",
                      "section130_valid_serious_misconduct_removal_consequences_is_valid",
                      "section130_inability_removal_retains_benefits_and_public_office_is_valid",
                      "section130_removal_without_adopted_resolution_is_invalid",
                      "section130_serious_misconduct_removal_with_benefits_is_invalid",
                      "section130_removal_below_two_thirds_is_invalid_proof"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 130 clause {row['clause_path']} is missing its term-limit, removal-ground, threshold or consequence proof coverage")
        if row["section"] == "131":
            required_by_clause = {
                "1": {"ActingPremierSuccession.valid",
                      "section131_acting_premier_requires_absence_inability_or_vacancy",
                      "section131_premier_designation_is_required_for_first_tier",
                      "section131_second_tier_requires_first_tier_unavailable_and_valid_council_designee",
                      "section131_speaker_tier_requires_both_designation_tiers_unavailable",
                      "section131_valid_first_tier_acting_premier_is_valid",
                      "section131_valid_second_tier_acting_premier_is_valid",
                      "section131_valid_speaker_tier_acting_premier_is_valid",
                      "section131_second_tier_while_first_tier_available_is_invalid",
                      "section131_speaker_while_second_tier_available_is_invalid",
                      "section131_speaker_ceases_when_legislature_designates_successor",
                      "section131_speaker_continues_after_successor_designated_is_invalid"},
                "1.1": {"section131_premier_designation_is_required_for_first_tier",
                        "section131_valid_first_tier_acting_premier_is_valid",
                        "section131_first_tier_non_council_designee_is_invalid"},
                "1.2": {"section131_second_tier_requires_first_tier_unavailable_and_valid_council_designee",
                        "section131_valid_second_tier_acting_premier_is_valid",
                        "section131_second_tier_while_first_tier_available_is_invalid"},
                "1.3": {"section131_speaker_tier_requires_both_designation_tiers_unavailable",
                        "section131_valid_speaker_tier_acting_premier_is_valid",
                        "section131_speaker_acts_until_legislature_designates_successor",
                        "section131_speaker_ceases_when_legislature_designates_successor",
                        "section131_speaker_continues_after_successor_designated_is_invalid",
                        "section131_speaker_while_second_tier_available_is_invalid"},
                "2": {"section131_acting_premier_has_full_premier_powers"},
                "3": {"section131_oath_precedes_assumption_of_functions",
                      "section131_schedule2_oath_or_affirmation_event_is_valid_before_assumption",
                      "section131_valid_first_tier_acting_premier_is_valid",
                      "section131_valid_first_tier_acting_premier_by_affirmation_is_valid",
                      "Schedule2OathEvent.valid",
                      "Schedule2OathCommitment.compliant",
                      "Schedule2Invocation.valid",
                      "section131_assumes_without_schedule2_event_is_invalid",
                      "section131_assumes_with_wrong_schedule2_office_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 131 clause {row['clause_path']} is missing its ordered-succession, Speaker endpoint, full-powers or Schedule 2 proof coverage")
        if row["section"] == "132":
            required_by_clause = {
                "1": {"ProvincialExecutiveCouncilGovernance.valid",
                      "section132_executive_council_has_five_to_ten_mecs",
                      "section132_each_mec_is_a_legislature_member_and_premier_appointed",
                      "section132_executive_council_members_have_distinct_identities",
                      "section132_five_mec_council_is_valid",
                      "section132_ten_mec_council_is_valid",
                      "section132_four_mec_council_is_invalid",
                      "section132_eleven_mec_council_is_invalid",
                      "section132_non_legislator_mec_council_is_invalid",
                      "section132_unappointed_mec_council_is_invalid",
                      "section132_duplicate_mec_identity_council_is_invalid"},
                "2": {"section132_premier_assigns_functions_and_may_dismiss",
                      "section132_each_mec_has_premier_assigned_powers_and_functions",
                      "section132_one_mec_without_assigned_functions_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 132 clause {row['clause_path']} is missing MEC composition, identity, appointment or assignment proof coverage")
        if row["section"] == "133":
            required_by_clause = {
                "1": {"section133_each_member_responsible_for_assigned_functions",
                      "section133_member_not_responsible_council_is_invalid"},
                "2": {"section133_each_member_individually_accountable",
                      "section133_collective_accountability",
                      "section133_member_not_individually_accountable_council_is_invalid"},
                "3": {"section133_constitutional_compliance_and_regular_reports",
                      "section133_council_without_full_regular_reports_is_invalid"},
                "3.1": {"section133_constitutional_compliance_and_regular_reports",
                        "section133_no_provincial_constitution_council_is_valid",
                        "section133_passed_provincial_constitution_but_noncompliant_council_is_invalid"},
                "3.2": {"section133_constitutional_compliance_and_regular_reports",
                        "section133_council_without_full_regular_reports_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 133 clause {row['clause_path']} is missing individual/collective accountability, conditional provincial-constitution or reporting proof coverage")
        if row["section"] == "134":
            required = {"section134_executive_council_continues_during_transition",
                        "section134_transition_council_remains_competent_is_valid",
                        "section134_new_premier_assumed_outgoing_council_ended_is_valid",
                        "section134_transition_council_wrongly_ceases_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 134 is missing election-transition continuity proof coverage")
        if row["section"] == "135":
            required = {"section135_each_mec_must_take_oath_before_performing_functions",
                        "section135_each_started_mec_has_a_valid_office_matched_schedule2_event",
                        "section135_valid_mec_schedule2_oath_event_is_valid",
                        "section135_valid_mec_schedule2_affirmation_event_is_valid",
                        "section135_mec_not_yet_started_functions_is_valid",
                        "section135_mec_begins_without_oath_is_invalid",
                        "section135_mec_oath_event_wrong_authority_is_invalid",
                        "section135_mec_begins_after_invalid_oath_event_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 135 is missing per-MEC Schedule 2 oath/affirmation and administering-authority proof coverage")
        if row["section"] == "136":
            required_by_clause = {
                "1": {"section136_national_ethics_code_must_be_prescribed_by_legislation",
                      "section136_members_must_comply_with_national_ethics_code",
                      "section136_ethics_code_not_legislated_is_invalid"},
                "2": {"section136_each_mec_must_observe_individual_ethics_restrictions"},
                "2.1": {"section136_members_may_not_undertake_other_paid_work",
                        "section136_one_mec_undertakes_other_paid_work_is_invalid"},
                "2.2": {"section136_members_must_not_act_inconsistently_with_office",
                        "section136_members_must_not_expose_themselves_to_conflict_risk",
                        "section136_mec_acts_inconsistently_with_office_is_invalid",
                        "section136_mec_exposes_conflict_risk_is_invalid"},
                "2.3": {"section136_members_must_not_misuse_position_for_improper_benefit",
                        "section136_members_must_not_misuse_entrusted_information_for_improper_benefit",
                        "section136_mec_misuses_position_for_benefit_is_invalid",
                        "section136_mec_misuses_entrusted_information_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 136 clause {row['clause_path']} is missing its statutory ethics-code or individual prohibition proof coverage")
        if row["section"] == "137":
            required = {"ProvincialExecutiveFunctionTransfer.valid",
                        "section137_transfer_requires_premier_proclamation",
                        "section137_transfer_covers_administration_or_legislative_function",
                        "section137_transfer_both_actors_are_executive_council_members",
                        "section137_transfer_must_be_to_another_mec",
                        "section137_valid_administration_transfer_is_valid",
                        "section137_valid_power_transfer_is_valid",
                        "section137_transfer_to_same_mec_is_invalid",
                        "section137_transfer_without_proclamation_is_invalid",
                        "section137_transfer_to_nonmember_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 137 is missing proclamation, actor-eligibility or transferred-function proof coverage")
        if row["section"] == "138":
            required = {"ProvincialTemporaryFunctionAssignment.valid",
                        "section138_temporary_assignment_requires_absence_or_inability",
                        "section138_temporary_assignment_is_of_another_mecs_function",
                        "section138_temporary_assignment_is_to_an_mec",
                        "section138_temporary_assignment_both_actors_are_executive_council_members",
                        "section138_temporary_assignment_is_to_a_different_mec",
                        "section138_valid_absence_assignment_is_valid",
                        "section138_valid_inability_assignment_is_valid",
                        "section138_assignment_to_same_mec_is_invalid",
                        "section138_assignment_of_unrelated_function_is_invalid",
                        "section138_assignment_to_nonmember_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 138 is missing temporary-assignment trigger, actor-eligibility or function-identity proof coverage")
        if row["section"] == "148":
            required = {"ConflictResolutionPrinciples.compliant",
                        "section148_unresolved_conflict_gives_precedence_to_national_law",
                        "section148_unresolved_conflict_dispute_is_compliant",
                        "section148_unrelated_unresolvable_dispute_is_compliant",
                        "section148_conflict_dispute_resolvable_is_compliant"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 148 is missing its conflict-specific unresolved-dispute proof coverage")
        if row["section"] == "149":
            required = {"ConflictResolutionPrinciples.compliant",
                        "section149_precedence_does_not_invalidate_other_legislation",
                        "section149_precedence_makes_other_legislation_inoperative_while_conflict_remains",
                        "section149_other_legislation_inoperative_only_while_conflict_remains",
                        "section149_precedence_with_continuing_conflict_is_compliant",
                        "section149_precedence_invalidates_other_legislation_is_invalid",
                        "section149_inoperability_after_conflict_ends_is_invalid",
                        "section149_conflict_remains_but_other_not_inoperative_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 149 is missing its non-invalidation or temporary-inoperability proof coverage")
        if row["section"] == "150":
            required = {"ConflictResolutionPrinciples.compliant",
                        "section150_court_prefers_reasonable_conflict_avoiding_interpretation",
                        "section150_reasonable_conflict_avoiding_interpretation_is_compliant",
                        "section150_no_reasonable_conflict_avoiding_interpretation_is_compliant",
                        "section150_court_does_not_choose_reasonable_interpretation_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 150 is missing its conflict-avoiding interpretation proof coverage")
        if row["section"] == "147":
            required_by_clause = {
                "1": {"OtherNationalProvincialConflict.valid",
                      "section147_provincial_constitution_yields_to_required_national_law",
                      "section147_section44_2_intervention_yields_to_national_law",
                      "section147_required_national_legislation_prevails_is_valid",
                      "section147_section44_2_intervention_prevails_is_valid"},
                "1.1": {"section147_provincial_constitution_yields_to_required_national_law",
                        "section147_required_national_legislation_prevails_is_valid",
                        "section147_required_national_legislation_denied_priority_is_invalid"},
                "1.2": {"section147_section44_2_intervention_yields_to_national_law",
                        "section147_section44_2_intervention_prevails_is_valid"},
                "1.3": {"section147_schedule4_constitutional_conflict_requires_section146_conditions",
                        "section147_schedule4_constitutional_conflict_applies_section146",
                        "section147_schedule4_conflict_with_section146_satisfied_is_valid",
                        "section147_schedule4_conflict_without_section146_conditions_is_invalid",
                        "section147_schedule4_section146_not_applied_is_invalid"},
                "2": {"section147_section44_2_schedule5_conflict_yields_to_national_law",
                      "section147_section44_2_schedule5_conflict_prevails_is_valid",
                      "section147_schedule5_conflict_without_section44_2_is_valid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 147 clause {row['clause_path']} is missing its separate priority-route or Schedule 4/5 proof coverage")
        if row["section"] == "146":
            required_by_clause = {
                "1": {"NationalProvincialConflictTest.precedenceGroundApplies",
                      "section146_legislative_conflict_requires_schedule4_scope",
                      "section146_national_ground_outside_schedule4_is_not_precedence"},
                "2": {"NationalProvincialConflictTest.subsection2GroundApplies",
                      "section146_subsection2_requires_schedule4_and_national_uniformity",
                      "section146_subsection2_individual_provincial_ineffectiveness_is_ground",
                      "section146_subsection2_ground_without_national_uniformity_is_invalid"},
                "2.1": {"section146_subsection2a_requires_individual_provincial_ineffectiveness",
                        "section146_subsection2_individual_provincial_ineffectiveness_is_ground"},
                "2.2": {"NationalUniformityInstrument",
                        "section146_uniformity_instrument_catalogue_is_exhaustive",
                        "section146_subsection2b_requires_uniformity_and_national_instrument",
                        "section146_legislative_conflict_subsection2b_requires_enumerated_instrument",
                        "section146_uniformity_required_without_enumerated_instrument_is_not_ground"},
                "2.2.1": {"section146_uniformity_by_norms_and_standards_is_ground"},
                "2.2.2": {"section146_uniformity_by_frameworks_is_ground"},
                "2.2.3": {"section146_uniformity_by_national_policies_is_ground"},
                "2.3": {"section146_subsection2c_lists_six_national_purposes"},
                "2.3.1": {"section146_subsection2c_includes_national_security"},
                "2.3.2": {"section146_subsection2c_includes_economic_unity"},
                "2.3.3": {"section146_subsection2c_includes_common_market_mobility"},
                "2.3.4": {"section146_subsection2c_includes_cross_boundary_economic_activity"},
                "2.3.5": {"section146_subsection2c_includes_equal_opportunity_or_service_access"},
                "2.3.6": {"section146_subsection2c_includes_environmental_protection"},
                "3": {"NationalProvincialConflictTest.subsection3GroundApplies",
                      "section146_subsection3_requires_unreasonable_action_and_listed_harm",
                      "section146_subsection3_prejudice_requires_unreasonable_action_purpose",
                      "section146_subsection3_harm_without_unreasonable_action_is_invalid",
                      "LegislativeConflict.subsection3GroundApplies",
                      "section146_3_legislative_conflict_requires_unreasonable_action_purpose",
                      "section146_3_legislative_conflict_requires_listed_provincial_harm"},
                "3.1": {"ProvincialInterestType",
                        "section146_subsection3_interest_catalogue_is_exhaustive",
                        "section146_subsection3_economic_prejudice_is_ground",
                        "section146_subsection3_health_prejudice_is_ground",
                        "section146_subsection3_security_prejudice_is_ground",
                        "section146_subsection3_prejudice_confined_to_acting_province_is_not_ground",
                        "section146_subsection3_prejudice_must_affect_another_province_or_country",
                        "section146_3_legislative_conflict_prejudice_must_affect_another_province_or_country"},
                "3.2": {"section146_subsection3_impedes_national_economic_policy_is_ground",
                        "section146_3_legislative_conflict_requires_listed_provincial_harm"},
                "4": {"NationalProvincialConflictTest.necessityDisputeProperlyConsidered",
                      "section146_court_gives_due_regard_to_ncop_on_subsection2c_dispute",
                      "section146_necessity_dispute_due_regard_is_compliant",
                      "section146_necessity_dispute_without_due_regard_is_noncompliant"},
                "5": {"NationalProvincialConflictTest.provincialLawPrevails",
                      "section146_no_national_precedence_ground_gives_provincial_precedence",
                      "section146_missing_ncop_approval_is_not_itself_provincial_precedence",
                      "section146_delegated_national_law_without_ncop_approval_establishes_no_precedence"},
                "6": {"NationalProvincialConflictTest.ncopApprovalCondition",
                      "NationalProvincialConflictTest.nationalLawPrevails",
                      "section146_primary_act_not_subject_to_subsection6_gate",
                      "section146_primary_national_act_not_subject_to_subsection6_gate",
                      "section146_primary_provincial_act_not_subject_to_subsection6_gate",
                      "section146_6_act_based_law_precedence_requires_ncop_approval",
                      "section146_6_act_based_national_law_precedence_requires_ncop_approval",
                      "section146_ncop_actual_approval_after_referral_is_approval_condition"},
                "7": {"NationalProvincialConflictTest.ncopApprovalCondition",
                      "section146_ncop_approval_condition_requires_referral",
                      "section146_ncop_deemed_approval_after_thirty_days_without_decision",
                      "section146_no_referral_no_deemed_approval",
                      "section146_ncop_no_decision_at_day_30_is_deemed_approved",
                      "section146_ncop_no_decision_at_day_29_is_not_deemed_approved"},
                "8": {"NationalProvincialConflictTest.rejectionReasonsTimely",
                      "section146_rejection_reasons_must_be_forwarded",
                      "section146_rejection_reasons_must_be_forwarded_to_referring_authority",
                      "section146_rejection_reasons_due_within_thirty_days",
                      "section146_rejection_reasons_forwarding_is_not_satisfied_by_a_timely_number_alone",
                      "section146_rejection_reasons_to_referrer_on_day_30_are_timely",
                      "section146_rejection_reasons_to_referrer_on_day_31_are_not_timely",
                      "section146_rejection_reasons_sent_to_wrong_authority_are_not_timely",
                      "section146_rejection_reasons_timely_number_without_forwarding_is_invalid",
                      "LegislativeConflict.rejectionReasonsTimely",
                      "section146_legislative_conflict_rejection_reasons_must_be_forwarded",
                      "section146_legislative_conflict_rejection_reasons_must_be_forwarded_to_referring_authority",
                      "section146_legislative_conflict_rejection_reasons_must_be_forwarded_within_thirty_days"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 146 clause {row['clause_path']} is missing Schedule 4, precedence-ground, NCOP, timing or recipient proof coverage")
        if row["section"] == "145":
            required_by_clause = {
                "1": {"section145_certified_text_requires_premier_assent_and_signature",
                      "section145_no_premier_assent_or_signature",
                      "section145_no_premier_assent_or_signature_is_invalid"},
                "2": {"section145_signed_text_must_be_published_in_national_gazette",
                      "section145_commencement_is_publication_or_later_constitutional_date",
                      "section145_effective_date_matches_publication_or_later_specified_date",
                      "section145_later_commencement_date_cannot_precede_publication",
                      "section145_publication_default_commencement_is_valid_and_effective",
                      "section145_later_specified_commencement_is_valid_and_effective",
                      "section145_nonpublication_prevents_effect",
                      "section145_publication_without_commencement_is_invalid",
                      "section145_later_date_before_publication_is_invalid",
                      "section145_wrong_effective_date_is_invalid"},
                "3": {"section145_signed_text_is_conclusive_evidence",
                      "section145_published_signed_text_must_be_entrusted_for_safekeeping",
                      "section145_signed_text_not_conclusive_is_invalid",
                      "section145_published_text_not_entrusted_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 145 clause {row['clause_path']} is missing assent, publication, commencement, evidentiary or custody proof coverage")
        if row["section"] == "144":
            required_by_clause = {
                "1": {"ProvincialConstitutionProcedure.valid",
                      "section144_speaker_must_submit_text_for_certification",
                      "section144_speaker_fails_to_submit",
                      "section144_speaker_fails_to_submit_is_invalid"},
                "2": {"ProvincialConstitutionProcedure.lawHasTakenEffect",
                      "section144_145_effect_requires_both_constitutional_court_certifications",
                      "section144_effect_requires_section142_and_section143_certification",
                      "section144_missing_second_certification_prevents_effect",
                      "section144_missing_first_certification_prevents_effect"},
                "2.1": {"section144_certification_requires_section142_procedure",
                        "section144_only_section143_certified",
                        "section144_missing_first_certification_is_invalid",
                        "section144_missing_first_certification_prevents_effect"},
                "2.2": {"section144_certification_requires_section143_compliance",
                        "section144_only_section142_certified",
                        "section144_missing_second_certification_prevents_effect"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 144 clause {row['clause_path']} is missing Speaker-submission or cumulative certification proof coverage")
        if row["section"] == "143":
            required_by_clause = {
                "1": {"ProvincialConstitutionProcedure.valid",
                      "section143_provincial_constitution_must_be_consistent_with_national_constitution",
                      "section143_inconsistent_with_national_constitution_is_invalid"},
                "1.1": {"section143_alternative_structures_within_limits_is_valid",
                        "section143_alternative_structure_requires_values_and_competence",
                        "section143_alternative_content_requires_section1_values",
                        "section143_alternative_content_requires_chapter3",
                        "section143_alternative_content_requires_schedules4_and5_competence",
                        "section143_alternative_content_requires_other_constitutional_powers",
                        "section143_alternative_content_violates_section1_values_is_invalid",
                        "section143_alternative_content_violates_chapter3_is_invalid",
                        "section143_alternative_structure_outside_competence_is_invalid",
                        "section143_alternative_content_outside_other_constitutional_powers_is_invalid"},
                "1.2": {"section143_traditional_monarch_within_limits_is_valid",
                        "section143_traditional_monarch_requires_values_and_competence"},
                "2": {"section143_permitted_alternative_content_must_respect_values_and_competence",
                      "section143_alternative_structure_requires_values_and_competence",
                      "section143_traditional_monarch_requires_values_and_competence"},
                "2.1": {"section143_alternative_content_requires_section1_values",
                        "section143_alternative_content_requires_chapter3",
                        "section143_alternative_content_violates_section1_values_is_invalid",
                        "section143_alternative_content_violates_chapter3_is_invalid"},
                "2.2": {"section143_alternative_content_requires_schedules4_and5_competence",
                        "section143_alternative_content_requires_other_constitutional_powers",
                        "section143_alternative_structure_outside_competence_is_invalid",
                        "section143_alternative_content_outside_other_constitutional_powers_is_invalid"},
                "2.2.1": {"section143_alternative_content_requires_schedules4_and5_competence",
                          "section143_alternative_structure_outside_competence_is_invalid"},
                "2.2.2": {"section143_alternative_content_requires_other_constitutional_powers",
                          "section143_alternative_content_outside_other_constitutional_powers_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 143 clause {row['clause_path']} is missing its consistency, alternative-content, values or independent competence proof coverage")
        if row["section"] == "142":
            required = {"ProvincialConstitutionProcedure.valid",
                        "ProvincialConstitutionInstrument",
                        "section142_provincial_constitution_requires_two_thirds",
                        "section142_provincial_constitution_requires_nonempty_legislature_and_bounded_votes",
                        "section142_empty_legislature_procedure",
                        "section142_empty_legislature_procedure_is_invalid",
                        "section142_exact_two_thirds_adoption_is_valid",
                        "section142_below_two_thirds_adoption_is_invalid",
                        "section142_amendment_exact_two_thirds_adoption_is_valid",
                        "section142_instrument_kind_is_constitution_or_amendment"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 142 is missing its constitution/amendment, membership or two-thirds proof coverage")
        if row["section"] == "141":
            required_by_clause = {
                "1": {
                    "ProvincialNoConfidenceMotion.valid",
                    "section141_no_confidence_requires_majority_of_all_members",
                    "section141_no_confidence_requires_nonempty_legislature_and_bounded_votes",
                    "section141_no_confidence_motion_has_exactly_one_constitutional_target",
                    "section141_no_confidence_without_target",
                    "section141_no_confidence_without_target_is_invalid",
                    "section141_no_confidence_with_both_targets",
                    "section141_no_confidence_with_both_targets_is_invalid",
                    "section141_empty_legislature_no_confidence",
                    "section141_empty_legislature_no_confidence_is_invalid",
                    "section141_half_membership_vote_is_invalid",
                    "section141_council_only_no_confidence_requires_reconstitution",
                    "section141_minimum_majority_vote_is_valid",
                },
                "2": {
                    "ProvincialNoConfidenceMotion.valid",
                    "section141_no_confidence_requires_majority_of_all_members",
                    "section141_no_confidence_requires_nonempty_legislature_and_bounded_votes",
                    "section141_no_confidence_motion_has_exactly_one_constitutional_target",
                    "section141_no_confidence_without_target",
                    "section141_no_confidence_without_target_is_invalid",
                    "section141_no_confidence_with_both_targets",
                    "section141_no_confidence_with_both_targets_is_invalid",
                    "section141_empty_legislature_no_confidence",
                    "section141_empty_legislature_no_confidence_is_invalid",
                    "section141_half_membership_vote_is_invalid",
                    "section141_premier_no_confidence_requires_premier_and_council_resignation",
                    "section141_minimum_majority_premier_no_confidence_is_valid",
                    "section141_premier_no_confidence_without_full_resignation_is_invalid",
                },
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 141 clause {row['clause_path']} is missing one or more source-traced proof declarations")
        if row["section"] == "140":
            required_by_clause = {
                "1": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_written_assigned_function_decisions_require_countersignature",
                    "section140_written_legislative_decision_is_valid",
                    "section140_written_legal_consequence_decision_is_valid",
                },
                "1.1": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_unwritten_legislative_decision_is_invalid",
                    "section140_decisions_taken_under_legislation_must_be_written",
                    "section140_written_assigned_function_decisions_require_countersignature",
                    "section140_written_legislative_decision_is_valid",
                },
                "1.2": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_unwritten_legal_consequence_decision_is_invalid",
                    "section140_decisions_with_legal_consequences_must_be_written",
                    "section140_written_assigned_function_decisions_require_countersignature",
                    "section140_written_legal_consequence_decision_is_valid",
                },
                "2": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_uncountersigned_assigned_function_decision_is_invalid",
                    "section140_written_assigned_function_decisions_require_countersignature",
                    "section140_written_assigned_function_decision_with_countersignature_is_valid",
                    "section140_unwritten_untriggered_assigned_function_decision_is_valid",
                },
                "3": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_valid_public_instrument_with_legislative_controls_is_valid",
                    "section140_written_assigned_function_decisions_require_countersignature",
                },
                "4": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_valid_public_instrument_with_legislative_controls_is_valid",
                    "section140_written_assigned_function_decisions_require_countersignature",
                },
                "4.1": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_valid_public_instrument_with_legislative_controls_is_valid",
                    "section140_instrument_not_tabled_when_required_is_invalid",
                    "section140_written_assigned_function_decisions_require_countersignature",
                },
                "4.2": {
                    "ProvincialExecutiveDecision.valid",
                    "section140_decisions_with_legal_effect_must_be_written",
                    "section140_subordinate_instruments_must_be_publicly_accessible",
                    "section140_tabling_is_required_when_legislation_specifies",
                    "section140_approval_is_required_when_legislation_specifies",
                    "section140_no_subordinate_instrument",
                    "section140_no_subordinate_instrument_is_valid",
                    "section140_existing_instrument_not_accessible",
                    "section140_existing_instrument_not_accessible_is_invalid",
                    "section140_valid_public_instrument_with_legislative_controls_is_valid",
                    "section140_instrument_not_approved_when_required_is_invalid",
                    "section140_written_assigned_function_decisions_require_countersignature",
                },
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 140 clause {row['clause_path']} is missing one or more source-traced proof declarations")
        if row["section"] == "139":
            required_by_clause = {
                "1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_intervention_requires_municipal_executive_failure",
                    "section139_intervention_steps_must_be_appropriate",
                    "section139_no_intervention",
                    "section139_no_intervention_is_valid",
                    "section139_municipal_obligation_source_is_constitution_or_legislation",
                },
                "1.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_directive_must_describe_failure_and_required_steps",
                    "section139_intervention_steps_must_be_appropriate",
                },
                "1.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_assumed_responsibility_requires_constitutional_purpose",
                    "section139_assumed_responsibility_limited_to_extent_necessary",
                    "section139_assumed_responsibility_requires_written_notice_within_14_days",
                    "section139_assumption_without_constitutional_purpose_is_invalid",
                },
                "1.2.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_assumed_responsibility_requires_constitutional_purpose",
                    "section139_assumption_for_essential_national_standards_is_valid",
                    "section139_assumption_for_minimum_service_standards_is_valid",
                },
                "1.2.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_assumed_responsibility_requires_constitutional_purpose",
                    "section139_assumption_to_prevent_unreasonable_prejudice_is_valid",
                    "section139_assumption_to_prevent_prejudice_to_province_is_valid",
                },
                "1.2.3": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_assumed_responsibility_requires_constitutional_purpose",
                    "section139_2_notice_exactly_fourteen_days_is_valid",
                },
                "1.3": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect",
                    "section139_3_dissolution_requires_immediate_written_notice_to_all_recipients",
                    "section139_3_dissolution_effective_only_after_fourteen_days_and_no_set_aside",
                    "section139_3_set_aside_prevents_dissolution_taking_effect",
                    "section139_dissolution_set_aside_within_14_days",
                    "section139_dissolution_not_set_aside",
                    "section139_dissolution_set_aside_within_14_days_is_valid",
                    "section139_dissolution_not_set_aside_is_valid",
                    "section139_3_dissolution_clock_runs_from_municipal_council_receipt",
                    "section139_3_set_aside_requires_authorised_actor",
                    "section139_dissolution_without_exceptional_circumstances_is_invalid",
                },
                "2": {
                    "ProvincialInterventionContinuation.valid",
                    "section139_continues_before_28_day_deadline_is_valid",
                    "section139_intervention_must_end_after_minister_disapproval",
                    "section139_continuation_after_28_days_requires_minister_approval",
                    "section139_intervention_must_end_after_ncop_disapproval",
                    "section139_continuation_after_180_days_requires_ncop_approval",
                    "section139_council_reviews_while_intervention_continues",
                    "section139_2_notice_exactly_fourteen_days_is_valid",
                    "section139_2_notice_fifteen_days_to_ncop_is_invalid",
                },
                "2.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_assumed_responsibility_requires_written_notice_within_14_days",
                    "section139_2_notice_requires_all_three_recipients",
                    "section139_2_notice_deadline_is_fourteen_days",
                    "section139_2_notice_exactly_fourteen_days_is_valid",
                    "section139_2_notice_fifteen_days_to_ncop_is_invalid",
                },
                "2.1.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_2_notice_requires_all_three_recipients",
                    "section139_2_notice_deadline_is_fourteen_days",
                    "section139_2_notice_exactly_fourteen_days_is_valid",
                    "section139_2_notice_fifteen_days_to_ncop_is_invalid",
                },
                "2.1.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_2_notice_requires_all_three_recipients",
                    "section139_2_notice_deadline_is_fourteen_days",
                    "section139_2_notice_exactly_fourteen_days_is_valid",
                    "section139_2_notice_fifteen_days_to_ncop_is_invalid",
                },
                "2.2": {
                    "ProvincialInterventionContinuation.valid",
                    "section139_intervention_must_end_after_minister_disapproval",
                    "section139_intervention_must_end_after_ncop_disapproval",
                    "section139_continuation_after_28_days_requires_minister_approval",
                    "section139_continuation_after_180_days_requires_ncop_approval",
                },
                "2.2.1": {
                    "ProvincialInterventionContinuation.valid",
                    "section139_intervention_must_end_after_minister_disapproval",
                    "section139_continuation_after_28_days_requires_minister_approval",
                },
                "2.2.2": {
                    "ProvincialInterventionContinuation.valid",
                    "section139_intervention_must_end_after_ncop_disapproval",
                    "section139_continuation_after_180_days_requires_ncop_approval",
                    "section139_ncop_approved_at_180_days_is_valid",
                },
                "2.3": {
                    "ProvincialInterventionContinuation.valid",
                    "section139_council_reviews_while_intervention_continues",
                },
                "3": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect",
                    "section139_3_dissolution_requires_immediate_written_notice_to_all_recipients",
                    "section139_3_dissolution_effective_only_after_fourteen_days_and_no_set_aside",
                    "section139_3_set_aside_prevents_dissolution_taking_effect",
                    "section139_3_dissolution_clock_runs_from_municipal_council_receipt",
                    "section139_3_set_aside_requires_authorised_actor",
                    "section139_3_effectiveness_clock_requires_municipal_council_receipt",
                    "section139_dissolution_effective_after_thirteen_days_is_invalid",
                    "section139_dissolution_effective_after_fifteen_days_is_invalid",
                    "section139_dissolution_set_aside_by_unauthorised_actor_is_invalid",
                    "section139_3_dissolution_notice_must_be_written",
                    "section139_dissolution_notice_not_written_is_invalid",
                },
                "3.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_3_dissolution_requires_immediate_written_notice_to_all_recipients",
                    "section139_3_dissolution_notice_must_be_written",
                    "section139_dissolution_notice_not_written_is_invalid",
                },
                "3.1.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_3_dissolution_requires_immediate_written_notice_to_all_recipients",
                    "section139_3_dissolution_notice_must_be_written",
                    "section139_dissolution_notice_not_written_is_invalid",
                },
                "3.1.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_3_dissolution_requires_immediate_written_notice_to_all_recipients",
                    "section139_3_dissolution_notice_must_be_written",
                    "section139_dissolution_notice_not_written_is_invalid",
                },
                "3.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_3_dissolution_effective_only_after_fourteen_days_and_no_set_aside",
                    "section139_3_set_aside_prevents_dissolution_taking_effect",
                    "section139_dissolution_set_aside_within_14_days",
                    "section139_dissolution_not_set_aside",
                    "section139_dissolution_set_aside_within_14_days_is_valid",
                    "section139_dissolution_not_set_aside_is_valid",
                    "section139_3_dissolution_clock_runs_from_municipal_council_receipt",
                    "section139_3_set_aside_requires_authorised_actor",
                    "section139_3_effectiveness_clock_requires_municipal_council_receipt",
                    "section139_dissolution_effective_after_thirteen_days_is_invalid",
                    "section139_dissolution_effective_after_fifteen_days_is_invalid",
                    "section139_dissolution_set_aside_by_unauthorised_actor_is_invalid",
                    "section139_dissolution_set_aside_by_municipal_council_is_valid",
                    "section139_dissolution_without_exceptional_circumstances_is_invalid",
                },
                "4": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_budget_failure_requires_mandatory_intervention",
                    "section139_budget_failure_without_dissolution",
                    "section139_4_budget_intervention_without_dissolution",
                    "section139_4_budget_failure_does_not_itself_require_dissolution",
                    "section139_budget_failure_without_appropriate_steps_is_invalid",
                    "section139_4_budget_intervention_with_dissolution_is_valid",
                    "section139_4_temporary_measures_must_provide_for_continued_functioning",
                    "section139_4_temporary_measures_without_continuity_purpose_is_invalid",
                },
                "4.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_4_dissolution_requires_administrator_and_temporary_measures",
                    "section139_4_budget_intervention_with_dissolution_is_valid",
                    "section139_4_temporary_measures_must_provide_for_continued_functioning",
                    "section139_4_temporary_measures_without_continuity_purpose_is_invalid",
                },
                "4.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_4_dissolution_requires_administrator_and_temporary_measures",
                    "section139_4_budget_intervention_with_dissolution_is_valid",
                    "section139_4_temporary_measures_must_provide_for_continued_functioning",
                    "section139_4_temporary_measures_without_continuity_purpose_is_invalid",
                },
                "5": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_financial_crisis_or_admitted_inability_requires_recovery_plan",
                    "section139_recovery_plan_dissolution_requires_follow_on_measures",
                    "section139_subsection5c_cannot_replace_mandatory_dissolution",
                    "section139_recovery_implementation_preserves_extent_limit",
                    "Section139RecoveryPlanTrigger",
                    "section139_recovery_plan_trigger_preserves_both_constitutional_routes",
                    "section139_financial_crisis_without_material_breach_is_not_trigger",
                    "section139_admitted_inability_outside_constitutional_subject_is_not_trigger",
                    "section139_admitted_inability_recovery_plan_is_valid",
                    "section139_recovery_plan_must_have_constitutional_aim",
                    "section139_recovery_plan_without_constitutional_aim_is_invalid",
                },
                "5.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_financial_crisis_or_admitted_inability_requires_recovery_plan",
                    "Section139RecoveryPlanTrigger",
                    "section139_recovery_plan_trigger_preserves_both_constitutional_routes",
                    "section139_financial_crisis_without_material_breach_is_not_trigger",
                    "section139_admitted_inability_outside_constitutional_subject_is_not_trigger",
                    "section139_admitted_inability_recovery_plan_is_valid",
                    "section139_recovery_plan_must_have_constitutional_aim",
                    "section139_recovery_plan_without_constitutional_aim_is_invalid",
                },
                "5.1.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_financial_crisis_or_admitted_inability_requires_recovery_plan",
                    "Section139RecoveryPlanTrigger",
                    "section139_recovery_plan_trigger_preserves_both_constitutional_routes",
                    "section139_financial_crisis_without_material_breach_is_not_trigger",
                    "section139_admitted_inability_outside_constitutional_subject_is_not_trigger",
                    "section139_admitted_inability_recovery_plan_is_valid",
                    "section139_recovery_plan_must_have_constitutional_aim",
                    "section139_recovery_plan_without_constitutional_aim_is_invalid",
                },
                "5.1.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_financial_crisis_or_admitted_inability_requires_recovery_plan",
                    "Section139RecoveryPlanTrigger",
                    "section139_recovery_plan_trigger_preserves_both_constitutional_routes",
                    "section139_financial_crisis_without_material_breach_is_not_trigger",
                    "section139_admitted_inability_outside_constitutional_subject_is_not_trigger",
                    "section139_admitted_inability_recovery_plan_is_valid",
                    "section139_recovery_plan_must_have_constitutional_aim",
                    "section139_recovery_plan_without_constitutional_aim_is_invalid",
                },
                "5.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_recovery_plan_dissolution_requires_follow_on_measures",
                    "section139_subsection5c_cannot_replace_mandatory_dissolution",
                    "section139_recovery_implementation_preserves_extent_limit",
                    "section139_recovery_plan_dissolution_package_is_valid",
                    "section139_recovery_plan_measures_must_provide_for_continued_functioning",
                    "section139_recovery_plan_measures_without_continuity_purpose_is_invalid",
                },
                "5.2.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_recovery_plan_dissolution_requires_follow_on_measures",
                    "section139_subsection5c_cannot_replace_mandatory_dissolution",
                    "section139_recovery_plan_dissolution_package_is_valid",
                    "section139_recovery_plan_measures_must_provide_for_continued_functioning",
                    "section139_recovery_plan_measures_without_continuity_purpose_is_invalid",
                },
                "5.2.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_recovery_plan_dissolution_requires_follow_on_measures",
                    "section139_recovery_plan_dissolution_package_is_valid",
                    "section139_recovery_plan_measures_must_provide_for_continued_functioning",
                    "section139_recovery_plan_measures_without_continuity_purpose_is_invalid",
                },
                "5.3": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_recovery_implementation_preserves_extent_limit",
                    "section139_recovery_plan_implementation_assumption_is_valid",
                },
                "6": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_recovery_plan_requires_notice_within_seven_days",
                    "section139_6_financial_intervention_notice_requires_all_recipients",
                    "section139_6_notice_deadlines_are_at_most_seven_days",
                    "section139_subsection4or5_notice_exactly_seven_days_is_valid",
                    "section139_subsection4or5_notice_eight_days_to_ncop_is_invalid",
                    "Section139RecoveryPlanTrigger",
                    "section139_recovery_plan_trigger_preserves_both_constitutional_routes",
                    "section139_financial_crisis_without_material_breach_is_not_trigger",
                    "section139_admitted_inability_outside_constitutional_subject_is_not_trigger",
                    "section139_admitted_inability_recovery_plan_is_valid",
                    "section139_6_notice_must_be_written",
                    "section139_subsection4or5_notice_not_written_is_invalid",
                },
                "6.1": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_6_financial_intervention_notice_requires_all_recipients",
                    "section139_6_notice_deadlines_are_at_most_seven_days",
                    "section139_subsection4or5_notice_exactly_seven_days_is_valid",
                    "section139_subsection4or5_notice_eight_days_to_ncop_is_invalid",
                    "section139_6_notice_must_be_written",
                    "section139_subsection4or5_notice_not_written_is_invalid",
                },
                "6.2": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_6_financial_intervention_notice_requires_all_recipients",
                    "section139_6_notice_deadlines_are_at_most_seven_days",
                    "section139_subsection4or5_notice_exactly_seven_days_is_valid",
                    "section139_subsection4or5_notice_eight_days_to_ncop_is_invalid",
                    "section139_6_notice_must_be_written",
                    "section139_subsection4or5_notice_not_written_is_invalid",
                },
                "7": {
                    "ProvincialLocalGovernmentIntervention.valid",
                    "section139_7_provincial_failure_requires_national_substitution",
                    "section139_7_national_substitution_uses_subsection4or5",
                    "Section139RecoveryPlanTrigger",
                    "section139_recovery_plan_trigger_preserves_both_constitutional_routes",
                    "section139_financial_crisis_without_material_breach_is_not_trigger",
                    "section139_admitted_inability_outside_constitutional_subject_is_not_trigger",
                    "section139_admitted_inability_recovery_plan_is_valid",
                    "section139_national_substitution_after_provincial_failure_is_valid",
                },
                "8": {
                    "Section139RegulationSubject",
                    "section139_8_regulationSubjects",
                    "section139_8_has_two_regulation_subjects",
                    "NationalSection139ImplementationPower.valid",
                    "section139_8_national_legislation_may_regulate_implementation",
                    "section139_8_national_legislation_may_regulate_established_processes",
                },
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 139 clause {row['clause_path']} is missing one or more source-traced proof declarations")
        if row["section"] == "121":
            required_by_clause = {
                "1": {"ProvincialBillReconsideration.valid",
                      "section121_reservations_require_assent_or_reconsideration",
                      "section121_no_reservations_require_assent_and_signature"},
                "2": {"section121_accommodated_reservations_require_assent",
                      "section121_unaccommodated_reservations_allow_assent_or_court_referral"},
                "2.1": {"section121_accommodated_reservations_require_assent"},
                "2.2": {"section121_unaccommodated_reservations_allow_assent_or_court_referral"},
                "3": {"section121_constitutional_court_finding_requires_assent"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 121 Premier assent/reconsideration sequence proof coverage is missing")
        if row["section"] == "122":
            required = {"ProvincialActChallengeEligibility.eligible",
                        "section122_application_must_seek_invalidity_for_unconstitutionality",
                        "section122_eligibility_requires_member_applicants",
                        "section122_eligibility_requires_positive_membership_and_valid_applicant_count",
                        "section122_eligibility_requires_at_least_twenty_percent",
                        "section122_eligibility_requires_thirty_day_filing",
                        "section122_twenty_percent_on_day_30_is_eligible",
                        "section122_nineteen_percent_is_ineligible",
                        "section122_day_31_is_ineligible",
                        "ProvincialActChallengeDiscretion.valid",
                        "section122_interim_suspension_power_available_when_both_conditions_met",
                        "section122_interim_suspension_order_requires_both_conditions",
                        "section122_costs_power_available_only_after_unsuccessful_application_without_reasonable_prospect",
                        "section122_costs_order_requires_unsuccessful_application_without_reasonable_prospect"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 122 standing, support threshold, filing window or discretion proof coverage is missing")
        if row["section"] == "123":
            required = {"ProvincialActCommencement.valid",
                        "section123_assented_and_signed_bill_becomes_provincial_act",
                        "section123_provincial_act_must_be_published_promptly",
                        "section123_effective_day_is_publication_or_act_specified_date",
                        "section123_default_commencement_is_publication_day",
                        "section123_act_specified_date_controls_commencement"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 123 Act-creation, publication or commencement proof coverage is missing")
        if row["section"] == "124":
            required = {"ProvincialActSignedCopy.valid",
                        "section124_signed_copy_is_conclusive_evidence",
                        "section124_published_signed_copy_must_be_entrusted"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 124 signed-copy evidence or custody proof coverage is missing")
        if row["section"] == "125":
            required_by_clause = {
                "1": {"ProvincialExecutiveAuthority.valid", "section125_authority_is_vested_in_premier", "section125_compliant_executive_authority_is_valid"},
                "2": {"section125_authority_is_exercised_with_executive_council", "section125_executive_function_catalogue_is_closed", "section125_each_executive_function_category_is_enumerated"},
                "2.1": {"section125_implement_provincial_legislation_is_enumerated"},
                "2.2": {"ProvincialScheduleImplementation.valid", "section125_2b_exercise_requires_national_scheduled_legislation", "section125_2b_exceptions_displace_this_specific_route", "section125_2b_requires_effective_administrative_capacity", "section125_2b_valid_schedule_implementation_is_valid", "section125_2b_act_exception_countermodel_is_invalid", "section125_2b_no_capacity_countermodel_is_invalid"},
                "2.3": {"ProvincialAdministrationOfAssignedNationalLegislation.valid", "section125_2c_requires_national_legislation_outside_schedules", "section125_2c_requires_assignment_by_act_of_parliament", "section125_2c_administration_occurs_within_province", "section125_valid_assigned_national_administration_is_valid", "section125_assigned_national_administration_without_act_is_invalid", "section125_schedule_area_misclassified_as_outside_schedules_is_invalid"},
                "2.4": {"section125_develop_and_implement_policy_is_enumerated"},
                "2.5": {"section125_coordinate_administration_is_enumerated"},
                "2.6": {"section125_prepare_and_initiate_legislation_is_enumerated"},
                "2.7": {"section125_other_assigned_function_is_enumerated"},
                "3": {"ProvincialCapacityDevelopmentAssistance.valid", "section125_3_national_capacity_assistance_has_both_measure_types", "section125_3_assistance_covers_all_subsection2_functions", "section125_compliant_capacity_development_assistance_is_valid", "section125_capacity_assistance_without_legislation_is_invalid", "section125_capacity_assistance_without_other_measures_is_invalid"},
                "4": {"ProvincialExecutiveCapacity.valid", "section125_capacity_dispute_must_be_referred_and_resolved_within_thirty_days", "section125_capacity_dispute_resolved_on_day_30_is_valid", "section125_capacity_dispute_resolved_on_day_31_is_invalid", "section125_capacity_dispute_not_referred_to_ncop_is_invalid"},
                "5": {"section125_provincial_legislation_implementation_is_exclusive", "section125_exclusive_implementation_remains_subject_to_section100"},
                "6": {"section125_executive_must_follow_national_constitution", "section125_executive_must_follow_provincial_constitution_if_present"},
                "6.1": {"section125_executive_must_follow_national_constitution"},
                "6.2": {"section125_executive_must_follow_provincial_constitution_if_present"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 125 clause-specific executive-authority proof coverage is missing")
        if row["section"] == "126":
            required_by_clause = {
                "1": {"ProvincialFunctionAssignment.valid", "section126_assignment_must_be_made_by_executive_council_member", "section126_assignment_recipient_must_be_municipal_council", "section126_assignment_requires_enabling_act", "section126_assignment_requires_municipal_agreement", "section126_assignment_must_be_consistent_with_enabling_act", "section126_assignment_takes_effect_on_premier_proclamation", "section126_valid_municipal_assignment_is_valid", "section126_assignment_by_non_mec_is_invalid", "section126_assignment_to_non_municipal_recipient_is_invalid", "section126_assignment_without_agreement_is_invalid", "section126_assignment_without_premier_proclamation_is_invalid", "section126_assignment_without_enabling_act_is_invalid", "section126_assignment_inconsistent_with_enabling_act_is_invalid"},
                "1.1": {"section126_assignment_requires_municipal_agreement", "section126_valid_municipal_assignment_is_valid", "section126_assignment_without_agreement_is_invalid"},
                "1.2": {"section126_assignment_must_be_consistent_with_enabling_act", "section126_valid_municipal_assignment_is_valid", "section126_assignment_inconsistent_with_enabling_act_is_invalid"},
                "1.3": {"section126_assignment_takes_effect_on_premier_proclamation", "section126_valid_municipal_assignment_is_valid", "section126_assignment_without_premier_proclamation_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 126 clause-specific municipal assignment proof coverage is missing")
        if row["section"] == "116":
            required_by_clause = {
                "1": {"section116_internal_arrangements_and_rules_remain_subject_to_constitution",
                      "section116_legislature_may_control_internal_arrangements_and_rules"},
                "1.1": {"section116_legislature_may_control_internal_arrangements_and_rules"},
                "1.2": {"section116_rules_must_give_due_regard_to_democracy_accountability_and_openness"},
                "2": {"section116_rules_must_provide_for_all_committee_attributes",
                      "section116_minority_parties_must_be_enabled_to_participate",
                      "section116_each_represented_party_must_receive_proportional_support",
                      "section116_largest_opposition_party_leader_is_recognised"},
                "2.1": {"section116_rules_must_provide_for_all_committee_attributes"},
                "2.2": {"section116_minority_parties_must_be_enabled_to_participate"},
                "2.3": {"section116_each_represented_party_must_receive_proportional_support"},
                "2.4": {"section116_largest_opposition_party_leader_is_recognised"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 116 procedural-autonomy or mandatory-rules proof coverage is missing")
        if row["section"] == "117":
            required_by_clause = {
                "1": {"section117_immunity_applies_to_members_and_permanent_delegates",
                      "section117_members_and_permanent_delegates_have_protected_speech",
                      "section117_immunity_covers_enumerated_liabilities_and_material"},
                "1.1": {"section117_members_and_permanent_delegates_have_protected_speech"},
                "1.2": {"section117_immunity_covers_enumerated_liabilities_and_material"},
                "1.2.1": {"section117_immunity_covers_enumerated_liabilities_and_material"},
                "1.2.2": {"section117_immunity_covers_enumerated_liabilities_and_material"},
                "2": {"section117_other_privileges_may_be_prescribed_by_national_law"},
                "3": {"section117_member_remuneration_is_direct_charge_on_provincial_revenue"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 117 privilege, immunity or remuneration proof coverage is missing")
        if row["section"] == "118":
            required_by_clause = {
                "1": {"section118_legislature_must_facilitate_public_involvement",
                      "section118_legislative_business_and_sittings_must_be_open_to_public"},
                "1.1": {"section118_legislature_must_facilitate_public_involvement",
                        "doctors_for_life_provincial_legislature_requires_meaningful_opportunity"},
                "1.2": {"section118_legislative_business_and_sittings_must_be_open_to_public",
                        "section118_reasonable_access_and_security_measures_are_permitted"},
                "1.2.1": {"section118_reasonable_access_and_security_measures_are_permitted"},
                "1.2.2": {"section118_reasonable_access_and_security_measures_are_permitted"},
                "2": {"section118_committee_public_exclusion_requires_justification"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 118 public-involvement, openness or exclusion proof coverage is missing")
        if row["section"] == "113":
            required = {"PermanentDelegateParticipation.valid",
                        "section113_permanent_delegates_may_attend_and_speak_but_not_vote",
                        "section113_legislature_may_require_delegate_attendance"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 113 forum-specific participation proof coverage is missing")
        if row["section"] == "114":
            required_by_clause = {
                "1": {"section114_legislature_may_consider_pass_amend_or_reject_bills",
                      "section114_legislature_may_initiate_or_prepare_non_money_legislation"},
                "1.1": {"section114_legislature_may_consider_pass_amend_or_reject_bills"},
                "1.2": {"section114_legislature_may_initiate_or_prepare_non_money_legislation"},
                "2": {"section114_must_provide_executive_accountability_mechanisms",
                      "section114_oversight_covers_executive_authority_and_implementation",
                      "section114_oversight_covers_provincial_organs_of_state"},
                "2.1": {"section114_must_provide_executive_accountability_mechanisms"},
                "2.2": {"section114_oversight_covers_executive_authority_and_implementation",
                        "section114_oversight_covers_provincial_organs_of_state"},
                "2.2.1": {"section114_oversight_covers_executive_authority_and_implementation"},
                "2.2.2": {"section114_oversight_covers_provincial_organs_of_state"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 114 legislative-power or oversight proof coverage is missing")
        if row["section"] == "115":
            required_by_clause = {
                "1": {"section115_legislature_and_committees_may_summon_for_evidence_or_documents",
                      "section115_may_require_reports_from_persons_or_provincial_institutions",
                      "section115_actual_compulsion_requires_provincial_authority_and_permitted_target",
                      "section115_may_compel_compliance_under_limited_authority",
                      "section115_may_receive_interested_persons_submissions"},
                "1.1": {"section115_legislature_and_committees_may_summon_for_evidence_or_documents"},
                "1.2": {"section115_may_require_reports_from_persons_or_provincial_institutions"},
                "1.3": {"section115_actual_compulsion_requires_provincial_authority_and_permitted_target",
                        "section115_may_compel_compliance_under_limited_authority"},
                "1.4": {"section115_may_receive_interested_persons_submissions"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 115 summons, reports, compulsion or public-input proof coverage is missing")
        if row["section"] == "111":
            required_by_clause = {
                "1": {"section111_speaker_and_deputy_must_be_elected_when_required"},
                "2": {"section111_presiding_authority_and_schedule3_procedure",
                      "Schedule3ElectionProcess.valid",
                      "schedule3_process_forum_and_meeting_binding",
                      "schedule3_process_nomination_chain"},
                "3": {"section111_presiding_authority_and_schedule3_procedure",
                      "Schedule3ElectionProcess.valid",
                      "schedule3_process_candidate_eligibility",
                      "schedule3_process_single_candidate_branch",
                      "schedule3_process_contested_candidate_branch",
                      "schedule3_process_candidate_branches_exclusive"},
                "4": {"section111_removal_resolution_requires_valid_full_membership_quorum",
                      "section111_exact_half_removal_quorum",
                      "section111_exact_half_is_not_a_valid_removal_quorum"},
                "5": {"section111_other_presiding_officers_may_be_elected_under_rules"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 111 election, Schedule 3 or removal-quorum proof coverage is missing")
        if row["section"] == "112":
            required_by_clause = {
                "1": {"ProvincialLegislatureDecision.valid",
                      "section112_questions_decided_by_majority_of_votes_cast",
                      "section112_counts_are_bounded_by_full_membership_and_attendance"},
                "1.1": {"section112_bill_quorum_requires_strict_majority",
                        "section112_bill_quorum_rejects_exactly_half"},
                "1.2": {"section112_other_question_quorum_requires_one_third",
                        "section112_one_third_boundary_is_valid",
                        "section112_below_one_third_is_invalid"},
                "1.3": {"section112_questions_decided_by_majority_of_votes_cast"},
                "2": {"section112_presiding_member_has_no_ordinary_deliberative_vote"},
                "2.1": {"section112_equal_votes_require_presiding_deciding_vote",
                        "section112_deciding_vote_must_choose_one_side",
                        "section112_deciding_vote_is_only_used_on_equal_votes"},
                "2.2": {"section112_two_thirds_question_permits_deliberative_vote",
                        "section112_deliberative_vote_is_limited_to_two_thirds_question"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 112 quorum, voting or presiding-member proof coverage is missing")
        if row["section"] == "110":
            required_by_clause = {
                "1": {"ProvincialLegislatureSittings.valid",
                      "section110_first_sitting_within_14_days_under_designated_judge",
                      "section110_first_sitting_on_day_14_is_valid",
                      "section110_first_sitting_on_day_15_is_invalid",
                      "section110_legislature_controls_other_sittings_and_recess_periods"},
                "2": {"section110_premier_may_summon_extraordinary_sitting_at_any_time"},
                "3": {"section110_legislature_may_determine_ordinary_sitting_place"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 110 sitting powers or 14-day boundary proof coverage is missing")
        if row["section"] == "109":
            required = {"ProvincialLegislatureDissolution.valid",
                        "section109_premier_must_dissolve_after_majority_and_three_years",
                        "section109_premier_must_dissolve_when_all_conditions_are_met",
                        "section109_acting_premier_must_dissolve_after_vacancy_and_30_day_failure",
                        "section109_acting_premier_must_dissolve_when_30_day_period_expires",
                        "section109_exact_half_vote_does_not_trigger_dissolution",
                        "section109_day_29_does_not_trigger_acting_premier_dissolution",
                        "section109_day_30_failure_triggers_acting_premier_dissolution"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 109 dissolution thresholds or boundary proof coverage is missing")
        if row["section"] == "106":
            required_by_clause = {
                "1": {"section106_eligibility_requires_national_assembly_voter_qualification",
                      "section106_ordinary_eligible_witness_is_eligible",
                      "section106_paid_state_service_requires_an_express_exception",
                      "section106_incompatible_legislative_memberships_are_excluded",
                      "section106_unrehabilitated_insolvency_is_disqualifying",
                      "section106_court_declaration_is_disqualifying",
                      "section106_criminal_disqualification_preserves_appeal_and_five_year_rule"},
                "1.1": {"section106_paid_state_service_without_exception_is_invalid",
                        "section106_premier_paid_state_service_exception_is_eligible",
                        "section106_compatible_office_bearer_exception_is_eligible"},
                "1.1.1": {"section106_premier_paid_state_service_exception_is_eligible"},
                "1.1.2": {"section106_compatible_office_bearer_exception_is_eligible"},
                "1.2": {"section106_national_assembly_membership_is_incompatible",
                        "section106_permanent_ncop_delegation_is_incompatible",
                        "section106_municipal_council_membership_is_incompatible"},
                "1.3": {"section106_unrehabilitated_insolvency_is_disqualifying",
                        "section106_unrehabilitated_insolvent_cannot_use_candidate_exception"},
                "1.4": {"section106_court_declaration_is_disqualifying",
                        "section106_unsound_mind_precludes_candidate_exception"},
                "1.5": {"Section106CriminalRecord", "Section106CriminalRecord.disqualified",
                        "section106_thirteen_month_sentence_is_within_disqualification",
                        "section106_twelve_month_sentence_is_not_more_than_twelve",
                        "section106_pending_appeal_precludes_sentence_disqualification",
                        "section106_fine_option_precludes_sentence_disqualification",
                        "section106_five_year_boundary_ends_disqualification",
                        "ProvincialLegislatureMembership.criminalRecord",
                        "section106_numeric_criminal_model_refines_integrated_eligibility"},
                "2": {"section106_candidate_exception_remains_subject_to_national_conditions",
                      "section106_paid_state_service_candidate_exception_is_permitted",
                      "section106_unrehabilitated_insolvent_cannot_use_candidate_exception",
                      "section106_unsound_mind_precludes_candidate_exception",
                      "section106_criminally_disqualified_cannot_stand_as_candidate"},
                "3": {"section106_enumerated_membership_loss_grounds_are_sufficient",
                      "section106_membership_loss_requires_listed_ground",
                      "section106_membership_loss_without_ground_is_invalid"},
                "3.1": {"section106_ceasing_eligibility_is_loss_ground"},
                "3.2": {"section106_absence_with_prescribed_rule_is_loss_ground",
                        "section106_absence_loss_requires_legislative_rule"},
                "3.3": {"section106_leaving_nominating_party_is_loss_ground"},
                "4": {"section106_vacancy_must_be_filled_under_national_legislation",
                      "section106_vacancy_without_national_legislation_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 106 clause {row['clause_path']} is missing its eligibility, candidacy, membership-loss or vacancy proof coverage")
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
    print("Validated all 288 Chapter 6 clauses: 288 modelled (Sections 103–150), 0 partial; historical-source-only.")


if __name__ == "__main__":
    main()
