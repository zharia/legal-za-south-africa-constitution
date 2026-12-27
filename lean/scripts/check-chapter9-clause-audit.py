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
        elif row["section"] == "184":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 184 must be MODELLED with human-rights duties, powers and annual information request proofs")
            required_by_clause = {
                "1": {"SouthAfricanHumanRightsCommissionFunctions.compliant", "section184_mandatory_functions"},
                "1.1": {"section184_respect_and_culture_promotion_is_mandatory"},
                "1.2": {"section184_protection_development_and_attainment_is_mandatory"},
                "1.3": {"section184_monitoring_and_assessment_is_mandatory"},
                "2": {"SouthAfricanHumanRightsCommissionFunctions.compliant", "section184_power_does_not_compel_exercise", "section184_powers_require_regulation_and_functional_necessity", "section184_powers_require_national_legislative_regulation", "section184_powers_must_be_necessary_to_perform_functions"},
                "2.1": {"section184_investigation_and_reporting_power", "section184_each_subsection_two_power_is_legislatively_regulated", "section184_each_subsection_two_power_is_functionally_necessary"},
                "2.2": {"section184_appropriate_redress_power", "section184_each_subsection_two_power_is_legislatively_regulated", "section184_each_subsection_two_power_is_functionally_necessary"},
                "2.3": {"section184_research_and_education_power", "section184_each_subsection_two_power_is_legislatively_regulated", "section184_each_subsection_two_power_is_functionally_necessary"},
                "2.4": {"section184_power_does_not_compel_exercise", "section184_powers_require_regulation_and_functional_necessity", "section184_powers_require_national_legislative_regulation", "section184_powers_must_be_necessary_to_perform_functions"},
                "3": {"Section184AnnualInformationRequest.valid", "section184_annual_state_information_request_is_mandatory", "section184_commission_must_request_all_seven_rights_categories", "section184_annual_request_covers_all_seven_rights", "section184_has_seven_annual_information_categories", "section184_annual_request_must_include_environment", "section184_complete_annual_information_request"},
                "4": {"SouthAfricanHumanRightsCommissionFunctions.additionalPowersRule", "section184_additional_statutory_powers"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 184 clause {row['clause_path']} is missing its duties, power limits or annual information proof set")
        elif row["section"] == "185":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 185 must be MODELLED with the cultural-community commission's objects and powers")
            required_by_clause = {
                "1": {"CulturalReligiousLinguisticCommissionFunctions.compliant", "section185_three_primary_objects", "section185_respect_for_community_rights_is_primary_object", "section185_community_harmony_object_and_its_three_bases", "section185_council_recommendation_is_legislation_bounded", "section185_free_association_is_a_distinct_primary_basis"},
                "1.1": {"section185_respect_for_community_rights_is_primary_object"},
                "1.2": {"section185_community_harmony_object_and_its_three_bases", "section185_free_association_is_a_distinct_primary_basis"},
                "1.3": {"section185_council_recommendation_is_legislation_bounded"},
                "2": {"CulturalReligiousLinguisticCommissionFunctions.compliant", "section185_powers_need_not_be_exercised_in_every_matter", "section185_power_does_not_compel_exercise", "section185_powers_require_national_legislative_regulation", "section185_powers_must_be_necessary_for_primary_objects"},
                "3": {"CulturalCommunityCommissionAdditionalPowers.valid", "section185_report_to_human_rights_commission_is_conditional", "section185_reporting_power_need_not_be_exercised", "section185_report_outside_commission_powers_is_invalid"},
                "4": {"CulturalReligiousLinguisticCommissionFunctions.additionalPowersRule", "section185_additional_statutory_powers"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 185 clause {row['clause_path']} is missing its object, power or conditional referral proof set")
        elif row["section"] == "186":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 186 must be MODELLED with statutory prescription and both composition proofs")
            required_by_clause = {
                "1": {"CulturalCommissionComposition.valid", "section186_composition_requirements", "section186_membership_appointment_and_tenure_require_national_law", "section186_membership_appointment_and_tenure_without_law_is_invalid"},
                "2": {"CulturalCommissionComposition.valid", "section186_composition_requirements", "section186_composition_must_satisfy_both_broad_representation_requirements", "section186_composition_satisfying_both_representation_requirements"},
                "2.1": {"section186_community_representation_is_mandatory", "section186_composition_missing_community_representation"},
                "2.2": {"section186_gender_representation_is_mandatory", "section186_composition_missing_gender_representation"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 186 clause {row['clause_path']} is missing its national-law or broad-representation proof set")
        elif row["section"] == "187":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 187 must be MODELLED with mandate, seven-power and conditional additional-power proofs")
            required_by_clause = {
                "1": {"GenderEqualityCommissionFunctions.compliant", "section187_gender_equality_mandate", "section187_complete_witness_is_compliant", "section187_respect_mandate_is_mandatory", "section187_protection_development_attainment_is_mandatory"},
                "2": {"GenderEqualityCommissionFunctions.compliant", "section187_complete_witness_is_compliant", "section187_powers_are_vested_not_compulsorily_exercised", "section187_power_does_not_compel_exercise", "section187_each_listed_power_is_separately_required", "section187_powers_require_national_legislative_regulation", "section187_powers_must_be_necessary_for_primary_objects", "section187_investigation_power_is_distinct_and_required", "section187_research_power_is_distinct_and_required", "section187_education_power_is_distinct_and_required", "section187_lobbying_power_is_distinct_and_required", "section187_advisory_power_is_distinct_and_required", "section187_reporting_power_is_distinct_and_required"},
                "3": {"GenderEqualityCommissionFunctions.additionalPowersRule", "section187_additional_statutory_powers", "section187_prescribed_additional_powers_are_recognised", "section187_prescribed_additional_power_must_be_given_effect"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 187 clause {row['clause_path']} is missing its gender-equality mandate or power proof set")
        elif row["section"] == "188":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 188 must be MODELLED with mandatory audit, discretionary gateway and reporting proofs")
            required_by_clause = {
                "1": {"AuditorGeneralFunctions.compliant", "section188_mandatory_audit_scope", "section188_complete_mandatory_witness_is_compliant", "section188_national_provincial_audit_is_mandatory", "section188_municipal_audit_is_mandatory", "section188_other_required_entity_audit_is_mandatory", "section188_national_provincial_report_is_mandatory", "section188_other_required_entity_report_is_mandatory"},
                "1.1": {"AuditorGeneralFunctions.compliant", "section188_complete_mandatory_witness_is_compliant", "section188_national_provincial_audit_is_mandatory", "section188_national_provincial_report_is_mandatory"},
                "1.2": {"AuditorGeneralFunctions.compliant", "section188_complete_mandatory_witness_is_compliant", "section188_municipal_audit_is_mandatory"},
                "1.3": {"AuditorGeneralFunctions.compliant", "section188_complete_mandatory_witness_is_compliant", "section188_other_required_entity_audit_is_mandatory", "section188_other_required_entity_report_is_mandatory"},
                "2": {"AuditorGeneralDiscretionaryAudit.withinPower", "section188_discretionary_audit_scope", "section188_discretionary_audit_is_subject_to_legislation", "section188_funding_route_is_within_discretionary_power", "section188_public_purpose_route_is_within_discretionary_power", "section188_discretionary_power_requires_one_textual_gateway", "section188_discretionary_power_includes_audit_and_report"},
                "2.1": {"AuditorGeneralDiscretionaryAudit.withinPower", "section188_funding_route_is_within_discretionary_power"},
                "2.2": {"AuditorGeneralDiscretionaryAudit.withinPower", "section188_public_purpose_route_is_within_discretionary_power"},
                "3": {"AuditorGeneralReporting.valid", "section188_public_reporting", "section188_other_authority_submission_is_conditional", "section188_prescribed_authority_must_receive_report", "section188_all_reports_must_be_public"},
                "4": {"AuditorGeneralFunctions.additionalPowersRule", "section188_additional_statutory_powers"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 188 clause {row['clause_path']} is missing its audit remit, discretionary gateway or reporting proof set")
        elif row["section"] == "190":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 190 must be MODELLED with election-management, fairness and deadline proofs")
            required_by_clause = {
                "1": {"ElectoralCommissionFunctions.fullCompliance", "section190_complete_election_deadline_witness", "section190_election_management_and_fairness", "section190_result_deadline_is_integrated_with_election_duty", "section190_election_management_is_mandatory", "section190_free_and_fair_quality_is_mandatory", "section190_results_must_be_declared_within_period", "section190_result_period_must_be_prescribed", "section190_results_must_meet_prescribed_period", "section190_election_duty_alone_does_not_validate_unreasonable_period"},
                "1.1": {"ElectoralCommissionFunctions.compliant", "section190_election_management_and_fairness", "section190_election_management_is_mandatory"},
                "1.2": {"ElectoralCommissionFunctions.compliant", "section190_election_management_and_fairness", "section190_free_and_fair_quality_is_mandatory"},
                "1.3": {"ElectoralCommissionFunctions.fullCompliance", "ElectoralCommissionResultDeadline.valid", "section190_result_deadline", "section190_result_deadline_is_integrated_with_election_duty", "section190_complete_election_deadline_witness", "section190_election_duty_alone_does_not_validate_unreasonable_period", "section190_result_period_must_be_prescribed", "section190_results_must_meet_prescribed_period"},
                "2": {"ElectoralCommissionFunctions.additionalPowersRule", "section190_additional_statutory_powers", "section190_prescribed_additional_powers_must_be_given_effect"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 190 clause {row['clause_path']} is missing its election or result-deadline proof set")
        elif row["section"] == "193":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 193 must be MODELLED with appointment, qualification and Assembly-threshold proofs")
            required_by_clause = {
                "1": {"Chapter9AppointmentQualifications.valid", "section193_baseline_qualifications", "section193_additional_qualification_is_conditional", "section193_citizenship_is_mandatory", "section193_fit_and_proper_status_is_mandatory"},
                "1.1": {"Chapter9AppointmentQualifications.valid", "section193_baseline_qualifications", "section193_citizenship_is_mandatory"},
                "1.2": {"Chapter9AppointmentQualifications.valid", "section193_baseline_qualifications", "section193_fit_and_proper_status_is_mandatory"},
                "1.3": {"Chapter9AppointmentQualifications.valid", "section193_additional_qualification_is_conditional", "section193_prescribed_qualification_must_be_met"},
                "2": {"CommissionAppointmentRepresentation.valid", "section193_commission_representation_consideration", "section193_both_representation_factors_must_be_considered", "section193_race_composition_must_be_considered", "section193_gender_composition_must_be_considered"},
                "3": {"AuditorGeneralAppointmentQualifications.valid", "section193_ag_specialist_due_regard", "section193_ag_specialist_appointment_is_valid", "section193_ag_specialist_due_regard_is_required"},
                "4": {"Section193PresidentialAppointments.valid", "section193_five_presidential_appointment_targets_are_distinct", "section193_all_five_named_appointments_follow_assembly_recommendation", "NationalAssemblyAppointmentRecommendation.valid", "section193_proportional_nomination_and_presidential_appointment"},
                "4.1": {"Section193PresidentialAppointments.valid", "section193_human_rights_commission_is_presidential_appointment_target", "section193_all_five_named_appointments_follow_assembly_recommendation"},
                "4.2": {"Section193PresidentialAppointments.valid", "section193_gender_equality_commission_is_presidential_appointment_target", "section193_all_five_named_appointments_follow_assembly_recommendation"},
                "4.3": {"Section193PresidentialAppointments.valid", "section193_electoral_commission_is_presidential_appointment_target", "section193_all_five_named_appointments_follow_assembly_recommendation"},
                "5": {"NationalAssemblyAppointmentRecommendation.valid", "section193_appointment_thresholds", "section193_proportional_nomination_and_presidential_appointment", "section193_civil_society_involvement_is_permissive"},
                "5.1": {"NationalAssemblyAppointmentRecommendation.valid", "section193_proportional_nomination_and_presidential_appointment", "section193_proportional_committee_nomination_is_required"},
                "5.2": {"NationalAssemblyAppointmentRecommendation.thresholdMet", "section193_appointment_thresholds", "section193_recommendation_without_civil_society_requirement.valid", "section193_commission_member_majority_threshold_is_sufficient", "section193_overcount_does_not_meet_threshold", "section193_zero_member_assembly_does_not_meet_threshold"},
                "5.2.1": {"NationalAssemblyAppointmentRecommendation.thresholdMet", "section193_appointment_thresholds", "section193_recommendation_without_civil_society_requirement.valid", "section193_overcount_does_not_meet_threshold", "section193_zero_member_assembly_does_not_meet_threshold"},
                "5.2.2": {"NationalAssemblyAppointmentRecommendation.thresholdMet", "section193_appointment_thresholds", "section193_commission_member_majority_threshold_is_sufficient", "section193_commission_member_exact_half_is_insufficient"},
                "6": {"NationalAssemblyAppointmentRecommendation.valid", "section193_civil_society_involvement_is_permissive"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 193 clause {row['clause_path']} is missing its appointment or threshold proof set")
        elif row["section"] == "194":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 194 must be MODELLED with removal-ground, Assembly-threshold and presidential-action proofs")
            required_by_clause = {
                "1": {"Chapter9Removal.valid", "section194_removal_grounds_and_finding", "section194_all_three_textual_grounds_are_representable", "section194_resolution_requires_committee_finding", "section194_committee_finding_must_match_ground", "section194_committee_finding_must_be_on_specified_ground"},
                "1.1": {"Chapter9Removal.valid", "section194_all_three_textual_grounds_are_representable"},
                "1.2": {"Chapter9Removal.valid", "section194_removal_grounds_and_finding", "section194_resolution_requires_committee_finding", "section194_committee_finding_must_match_ground", "section194_committee_finding_must_be_on_specified_ground"},
                "1.3": {"Chapter9Removal.valid", "section194_removal_grounds_and_finding", "section194_presidential_removal_is_mandatory_after_resolution", "section194_president_cannot_remove_without_resolution"},
                "2": {"Chapter9Removal.valid", "section194_removal_vote_thresholds", "section194_office_specific_vote_boundaries", "section194_overcount_removal_is_invalid", "section194_zero_member_removal_is_invalid"},
                "2.1": {"Chapter9Removal.valid", "section194_removal_vote_thresholds", "section194_public_protector_two_thirds_witness", "section194_public_protector_below_two_thirds"},
                "2.2": {"Chapter9Removal.valid", "section194_removal_vote_thresholds", "section194_commission_member_majority_witness", "section194_commission_member_not_majority"},
                "3": {"Chapter9Removal.valid", "section194_presidential_suspension_and_removal", "section194_suspension_can_precede_assembly_resolution", "section194_suspension_is_not_compulsory", "section194_presidential_removal_is_mandatory_after_resolution", "section194_president_cannot_remove_without_resolution"},
                "3.1": {"Chapter9Removal.valid", "section194_suspension_can_precede_assembly_resolution", "section194_suspension_is_not_compulsory", "section194_suspension_requires_started_proceedings"},
                "3.2": {"Chapter9Removal.valid", "section194_presidential_suspension_and_removal", "section194_presidential_removal_is_mandatory_after_resolution", "section194_president_cannot_remove_without_resolution"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 194 clause {row['clause_path']} is missing its removal or presidential-action proof set")
        elif row["coverage_class"] != "PARTIAL":
            fail(f"line {line}: Chapter 9 records after Section 194 must remain PARTIAL until their own clause review")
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
    print("Validated all 84 Chapter 9 clauses: 41 modelled, 43 partial; historical-source-only.")


if __name__ == "__main__":
    main()
