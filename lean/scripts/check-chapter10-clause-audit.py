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
        elif row["section"] == "196":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 196 must be MODELLED with clause-specific Commission safeguard, function, appointment, tenure and removal proofs")
            required_by_clause = {
                "1": {"PublicServiceCommissionSafeguards.valid", "section196_complete_safeguards_are_valid", "section196_requires_single_national_commission"},
                "2": {"PublicServiceCommissionSafeguards.valid", "section196_commission_independence_and_impartiality_are_required", "section196_commission_must_act_without_fear_favour_or_prejudice", "section196_commission_must_be_regulated_by_national_legislation"},
                "3": {"PublicServiceCommissionSafeguards.valid", "section196_state_must_assist_and_protect_commission", "section196_interference_with_commission_is_prohibited"},
                "4": {"PublicServiceCommissionFunctions.valid", "section196_complete_core_functions_are_valid", "section196_commission_functions"},
                "4.1": {"section196_commission_must_promote_section195_values", "section196_omits_promotion_function"},
                "4.2": {"section196_commission_must_investigate_monitor_and_evaluate", "section196_omits_investigation_monitoring_evaluation"},
                "4.3": {"section196_commission_must_propose_performance_measures", "section196_omits_performance_measures"},
                "4.4": {"section196_commission_must_give_personnel_directions", "section196_omits_personnel_directions"},
                "4.5": {"section196_commission_must_report_findings_and_compliance", "section196_omits_activity_reporting"},
                "4.6": {"section196_commission_must_investigate_personnel_practices", "section196_omits_practice_investigation"},
                "4.6.1": {"section196_commission_must_investigate_personnel_practices", "section196_commission_must_report_to_relevant_executive_and_legislature", "section196_omits_executive_and_legislature_reporting"},
                "4.6.2": {"section196_commission_must_investigate_grievances_and_recommend_remedies", "section196_omits_employee_grievance_remedies"},
                "4.6.3": {"section196_commission_must_monitor_procedure_adherence", "section196_omits_procedure_monitoring"},
                "4.6.4": {"section196_commission_must_advise_national_and_provincial_organs", "section196_omits_personnel_advice"},
                "4.7": {"section196_additional_statutory_powers_require_act_route", "section196_additional_functions_are_conditional", "section196_prescribed_additional_act_powers_must_be_exercised"},
                "5": {"section196_commission_is_accountable_to_assembly", "section196_commission_not_accountable_countermodel"},
                "6": {"section196_commission_must_report_annually_to_assembly", "section196_provincial_reporting_is_triggered_by_activities", "section196_provincial_activity_requires_annual_report"},
                "6.1": {"section196_commission_must_report_annually_to_assembly", "section196_commission_no_annual_national_report_countermodel"},
                "6.2": {"section196_provincial_reporting_is_triggered_by_activities", "section196_provincial_activity_requires_annual_report", "section196_no_provincial_activities_no_local_report"},
                "7": {"section196_fourteen_member_composition", "section196_complete_composition_is_valid", "section196_wrong_total_commissioner_count", "section196_fourteen_total_commissioners_are_required"},
                "7.1": {"section196_five_national_commissioners_are_required", "section196_five_national_commissioners_require_assembly_approval"},
                "7.2": {"section196_nine_provincial_commissioners_are_required", "section196_each_provincial_premier_nominates_one"},
                "8": {"PublicServiceCommissionAppointment.valid", "section196_appointment_routes", "section196_valid_commissioner_appointments", "section196_appointment_witness_meets_both_majority_routes"},
                "8.1": {"section196_national_appointment_requires_committee_recommendation", "section196_valid_commissioner_appointments"},
                "8.1.1": {"section196_national_appointment_requires_committee_recommendation", "section196_appointment_routes"},
                "8.1.2": {"section196_national_appointment_requires_committee_recommendation", "section196_appointment_routes"},
                "8.2": {"section196_appointment_routes", "section196_appointment_witness_meets_both_majority_routes", "section196_assembly_votes_cannot_exceed_membership"},
                "8.2.1": {"section196_appointment_routes", "section196_appointment_witness_meets_both_majority_routes"},
                "8.2.2": {"section196_appointment_routes", "section196_assembly_votes_cannot_exceed_membership"},
                "9": {"PublicServiceCommissionAppointment.valid", "section196_appointment_routes", "section196_appointment_witness_meets_both_majority_routes"},
                "10": {"PublicServiceCommissionerTenure.valid", "section196_commissioner_eligibility_tenure_and_removal", "section196_commissioner_must_meet_woman_or_man_description", "section196_commissioner_must_be_citizen", "section196_commissioner_must_be_fit_and_proper", "section196_commissioner_must_have_relevant_knowledge_or_experience", "section196_commissioner_term_is_five_years", "section196_commissioner_cannot_serve_three_terms"},
                "10.1": {"section196_commissioner_must_be_citizen"},
                "10.2": {"section196_commissioner_must_be_fit_and_proper", "section196_commissioner_must_have_relevant_knowledge_or_experience"},
                "11": {"section196_removal_requires_one_of_three_findings", "section196_incapacity_is_an_independent_removal_ground", "section196_incompetence_is_an_independent_removal_ground", "section196_removal_requires_relevant_legislative_committee_finding", "section196_removal_resolution_requires_majority", "section196_national_removal_resolution_triggers_presidential_duty"},
                "11.1": {"section196_removal_requires_one_of_three_findings", "section196_incapacity_is_an_independent_removal_ground", "section196_incompetence_is_an_independent_removal_ground"},
                "11.2": {"section196_committee_stage_does_not_itself_remove_commissioner", "section196_removal_requires_relevant_legislative_committee_finding"},
                "11.3": {"section196_removal_resolution_requires_majority", "section196_removal_votes_cannot_exceed_legislature_membership"},
                "12": {"section196_national_removal_resolution_triggers_presidential_duty", "section196_provincial_removal_notification_triggers_presidential_duty"},
                "12.1": {"section196_national_removal_resolution_triggers_presidential_duty"},
                "12.2": {"section196_provincial_removal_notification_triggers_presidential_duty", "section196_provincial_removal_duty_requires_written_notification"},
                "13": {"PublicServiceCommissionProvincialExercise.valid", "section196_13_requires_national_legislation", "section196_13_authority_does_not_compel_exercise"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 196 clause {row['clause_path']} is missing its clause-specific Commission or commissioner proof set")
        elif row["section"] == "197":
            if row["coverage_class"] != "MODELLED":
                fail(f"line {line}: Section 197 must be MODELLED with clause-specific public-service, political-neutrality and provincial-responsibility proofs")
            required_by_clause = {
                "1": {"PublicServiceEmployment.compliant", "section197_public_service_employment", "section197_complete_public_service_employment_is_compliant", "section197_public_service_must_exist_for_republic", "section197_public_service_function_must_follow_national_legislation", "section197_public_service_structure_must_follow_national_legislation", "section197_public_service_must_execute_lawful_policy"},
                "2": {"PublicServiceEmployment.compliant", "section197_public_service_employment", "section197_employment_conditions_require_national_legislation", "section197_employees_are_entitled_to_fair_pension", "section197_fair_pension_must_be_legislatively_regulated"},
                "3": {"PublicServicePoliticalNeutralityAndProvincialControl.valid", "section197_political_neutrality_and_provincial_control", "section197_complete_political_neutrality_and_provincial_control_is_valid", "section197_no_employee_favoured_for_political_support", "section197_no_employee_prejudiced_for_political_support"},
                "4": {"PublicServicePoliticalNeutralityAndProvincialControl.valid", "section197_political_neutrality_and_provincial_control", "section197_complete_political_neutrality_and_provincial_control_is_valid", "section197_provincial_government_responsible_for_recruitment", "section197_provincial_government_responsible_for_appointment", "section197_provincial_government_responsible_for_promotion", "section197_provincial_government_responsible_for_transfer", "section197_provincial_government_responsible_for_dismissal", "section197_provincial_responsibility_is_confined_to_its_administration", "section197_provincial_responsibility_requires_uniform_norms"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: Section 197 clause {row['clause_path']} is missing its public-service or provincial-responsibility proof set")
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
    modelled = sum(row["coverage_class"] == "MODELLED" for row in audit)
    partial = sum(row["coverage_class"] == "PARTIAL" for row in audit)
    print(f"Validated all 63 Chapter 10 clauses: {modelled} modelled, {partial} partial; historical-source-only.")


if __name__ == "__main__":
    main()
