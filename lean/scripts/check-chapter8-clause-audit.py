#!/usr/bin/env python3
"""Validate the 124-record Chapter 8 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER8_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "08.md"
LEAN = ROOT / "SouthAfricaConstitution" / "Judiciary.lean"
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
    raise SystemExit(f"Chapter 8 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(165, 181))
    ]
    if len(indexed) != 124 or len(audit) != 124:
        fail(f"expected 124 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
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
            fail(f"line {line}: source range outside en/08.md")
        if row["source_file"] != "en/08.md":
            fail(f"line {line}: unexpected source file")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if row["section"] == "165":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 165 must carry its clause-specific formalisation")
            required_by_clause = {
                "1": {"JudicialAuthority.compliant",
                      "section165_judicial_authority_vested_in_courts",
                      "section165_compliant_judicial_authority_is_valid",
                      "section165_judicial_authority_not_vested_in_courts_is_invalid"},
                "2": {"section165_judicial_independence_and_impartiality",
                      "section165_compliant_judicial_authority_is_valid",
                      "section165_courts_not_independent_is_invalid",
                      "section165_courts_not_subject_only_to_law_is_invalid",
                      "section165_courts_apply_law_with_favour_is_invalid"},
                "3": {"section165_prohibits_interference_with_courts",
                      "section165_compliant_judicial_authority_is_valid",
                      "section165_person_interference_is_invalid",
                      "section165_state_organ_interference_is_invalid"},
                "4": {"section165_state_must_assist_and_protect_courts",
                      "section165_4_accessibility_is_a_distinct_required_end",
                      "section165_compliant_judicial_authority_is_valid",
                      "section165_state_omits_legislative_support_is_invalid",
                      "section165_state_omits_other_support_is_invalid",
                      "section165_state_measures_omit_independence_is_invalid",
                      "section165_state_measures_omit_impartiality_is_invalid",
                      "section165_state_measures_omit_dignity_is_invalid",
                      "section165_4_missing_accessibility_countermodel",
                      "section165_state_measures_omit_effectiveness_is_invalid"},
                "5": {"section165_court_orders_are_binding",
                      "section165_compliant_judicial_authority_is_valid",
                      "section165_court_order_not_binding_on_persons_is_invalid",
                      "section165_court_order_not_binding_on_state_organs_is_invalid"},
                "6": {"section165_chief_justice_heads_judiciary",
                      "section165_compliant_judicial_authority_is_valid",
                      "section165_chief_justice_not_head_is_invalid",
                      "section165_chief_justice_not_monitoring_norms_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 165 clause {row['clause_path']} is missing its positive/negative proof coverage")
        elif row["section"] == "166":
            if row["coverage_class"] != "MODELLED":
                fail("Section 166 must carry its clause-specific court-category formalisation")
            required_by_clause = {
                "1": {"Court", "constitutionallyRecognisedCourtTypes", "section166_has_five_court_classes", "section166_court_category_list_is_exact", "section166_constitutional_court_is_enumerated", "section166_supreme_court_of_appeal_is_enumerated", "section166_high_court_of_south_africa_is_enumerated", "section166_magistrates_courts_are_enumerated", "section166_other_statutory_or_recognised_courts_are_enumerated", "Section166HighCourtOfAppeal.withinConstitutionalCategory", "section166_high_court_of_appeal_requires_act_and_qualifying_appeals", "Section166OtherCourt.withinConstitutionalCategory", "section166_other_court_requires_act_establishment_or_recognition", "section166_other_court_without_act_basis_is_invalid"},
                "1.1": {"Court.constitutionalCourt", "section166_constitutional_court_is_enumerated"},
                "1.2": {"Court.supremeCourtOfAppeal", "section166_supreme_court_of_appeal_is_enumerated"},
                "1.3": {"Court.highCourtOfSouthAfrica", "section166_high_court_of_south_africa_is_enumerated", "Section166HighCourtOfAppeal.withinConstitutionalCategory", "section166_valid_high_court_of_appeal_satisfies_category", "section166_high_court_of_appeal_requires_act_and_qualifying_appeals", "section166_high_court_of_appeal_without_qualifying_source_is_invalid", "section166_high_court_of_appeal_without_act_is_invalid"},
                "1.4": {"Court.magistratesCourt", "section166_magistrates_courts_are_enumerated"},
                "1.5": {"Court.otherStatutoryOrRecognisedCourt", "section166_other_statutory_or_recognised_courts_are_enumerated", "Section166OtherCourt.withinConstitutionalCategory", "section166_other_court_requires_act_establishment_or_recognition", "section166_other_court_establishment_route_is_sufficient", "section166_other_court_recognition_route_is_sufficient", "section166_other_court_without_act_basis_is_invalid", "section166_similar_status_other_court_is_permitted", "section166_similar_to_high_court_is_included", "section166_similar_to_magistrates_court_is_included", "section166_other_court_similarity_is_not_a_universal_condition"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail("Section 166 clause is missing category, statutory-route or countermodel proof coverage")
        elif row["section"] == "167":
            if row["coverage_class"] != "MODELLED":
                fail("Section 167 must carry clause-specific Constitutional Court proofs")
            required_by_clause = {
                "1": {"ConstitutionalCourtComposition.valid", "section167_valid_eight_judge_panel", "section167_eight_judge_panel_is_valid", "section167_seven_judge_panel_is_invalid", "section167_composition_and_minimum_panel"},
                "2": {"section167_valid_eight_judge_panel", "section167_eight_judge_panel_is_valid", "section167_seven_judge_panel_is_invalid"},
                "3": {"ConstitutionalCourtJurisdiction.withinPower", "section167_constitutional_court_jurisdiction", "section167_valid_constitutional_matter_route_is_within_power", "section167_valid_other_matter_route_is_within_power", "section167_other_matter_without_leave_is_invalid", "section167_other_matter_without_arguable_point_is_invalid", "section167_other_matter_not_ought_to_be_considered_is_invalid"},
                "3.1": {"section167_constitutional_court_jurisdiction", "section167_valid_constitutional_matter_route_is_within_power"},
                "3.2": {"section167_valid_constitutional_matter_route_is_within_power", "section167_valid_other_matter_route_is_within_power", "section167_other_matter_without_leave_is_invalid", "section167_other_matter_without_arguable_point_is_invalid", "section167_other_matter_not_ought_to_be_considered_is_invalid"},
                "3.2.1": {"section167_valid_constitutional_matter_route_is_within_power"},
                "3.2.2": {"section167_valid_other_matter_route_is_within_power", "section167_other_matter_without_leave_is_invalid", "section167_other_matter_without_arguable_point_is_invalid", "section167_other_matter_not_ought_to_be_considered_is_invalid"},
                "3.3": {"section167_constitutional_court_jurisdiction"},
                "4": {"ConstitutionalCourtExclusiveJurisdiction.valid", "section167_valid_exclusive_jurisdiction_is_valid", "section167_exclusive_jurisdiction_categories", "section167_listed_powers_are_exclusive", "section167_exclusive_status_powers_dispute_is_required", "section167_exclusive_bill_review_is_required", "section167_exclusive_sections80_122_applications_are_required", "section167_exclusive_amendment_validity_is_required", "section167_exclusive_constitutional_failure_is_required", "section167_exclusive_provincial_constitution_certification_is_required"},
                "4.1": {"section167_exclusive_jurisdiction_categories", "section167_exclusive_status_powers_dispute_is_required"},
                "4.2": {"section167_exclusive_jurisdiction_categories", "section167_exclusive_bill_review_is_required"},
                "4.3": {"section167_exclusive_jurisdiction_categories", "section167_exclusive_sections80_122_applications_are_required"},
                "4.4": {"section167_exclusive_jurisdiction_categories", "section167_exclusive_amendment_validity_is_required"},
                "4.5": {"section167_exclusive_jurisdiction_categories", "section167_exclusive_constitutional_failure_is_required"},
                "4.6": {"section167_exclusive_jurisdiction_categories", "section167_exclusive_provincial_constitution_certification_is_required"},
                "5": {"section167_final_constitutionality_decisions_cover_three_subjects", "section167_invalidity_order_requires_confirmation", "section167_confirmed_invalidity_orders_have_force", "section167_sca_invalidity_order_without_confirmation_has_no_force", "section167_high_court_invalidity_order_without_confirmation_has_no_force", "section167_similar_status_invalidity_order_without_confirmation_has_no_force"},
                "6": {"section167_rules_must_allow_direct_access_and_direct_appeal", "section167_valid_direct_access_route_is_valid", "section167_valid_direct_appeal_route_is_valid", "section167_direct_access_rules_are_mandatory", "section167_direct_appeal_rules_are_mandatory"},
                "6.1": {"section167_direct_access_requires_leave", "section167_valid_direct_access_route_is_valid", "section167_direct_access_without_interests_of_justice_is_invalid", "section167_direct_access_without_leave_is_invalid"},
                "6.2": {"section167_direct_appeal_requires_leave", "section167_valid_direct_appeal_route_is_valid", "section167_direct_appeal_without_interests_of_justice_is_invalid", "section167_direct_appeal_without_leave_is_invalid"},
                "7": {"ConstitutionalMatterDefinition.includes", "section167_constitutional_matter_scope", "section167_interpretation_issue_is_included", "section167_protection_issue_is_included", "section167_enforcement_issue_is_included", "section167_listed_issue_without_constitutional_classification_is_invalid", "section167_constitutional_matter_definition_is_inclusive_not_exhaustive"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail("Section 167 clause is missing its jurisdiction, exclusive-power, confirmation or direct-route proof set")
        elif row["section"] == "168":
            if row["coverage_class"] != "MODELLED":
                fail("Section 168 must carry clause-specific SCA composition and jurisdiction proofs")
            required_by_clause = {
                "1": {"SupremeCourtOfAppealComposition.valid", "section168_sca_composition_is_statutorily_determined", "section168_valid_sca_composition_is_valid", "section168_sca_requires_president", "section168_sca_requires_deputy_president", "section168_sca_total_judges_must_be_statutorily_determined"},
                "2": {"SupremeCourtOfAppealComposition.valid", "section168_sca_composition_is_statutorily_determined", "section168_valid_sca_composition_is_valid", "section168_sca_panel_size_must_be_statutorily_determined"},
                "3": {"SupremeCourtOfAppealJurisdiction.withinPower", "section168_sca_appellate_jurisdiction", "section168_ordinary_high_court_appeal_is_within_power", "section168_connected_issue_from_qualifying_appeal_is_within_power", "section168_statutory_referral_is_a_separate_route", "section168_unreferred_other_matter_is_outside_power"},
                "3.1": {"section168_ordinary_high_court_appeal_is_within_power", "section168_labour_or_competition_is_not_a_blanket_exclusion", "section168_labour_or_competition_is_excluded_to_act_defined_extent", "section168_appeal_from_non_qualifying_court_is_invalid"},
                "3.2": {"section168_sca_appellate_jurisdiction", "section168_ordinary_high_court_appeal_is_within_power", "section168_connected_issue_from_qualifying_appeal_is_within_power", "section168_statutory_referral_is_a_separate_route", "section168_unreferred_other_matter_is_outside_power"},
                "3.2.1": {"section168_ordinary_high_court_appeal_is_within_power", "section168_appeal_from_non_qualifying_court_is_invalid", "section168_labour_or_competition_is_not_a_blanket_exclusion", "section168_labour_or_competition_is_excluded_to_act_defined_extent"},
                "3.2.2": {"section168_connected_issue_from_qualifying_appeal_is_within_power", "section168_connected_issue_from_non_qualifying_court_is_invalid", "section168_connected_labour_issue_excluded_by_act_is_invalid"},
                "3.2.3": {"section168_statutory_referral_is_a_separate_route", "section168_unreferred_other_matter_is_outside_power"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail("Section 168 clause is missing its statutory composition, source-court or referral proof set")
        elif row["section"] == "169":
            if row["coverage_class"] != "MODELLED":
                fail("Section 169 must carry clause-specific High Court jurisdiction and Division proofs")
            required_by_clause = {
                "1": {"HighCourtJurisdiction.withinPower", "section169_high_court_jurisdiction_is_bounded", "section169_constitutional_matter_within_high_court_power_is_valid", "section169_constitutional_matter_agreed_for_direct_access_is_excluded", "section169_constitutional_matter_assigned_to_similar_status_court_is_excluded", "section169_other_matter_not_assigned_elsewhere_is_valid", "section169_other_matter_assigned_elsewhere_is_excluded"},
                "1.1": {"section169_constitutional_matter_within_high_court_power_is_valid", "section169_constitutional_matter_agreed_for_direct_access_is_excluded", "section169_constitutional_matter_assigned_to_similar_status_court_is_excluded"},
                "1.1.1": {"section169_constitutional_matter_agreed_for_direct_access_is_excluded"},
                "1.1.2": {"section169_constitutional_matter_assigned_to_similar_status_court_is_excluded"},
                "1.2": {"section169_other_matter_not_assigned_elsewhere_is_valid", "section169_other_matter_assigned_elsewhere_is_excluded"},
                "2": {"HighCourtDivisionStructure.valid", "section169_high_court_divisions_follow_statutory_framework", "section169_valid_high_court_division_is_valid", "section169_division_requires_statutory_establishment"},
                "2.1": {"section169_valid_high_court_division_is_valid", "section169_division_requires_at_least_one_seat"},
                "2.2": {"section169_valid_high_court_division_is_valid", "section169_division_jurisdiction_allocation_requires_act"},
                "3": {"HighCourtDivisionStructure.valid", "section169_valid_high_court_division_is_valid", "section169_deputy_judges_president_is_permissive_not_mandatory", "section169_deputy_judge_president_appointment_is_permitted", "section169_division_requires_judge_president", "section169_division_must_preserve_deputy_appointment_permission", "section169_other_judges_complement_requires_national_law"},
                "3.1": {"section169_valid_high_court_division_is_valid", "section169_division_requires_judge_president"},
                "3.2": {"section169_deputy_judges_president_is_permissive_not_mandatory", "section169_deputy_judge_president_appointment_is_permitted"},
                "3.3": {"section169_valid_high_court_division_is_valid", "section169_other_judges_complement_requires_national_law"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail("Section 169 clause is missing its High Court jurisdiction or Division-structure proof set")
        elif row["section"] == "172":
            if row["coverage_class"] != "MODELLED":
                fail("Section 172 must carry clause-specific constitutional-remedy and referral proofs")
            required_by_clause = {
                "1": {"ConstitutionalMatterRemedy.compliant", "section172_constitutional_remedy_obligations", "section172_no_inconsistency_no_remedy_required_is_compliant", "section172_mandatory_invalidity_declaration_is_compliant", "section172_inconsistency_without_invalidity_declaration_is_invalid", "section172_just_and_equitable_order_is_permitted"},
                "1.1": {"section172_mandatory_invalidity_declaration_is_compliant", "section172_inconsistency_without_invalidity_declaration_is_invalid"},
                "1.2": {"section172_just_and_equitable_order_is_permitted", "section172_no_inconsistency_no_remedy_required_is_compliant"},
                "1.2.1": {"section172_retrospective_limitation_is_compliant", "section172_retrospective_limitation_requires_just_and_equitable_order"},
                "1.2.2": {"section172_suspension_order_is_compliant", "section172_suspension_requires_specified_period", "section172_suspension_requires_specified_conditions", "section172_suspension_requires_just_and_equitable_order"},
                "2": {"ConstitutionalValidityOrderAuthority.permitted", "ConstitutionalInvalidityConfirmation.hasForce", "ConstitutionalInvalidityReferral.valid", "section172_specified_superior_courts_may_make_validity_orders", "section172_superior_court_validity_order_is_permitted", "section172_confirmed_invalidity_order_has_force", "section172_unconfirmed_invalidity_order_has_no_force", "section172_valid_referral_case_satisfies_framework", "section172_invalidity_referral_and_interim_relief", "section172_direct_appeal_requires_sufficient_interest_and_proper_object", "section172_direct_application_requires_sufficient_interest_and_proper_object"},
                "2.1": {"section172_specified_superior_courts_may_make_validity_orders", "section172_superior_court_validity_order_is_permitted", "section172_act_of_parliament_validity_is_a_permitted_subject", "section172_provincial_act_validity_is_a_permitted_subject", "section172_presidential_conduct_validity_is_a_permitted_subject", "section172_confirmed_invalidity_order_has_force", "section172_unconfirmed_invalidity_order_has_no_force"},
                "2.2": {"section172_valid_temporary_relief_case", "section172_temporary_relief_is_permitted_pending_confirmation", "section172_valid_adjournment_case", "section172_adjournment_is_permitted_pending_confirmation", "section172_temporary_relief_without_invalidity_order_is_invalid", "section172_adjournment_without_invalidity_order_is_invalid"},
                "2.3": {"section172_national_legislation_must_provide_for_referral", "section172_invalidity_order_must_be_referred", "section172_valid_referral_case_satisfies_framework", "section172_national_referral_duty_is_mandatory", "section172_invalidity_order_without_referral_is_invalid"},
                "2.4": {"section172_direct_appeal_requires_sufficient_interest_and_proper_object", "section172_direct_application_requires_sufficient_interest_and_proper_object", "section172_valid_direct_appeal_is_permitted", "section172_valid_direct_application_is_permitted", "section172_direct_appeal_requires_sufficient_interest", "section172_direct_application_must_seek_confirmation_or_variation", "section172_direct_appeal_without_confirmation_or_variation_is_invalid", "section172_direct_application_without_sufficient_interest_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail("Section 172 clause is missing its invalidity, remedial-discretion, confirmation or referral proof set")
        elif row["section"] == "174":
            if row["coverage_class"] != "MODELLED":
                fail("Section 174 must carry clause-specific judicial-appointment and Schedule 2 oath proofs")
            required_by_clause = {
                "1": {"DetailedJudicialAppointment.valid", "section174_every_appointment_requires_qualification_and_fitness", "section174_constitutional_court_leadership_requires_citizenship", "section174_citizen_constitutional_court_leadership_is_eligible", "section174_other_constitutional_court_judge_requires_citizenship", "section174_non_citizen_other_constitutional_court_appointment_is_invalid"},
                "2": {"section174_every_appointment_requires_composition_consideration"},
                "3": {"SeniorJudicialAppointmentConsultation.compliant", "section174_senior_appointments_follow_consultation_routes", "section174_sca_route_does_not_require_party_leader_consultation", "section174_chief_justice_route_requires_party_leader_consultation", "section174_chief_justice_route_with_required_consultations_is_valid", "section174_sca_route_without_jsc_consultation_is_invalid"},
                "4": {"DetailedJudicialAppointment.valid", "section174_constitutional_court_appointment_list_process", "section174_rejection_with_remaining_appointment_requires_supplement", "section174_cc_other_judge_rejection_with_supplement_is_valid", "section174_cc_rejection_without_reasons_is_invalid", "section174_cc_rejection_without_jsc_supplement_is_invalid", "section174_cc_remaining_appointment_not_from_supplement_is_invalid"},
                "4.1": {"ConstitutionalCourtNomineeList.compliant", "section174_initial_nominee_list_has_exactly_three_extra_names", "section174_three_extra_names_suffice_for_every_count", "section174_two_extra_names_are_insufficient", "section174_four_extra_names_do_not_meet_exact_list_rule"},
                "4.2": {"section174_constitutional_court_appointment_list_process", "section174_cc_other_judge_rejection_with_supplement_is_valid", "section174_cc_rejection_without_reasons_is_invalid"},
                "4.3": {"section174_constitutional_court_appointment_list_process", "section174_cc_other_judge_rejection_with_supplement_is_valid", "section174_cc_rejection_without_jsc_supplement_is_invalid", "section174_cc_remaining_appointment_not_from_supplement_is_invalid"},
                "5": {"ConstitutionalCourtPriorJudicialService.valid", "section174_four_constitutional_court_members_were_judges", "section174_four_judge_minimum_is_continuous_not_snapshot_only", "section174_four_prior_judges_at_all_times_is_valid", "section174_only_three_prior_judges_is_invalid_proof"},
                "6": {"section174_other_court_judges_appointed_on_jsc_advice", "section174_other_court_judge_with_jsc_advice_is_valid", "section174_other_court_judge_without_jsc_advice_is_invalid"},
                "7": {"section174_other_judicial_officers_act_and_fair_process", "section174_other_judicial_officer_fair_process_is_valid", "section174_other_judicial_officer_without_act_is_invalid", "section174_other_judicial_officer_unfair_appointment_is_invalid", "section174_other_judicial_officer_unfair_promotion_is_invalid", "section174_other_judicial_officer_unfair_transfer_is_invalid", "section174_other_judicial_officer_unfair_dismissal_is_invalid", "section174_other_judicial_officer_unfair_disciplinary_step_is_invalid"},
                "8": {"Section174JudicialOathSequence.valid", "section174_schedule2_oath_event_is_required", "section174_oath_or_affirmation_must_precede_functions", "section174_judge_oath_before_functions_is_valid", "section174_other_officer_oath_before_functions_is_valid", "section174_judicial_functions_before_oath_is_invalid", "SouthAfricaConstitution.Schedules.Schedule2OathEvent.valid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 174 clause {row['clause_path']} is missing its appointment, amendment or Schedule 2 proof set")
        elif row["section"] == "175":
            if row["coverage_class"] != "MODELLED":
                fail("Section 175 must carry Seventeenth Amendment acting-appointment proof coverage")
            required_by_clause = {
                "1": {"ActingJudicialAppointment.valid", "section175_acting_constitutional_court_appointment_conditions", "section175_acting_deputy_chief_justice_eligibility", "section175_acting_constitutional_court_judge_has_no_s1744_rank_condition", "section175_acting_deputy_without_s1744_status_is_invalid", "section175_acting_deputy_with_s1744_status_is_valid", "section175_presidential_power_is_not_a_duty", "section175_senior_appointment_without_vacancy_or_absence_is_invalid", "section175_senior_appointment_without_recommendation_is_invalid", "section175_senior_appointment_without_chief_justice_concurrence_is_invalid"},
                "2": {"ActingJudicialAppointment.valid", "section175_other_court_acting_appointment_conditions", "section175_other_court_acting_judge_is_valid", "section175_no_other_court_appointment_need_is_valid", "section175_other_court_must_appoint_after_consultation", "section175_other_court_appointment_without_senior_judge_consultation_is_invalid", "section175_other_court_appointment_without_ministerial_authority_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 175 clause {row['clause_path']} is missing its acting-appointment duty, eligibility or consultation proof set")
        elif row["section"] == "176":
            if row["coverage_class"] != "MODELLED":
                fail("Section 176 must carry clause-specific tenure, discharge and remuneration proofs")
            required_by_clause = {
                "1": {"ConstitutionalJudgeTerm.valid", "section176_twelve_year_limit_can_occur_first", "section176_age_limit_can_occur_first", "section176_ordinary_term_cannot_end_before_either_limit", "section176_statutory_extension_is_exception", "section176_constitutional_court_term_is_nonrenewable", "section176_term_beyond_ordinary_limit_requires_act_extension", "section176_term_beyond_both_limits_without_act_is_invalid"},
                "2": {"JudicialTenureAndRemuneration.valid", "section176_other_judges_hold_office_until_statutory_discharge", "section176_other_judge_not_yet_discharged_is_valid", "section176_other_judge_discharged_under_act_is_valid"},
                "3": {"section176_judicial_remuneration_protection_is_compliant", "section176_reduction_of_judicial_remuneration_is_noncompliant"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 176 clause {row['clause_path']} is missing its term, statutory-discharge or non-reduction proof set")
        elif row["section"] == "177":
            if row["coverage_class"] != "MODELLED":
                fail("Section 177 must carry JSC grounds, two-thirds threshold, mandatory removal and suspension proofs")
            required_by_clause = {
                "1": {"JudicialRemoval.valid", "section177_removal_requires_one_jsc_ground_and_two_thirds", "section177_president_cannot_remove_without_constitutional_predicates", "section177_removal_without_any_jsc_ground_is_invalid", "section177_president_must_remove_after_resolution", "section177_resolution_without_presidential_removal_is_invalid"},
                "1.1": {"section177_incapacity_ground_is_sufficient", "section177_gross_incompetence_ground_is_sufficient", "section177_gross_misconduct_ground_is_sufficient", "section177_removal_without_any_jsc_ground_is_invalid"},
                "1.2": {"section177_two_thirds_boundary_is_sufficient", "section177_below_two_thirds_is_insufficient", "section177_zero_member_assembly_removal_is_invalid"},
                "2": {"section177_president_must_remove_after_resolution", "section177_resolution_without_presidential_removal_is_invalid"},
                "3": {"section177_suspension_requires_jsc_procedure_and_advice", "section177_advice_does_not_compel_suspension", "section177_suspension_is_permitted_during_jsc_procedure", "section177_suspension_without_jsc_advice_is_invalid", "section177_suspension_without_pending_procedure_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 177 clause {row['clause_path']} is missing its removal-ground, vote-threshold or suspension proof set")
        elif row["section"] == "178":
            if row["coverage_class"] != "MODELLED":
                fail("Section 178 must carry complete JSC membership, appointment, tenure, decision and alternate proofs")
            required_by_clause = {
                "1": {"JudicialServiceCommissionComposition.valid", "section178_valid_composition_is_valid", "section178_required_officeholders_are_present", "section178_membership_numbers_and_thresholds", "section178_one_k_requires_each_division_officeholder_or_validly_designated_alternate", "section178_composition_missing_chief_justice_presiding_is_invalid", "section178_composition_with_only_two_opposition_members_is_invalid", "section178_composition_with_five_supporting_provinces_is_invalid"},
                "1.1": {"section178_required_officeholders_are_present", "section178_composition_missing_chief_justice_presiding_is_invalid"},
                "1.2": {"section178_required_officeholders_are_present"},
                "1.3": {"section178_required_officeholders_are_present"},
                "1.4": {"JudicialServiceCommissionJusticeMember.valid", "section178_justice_member_alternate_requires_ministerial_designation", "section178_justice_cabinet_member_may_be_represented_by_designated_alternate", "section178_justice_member_and_alternate_are_not_both_members"},
                "1.5": {"section178_membership_numbers_and_thresholds"},
                "1.6": {"section178_membership_numbers_and_thresholds"},
                "1.7": {"section178_required_officeholders_are_present"},
                "1.8": {"section178_membership_numbers_and_thresholds", "section178_composition_with_only_two_opposition_members_is_invalid"},
                "1.9": {"section178_membership_numbers_and_thresholds", "section178_composition_with_five_supporting_provinces_is_invalid"},
                "1.10": {"section178_membership_numbers_and_thresholds"},
                "1.11": {"section178_one_k_requires_each_division_officeholder_or_validly_designated_alternate", "section178_one_k_allows_each_officeholder_to_designate_alternate", "section178_division_matter_without_premier_participation_is_invalid"},
                "2": {"JudicialServiceCommissionAdditionalRules.valid", "section178_two_professional_appointments_fill_vacancies", "section178_valid_additional_rules_is_valid", "section178_underfilled_professional_vacancies_are_invalid", "section178_professional_excess_without_consultation_is_invalid"},
                "3": {"JudicialServiceCommissionMemberTenure.valid", "section178_three_NCOP_member_tenure_ends_on_joint_replacement_or_vacancy", "section178_three_other_member_tenure_ends_on_replacement", "section178_members_remain_in_office_before_replacement_or_vacancy", "section178_ncop_membership_ends_on_vacancy"},
                "4": {"section178_four_commission_powers_and_functions"},
                "5": {"section178_non_appointment_business_and_advisory_power"},
                "6": {"JudicialServiceCommissionDecision.valid", "section178_six_decision_requires_majority_of_all_members", "section178_majority_decision_is_valid_proof", "section178_half_of_members_does_not_satisfy_majority"},
                "7": {"JudicialServiceCommissionDeputyAlternates.compliant", "section178_seven_deputy_chief_justice_acts_when_required", "section178_seven_deputy_sca_president_acts_when_required"},
                "8": {"JudicialServiceCommissionAlternateCategory", "JudicialServiceCommissionAlternateAppointment.permitted", "section178_eight_alternate_requires_same_manner_and_temporary_inability", "section178_judge_president_alternate_is_permitted", "section178_judge_president_alternate_wrong_manner_is_invalid", "section178_judge_president_alternate_without_temporary_inability_is_invalid"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 178 clause {row['clause_path']} is missing its JSC composition, appointment, tenure, procedure or alternate proof set")
        elif row["section"] == "179":
            if row["coverage_class"] != "MODELLED":
                fail("Section 179 must carry clause-specific prosecuting-authority and NDPP power proofs")
            required_by_clause = {
                "1": {"NationalProsecutingAuthority.compliant", "section179_valid_national_prosecuting_authority_is_compliant", "section179_multiple_prosecuting_authorities_is_noncompliant", "section179_authority_without_legislative_structure_is_noncompliant", "section179_authority_without_national_director_head_is_noncompliant"},
                "1.1": {"NationalDirectorAppointment.valid", "section179_ndpp_appointment_by_president_as_head_is_valid", "section179_ndpp_appointment_without_executive_capacity_is_invalid"},
                "1.2": {"NationalProsecutingAuthority.compliant", "section179_dpps_and_prosecutors_not_provided_by_act_is_noncompliant"},
                "2": {"NationalProsecutingAuthority.compliant", "section179_prosecuting_authority_without_incidental_functions_is_noncompliant"},
                "3": {"NationalProsecutingAuthority.compliant", "section179_unqualified_dpps_are_noncompliant", "section179_dpps_without_specific_jurisdictions_are_noncompliant"},
                "3.1": {"section179_unqualified_dpps_are_noncompliant"},
                "3.2": {"section179_dpps_without_specific_jurisdictions_are_noncompliant"},
                "4": {"section179_prosecuting_authority_without_independence_is_noncompliant"},
                "5": {"NationalDirectorProsecutionPowers.valid", "section179_policy_functions_without_review", "section179_review_with_all_representations_is_valid", "section179_intervention_is_discretionary", "section179_intervention_is_permitted_on_noncompliance"},
                "5.1": {"section179_policy_functions_without_review", "section179_policy_without_justice_minister_concurrence_is_invalid", "section179_policy_without_dpp_consultation_is_invalid"},
                "5.2": {"ProsecutionProcessCompliance.valid", "section179_process_observes_policy_and_directives_is_valid", "section179_process_ignores_policy_is_invalid", "section179_process_ignores_directives_is_invalid", "section179_policy_without_directives_is_invalid"},
                "5.3": {"ProsecutionDirectiveIntervention.valid", "section179_intervention_is_discretionary", "section179_intervention_is_permitted_on_noncompliance", "section179_intervention_without_directive_breach_is_invalid"},
                "5.4": {"section179_review_power_does_not_compel_review", "section179_review_with_all_representations_is_valid", "section179_review_must_take_relevant_party_representations", "section179_review_without_relevant_director_consultation_is_invalid", "section179_review_outside_ndpp_specified_period_is_invalid"},
                "5.4.1": {"section179_review_with_all_representations_is_valid", "section179_review_without_accused_representations_is_invalid"},
                "5.4.2": {"section179_review_with_all_representations_is_valid", "section179_review_without_complainant_representations_is_invalid"},
                "5.4.3": {"section179_review_must_take_relevant_party_representations", "section179_review_with_all_representations_is_valid"},
                "6": {"NationalProsecutingAuthority.compliant", "section179_authority_without_final_ministerial_responsibility_is_noncompliant"},
                "7": {"NationalProsecutingAuthority.compliant", "section179_authority_without_residual_legislation_is_noncompliant"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 179 clause {row['clause_path']} is missing its NPA structure, NDPP policy, intervention or review proof set")
        elif row["section"] == "179":
            if row["coverage_class"] != "MODELLED":
                fail("Section 179 must carry clause-specific constitutional prosecution proofs")
            required_by_clause = {
                "1": {"NationalProsecutingAuthority.compliant", "section179_single_national_authority_and_legislative_structure"},
                "1.1": {"NationalDirectorAppointment.valid", "section179_ndpp_appointment_requires_presidential_executive_capacity", "section179_ndpp_appointment_by_president_as_head_is_valid", "section179_ndpp_appointment_without_executive_capacity_is_invalid", "section179_ndpp_heads_authority_and_is_executively_appointed"},
                "1.2": {"section179_directors_and_prosecutors_are_legislatively_provided"},
                "2": {"section179_prosecution_power_and_incidental_functions"},
                "3": {"section179_directors_qualification_and_jurisdiction"},
                "3.1": {"section179_directors_qualification_and_jurisdiction"},
                "3.2": {"section179_directors_qualification_and_jurisdiction"},
                "4": {"section179_prosecutorial_independence"},
                "5": {"NationalDirectorProsecutionPowers.valid", "ProsecutionProcessCompliance.valid", "ProsecutionDirectiveIntervention.valid", "section179_policy_and_directive_duties", "section179_prosecution_process_must_observe_policy_and_directives", "section179_intervention_power_is_conditional", "section179_intervention_is_discretionary", "section179_national_director_policy_intervention_and_review", "section179_review_requires_consultation_and_representations"},
                "5.1": {"section179_policy_and_directive_duties"},
                "5.2": {"section179_policy_and_directive_duties", "section179_prosecution_process_must_observe_policy_and_directives"},
                "5.3": {"section179_intervention_power_is_conditional", "section179_intervention_is_discretionary", "section179_intervention_is_permitted_on_noncompliance"},
                "5.4": {"section179_review_requires_consultation_and_representations", "section179_review_power_does_not_compel_review", "section179_review_must_take_relevant_party_representations"},
                "5.4.1": {"section179_review_requires_accused_representations", "section179_review_representations_within_specified_period"},
                "5.4.2": {"section179_review_requires_complainant_representations", "section179_review_representations_within_specified_period"},
                "5.4.3": {"section179_review_requires_relevant_other_party_representations", "section179_review_representations_within_specified_period"},
                "6": {"section179_ministerial_final_responsibility"},
                "7": {"section179_other_matters_reserved_to_national_legislation"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 179 clause {row['clause_path']} is missing its constitutional prosecution-power or procedural proof set")
        elif row["section"] == "180":
            if row["coverage_class"] != "MODELLED":
                fail("Section 180 must carry the residual competence gate and each listed subject proof")
            required_by_clause = {
                "1": {"OtherAdministrationOfJusticeMatters.permitted", "section180_residual_legislation_requires_unaddressed_matter", "section180_permission_requires_administration_of_justice", "section180_residual_legislative_permission_does_not_compel_enactment", "section180_residual_power_unavailable_for_matter_already_dealt_with", "section180_residual_power_requires_justice_matter"},
                "1.1": {"section180_judicial_training_is_a_listed_permissive_subject"},
                "1.2": {"section180_judicial_complaints_are_a_listed_permissive_subject"},
                "1.3": {"section180_nonjudicial_participation_is_a_listed_permissive_subject"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"Section 180 clause {row['clause_path']} is missing its residual-competence or listed-subject proof set")
        elif row["coverage_class"] != "PARTIAL":
            fail("Later Chapter 8 records must remain PARTIAL until doctrinal review")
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
        fail("audit does not cover the exact indexed Chapter 8 clause set")
    modelled = sum(row["coverage_class"] == "MODELLED" for row in audit)
    partial = sum(row["coverage_class"] == "PARTIAL" for row in audit)
    print(f"Validated all 124 Chapter 8 clauses: {modelled} modelled, {partial} partial; historical-source-only.")


if __name__ == "__main__":
    main()
