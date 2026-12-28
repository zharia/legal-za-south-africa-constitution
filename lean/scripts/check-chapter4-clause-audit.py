#!/usr/bin/env python3
"""Validate the 320-record Chapter 4 clause audit against source and Lean declarations."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER4_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
SOURCE = ROOT.parent / "en" / "04.md"
LEAN = ROOT / "SouthAfricaConstitution" / "Parliament.lean"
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
    raise SystemExit(f"Chapter 4 clause audit validation failed: {message}")


def main() -> None:
    audit = read_tsv(AUDIT)
    indexed = [
        row for row in read_tsv(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and int(row["section"]) in tuple(range(42, 83))
    ]
    unnumbered_audit = [
        row for row in audit
        if (
            row["section"] == "67" and row["clause_path"] == "1"
            and row["source_line_start"] == "295" and row["source_line_end"] == "295"
        ) or (
            row["section"] == "81" and row["clause_path"] == "text"
            and row["source_line_start"] == "513" and row["source_line_end"] == "513"
        ) or (
            row["section"] == "82" and row["clause_path"] == "text"
            and row["source_line_start"] == "517" and row["source_line_end"] == "517"
        )
    ]
    numbered_audit_count = len(audit) - len(unnumbered_audit)
    if len(indexed) != 320 or numbered_audit_count != 320 or len(unnumbered_audit) != 3:
        fail(
            "expected 320 indexed and audited numbered clauses plus unnumbered "
            "sections 67, 81 and 82; found "
            f"{len(indexed)} indexed, {numbered_audit_count} numbered audit rows "
            f"and {len(unnumbered_audit)} unnumbered rows"
        )
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match the required schema")

    index_by_key = {(r["section"], r["line_start"]): r for r in indexed}
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    lean_text = LEAN.read_text(encoding="utf-8")
    seen: set[tuple[str, str]] = set()

    for line, row in enumerate(audit, start=2):
        if row in unnumbered_audit:
            if row["coverage_class"] != "MODELLED" or row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
                fail(f"line {line}: reconciled unnumbered provisions must retain modelled/historical status")
            if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
                fail(f"line {line}: unnumbered provision rule and limitations are mandatory")
            declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
            if row["section"] == "67":
                if row["source_file"] != "en/04.md" or "Not more than ten part-time representatives" not in source_lines[294]:
                    fail(f"line {line}: section 67 audit row must point to its unnumbered source provision")
                required = {
                    "Section67UniversalLocalGovernmentParticipation",
                    "Section67UniversalLocalGovernmentParticipation.compliant",
                    "section67_every_designated_representative_is_part_time_and_non_voting",
                    "section67_total_representatives_never_exceed_ten",
                    "Section67ParticipationExercise",
                    "Section67ParticipationExercise.compliant",
                    "section67_actual_participation_requires_necessity",
                    "section67_participation_without_necessity_countermodel",
                    "section67_participation_without_necessity_is_noncompliant",
                    "section67_no_participation_countermodel",
                    "section67_nonexercise_of_participation_is_compliant",
                    "section67_necessary_participation_witness",
                    "section67_necessary_participation_witness_is_compliant",
                    "section67_voting_countermodel",
                    "section67_representative_cannot_vote",
                }
                if not required.issubset(set(declarations)):
                    fail(f"line {line}: section 67 must universally enforce its cap, designation and non-voting rule")
            elif row["section"] == "81":
                if row["source_file"] != "en/04.md" or "A Bill assented to and signed by the President becomes an Act of Parliament" not in source_lines[512]:
                    fail(f"line {line}: section 81 audit row must point to the unnumbered publication/commencement provision")
                required = {
                    "ActCommencement",
                    "ActCommencement.effective",
                    "section81_commencement_date_is_publication_or_act_date",
                    "section81_unrelated_commencement_date_countermodel",
                    "section81_unrelated_commencement_date_is_invalid",
                    "section81_act_determined_commencement_witness",
                    "section81_act_determined_commencement_is_valid",
                    "ActCommencement.becomesAct",
                    "section81_assent_and_signature_create_act",
                    "section81_publication_commencement_witness",
                    "section81_publication_commencement_is_valid",
                    "section81_late_publication_countermodel",
                    "section81_prompt_publication_is_required",
                }
                if not required.issubset(set(declarations)):
                    fail(f"line {line}: section 81 must bind commencement to publication or the Act-determined date")
            elif row["section"] == "82":
                if row["source_file"] != "en/04.md" or "The signed copy of an Act of Parliament is conclusive evidence" not in source_lines[516]:
                    fail(f"line {line}: section 82 audit row must point to the unnumbered safekeeping provision")
                required = {
                    "ParliamentaryActSafekeeping",
                    "ParliamentaryActSafekeeping.valid",
                    "section82_requires_constitutional_court_custody",
                    "section82_signed_copy_is_conclusive_evidence",
                    "section82_nonconclusive_signed_copy_countermodel",
                    "section82_nonconclusive_signed_copy_is_invalid",
                    "section82_wrong_custodian_countermodel",
                    "section82_wrong_custodian_is_invalid",
                    "section82_valid_safekeeping_witness",
                    "section82_valid_safekeeping_is_compliant",
                }
                if not required.issubset(set(declarations)):
                    fail(f"line {line}: section 82 must preserve conclusive evidence and Constitutional Court custody")
            continue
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
            fail(f"line {line}: source range outside en/04.md")
        if row["source_file"] != "en/04.md":
            fail(f"line {line}: unexpected source file")
        expected_class = "MODELLED" if row["section"] in {"42", "43", "44", "45", "46", "47", "49", "50", "51", "53", "58", "63", "77", "78", "79", "80"} or (row["section"] == "76" and row["clause_path"] in {"1", "1.1", "1.1.1", "1.1.2", "1.1.3", "1.2", "1.3", "1.4", "1.4.1", "1.4.2", "1.4.3", "1.5", "1.6", "1.7", "1.8", "1.9", "1.10", "1.11", "2", "2.1", "2.1.1", "2.1.2", "2.1.3", "2.2", "2.3", "2.4", "2.4.1", "2.4.2", "2.4.3", "2.5", "2.6", "2.7", "2.8", "2.9", "3", "3.1", "3.2", "3.3", "3.4", "3.5", "3.6", "4", "4.1", "4.2", "5", "5.1", "5.2", "5.2.1", "5.2.2", "6"}) or (row["section"] == "64" and row["clause_path"] in {"6", "7"}) or (row["section"] == "65" and row["clause_path"] in {"1", "1.1", "1.2", "2"}) or (row["section"] == "66" and row["clause_path"] in {"1", "2"}) or (row["section"] == "68" and row["clause_path"] in {"1.1", "1.2"}) or (row["section"] == "69" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4"}) or (row["section"] == "70" and row["clause_path"] in {"1.1", "1.2", "2.1", "2.2", "2.3"}) or (row["section"] == "71" and row["clause_path"] in {"1.1", "1.2.1", "1.2.2", "2", "3"}) or (row["section"] == "72" and row["clause_path"] in {"1.1", "1.2", "1.2.1", "1.2.2", "2"}) or (row["section"] == "73" and row["clause_path"] in {"1", "2", "2.1", "2.2", "3", "4", "5"}) or (row["section"] == "74" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "3", "3.1", "3.2", "3.2.1", "3.2.2", "3.2.3", "4", "5", "5.1", "5.2", "5.3", "6", "6.1", "6.2", "7", "7.1", "7.2", "8", "9"}) or (row["section"] == "75" and row["clause_path"] in {"1", "1.1", "1.1.1", "1.1.2", "1.1.3", "1.2", "1.3", "1.3.1", "1.3.2", "1.4", "2", "2.1", "2.2", "2.3"}) or (row["section"] == "52" and row["clause_path"] in {"1", "2", "3", "4", "5"}) or (row["section"] == "55" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "2.2.1", "2.2.2"}) or (row["section"] == "56" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4"}) or (row["section"] == "57" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "2.3", "2.4"}) or (row["section"] == "59" and row["clause_path"] in {"1", "1.1", "1.2", "1.2.1", "1.2.2", "2"}) or (row["section"] == "60" and row["clause_path"] in {"1", "2", "2.1", "2.1.1", "2.1.2", "2.2", "3"}) or (row["section"] == "61" and row["clause_path"] in {"1", "2", "2.1", "2.1.1", "2.1.2", "2.2", "3", "4"}) or (row["section"] == "62" and row["clause_path"] in {"1", "2", "3", "3.1", "3.2", "4", "4.1", "4.2", "4.3", "4.4", "4.5", "5", "6"}) or (row["section"] == "64" and row["clause_path"] in {"1", "2", "3", "4", "5", "6", "7"}) or (row["section"] == "68" and row["clause_path"] in {"1", "1.1", "1.2"}) or (row["section"] == "70" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "2.3"}) or (row["section"] == "71" and row["clause_path"] in {"1", "1.1", "1.2", "1.2.1", "1.2.2", "2", "3"}) or (row["section"] == "72" and row["clause_path"] in {"1", "1.1", "1.2", "1.2.1", "1.2.2", "2"}) else "PARTIAL"
        if row["coverage_class"] != expected_class:
            fail(f"line {line}: Chapter 4 coverage class differs from the source-bounded model status")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {line}: audit must not claim current-law currency")
        if not row["operative_rule_assessment"].strip() or not row["unresolved_gap"].strip():
            fail(f"line {line}: operative rule and limitations are mandatory")
        declarations = [d.strip() for d in row["lean_declarations"].split(";") if d.strip()]
        chapter4_required = {
            ("61", "2"): {"Section61PostElectionAllocation.valid", "section61_2a_allocation_is_due_within_30_days", "Section61ParagraphBSourceRecord.valid", "section61_2b_pinned_source_records_omission"},
            ("61", "2.2"): {"Section61ParagraphBSourceRecord.valid", "section61_2b_pinned_source_records_omission"},
            ("62", "1"): {"Section62PermanentDelegateEligibility.valid", "section62_1_nomination_requires_legislature_eligibility"},
            ("62", "2"): {"Section62LegislatureMembershipCessation.valid", "section62_2_appointment_terminates_legislature_membership"},
            ("62", "3"): {"Section62PermanentDelegateTerm.valid", "section62_3a_term_expires_before_first_new_legislature_sitting", "Section62ParagraphBSourceRecord.valid", "section62_3b_pinned_source_records_omission"},
            ("62", "3.1"): {"Section62PermanentDelegateTerm.valid", "section62_3a_term_expires_before_first_new_legislature_sitting"},
            ("62", "3.2"): {"Section62ParagraphBSourceRecord.valid", "section62_3b_pinned_source_records_omission"},
            ("62", "4"): {"Section62UniversalPermanentDelegateCessation.compliant", "section62_4_every_ground_terminates_the_delegate", "section62_4_the_clause_does_not_exclude_other_cessation_grounds"},
            ("62", "4.1"): {"section62_4_1_nonappointment_eligibility_loss_causes_cessation", "section62_4_appointment_caused_eligibility_loss_is_not_a_ground"},
            ("62", "4.2"): {"section62_4_2_cabinet_membership_causes_cessation"},
            ("62", "4.3"): {"section62_4_3_confidence_loss_and_recall_cause_cessation"},
            ("62", "4.4"): {"section62_4_4_party_loss_and_recall_cause_cessation", "section62_4_party_membership_loss_without_recall_is_not_a_listed_ground"},
            ("62", "4.5"): {"section62_4_5_rule_qualified_absence_causes_cessation", "section62_4_absence_without_rule_is_not_a_listed_ground"},
            ("62", "5"): {"Section62PermanentDelegateVacancy.valid", "section62_5_vacancies_are_filled_under_national_legislation"},
            ("62", "6"): {"Section62UniversalPermanentDelegateOath.compliant", "section62_6_every_permanent_delegate_takes_oath_before_functions", "section62_6_late_oath_is_not_compliant"},
            ("64", "1"): {"Section64UniversalPresidingOfficerElection.compliant", "section64_1_every_presiding_office_is_filled_by_a_delegate", "section64_1_three_presiding_officers_are_distinct"},
            ("64", "2"): {"Section64UniversalFiveYearTerms.compliant", "section64_2_chairperson_term_is_earlier_of_five_years_or_delegate_expiry", "section64_2_deputy_term_is_earlier_of_five_years_or_delegate_expiry"},
            ("64", "3"): {"Section64RotatingDeputyCycle.compliant", "section64_3_each_rotating_deputy_term_is_one_year", "section64_3_each_successor_is_from_another_province", "section64_3_every_province_appears_in_the_rotation"},
            ("64", "4"): {"Section64ElectionPresidingAuthority.valid", "section64_4_presiding_authority_for_elections"},
            ("64", "5"): {"Section64Schedule3ElectionProcedure.valid", "section64_5_elections_follow_schedule3_part_a"},
            ("68", "1"): {"Section68LegislativePowers.valid", "Section68UniversalConsiderationPowers.compliant", "Section68UniversalInitiationPreparation.compliant", "section68_1_a_every_item_before_council_has_all_five_powers", "section68_1_b_schedule4_and_section76_3_routes_preserve_money_bill_exclusion"},
            ("70", "1"): {"Section70InternalControlAuthority.compliant", "Section70RuleMakingAuthority.compliant", "section70_1_a_internal_control_authority_is_not_compulsory_exercise", "section70_1_b_any_rules_made_must_have_all_five_due_regards"},
            ("70", "2"): {"Section70UniversalCommitteeRules.compliant", "Section70UniversalProvinceParticipation.compliant", "Section70UniversalMinorityParticipation.compliant", "section70_2_rules_provide_for_committees_provinces_and_minority_parties"},
            ("71", "1"): {"Section71UniversalPrivilege.compliant", "section71_1_every_protected_person_has_speech_freedom", "section71_1_every_protected_person_has_material_immunity", "section71_1_every_protected_person_has_derivative_immunity"},
            ("71", "1.2"): {"Section71UniversalPrivilege.compliant", "section71_1_every_protected_person_has_material_immunity", "section71_1_every_protected_person_has_derivative_immunity"},
            ("72", "1"): {"Section72UniversalPublicProcess.compliant", "section72_1_every_council_and_committee_process_facilitates_involvement", "section72_1_every_council_business_process_is_open", "section72_1_every_council_and_committee_sitting_is_public", "Section72AccessMeasureExercise.valid", "section72_1_b_access_measure_is_permissive"},
        }
        required = chapter4_required.get((row["section"], row["clause_path"]), set())
        if required and not required.issubset(set(declarations)):
            fail(f"line {line}: clause lacks its exact constitutional source-proof set")
        if row["section"] == "42":
            required_by_clause = {
                "1": {"parliament_has_two_houses", "parliament_every_house_is_listed", "parliament_houses_are_distinct"},
                "1.1": {"parliament_every_house_is_listed"},
                "1.2": {"parliament_every_house_is_listed"},
                "2": {"ParliamentLegislativeParticipation.valid", "section42_2_requires_national_assembly_participation", "section42_2_requires_ncop_participation"},
                "3": {"NationalAssemblyMandate.valid", "section42_3_is_elected", "section42_3_represents_people", "section42_3_ensures_government_by_people", "section42_3_chooses_president", "section42_3_provides_national_public_forum", "section42_3_passes_legislation", "section42_3_scrutinises_and_oversees_executive"},
                "4": {"NCOPMandate.valid", "section42_4_represents_provinces", "section42_4_provincial_interests_taken_into_account_nationally", "section42_4_participates_in_national_legislative_process", "section42_4_provides_forum_on_provincial_issues", "section42_4_listed_means_are_qualified_mainly"},
                "5": {"PresidentialExtraordinarySummoning.valid", "section42_5_preserves_permissive_may", "section42_5_nonexercise_is_constitutionally_permitted"},
                "6": {"ParliamentSeatDetermination.valid", "section42_6_cape_town_is_constitutional_seat", "section42_6_alternative_seat_route_requires_act_and_both_cross_references", "section42_6_alternative_seat_excludes_cape_town", "section42_6_conflicting_seat_is_not_valid"},
            }
            if not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 42 clause lacks its exact House, mandate or summoning/seat rule")
        if row["section"] == "43":
            required_by_clause = {
                "1": {
                    "legislative_authority_has_three_spheres",
                    "section43_every_sphere_has_its_constitutional_institution",
                    "section43_every_legislative_institution_is_allocated",
                    "section43_allocation_pairs_are_duplicate_free",
                    "section43_each_sphere_has_exactly_one_legislative_institution",
                    "section43_each_institution_is_vested_in_exactly_one_sphere",
                    "LegislativeCompetenceReference",
                    "section43_cross_reference_catalogue_has_three_entries",
                    "section43_national_authority_cross_reference_section44",
                    "section43_provincial_authority_cross_reference_section104",
                    "section43_local_authority_cross_reference_section156",
                    "section43_cross_reference_pairs_are_duplicate_free",
                },
                "1.1": {"section43_every_sphere_has_its_constitutional_institution", "section43_each_sphere_has_exactly_one_legislative_institution", "section43_national_authority_cross_reference_section44"},
                "1.2": {"section43_every_sphere_has_its_constitutional_institution", "section43_each_sphere_has_exactly_one_legislative_institution", "section43_provincial_authority_cross_reference_section104"},
                "1.3": {"section43_every_sphere_has_its_constitutional_institution", "section43_each_sphere_has_exactly_one_legislative_institution", "section43_local_authority_cross_reference_section156"},
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 43 clause lacks its sphere/institution allocation or competence cross-reference proof")
        if row["section"] == "44":
            required_by_clause = {
                "1": {"NationalAssemblySection44Powers.valid", "NCOPSection44Powers.valid"},
                "1.1": {"NationalAssemblySection44Powers.valid"},
                "1.1.1": {"section44_1_1_assembly_may_amend_constitution"},
                "1.1.2": {"section44_1_2_assembly_legislative_power_is_schedule_qualified", "section44_1_2_includes_schedule4_functional_areas", "section44_1_2_excludes_schedule5_subject_to_subsection2"},
                "1.1.3": {"section44_1_3_assignment_excludes_amendment_power", "section44_1_3_amendment_power_assignment_is_invalid"},
                "1.2": {"NCOPSection44Powers.valid"},
                "1.2.1": {"section44_1_4_ncop_participates_under_section74"},
                "1.2.2": {"section44_1_5_ncop_passes_section76_legislation"},
                "1.2.3": {"section44_1_6_ncop_considers_section75_legislation"},
                "2": {"ParliamentSchedule5Intervention.valid", "section44_every_schedule5_intervention_ground_is_listed", "section44_2_preserves_permissive_may", "section44_2_is_limited_to_schedule5_matter", "section44_2_requires_section76_1_route", "section44_2_requires_necessity", "section44_2_schedule5_subject_cannot_be_omitted", "section44_2_section76_1_route_cannot_be_omitted", "section44_2_necessity_cannot_be_omitted", "section44_2_fifth_ground_requirements_cannot_be_omitted"},
                "2.1": {"section44_every_schedule5_intervention_ground_is_listed", "section44_has_five_schedule5_intervention_grounds"},
                "2.2": {"section44_every_schedule5_intervention_ground_is_listed"},
                "2.3": {"section44_every_schedule5_intervention_ground_is_listed"},
                "2.4": {"section44_every_schedule5_intervention_ground_is_listed"},
                "2.5": {"section44_2_fifth_ground_requires_unreasonable_prejudicial_action"},
                "3": {"Section44Schedule4IncidentalLegislation.valid", "section44_3_basis_is_one_of_the_two_alternatives", "section44_3_reasonably_necessary_alternative_is_sufficient", "section44_3_incidental_alternative_is_sufficient"},
                "4": {"ParliamentSection44ConstitutionalConstraint.valid", "section44_4_parliament_bound_only_by_constitution", "section44_4_parliament_must_act_in_accordance", "section44_4_parliament_must_act_within_constitutional_limits", "section44_4_no_exercise_does_not_trigger_exercise_conditions"},
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 44 clause lacks its House-specific powers, Schedule 5 constraints, Schedule 4 alternatives or constitutional-limit proof")
        if row["section"] == "66" and row["clause_path"] == "2":
            required = {
                "Section66UniversalAttendancePower",
                "Section66UniversalAttendancePower.compliant",
                "section66_2_every_listed_actor_and_venue_is_within_attendance_power",
                "section66_2_unnamed_actor_requirement_countermodel",
                "section66_2_unnamed_actor_cannot_be_required",
                "section66_2_no_requirement_countermodel",
                "section66_2_nonexercise_of_attendance_power_is_compliant",
                "section66_2_valid_attendance_requirement_witness",
                "section66_2_valid_attendance_requirement_is_compliant",
                "section66_2_nonmeeting_requirement_countermodel",
                "section66_2_nonmeeting_requirement_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 66(2) must preserve the discretionary power and constrain every actual attendance requirement")
        if row["section"] == "52" and row["clause_path"] == "3":
            required = {
                "Section52Schedule3Procedure",
                "Section52Schedule3Procedure.valid",
                "section52_3_schedule3_part_a_applies",
                "section52_3_schedule3_application_witness",
                "section52_3_schedule3_application_is_compliant",
                "section52_3_speaker_schedule_omission_countermodel",
                "section52_3_speaker_schedule_omission_is_invalid",
                "section52_3_deputy_schedule_omission_countermodel",
                "section52_3_deputy_schedule_omission_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 52(3) must apply Schedule 3 Part A to both elections")
        if row["section"] == "52" and row["clause_path"] == "4":
            required = {
                "Section52RemovalOfPresidingOfficer",
                "section52_4_removal_requires_majority_presence",
                "section52_4_half_membership_countermodel",
                "section52_4_half_membership_quorum_is_invalid",
                "section52_4_minimum_majority_presence_witness",
                "section52_4_minimum_majority_presence_is_compliant",
                "section52_4_no_resolution_low_attendance_witness",
                "section52_4_no_resolution_does_not_trigger_presence_threshold",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 52(4) must enforce a majority of total membership present")
        if row["section"] == "52" and row["clause_path"] == "5":
            required = {
                "Section52AdditionalPresidingOfficers",
                "Section52AdditionalPresidingOfficers.valid",
                "section52_5_additional_presiding_officers",
                "section52_5_no_additional_officers_countermodel",
                "section52_5_nonexercise_is_permitted",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 52(5) must preserve permissive election of additional presiding officers")
        if row["section"] == "49" and row["clause_path"] == "3":
            required = {
                "section49_3_late_result_requires_polling_within_90_days",
                "section49_3_court_set_aside_requires_polling_within_90_days",
                "section49_3_late_result_deadline_countermodel",
                "section49_3_late_result_over_90_days_is_invalid",
                "section49_3_court_set_aside_deadline_countermodel",
                "section49_3_court_set_aside_over_90_days_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 49(3) must keep each alternative election trigger on its own 90-day clock")
        if row["section"] == "49" and row["clause_path"] == "4":
            required = {
                "section49_4_assembly_competence_starts_on_dissolution_or_expiry",
                "section49_4_delayed_caretaker_start_countermodel",
                "section49_4_delayed_caretaker_start_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 49(4) must start caretaker competence on the dissolution/expiry day")
        if row["section"] == "51" and row["clause_path"] == "1":
            required = {
                "section51_1_first_sitting_within_fourteen_days",
                "section51_1_first_sitting_after_fourteen_days_is_invalid",
                "section51_1_fourteenth_day_boundary_witness",
                "section51_1_fourteenth_day_boundary_is_compliant",
                "section51_1_missing_chief_justice_determination_countermodel",
                "section51_1_chief_justice_determination_is_required",
                "section51_1_assembly_determines_later_sittings_and_recess",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 51(1) must prove the 14-day boundary and independent Chief Justice/Assembly allocations")
        if row["section"] == "51" and row["clause_path"] == "3":
            required = {
                "section51_3_missing_rules_countermodel",
                "section51_3_alternative_venue_without_rules_is_invalid",
                "section51_3_missing_ground_countermodel",
                "section51_3_alternative_venue_without_ground_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 51(3) must enforce the ground and rule-provision conditions independently")
        if row["section"] == "51" and row["clause_path"] == "2":
            required = {
                "Section51ExtraordinarySitting",
                "Section51ExtraordinarySitting.valid",
                "section51_2_presidential_extraordinary_sitting",
                "section51_2_no_summons_countermodel",
                "section51_2_nonexercise_is_permitted",
                "section51_2_wrong_purpose_countermodel",
                "section51_2_wrong_purpose_is_not_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 51(2) must preserve permissive authority and conditional exercise limits")
        if row["section"] == "50":
            required_by_clause = {
                "1": {"Section50PresidentialDissolution.hasMajorityOfTotalMembership", "section50_1_majority_is_measured_against_total_membership", "section50_1_early_resolution_countermodel", "section50_1_half_membership_countermodel"},
                "1.1": {"section50_1_majority_is_measured_against_total_membership", "section50_1_half_membership_countermodel", "section50_1_half_membership_is_not_a_majority"},
                "1.2": {"section50_1_early_resolution_countermodel", "section50_1_early_resolution_does_not_trigger_mandatory_dissolution"},
                "2": {"section50_2_vacancy_without_30_day_failure_countermodel", "section50_2_vacancy_alone_does_not_trigger_mandatory_dissolution"},
                "2.1": {"section50_2_vacancy_without_30_day_failure_countermodel"},
                "2.2": {"section50_2_vacancy_alone_does_not_trigger_mandatory_dissolution"},
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 50 must preserve cumulative dissolution triggers and distinguish absent-trigger cases")
        if row["section"] == "63" and row["clause_path"] == "1":
            required = {
                "Section63SittingSchedule",
                "Section63SittingSchedule.valid",
                "section63_1_council_has_sitting_calendar_discretion",
                "section63_1_no_schedule_determination_countermodel",
                "section63_1_non_exercise_of_discretion_is_compliant",
                "section63_1_sitting_schedule_exercise_witness",
                "section63_1_authorised_schedule_exercise_is_valid",
                "section63_1_unauthorised_calendar_exercise_countermodel",
                "section63_1_unauthorised_calendar_exercise_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 63(1) must preserve discretionary, non-compulsory Council scheduling authority")
        if row["section"] == "63" and row["clause_path"] == "2":
            required = {
                "Section63ExtraordinarySitting",
                "Section63ExtraordinarySitting.valid",
                "section63_2_president_may_summon_extraordinary_sitting",
                "section63_2_no_extraordinary_sitting_countermodel",
                "section63_2_non_exercise_of_summoning_power_is_compliant",
                "section63_2_presidential_extraordinary_sitting_witness",
                "section63_2_presidential_extraordinary_sitting_is_valid",
                "section63_2_non_presidential_summoning_countermodel",
                "section63_2_non_presidential_summoning_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 63(2) must preserve discretionary presidential summoning authority")
        if row["section"] == "63" and row["clause_path"] == "3":
            required = {
                "Section63UniversalOffsiteSitting",
                "Section63UniversalOffsiteSitting.compliant",
                "section63_3_every_offsite_sitting_has_ground_and_rule",
                "section63_3_offsite_without_ground_countermodel",
                "section63_3_offsite_without_ground_is_noncompliant",
                "section63_3_offsite_without_rule_countermodel",
                "section63_3_offsite_without_rule_is_noncompliant",
                "section63_3_compliant_offsite_sitting_witness",
                "section63_3_compliant_offsite_sitting_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 63(3) must universally enforce the ground and Council-rules conditions")
        if row["section"] == "65" and row["clause_path"] == "1":
            required = {
                "Section65DecisionFramework",
                "Section65DecisionFramework.ordinaryRuleCompliant",
                "Section65DecisionFramework.compliant",
                "Section65DecisionFramework.questionAgreed",
                "section65_1_exception_uses_constitutional_rule",
                "section65_1_ordinary_rule_requires_five_votes",
                "section65_1_constitutional_exception_countermodel",
                "section65_1_exception_does_not_require_ordinary_five_vote_rule",
                "section65_1_five_supporters_boundary_witness",
                "section65_1_five_supporters_witness_is_valid",
                "section65_1_exactly_five_provinces_pass",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 65(1) must distinguish constitutional exceptions from the ordinary five-of-nine rule")
        if row["section"] == "64" and row["clause_path"] == "6":
            required = {
                "Section64RemovalPower",
                "Section64RemovalPower.valid",
                "section64_6_council_may_remove_presiding_officers",
                "section64_6_no_removal_countermodel",
                "section64_6_non_exercise_of_removal_power_is_compliant",
                "section64_6_authorised_removal_witness",
                "section64_6_authorised_removal_is_valid",
                "section64_6_unauthorised_removal_countermodel",
                "section64_6_unauthorised_removal_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 64(6) must preserve discretionary removal power without compelling its exercise")
        if row["section"] == "64" and row["clause_path"] == "7":
            required = {
                "Section64AdditionalPresidingOfficers",
                "Section64AdditionalPresidingOfficers.valid",
                "section64_7_additional_presiding_officers_are_rule_bound",
                "section64_7_no_additional_officer_elected_countermodel",
                "section64_7_non_exercise_of_additional_election_power_is_compliant",
                "section64_7_rule_compliant_additional_officer_witness",
                "section64_7_rule_compliant_additional_officer_is_valid",
                "section64_7_election_without_rules_countermodel",
                "section64_7_election_without_rules_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 64(7) must preserve conditional, discretionary additional-officer election")
        if row["section"] == "67" and row["clause_path"] == "1":
            required = {
                "Section67ParticipationExercise",
                "Section67ParticipationExercise.compliant",
                "section67_actual_participation_requires_necessity",
                "section67_participation_without_necessity_countermodel",
                "section67_participation_without_necessity_is_noncompliant",
                "section67_no_participation_countermodel",
                "section67_nonexercise_of_participation_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 67 must condition actual participation on necessity without compelling participation")
        if row["section"] == "68" and row["clause_path"] == "1.1":
            required = {
                "Section68UniversalConsiderationPowers",
                "Section68UniversalConsiderationPowers.compliant",
                "section68_1_a_every_item_before_council_has_all_five_powers",
                "Section68PowerExercise",
                "Section68PowerExercise.valid",
                "section68_1_a_nonexercise_is_not_a_breach",
                "section68_1_a_five_powers_witness",
                "section68_1_a_five_powers_witness_is_compliant",
                "section68_1_a_no_consider_countermodel",
                "section68_1_a_consider_power_is_required",
                "section68_1_a_no_pass_countermodel",
                "section68_1_a_pass_power_is_required",
                "section68_1_a_no_amend_countermodel",
                "section68_1_a_amend_power_is_required",
                "section68_1_a_no_propose_amendments_countermodel",
                "section68_1_a_propose_amendments_power_is_required",
                "section68_1_a_no_reject_countermodel",
                "section68_1_a_reject_power_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 68(1)(a) must preserve five distinct permissive powers")
        if row["section"] == "68" and row["clause_path"] == "1.2":
            required = {
                "Section68UniversalInitiationPreparation",
                "Section68UniversalInitiationPreparation.compliant",
                "section68_1_b_schedule4_and_section76_3_routes_preserve_money_bill_exclusion",
                "section68_1_b_money_bills_are_never_initiated_or_prepared",
                "section68_1_b_schedule4_witness",
                "section68_1_b_schedule4_witness_is_compliant",
                "section68_1_b_section76_3_witness",
                "section68_1_b_section76_3_witness_is_compliant",
                "section68_1_b_money_bill_initiation_countermodel",
                "section68_1_b_money_bill_initiation_is_forbidden",
                "section68_1_b_money_bill_preparation_countermodel",
                "section68_1_b_money_bill_preparation_is_forbidden",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 68(1)(b) must preserve both routes and the money-Bill exclusion")
        if row["section"] == "69" and row["clause_path"] == "1":
            required = {
                "Section69EvidenceAndInformation",
                "Section69EvidenceAndInformation.valid",
                "section69_1_evidence_and_information_powers",
                "Section69UniversalEvidencePowers",
                "Section69UniversalEvidencePowers.compliant",
                "section69_1_all_evidence_powers_witness",
                "section69_1_all_evidence_powers_witness_is_compliant",
                "Section69PowerExercise",
                "Section69PowerExercise.valid",
                "section69_1_permissive_powers_need_not_be_exercised",
                "Section69UniversalCompulsion",
                "Section69UniversalCompulsion.compliant",
                "section69_1_c_lawful_compulsion_witness",
                "section69_1_c_lawful_compulsion_witness_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 69(1) must preserve all evidence powers, limits and permissive exercise")
        if row["section"] == "69" and row["clause_path"] == "1.3":
            required = {
                "Section69UniversalCompulsion",
                "Section69UniversalCompulsion.compliant",
                "section69_1_c_every_compulsion_has_target_prior_requirement_and_legal_basis",
                "section69_1_c_compulsion_without_legal_basis_countermodel",
                "section69_1_c_compulsion_without_legal_basis_is_noncompliant",
                "section69_1_c_compulsion_without_prior_requirement_countermodel",
                "section69_1_c_compulsion_without_prior_requirement_is_noncompliant",
                "section69_1_c_no_compulsion_exercised_countermodel",
                "section69_1_c_non_exercise_of_compulsion_is_compliant",
                "section69_1_c_lawful_compulsion_witness",
                "section69_1_c_lawful_compulsion_witness_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 69(1)(c) must constrain each compulsion to a prior requirement and legal authority")
        if row["section"] == "64" and row["clause_path"] == "3":
            required = {
                "Section64RotatingDeputyCycle",
                "Section64RotatingDeputyCycle.compliant",
                "section64_3_each_rotating_deputy_term_is_one_year",
                "section64_3_each_successor_is_from_another_province",
                "section64_3_every_province_appears_in_the_rotation",
                "section64_3_same_province_successor_countermodel",
                "section64_3_same_province_successor_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 64(3) must universally model one-year provincial rotation")
        if row["section"] == "64" and row["clause_path"] == "2":
            required = {
                "Section64PresidingTermEnd",
                "Section64UniversalFiveYearTerms",
                "Section64UniversalFiveYearTerms.compliant",
                "section64_2_chairperson_term_is_earlier_of_five_years_or_delegate_expiry",
                "section64_2_deputy_term_is_earlier_of_five_years_or_delegate_expiry",
                "section64_2_office_cannot_outlive_delegate_term",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 64(2) must cap both terms at the earlier delegate expiry")
        if row["section"] == "64" and row["clause_path"] == "1":
            required = {
                "Section64PresidingOffice",
                "Section64UniversalPresidingOfficerElection",
                "Section64UniversalPresidingOfficerElection.compliant",
                "section64_1_every_presiding_office_is_filled_by_a_delegate",
                "section64_1_three_presiding_officers_are_distinct",
                "section64_1_duplicate_presiding_officer_countermodel",
                "section64_1_duplicate_presiding_officer_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 64(1) must elect three distinct delegate presiding officers")
        if row["section"] == "65" and row["clause_path"] == "1.1":
            required = {
                "Section65UniversalProvincialVoting",
                "Section65UniversalProvincialVoting.valid",
                "section65_1_every_province_casts_one_vote_through_its_delegation_head",
                "section65_1_five_supporters_boundary_witness",
                "section65_1_five_supporters_witness_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 65(1)(a) must universally cover every provincial vote")
        if row["section"] == "65" and row["clause_path"] == "1.2":
            required = {
                "Section65UniversalProvincialVoting.supportingProvinceCount",
                "Section65UniversalProvincialVoting.passed",
                "section65_1_question_passes_only_with_five_supporting_provinces",
                "section65_1_four_supporters_countermodel",
                "section65_1_four_supporters_do_not_pass",
                "section65_1_five_supporters_boundary_witness",
                "section65_1_five_supporters_witness_is_valid",
                "section65_1_exactly_five_provinces_pass",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 65(1)(b) must count supporting provinces and enforce five votes")
        if row["section"] == "65" and row["clause_path"] == "2":
            required = {
                "Section65UniversalDelegationAuthority",
                "Section65UniversalDelegationAuthority.compliant",
                "section65_2_every_provincial_delegation_has_uniform_vote_authority_route",
                "section65_2_omitted_delegation_countermodel",
                "section65_2_every_delegation_must_have_conferral_procedure",
                "section65_2_uniform_conferral_witness",
                "section65_2_uniform_conferral_witness_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 65(2) must cover every provincial delegation uniformly")
        if row["section"] == "66" and row["clause_path"] == "1":
            required = {
                "Section66UniversalExecutiveParticipation",
                "Section66UniversalExecutiveParticipation.compliant",
                "section66_1_every_covered_executive_actor_may_attend_speak_and_not_vote",
                "section66_1_executive_vote_countermodel",
                "section66_1_executive_actors_are_not_permitted_to_vote",
                "section66_1_compliant_executive_witness",
                "section66_1_compliant_executive_witness_is_valid",
                "section66_1_no_attendance_countermodel",
                "section66_1_attendance_permission_is_required",
                "section66_1_no_speaking_countermodel",
                "section66_1_speaking_permission_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 66(1) must universally protect attendance/speech and prohibit executive voting")
        if row["section"] == "66" and row["clause_path"] == "2":
            required = {
                "Section66AttendanceRequirement",
                "Section66AttendanceRequirement.valid",
                "section66_2_every_attendance_requirement_has_a_listed_actor_and_venue",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 66(2) must constrain each exercised attendance requirement to listed actors and venues")
        if row["section"] == "71" and row["clause_path"] == "1":
            required = {
                "Section71ProtectedPersons",
                "Section71ProtectedPersons.protected",
                "Section71UniversalPrivilege",
                "Section71UniversalPrivilege.protectedMaterial",
                "Section71UniversalPrivilege.compliant",
                "section71_1_every_protected_person_has_speech_freedom",
                "section71_1_every_protected_person_has_material_immunity",
                "section71_1_every_protected_person_has_derivative_immunity",
                "section71_1_missing_local_government_derivative_immunity_countermodel",
                "section71_1_missing_local_government_derivative_immunity_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(1) must universally protect every section 66/67 beneficiary and derivative material")
        if row["section"] == "71" and row["clause_path"] == "1.2.2":
            required = {
                "Section71ProtectedPersons.protected",
                "Section71UniversalPrivilege",
                "Section71UniversalPrivilege.protectedMaterial",
                "Section71UniversalPrivilege.compliant",
                "section71_1_every_protected_person_has_derivative_immunity",
                "section71_1_missing_local_government_derivative_immunity_countermodel",
                "section71_1_missing_local_government_derivative_immunity_is_noncompliant",
                "section71_1_c_derived_immunity_witness",
                "section71_1_c_derived_immunity_witness_is_compliant",
                "section71_1_c_missing_civil_criminal_derivative_immunity_countermodel",
                "section71_1_c_missing_civil_criminal_derivative_immunity_is_noncompliant",
                "section71_1_c_missing_arrest_imprisonment_derivative_immunity_countermodel",
                "section71_1_c_missing_arrest_imprisonment_derivative_immunity_is_noncompliant",
                "section71_1_c_missing_damages_derivative_immunity_countermodel",
                "section71_1_c_missing_damages_derivative_immunity_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(1)(c) must preserve the causal derivative link and all three immunity heads")
        if row["section"] == "71" and row["clause_path"] == "1.2.1":
            required = {
                "section71_1_said_material_has_each_immunity",
                "section71_1_produced_material_has_each_immunity",
                "section71_1_submitted_material_has_each_immunity",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(1)(b)(i) must cover all three protected material categories")
        if row["section"] == "71" and row["clause_path"] == "1.2.2":
            required = {
                "section71_1_every_protected_person_has_derivative_immunity",
                "section71_1_missing_local_government_derivative_immunity_countermodel",
                "section71_1_missing_local_government_derivative_immunity_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(1)(b)(ii) must preserve universal causal immunity")
        if row["section"] == "71" and row["clause_path"] == "2":
            required = {
                "Section71AdditionalPrivileges",
                "Section71AdditionalPrivileges.valid",
                "section71_2_any_additional_privilege_must_be_prescribed_by_national_legislation",
                "section71_2_additional_privileges_need_not_be_prescribed",
                "section71_2_national_legislation_prescription_witness",
                "section71_2_national_legislation_prescription_witness_is_valid",
                "section71_2_non_national_prescription_countermodel",
                "section71_2_non_national_prescription_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(2) must preserve permissive prescription and national-legislation source")
        if row["section"] == "71" and row["clause_path"] == "3":
            required = {
                "Section71UniversalRemuneration",
                "Section71UniversalRemuneration.compliant",
                "section71_3_every_payable_permanent_member_remuneration_is_direct_charge",
                "section71_3_direct_charge_witness",
                "section71_3_direct_charge_witness_is_compliant",
                "section71_3_missing_direct_charge_countermodel",
                "section71_3_missing_direct_charge_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(3) must universally cover permanent-member remuneration")
        if row["section"] == "80" and row["clause_path"] in {"2", "2.1", "2.2"}:
            required = {
                "ParliamentaryConstitutionalChallenge.eligible",
                "ParliamentaryConstitutionalChallenge.compliant",
                "section80_every_filed_application_meets_eligibility",
                "section80_under_supported_application_countermodel",
                "section80_under_supported_filed_application_is_noncompliant",
                "section80_late_application_countermodel",
                "section80_late_filed_application_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 80 must enforce the one-third and 30-day conditions on every filed application")
        if row["section"] == "79" and row["clause_path"] in {"1", "4", "4.1", "4.2"}:
            required = {
                "PresidentialBillDecision",
                "PresidentialBillDecision.compliant",
                "section79_reconsideration_requires_prior_referral",
                "section79_constitutional_court_referral_requires_reconsideration",
                "section79_premature_constitutional_court_referral_countermodel",
                "section79_constitutional_court_referral_before_reconsideration_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 79(4) must require reconsideration before Constitutional Court referral")
        if row["section"] == "77" and row["clause_path"] in {"1", "2", "2.1", "2.2", "2.3", "2.4"}:
            required = {
                "Section77UniversalPermittedScope",
                "Section77UniversalPermittedScope.compliant",
                "section77_2_every_included_matter_is_permitted",
                "section77_2_unpermitted_matter_countermodel",
                "section77_2_unpermitted_matter_is_excluded",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 77(2) must universally exclude non-permitted money Bill subject matter")
        if row["section"] == "76" and row["clause_path"] in {
            "1", "1.1", "1.1.1", "1.1.2", "1.1.3", "1.2", "1.3",
            "2", "2.1", "2.1.1", "2.1.2", "2.1.3", "2.2", "2.3",
        }:
            required = {
                "Section76InitialBillProcess",
                "Section76InitialBillProcess.valid",
                "section76_1_council_passes_without_amendment_is_valid",
                "section76_1_council_amended_bill_assembly_passes_is_valid",
                "section76_1_council_rejects_mediation_is_valid",
                "section76_1_assembly_refuses_council_amendments_mediation_is_valid",
                "section76_2_assembly_passes_without_amendment_is_valid",
                "section76_2_assembly_amended_bill_council_passes_is_valid",
                "section76_2_assembly_rejects_mediation_is_valid",
                "section76_2_council_refuses_assembly_amendments_mediation_is_valid",
                "section76_1_requires_referral_to_ncop",
                "section76_2_requires_referral_to_assembly",
            }
            if row["clause_path"] in {"1", "2"}:
                required |= {
                    "section76_unamended_pass_requires_assent_submission",
                    "section76_amended_bill_requires_referral_to_originating_house",
                    "section76_amended_bill_passage_requires_assent",
                    "section76_rejection_requires_mediation_referral",
                    "section76_refused_amended_bill_requires_both_versions_in_mediation",
                    "section76_originating_house_responses_are_exclusive",
                }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 76 initial House route is missing its positive or negative process witnesses")
        if row["section"] == "76" and row["clause_path"] in {
            "1.4", "1.4.1", "1.4.2", "1.4.3",
            "2.4", "2.4.1", "2.4.2", "2.4.3",
        }:
            required = {
                "Section76MediatedProcess",
                "Section76MediatedProcess.valid",
                "section76_integrated_assembly_rejection_fallback_is_valid",
                "section76_integrated_council_originated_mediation_assent_is_valid",
                "section76_integrated_assembly_amended_mediation_assent_is_valid",
                "section76_integrated_council_amended_mediation_assent_is_valid",
                "section76_integrated_assembly_alternative_version_is_valid",
                "section76_integrated_council_alternative_version_is_valid",
                "section76_mediation_requires_initial_referral",
                "section76_mediation_origin_must_match_initial_route",
                "section76_mediation_cannot_select_unreferred_version_is_invalid",
                "section76_alternative_version_requires_both_referred_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 76 mediation must be tied to the actual initial referral and referred Bill versions")
        if row["section"] == "76" and row["clause_path"] in {
            "3", "3.1", "3.2", "3.3", "3.4", "3.5", "3.6",
            "4", "4.1", "4.2", "5", "5.1", "5.2", "5.2.1", "5.2.2", "6",
        }:
            required_by_clause = {
                "3": {
                    "Section76Applicability",
                    "Section76Applicability.required",
                    "Section76Applicability.subsectionThreeTriggers",
                    "Section76Applicability.requiredUnderSubsectionOne",
                    "Section76Applicability.requiredUnderSubsectionTwo",
                    "section76_3_schedule4_trigger_supports_both_initial_routes",
                    "section76_3_schedule4_bill_uses_provincial_bill_procedure",
                    "section76_3_section65_2_bill_uses_provincial_bill_procedure",
                    "section76_3_section163_bill_uses_provincial_bill_procedure",
                    "section76_3_section182_bill_uses_provincial_bill_procedure",
                    "section76_3_section195_bill_uses_provincial_bill_procedure",
                    "section76_3_section196_bill_uses_provincial_bill_procedure",
                    "section76_3_section197_bill_uses_provincial_bill_procedure",
                },
                "3.1": {"section76_3_section65_2_bill_uses_provincial_bill_procedure"},
                "3.2": {"section76_3_section163_bill_uses_provincial_bill_procedure"},
                "3.3": {"section76_3_section182_bill_uses_provincial_bill_procedure"},
                "3.4": {"section76_3_section195_bill_uses_provincial_bill_procedure"},
                "3.5": {"section76_3_section196_bill_uses_provincial_bill_procedure"},
                "3.6": {"section76_3_section197_bill_uses_provincial_bill_procedure"},
                "4": {
                    "Section76Applicability.required",
                    "Section76Applicability.subsectionFourTriggers",
                    "section76_4_a_requires_subsection_one_only",
                    "section76_4_b_requires_subsection_one_only",
                    "section76_4_a_subsection_one_route_is_valid",
                    "section76_4_a_bill_cannot_use_subsection_two_route",
                    "section76_4_a_bill_uses_provincial_bill_procedure",
                    "section76_chapter13_bill_with_provincial_financial_provision_uses_section76",
                },
                "4.1": {
                    "section76_4_a_requires_subsection_one_only",
                    "section76_4_a_subsection_one_route_is_valid",
                    "section76_4_a_bill_cannot_use_subsection_two_route",
                    "section76_4_a_bill_uses_provincial_bill_procedure",
                },
                "4.2": {
                    "section76_4_b_requires_subsection_one_only",
                    "section76_chapter13_bill_with_provincial_financial_provision_uses_section76",
                    "section76_chapter13_nonfinancial_bill_countermodel",
                    "section76_chapter13_nonfinancial_bill_does_not_trigger_76_4_b",
                },
                "5": {
                    "section76_5_requires_subsection_one_only",
                    "section76_5_section42_6_bill_uses_subsection_one",
                    "Section76FiveVote.valid",
                    "Section76ConstitutionalOfficeBearerVote.valid",
                    "section76_5_initial_member_majority_is_valid",
                    "section76_5_g_h_member_majority_is_valid",
                    "section76_5_e_i_j_exact_two_thirds_is_valid",
                },
                "5.1": {
                    "section76_5_section42_6_initial_passage_requires_member_majority",
                    "section76_5_initial_member_majority_is_valid",
                    "section76_5_initial_bare_majority_countermodel",
                    "section76_5_initial_passage_without_majority_is_invalid",
                    "section76_five_vote_initial_exact_majority_is_valid",
                    "section76_five_vote_initial_no_majority_is_invalid",
                },
                "5.2": {
                    "Section76ConstitutionalOfficeBearerVote",
                    "Section76ConstitutionalOfficeBearerVote.valid",
                    "section76_5_g_h_mediation_passage_requires_member_majority",
                    "section76_5_e_i_j_mediation_passage_requires_two_thirds",
                    "section76_5_g_h_member_majority_is_valid",
                    "section76_5_e_i_j_exact_two_thirds_is_valid",
                },
                "5.2.1": {
                    "section76_5_g_h_mediation_passage_requires_member_majority",
                    "section76_5_g_h_member_majority_is_valid",
                    "section76_5_g_h_mediation_bare_majority_countermodel",
                    "section76_5_g_h_mediation_without_majority_is_invalid",
                    "section76_five_vote_g_h_exact_majority_is_valid",
                    "section76_five_vote_g_h_no_majority_is_invalid",
                },
                "5.2.2": {
                    "section76_5_e_i_j_mediation_passage_requires_two_thirds",
                    "section76_5_e_i_j_exact_two_thirds_is_valid",
                    "section76_5_e_i_j_mediation_below_two_thirds_countermodel",
                    "section76_5_e_i_j_mediation_below_two_thirds_is_invalid",
                    "section76_five_vote_e_i_j_exact_two_thirds_is_valid",
                    "section76_five_vote_e_i_j_below_two_thirds_is_invalid",
                },
                "6": {
                    "section76_money_bill_exclusion_countermodel",
                    "section76_money_bill_is_excluded_even_if_schedule4",
                    "section76_money_bill_excluded_from_both_initial_routes",
                },
            }
            if not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 76 applicability, special-vote or money-Bill rule lacks its clause-specific proof anchors")
        if row["section"] == "76" and row["clause_path"] == "1.5":
            required = {
                "Section76BillMediation.valid",
                "section76_mediation_time_limit_and_fallback",
                "section76_1_e_deadline_requires_lapse_unless_two_thirds",
                "section76_1_e_deadline_without_lapse_or_fallback_countermodel",
                "section76_1_e_deadline_without_lapse_or_fallback_is_invalid",
                "section76_1_e_two_thirds_fallback_countermodel",
                "section76_1_e_two_thirds_fallback_prevents_lapse",
                "section76_1_e_exact_deadline_lapse_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 76(1)(e) must preserve deadline and Assembly two-thirds fallback")
        if row["section"] == "76" and row["clause_path"] == "2.5":
            required = {
                "Section76BillMediation.valid",
                "section76_mediation_time_limit_and_fallback",
                "section76_2_e_council_originated_bill_lapses_after_deadline",
                "section76_2_e_council_originated_lapse_countermodel",
                "section76_2_e_council_originated_bill_must_lapse",
                "section76_2_e_exact_deadline_lapse_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 76(2)(e) must preserve unconditional Council-originated lapse")
        if row["section"] == "76" and row["clause_path"] in {
            "1", "1.4", "1.4.1", "1.4.2", "1.4.3",
            "1.6", "1.7", "1.8", "1.9", "1.10",
            "2", "2.4", "2.4.1", "2.4.2", "2.4.3",
            "2.6", "2.7", "2.8", "2.9",
        }:
            common = {
                "MediatedBillVersion",
                "Section76BillMediation",
                "Section76BillMediation.valid",
                "Section76BillMediation.outcomeRule",
                "Section76BillMediation.assentCondition",
                "Section76BillMediation.alternativeVersionFallback",
                "section76_mediation_outcome_routes_preserve_lapse_and_assent_conditions",
            }
            required_by_clause = {
                "1": common | {
                    "section76_1_f_i_assembly_version_requires_council_pass_or_fallback",
                    "section76_1_g_j_council_version_requires_assembly_pass_or_fallback",
                    "section76_1_h_j_alternative_version_requires_both_houses_or_fallback",
                    "section76_1_failed_mediation_outcome_without_lapse_or_fallback_is_invalid",
                    "section76_1_i_council_failure_two_thirds_fallback_is_valid",
                    "section76_1_j_original_bill_two_thirds_fallback_prevents_lapse",
                },
                "1.4": common,
                "1.4.1": common,
                "1.4.2": common,
                "1.4.3": common,
                "1.6": common | {
                    "section76_1_f_i_assembly_version_requires_council_pass_or_fallback",
                    "section76_1_f_assembly_version_council_passes_is_valid",
                },
                "1.7": common | {
                    "section76_1_g_j_council_version_requires_assembly_pass_or_fallback",
                    "section76_1_j_wrong_version_fallback_countermodel",
                    "section76_1_j_wrong_version_fallback_does_not_prevent_lapse",
                    "section76_1_j_original_bill_two_thirds_fallback_witness",
                    "section76_1_j_original_bill_two_thirds_fallback_prevents_lapse",
                },
                "1.8": common | {
                    "section76_1_h_j_alternative_version_requires_both_houses_or_fallback",
                    "section76_1_h_alternative_version_both_houses_pass_is_valid",
                },
                "1.9": common | {
                    "section76_1_f_i_assembly_version_requires_council_pass_or_fallback",
                    "section76_1_i_council_failure_two_thirds_fallback_is_valid",
                    "section76_1_i_no_fallback_lapse_is_valid",
                },
                "1.10": common | {
                    "section76_1_g_j_council_version_requires_assembly_pass_or_fallback",
                    "section76_1_h_j_alternative_version_requires_both_houses_or_fallback",
                    "section76_1_j_original_bill_two_thirds_fallback_prevents_lapse",
                },
                "2": common | {
                    "section76_2_g_assembly_amended_version_requires_council_pass",
                    "section76_2_f_i_council_version_failure_causes_lapse",
                    "section76_2_h_i_alternative_version_requires_both_houses",
                },
                "2.4": common,
                "2.4.1": common,
                "2.4.2": common,
                "2.4.3": common,
                "2.6": common | {
                    "section76_2_f_i_council_version_failure_causes_lapse",
                    "section76_2_f_council_version_assembly_passes_is_valid",
                },
                "2.7": common | {
                    "section76_2_g_assembly_amended_version_requires_council_pass",
                    "section76_2_g_assembly_version_council_passes_is_valid",
                    "section76_2_g_council_failure_no_lapse_is_valid",
                    "section76_2_g_council_failure_no_assent_is_valid",
                },
                "2.8": common | {
                    "section76_2_h_i_alternative_version_requires_both_houses",
                    "section76_2_h_alternative_version_both_houses_pass_is_valid",
                },
                "2.9": common | {
                    "section76_2_f_i_council_version_failure_causes_lapse",
                    "section76_2_h_i_alternative_version_requires_both_houses",
                    "section76_2_i_g_no_fallback_lapse_is_valid",
                    "section76_2_i_f_no_fallback_lapse_is_valid",
                    "section76_2_i_h_no_fallback_lapse_is_valid",
                    "section76_2_i_council_version_without_fallback_is_invalid",
                    "section76_2_i_alternative_version_without_fallback_is_invalid",
                },
            }
            if not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 76 mediation outcome route is missing its clause-specific model/proof anchors")
        if row["section"] == "76" and row["clause_path"] in {
            "1", "1.11", "2", "2.1.1", "2.3", "2.6", "2.7", "2.8",
        }:
            required = {
                "Section76BillAssent",
                "Section76BillAssent.valid",
                "Section76BillMediation.assentCondition",
                "section76_presidential_assent_requires_completed_house_route",
            }
            if row["clause_path"] in {"1", "1.11", "2"}:
                required |= {
                    "section76_no_fallback_no_assent_countermodel",
                    "section76_no_fallback_no_assent_is_invalid",
                    "section76_assembly_two_thirds_fallback_assent_witness",
                    "section76_assembly_two_thirds_fallback_assent_is_valid",
                }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 76 must condition presidential assent on the completed House route or permitted fallback")
        if row["section"] == "75" and row["clause_path"] in {"1", "1.1", "1.1.1", "1.1.2", "1.1.3", "1.2", "1.3", "1.3.1", "1.3.2", "1.4"}:
            required = {
                "Section75OrdinaryBillProcess",
                "Section75OrdinaryBillProcess.valid",
                "section75_route_excludes_sections74_and76",
                "section75_assembly_passage_requires_ncop_referral",
                "section75_section76_bill_wrongly_routed_countermodel",
                "section75_section76_bill_cannot_use_section75_route",
                "section75_section74_bill_wrongly_routed_countermodel",
                "section75_section74_bill_cannot_use_section75_route",
                "section75_missing_ncop_referral_countermodel",
                "section75_missing_ncop_referral_is_noncompliant",
                "section75_reconsideration_follows_council_amendment_or_rejection",
                "section75_rejected_bill_without_amendments_witness",
                "section75_rejected_bill_without_amendments_is_compliant",
                "section75_ignores_council_amendments_countermodel",
                "section75_ignoring_council_amendments_is_invalid",
                "section75_assent_after_discontinuance_countermodel",
                "section75_discontinued_bill_cannot_be_submitted_for_assent",
                "section75_council_passed_without_amendment_witness",
                "section75_council_passed_without_amendment_is_compliant",
                "section75_council_amendments_accepted_witness",
                "section75_council_amendments_accepted_is_compliant",
                "section75_council_rejection_followed_by_assembly_passage_witness",
                "section75_council_rejection_followed_by_assembly_passage_is_compliant",
                "section75_missing_assent_after_unamended_council_passage_countermodel",
                "section75_unamended_council_passage_requires_assent_referral",
                "section75_rejection_without_assembly_reconsideration_countermodel",
                "section75_rejection_requires_assembly_reconsideration",
                "section75_unamended_council_route_cannot_reconsider_countermodel",
                "section75_reconsideration_is_exclusive_to_rejected_or_amended_route",
                "section75_conflicting_assembly_responses_countermodel",
                "section75_assembly_responses_must_be_exclusive",
                "section75_amended_bill_without_assembly_reconsideration_countermodel",
                "section75_amended_bill_requires_assembly_reconsideration",
                "section75_assent_without_unamended_council_passage_countermodel",
                "section75_assent_without_unamended_council_passage_is_invalid",
                "section75_missing_assent_after_assembly_passage_countermodel",
                "section75_assembly_passage_under_paragraph_c_requires_assent",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 75(1) must exclude sections 74/76 routes and require NCOP referral")
        if row["section"] == "75" and row["clause_path"] in {"2", "2.1", "2.2", "2.3"}:
            required = {
                "Section75CouncilVote.quorumSatisfied",
                "Section75CouncilVote.passed",
                "section75_vote_uses_delegate_quorum_and_majority",
                "section75_vote_count_is_bounded_by_present_delegates",
                "section75_insufficient_delegate_quorum_countermodel",
                "section75_two_of_seven_does_not_satisfy_quorum",
                "section75_votes_exceeding_present_delegates_countermodel",
                "section75_votes_cannot_exceed_present_delegates",
                "Section75CouncilVote.valid",
                "Section75CouncilVote.rejected",
                "section75_valid_vote_has_pass_or_reject_outcome",
                "section75_any_valid_tied_question_requires_presiding_delegate",
                "section75_one_vote_per_delegate_countermodel",
                "section75_one_vote_per_delegate_is_required",
                "section75_exact_one_third_delegate_quorum_witness",
                "section75_exact_one_third_delegate_quorum_is_valid",
                "section75_tie_resolved_in_favour_witness",
                "section75_tie_resolved_in_favour_is_valid",
                "section75_tie_resolved_against_witness",
                "section75_tie_resolved_against_is_valid",
                "section75_tie_without_presiding_cast_is_invalid",
                "Section75DelegateVoteWithProvinceContext",
                "Section75DelegateVoteWithProvinceContext.valid",
                "section75_delegate_vote_with_three_provinces_witness",
                "section75_delegate_vote_can_pass_with_three_provinces",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 75(2) must enforce delegate quorum, one-vote and vote-count bounds")
            if row["clause_path"] == "2.3":
                tie_required = {
                    "section75_tied_question_requires_presiding_delegate_casting_vote",
                    "section75_tie_without_presiding_cast_countermodel",
                    "section75_tie_without_presiding_cast_is_not_passed",
                }
                if not tie_required.issubset(set(declarations)):
                    fail(f"line {line}: section 75(2)(c) must require the presiding delegate's casting vote on equality")
        if row["section"] == "74":
            required_by_clause = {
                "1.1": {
                    "section74_1_exact_75_percent_boundary_is_valid",
                    "section74_1_below_75_percent_is_invalid",
                },
                "1.2": {
                    "section74_exact_six_provinces_boundary_is_valid",
                    "section74_five_provinces_is_invalid",
                },
                "2.1": {
                    "section74_2_exact_two_thirds_boundary_is_valid",
                    "section74_2_below_two_thirds_is_invalid",
                },
                "2.2": {
                    "section74_exact_six_provinces_boundary_is_valid",
                    "section74_five_provinces_is_invalid",
                },
                "3.1": {
                    "section74_3_exact_two_thirds_boundary_is_valid",
                    "section74_3_below_two_thirds_is_invalid",
                },
                "4": {
                    "AmendmentPublicProcess.valid",
                    "section74_4_amendment_bill_contains_only_connected_matters",
                    "section74_4_unconnected_provision_countermodel",
                    "section74_4_unconnected_provision_is_noncompliant",
                    "section74_4_connected_amendment_witness",
                    "section74_4_connected_amendment_witness_is_valid",
                },
                "3.2": {
                    "ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger",
                    "ConstitutionalAmendmentVote.provinceApprovalRequired",
                    "section74_3_other_amendment_without_listed_trigger_does_not_require_ncop_approval",
                    "section74_3_b_exact_six_provinces_boundary_is_valid",
                    "section74_3_b_five_provinces_is_invalid",
                },
                "3.2.1": {"section74_3_b_council_matter_trigger_requires_ncop_approval"},
                "3.2.2": {
                    "section74_3_b_provincial_boundary_trigger_requires_ncop_approval",
                    "section74_3_b_provincial_powers_trigger_requires_ncop_approval",
                    "section74_3_b_provincial_functions_trigger_requires_ncop_approval",
                    "section74_3_b_provincial_institutions_trigger_requires_ncop_approval",
                },
                "3.2.3": {"section74_3_b_specific_provincial_matter_trigger_requires_ncop_approval"},
                "5": {
                    "Section74DetailedPublicProcess",
                    "Section74DetailedPublicProcess.valid",
                    "particularsPublishedForPublicComment",
                    "section74_detailed_public_process_baseline_is_valid",
                    "section74_detailed_ncop_approval_process_baseline_is_valid",
                    "Section74DetailedPublicProcess.ncopApprovalRequired",
                    "section74_5_6_ncop_routes_share_amendment_classification",
                    "section74_5_publication_and_provincial_consultation_precede_introduction",
                    "section74_5_public_debate_is_required_when_ncop_approval_is_not",
                    "section74_detailed_public_process_baseline",
                    "section74_5_missing_gazette_publication_countermodel",
                    "section74_5_gazette_publication_is_required",
                    "section74_5_publication_not_for_public_comment_countermodel",
                    "section74_5_publication_must_invite_public_comment",
                    "section74_5_missing_provincial_views_countermodel",
                    "section74_5_provincial_views_are_required",
                    "section74_5_missing_ncop_public_debate_countermodel",
                    "section74_5_public_debate_is_required_when_approval_is_not",
                },
                "5.1": {
                    "section74_5_publication_and_provincial_consultation_precede_introduction",
                    "section74_5_missing_gazette_publication_countermodel",
                    "section74_5_gazette_publication_is_required",
                    "section74_5_publication_not_for_public_comment_countermodel",
                    "section74_5_publication_must_invite_public_comment",
                },
                "5.2": {
                    "section74_5_publication_and_provincial_consultation_precede_introduction",
                    "section74_5_missing_provincial_views_countermodel",
                    "section74_5_provincial_views_are_required",
                },
                "5.3": {
                    "section74_5_public_debate_is_required_when_ncop_approval_is_not",
                    "section74_5_missing_ncop_public_debate_countermodel",
                    "section74_5_public_debate_is_required_when_approval_is_not",
                },
                "6": {
                    "Section74DetailedPublicProcess.ncopApprovalRequired",
                    "Section74CommentOrigin",
                    "writtenCommentsReceived",
                    "writtenCommentsSubmittedToSpeakerForTabling",
                    "writtenCommentsSubmittedToNCOPChairpersonForTabling",
                    "section74_5_6_ncop_routes_share_amendment_classification",
                    "section74_6_written_comments_are_tabled",
                    "section74_6_covered_comments_are_tabled_with_ncop_chairperson",
                    "section74_6_missing_speaker_tabling_countermodel",
                    "section74_6_speaker_tabling_is_required",
                    "section74_6_missing_ncop_chairperson_tabling_countermodel",
                    "section74_6_ncop_chairperson_tabling_is_required",
                },
                "6.1": {
                    "section74_6_written_comments_are_tabled",
                    "section74_6_missing_speaker_tabling_countermodel",
                    "section74_6_speaker_tabling_is_required",
                    "section74_6_missing_public_comments_speaker_tabling_countermodel",
                    "section74_6_public_comments_must_be_tabled_with_speaker",
                    "section74_6_missing_provincial_comments_speaker_tabling_countermodel",
                    "section74_6_provincial_comments_must_be_tabled_with_speaker",
                },
                "6.2": {
                    "section74_6_covered_comments_are_tabled_with_ncop_chairperson",
                    "section74_6_missing_ncop_chairperson_tabling_countermodel",
                    "section74_6_ncop_chairperson_tabling_is_required",
                    "section74_6_missing_public_comments_chairperson_tabling_countermodel",
                    "section74_6_public_comments_must_be_tabled_with_chairperson",
                    "section74_6_missing_provincial_comments_chairperson_tabling_countermodel",
                    "section74_6_provincial_comments_must_be_tabled_with_chairperson",
                },
                "7": {
                    "section74_7_vote_cooling_off_period_is_at_least_30_days",
                    "section74_7_vote_within_29_days_countermodel",
                    "section74_7_vote_within_29_days_is_invalid",
                    "section74_7_sitting_vote_too_early_countermodel",
                    "section74_7_sitting_vote_requires_30_days",
                    "section74_7_recess_vote_too_early_countermodel",
                    "section74_7_recess_vote_requires_30_days_from_tabling",
                    "section74_7_recess_exact_30_days_is_valid",
                },
                "7.1": {
                    "section74_7_vote_cooling_off_period_is_at_least_30_days",
                    "section74_7_sitting_vote_too_early_countermodel",
                    "section74_7_sitting_vote_requires_30_days",
                },
                "7.2": {
                    "section74_7_vote_cooling_off_period_is_at_least_30_days",
                    "section74_7_recess_vote_too_early_countermodel",
                    "section74_7_recess_vote_requires_30_days_from_tabling",
                },
                "8": {
                    "ConstitutionalAmendmentVote.affectedProvinceApprovalRequired",
                    "billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces",
                    "section74_8_specific_province_approval_is_obligatory",
                    "section74_8_specific_province_approval_witness",
                    "section74_8_specific_province_approval_witness_is_valid",
                    "section74_8_missing_affected_province_approval_countermodel",
                    "section74_8_ncop_cannot_pass_without_affected_province_approval",
                },
                "9": {
                    "Section74AssentReferral",
                    "Section74AssentReferral.valid",
                    "section74_9_qualifying_passed_amendment_is_referred_for_assent",
                    "section74_9_missing_assent_referral_countermodel",
                    "section74_9_qualifying_amendment_must_be_referred",
                    "section74_9_assent_referral_with_ncop_witness",
                    "section74_9_assent_referral_with_ncop_witness_is_valid",
                    "section74_9_assent_referral_without_ncop_witness",
                    "section74_9_assent_referral_without_ncop_witness_is_valid",
                },
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 74 must preserve amendment-category thresholds, trigger-based NCOP consent, public process and assent")
        if row["section"] == "73":
            required_by_clause = {
                "1": {
                    "Section73UniversalBillIntroduction",
                    "Section73UniversalBillIntroduction.compliant",
                    "section73_1_every_bill_may_be_introduced_in_assembly",
                    "section73_1_universal_assembly_introduction_permission_witness",
                    "section73_1_universal_assembly_introduction_permission_is_compliant",
                    "section73_1_withheld_assembly_introduction_permission_countermodel",
                    "section73_1_every_bill_must_have_assembly_introduction_permission",
                },
                "2": {
                    "section73_2_every_assembly_introduction_has_authorised_introducer",
                    "section73_2_ordinary_bill_by_assembly_member_witness",
                    "section73_2_ordinary_bill_by_assembly_member_is_compliant",
                    "section73_2_1_money_bill_by_responsible_finance_minister_witness",
                    "section73_2_1_money_bill_by_responsible_finance_minister_is_compliant",
                    "section73_2_2_section214_bill_by_responsible_finance_minister_witness",
                    "section73_2_2_section214_bill_by_responsible_finance_minister_is_compliant",
                    "section73_2_unauthorised_assembly_introducer_countermodel",
                    "section73_2_unauthorised_assembly_introducer_is_noncompliant",
                    "section73_2_finance_bill_requires_responsible_finance_minister",
                    "section73_2_finance_bill_wrong_introducer_countermodel",
                    "section73_2_finance_bill_wrong_introducer_is_noncompliant",
                },
                "2.1": {
                    "section73_2_finance_bill_requires_responsible_finance_minister",
                    "section73_2_1_money_bill_by_responsible_finance_minister_witness",
                    "section73_2_1_money_bill_by_responsible_finance_minister_is_compliant",
                },
                "2.2": {
                    "section73_2_finance_bill_requires_responsible_finance_minister",
                    "section73_2_2_section214_bill_by_responsible_finance_minister_witness",
                    "section73_2_2_section214_bill_by_responsible_finance_minister_is_compliant",
                    "section73_2_section214_bill_wrong_introducer_countermodel",
                    "section73_2_section214_bill_requires_responsible_finance_member",
                },
                "3": {
                    "section73_3_ncop_introduction_permission_is_limited_to_eligible_bills",
                    "section73_3_money_bill_ncop_introduction_countermodel",
                    "section73_3_money_bill_cannot_be_introduced_in_ncop",
                    "section73_3_section214_bill_ncop_introduction_countermodel",
                    "section73_3_section214_bill_cannot_be_introduced_in_ncop",
                    "section73_3_eligible_ncop_bill_permission_witness",
                    "section73_3_eligible_ncop_bill_permission_is_compliant",
                },
                "4": {
                    "section73_4_ncop_bill_requires_member_or_committee_introducer",
                    "section73_4_unauthorised_ncop_introducer_countermodel",
                    "section73_4_unauthorised_person_cannot_introduce_ncop_bill",
                    "section73_4_eligible_ncop_member_introduction_witness",
                    "section73_4_eligible_ncop_member_introduction_is_compliant",
                },
                "5": {
                    "section73_5_assembly_passage_triggers_ncop_referral_when_required",
                    "section73_5_council_passage_triggers_assembly_referral",
                    "section73_5_missing_ncop_referral_countermodel",
                    "section73_5_assembly_passage_requires_ncop_referral",
                    "section73_5_missing_assembly_referral_countermodel",
                    "section73_5_council_passage_requires_assembly_referral",
                    "section73_5_both_inter_house_referrals_witness",
                    "section73_5_both_inter_house_referrals_are_compliant",
                },
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 73 must preserve universal Assembly permission, introducer limits and inter-House referral")
        if row["section"] == "72" and row["clause_path"] == "1":
            required = {
                "Section72UniversalPublicProcess",
                "Section72UniversalPublicProcess.compliant",
                "section72_1_every_council_and_committee_process_facilitates_involvement",
                "section72_1_every_council_business_process_is_open",
                "section72_1_every_council_and_committee_sitting_is_public",
                "section72_1_missing_committee_involvement_countermodel",
                "section72_1_every_committee_process_must_facilitate_involvement",
                "Section72AccessMeasure",
                "Section72AccessMeasure.valid",
                "section72_1_b_every_access_measure_is_reasonable",
                "section72_1_b_refusal_or_removal_requires_appropriateness",
                "section72_1_b_unreasonable_access_measure_countermodel",
                "section72_1_b_removal_without_appropriateness_is_invalid",
                "Section72AccessMeasureExercise",
                "Section72AccessMeasureExercise.valid",
                "section72_1_b_access_measure_is_permissive",
                "section72_1_b_no_access_measure_countermodel",
                "section72_1_b_non_exercise_of_access_power_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(1) must universally cover process duties and constrain access measures")
        if row["section"] == "72" and row["clause_path"] == "1.1":
            required = {
                "section72_1_every_council_and_committee_process_facilitates_involvement",
                "section72_1_missing_committee_involvement_countermodel",
                "section72_1_every_committee_process_must_facilitate_involvement",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(1)(a) must cover every Council and committee process")
        if row["section"] == "72" and row["clause_path"] == "1.1":
            required = {
                "Section72UniversalPublicProcess",
                "Section72UniversalPublicProcess.compliant",
                "section72_1_every_council_and_committee_process_facilitates_involvement",
                "section72_1_missing_committee_involvement_countermodel",
                "section72_1_every_committee_process_must_facilitate_involvement",
                "section72_1_1_universal_public_involvement_witness",
                "section72_1_1_universal_public_involvement_is_compliant",
                "section72_1_1_meaningful_opportunity_witness",
                "section72_1_1_meaningful_opportunity_is_valid",
                "section72_1_1_no_meaningful_opportunity_countermodel",
                "section72_1_1_meaningful_opportunity_is_required",
                "section72_1_1_no_enabling_measures_countermodel",
                "section72_1_1_enabling_measures_are_required",
                "doctors_for_life_ncop_requires_meaningful_opportunity",
                "bhf_information_sufficiency_is_subject_matter_specific",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(1)(a) must guard universal involvement and meaningful participation")
        if row["section"] == "72" and row["clause_path"] == "1.2":
            required = {
                "Section72UniversalPublicProcess", "Section72UniversalPublicProcess.compliant",
                "section72_1_2_open_business_and_public_sittings_witness",
                "section72_1_2_open_business_and_public_sittings_is_compliant",
                "section72_1_2_closed_council_business_countermodel", "section72_1_2_council_business_must_be_open",
                "section72_1_2_nonpublic_committee_sitting_countermodel",
                "section72_1_2_council_and_committee_sittings_must_be_public",
                "Section72AccessMeasure", "Section72AccessMeasure.valid",
                "Section72AccessMeasureExercise", "Section72AccessMeasureExercise.valid",
                "section72_1_b_every_access_measure_is_reasonable",
                "section72_1_b_refusal_or_removal_requires_appropriateness",
                "section72_1_b_access_measure_is_permissive",
                "section72_1_b_non_exercise_of_access_power_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(1)(b) must preserve open business, public sittings and conditional access powers")
        if row["section"] == "72" and row["clause_path"] == "1.2.1":
            required = {
                "section72_1_2_1_reasonable_access_regulation_witness",
                "section72_1_2_1_reasonable_access_regulation_is_valid",
                "section72_1_2_1_reasonable_person_search_witness",
                "section72_1_2_1_reasonable_person_search_is_valid",
                "section72_1_2_1_unreasonable_access_regulation_countermodel",
                "section72_1_2_1_access_regulation_must_be_reasonable",
                "section72_1_2_1_unreasonable_search_countermodel",
                "section72_1_2_1_search_must_be_reasonable",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(1)(b)(i) must guard reasonable access regulation and searches")
        if row["section"] == "72" and row["clause_path"] == "1.2.2":
            required = {
                "section72_1_2_2_appropriate_refusal_witness",
                "section72_1_2_2_appropriate_refusal_is_valid",
                "section72_1_2_2_appropriate_removal_witness",
                "section72_1_2_2_appropriate_removal_is_valid",
                "section72_1_2_2_refusal_without_appropriateness_countermodel",
                "section72_1_2_2_refusal_requires_appropriateness",
                "section72_1_2_2_removal_without_appropriateness_countermodel",
                "section72_1_2_2_removal_requires_appropriateness",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(1)(b)(ii) must require appropriateness for refusal and removal")
        if row["section"] == "72" and row["clause_path"] == "2":
            required = {
                "section72_2_unjustified_committee_exclusion_countermodel",
                "section72_2_unjustified_committee_exclusion_is_noncompliant",
                "section72_2_no_exclusion_no_justification_trigger_countermodel",
                "section72_2_no_exclusion_does_not_require_justification",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(2) must distinguish unjustified exclusion from no exclusion")
        if row["section"] == "72" and row["clause_path"] == "1.2.2":
            required = {
                "section72_1_b_refusal_or_removal_requires_appropriateness",
                "section72_1_b_unreasonable_access_measure_countermodel",
                "section72_1_b_removal_without_appropriateness_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(1)(b)(ii) must preserve the appropriateness condition")
        if row["section"] == "62" and row["clause_path"] == "4":
            required = {
                "Section62PermanentDelegateCessation.valid",
                "Section62PermanentDelegateCessation.hasConstitutionalCessationGround",
                "Section62UniversalPermanentDelegateCessation",
                "Section62UniversalPermanentDelegateCessation.compliant",
                "section62_4_every_ground_terminates_the_delegate",
                "section62_4_the_clause_does_not_exclude_other_cessation_grounds",
                "section62_4_party_membership_loss_without_recall_countermodel",
                "section62_4_party_membership_loss_without_recall_is_not_a_listed_ground",
                "section62_4_absence_without_rule_countermodel",
                "section62_4_absence_without_rule_is_not_a_listed_ground",
                "section62_4_appointment_caused_eligibility_loss_countermodel",
                "section62_4_appointment_caused_eligibility_loss_is_not_a_ground",
                "section62_4_no_ground_no_cessation_countermodel",
                "section62_4_no_ground_does_not_require_cessation",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 62(4) must preserve its conditional grounds without asserting exclusivity")
        if row["section"] == "62" and row["clause_path"] == "6":
            required = {
                "Section62UniversalPermanentDelegateOath",
                "Section62UniversalPermanentDelegateOath.compliant",
                "section62_6_every_permanent_delegate_takes_oath_before_functions",
                "section62_6_late_oath_countermodel",
                "section62_6_late_oath_is_not_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 62(6) must universally require a prior Schedule 2 oath or affirmation")
        if row["section"] == "61" and row["clause_path"] == "3":
            required = {
                "Section61UniversalMinorityParticipation",
                "Section61UniversalMinorityParticipation.compliant",
                "section61_3_every_represented_minority_party_participates_in_both_components",
                "section61_3_missing_special_component_countermodel",
                "section61_3_omitting_special_component_participation_is_invalid",
                "section61_3_universal_minority_participation_witness",
                "section61_3_universal_minority_participation_witness_is_compliant",
                "section61_3_missing_permanent_component_countermodel",
                "section61_3_omitting_permanent_component_participation_is_invalid",
                "section61_3_undemocratic_participation_countermodel",
                "section61_3_undemocratic_participation_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(3) must secure both delegate components for every represented minority party")
        if row["section"] == "61" and row["clause_path"] == "1":
            required = {"Section61PartyDelegateEntitlement", "Section61PartyDelegateEntitlement.valid", "section61_1_represented_party_entitlement_uses_schedule3_part_b", "section61_1_party_entitlement_witness", "section61_1_party_entitlement_witness_is_valid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(1) must preserve represented-party entitlement and the Schedule 3 Part B dependency")
        if row["section"] == "61" and row["clause_path"] == "2":
            required = {"Section61ParagraphBSourceRecord", "Section61ParagraphBSourceRecord.valid", "section61_2b_pinned_source_records_omission"}
            if row["coverage_class"] != "MODELLED" or not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(2) must model paragraph (a) and the Fourteenth Amendment omission of paragraph (b)")
        if row["section"] == "61" and row["clause_path"] == "2.1":
            required = {"Section61PostElectionAllocation", "Section61PostElectionAllocation.valid", "section61_2a_allocation_is_due_within_30_days", "section61_2a_30_day_boundary_witness", "section61_2a_30_day_boundary_is_valid", "section61_2a_31_day_countermodel", "section61_2a_31_day_countermodel_is_invalid", "section61_2a_no_declaration_witness", "section61_2a_no_declaration_does_not_trigger_duties"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(2)(a) must preserve its trigger and exact 30-day boundary")
        if row["section"] == "61" and row["clause_path"] == "2.1.1":
            required = {"Section61PartyDelegateSplit", "Section61PartyDelegateSplit.valid", "section61_2a_i_split_is_determined_under_national_legislation", "section61_2a_i_party_split_witness", "section61_2a_i_party_split_witness_is_valid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(2)(a)(i) must preserve the national-legislation split")
        if row["section"] == "61" and row["clause_path"] == "2.1.2":
            required = {"Section61PermanentDelegateAppointment", "Section61PermanentDelegateAppointment.valid", "section61_2a_ii_permanent_appointments_follow_nominations", "section61_2a_ii_permanent_appointment_witness", "section61_2a_ii_permanent_appointment_witness_is_valid", "section61_2a_ii_departure_from_nominations_countermodel", "section61_2a_ii_departure_from_nominations_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(2)(a)(ii) must bind appointments to party nominations")
        if row["section"] == "61" and row["clause_path"] == "2.2":
            required = {"Section61ParagraphBSourceRecord", "Section61ParagraphBSourceRecord.valid", "section61_2b_pinned_source_records_omission"}
            if row["coverage_class"] != "MODELLED" or not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(2)(b) must preserve the Fourteenth Amendment omission as historical text")
        if row["section"] == "61" and row["clause_path"] == "4":
            required = {"Section61SpecialDelegateDesignation", "Section61SpecialDelegateDesignation.valid", "section61_4_special_delegate_designation_requires_concurrence", "section61_4_special_delegate_designation_witness", "section61_4_special_delegate_designation_witness_is_valid", "section61_4_no_designation_required_witness", "section61_4_no_designation_required_is_valid", "section61_4_missing_party_leader_concurrence_countermodel", "section61_4_missing_party_leader_concurrence_is_invalid"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 61(4) must preserve designation, membership and concurrence requirements")
        if row["section"] == "60" and row["clause_path"] == "1":
            required = {
                "Section60Province",
                "section60Provinces",
                "section60_province_catalogue_has_nine",
                "Section60NCOPComposition",
                "Section60NCOPComposition.valid",
                "section60_ncop_has_nine_provincial_delegations",
                "section60_duplicate_province_assignment_countermodel",
                "section60_duplicate_province_assignment_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 60(1) must require one distinct delegation for every province")
        if row["section"] == "47" and row["clause_path"] == "1.5":
            required = {
                "section47_1_e_requires_conviction_after_commencement",
                "section47_1_e_requires_imprisonment_exceeding_twelve_months",
                "section47_1_e_requires_imprisonment_without_fine_option",
                "section47_1_e_requires_domestic_offence_or_qualifying_foreign_conduct",
                "section47_1_e_requires_appeal_finality_or_expiry",
                "section47_1_e_disqualification_ends_after_five_years",
                "section47_foreign_non_equivalent_offence_countermodel",
                "section47_foreign_non_equivalent_offence_does_not_disqualify",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 47(1)(e) must preserve every cumulative criminal-disqualification condition and the foreign-conduct equivalence test")
        if row["section"] == "47":
            required_by_clause = {
                "1": {"Section47Complete", "Section47Complete.valid", "section47_complete_model_preserves_all_four_subsections", "section47_non_citizen_is_not_eligible", "section47_unqualified_voter_is_not_eligible", "section47_disqualifying_state_service_excludes", "section47_other_legislature_member_is_not_eligible", "section47_unrehabilitated_insolvent_is_not_eligible", "section47_court_declaration_excludes", "section47_criminal_disqualification_witness_is_not_eligible"},
                "1.1": {"section47_disqualifying_state_service_countermodel", "section47_disqualifying_state_service_excludes", "section47_1_state_service_exclusion_is_qualified"},
                "1.1.1": {"section47_minister_state_service_exception_witness", "section47_minister_state_service_exception_preserves_eligibility"},
                "1.1.2": {"section47_compatible_office_bearer_exception_witness", "section47_compatible_office_bearer_exception_preserves_eligibility"},
                "1.2": {"section47_other_legislature_member_countermodel", "section47_other_legislature_member_is_not_eligible"},
                "1.3": {"section47_unrehabilitated_insolvent_countermodel", "section47_unrehabilitated_insolvent_is_not_eligible"},
                "1.4": {"section47_court_declaration_countermodel", "section47_court_declaration_excludes"},
                "1.5": {"section47_criminal_disqualification_witness_satisfies_rule", "section47_exactly_twelve_months_does_not_disqualify", "section47_foreign_non_equivalent_offence_does_not_disqualify", "section47_1_e_requires_conviction_after_commencement", "section47_1_e_requires_imprisonment_exceeding_twelve_months", "section47_1_e_requires_imprisonment_without_fine_option", "section47_1_e_requires_domestic_offence_or_qualifying_foreign_conduct", "section47_1_e_requires_appeal_finality_or_expiry", "section47_1_e_disqualification_ends_after_five_years"},
                "2": {"section47_candidacy_conditions_omitted_countermodel", "section47_candidacy_conditions_cannot_be_omitted", "section47_2_a_or_b_ineligible_person_may_be_candidate", "section47_2_applicable_legislative_candidate_conditions_apply"},
                "3": {"section47_3_ceasing_eligibility_loss_is_required", "section47_3_qualifying_absence_loss_is_required", "section47_3_party_departure_loss_is_required"},
                "3.1": {"section47_3_ceasing_eligibility_without_loss_countermodel", "section47_3_ceasing_eligibility_loss_is_required"},
                "3.2": {"section47_3_qualifying_absence_without_loss_countermodel", "section47_3_qualifying_absence_loss_is_required", "section47_absence_without_rule_does_not_trigger_loss"},
                "3.3": {"section47_3_party_departure_without_loss_countermodel", "section47_3_party_departure_loss_is_required"},
                "4": {"section47_vacancy_requires_national_legislation_route", "section47_4_vacancy_must_be_filled_under_national_legislation"},
            }
            required = required_by_clause.get(row["clause_path"])
            if required is None or not required.issubset(set(declarations)):
                fail(f"line {line}: section 47 clause lacks its distinct eligibility, exception, loss or vacancy rule and countermodel")
        if row["section"] == "50":
            required_by_clause = {
                "1": {"Section50Complete", "Section50Complete.valid", "section50_complete_model_preserves_both_dissolution_routes", "section50_1_majority_after_three_years_requires_dissolution", "section50_1_dissolution_duty_cannot_be_omitted", "section50_2_thirtieth_day_requires_dissolution"},
                "1.1": {"Section50PresidentialDissolution.hasMajorityOfTotalMembership", "section50_1_majority_is_measured_against_total_membership", "section50_1_half_membership_is_not_a_majority"},
                "1.2": {"Section50PresidentialDissolutionClock.valid", "section50_1_exactly_three_years_requires_dissolution", "section50_1_two_years_does_not_trigger_dissolution"},
                "2": {"Section50ActingPresidentDissolution.valid", "Section50ActingPresidentDissolutionClock.valid", "section50_2_vacancy_and_30_day_failure_require_dissolution", "section50_2_vacancy_alone_does_not_trigger_mandatory_dissolution", "section50_2_no_vacancy_does_not_trigger_dissolution", "section50_2_thirtieth_day_requires_dissolution", "section50_2_twenty_ninth_day_does_not_trigger_dissolution", "section50_2_dissolution_duty_cannot_be_omitted"},
                "2.1": {"section50_2_no_vacancy_countermodel", "section50_2_no_vacancy_does_not_trigger_dissolution"},
                "2.2": {"section50_2_twenty_ninth_day_countermodel", "section50_2_twenty_ninth_day_does_not_trigger_dissolution", "section50_2_thirtieth_day_witness", "section50_2_thirtieth_day_requires_dissolution"},
            }
            required = required_by_clause.get(row["clause_path"])
            if required is None or not required.issubset(set(declarations)):
                fail(f"line {line}: section 50 clause lacks its distinct dissolution trigger, majority or temporal-boundary proof")
        if row["section"] == "49":
            required_by_clause = {
                "1": {"Section49AssemblyTerm.valid", "section49_1_term_is_five_years", "section49_four_year_term_is_invalid", "section49_five_year_term_is_valid", "Section49Complete", "section49_complete_model_preserves_all_four_subsections"},
                "2": {"Section49PostTermElection.valid", "section49_2_dissolution_triggers_election_within_90_days", "section49_2_term_expiry_triggers_election_within_90_days", "section49_2_dissolution_over_90_days_is_invalid", "section49_2_term_expiry_over_90_days_is_invalid", "section49_2_exactly_ninety_days_is_valid", "section49_2_election_call_cannot_be_omitted", "section49_2_date_setting_cannot_be_omitted"},
                "3": {"Section49RepeatElection.valid", "section49_3_election_failure_or_set_aside_requires_repeat_election", "section49_3_late_result_requires_polling_within_90_days", "section49_3_court_set_aside_requires_polling_within_90_days", "section49_3_late_result_over_90_days_is_invalid", "section49_3_court_set_aside_over_90_days_is_invalid", "section49_3_exactly_ninety_days_is_valid", "section49_3_repeat_election_duty_cannot_be_omitted"},
                "4": {"Section49CaretakerCompetence.valid", "section49_4_assembly_competence_starts_on_dissolution_or_expiry", "section49_4_assembly_competence_runs_until_day_before_polling", "section49_4_delayed_caretaker_start_is_invalid", "section49_4_exact_caretaker_period_is_valid", "section49_4_competence_cannot_extend_to_polling_day"},
            }
            required = required_by_clause.get(row["clause_path"])
            if required is None or not required.issubset(set(declarations)):
                fail(f"line {line}: section 49 clause lacks its term, trigger, deadline or caretaker boundary proofs")
        if row["section"] == "46" and row["clause_path"] == "1":
            required = {
                "Section46Complete",
                "Section46Complete.valid",
                "section46_parent_model_preserves_both_subsections",
                "Section46NationalAssemblyComposition",
                "section46_1_membership_minimum_is_350",
                "section46_1_membership_maximum_is_400",
                "section46_below_minimum_countermodel",
                "section46_below_minimum_is_not_valid",
                "section46_above_maximum_countermodel",
                "section46_above_maximum_is_not_valid",
                "section46_1_elected_membership_is_required",
                "section46_1_missing_elected_members_countermodel",
                "section46_1_prescribed_system_is_required",
                "section46_1_missing_prescribed_system_countermodel",
                "section46_1_common_voters_roll_is_required",
                "section46_1_wrong_voters_roll_countermodel",
                "section46_1_minimum_voting_age_must_be_18",
                "section46_1_wrong_voting_age_countermodel",
                "section46_1_general_proportionality_is_required",
                "section46_1_nonproportional_system_countermodel",
                "section46_1_missing_elected_members_countermodel",
                "section46_1_minimum_boundary_witness",
                "section46_1_minimum_boundary_is_valid",
                "section46_1_maximum_boundary_witness",
                "section46_1_maximum_boundary_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 46(1) must preserve each electoral condition and both permitted membership boundaries")
        if row["section"] == "46" and row["clause_path"] in {"1.1", "1.2", "1.3", "1.4"}:
            required_by_clause = {
                "1.1": {"section46_1_electoral_system_prescribed_by_national_legislation", "section46_1_prescribed_system_is_required", "section46_1_missing_prescribed_system_countermodel"},
                "1.2": {"section46_1_electoral_system_based_on_national_common_voters_roll", "section46_1_common_voters_roll_is_required", "section46_1_wrong_voters_roll_countermodel"},
                "1.3": {"section46_1_minimum_voting_age_is_18", "section46_1_minimum_voting_age_must_be_18", "section46_1_wrong_voting_age_countermodel"},
                "1.4": {"section46_1_electoral_system_generally_proportional", "section46_1_general_proportionality_is_required", "section46_1_nonproportional_system_countermodel"},
            }
            if not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 46 electoral-system paragraph lacks its distinct rule and omission witness")
        if row["section"] == "46" and row["clause_path"] == "2":
            required = {
                "Section46MembershipDeterminationFormula",
                "Section46OperationalMembershipFormula",
                "Section46FormulaApplication",
                "Section46FormulaApplication.compliant",
                "section46_2_act_provided_formula_is_required",
                "section46_2_no_act_provided_formula_countermodel",
                "section46_2_formula_must_determine_membership",
                "section46_2_formula_does_not_determine_membership_countermodel",
                "section46_2_applied_formula_determines_actual_membership",
                "section46_2_applied_formula_preserves_constitutional_membership_range",
                "section46_formula_mismatch_countermodel",
                "section46_formula_mismatch_is_not_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 46(2) must enforce the Act/formula duty and the operational formula-to-composition link")
        if row["section"] == "43":
            required = {
                "LegislativeAuthorityAllocation",
                "legislativeAuthorityAllocation",
                "section43_allocation_pairs_are_duplicate_free",
                "section43_each_sphere_has_exactly_one_legislative_institution",
                "section43_each_institution_is_vested_in_exactly_one_sphere",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 43 must preserve a duplicate-free one-to-one sphere/institution allocation")
        if row["section"] == "42" and row["clause_path"] == "5":
            required = {
                "PresidentialExtraordinarySummoning",
                "PresidentialExtraordinarySummoning.valid",
                "section42_5_preserves_permissive_may",
                "section42_5_authorises_extraordinary_sitting",
                "section42_5_summoning_available_at_any_time",
                "section42_5_special_business_purpose",
                "PresidentialSummoningExercise",
                "PresidentialSummoningExercise.constitutionallyPermitted",
                "section42_5_nonexercise_countermodel",
                "section42_5_nonexercise_is_constitutionally_permitted",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 42(5) must preserve permissive authority and non-compulsory exercise")
        if row["section"] == "42" and row["clause_path"] == "6":
            required = {
                "ParliamentSeatDetermination",
                "ParliamentSeatDetermination.valid",
                "section42_6_cape_town_is_constitutional_seat",
                "section42_6_alternative_seat_route_requires_act_and_both_cross_references",
                "section42_6_alternative_seat_excludes_cape_town",
                "section42_6_conflicting_seat_countermodel",
                "section42_6_conflicting_seat_is_not_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 42(6) must preserve mutually exclusive seat alternatives and both section 76 cross-references")
        if row["section"] == "72" and row["clause_path"] == "2":
            required = {
                "Section72PublicAccessAndParticipation",
                "Section72PublicAccessAndParticipation.valid",
                "section72_2_committee_exclusion_requires_justification",
                "section72_2_unjustified_committee_exclusion_countermodel",
                "section72_2_unjustified_committee_exclusion_is_noncompliant",
                "section72_2_no_exclusion_no_justification_trigger_countermodel",
                "section72_2_no_exclusion_does_not_require_justification",
                "section72_2_justified_committee_exclusion_witness",
                "section72_2_justified_committee_exclusion_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 72(2) must guard justified, unjustified and non-exclusion states")
        if row["section"] == "71" and row["clause_path"] == "1.1":
            required = {
                "Section71ProtectedPersons",
                "Section71ProtectedPersons.protected",
                "Section71UniversalPrivilege",
                "Section71UniversalPrivilege.compliant",
                "section71_1_every_protected_person_has_speech_freedom",
                "section71_1_a_protected_person_speech_witness",
                "section71_1_a_protected_person_speech_witness_is_compliant",
                "section71_1_a_missing_speech_freedom_countermodel",
                "section71_1_a_missing_speech_freedom_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(1)(a) must guard universal speech freedom, a positive protected-person witness and an omission countermodel")
        if row["section"] == "71" and row["clause_path"] == "1.2.1":
            required = {
                "Section71ProtectedPersons.protected",
                "Section71UniversalPrivilege",
                "Section71UniversalPrivilege.protectedMaterial",
                "Section71UniversalPrivilege.compliant",
                "section71_1_every_protected_person_has_material_immunity",
                "section71_1_said_material_has_each_immunity",
                "section71_1_produced_material_has_each_immunity",
                "section71_1_submitted_material_has_each_immunity",
                "section71_1_b_material_immunity_witness",
                "section71_1_b_material_immunity_witness_is_compliant",
                "section71_1_b_missing_civil_criminal_immunity_countermodel",
                "section71_1_b_missing_civil_criminal_immunity_is_noncompliant",
                "section71_1_b_missing_arrest_imprisonment_immunity_countermodel",
                "section71_1_b_missing_arrest_imprisonment_immunity_is_noncompliant",
                "section71_1_b_missing_damages_immunity_countermodel",
                "section71_1_b_missing_damages_immunity_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 71(1)(b) must preserve each protected material form and each immunity category")
        if row["section"] == "70" and row["clause_path"] == "1.1":
            required = {
                "Section70InternalControlAuthority",
                "Section70InternalControlAuthority.compliant",
                "Section70InternalControlExercise",
                "Section70InternalControlExercise.valid",
                "section70_1_a_internal_control_authority_is_not_compulsory_exercise",
                "section70_1_a_all_six_internal_control_exercise_witness",
                "section70_1_a_all_six_internal_control_exercise_is_valid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 70(1)(a) must separate internal-control powers from exercise")
        if row["section"] == "70" and row["clause_path"] == "1.2":
            required = {
                "Section70RuleMakingAuthority",
                "Section70RuleMakingAuthority.compliant",
                "section70_1_b_any_rules_made_must_have_all_five_due_regards",
                "section70_1_b_all_five_due_regards_witness",
                "section70_1_b_all_five_due_regards_witness_is_compliant",
                "section70_1_b_no_rules_witness",
                "section70_1_b_rulemaking_need_not_be_exercised",
                "section70_1_b_omitting_representative_democracy_is_noncompliant",
                "section70_1_b_omitting_participatory_democracy_is_noncompliant",
                "section70_1_b_omitting_accountability_is_noncompliant",
                "section70_1_b_omitting_transparency_is_noncompliant",
                "section70_1_b_omitting_public_involvement_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 70(1)(b) must preserve permissive rulemaking and all due-regard subjects")
        if row["section"] == "70" and row["clause_path"] == "2.1":
            required = {
                "Section70UniversalCommitteeRules",
                "Section70UniversalCommitteeRules.compliant",
                "section70_2_a_every_committee_has_all_six_rule_dimensions",
                "section70_2_a_all_six_committee_rule_dimensions_witness",
                "section70_2_a_all_six_committee_rule_dimensions_witness_is_compliant",
                "section70_2_a_omitting_establishment_is_noncompliant",
                "section70_2_a_omitting_composition_is_noncompliant",
                "section70_2_a_omitting_powers_is_noncompliant",
                "section70_2_a_omitting_functions_is_noncompliant",
                "section70_2_a_omitting_procedures_is_noncompliant",
                "section70_2_a_omitting_duration_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 70(2)(a) must preserve all six committee-rule dimensions")
        if row["section"] == "70" and row["clause_path"] == "2.2":
            required = {
                "Section70UniversalProvinceParticipation",
                "Section70UniversalProvinceParticipation.compliant",
                "section70_2_b_every_province_participates_consistently_with_democracy",
                "section70_2_b_province_participation_witness",
                "section70_2_b_province_participation_witness_is_compliant",
                "section70_2_b_omitting_province_participation_is_noncompliant",
                "section70_2_b_omitting_democratic_consistency_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 70(2)(b) must cover every province and democratic consistency")
        if row["section"] == "70" and row["clause_path"] == "2.3":
            required = {
                "Section70UniversalMinorityParticipation",
                "Section70UniversalMinorityParticipation.compliant",
                "section70_2_c_every_represented_minority_party_participates_on_section75_matters",
                "section70_2_c_minority_party_participation_witness",
                "section70_2_c_minority_party_participation_witness_is_compliant",
                "section70_2_c_omitting_council_participation_is_noncompliant",
                "section70_2_c_omitting_committee_participation_is_noncompliant",
                "section70_2_c_omitting_council_democratic_consistency_is_noncompliant",
                "section70_2_c_omitting_committee_democratic_consistency_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 70(2)(c) must preserve the section 75 minority-participation trigger")
        if row["section"] == "69" and row["clause_path"] == "1.1":
            required = {
                "Section69UniversalEvidencePowers",
                "Section69UniversalEvidencePowers.compliant",
                "section69_1_a_every_person_is_within_summons_authority",
                "section69_1_all_evidence_powers_witness",
                "section69_1_all_evidence_powers_witness_is_compliant",
                "section69_1_a_evidence_summons_is_required",
                "section69_1_a_document_summons_is_required",
                "Section69PowerExercise",
                "Section69PowerExercise.valid",
                "section69_1_permissive_powers_need_not_be_exercised",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 69(1)(a) must cover all persons and preserve permissive modality")
        if row["section"] == "69" and row["clause_path"] == "1.2":
            required = {
                "Section69UniversalEvidencePowers",
                "Section69UniversalEvidencePowers.compliant",
                "section69_1_b_every_person_or_institution_is_within_report_authority",
                "section69_1_all_evidence_powers_witness",
                "section69_1_all_evidence_powers_witness_is_compliant",
                "section69_1_b_person_report_authority_is_required",
                "section69_1_b_institution_report_authority_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 69(1)(b) must cover persons and institutions")
        if row["section"] == "69" and row["clause_path"] == "1.4":
            required = {
                "Section69SubmissionKind",
                "Section69UniversalEvidencePowers",
                "Section69UniversalEvidencePowers.compliant",
                "section69_1_d_every_interested_person_or_institution_is_within_receipt_authority",
                "section69_1_all_evidence_powers_witness",
                "section69_1_all_evidence_powers_witness_is_compliant",
                "section69_1_d_petition_receipt_is_required",
                "section69_1_d_representation_receipt_is_required",
                "section69_1_d_submission_receipt_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 69(1)(d) must preserve all interested submitter classes and submission kinds")
        if row["section"] == "59" and row["clause_path"] == "1":
            required = {
                "section59_1_a_universal_public_involvement_witness",
                "section59_1_a_universal_public_involvement_witness_is_compliant",
                "section59_1_b_open_public_proceedings_witness",
                "section59_1_b_open_public_proceedings_witness_is_valid",
                "section59_1_b_public_and_media_access_requires_reasonable_measures",
                "section59_1_b_search_may_extend_to_any_person",
                "section59_1_b_refusal_or_removal_requires_reasonable_measures",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 59(1) must preserve both public-involvement and open-proceedings duties")
        if row["section"] == "59" and row["clause_path"] == "1.1":
            required = {
                "Section59UniversalPublicInvolvement",
                "Section59UniversalPublicInvolvement.compliant",
                "section59_1_a_every_assembly_and_committee_process_facilitates_public_involvement",
                "section59_1_a_missing_committee_involvement_countermodel",
                "section59_1_a_every_committee_process_must_facilitate_involvement",
                "section59_1_a_universal_public_involvement_witness",
                "section59_1_a_universal_public_involvement_witness_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 59(1)(a) must universally cover Assembly and committee processes")
        if row["section"] == "59" and row["clause_path"] in {"1.2", "1.2.1", "1.2.2", "2"}:
            required_by_clause = {
                "1.2": {"section59_1_b_unreasonable_access_measure_countermodel", "section59_1_b_access_measures_must_be_reasonable", "section59_1_b_open_public_proceedings_witness", "section59_1_b_open_public_proceedings_witness_is_valid", "section59_1_b_public_and_media_access_requires_reasonable_measures", "section59_1_b_search_may_extend_to_any_person", "section59_1_b_refusal_or_removal_requires_reasonable_measures"},
                "1.2.1": {"section59_1_b_public_and_media_access_requires_reasonable_measures", "section59_1_b_open_public_proceedings_witness_is_valid"},
                "1.2.2": {"section59_1_b_search_may_extend_to_any_person", "section59_1_b_refusal_or_removal_requires_reasonable_measures", "section59_1_b_open_public_proceedings_witness_is_valid"},
                "2": {"section59_2_unjustified_committee_exclusion_countermodel", "section59_2_committee_exclusion_requires_justification", "section59_2_justified_committee_exclusion_witness", "section59_2_justified_committee_exclusion_is_valid", "section59_2_no_exclusion_witness", "section59_2_no_exclusion_is_valid"},
            }
            if not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 59 must preserve open-sitting, access and justified-exclusion safeguards")
        if row["section"] == "60":
            required_by_clause = {
                "1": {"Section60Province", "section60Provinces", "section60_province_catalogue_has_nine", "section60_province_catalogue_has_no_duplicates", "section60_every_constitutional_province_is_indexed", "Section60NCOPComposition", "Section60NCOPComposition.valid", "section60_ncop_has_nine_provincial_delegations", "section60_duplicate_province_assignment_countermodel", "section60_duplicate_province_assignment_is_invalid", "section60_ncop_composition_witness", "section60_ncop_composition_witness_is_valid"},
                "2": {"Section60ProvincialDelegation", "Section60ProvincialDelegation.valid", "section60_one_provincial_delegation_has_ten_delegates", "section60_four_special_delegates", "section60_six_permanent_delegates", "section60_three_other_special_delegates", "section60_provincial_delegation_witness", "section60_provincial_delegation_witness_is_valid"},
                "2.1": {"Section60SpecialPremierDelegate", "Section60SpecialPremierDelegate.valid", "section60_available_premier_holds_special_delegate_place", "section60_unavailable_premier_requires_designated_legislature_member", "section60_unavailable_premier_delegation_witness", "section60_unavailable_premier_delegation_witness_is_valid"},
                "2.1.1": {"Section60SpecialPremierDelegate", "Section60SpecialPremierDelegate.valid", "section60_available_premier_holds_special_delegate_place", "section60_unavailable_premier_requires_designated_legislature_member", "section60_unavailable_premier_delegation_witness", "section60_unavailable_premier_delegation_witness_is_valid"},
                "2.1.2": {"section60_three_other_special_delegates", "section60_provincial_delegation_witness", "section60_provincial_delegation_witness_is_valid"},
                "2.2": {"section60_six_permanent_delegates", "section60_permanent_delegates_follow_section61_2", "section60_provincial_delegation_witness", "section60_provincial_delegation_witness_is_valid"},
                "3": {"section60_premier_heads_delegation_when_available", "section60_unavailable_premier_requires_designated_head", "section60_unavailable_premier_delegation_witness", "section60_unavailable_premier_delegation_witness_is_valid", "section60_provincial_delegation_witness", "section60_provincial_delegation_witness_is_valid"},
            }
            if row["clause_path"] not in required_by_clause or not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 60 must preserve exact provincial coverage, delegation counts and both Premier fallback rules")
        if row["section"] == "58" and row["clause_path"] == "1.1":
            required = {
                "Section58ProtectedClasses",
                "Section58UniversalSpeechEntitlement",
                "Section58UniversalSpeechEntitlement.compliant",
                "section58_1_a_every_protected_person_has_qualified_speech_freedom",
                "section58_1_a_missing_deputy_minister_speech_countermodel",
                "section58_1_a_every_deputy_minister_has_speech_freedom",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 58(1)(a) must universally cover all three beneficiary classes")
        if row["section"] == "58" and row["clause_path"] in {"1.2.1", "1.2.2"}:
            required = {
                "Section58ProtectedClasses",
                "Section58UniversalCausalImmunity",
                "Section58UniversalCausalImmunity.compliant",
            }
            if row["clause_path"] == "1.2.1":
                required |= {
                    "section58_1_b_said_material_receives_each_immunity",
                    "section58_1_b_produced_material_receives_each_immunity",
                    "section58_1_b_submitted_material_receives_each_immunity",
                }
            if row["clause_path"] == "1.2.1":
                required |= {"section58_1_b_every_protected_person_has_primary_immunity"}
            if row["clause_path"] == "1.2.2":
                required |= {
                    "section58_1_b_every_protected_person_has_derivative_immunity",
                    "section58_1_b_missing_deputy_minister_derivative_immunity_countermodel",
                    "section58_1_b_every_deputy_minister_has_derivative_immunity",
                    "section58_1_b_unprotected_derivative_revelation_countermodel",
                    "section58_1_b_derivative_revelation_must_be_immune",
                }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 58(1)(b) must universally cover every beneficiary and causal immunity category")
        if row["section"] == "57" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "2.3", "2.4"}:
            required_by_clause = {
                "1": {"section57_1_a_internal_control_witness", "section57_1_a_internal_control_witness_is_valid", "section57_1_b_due_regard_witness", "section57_1_b_due_regard_witness_is_valid"},
                "1.1": {"section57_1_a_internal_control_witness", "section57_1_a_internal_control_witness_is_valid"},
                "1.2": {"section57_1_b_due_regard_witness", "section57_1_b_due_regard_witness_is_valid"},
                "2": {"section57_2_a_committee_framework_witness", "section57_2_a_committee_framework_witness_is_valid", "section57_universal_party_governance_witness", "section57_universal_party_governance_witness_is_compliant"},
                "2.1": {"section57_2_a_committee_framework_witness", "section57_2_a_committee_framework_witness_is_valid"},
                "2.2": {"Section57UniversalPartyGovernance", "Section57UniversalPartyGovernance.compliant", "section57_universal_party_governance_witness", "section57_universal_party_governance_witness_is_compliant", "section57_2_b_every_represented_minority_party_participates", "section57_2_b_missing_minority_participation_countermodel", "section57_2_b_omitting_minority_committee_participation_is_invalid"},
                "2.3": {"Section57UniversalPartyGovernance", "Section57UniversalPartyGovernance.compliant", "section57_universal_party_governance_witness", "section57_universal_party_governance_witness_is_compliant", "section57_2_c_every_represented_party_gets_proportionate_assistance", "section57_2_c_missing_proportionate_assistance_countermodel", "section57_2_c_omitting_proportionate_assistance_is_invalid"},
                "2.4": {"Section57UniversalPartyGovernance", "Section57UniversalPartyGovernance.compliant", "section57_universal_party_governance_witness", "section57_universal_party_governance_witness_is_compliant", "section57_2_d_largest_opposition_leader_is_recognised", "section57_2_d_missing_opposition_leader_recognition_countermodel", "section57_2_d_largest_opposition_leader_must_be_recognised"},
            }
            if not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 57 must preserve internal powers, committee duties and universal party guarantees")
        if row["section"] == "56":
            required_by_clause = {
                "1": {"Section56UniversalPowers", "Section56UniversalPowers.compliant", "section56_universal_compliant_witness", "section56_universal_compliant_witness_is_compliant", "section56_universal_scope_summons_and_reporting", "section56_summons_evidence_witness", "section56_summons_evidence_witness_is_valid", "section56_summons_documents_witness", "section56_summons_documents_witness_is_valid", "section56_lawful_compulsion_witness", "section56_lawful_compulsion_is_valid", "section56_unconnected_compulsion_countermodel", "section56_compulsion_without_a_or_b_connection_is_invalid"},
                "1.1": {"section56_universal_scope_summons_and_reporting", "section56_summons_evidence_witness", "section56_summons_evidence_witness_is_valid", "section56_summons_documents_witness", "section56_summons_documents_witness_is_valid"},
                "1.2": {"section56_universal_scope_summons_and_reporting", "section56_universal_compliant_witness", "section56_universal_compliant_witness_is_compliant"},
                "1.3": {"section56_compulsion_requires_lawful_basis_and_a_or_b", "section56_institution_compulsion_requires_lawful_basis_and_a_or_b", "section56_unauthorised_compulsion_countermodel", "section56_compulsion_without_authority_is_invalid", "section56_lawful_compulsion_witness", "section56_lawful_compulsion_is_valid", "section56_unconnected_compulsion_countermodel", "section56_compulsion_without_a_or_b_connection_is_invalid"},
                "1.4": {"section56_interested_persons_may_make_each_submission_type", "section56_interested_institutions_may_make_each_submission_type", "section56_petitions_and_submissions_witness", "section56_each_submission_type_is_available", "section56_universal_compliant_witness", "section56_universal_compliant_witness_is_compliant"},
            }
            if row["clause_path"] in required_by_clause and not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 56 must preserve universal target scope and bounded compulsion")
        if row["section"] == "55" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "2.2.1", "2.2.2"}:
            required_by_clause = {
                "1": {"section55_1_a_all_legislative_options_witness", "section55_1_a_all_legislative_options_are_available", "section55_1_b_non_money_initiative_witness", "section55_1_b_non_money_initiative_is_permitted", "section55_1_b_money_bill_initiative_countermodel", "section55_1_b_money_bill_initiative_is_excluded"},
                "1.1": {"section55_1_a_all_legislative_options_witness", "section55_1_a_all_legislative_options_are_available"},
                "1.2": {"section55_1_b_non_money_initiative_witness", "section55_1_b_non_money_initiative_is_permitted", "section55_1_b_money_bill_initiative_countermodel", "section55_1_b_money_bill_initiative_is_excluded"},
                "2": {"section55_universal_compliant_witness", "section55_universal_compliant_witness_is_compliant", "Section55AccountabilityAndOversight", "Section55AccountabilityAndOversight.compliant"},
                "2.1": {"section55_universal_compliant_witness", "section55_universal_compliant_witness_is_compliant", "section55_2_a_every_national_executive_organ_accountable", "section55_2_a_missing_accountability_countermodel", "section55_2_a_every_national_executive_organ_must_be_accountable"},
                "2.2": {"section55_universal_compliant_witness", "section55_universal_compliant_witness_is_compliant", "section55_2_b_oversight_scope_witness", "section55_2_b_all_express_oversight_objects_are_included", "section55_2_b_oversight_scope"},
                "2.2.1": {"section55_2_b_oversight_scope_witness", "section55_2_b_all_express_oversight_objects_are_included", "section55_2_b_oversight_scope"},
                "2.2.2": {"section55_universal_compliant_witness", "section55_universal_compliant_witness_is_compliant", "section55_2_b_every_organ_of_state_under_oversight", "section55_2_b_missing_organ_oversight_countermodel", "section55_2_b_every_organ_of_state_must_be_under_oversight"},
            }
            if not required_by_clause[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {line}: section 55 must preserve legislative powers and universal accountability/oversight scope")
        if row["section"] == "53" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "2", "2.1", "2.2"}:
            required_by_clause = {
                "1": {"section53_1_1_bill_quorum_boundary_witness", "section53_1_1_bill_quorum_minimum_majority_is_valid", "section53_1_2_other_quorum_one_third_boundary_witness", "section53_1_2_other_quorum_one_third_boundary_is_valid", "section53_1_3_votes_cast_majority_boundary_witness", "section53_1_3_votes_cast_minimum_majority_is_valid"},
                "1.1": {"section53_1_1_bill_quorum_below_majority_countermodel", "section53_1_1_bill_quorum_below_majority_is_invalid", "section53_1_1_bill_quorum_boundary_witness", "section53_1_1_bill_quorum_minimum_majority_is_valid"},
                "1.2": {"section53_1_2_other_quorum_below_one_third_countermodel", "section53_1_2_other_quorum_below_one_third_is_invalid", "section53_1_2_other_quorum_one_third_boundary_witness", "section53_1_2_other_quorum_one_third_boundary_is_valid"},
                "1.3": {"section53_1_3_equal_votes_countermodel", "section53_1_3_equal_votes_do_not_form_majority", "section53_1_3_votes_cast_majority_boundary_witness", "section53_1_3_votes_cast_minimum_majority_is_valid"},
                "2": {"section53_2_no_deliberative_vote_outside_two_thirds_exception", "section53_2_ordinary_deliberative_vote_countermodel", "section53_2_ordinary_deliberative_vote_is_invalid", "section53_2_tie_without_deciding_vote_countermodel", "section53_2_tie_without_deciding_vote_is_invalid", "section53_2_tie_with_deciding_vote_witness", "section53_2_tie_with_deciding_vote_is_compliant", "section53_2_deliberative_vote_two_thirds_boundary_witness", "section53_2_deliberative_vote_two_thirds_boundary_is_valid", "section53_2_cast_deliberative_vote_requires_two_thirds_exception"},
                "2.1": {"section53_2_tie_without_deciding_vote_countermodel", "section53_2_tie_without_deciding_vote_is_invalid", "section53_2_tie_with_deciding_vote_witness", "section53_2_tie_with_deciding_vote_is_compliant"},
                "2.2": {"section53_2_deliberative_vote_below_two_thirds_countermodel", "section53_2_deliberative_vote_below_two_thirds_is_invalid", "section53_2_deliberative_vote_two_thirds_boundary_witness", "section53_2_deliberative_vote_two_thirds_boundary_is_valid", "section53_2_cast_deliberative_vote_requires_two_thirds_exception"},
            }
            missing = required_by_clause[row["clause_path"]] - set(declarations)
            if missing:
                fail(f"line {line}: section 53 clause {row['clause_path']} missing declarations: {sorted(missing)}")
        if row["section"] == "52" and row["clause_path"] == "1":
            required = {
                "section52_1_speaker_election_is_mandatory",
                "section52_1_deputy_speaker_election_is_mandatory",
                "section52_1_speaker_must_be_assembly_member",
                "section52_1_deputy_speaker_must_be_assembly_member",
                "section52_1_omitted_deputy_speaker_countermodel",
                "section52_1_omitting_deputy_speaker_is_invalid",
                "section52_1_external_deputy_speaker_countermodel",
                "section52_1_external_deputy_speaker_is_invalid",
                "section52_1_omitted_speaker_countermodel",
                "section52_1_omitting_speaker_is_invalid",
                "section52_1_external_speaker_countermodel",
                "section52_1_external_speaker_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 52(1) must separately require both offices and Assembly-member eligibility")
        if row["section"] == "52" and row["clause_path"] == "2":
            required = {
                "section52_2_unallocated_speaker_election_countermodel",
                "section52_2_unallocated_speaker_election_is_invalid",
                "section52_2_wrong_deputy_election_presiding_officer_countermodel",
                "section52_2_wrong_deputy_election_presiding_officer_is_invalid",
                "section52_2_designated_judge_witness",
                "section52_2_designated_judge_route_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 52(2) must preserve the distinct presiding authority for each election")
        if row["section"] == "51" and row["clause_path"] == "1":
            required = {
                "section51_1_first_sitting_within_fourteen_days",
                "section51_1_late_first_sitting_countermodel",
                "section51_1_first_sitting_after_fourteen_days_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 51(1) must require the first sitting within 14 days")
        if row["section"] == "49" and row["clause_path"] == "2":
            required = {
                "section49_2_dissolution_triggers_election_within_90_days",
                "section49_2_term_expiry_triggers_election_within_90_days",
                "section49_2_dissolution_deadline_countermodel",
                "section49_2_dissolution_over_90_days_is_invalid",
                "section49_2_term_expiry_deadline_countermodel",
                "section49_2_term_expiry_over_90_days_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 49(2) must keep dissolution and term-expiry deadline clocks distinct")
        if row["section"] == "45":
            required_by_clause = {
                "1": {
                    "Section45JointRulesCommitteeComplete",
                    "Section45JointRulesCommitteeComplete.valid",
                    "section45_1_integrated_model_preserves_parent_and_all_four_paragraphs",
                    "section45_1_joint_rules_committee_establishment_is_mandatory",
                    "section45_1_missing_joint_rules_committee_countermodel",
                    "section45_1_rules_and_orders_are_mandatory",
                    "section45_1_missing_rules_and_orders_countermodel",
                    "section45_1_rules_must_concern_joint_business",
                    "section45_1_wrong_business_countermodel",
                    "section45_1_enumerated_matters_cannot_be_omitted",
                    "section45_1_omitted_enumerated_matters_countermodel",
                },
                "2": {
                    "Section45JointCommitteeParticipant",
                    "Section45PrivilegeParityAssessment",
                    "Section45PrivilegeParityAssessment.compliant",
                    "section45_2_joint_committee_preserves_each_privilege_and_immunity",
                    "section45_2_missing_ncop_privilege_countermodel",
                    "section45_2_withholding_a_joint_committee_privilege_is_invalid",
                    "section45_2_missing_cabinet_privilege_countermodel",
                    "section45_2_withholding_a_cabinet_privilege_is_invalid",
                    "section45_2_missing_assembly_privilege_countermodel",
                    "section45_2_withholding_an_assembly_privilege_is_invalid",
                },
                "1.1": {
                    "section45_1a_procedures_facilitate_legislative_process",
                    "section45_1a_time_limit_may_be_set_for_any_step",
                    "section45_1_a_facilitation_is_required",
                    "section45_1_a_missing_facilitation_countermodel",
                    "section45_1_a_time_limit_power_must_be_preserved",
                    "section45_1_a_missing_time_limit_power_countermodel",
                },
                "1.2": {
                    "section45_1b_joint_committee_has_both_houses_represented",
                    "section45_1b_referred_bill_is_within_sections74_or75",
                    "section45_1b_committee_considers_referred_bill",
                    "section45_1b_committee_reports_on_referred_bill",
                    "section45_1_b_joint_committee_is_required",
                    "section45_1_b_no_joint_committee_countermodel",
                    "section45_1_b_both_houses_must_be_represented",
                    "section45_1_b_missing_house_representation_countermodel",
                    "section45_1_b_referred_bill_scope_is_limited",
                    "section45_1_b_wrong_bill_scope_countermodel",
                    "section45_1_b_referred_bill_must_be_considered",
                    "section45_1_b_no_consideration_countermodel",
                    "section45_1_b_referred_bill_must_be_reported",
                    "section45_1_b_no_report_countermodel",
                },
                "1.3": {
                    "section45_1c_constitutional_review_committee_established",
                    "section45_1c_constitution_reviewed_at_least_annually",
                    "section45_1_c_review_committee_is_required",
                    "section45_1_c_no_review_committee_countermodel",
                    "section45_1_c_annual_review_is_required",
                    "section45_1_c_no_annual_review_countermodel",
                },
                "1.4": {
                    "section45_1d_regulates_joint_rules_committee_business",
                    "section45_1d_regulates_mediation_committee_business",
                    "section45_1d_regulates_constitutional_review_committee_business",
                    "section45_1d_regulates_paragraph_b_joint_committee_business",
                    "section45_1_d_joint_rules_business_must_be_regulated",
                    "section45_1_d_missing_joint_rules_regulation_countermodel",
                    "section45_1_d_mediation_business_must_be_regulated",
                    "section45_1_d_missing_mediation_regulation_countermodel",
                    "section45_1_d_review_business_must_be_regulated",
                    "section45_1_d_missing_review_regulation_countermodel",
                    "section45_1_d_paragraph_b_business_must_be_regulated",
                    "section45_1_d_missing_paragraph_b_regulation_countermodel",
                },
                "1.4.1": {
                    "section45_1d_regulates_joint_rules_committee_business",
                    "section45_1_d_joint_rules_business_must_be_regulated",
                    "section45_1_d_missing_joint_rules_regulation_countermodel",
                },
                "1.4.2": {
                    "section45_1d_regulates_mediation_committee_business",
                    "section45_1_d_mediation_business_must_be_regulated",
                    "section45_1_d_missing_mediation_regulation_countermodel",
                },
                "1.4.3": {
                    "section45_1d_regulates_constitutional_review_committee_business",
                    "section45_1_d_review_business_must_be_regulated",
                    "section45_1_d_missing_review_regulation_countermodel",
                },
                "1.4.4": {
                    "section45_1d_regulates_paragraph_b_joint_committee_business",
                    "section45_1_d_paragraph_b_business_must_be_regulated",
                    "section45_1_d_missing_paragraph_b_regulation_countermodel",
                },
            }
            required = required_by_clause.get(row["clause_path"], set())
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 45 clause lacks its specific rule and omission witnesses")
        if not declarations:
            fail(f"line {line}: mapped clause needs at least one Lean declaration")
        for declaration in declarations:
            if declaration not in lean_text:
                fail(f"line {line}: referenced Lean declaration is missing: {declaration}")

    if seen != set(index_by_key):
        fail("audit does not cover the exact indexed Chapter 4 clause set, including section 48 text")
    print("Validated all 320 Chapter 4 numbered clauses: 320 MODELLED, 0 PARTIAL; historical-source-only.")


if __name__ == "__main__":
    main()
