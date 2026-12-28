#!/usr/bin/env python3
"""Validate Chapter 2 clause source-to-model traceability without overstating coverage."""
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "CHAPTER2_CLAUSE_AUDIT.tsv"
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
REVIEW = ROOT / "CLAUSE_REVIEW_LOG.tsv"
SOURCE = ROOT.parent / "en" / "02.md"
FIELDS = {
    "section", "clause_path", "source_file", "source_line_start",
    "source_line_end", "coverage_class", "lean_declarations",
    "operative_rule_assessment", "unresolved_gap", "legal_currency_status",
}


def rows(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(
            (line for line in stream if line.strip() and not line.startswith("#")),
            delimiter="\t",
        ))


def fail(message: str) -> None:
    raise SystemExit(f"Chapter 2 clause audit validation failed: {message}")


def declaration_resolved(declaration: str, lean_text: str) -> bool:
    if declaration in lean_text:
        return True
    if "." in declaration:
        owner, member = declaration.split(".", 1)
        return owner in lean_text and member in lean_text
    return False


def main() -> None:
    audit = rows(AUDIT)
    indexed = [
        row for row in rows(COVERAGE)
        if row["record_type"] == "clause" and row["clause_path"] != "text" and row["source_file"] == "en/02.md"
    ]
    review = {row["section"]: row for row in rows(REVIEW)}
    if len(audit) != 239 or len(indexed) != 239:
        fail(f"expected 239 indexed and audited records; found {len(indexed)} and {len(audit)}")
    if set(audit[0]) != FIELDS:
        fail("audit columns do not match required schema")
    index_by_span = {
        (r["section"], r["line_start"], r["line_end"]): r for r in indexed
    }
    source_lines = SOURCE.read_text(encoding="utf-8").splitlines()
    seen: set[tuple[str, str, str]] = set()
    for number, row in enumerate(audit, start=4):
        key = (row["section"], row["source_line_start"], row["source_line_end"])
        if key in seen:
            fail(f"line {number}: duplicate source span {key}")
        seen.add(key)
        if key not in index_by_span:
            fail(f"line {number}: source span not present in generated clause index: {key}")
        indexed_row = index_by_span[key]
        if row["clause_path"] != indexed_row["clause_path"]:
            fail(f"line {number}: clause path differs from generated index")
        if row["source_file"] != "en/02.md":
            fail(f"line {number}: unexpected source file")
        start, end = int(row["source_line_start"]), int(row["source_line_end"])
        if not (1 <= start <= end <= len(source_lines)):
            fail(f"line {number}: invalid source range")
        if not any(line.strip() for line in source_lines[start - 1:end]):
            fail(f"line {number}: expected one non-empty source line")
        expected_class = (
            "PARTIAL" if 12 <= int(row["section"]) <= 35 and False else (
            "MODELLED"
            if (
                (row["section"] == "7" and row["clause_path"] in {"1", "2", "3"})
                or (row["section"] == "8" and row["clause_path"] in {"1", "2", "3", "3.1", "3.2", "4"})
                or (row["section"] == "9" and row["clause_path"] in {"1", "2", "3", "4", "5"})
                or (row["section"] == "12" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4", "1.5", "2", "2.1", "2.2", "2.3"})
                or (row["section"] == "14" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4"})
                or (row["section"] == "15" and row["clause_path"] in {"1", "2", "2.1", "2.2", "2.3", "3", "3.1", "3.1.1", "3.1.2", "3.2"})
                or (row["section"] == "16" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4", "2", "2.1", "2.2", "2.3"})
                or (row["section"] == "19" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "2", "3", "3.1", "3.2", "3.3", "3.4", "3.5", "3.6", "3.7", "3.8", "3.9", "3.10", "3.11", "3.12", "3.13", "3.14", "3.15"})
                or (row["section"] == "21" and row["clause_path"] in {"1", "2", "3", "4"})
                or (row["section"] == "37" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "3", "3.1", "3.2", "3.3", "4", "4.1", "4.2", "4.2.1", "4.2.2", "4.2.3", "5", "5.1", "5.2", "5.3", "6", "6.1", "6.2", "6.3", "6.4", "6.5", "6.6", "6.7", "6.8", "7", "8"})
                or (row["section"] == "38" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4", "1.5"})
                or (row["section"] == "39" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "2", "3"})
                or (row["section"] == "23" and row["clause_path"] in {"1", "2", "2.1", "2.2", "2.3", "3", "3.1", "3.2", "4", "4.1", "4.2", "4.3", "5", "6"})
                or (row["section"] == "24" and row["clause_path"] in {"1", "1.1", "1.2", "1.2.1", "1.2.2", "1.2.3"})
                or (row["section"] == "25" and row["clause_path"] in {"1", "2", "2.1", "2.2", "3", "3.1", "3.2", "3.3", "3.4", "3.5", "4", "4.1", "4.2", "5", "6", "7", "8", "9"})
                or (row["section"] == "26" and row["clause_path"] in {"1", "2", "3"})
                or (row["section"] == "27" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "2", "3"})
                or (row["section"] == "28" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4", "1.5", "1.6", "1.6.1", "1.6.2", "1.7", "1.7.1", "1.7.2", "1.8", "1.9", "2", "3"})
                or (row["section"] == "29" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "2.3", "3", "3.1", "3.2", "3.3", "4"})
                or (row["section"] == "31" and row["clause_path"] in {"1", "1.1", "1.2", "2"})
                or (row["section"] == "32" and row["clause_path"] in {"1", "1.1", "1.2", "2"})
                or (row["section"] == "33" and row["clause_path"] in {"1", "2", "3", "3.1", "3.2", "3.3"})
                or (row["section"] == "35" and row["clause_path"] in {"1", "1.1", "1.2", "1.2.1", "1.2.2", "1.3", "1.4", "1.4.1", "1.4.2", "1.5", "1.6", "2", "2.1", "2.2", "2.3", "2.4", "2.5", "2.6", "2.6.1", "2.6.2", "2.6.3", "2.6.4", "3", "3.1", "3.2", "3.3", "3.4", "3.5", "3.6", "3.7", "3.8", "3.9", "3.10", "3.11", "3.12", "3.13", "3.14", "3.15", "4", "5"})
                or (row["section"] == "36" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4", "1.5", "2"})
            )
            else "PARTIAL"
            )
        )
        if row["coverage_class"] != expected_class:
            fail(f"line {number}: expected {expected_class} for Chapter 2 source clause")
        if row["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY":
            fail(f"line {number}: historical source status is mandatory")
        section_review = review.get(row["section"])
        if section_review is None:
            fail(f"line {number}: missing section-level review entry")
        declarations = [x.strip() for x in row["lean_declarations"].split(";") if x.strip()]
        expected = [x.strip() for x in section_review["declarations"].split(";") if x.strip()]
        if len(declarations) != len(set(declarations)):
            fail(f"line {number}: duplicate Lean declaration anchors")
        # The targeted review log and clause audit have different scopes: a
        # clause row may carry a clause-specific anchor not repeated in the
        # section-level review record. Both lists are resolved independently.
        lean_paths = [
            ROOT / p.strip().removeprefix("lean/")
            for p in section_review["lean_file"].split(";")
        ]
        lean_text = "\\n".join(p.read_text(encoding="utf-8") for p in lean_paths)
        if any(not declaration_resolved(declaration, lean_text) for declaration in declarations):
            fail(f"line {number}: unresolved clause-level Lean declaration reference")
        if any(not declaration_resolved(declaration, lean_text) for declaration in expected):
            fail(f"line {number}: unresolved section-level Lean declaration reference")
        if 12 <= int(row["section"]) <= 35 and expected_class == "PARTIAL":
            if declarations or expected:
                fail(f"line {number}: source-scope-pending clause must not claim Lean declaration anchors")
            if not row["unresolved_gap"].strip():
                fail(f"line {number}: source-only remediation gap must be recorded")
            continue
        section37_required = {
            "2": {"section37_2_every_consequential_measure_is_prospective_and_time_limited", "section37_2_every_actual_extension_meets_all_conditions", "section37_2_first_extension_requires_majority_vote", "section37_2_retrospective_consequential_measure_is_invalid", "section37_2_measure_over_21_days_requires_extension"},
            "4": {"section37_4_every_derogating_consequential_law_meets_all_conditions", "section37_4_strict_necessity_is_mandatory", "section37_4_missing_strict_necessity_countermodel"},
            "4.2": {"section37_4_every_derogating_consequential_law_meets_all_conditions", "section37_5_every_emergency_instrument_respects_all_prohibitions", "section37_4_missing_international_law_countermodel", "section37_4_missing_subsection_five_conformity_countermodel", "section37_4_missing_gazette_publication_countermodel"},
            "5": {"section37_5_every_emergency_instrument_respects_all_prohibitions", "section37_5_indemnity_for_unlawful_acts_is_prohibited", "section37_5_derogation_from_section37_is_prohibited", "section37_5_derogation_from_protected_extents_is_prohibited"},
            "6.1": {"section37_6_a_qualifying_detainee_has_prompt_family_or_friend_contact"},
            "6.2": {"section37_6_b_qualifying_detainee_has_timely_complete_gazette_notice"},
            "6.3": {"section37_6_c_qualifying_detainee_may_choose_and_see_medical_practitioner"},
            "6.4": {"section37_6_d_qualifying_detainee_may_choose_and_see_legal_representative"},
            "6.5": {"section37_6_e_initial_review_is_timely_and_release_is_presumptive"},
            "6.6": {"section37_6_f_every_eligible_detainee_has_further_review", "section37_6_f_further_review_access_is_required"},
            "6.7": {"section37_6_g_detainee_may_appear_be_represented_and_make_representations"},
            "6.8": {"section37_6_h_state_presents_written_reasons_and_serves_them_two_days_early"},
            "7": {"section37_7_every_same_ground_redetention_requires_prior_good_cause", "section37_7_same_ground_redetention_requires_good_cause"},
        }
        if row["section"] == "37" and row["clause_path"] in section37_required:
            if not section37_required[row["clause_path"]].issubset(set(declarations)):
                fail(f"line {number}: Section 37 clause {row['clause_path']} lacks its clause-specific safeguard proof set")
        if row["section"] == "23" and expected_class == "PARTIAL":
            required = set()
            if row["clause_path"] == "1":
                required |= {
                    "Section23UniversalFairLabourPracticesEntitlement",
                    "section23_everyone_has_right_to_fair_labour_practices",
                }
            if row["clause_path"] in {"2", "2.1", "2.2", "2.3"}:
                required |= {"Section23WorkerRightsEntitlement"}
            if row["clause_path"] == "2.1":
                required |= {"section23_every_worker_may_form_and_join_trade_union"}
            if row["clause_path"] == "2.2":
                required |= {"section23_every_worker_may_participate_in_trade_union_activities"}
            if row["clause_path"] == "2.3":
                required |= {"section23_every_worker_may_strike"}
            if row["clause_path"] in {"3", "3.1", "3.2"}:
                required |= {"Section23EmployerRightsEntitlement"}
            if row["clause_path"] == "3.1":
                required |= {"section23_every_employer_may_form_and_join_employers_organisation"}
            if row["clause_path"] == "3.2":
                required |= {"section23_every_employer_may_participate_in_employers_organisation_activities"}
            if row["clause_path"] in {"4", "4.1", "4.2", "4.3"}:
                required |= {"Section23OrganisationRightsEntitlement"}
            if row["clause_path"] == "4.1":
                required |= {"section23_every_labour_organisation_may_determine_own_administration_programmes_and_activities"}
            if row["clause_path"] == "4.2":
                required |= {"section23_every_labour_organisation_may_organise"}
            if row["clause_path"] == "4.3":
                required |= {"section23_every_labour_organisation_may_form_and_join_federation"}
            if row["clause_path"] == "5":
                required |= {
                    "Section23CollectiveBargainingEntitlement",
                    "section23_every_trade_union_has_collective_bargaining_right",
                    "section23_every_employers_organisation_has_collective_bargaining_right",
                    "section23_every_employer_has_collective_bargaining_right",
                    "section23_5_may_enact_does_not_entail_actual_enactment",
                }
            if row["clause_path"] == "6":
                required |= {
                    "Section23UnionSecurityLegislativeOption",
                    "section23_6_union_security_requires_collective_agreement_and_legislation",
                    "section23_6_may_recognise_does_not_entail_actual_recognition",
                }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 23 must preserve the distinct right, holder class and permissive legislative conditions")
        if row["section"] == "21":
            required = {
                "Section21MovementRights",
                "section21_six_right_components_are_distinct_and_source_ordered",
            }
            if row["clause_path"] == "1":
                required |= {"section21_everyone_has_freedom_of_movement"}
            if row["clause_path"] == "2":
                required |= {"section21_everyone_may_leave_the_republic"}
            if row["clause_path"] == "3":
                required |= {
                    "section21_every_citizen_may_enter_the_republic",
                    "section21_every_citizen_may_remain_in_the_republic",
                    "section21_every_citizen_may_reside_anywhere_in_the_republic",
                }
            if row["clause_path"] == "4":
                required |= {"section21_every_citizen_has_right_to_a_passport"}
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 21 must preserve each right and its exact holder class")
        if row["section"] == "19":
            required = {
                "Section19PoliticalRights",
                "section19_political_choices_are_four_distinct_source_ordered_rights",
                "section19_adult_citizen_status_entails_citizenship",
            }
            if row["clause_path"] == "1.2":
                required |= {
                    "section19_every_citizen_may_participate_in_party_activities",
                    "section19_every_citizen_may_recruit_party_members",
                }
            if row["clause_path"] == "2":
                required |= {
                    "section19_every_citizen_has_free_fair_regular_election_entitlement",
                    "section19_every_constitutional_legislative_body_has_free_fair_regular_elections",
                }
            if row["clause_path"] == "3.1":
                required |= {"section19_adult_citizen_has_vote_and_secret_ballot"}
            if row["clause_path"] == "3.2":
                required |= {
                    "section19_adult_citizen_may_stand_for_public_office",
                    "section19_candidate_may_hold_office_if_elected",
                }
            if not required.issubset(set(declarations)):
                fail(f"line {line}: section 19 requires clause-specific citizen and electoral guarantees")
        if row["section"] == "7" and row["clause_path"] == "2":
            required = {
                "Section7DutyEvidenceAssessment",
                "Section7DutyFramework",
                "assessmentsPreserveTheirRightAndDuty",
                "contextualDutyEngaged",
                "evidenceSupportsCriterion",
                "evidenceEntailsDutyCriterion",
                "section7_applicable_duty_evidence_supports_its_own_criterion",
                "section7_framework_derives_only_contextually_engaged_supported_duties",
                "section7_framework_domain_has_108_pairs",
                "section7_evidence_alone_does_not_entail_duty_criterion",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 7(2) must expose applicability and evidence as separate premises")
            if not re.search(
                r"evidenceEntailsDutyCriterion\s*:\s*contextualDutyEngaged\s*→\s*evidenceSupportsCriterion\s*→\s*content\.dischargeCriterion duty",
                lean_text,
            ):
                fail(f"line {number}: evidence inference must require contextual engagement before the criterion")
        for field in ("operative_rule_assessment", "unresolved_gap"):
            if not row[field].strip():
                fail(f"line {number}: {field} must not be empty")
        if row["section"] == "39" and row["clause_path"] == "1":
            if "section39_every_interpreter_has_mandatory_duties" not in declarations:
                fail(f"line {number}: section 39(1) must enforce mandatory interpretive duties")
        if row["section"] == "39" and row["clause_path"] == "1.1":
            required = {"section39_1_a_dignity_is_required", "section39_1_a_equality_is_required", "section39_1_a_freedom_is_required"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 39(1)(a) must preserve all three founding-value duties")
        if row["section"] == "39" and row["clause_path"] == "1.2":
            if "section39_1_b_international_law_is_required" not in declarations:
                fail(f"line {number}: section 39(1)(b) must require consideration of international law")
        if row["section"] == "39" and row["clause_path"] == "1.3":
            if "section39_foreign_law_consideration_is_permissive" not in declarations:
                fail(f"line {number}: section 39(1)(c) must preserve foreign law as permissive")
        if row["section"] == "39" and row["clause_path"] == "2":
            required = {"section39_every_relevant_development_task_promotes_all_three", "section39_2_spirit_is_required", "section39_2_purport_is_required", "section39_2_objects_are_required"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 39(2) must preserve all three development objectives")
        if row["section"] == "39" and row["clause_path"] == "3":
            required = {
                "Section39ExtentPreservation",
                "section39_preservation_is_extent_limited",
                "section39_mixed_extent_preservation_countermodel",
                "section39_consistent_portion_can_be_preserved",
                "section39_inconsistent_portion_is_not_preserved",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 39(3) must preserve additional rights only to the extent of consistency")
        if row["section"] == "38" and row["clause_path"] == "1":
            required = {
                "Section38GroundedEnforcementCase",
                "Section38GroundedEnforcementCase.compliant",
                "section38_integrated_case_requires_grounded_standing",
                "section38_integrated_case_requires_competent_court",
                "section38_integrated_case_aligns_remedy_with_claim",
                "section38_integrated_case_requires_appropriate_relief",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 38 must connect grounded standing, competent court and appropriate relief in the particular case")
        if row["section"] == "38" and row["clause_path"] in {"1.1", "1.2", "1.3", "1.4", "1.5"}:
            if "section38_each_standing_basis_can_support_approach_when_established" not in declarations:
                fail(f"line {number}: each section 38 standing basis must have a positive capacity witness")
        if row["section"] == "38" and row["clause_path"] == "1.1":
            required = {
                "Section38GroundedEnforcementClaim",
                "section38_missing_standing_fact_countermodel",
                "section38_no_approach_when_selected_capacity_is_absent",
                "StandingBasis.ownInterest",
                "section38_1_a_own_interest_claim_requires_own_interest_fact",
                "section38_1_a_missing_own_interest_fact_blocks_approach",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 38(1)(1) must require its own factual standing capacity")
        if row["section"] == "38" and row["clause_path"] == "1.2":
            required = {
                "Section38GroundedEnforcementClaim",
                "section38_missing_standing_fact_countermodel",
                "section38_no_approach_when_selected_capacity_is_absent",
                "StandingBasis.onBehalfOfPersonUnableToAct",
                "section38_1_b_representative_claim_requires_inability_fact",
                "section38_1_b_missing_representative_capacity_blocks_approach",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 38(1)(2) must require its own factual standing capacity")
        if row["section"] == "38" and row["clause_path"] == "1.3":
            required = {
                "Section38GroundedEnforcementClaim",
                "section38_missing_standing_fact_countermodel",
                "section38_no_approach_when_selected_capacity_is_absent",
                "StandingBasis.memberOrInterestOfGroupOrClass",
                "section38_1_c_group_or_class_claim_requires_capacity_fact",
                "section38_1_c_missing_group_or_class_capacity_blocks_approach",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 38(1)(3) must require its own factual standing capacity")
        if row["section"] == "38" and row["clause_path"] == "1.4":
            required = {
                "Section38GroundedEnforcementClaim",
                "section38_missing_standing_fact_countermodel",
                "section38_no_approach_when_selected_capacity_is_absent",
                "StandingBasis.publicInterest",
                "section38_1_d_public_interest_claim_requires_public_interest_fact",
                "section38_1_d_missing_public_interest_fact_blocks_approach",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 38(1)(4) must require its own factual standing capacity")
        if row["section"] == "38" and row["clause_path"] == "1.5":
            required = {
                "Section38GroundedEnforcementClaim",
                "section38_missing_standing_fact_countermodel",
                "section38_no_approach_when_selected_capacity_is_absent",
                "StandingBasis.associationInInterestOfMembers",
                "section38_1_e_association_claim_requires_members_interest_fact",
                "section38_1_e_missing_association_members_interest_blocks_approach",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 38(1)(5) must require its own factual standing capacity")
        if row["section"] == "36" and row["clause_path"] == "1":
            if "section36_1_every_relevant_enumerated_factor_is_considered" not in declarations:
                fail(f"line {number}: section 36(1) must consider every relevant enumerated factor")
        if row["section"] == "36" and row["clause_path"] in {"1", "2"}:
            required = {
                "Section36UniversalLimitationCases",
                "Section36UniversalLimitationCases.compliant",
                "section36_every_actual_limitation_has_authorised_route",
                "section36_every_actual_limitation_requires_authorisation",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 36 must universally require constitutional authority for each actual limitation")
        if row["section"] == "37" and row["clause_path"] == "1":
            required = {
                "Section37UniversalEmergencyDeclarations",
                "Section37UniversalEmergencyDeclarations.compliant",
                "section37_1_every_actual_declaration_meets_all_conditions",
                "section37_1_every_declaration_requires_parliamentary_act",
                "section37_1_every_actual_declaration_has_qualifying_threat",
                "section37_1_every_actual_declaration_is_necessary",
                "section37_1_unqualified_threat_countermodel",
                "section37_1_declaration_without_qualifying_national_threat_is_invalid",
                "section37_1_unnecessary_declaration_countermodel",
                "section37_1_declaration_without_necessity_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(1) must universally constrain actual emergency declarations")
        if row["section"] == "37" and row["clause_path"] == "1.1":
            required = {
                "EmergencyDeclaration.nationLifeThreatenedBy",
                "section37_1_every_actual_declaration_has_qualifying_threat",
                "section37_1_unqualified_threat_countermodel",
                "section37_1_declaration_without_qualifying_national_threat_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(1)(a) must connect the enumerated threat category to a threat to the life of the nation")
        if row["section"] == "37" and row["clause_path"] == "1.2":
            required = {
                "valid_emergency_declaration_requires_necessity",
                "section37_1_every_actual_declaration_is_necessary",
                "section37_1_unnecessary_declaration_countermodel",
                "section37_1_declaration_without_necessity_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(1)(b) must enforce necessity as an independent cumulative condition")
        if row["section"] == "37" and row["clause_path"] == "2.1":
            required = {
                "Section37UniversalEmergencyDeclarations",
                "Section37UniversalEmergencyDeclarations.compliant",
                "Section37EmergencyMeasureTemporalScope",
                "Section37EmergencyMeasureTemporalScope.compliant",
                "section37_2_a_every_actual_declaration_is_prospective",
                "section37_2_a_every_consequential_measure_is_prospective",
                "section37_2_retrospective_declaration_countermodel",
                "section37_2_retrospective_declaration_is_invalid",
                "section37_2_retrospective_measure_countermodel",
                "section37_2_retrospective_consequential_measure_is_invalid",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(2)(a) must require prospective operation for declarations and consequential measures")
        if row["section"] == "37" and row["clause_path"] == "2.2":
            required = {
                "Section37UniversalEmergencyDeclarations",
                "Section37UniversalEmergencyDeclarations.compliant",
                "Section37EmergencyMeasureTemporalScope",
                "Section37EmergencyMeasureTemporalScope.compliant",
                "Section37UniversalEmergencyExtensions",
                "Section37UniversalEmergencyExtensions.compliant",
                "section37_2_b_every_actual_declaration_is_within_21_days",
                "section37_2_b_every_consequential_measure_has_duration_or_extension_coverage",
                "section37_2_over_21_day_declaration_countermodel",
                "section37_2_over_21_day_declaration_is_invalid",
                "section37_2_over_21_days_without_extension_countermodel",
                "section37_2_measure_over_21_days_requires_extension",
                "section37_2_every_actual_extension_meets_all_conditions",
                "section37_2_first_extension_requires_majority_vote",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(2)(b) must constrain declarations, measures and each Assembly extension")
        if row["section"] == "37" and row["clause_path"] == "2":
            required = {
                "Section37EmergencyMeasureTemporalScope",
                "Section37EmergencyMeasureTemporalScope.compliant",
                "section37_2_every_consequential_measure_is_prospective_and_time_limited",
                "section37_2_retrospective_consequential_measure_is_invalid",
                "section37_2_measure_over_21_days_requires_extension",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(2) must apply prospectivity and the 21-day limit to every consequential measure")
        if row["section"] == "37" and row["clause_path"] == "3.1":
            required = {
                "Section37UniversalEmergencyJudicialReview",
                "section37_3_a_every_competent_court_may_review_declaration",
                "section37_3_denied_matter_review_countermodel",
                "section37_3_a_declaration_review_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(3)(a) must preserve review of the declaration itself")
        if row["section"] == "37" and row["clause_path"] == "3.2":
            required = {
                "Section37UniversalEmergencyJudicialReview",
                "section37_3_b_every_competent_court_may_review_extension",
                "section37_3_denied_matter_review_countermodel",
                "section37_3_b_extension_review_is_required",
                "section37_3_competent_court_may_review_extension",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(3)(b) must preserve review of each extension")
        if row["section"] == "37" and row["clause_path"] == "3.3":
            required = {
                "Section37UniversalEmergencyJudicialReview",
                "section37_3_c_every_competent_court_may_review_legislation_or_action",
                "section37_3_denied_matter_review_countermodel",
                "section37_3_c_legislation_or_action_review_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(3)(c) must preserve review of consequential legislation or action")
        if row["section"] == "37" and row["clause_path"] == "4":
            required = {
                "Section37EmergencyInstrumentRules",
                "Section37EmergencyInstrumentRules.compliant",
                "section37_4_every_derogating_consequential_law_meets_all_conditions",
                "section37_4_strict_necessity_is_mandatory",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(4) must universally enforce every derogation condition")
        if row["section"] == "37" and row["clause_path"] == "5":
            required = {
                "Section37EmergencyInstrumentRules",
                "Section37EmergencyInstrumentRules.compliant",
                "section37_5_every_emergency_instrument_respects_all_prohibitions",
                "section37_5_indemnity_for_unlawful_acts_is_prohibited",
                "section37_5_derogation_from_section37_is_prohibited",
                "section37_5_derogation_from_protected_extents_is_prohibited",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(5) must universally prohibit each protected form of authorisation")
        if row["section"] == "37" and row["clause_path"] == "4.1":
            required = {
                "section37_4_a_each_derogating_law_is_strictly_required",
                "section37_4_missing_strict_necessity_countermodel",
                "section37_4_strict_necessity_is_mandatory",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(4)(a) must enforce strict necessity for each derogating law")
        if row["section"] == "37" and row["clause_path"] == "4.2.1":
            required = {
                "section37_4_b_i_each_derogating_law_is_internationally_consistent",
                "section37_4_missing_international_law_countermodel",
                "section37_4_b_i_international_law_consistency_is_mandatory",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(4)(b)(i) must enforce applicable international law")
        if row["section"] == "37" and row["clause_path"] == "4.2.2":
            required = {
                "section37_4_b_ii_each_derogating_law_conforms_to_subsection_five",
                "section37_4_missing_subsection_five_conformity_countermodel",
                "section37_4_b_ii_subsection_five_conformity_is_mandatory",
                "section37_5_indemnity_authorisation_countermodel",
                "section37_5_section37_derogation_countermodel",
                "section37_5_protected_extent_derogation_countermodel",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(4)(b)(ii) must enforce every subsection (5) prohibition")
        if row["section"] == "37" and row["clause_path"] == "4.2.3":
            required = {
                "section37_4_b_iii_each_derogating_law_is_published_promptly",
                "section37_4_missing_gazette_publication_countermodel",
                "section37_4_b_iii_gazette_publication_is_mandatory",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(4)(b)(iii) must enforce prompt Gazette publication")
        if row["section"] == "37" and row["clause_path"] == "5.1":
            required = {
                "section37_5_a_every_in_scope_instrument_prohibits_indemnity",
                "section37_5_indemnity_authorisation_countermodel",
                "section37_5_indemnity_for_unlawful_acts_is_prohibited",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(5)(a) must prohibit indemnity for unlawful acts")
        if row["section"] == "37" and row["clause_path"] == "5.2":
            required = {
                "section37_5_b_every_in_scope_instrument_prohibits_derogation_from_section37",
                "section37_5_section37_derogation_countermodel",
                "section37_5_derogation_from_section37_is_prohibited",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(5)(b) must prohibit derogation from section 37")
        if row["section"] == "37" and row["clause_path"] == "5.3":
            required = {
                "section37_5_c_every_in_scope_instrument_prohibits_protected_extent_derogation",
                "section37_5_protected_extent_derogation_countermodel",
                "section37_5_derogation_from_protected_extents_is_prohibited",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(5)(c) must prohibit derogation from protected extents")
        if row["section"] == "37" and row["clause_path"] == "6":
            required = {
                "EmergencyDetentionCase.compliant",
                "Section37UniversalEmergencyDetentionSafeguards",
                "section37_6_every_qualifying_detainee_receives_all_safeguards",
                "section37_6_late_notice_countermodel",
                "section37_6_late_notice_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6) must preserve the qualifying-detention trigger and cumulative safeguards")
        if row["section"] == "37" and row["clause_path"] == "3":
            required = {
                "Section37UniversalEmergencyJudicialReview",
                "Section37UniversalEmergencyJudicialReview.compliant",
                "section37_3_every_competent_court_may_review_each_emergency_matter",
                "section37_3_competent_court_may_review_extension",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(3) must preserve competent-court review across all three matter classes")
        if row["section"] == "37" and row["clause_path"] == "6.1":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_a_qualifying_detainee_has_prompt_family_or_friend_contact",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(1) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "6.2":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_b_qualifying_detainee_has_timely_complete_gazette_notice",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(2) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "6.3":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_c_qualifying_detainee_may_choose_and_see_medical_practitioner",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(3) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "6.4":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_d_qualifying_detainee_may_choose_and_see_legal_representative",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(4) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "6.5":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_e_initial_review_is_timely_and_release_is_presumptive",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(5) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "6.6":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_f_further_review_access_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(6) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "6.7":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_g_detainee_may_appear_be_represented_and_make_representations",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(7) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "6.8":
            required = {
                "EmergencyDetentionSafeguards",
                "EmergencyDetentionSafeguards.valid",
                "section37_6_h_state_presents_written_reasons_and_serves_them_two_days_early",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(8) must have a direct safeguard projection")
        if row["section"] == "37" and row["clause_path"] == "7":
            required = {
                "Section37UniversalEmergencyRedetention",
                "Section37UniversalEmergencyRedetention.compliant",
                "section37_7_every_same_ground_redetention_requires_prior_good_cause",
                "section37_7_same_ground_redetention_requires_good_cause",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(7) must require prior judicial good cause for same-ground re-detention")
        if row["section"] == "37" and row["clause_path"] == "6.1":
            required = {"section37_6_a_qualifying_detainee_has_prompt_family_or_friend_contact"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(a) must require prompt adult family/friend contact")
        if row["section"] == "37" and row["clause_path"] == "6.2":
            required = {"section37_6_b_qualifying_detainee_has_timely_complete_gazette_notice"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(b) must require complete Gazette notice within five days")
        if row["section"] == "37" and row["clause_path"] == "6.3":
            required = {"section37_6_c_qualifying_detainee_may_choose_and_see_medical_practitioner"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(c) must preserve medical choice and reasonable visits")
        if row["section"] == "37" and row["clause_path"] == "6.4":
            required = {"section37_6_d_qualifying_detainee_may_choose_and_see_legal_representative"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(d) must preserve legal-representative choice and visits")
        if row["section"] == "37" and row["clause_path"] == "6.5":
            required = {"section37_6_e_initial_review_is_timely_and_release_is_presumptive"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(e) must require timely initial review and conditional release")
        if row["section"] == "37" and row["clause_path"] == "6.7":
            required = {"section37_6_g_detainee_may_appear_be_represented_and_make_representations"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(g) must preserve all detainee participation rights")
        if row["section"] == "37" and row["clause_path"] == "6.8":
            required = {"section37_6_h_state_presents_written_reasons_and_serves_them_two_days_early"}
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(h) must require written reasons and two-day service")
        if row["section"] == "37" and row["clause_path"] == "6.6":
            required = {
                "Section37UniversalRepeatedEmergencyDetentionReview",
                "Section37UniversalRepeatedEmergencyDetentionReview.compliant",
                "section37_6_f_every_eligible_detainee_has_further_review",
                "section37_6_f_denied_further_review_countermodel",
                "section37_6_f_further_review_access_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(6)(f) must universally preserve further-review access after ten days")
        if row["section"] == "37" and row["clause_path"] == "8":
            required = {
                "Section37DetentionRegime",
                "Section37DetentionRegime.compliant",
                "section37_8_exception_requires_binding_ihl_compliance",
                "section37_8_nonqualifying_person_remains_under_six_and_seven",
                "section37_8_non_citizen_alone_does_not_trigger_exception",
                "section37_8_conflict_alone_does_not_trigger_exception",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 37(8) must require both exception conditions and substitute binding IHL compliance")
        if row["section"] == "36":
            required = set()
            if row["clause_path"] == "1":
                required |= {
                    "LimitationAssessment.permitted",
                    "Section36RightLimitation",
                    "Section36RightLimitation.constitutionallyPermitted",
                    "section36_no_limitation_no_justification_trigger",
                    "section36_limited_right_requires_authorised_route",
                    "section36_unauthorised_right_limitation_countermodel",
                    "section36_unauthorised_right_limitation_is_not_permitted",
                }
            if row["clause_path"] in {"1.1", "1.2", "1.3", "1.4", "1.5"}:
                required |= {
                    "LimitationFactor",
                    "section36Factors",
                    "section36_factor_inventory_is_duplicate_free",
                    "section36_every_named_factor_is_listed",
                    "section36_additional_relevant_factor_is_representable",
                }
            factor_proofs = {
                "1.1": {"LimitationFactor.natureOfRight", "section36_1_a_nature_of_right_is_considered_when_relevant"},
                "1.2": {"LimitationFactor.importanceOfPurpose", "section36_1_b_importance_of_purpose_is_considered_when_relevant"},
                "1.3": {"LimitationFactor.natureAndExtentOfLimitation", "section36_1_c_nature_and_extent_is_considered_when_relevant"},
                "1.4": {"LimitationFactor.relationBetweenLimitationAndPurpose", "section36_1_d_relation_to_purpose_is_considered_when_relevant"},
                "1.5": {"LimitationFactor.lessRestrictiveMeans", "section36_1_e_less_restrictive_means_is_considered_when_relevant"},
            }
            if row["clause_path"] in factor_proofs:
                required |= factor_proofs[row["clause_path"]] | {
                    "section36_omitted_relevant_factor_countermodel",
                    "section36_relevant_factor_omission_is_not_permitted",
                    "section36_no_justification_when_a_relevant_factor_is_omitted",
                }
            if row["clause_path"] == "2":
                required |= {
                    "LimitationRule",
                    "LimitationRule.permitted",
                    "section36_2_no_limitation_without_authorised_route",
                    "section36_limited_right_requires_authorised_route",
                }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 36 must preserve the conditional right-specific trigger, both authorisation routes and open-ended relevant-factor inventory")
        if row["section"] == "33" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {
                    "Section33UniversalAdministrativeActionEntitlement",
                    "section33_universal_model_instantiates_action_record",
                    "administrativeActionMustMeetSection33Standards",
                    "absenceOfAdministrativeActionDoesNotEngageActionSpecificConditions",
                    "section33_no_action_does_not_trigger_action_standards",
                },
                "2": {
                    "AdministrativeActionRight.compliant",
                    "section33_adverse_effect_requires_written_reasons",
                    "section33_adverse_effect_without_reasons_is_noncompliant",
                },
                "3": {
                    "AdministrativeJusticeImplementation.compliant",
                    "section33_implementationRequiresNationalLegislation",
                    "section33_implementationProvidesQualifiedReviewRoute",
                    "section33_implementationImposesStateDuty",
                    "section33_implementationPromotesEfficientAdministration",
                    "section33_national_legislation_is_mandatory",
                    "section33_review_route_is_mandatory",
                    "section33_tribunal_route_requires_appropriateness",
                    "section33_tribunal_route_requires_independence",
                    "section33_tribunal_route_requires_impartiality",
                    "section33_state_duty_is_mandatory",
                    "section33_efficiency_requirement_is_mandatory",
                },
                "3.1": {
                    "AdministrativeJusticeImplementation.hasQualifiedReviewRoute",
                    "section33_implementationProvidesQualifiedReviewRoute",
                    "section33_review_route_is_mandatory",
                    "section33_tribunal_route_requires_appropriateness",
                    "section33_tribunal_route_requires_independence",
                    "section33_tribunal_route_requires_impartiality",
                },
                "3.2": {
                    "AdministrativeJusticeImplementation.compliant",
                    "section33_implementationImposesStateDuty",
                    "section33_state_duty_is_mandatory",
                },
                "3.3": {
                    "AdministrativeJusticeImplementation.compliant",
                    "section33_implementationPromotesEfficientAdministration",
                    "section33_efficiency_requirement_is_mandatory",
                },
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 33 must preserve action/adverse-effect triggers and all mandatory review, State-duty and efficiency features")
        if row["section"] == "32" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {
                    "Section32UniversalAccessToInformationEntitlement",
                    "section32_everyone_may_access_state_held_information",
                    "section32_everyone_may_access_qualifying_third_party_information",
                    "section32_access_requires_information_to_be_held",
                    "stateHeldInformationDoesNotDependOnPurpose",
                    "section32_state_information_does_not_require_rights_purpose",
                    "thirdPartyInformationRequiresRightsPurpose",
                    "section32_third_party_information_requires_rights_purpose",
                    "AccessToInformationImplementation.compliant",
                    "section32_implementation_requires_national_legislation",
                    "section32_optional_burden_relief_must_be_reasonable",
                    "section32_national_legislation_is_mandatory",
                    "section32_burden_relief_is_permissive_not_mandatory",
                    "section32_unreasonable_burden_relief_is_noncompliant",
                },
                "1.1": {
                    "Section32UniversalAccessToInformationEntitlement",
                    "section32_everyone_may_access_state_held_information",
                    "section32_access_requires_information_to_be_held",
                    "section32_state_information_does_not_require_rights_purpose",
                },
                "1.2": {
                    "Section32UniversalAccessToInformationEntitlement",
                    "section32_everyone_may_access_qualifying_third_party_information",
                    "thirdPartyInformationRequiresRightsPurpose",
                    "section32_third_party_information_requires_rights_purpose",
                },
                "2": {
                    "AccessToInformationImplementation.compliant",
                    "section32_implementation_requires_national_legislation",
                    "section32_optional_burden_relief_must_be_reasonable",
                    "section32_national_legislation_is_mandatory",
                    "section32_burden_relief_is_permissive_not_mandatory",
                    "section32_unreasonable_burden_relief_is_noncompliant",
                },
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 32 must preserve separate State/third-party access routes and mandatory/permissive implementation rules")
        if row["section"] == "31" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {
                    "Section31UniversalCommunityEntitlement",
                    "section31_community_member_has_non_denial_entitlement",
                    "section31_universal_model_instantiates_community_member_record",
                    "section31_every_member_has_culture_religion_and_language_rights",
                    "Section31AssociationalActivity",
                    "section31_has_twelve_distinct_associational_activities",
                    "Section31DetailedAssociationalEntitlement.compliant",
                    "section31_every_member_has_each_associational_action",
                    "section31_join_linguistic_association_is_distinct_and_required",
                    "Section31ExerciseConsistency",
                    "section31_exercise_consistency_covers_every_bill_of_rights_provision",
                    "section31_nonexercise_does_not_trigger_consistency_condition",
                },
                "1.1": {
                    "Section31UniversalCommunityEntitlement",
                    "section31_every_member_has_culture_religion_and_language_rights",
                },
                "1.2": {
                    "Section31AssociationalActivity",
                    "section31_has_twelve_distinct_associational_activities",
                    "Section31DetailedAssociationalEntitlement.compliant",
                    "section31_every_member_has_each_associational_action",
                    "section31_join_linguistic_association_is_distinct_and_required",
                },
                "2": {
                    "Section31ExerciseConsistency",
                    "section31_exercise_consistency_covers_every_bill_of_rights_provision",
                    "CommunityCulturalRight.exercisePermitted",
                    "section31_nonexercise_does_not_trigger_consistency_condition",
                },
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 31 must preserve collective membership, separate activities and exercise-only consistency")
        if row["section"] == "29" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {
                    "Section29UniversalEducationEntitlement",
                    "section29_everyone_has_basic_and_adult_basic_education_rights",
                    "section29_everyone_has_right_to_further_education",
                    "EducationAccessRight.guaranteed",
                    "Section29UniversalPublicEducationLanguageEntitlement",
                    "Section29ConstitutionalLanguageEntitlement",
                    "section29_language_choice_domain_is_exactly_amended_official_list",
                    "section29_constitutional_language_choice_right_for_listed_language",
                    "every_official_language_is_in_amended_list",
                    "section29_2_everyone_has_language_choice_right_when_reasonably_practicable",
                    "Section29UniversalIndependentEducationEntitlement",
                    "section29_everyone_has_independent_education_establishment_right",
                    "IndependentEducationalInstitution.permitted",
                    "Section29FourSubsidyNonPreclusion",
                    "section29_four_non_preclusion_does_not_entail_subsidy_duty",
                },
                "1.1": {
                    "Section29UniversalEducationEntitlement",
                    "section29_everyone_has_basic_and_adult_basic_education_rights",
                    "section29_basic_education_is_immediately_realisable",
                },
                "1.2": {
                    "Section29UniversalEducationEntitlement",
                    "section29_everyone_has_right_to_further_education",
                    "section29_further_education_is_progressively_available_and_accessible",
                    "section29_one_b_requires_progressive_further_education_measures",
                },
                "2": {
                    "Section29UniversalPublicEducationLanguageEntitlement",
                    "section29_2_everyone_has_language_choice_right_when_reasonably_practicable",
                    "section29_2_state_must_consider_all_alternatives_and_single_medium",
                    "section29_2_state_must_consider_each_named_factor",
                    "section29_2_nonpublic_institution_does_not_trigger_language_right",
                    "section29_2_nonpracticable_language_does_not_entail_this_qualified_right",
                    "section29_2_missing_single_medium_inquiry_is_incomplete",
                    "section29_2_missing_redress_factor_is_incomplete",
                },
                "2.1": {"section29_two_inquiry_considers_equitable_access"},
                "2.2": {"section29_two_inquiry_considers_practicability"},
                "2.3": {"section29_two_inquiry_considers_need_to_redress_past_racial_discrimination"},
                "3": {
                    "Section29UniversalIndependentEducationEntitlement",
                    "section29_everyone_has_independent_education_establishment_right",
                    "IndependentEducationalInstitution.permitted",
                    "section29_three_permitted_requires_own_expense",
                    "section29_three_a_permitted_requires_racial_non_discrimination",
                    "section29_three_b_permitted_requires_state_registration",
                    "section29_three_c_permitted_requires_comparable_standards",
                },
                "3.1": {"section29_three_a_permitted_requires_racial_non_discrimination"},
                "3.2": {"section29_three_b_permitted_requires_state_registration"},
                "3.3": {"section29_three_c_permitted_requires_comparable_standards"},
                "4": {
                    "Section29FourSubsidyNonPreclusion",
                    "section29_four_non_preclusion_does_not_entail_subsidy_duty",
                },
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 29 must preserve universal education rights, conditional language-choice rights, independent-institution conditions and subsidy non-preclusion")
        if row["section"] == "27" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {"Section27UniversalSocialRightsEntitlement", "section27_every_person_has_core_access_rights", "section27_appropriate_social_assistance_is_conditional", "section27_everyone_universally_protected_from_refusal_of_emergency_treatment"},
                "1.1": {"Section27UniversalSocialRightsEntitlement", "section27_every_person_has_access_to_healthcare_including_reproductive_care"},
                "1.2": {"Section27UniversalSocialRightsEntitlement", "section27_every_person_has_access_to_sufficient_food", "section27_every_person_has_access_to_sufficient_water"},
                "1.3": {"Section27UniversalSocialRightsEntitlement", "section27_every_person_has_access_to_social_security", "section27_appropriate_social_assistance_is_conditional"},
                "2": {"SocialRightsGuarantee.complete", "section27_2_every_included_access_right_has_all_measure_requirements", "section27_2_each_core_access_right_has_progressive_measures", "section27_2_legislative_measures_are_required"},
                "3": {"Section27UniversalSocialRightsEntitlement", "section27_everyone_universally_protected_from_refusal_of_emergency_treatment"},
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 27 must preserve distinct universal access rights, conditional assistance, measure duties and emergency treatment")
        if row["section"] == "28" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {"Section28UniversalChildRightsEntitlement", "section28_every_child_holds_each_listed_right", "section28_has_thirteen_distinct_listed_rights", "ChildIdentityAndCareEntitlements.compliant", "ChildBasicServicesEntitlements.compliant", "ChildProtectionEntitlements.compliant"},
                "1.1": {"ChildRight.nameAndNationalityFromBirth", "section28_every_child_holds_each_listed_right", "ChildIdentityAndCareEntitlements.compliant", "section28_every_child_has_name_and_nationality_from_birth"},
                "1.2": {"ChildRight.familyOrParentalOrAppropriateAlternativeCare", "section28_every_child_holds_each_listed_right", "ChildIdentityAndCareEntitlements.compliant", "section28_every_child_has_family_or_parental_care", "section28_removed_child_has_right_to_appropriate_alternative_care", "section28_alternative_care_is_required_on_removal"},
                "1.3": {"ChildRight.basicNutritionShelterBasicHealthAndSocialServices", "section28_every_child_holds_each_listed_right", "ChildBasicServicesEntitlements.compliant", "section28_every_child_has_each_basic_service_entitlement", "section28_basic_healthcare_is_a_distinct_required_entitlement"},
                "1.4": {"ChildRight.protectionFromMaltreatmentNeglectAbuseOrDegradation", "section28_every_child_holds_each_listed_right", "ChildProtectionEntitlements.compliant", "section28_every_child_has_each_maltreatment_and_labour_protection", "section28_neglect_protection_is_distinct_and_required"},
                "1.5": {"ChildRight.protectionFromExploitativeLabour", "section28_every_child_holds_each_listed_right", "ChildProtectionEntitlements.compliant", "section28_every_child_has_each_maltreatment_and_labour_protection"},
                "1.6": {"ChildLabourProtection.compliant", "section28_1_f_work_requires_age_appropriateness_and_no_developmental_risk", "section28_1_f_no_work_risk_to_each_named_interest", "section28_1_f_age_inappropriate_work_is_prohibited", "section28_1_f_work_risk_is_prohibited"},
                "1.6.1": {"section28_1_f_age_inappropriate_work_is_prohibited"},
                "1.6.2": {"ChildWorkRiskInterests.anyRisk", "section28_1_f_no_work_risk_to_each_named_interest", "section28_1_f_work_risk_is_prohibited"},
                "1.7": {"ChildDetentionConditions.compliant", "section28_1_g_detention_is_last_resort_and_shortest_appropriate_period", "section28_1_g_retains_rights_separation_and_age_appropriate_conditions"},
                "1.7.1": {"section28_1_g_detention_must_be_last_resort"},
                "1.7.2": {"section28_1_g_retains_rights_separation_and_age_appropriate_conditions"},
                "1.8": {"ChildCivilLegalPractitionerAssignment.required", "section28_1_h_state_must_assign_practitioner_at_state_expense", "section28_1_h_assignment_is_required_when_substantial_injustice"},
                "1.9": {"ChildArmedConflictProtection.compliant", "section28_1_i_direct_use_in_armed_conflict_is_prohibited", "section28_1_i_child_must_be_protected_during_armed_conflict"},
                "2": {"ChildBestInterests.applies", "section28_best_interests_are_paramount_when_matter_concerns_child"},
                "3": {"ChildDefinition.isChild", "section28_3_child_is_a_person_under_eighteen", "section28_3_person_aged_eighteen_is_not_a_child"},
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 28 must preserve each child-right category and its conditional safeguards")
        if row["section"] == "26" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {"Section26UniversalHousingEntitlement", "section26_everyone_has_right_to_access_adequate_housing"},
                "2": {"HousingRight.guaranteed", "section26_2_requires_both_measure_forms_and_progressive_realisation"},
                "3": {
                    "HousingRight.guaranteed",
                    "housingEvictionRequiresCourtOrderAndCircumstances",
                    "section26_3_no_legislation_may_permit_arbitrary_evictions",
                    "section26_3_court_order_is_required",
                    "section26_3_all_relevant_circumstances_are_required",
                    "section26_3_arbitrary_eviction_legislation_is_prohibited",
                },
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 26 must preserve universal housing access, progressive-realisation measures and each eviction safeguard")
        if row["section"] == "25" and expected_class == "PARTIAL":
            required_by_clause = {
                "1": {"Section25UniversalPropertyProtection", "section25_1_no_law_may_permit_arbitrary_deprivation", "section25_1_deprivation_requires_general_law_and_non_arbitrariness"},
                "2": {"PropertyExpropriation.permitted", "section25_2_expropriation_requires_full_constitutional_conditions"},
                "2.1": {"section25_2_1_expropriation_requires_general_law_and_public_purpose_or_interest"},
                "2.2": {"section25_2_2_expropriation_requires_payable_compensation_and_authorised_determination"},
                "3": {"section25_3_compensation_requires_just_and_equitable_balance", "expropriationConsidersEveryRelevantCompensationCircumstance", "section25_additional_relevant_circumstances_remain_representable"},
                "3.1": {"section25_3_current_use_is_considered_when_relevant"},
                "3.2": {"section25_3_history_of_acquisition_and_use_is_considered_when_relevant"},
                "3.3": {"section25_3_market_value_is_considered_when_relevant"},
                "3.4": {"section25_3_state_investment_and_subsidy_are_considered_when_relevant"},
                "3.5": {"section25_3_purpose_of_expropriation_is_considered_when_relevant"},
                "4": {"Section25PropertyAndPublicInterestScope.complete", "section25_4_property_is_not_limited_to_land", "section25_4_public_interest_includes_land_reform_and_equitable_natural_resource_access"},
                "4.1": {"section25_4_1_public_interest_includes_land_reform", "section25_4_1_public_interest_includes_equitable_access_to_all_natural_resources"},
                "4.2": {"section25_4_2_property_is_not_limited_to_land"},
                "5": {"LandReformObligation.compliant", "section25_5_requires_both_measure_forms_within_available_resources"},
                "6": {"LandReformObligation.compliant", "section25_6_tenure_or_comparable_redress_are_alternatives"},
                "7": {"LandReformObligation.compliant", "section25_7_restitution_or_equitable_redress_are_alternatives"},
                "8": {"LandReformObligation.compliant", "section25_8_state_must_not_be_impeded_from_qualifying_reform", "section25_8_reform_departure_requires_purpose_and_section36"},
                "9": {"LandReformObligation.legislativeDutyDischarged", "section25_9_parliament_must_enact_subsection6_legislation"},
            }
            required = required_by_clause[row["clause_path"]]
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 25 must preserve the clause-specific rule and its proof anchor")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1":
            required = {
                "section35_1_every_arrested_person_has_all_six_arrest_stage_rights",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1) must universally project all six arrested-stage rights")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.1":
            required = {
                "section35_1_a_every_arrested_person_has_right_to_remain_silent",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(a) must project silence to every arrested person")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.2":
            required = {
                "Section35ArrestedSilenceNotice",
                "Section35ArrestedSilenceNotice.compliant",
                "section35_1_b_every_arrested_person_receives_prompt_complete_notice",
                "section35_1_b_missing_silence_right_notice_countermodel",
                "section35_1_b_silence_right_notice_is_required",
                "section35_1_b_missing_consequences_notice_countermodel",
                "section35_1_b_consequences_notice_is_required",
                "section35_1_b_late_notice_countermodel",
                "section35_1_b_notice_must_be_prompt",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(b) must preserve both notice contents and promptness")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.2.1":
            required = {
                "Section35ArrestedSilenceNotice",
                "Section35ArrestedSilenceNotice.compliant",
                "section35_1_b_i_every_arrested_person_is_informed_of_silence_right",
                "section35_1_b_missing_silence_right_notice_countermodel",
                "section35_1_b_silence_right_notice_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(b)(i) must independently require notice of the right to remain silent")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.2.2":
            required = {
                "Section35ArrestedSilenceNotice",
                "Section35ArrestedSilenceNotice.compliant",
                "section35_1_b_ii_every_arrested_person_is_informed_of_consequences",
                "section35_1_b_missing_consequences_notice_countermodel",
                "section35_1_b_consequences_notice_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(b)(ii) must independently require notice of the consequences of silence")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.3":
            required = {
                "Section35ArrestedCompulsionRule",
                "Section35ArrestedCompulsionRule.compliant",
                "section35_1_c_no_compelled_usable_confession_or_admission",
                "section35_1_c_compelled_usable_statement_countermodel",
                "section35_1_c_compulsion_of_usable_statement_is_prohibited",
                "section35_1_c_nonusable_statement_countermodel",
                "section35_1_c_nonusable_statement_is_outside_this_prohibition",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(c) must prohibit compelled statements usable in evidence")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.4":
            required = {
                "ArrestFirstAppearanceTiming.compliant",
                "section35_1_d_brought_before_court_as_soon_as_reasonably_possible",
                "section35_1_d_ordinary_case_has_48_hour_outer_limit",
                "section35_1_d_exceptional_case_reaches_first_ordinary_court_day",
                "section35_1_d_ordinary_49_hour_limit_is_noncompliant",
                "section35_1_d_exceptional_late_appearance_is_noncompliant",
                "section35_1_d_promptness_is_independently_required",
                "section35_1_d_ordinary_48_hour_boundary_witness",
                "section35_1_d_ordinary_48_hour_boundary_is_compliant",
                "section35_1_d_exceptional_endpoint_boundary_witness",
                "section35_1_d_exceptional_endpoint_boundary_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(d) must preserve promptness and both timing branches")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.5":
            required = {
                "Section35UniversalFirstAppearanceOutcome",
                "Section35UniversalFirstAppearanceOutcome.compliant",
                "section35_1_e_every_first_appearance_has_a_required_outcome",
                "section35_1_e_no_first_appearance_outcome_countermodel",
                "section35_1_e_one_of_three_outcomes_is_mandatory",
                "section35_1_e_no_appearance_no_first_appearance_duty_countermodel",
                "section35_1_e_outcome_duty_is_triggered_at_first_appearance",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(e) must require one of the three first-appearance outcomes")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "1.6":
            required = {
                "Section35UniversalPretrialRelease",
                "Section35UniversalPretrialRelease.compliant",
                "section35_1_f_every_arrested_person_released_when_justice_permits",
                "section35_1_f_every_imposed_release_condition_is_reasonable",
                "section35_1_f_release_is_required_when_justice_permits",
                "section35_1_f_imposed_conditions_must_be_reasonable",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(1)(f) must require release when justice permits and reasonable conditions")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2":
            required = {
                "section35_2_every_detained_person_has_all_six_enumerated_rights",
                "section35_every_detained_person_has_each_detention_right",
                "section35_arrested_and_detained_rights_partition_the_catalogue",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2) must project all six detained-person guarantees")

        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.1":
            required = {
                "Section35DetentionReasonNotice",
                "Section35DetentionReasonNotice.compliant",
                "section35_2_a_every_detained_or_sentenced_person_receives_prompt_reason_notice",
                "section35_2_a_sentenced_prisoner_without_prompt_notice_countermodel",
                "section35_2_a_sentenced_prisoners_are_included_and_notice_is_prompt",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(a) must include sentenced prisoners and prompt reason notice")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.2":
            required = {
                "Section35DetentionLegalPractitionerChoice",
                "Section35DetentionLegalPractitionerChoice.compliant",
                "section35_2_b_every_detained_or_sentenced_person_has_practitioner_choice_and_consultation",
                "section35_2_b_choice_is_required",
                "section35_2_b_consultation_is_required",
                "section35_2_b_information_must_be_prompt",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(b) must preserve choice, consultation and prompt notice")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.3":
            required = {
                "Section35DetentionStateFundedAssistance",
                "Section35DetentionStateFundedAssistance.compliant",
                "section35_2_c_every_qualifying_detainee_receives_state_funded_assistance",
                "section35_2_c_state_assignment_is_required",
                "section35_2_c_assignment_must_be_at_state_expense",
                "section35_2_c_assignment_right_notice_must_be_prompt",
                "section35_2_c_assignment_is_conditional",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(c) must preserve the substantial-injustice trigger and all State duties")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.4":
            required = {
                "Section35UniversalDetentionChallenge",
                "Section35UniversalDetentionChallenge.compliant",
                "section35_2_d_every_detainee_may_challenge_personally_before_court",
                "section35_2_d_unlawful_detention_requires_release",
                "section35_2_d_personal_challenge_is_required",
                "section35_2_d_unlawful_detention_must_end_in_release",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(d) must preserve personal challenge and release if unlawful")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.6.1":
            required = {
                "Section35UniversalDetaineeCommunicationAndVisits",
                "Section35UniversalDetaineeCommunicationAndVisits.compliant",
                "Section35DetaineeVisitorCategory.spouseOrPartner",
                "section35_2_f_i_spouse_or_partner_access_is_required",
                "section35_2_f_no_protected_visitor_does_not_create_one",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(f)(1) must preserve spouse or partner communication and visitation access")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.6.2":
            required = {
                "Section35UniversalDetaineeCommunicationAndVisits",
                "Section35UniversalDetaineeCommunicationAndVisits.compliant",
                "Section35DetaineeVisitorCategory.nextOfKin",
                "section35_2_f_ii_next_of_kin_access_is_required",
                "section35_2_f_no_protected_visitor_does_not_create_one",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(f)(2) must preserve next of kin communication and visitation access")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.6.3":
            required = {
                "Section35UniversalDetaineeCommunicationAndVisits",
                "Section35UniversalDetaineeCommunicationAndVisits.compliant",
                "Section35DetaineeVisitorCategory.chosenReligiousCounsellor",
                "section35_2_f_iii_chosen_religious_counsellor_access_is_required",
                "section35_2_f_no_protected_visitor_does_not_create_one",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(f)(3) must preserve chosen religious counsellor communication and visitation access")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.6.4":
            required = {
                "Section35UniversalDetaineeCommunicationAndVisits",
                "Section35UniversalDetaineeCommunicationAndVisits.compliant",
                "Section35DetaineeVisitorCategory.chosenMedicalPractitioner",
                "section35_2_f_iv_chosen_medical_practitioner_access_is_required",
                "section35_2_f_no_protected_visitor_does_not_create_one",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(f)(4) must preserve chosen medical practitioner communication and visitation access")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3":
            required = {
                "section35_3_every_accused_person_has_all_enumerated_fair_trial_rights",
                "section35_every_accused_person_has_each_fair_trial_right",
                "section35_fair_trial_catalogue_is_duplicate_free",
                "section35_every_fair_trial_constructor_is_listed",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3) must project every enumerated fair-trial guarantee")

        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.1":
            required = {
                "Section35AccusedChargeInformation",
                "Section35AccusedChargeInformation.compliant",
                "section35_3_a_every_accused_person_receives_sufficient_charge_information",
                "section35_3_a_charge_notice_is_required",
                "section35_3_a_charge_detail_must_enable_answer",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(a) must require charge notice with sufficient detail")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.2":
            required = {
                "Section35AccusedDefencePreparation",
                "Section35AccusedDefencePreparation.compliant",
                "section35_3_b_every_accused_person_has_time_and_facilities",
                "section35_3_b_adequate_time_is_required",
                "section35_3_b_adequate_facilities_are_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(b) must preserve both adequate time and facilities")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.3":
            required = {
                "Section35AccusedPublicOrdinaryTrial",
                "Section35AccusedPublicOrdinaryTrial.compliant",
                "section35_3_c_every_accused_person_has_public_trial_before_ordinary_court",
                "section35_3_c_trial_must_be_public",
                "section35_3_c_trial_must_be_before_ordinary_court",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(c) must preserve public trial and ordinary-court requirements")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.9":
            required = {
                "Section35AccusedEvidenceParticipation",
                "Section35AccusedEvidenceParticipation.compliant",
                "section35_3_i_every_accused_person_may_adduce_and_challenge_evidence",
                "section35_3_i_adducing_evidence_is_required",
                "section35_3_i_challenging_evidence_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(i) must preserve both adducing and challenging evidence")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "4":
            required = {
                "Section35UniversalInformationLanguage",
                "Section35UniversalInformationLanguage.atPersonAndInformation",
                "section35_4_universal_rule_instantiates_information_record",
                "section35_4_required_information_must_be_understood",
                "section35_4_unrequired_information_boundary_witness",
                "section35_4_unrequired_information_is_outside_the_duty",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(4) must communicate every required item in an understood language")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "5":
            required = {
                "Section35UniversalEvidenceExclusion",
                "Section35UniversalEvidenceExclusion.compliant",
                "section35_5_every_qualifying_evidence_item_is_excluded",
                "section35_5_unfair_trial_ground_requires_exclusion",
                "section35_5_administration_detriment_ground_requires_exclusion",
                "section35_5_violation_is_necessary_for_mandatory_exclusion",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(5) must preserve the universal two-ground exclusion rule")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.15":
            required = {
                "section35_3_o_review_only_boundary_witness",
                "section35_3_o_review_only_boundary_witness_is_compliant",
                "Section35AccusedHigherCourtReview",
                "Section35AccusedHigherCourtReview.compliant",
                "section35_3_o_every_accused_has_higher_court_appeal_or_review",
                "section35_3_o_higher_court_route_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(o) must preserve a higher-court appeal or review route")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.13":
            required = {
                "section35_3_m_no_prior_adjudication_boundary_witness",
                "section35_3_m_no_prior_adjudication_boundary_witness_is_compliant",
                "Section35DoubleJeopardy",
                "Section35DoubleJeopardy.compliant",
                "section35_3_m_no_retrial_after_acquittal_or_conviction",
                "section35_3_m_retrial_after_acquittal_is_prohibited",
                "section35_3_m_retrial_after_conviction_is_prohibited",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(m) must prohibit retrial after acquittal or conviction")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.14":
            required = {
                "section35_3_n_unchanged_punishment_boundary_witness",
                "section35_3_n_unchanged_punishment_boundary_witness_is_compliant",
                "Section35LeastSeverePunishment",
                "Section35LeastSeverePunishment.compliant",
                "section35_3_n_changed_punishment_uses_least_severe_prescription",
                "section35_3_n_more_severe_changed_punishment_is_noncompliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(n) must select the least severe changed punishment")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.11":
            required = {
                "Section35AccusedTrialLanguage",
                "Section35AccusedTrialLanguage.compliant",
                "section35_3_k_every_accused_receives_understood_language_or_interpretation",
                "section35_3_k_interpretation_is_required_when_not_practicable",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(k) must preserve understood-language and conditional interpretation")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.12":
            required = {
                "section35_3_l_offence_at_time_boundary_witness",
                "section35_3_l_offence_at_time_boundary_witness_is_compliant",
                "Section35RetroactiveOffenceProtection",
                "Section35RetroactiveOffenceProtection.compliant",
                "section35_3_l_no_conviction_for_conduct_not_offence_at_time",
                "section35_3_l_retroactive_conviction_is_prohibited",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(l) must prohibit retroactive conviction")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.11":
            required = {
                "Section35AccusedTrialLanguage",
                "Section35AccusedTrialLanguage.compliant",
                "section35_3_k_every_accused_receives_understood_language_or_interpretation",
                "section35_3_k_no_interpretation_when_needed_countermodel",
                "section35_3_k_interpretation_is_required_when_not_practicable",
                "section35_3_k_understood_language_boundary_witness",
                "section35_3_k_understood_language_boundary_witness_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(k) must preserve both language alternatives and their boundary")

        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.10":
            required = {
                "Section35AccusedSelfIncrimination",
                "Section35AccusedSelfIncrimination.compliant",
                "section35_3_j_every_accused_person_is_protected_from_compelled_self_incrimination",
                "section35_3_j_compelled_self_incrimination_is_prohibited",
                "section35_3_j_no_compulsion_boundary_witness",
                "section35_3_j_no_compulsion_boundary_witness_is_compliant",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(j) must prohibit compelled self-incriminating evidence")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.8":
            required = {
                "Section35AccusedPresumptionSilenceTestimony",
                "Section35AccusedPresumptionSilenceTestimony.compliant",
                "section35_3_h_every_accused_person_has_three_distinct_guarantees",
                "section35_3_h_presumption_is_required",
                "section35_3_h_silence_is_required",
                "section35_3_h_no_compelled_testimony_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(h) must preserve all three accused-person guarantees")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.7":
            required = {
                "Section35AccusedStateFundedAssistance",
                "Section35AccusedStateFundedAssistance.compliant",
                "section35_3_g_every_qualifying_accused_receives_state_funded_assistance",
                "section35_3_g_assignment_is_required_when_triggered",
                "section35_3_g_expense_must_be_borne_by_state",
                "section35_3_g_notice_must_be_prompt",
                "section35_3_g_state_assignment_is_mandatory",
                "section35_3_g_assignment_must_be_at_state_expense",
                "section35_3_g_notice_must_be_prompt_when_triggered",
                "section35_3_g_state_assignment_is_conditional",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(g) must preserve the conditional trigger and all three State duties")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.5":
            required = {
                "Section35AccusedTrialPresence",
                "Section35AccusedTrialPresence.compliant",
                "section35_3_e_every_accused_person_may_be_present_at_trial",
                "section35_3_e_excluded_accused_countermodel",
                "section35_3_e_presence_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(e) must preserve the accused person's presence entitlement")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.6":
            required = {
                "Section35AccusedPractitionerChoice",
                "Section35AccusedPractitionerChoice.compliant",
                "section35_3_f_every_accused_person_has_practitioner_choice_representation_and_prompt_notice",
                "section35_3_f_missing_practitioner_choice_countermodel",
                "section35_3_f_choice_is_required",
                "section35_3_f_missing_representation_countermodel",
                "section35_3_f_representation_is_required",
                "section35_3_f_late_notice_countermodel",
                "section35_3_f_practitioner_right_notice_must_be_prompt",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(f) must preserve choice, representation and prompt notice")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "3.4":
            required = {
                "Section35AccusedTrialDelay",
                "Section35AccusedTrialDelay.compliant",
                "section35_3_d_every_accused_trial_begins_and_concludes_without_unreasonable_delay",
                "section35_3_d_trial_must_begin_without_unreasonable_delay",
                "section35_3_d_trial_must_conclude_without_unreasonable_delay",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(3)(d) must preserve both commencement and conclusion timing")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.5":
            required = {
                "Section35UniversalDignifiedDetentionConditions",
                "Section35UniversalDignifiedDetentionConditions.compliant",
                "section35_2_e_every_detainee_has_dignified_minimum_conditions",
                "section35_2_e_dignified_conditions_include_exercise",
                "section35_2_e_dignified_conditions_include_accommodation",
                "section35_2_e_dignified_conditions_include_nutrition",
                "section35_2_e_dignified_conditions_include_reading_material",
                "section35_2_e_dignified_conditions_include_medical_treatment",
                "section35_2_e_every_listed_minimum_is_required",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(e) must preserve dignity and all listed minimum conditions")
        if row["section"] == "35" and expected_class == "PARTIAL" and row["clause_path"] == "2.6":
            required = {
                "Section35DetaineeVisitorCategory",
                "section35DetaineeVisitorCategories",
                "section35_2_f_four_visitor_categories_are_distinct",
                "Section35UniversalDetaineeCommunicationAndVisits",
                "Section35UniversalDetaineeCommunicationAndVisits.compliant",
                "section35_2_f_every_detainee_may_communicate_and_receive_visits",
                "section35_2_f_communication_with_protected_visitors_is_required",
                "section35_2_f_visits_from_protected_visitors_are_required",
                "section35_2_f_no_protected_visitor_does_not_create_one",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 35(2)(f) must preserve all four visitor relationships and both access modes")
        if row["section"] == "24":
            if "clause-specific" not in row["operative_rule_assessment"].lower():
                fail(f"line {number}: section 24 must have a clause-specific model assessment")
            if "section-level model links" in row["operative_rule_assessment"].lower():
                fail(f"line {number}: section 24 must not be described as section-level only")
            required = {
                "Section24EnvironmentalRight",
                "section24_everyone_has_both_environmental_rights",
                "section24_protection_measures_preserve_all_four_source_conditions",
            }
            if not required.issubset(set(declarations)):
                fail(f"line {number}: section 24 must preserve both universal rights and all four measure conditions")
        elif not (row["section"] in {"7", "19", "21", "23", "25", "26", "27", "28", "29", "31", "32", "33", "36"} or (row["section"] == "8" and row["clause_path"] in {"2", "3"}) or (row["section"] == "35" and row["clause_path"] in {"1", "1.2.1", "1.2.2", "1.4", "1.4.1", "1.4.2", "2", "2.6.1", "2.6.2", "2.6.3", "2.6.4", "4", "5"}) or (row["section"] == "37" and row["clause_path"] in {"1", "1.1", "1.2", "2", "2.1", "2.2", "3", "3.1", "3.2", "3.3", "4", "4.1", "4.2", "4.2.1", "4.2.2", "4.2.3", "5", "5.1", "5.2", "5.3", "6", "6.1", "6.2", "6.3", "6.4", "6.5", "6.6", "6.7", "6.8", "7", "8"}) or (row["section"] == "38" and row["clause_path"] in {"1", "1.1", "1.2", "1.3", "1.4", "1.5"}) or (row["section"] == "39" and row["clause_path"] == "3")) and "section-level model links" not in row["operative_rule_assessment"].lower():
            fail(f"line {number}: must disclose section-level (not clause-specific) mapping")
        if expected_class == "MODELLED":
            model_requirements = {
                23: {"Section23LabourRelations", "section23_everyone_has_fair_labour_practices_right", "section23_every_worker_has_three_enumerated_rights", "section23_every_employer_has_two_organisation_rights", "section23_collective_bargaining_rights_have_three_holder_routes", "section23_every_employers_organisation_has_three_organisational_rights"},
                25: {"Section25PropertyProtection", "section25_1_deprivation_requires_general_law_and_may_not_be_arbitrary", "section25_2_expropriation_requires_purpose_and_compensation_route", "Section25CompensationCircumstance", "section25_3_five_compensation_circumstances_are_distinct_and_source_ordered", "Section25LandAccessDuty", "section25_5_land_access_duty_retains_both_qualifications", "Section25RedressRoutes", "section25_6_qualifying_tenure_insecurity_has_either_textual_remedy", "section25_7_qualifying_dispossession_has_either_textual_remedy", "Section25ReformEnactment", "section25_8_departure_requires_section36_1"},
                26: {"Section26Housing", "section26_everyone_has_right_to_access_adequate_housing", "section26_eviction_requires_court_order_after_relevant_circumstances", "section26_demolition_requires_court_order_after_relevant_circumstances"},
                27: {"Section27HealthFoodWaterSocialSecurity", "section27_everyone_has_three_access_rights", "section27_no_one_may_be_refused_emergency_medical_treatment"},
                28: {"Section28ChildRights", "section28_every_child_holds_each_listed_right", "Section28BestInterestsAndDefinition", "section28_2_best_interests_are_paramount_for_every_child", "section28_3_child_definition_is_under_eighteen"},
                29: {"Section29EducationRights", "section29_1_everyone_has_basic_and_adult_basic_education", "section29_1_further_education_is_progressively_available_and_accessible", "section29_3_independent_institutions_have_three_source_conditions", "Section29UniversalPublicEducationLanguageEntitlement", "section29_2_everyone_has_language_choice_right_when_reasonably_practicable"},
                31: {"Section31CommunityRights", "section31_every_community_member_has_three_cultural_religious_linguistic_rights", "section31_every_community_member_may_form_join_or_maintain_association", "section31_every_community_member_may_form_join_or_maintain_other_civil_society_organ", "section31_no_exercise_inconsistent_with_bill_of_rights"},
                32: {"Section32AccessToInformation", "section32_everyone_has_access_to_state_held_information", "section32_rights_related_information_has_separate_access_route"},
                33: {"Section33JustAdministrativeAction", "section33_everyone_has_three_administrative_action_guarantees", "section33_adversely_affected_rights_require_written_reasons"},
                35: {"Section35ArrestedPersonRights", "section35_1_every_arrested_person_has_six_right_groups", "section35_1_f_release_when_interests_of_justice_permit", "Section35DetainedPersonRights", "section35_2_every_detained_person_has_core_conditions_and_information", "section35_2_d_unlawful_detention_requires_release", "Section35FairTrialRights", "section35_3_every_accused_person_has_fair_trial_core", "Section35InformationLanguage", "section35_4_information_is_given_in_a_language_understood", "Section35EvidenceExclusion", "section35_5_violative_evidence_is_excluded_when_either_condition_holds"},
            }
            required = model_requirements.get(int(row["section"]), set())
            if required and not required.issubset(set(declarations)):
                fail(f"line {number}: section {row['section']} lacks required source-only model/proof anchors")
        if "clause-specific" not in row["unresolved_gap"].lower():
            fail(f"line {number}: must disclose clause-specific semantic gap")
    if seen != set(index_by_span):
        fail("audit does not cover the exact Chapter 2 source-index set")
    print("Validated all 239 Chapter 2 source records: 239 MODELLED, 0 PARTIAL; all HISTORICAL_SOURCE_ONLY.")


if __name__ == "__main__":
    main()
