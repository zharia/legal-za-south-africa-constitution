#!/usr/bin/env python3
"""Validate the 103-record Chapter 7 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER7_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "07.md"
LEAN = ROOT / "SouthAfricaConstitution" / "LocalGovernment.lean"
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
    raise SystemExit(f"Chapter 7 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(151, 165))
    ]
    if len(indexed) != 103 or len(audit) != 103:
        fail(f"expected 103 indexed and audited clauses; found {len(indexed)} and {len(audit)}")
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
            fail(f"line {line}: source range outside en/07.md")
        if row["source_file"] != "en/07.md":
            fail(f"line {line}: unexpected source file")
        if row["coverage_class"] not in {"PARTIAL", "MODELLED"}:
            fail(f"line {line}: unexpected Chapter 7 coverage class")

        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        if row["coverage_class"] == "MODELLED":
            if row["section"] not in {"151", "152", "153", "154", "155", "156", "157", "158", "159"}:
                fail(f"line {line}: no completed Chapter 7 proof-set policy for this section")
            required_by_section_and_clause = {
                ("151", "1"): {"MunicipalityStatus.compliant",
                      "section151_requires_municipal_establishment_for_whole_republic",
                      "section151_compliant_municipality_status_is_compliant",
                      "section151_municipality_not_established_for_whole_republic_is_invalid"},
                ("151", "2"): {"section151_vests_municipal_authority_in_council",
                      "section151_compliant_municipality_status_is_compliant",
                      "section151_municipal_authority_not_vested_in_council_is_invalid"},
                ("151", "3"): {"section151_self_government_is_subject_to_higher_law",
                      "section151_compliant_municipality_status_is_compliant",
                      "section151_self_government_without_own_initiative_is_invalid",
                      "section151_self_government_without_higher_law_constraint_is_invalid"},
                ("151", "4"): {"MunicipalHigherSphereNonInterference.compliant",
                      "section151_binds_both_higher_spheres_to_non_interference",
                      "section151_both_higher_spheres_respect_municipal_powers_is_compliant",
                      "section151_provincial_government_impedes_municipal_right_to_perform_functions_is_invalid",
                      "nationalDoesNotCompromiseAbilityToExercisePowers",
                      "nationalDoesNotCompromiseAbilityToPerformFunctions",
                      "nationalDoesNotCompromiseRightToExercisePowers",
                      "nationalDoesNotCompromiseRightToPerformFunctions",
                      "nationalDoesNotImpedeAbilityToExercisePowers",
                      "nationalDoesNotImpedeAbilityToPerformFunctions",
                      "nationalDoesNotImpedeRightToExercisePowers",
                      "nationalDoesNotImpedeRightToPerformFunctions",
                      "provincialDoesNotCompromiseAbilityToExercisePowers",
                      "provincialDoesNotCompromiseAbilityToPerformFunctions",
                      "provincialDoesNotCompromiseRightToExercisePowers",
                      "provincialDoesNotCompromiseRightToPerformFunctions",
                      "provincialDoesNotImpedeAbilityToExercisePowers",
                      "provincialDoesNotImpedeAbilityToPerformFunctions",
                      "provincialDoesNotImpedeRightToExercisePowers",
                      "provincialDoesNotImpedeRightToPerformFunctions"},
                ("152", "1"): {"LocalGovernmentObject", "section152Objects",
                      "section152_enumerates_five_objects",
                      "section152_object_catalogue_is_duplicate_free",
                      "section152_includes_democratic_accountable_local_government",
                      "section152_includes_sustainable_community_services",
                      "section152_includes_social_and_economic_development",
                      "section152_includes_safe_and_healthy_environment",
                      "section152_includes_community_involvement"},
                ("152", "1.1"): {"section152_includes_democratic_accountable_local_government"},
                ("152", "1.2"): {"section152_includes_sustainable_community_services"},
                ("152", "1.3"): {"section152_includes_social_and_economic_development"},
                ("152", "1.4"): {"section152_includes_safe_and_healthy_environment"},
                ("152", "1.5"): {"section152_includes_community_involvement"},
                ("152", "2"): {"MunicipalObjectsDuty.compliant",
                      "section152_striving_duty_is_capacity_qualified",
                      "section152_compliant_municipal_objects_duty_is_valid",
                      "section152_municipality_does_not_strive_is_invalid",
                      "section152_striving_exceeds_financial_capacity_is_invalid",
                      "section152_striving_exceeds_administrative_capacity_is_invalid"},
                ("153", "1"): {"MunicipalDevelopmentDuty.compliant",
                      "section153_requires_all_developmental_duties",
                      "section153_compliant_development_duty_is_valid",
                      "section153_omits_planning_process_duty_is_invalid",
                      "section153_omits_basic_needs_priority_is_invalid",
                      "section153_omits_social_economic_development_is_invalid",
                      "section153_omits_national_programme_participation_is_invalid",
                      "section153_omits_provincial_programme_participation_is_invalid"},
                ("153", "1.1"): {"section153_planning_process_prioritises_basic_needs",
                        "section153_planning_process_promotes_social_economic_development",
                        "section153_omits_planning_process_duty_is_invalid",
                        "section153_omits_basic_needs_priority_is_invalid",
                        "section153_omits_social_economic_development_is_invalid"},
                ("153", "1.2"): {"section153_participates_in_national_development_programmes",
                        "section153_participates_in_provincial_development_programmes",
                        "section153_omits_national_programme_participation_is_invalid",
                        "section153_omits_provincial_programme_participation_is_invalid"},
                ("154", "1"): {"IntergovernmentalMunicipalSupport.compliant",
                      "section154_requires_intergovernmental_capacity_support",
                      "section154_1_support_duty_covers_each_sphere_and_capacity_dimension",
                      "section154_compliant_affected_draft_is_valid",
                      "section154_missing_national_legislative_measure_is_invalid",
                      "section154_missing_national_other_measure_is_invalid",
                      "section154_missing_provincial_legislative_measure_is_invalid",
                      "section154_missing_provincial_other_measure_is_invalid",
                      "section154_missing_manage_own_affairs_capacity_is_invalid",
                      "section154_missing_exercise_powers_capacity_is_invalid",
                      "section154_missing_perform_functions_capacity_is_invalid"},
                ("154", "2"): {"section154_requires_prior_publication_and_representations",
                      "section154_2_publication_and_participation_triggered_only_by_affected_draft",
                      "section154_compliant_affected_draft_is_valid",
                      "section154_unaffected_draft_without_publication_is_compliant",
                      "section154_affected_draft_published_after_introduction_is_invalid",
                      "section154_affected_draft_not_published_is_invalid",
                      "section154_affected_draft_not_published_before_introduction_is_invalid",
                      "section154_no_organised_local_government_opportunity_is_invalid",
                      "section154_no_municipalities_opportunity_is_invalid",
                      "section154_no_other_interested_persons_opportunity_is_invalid"},
                ("155", "1"): {"MunicipalityCategoryDefinition.valid",
                      "section155_category_a_definition_is_valid",
                      "section155_category_b_definition_is_valid",
                      "section155_category_c_definition_is_valid",
                      "section155_category_a_without_exclusive_authority_is_invalid",
                      "section155_category_b_without_shared_authority_is_invalid",
                      "section155_category_c_without_multi_municipality_area_is_invalid"},
                ("155", "1.1"): {"section155_category_a_definition_is_valid",
                      "section155_category_a_without_exclusive_authority_is_invalid"},
                ("155", "1.2"): {"section155_category_b_definition_is_valid",
                      "section155_category_b_without_shared_authority_is_invalid"},
                ("155", "1.3"): {"section155_category_c_definition_is_valid",
                      "section155_category_c_without_multi_municipality_area_is_invalid"},
                ("155", "2"): {"MunicipalEstablishmentFramework.valid",
                      "section155_compliant_establishment_framework_is_valid",
                      "section155_national_types_not_defined_is_invalid",
                      "section155_requires_national_establishment_framework"},
                ("155", "3"): {"section155_compliant_establishment_framework_is_valid",
                      "section155_requires_national_establishment_framework",
                      "section155_category_thresholds_not_established_is_invalid",
                      "section155_independent_boundary_authority_not_established_is_invalid",
                      "section155_b_c_power_division_not_provided_is_invalid",
                      "section155_b_c_power_division_not_subject_to_section229_is_invalid"},
                ("155", "3.1"): {"section155_requires_national_establishment_framework",
                      "section155_category_thresholds_not_established_is_invalid"},
                ("155", "3.2"): {"section155_requires_national_establishment_framework",
                      "section155_independent_boundary_authority_not_established_is_invalid"},
                ("155", "3.3"): {"section155_requires_national_establishment_framework",
                      "section155_valid_b_c_division_permission_is_valid",
                      "section155_3c_power_division_is_subject_to_section229",
                      "section155_3c_different_category_b_divisions_are_permitted",
                      "section155_b_c_division_without_section229_compliance_is_invalid",
                      "section155_b_c_power_division_not_provided_is_invalid",
                      "section155_b_c_power_division_not_subject_to_section229_is_invalid"},
                ("155", "4"): {"section155_subsection3_legislation_accounts_for_equitable_sustainable_services",
                      "section155_subsection3_omits_service_equity_is_invalid"},
                ("155", "5"): {"section155_provincial_law_determines_municipality_types",
                      "section155_provincial_types_not_determined_is_invalid"},
                ("155", "6"): {"section155_requires_provincial_establishment_and_support",
                      "section155_province_does_not_establish_municipalities_is_invalid"},
                ("155", "6.1"): {"section155_requires_provincial_establishment_and_support",
                      "section155_provincial_monitoring_not_provided_is_invalid"},
                ("155", "6.2"): {"section155_requires_provincial_establishment_and_support",
                      "section155_provincial_capacity_development_not_promoted_is_invalid"},
                ("155", "7"): {"MunicipalExecutiveAuthorityRegulation.permitted",
                      "section155_7_regulatory_authority_is_limited_to_schedules4_and5_and_municipal_executive_authority",
                      "section155_7_national_regulation_is_subject_to_section44",
                      "section155_valid_national_executive_authority_regulation_is_permitted",
                      "section155_regulation_outside_schedules4_and5_is_not_permitted",
                      "section155_national_regulation_not_subject_to_section44_is_not_permitted"},
                ("156", "1"): {"MunicipalCompetence.valid",
                      "section156_requires_selected_competence_basis",
                      "section156_schedule4_part_b_competence_is_valid",
                      "section156_schedule5_part_b_competence_is_valid",
                      "section156_nationally_assigned_competence_is_valid",
                      "section156_provincially_assigned_competence_is_valid",
                      "section156_schedule4_matter_outside_part_b_is_invalid",
                      "section156_schedule5_matter_outside_part_b_is_invalid",
                      "section156_national_assignment_without_legislation_is_invalid",
                      "section156_provincial_assignment_without_legislation_is_invalid"},
                ("156", "1.1"): {"section156_schedule4_part_b_competence_is_valid",
                      "section156_schedule5_part_b_competence_is_valid",
                      "section156_schedule4_matter_outside_part_b_is_invalid",
                      "section156_schedule5_matter_outside_part_b_is_invalid"},
                ("156", "1.2"): {"section156_nationally_assigned_competence_is_valid",
                      "section156_provincially_assigned_competence_is_valid",
                      "section156_national_assignment_without_legislation_is_invalid",
                      "section156_provincial_assignment_without_legislation_is_invalid"},
                ("156", "2"): {"section156_by_law_authority_is_permissive",
                      "section156_valid_competence_permits_bylaw_administration"},
                ("156", "3"): {"MunicipalBylawConflict.validityRule",
                      "section156_3_conflicting_bylaw_is_invalid_while_higher_law_operates",
                      "section156_3_conflicting_bylaw_is_valid_during_section149_inoperability",
                      "section156_3_conflicting_bylaw_against_operative_higher_law_is_valid",
                      "section156_3_conflicting_bylaw_wrongly_treated_as_valid_is_invalid",
                      "section156_3_inoperability_without_conflict_satisfies_rule",
                      "section156_3_inoperability_without_conflict_does_not_validate_bylaw"},
                ("156", "4"): {"MunicipalFunctionAssignment.valid",
                      "section156_assignment_requires_agreement_and_conditions",
                      "section156_4_assignment_requires_agreement_of_both_spheres",
                      "section156_valid_function_assignment_is_valid",
                      "section156_assignment_without_national_agreement_is_invalid",
                      "section156_assignment_without_provincial_agreement_is_invalid",
                      "section156_assignment_without_capacity_is_valid_countermodel",
                      "section156_absent_capacity_does_not_entail_assignment",
                      "section156_absent_capacity_does_not_entail_agreement",
                      "section156_assignment_without_local_necessity_is_valid_boundary",
                      "section156_absent_local_necessity_does_not_entail_assignment",
                      "section156_assignment_without_effective_local_administration_is_valid_boundary",
                      "section156_absent_effective_local_administration_does_not_entail_assignment"},
                ("156", "4.1"): {"section156_assignment_requires_agreement_and_conditions",
                      "section156_assignment_without_effective_local_administration_is_valid_boundary",
                      "section156_absent_effective_local_administration_does_not_entail_assignment"},
                ("156", "4.2"): {"section156_assignment_requires_agreement_and_conditions",
                      "section156_assignment_without_capacity_is_valid_countermodel",
                      "section156_absent_capacity_does_not_entail_assignment"},
                ("156", "5"): {"MunicipalCompetence.mayExerciseIncidentalPower",
                      "section156_incidental_power_is_conditioned_and_permissive",
                      "section156_schedule4_competence_permits_incidental_power",
                      "section156_non_incidental_power_is_not_available"},
                ("157", "1"): {"MunicipalCouncilComposition.valid",
                      "MunicipalCouncilComposition.validWithElectoralSystem",
                      "section157_municipal_council_has_a_constitutionally_permitted_composition",
                      "section157_council_composition_is_nonempty",
                      "section157_appointed_members_only_is_valid",
                      "section157_appointed_members_without_national_authority_is_invalid",
                      "section157_elected_only_council_is_valid",
                      "section157_mixed_elected_and_appointed_council_is_valid",
                      "section157_appointed_members_not_representing_other_councils_is_invalid",
                      "section157_appointed_members_without_fair_representation_is_invalid"},
                ("157", "1.1"): {"section157_elected_members_follow_subsections_two_and_three",
                      "section157_requires_proportional_electoral_framework",
                      "section157_valid_ward_electoral_system_is_valid"},
                ("157", "1.2"): {"section157_appointed_members_only_is_valid",
                      "section157_appointed_members_without_national_authority_is_invalid"},
                ("157", "1.2.1"): {"section157_appointed_members_require_national_law_other_council_representation_and_fair_representation",
                      "section157_appointed_members_only_is_valid",
                      "section157_appointed_members_not_representing_other_councils_is_invalid"},
                ("157", "1.2.2"): {"section157_mixed_elected_and_appointed_council_is_valid"},
                ("157", "2"): {"MunicipalCouncilElectoralSystem.valid",
                      "section157_requires_proportional_electoral_framework",
                      "section157_valid_ward_electoral_system_is_valid",
                      "section157_electoral_system_without_national_law_is_invalid"},
                ("157", "2.1"): {"section157_requires_proportional_electoral_framework",
                      "section157_electoral_system_without_proportional_representation_is_invalid",
                      "section157_electoral_system_without_party_list_order_is_invalid"},
                ("157", "2.2"): {"section157_valid_ward_electoral_system_is_valid",
                      "section157_non_ward_system_needs_no_ward_delimitation_is_valid",
                      "section157_ward_system_without_independent_boundary_authority_is_invalid"},
                ("157", "3"): {"section157_requires_proportional_electoral_framework",
                      "section157_valid_ward_electoral_system_is_valid",
                      "section157_electoral_system_without_general_proportionality_is_invalid"},
                ("157", "4.1"): {"section157_ward_delimitation_requires_independent_authority",
                      "section157_valid_ward_electoral_system_is_valid",
                      "section157_ward_system_without_independent_boundary_authority_is_invalid"},
                ("157", "5"): {"MunicipalVoterEligibility.eligible",
                      "section157_voting_requires_registration_on_municipal_roll_segment",
                      "section157_registered_voter_is_eligible",
                      "section157_voter_not_registered_is_ineligible"},
                ("157", "6"): {"section157_appointments_require_fair_representation",
                      "section157_appointed_members_only_is_valid",
                      "section157_appointed_members_without_fair_representation_is_invalid"},
                ("158", "1"): {"MunicipalCouncilMembership.eligible",
                      "section158_membership_requires_citizen_qualified_to_vote",
                      "section158_ordinary_eligible_member_is_eligible",
                      "section158_remunerated_municipal_employee_without_exemption_is_ineligible",
                      "section158_other_sphere_employee_disqualified_by_national_law_is_ineligible",
                      "section158_national_assembly_voting_disqualification_is_ineligible",
                      "section158_national_assembly_membership_not_saved_by_ncop_exception",
                      "section158_provincial_legislature_member_is_ineligible",
                      "section158_other_municipal_council_member_same_category_is_ineligible"},
                ("158", "1.1"): {"section158_municipal_employment_requires_exemption",
                      "section158_remunerated_municipal_employee_without_exemption_is_ineligible",
                      "section158_municipal_employee_exempted_by_national_law_is_eligible"},
                ("158", "1.2"): {"section158_other_sphere_disqualification_is_legislation_dependent",
                      "section158_other_sphere_employee_disqualified_by_national_law_is_ineligible",
                      "section158_other_sphere_employee_not_disqualified_by_national_law_is_eligible"},
                ("158", "1.3"): {"section158_national_assembly_disqualifications_exclude",
                      "section158_national_assembly_voting_disqualification_is_ineligible",
                      "section158_section47_disqualification_not_candidate"},
                ("158", "1.4"): {"section158_legislative_membership_requires_exception",
                      "section158_national_assembly_membership_not_saved_by_ncop_exception",
                      "section158_local_government_ncop_delegate_falls_within_exception",
                      "section158_provincial_legislature_member_is_ineligible"},
                ("158", "1.5"): {"section158_other_council_membership_requires_different_category",
                      "section158_other_municipal_council_member_same_category_is_ineligible",
                      "section158_other_municipal_council_representative_different_category_is_eligible"},
                ("158", "2"): {"MunicipalCouncilMembership.mayStandAsCandidate",
                      "section158_candidate_exception_is_bounded",
                      "section158_candidate_exception_permits_specified_incompatibility",
                      "section158_candidate_exception_does_not_make_member_eligible",
                      "section158_section47_disqualification_not_candidate"},
                ("158", "3"): {"MunicipalCouncilVacancy.valid",
                      "section158_vacancy_filled_under_national_legislation",
                      "section158_vacancy_filled_under_national_law_is_valid",
                      "section158_vacancy_without_national_procedure_is_invalid",
                      "section158_no_vacancy_needs_no_filling_process_is_valid"},
                ("159", "1"): {"MunicipalCouncilElectionCycle.valid",
                      "section159_council_term_never_exceeds_five_years",
                      "section159_five_year_term_at_limit_is_valid",
                      "section159_six_year_term_is_invalid_proof"},
                ("159", "2"): {"section159_dissolution_or_expiry_requires_election_within_90_days",
                      "section159_election_on_day_90_is_valid",
                      "section159_election_on_day_91_is_invalid",
                      "section159_no_end_no_caretaker_trigger_is_valid"},
                ("159", "3"): {"section159_ordinary_continuity_is_triggered_only_after_end_and_before_successor",
                      "section159_ordinary_post_expiry_continuity_is_valid",
                      "section159_ordinary_post_expiry_without_continuity_is_invalid",
                      "section159_successor_declared_no_caretaker_requirement_is_valid",
                      "section159_section139_dissolution_countermodel_is_valid",
                      "section159_section139_dissolution_does_not_require_ordinary_continuation",
                      "section159_no_end_no_caretaker_trigger_is_valid"},
            }
            required = required_by_section_and_clause.get(
                (row["section"], row["clause_path"]), set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 151 clause {row['clause_path']} is missing its source-specific positive/negative proof coverage")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 7 clause set")
    print("Validated all 103 Chapter 7 clauses: 60 modelled, 43 partial; historical-source-only.")


if __name__ == "__main__":
    main()
