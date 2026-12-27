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
        expected_class = "MODELLED" if row["section"] in ("83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102") else "PARTIAL"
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
                "section86_candidate_source_category_is_required",
                "section86_vacancy_time_and_date_are_chief_justice_determined",
                "section86_vacancy_election_within_deadline_is_valid",
                "section86_first_sitting_election_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 86 must preserve both presidential Schedule 3 election branches and all timing/eligibility boundaries")
        elif row["section"] == "87":
            required = {
                "PresidentialAssumptionOfOffice", "PresidentialAssumptionOfOffice.valid",
                "Schedule2PresidentOath", "Schedule2PresidentOath.valid",
                "section87_assumption_within_five_days",
                "section87_assumption_requires_prescribed_presidential_oath",
                "section87_elected_president_ceases_assembly_membership",
                "section87_schedule2_oath_precedes_assumption",
                "section87_schedule2_oath_has_authorised_administrator",
                "schedule2_oath_mode_requires_so_help_me_god",
                "section87_valid_presidential_oath_is_valid",
                "section87_valid_affirmation_assumption_is_valid",
                "section87_late_assumption_is_invalid",
                "section87_assumption_without_ceasing_assembly_membership_is_invalid",
                "section87_assumption_before_oath_is_invalid",
                "section87_assumption_with_unauthorised_oath_administrator_is_invalid",
                "section87_wrong_officeholder_oath_is_invalid",
                "section87_incomplete_oath_commitment_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 87 must preserve the five-day assumption, cessation, Schedule 2 oath and solemn-affirmation alternatives")
        elif row["section"] == "88":
            required = {
                "PresidentialTermLimit", "PresidentialTermLimit.valid",
                "PresidentialTermLifecycle", "PresidentialTermLifecycle.valid",
                "section88_term_begins_on_assumption_of_office",
                "section88_term_ends_on_vacancy_or_successor_assumption",
                "section88_counted_presidential_terms_at_most_two",
                "section88_vacancy_period_excluded_from_term",
                "section88_two_counted_terms_is_valid",
                "section88_three_counted_terms_is_invalid",
                "section88_vacancy_period_not_counted_is_valid",
                "section88_vacancy_period_counted_is_invalid",
                "section88_counted_partial_vacancy_requires_vacancy_election",
                "section88_partial_period_without_vacancy_election_is_invalid",
                "section88_term_ends_without_termination_event_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 88 must preserve term commencement/end, two-term limit and vacancy-period exclusion")
        elif row["section"] == "89":
            required = {
                "PresidentialRemovalGround", "PresidentialRemoval",
                "PresidentialRemoval.valid", "PresidentialRemovalConsequences",
                "PresidentialRemovalConsequences.valid",
                "section89_removal_ground_is_one_of_three",
                "section89_removal_requires_resolution_ground_and_two_thirds",
                "section89_removal_consequences_apply_only_to_grounds_a_and_b",
                "section89_inability_removal_without_subsection_two_disqualification_is_valid",
                "section89_serious_misconduct_removal_with_consequences_is_valid",
                "section89_removal_below_two_thirds_is_invalid",
                "section89_removal_without_resolution_is_invalid",
                "section89_removal_without_established_ground_is_invalid",
                "section89_conditions_met_but_removal_not_exercised_is_valid",
                "section89_serious_violation_removal_retains_benefits_is_invalid",
                "section89_serious_misconduct_removal_serves_publicly_is_invalid",
                "section89_votes_exceed_assembly_members_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 89 must preserve the exhaustive grounds, two-thirds threshold, optional removal and ground-specific consequences")
        elif row["section"] == "90":
            required = {
                "ActingPresidentSource", "actingPresidentOrder",
                "ActingPresidentSuccession", "ActingPresidentSuccession.valid",
                "ActingPresidentAuthority", "ActingPresidentAuthority.valid",
                "section90_succession_order_has_four_sources",
                "section90_acting_president_requires_constitutional_trigger",
                "section90_acting_authority_includes_presidential_powers",
                "section90_acting_authority_requires_prior_oath_or_same_period_oath",
                "section90_four_previously_sworn_acting_president_does_not_repeat_oath",
                "section90_deputy_president_has_first_priority",
                "section90_presidentially_designated_minister_requires_deputy_unavailable",
                "section90_cabinet_designated_minister_requires_higher_sources_unavailable",
                "section90_speaker_authority_ends_on_assembly_designation",
                "section90_prior_oath_waiver_expires_after_next_president_assumes",
                "section90_deputy_president_succession_witness_is_valid",
                "section90_president_designated_minister_succession_witness_is_valid",
                "section90_cabinet_designated_minister_succession_witness_is_valid",
                "section90_speaker_succession_witness_is_valid",
                "section90_no_trigger_countermodel_is_invalid",
                "section90_prior_affirmation_same_inter_election_period_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 90 must preserve all four succession tiers, activation triggers, Speaker endpoint and oath-reuse rules")
        elif row["section"] == "91":
            required = {
                "CabinetComposition", "CabinetComposition.valid",
                "Section91Cabinet", "Section91Cabinet.valid",
                "section91_cabinet_membership_is_explicit",
                "section91_presidential_appointment_and_assignment_are_distinct",
                "section91_deputy_president_eligibility_is_separate",
                "section91_unbounded_assembly_minister_witness",
                "section91_any_assembly_minister_count_is_permitted",
                "section91_two_outside_ministers_witness",
                "section91_two_outside_ministers_is_valid",
                "section91_three_outside_ministers_countermodel",
                "section91_three_outside_ministers_is_invalid",
                "section91_minister_count_is_partitioned",
                "section91_presidential_dismissal_authority_is_explicit",
                "section91_leader_of_government_business_is_cabinet_member",
                "section91_deputy_president_must_assist",
                "section91_outside_minister_ceiling",
                "section91_at_most_two_ministers_from_outside_assembly",
                "section91_three_ministers_two_inside_one_outside_is_valid",
                "section91_unreconciled_minister_count_is_invalid",
                "section91_zero_ministers_is_valid",
                "section91_ministers_must_be_cabinet_members",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 91 must preserve Cabinet membership, presidential authority, eligibility, selection limits and assistance")
        elif row["section"] == "92":
            required = {
                "CabinetAccountability", "CabinetAccountability.compliant",
                "section92_all_obligations_follow_from_compliance",
                "section92_deputy_president_responsible_for_presidential_assignments",
                "section92_ministers_responsible_for_presidential_assignments",
                "section92_cabinet_collectively_accountable_to_parliament",
                "section92_cabinet_individually_accountable_to_parliament",
                "section92_cabinet_must_act_in_accordance_with_constitution",
                "section92_cabinet_must_report_to_parliament",
                "section92_cabinet_reports_must_be_full",
                "section92_cabinet_reports_must_be_regular",
                "section92_cabinet_reports_must_cover_matters_under_control",
                "section92_individual_without_collective_accountability_is_invalid",
                "section92_collective_without_individual_accountability_is_invalid",
                "section92_ministers_ignore_assigned_functions_is_invalid",
                "section92_deputy_president_ignores_assigned_functions_is_invalid",
                "section92_unconstitutional_cabinet_conduct_is_invalid",
                "section92_incomplete_reports_is_invalid",
                "section92_irregular_reports_is_invalid",
                "section92_reports_outside_parliamentary_control_is_invalid",
                "section92_no_assignments_no_assignment_responsibility_duty_is_compliant",
                "section92_fully_compliant_cabinet_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 92 must preserve conditional assignment responsibility, both accountability forms, constitutional conduct and full/regular reporting")
        elif row["section"] == "93":
            required = {
                "DeputyMinisterAppointments", "DeputyMinisterAppointments.valid",
                "section93_all_constraints_follow_from_validity",
                "section93_president_has_deputy_minister_appointment_power",
                "section93_president_may_dismiss_deputy_ministers",
                "section93_deputy_ministers_assist_cabinet_members",
                "section93_outside_deputy_ministers_are_accountable",
                "section93_deputy_minister_count_is_partitioned_by_assembly_status",
                "section93_at_most_two_deputy_ministers_from_outside",
                "section93_unbounded_assembly_deputy_minister_witness",
                "section93_any_assembly_deputy_minister_count_is_permitted",
                "section93_two_outside_deputy_ministers_is_valid",
                "section93_no_deputy_ministers_is_valid",
                "section93_mixed_deputy_minister_appointments_is_valid",
                "section93_unreconciled_deputy_minister_count_is_invalid",
                "section93_three_outside_deputy_ministers_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 93 must preserve appointment, purpose, dismissal, count limits and conditional accountability")
        elif row["section"] == "94":
            required = {
                "ExecutiveContinuityAfterElection",
                "ExecutiveContinuityAfterElection.valid",
                "section94_executive_continues_until_new_president_assumes",
                "section94_all_outgoing_executive_remains_competent",
                "section94_all_outgoing_executive_remains_competent_is_valid",
                "section94_new_president_assumes_and_continuation_ends",
                "section94_continuation_duty_ends_on_new_president_assumption",
                "section94_no_assembly_election_does_not_trigger_continuation",
                "section94_outgoing_deputy_ministers_cease_early_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 94 must preserve all four officeholder classes and the assumption-of-office endpoint")
        elif row["section"] == "95":
            required = {
                "ExecutiveMemberOath", "ExecutiveMemberOath.valid",
                "section95_oath_required_before_executive_functions",
                "section95_oath_must_match_office_specific_schedule2_event",
                "section95_valid_minister_schedule2_oath_event_is_valid",
                "section95_minister_oath_taken_before_functions_is_valid",
                "section95_minister_begins_without_prior_oath_is_invalid",
                "section95_valid_deputy_president_schedule2_affirmation_event_is_valid",
                "section95_deputy_president_affirmation_before_functions_is_valid",
                "Schedule2OathEvent.valid",
                "Schedule2OathCommitment.matchesOffice",
                "ExecutiveOfficeOathCommitment.compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 95 must preserve office-specific Schedule 2 commitments and the prior-oath/affirmation condition")
        elif row["section"] == "96":
            required = {
                "ExecutiveEthics", "ExecutiveEthics.compliant",
                "ExecutiveEthicsSubject", "ExecutiveEthicsAssessment",
                "ExecutiveEthicsAssessment.compliant",
                "section96_all_subject_categories_are_in_scope",
                "section96_fully_compliant_ethics_assessment_is_compliant",
                "section96_ethics_code_required",
                "section96_paid_work_prohibited",
                "section96_inconsistent_conduct_prohibited",
                "section96_conflict_risk_exposure_prohibited",
                "section96_position_and_information_may_not_enrich_member",
                "section96_position_and_information_may_not_improperly_benefit_another",
                "section96_conflict_risk_without_actual_inconsistency_is_invalid",
                "section96_information_used_to_benefit_another_is_invalid",
                "section96_unprescribed_ethics_code_is_invalid",
                "section96_position_used_to_enrich_self_is_invalid",
                "section96_information_used_to_enrich_self_is_invalid",
                "section96_position_used_to_benefit_another_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 96 must preserve the ethics-code duty, subject scope and every independent prohibition")
        elif row["section"] == "97":
            required = {
                "InterMemberFunctionTransfer", "InterMemberFunctionTransfer.valid",
                "section97_transfer_requires_presidential_proclamation",
                "section97_transfer_must_match_one_of_two_constitutional_routes",
                "section97_valid_administration_transfer_is_valid",
                "section97_valid_statutory_power_transfer_is_valid",
                "section97_unentrusted_administration_transfer_is_invalid",
                "section97_unentrusted_statutory_power_transfer_is_invalid",
                "PresidentialFunctionTransferAuthority",
                "PresidentialFunctionTransferAuthority.valid",
                "section97_exercised_transfer_must_be_valid",
                "section97_no_transfer_is_permitted_is_valid",
                "section97_transfer_without_proclamation_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 97 must preserve both transfer routes, proclamation/source limits and permissive non-exercise")
        elif row["section"] == "98":
            required = {
                "TemporaryExecutiveAssignment", "TemporaryExecutiveAssignment.valid",
                "section98_temporary_assignment_requires_source_absence_or_inability",
                "section98_temporary_assignment_recipient_must_be_cabinet_member",
                "section98_source_and_recipient_are_distinct",
                "section98_valid_assignment_due_to_absence_is_valid",
                "section98_valid_assignment_due_to_inability_is_valid",
                "section98_assignment_to_non_cabinet_member_is_invalid",
                "section98_assignment_without_absence_or_inability_is_invalid",
                "section98_assignment_to_same_member_is_invalid",
                "PresidentialTemporaryAssignmentAuthority",
                "PresidentialTemporaryAssignmentAuthority.valid",
                "section98_no_temporary_assignment_is_permitted_is_valid",
                "section98_exercised_assignment_must_be_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 98 must preserve source/recipient identity, absence/inability triggers and permissive non-exercise")
        elif row["section"] == "101":
            required = {
                "PresidentialDecisionForm", "PresidentialDecisionForm.compliant",
                "section101_statutory_decision_must_be_written",
                "section101_decision_with_legal_consequences_must_be_written",
                "section101_writing_trigger_is_disjunction",
                "section101_assigned_function_decision_requires_countersignature",
                "section101_countersignature_is_limited_to_written_assigned_decisions",
                "section101_existing_subordinate_instrument_must_be_accessible",
                "section101_existing_instrument_must_be_tabled_when_legislation_requires",
                "section101_existing_instrument_must_be_approved_when_legislation_requires",
                "section101_no_subordinate_instrument_is_compliant",
                "section101_inaccessible_existing_subordinate_instrument_is_invalid",
                "section101_compliant_presidential_decision_is_compliant",
                "section101_unwritten_statutory_decision_is_invalid",
                "section101_unwritten_legal_consequence_decision_is_invalid",
                "section101_assigned_function_without_countersignature_is_invalid",
                "section101_instrument_not_tabled_when_required_is_invalid",
                "section101_instrument_not_approved_when_required_is_invalid",
                "section101_no_optional_tabulation_or_approval_rules_is_compliant",
                "section101_decision_without_either_writing_trigger_is_compliant",
                "section101_unassigned_function_decision_without_countersignature_is_compliant",
                "section101_unwritten_assigned_function_decision_without_countersignature_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 101 must preserve disjunctive writing triggers, written-decision countersignature, accessibility and conditional legislative controls")
        elif row["section"] == "100":
            required = {
                "NationalProvincialIntervention", "NationalProvincialIntervention.groundSatisfied",
                "NationalProvincialIntervention.procedurallyValid", "NationalInterventionGround",
                "NationalInterventionAuthority", "NationalInterventionAuthority.valid",
                "section100_intervention_requires_provincial_executive_failure",
                "section100_failed_obligation_must_arise_under_constitution_or_legislation",
                "section100_intervention_requires_appropriate_steps",
                "section100_assumption_requires_ground_and_necessity",
                "section100_each_enumerated_intervention_ground_has_a_valid_witness",
                "section100_unsatisfied_selected_ground_is_invalid",
                "section100_assumption_beyond_necessary_extent_is_invalid",
                "section100_essential_national_standards_only_is_valid",
                "section100_minimum_service_standards_only_is_valid",
                "section100_issued_directive_requires_description",
                "section100_directive_omits_failure_extent_is_invalid",
                "section100_directive_omits_required_steps_is_invalid",
                "section100_no_directive_issued_is_valid",
                "section100_exercised_intervention_must_be_valid",
                "section100_no_intervention_is_permitted_is_valid",
                "section100_assumed_responsibility_requires_written_notice_within_14_days",
                "section100_notice_on_day_fourteen_is_valid",
                "section100_notice_on_day_fifteen_is_invalid",
                "section100_intervention_must_end_after_ncop_disapproval",
                "section100_intervention_continuing_after_prior_disapproval_is_invalid",
                "section100_unapproved_intervention_continuing_after_180_days_is_invalid",
                "section100_continuing_on_day_179_without_approval_is_valid",
                "section100_continuing_on_day_180_without_approval_is_invalid",
                "section100_continuing_intervention_requires_regular_review",
                "section100_continuing_without_regular_review_is_invalid",
                "Section100RecommendationAuthority", "Section100RecommendationAuthority.valid",
                "section100_recommendation_power_exists",
                "section100_recommendations_are_exercised_during_continuing_intervention",
                "section100_recommendations_require_constitutional_authority",
                "section100_recommendation_power_is_not_a_duty_to_recommend",
                "section100_recommendation_without_authority_is_invalid",
                "section100_no_recommendation_power_without_continuing_intervention",
                "section100_recommendation_power_without_continuing_intervention_is_invalid",
                "Section100ProcessRegulationAuthority", "Section100ProcessRegulationAuthority.valid",
                "section100_national_legislation_has_process_regulation_power",
                "section100_process_regulation_is_permissive_not_mandatory",
                "section100_valid_process_regulation_is_valid",
                "section100_regulation_outside_constitutional_process_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 100 must preserve intervention triggers, four grounds, directive/necessity limits, NCOP timing/review, recommendation modality and permissive regulation")
        elif row["section"] == "99":
            required = {
                "InterSphereAssignmentRecipient",
                "InterSphereFunctionAssignment",
                "InterSphereFunctionAssignment.valid",
                "section99_assignment_requires_all_constitutional_conditions",
                "section99_valid_provincial_assignment_is_valid",
                "section99_valid_municipal_assignment_is_valid",
                "section99_assignment_without_agreement_is_invalid",
                "section99_assignment_without_act_basis_is_invalid",
                "section99_assignment_inconsistent_with_act_is_invalid",
                "section99_assignment_without_proclamation_is_invalid",
                "PresidentialInterSphereAssignmentAuthority",
                "PresidentialInterSphereAssignmentAuthority.valid",
                "section99_no_inter_sphere_assignment_is_permitted_is_valid",
                "section99_exercised_assignment_must_be_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 99 must preserve recipient classes, Act basis, agreement, statutory consistency, proclamation and permissive non-exercise")
        elif row["section"] == "102":
            required = {
                "NationalExecutiveNoConfidence", "NationalExecutiveNoConfidence.valid",
                "section102_no_confidence_requires_bounded_absolute_majority",
                "section102_cabinet_no_confidence_requires_reconstitution",
                "section102_presidential_no_confidence_requires_resignation",
                "section102_valid_cabinet_only_no_confidence_is_valid",
                "section102_valid_presidential_no_confidence_is_valid",
                "section102_exactly_half_votes_is_invalid",
                "section102_cabinet_motion_without_reconstitution_is_invalid",
                "section102_presidential_motion_without_deputy_minister_resignation_is_invalid",
                "section102_presidential_motion_without_president_resignation_is_invalid",
                "section102_presidential_motion_without_other_cabinet_resignation_is_invalid",
                "section102_motion_targets_both_categories_is_invalid",
                "section102_votes_exceed_assembly_members_is_invalid",
                "section102_motion_without_valid_target_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 102 must preserve the strict full-Assembly majority, separate motion targets and all reconstitution/resignation consequences")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 5 clause set")
    counts = Counter(row["coverage_class"] for row in audit)
    if counts != Counter({"MODELLED": 97, "PARTIAL": 0}):
        fail(f"unexpected Chapter 5 classification baseline: {counts}")
    print("Validated all 97 Chapter 5 clauses: 97 modelled (Sections 83–102); historical-source-only.")


if __name__ == "__main__":
    main()
