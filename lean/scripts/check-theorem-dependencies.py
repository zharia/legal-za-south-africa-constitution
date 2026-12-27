#!/usr/bin/env python3
"""Check the documented Lean module boundary and selected proof-chain anchors."""

import ast
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EXPECTED = {
    "SouthAfricaConstitution/GeneralProvisions.lean": [
        "section231_no_signature_undermining_existing_access_right",
        "section231_signature_requires_constitutional_and_international_consideration",
    ],
    "SouthAfricaConstitution/Rights.lean": ["import Lean"],
    "SouthAfricaConstitution/Rights/Detailed.lean": ["import SouthAfricaConstitution.Rights"],
    "SouthAfricaConstitution/Government.lean": ["import Lean"],
    "SouthAfricaConstitution/Executive.lean": ["import Lean", "import SouthAfricaConstitution.Schedules"],
    "SouthAfricaConstitution/Parliament.lean": ["import Lean"],
    "SouthAfricaConstitution/Provinces.lean": [
        "import Lean",
        "import SouthAfricaConstitution.Schedules",
    ],
    "SouthAfricaConstitution/LocalGovernment.lean": ["import Lean"],
    "SouthAfricaConstitution/Judiciary.lean": ["import Lean", "import SouthAfricaConstitution.Schedules"],
    "SouthAfricaConstitution/Chapter9.lean": ["import Lean"],
    "SouthAfricaConstitution/PublicAdministration.lean": ["import Lean"],
    "SouthAfricaConstitution/SecurityServices.lean": ["import Lean"],
    "SouthAfricaConstitution/TraditionalLeadership.lean": ["import Lean"],
    "SouthAfricaConstitution/Finance.lean": ["import Lean"],
    "SouthAfricaConstitution/GeneralProvisions.lean": ["import Lean"],
    "SouthAfricaConstitution/Schedules.lean": ["import Lean"],
    "SouthAfricaConstitution/Interpretation.lean": ["import Lean"],
}
ROOT_IMPORTS = [
    "import SouthAfricaConstitution.Rights",
    "import SouthAfricaConstitution.Rights.Detailed",
    "import SouthAfricaConstitution.Government",
    "import SouthAfricaConstitution.Parliament",
    "import SouthAfricaConstitution.Schedules",
    "import SouthAfricaConstitution.Executive",
    "import SouthAfricaConstitution.Provinces",
    "import SouthAfricaConstitution.LocalGovernment",
    "import SouthAfricaConstitution.Judiciary",
    "import SouthAfricaConstitution.Chapter9",
    "import SouthAfricaConstitution.PublicAdministration",
    "import SouthAfricaConstitution.SecurityServices",
    "import SouthAfricaConstitution.TraditionalLeadership",
    "import SouthAfricaConstitution.Finance",
    "import SouthAfricaConstitution.GeneralProvisions",
    "import SouthAfricaConstitution.Schedules",
    "import SouthAfricaConstitution.Interpretation",
]
CHAIN_ANCHORS = {
    "SouthAfricaConstitution.lean": [
        "section1_has_four_founding_value_groups",
        "section1_founding_value_group_sizes",
        "section1_founding_values_are_distinct",
        "section1_founding_value_count",
        "official_languages_are_distinct",
        "south_african_sign_language_is_official",
    ],
    "SouthAfricaConstitution/Executive.lean": [
        "section86_schedule3_presidential_process_is_valid",
        "section86_schedule3_process_is_bound_and_valid",
        "first_amendment_schedule2_item1_covers_acting_president",
        "section90_four_previously_sworn_acting_president_does_not_repeat_oath",
    ],
    "SouthAfricaConstitution/Schedules.lean": [
        "ncopPartyDelegateEntitlement",
        "NCOPResidualDelegateAllocation.valid",
        "ncop_party_delegate_formula_zero_if_no_party_seats",
        "schedule1_flag_valid_requires_rectangularity",
        "schedule1_flag_valid_requires_hoist_corner_y_start",
        "first_amendment_deemed_effective_before_gazette_publication",
        "first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994",
    ],
    "SouthAfricaConstitution/Rights.lean": [
        "StateDuty.polarity",
        "completeSection7MatrixHasExactly108UniqueAssessments",
        "section7_no_compliance_if_applicable_duty_undischarged",
        "section7_respect_requires_noninterference_record",
        "section7_protect_requires_protective_measures_record",
        "section7_promote_requires_awareness_measures_record",
        "section7_fulfil_requires_positive_measures_record",
        "section7_applicable_duty_evidence_supports_its_own_criterion",
        "glenister_no_adequate_mechanism_without_establishment",
        "glenister_no_adequate_mechanism_without_structural_autonomy",
        "glenister_no_adequate_mechanism_without_operational_autonomy",
        "glenister_no_valid_assessment_without_reasonable_effective_measures",
        "glenister_no_valid_assessment_without_international_law_consideration",
        "hsf_adequate_independence_does_not_require_absolute",
        "hsf_saps_location_not_per_se_disqualifying",
        "hsf_ministerial_oversight_not_per_se_disqualifying",
        "section36_no_justification_without_law_of_general_application",
        "section36_no_justification_when_a_relevant_factor_is_omitted",
        "section36_irrelevant_listed_factor_need_not_be_taken_into_account",
        "section38_appropriate_relief_must_protect_and_enforce",
        "section38_no_appropriate_relief_without_constitutional_need",
        "section38_declaration_of_rights_is_a_form_of_appropriate_relief",
        "section38_no_approach_without_established_standing",
        "section38_each_standing_basis_uses_its_corresponding_capacity",
        "section38_grounded_claim_requires_its_standing_facts",
        "section38_no_grounded_claim_without_standing_facts",
        "section39_every_interpreter_has_mandatory_duties",
        "section39_every_relevant_development_task_promotes_all_three",
        "section8_two_private_duty_confined_to_applicable_extent",
        "section7_applicable_duty_evidence_supports_its_own_criterion",
        "valid_emergency_extension_follows_valid_declaration",
        "non_derogable_table_entries_are_distinct",
        "section37_protected_extents_are_distinct",
        "emergency_threat_catalogue_has_six_distinct_categories",
        "every_emergency_threat_category_is_listed",
        "section38_standing_bases_are_distinct",
        "section39_instructions_are_distinct",
        "section39_founding_values_are_distinct",
        "section39_development_tasks_are_distinct",
        "section39_additional_right_sources_are_distinct",
        "section8_two_no_private_duty_outside_applicable_extent",
        "section8_three_b_limiting_development_requires_section36",
        "section8_four_no_entitlement_without_both_compatibilities",
        "section8_four_no_entitlement_without_entity_compatibility",
        "section9_three_state_prohibition_source",
        "section9_four_person_prohibition_source",
        "Section9ThreeStateRule",
        "Section9ThreeStateClaim.prohibited",
        "groundAssessments",
        "assessmentsMatchGrounds",
        "Section9ThreeStateClaim.discriminationOccurred",
        "section9_3_state_may_not_unfairly_discriminate",
        "section9_3_claim_has_at_least_one_ground",
        "section9_3_every_pleaded_ground_has_matching_assessment",
        "section9_3_discrimination_requires_assessed_ground",
        "section9_3_direct_and_indirect_modes_are_exhaustive",
        "section9_3_direct_mode_is_representable",
        "section9_3_indirect_mode_is_representable",
        "section9_3_unlisted_ground_without_qualifying_impact_not_discrimination",
        "section9_no_prohibition_without_prohibition_source",
        "section9_claim_without_actor_route_is_not_prohibited",
        "section9_no_prohibition_without_discrimination",
        "section9_no_prohibition_without_unfairness",
        "section9_1_equal_before_law_does_not_entail_other_limbs",
        "section9_1_equal_protection_does_not_entail_other_limbs",
        "section9_1_equal_benefit_does_not_entail_other_limbs",
        "section9_2_inclusion_does_not_assert_actual_enjoyment",
        "section9_2_permission_does_not_require_adoption",
        "section9_2_category_beneficiary_can_contain_multiple_persons",
        "section9_2_individual_beneficiary_contains_only_named_person",
        "section9_five_listed_ground_presumption_flows_into_claim",
        "section9_four_person_status_does_not_entail_section8_two_applicability",
        "section9_four_prohibition_route_is_distinct_from_section8_two_extent",
        "harksen_unlisted_integrated_assessment_requires_qualifying_ground",
        "harksen_unlisted_integrated_assessment_uses_same_discrimination_finding",
        "harksen_unlisted_integrated_assessment_preserves_claimant_burden",
        "section9_evidence_unlisted_requires_same_harksen_assessment",
        "section9_evidence_unlisted_requires_claimant_borne_unfairness",
        "section9_evidence_listed_fairness_rebuts_presumption",
        "section9_evidence_unlisted_without_assessment_not_unfair",
        "section9_evidence_claim_no_state_route_no_state_prohibition",
        "section9_evidence_claim_person_route_requires_section8_two_extent",
        "section9_evidence_claim_ground_specificity",
        "section9_3_evidence_wrapper_requires_state_route",
        "section9_4_evidence_wrapper_requires_person_route",
        "harksen_unlisted_missing_impact_consideration_blocks_unfairness",
        "harksen_unlisted_missing_claimant_finding_blocks_unfairness",
        "section9_evidence_other_ground_fairness_is_independent",
        "section9_5_each_pleaded_ground_has_matching_assessment",
        "section9_5_presumption_requires_same_ground_discrimination",
        "section9_5_fairness_rebuts_only_its_own_ground",
        "section9_5_fairness_on_one_ground_does_not_transfer_to_another",
        "section9_integrated_listed_ground_uses_section9_five_presumption",
        "section9_integrated_unlisted_ground_keeps_claimant_burden",
        "section9_integrated_unlisted_ground_not_rebutted_by_listed_fairness",
        "section9_integrated_claim_requires_actor_route",
        "section9_integrated_listed_ground_fairness_defeats_presumption",
        "section9_integrated_state_and_person_routes_can_overlap",
        "section9_integrated_prohibition_preserves_ground_specific_unfairness",
        "section9_3_grounded_claim_uses_discriminator_actor",
        "section9_3_grounded_prohibition_requires_ground_specific_unfair_discrimination",
        "section9_4_grounded_claim_uses_discriminator_actor",
        "section9_4_grounded_prohibition_requires_ground_specific_unfair_discrimination",
        "section9_grounded_routes_remain_independent",
        "section9_grounded_no_state_route_no_section9_three_prohibition",
        "section9_grounded_no_person_route_no_section9_four_prohibition",
        "section9_four_person_status_does_not_entail_section8_two_applicability",
        "section9_four_prohibition_route_is_distinct_from_section8_two_extent",
        "section9_integrated_listed_ground_fairness_defeats_presumption",
        "section9_integrated_state_and_person_routes_can_overlap",
        "section14_privacy_catalogue_is_duplicate_free",
        "section14_every_privacy_constructor_is_listed",
        "section16_has_three_expression_exclusions",
        "section16_expression_exclusions_are_duplicate_free",
        "section16_every_expression_exclusion_is_listed",
        "section16_has_four_hatred_grounds",
        "section16_hatred_grounds_are_duplicate_free",
        "section16_every_hatred_ground_is_listed",
        "section16_expression_interference_requires_section36_justification",
        "section16_no_expression_interference_needs_no_section36_justification",
    ],
    "SouthAfricaConstitution/Rights/Detailed.lean": [
        "grootboom_reasonable_housing_programme_must_include_crisis_relief",
        "grootboom_housing_programme_covers_all_time_horizons",
        "tac_mother_to_child_programme_must_allow_medically_indicated_treatment",
        "tac_programme_includes_counselling_testing_and_training",
        "mazibuko_water_policy_requires_progressive_realisation",
        "mazibuko_water_policy_requires_available_resources",
        "mazibuko_reasonableness_review_does_not_substitute_preferred_policy",
        "mazibuko_judgment_does_not_set_universal_fixed_water_quantity",
        "glenister_anti_corruption_body_requires_structural_and_operational_independence",
        "glenister_anti_corruption_body_requires_protection_from_undue_interference",
        "glenister_state_duty_requires_reasonable_effective_measures",
        "glenister_state_duty_considers_international_law",
        "glenister_state_retains_reasonable_institutional_design_choice",
        "expropriationConsidersEveryRelevantCompensationCircumstance",
        "section25DoesNotRequireEveryListedFactorInEveryCase",
        "section30_language_claim_does_not_require_cultural_participation",
        "section30_cultural_claim_does_not_require_language_use",
        "section12_1_all_listed_protections_belong_to_freedom_and_security",
        "section12_2_all_listed_guarantees_belong_to_bodily_and_psychological_integrity",
        "section12_freedom_security_catalogue_is_duplicate_free",
        "section12_every_freedom_security_constructor_is_listed",
        "section12_integrity_catalogue_is_duplicate_free",
        "section12_every_integrity_constructor_is_listed",
        "section12_non_derogable_extent_catalogue_has_three_entries",
        "section12_non_derogable_extent_catalogue_is_duplicate_free",
        "section12_freedom_security_non_derogable_mapping_is_exact",
        "section12_integrity_non_derogable_mapping_is_exact",
        "section12_non_derogable_extents_are_section37_protected",
        "section12_violence_actor_route_requires_relevant_binding_route",
        "section12_positive_state_duty_is_separate_from_private_violence",
        "section12_positive_state_duty_can_address_private_violence",
        "section12_delictual_route_keeps_liability_elements_distinct",
        "section12_positive_protection_public_law_relief_requires_section38_necessity_and_tailoring",
        "section12_positive_protection_public_law_relief_does_not_imply_damages",
        "section12_positive_state_duty_assessment_records_contextual_factors",
        "section12_positive_state_contextual_factors_do_not_automatically_establish_duty",
        "section12_positive_state_duty_breach_does_not_alone_establish_damages",
        "section12_positive_state_duty_assessment_records_contextual_factors",
        "section12_positive_state_contextual_factors_do_not_automatically_establish_duty",
        "section12_positive_state_duty_breach_does_not_alone_establish_damages",
        "section12_1a_justification_requires_substantive_and_procedural_facets",
        "section12_1a_substantive_justification_alone_is_insufficient",
        "section12_1b_pretrial_custody_is_not_automatically_detention_without_trial",
        "section12_2a_minority_test_requires_interference_reproductive_subject_and_psychological_effect",
        "section12_2a_decision_protection_does_not_guarantee_specific_outcome",
        "section12_2a_minor_approach_can_diverge_from_own_body_focus",
        "section12_2b_interference_requires_claimant_body_and_security_or_control",
        "section12_2b_security_and_control_can_be_independently_engaged",
        "section12_2b_absence_of_consent_is_not_the_entire_justification_analysis",
        "section12_2b_lawful_basis_alone_does_not_establish_justification",
        "section12_2c_prohibition_requires_experiment_and_absence_of_informed_consent",
        "section12_2c_medical_treatment_without_experiment_is_not_enough",
        "section12_2c_ethics_approval_does_not_substitute_for_informed_consent",
        "section12_2c_written_form_alone_does_not_establish_disclosure",
        "section12_2c_section71_requirements_are_separately_recorded",
        "section12_2c_section11_authorisation_does_not_replace_section71_consent",
        "section12_2c_ethics_waiver_is_not_itself_constitutional_consent",
        "section14_every_included_protection_is_universally_held",
        "section14_privacy_interference_requires_section36_justification",
        "section14_no_privacy_interference_needs_no_section36_justification",
        "section15_freedom_interference_requires_section36_justification",
        "section15_no_freedom_interference_needs_no_section36_justification",
        "section16_every_included_form_is_universally_held",
        "section17_protected_assembly_interference_requires_section36_justification",
        "section17_no_protected_assembly_interference_needs_no_section36_justification",
        "section18_association_interference_requires_section36_justification",
        "section18_no_association_interference_needs_no_section36_justification",
        "section19_every_included_activity_is_guaranteed_to_each_citizen",
        "section19_political_choice_catalogue_is_duplicate_free",
        "section19_every_political_choice_constructor_is_listed",
        "section19_universal_electoral_model_instantiates_compact_record",
        "section19_has_four_distinct_numbered_rights_clauses",
        "section19_numbered_rights_clauses_are_duplicate_free",
        "section19_every_numbered_rights_clause_is_listed",
        "section19_political_rights_interference_requires_section36_justification",
        "section19_no_political_rights_interference_needs_no_section36_justification",
        "section20_citizenship_deprivation_requires_section36_justification",
        "section20_no_citizenship_deprivation_needs_no_section36_justification",
        "section21_universal_model_instantiates_compact_person_record",
        "section21_has_four_numbered_movement_clauses",
        "section21_movement_clauses_are_duplicate_free",
        "section21_every_movement_clause_is_listed",
        "section21_movement_rights_interference_requires_section36_justification",
        "section21_no_movement_rights_interference_needs_no_section36_justification",
        "section22_universal_model_instantiates_compact_person_record",
        "section23_every_trade_union_has_collective_bargaining_right",
        "section23_every_employers_organisation_has_collective_bargaining_right",
        "section23_every_employer_has_collective_bargaining_right",
        "section25_universal_property_model_instantiates_compact_record",
        "section26_everyone_has_right_to_access_adequate_housing",
        "section27_every_person_has_core_access_rights",
        "section28_every_child_holds_each_listed_right",
        "section29_everyone_has_basic_and_adult_basic_education_rights",
        "section30_universal_model_instantiates_each_activity_right",
        "section31_universal_model_instantiates_community_member_record",
        "section13_every_included_prohibition_is_universal",
        "section13_prohibition_catalogue_is_duplicate_free",
        "section13_non_derogable_mapping_is_exact",
        "section13_non_derogable_extents_have_two_distinct_entries",
        "section13_non_derogable_extents_are_section37_protected",
        "section13_forced_labour_has_no_section37_5_non_derogable_mapping",
            "section23_labour_right_catalogue_is_duplicate_free",
            "section23_every_labour_right_constructor_is_listed",
            "section25_compensation_catalogue_is_duplicate_free",
            "section25_express_compensation_factors_are_listed",
            "section25_additional_relevant_circumstances_remain_representable",
            "section28_every_child_right_constructor_is_listed",
            "section35_arrest_detention_catalogue_is_duplicate_free",
            "section35_every_arrest_detention_constructor_is_listed",
            "section35_fair_trial_catalogue_is_duplicate_free",
            "section35_every_fair_trial_constructor_is_listed",
        "section24_environmental_measure_catalogue_is_duplicate_free",
        "section24_every_environmental_measure_is_listed",
        "section24_sustainable_development_measure_retains_justifiable_development_qualification",
            "section35_arrested_and_detained_lists_are_disjoint",
            "section35_every_procedural_right_has_exactly_one_stage",
    ],
    "SouthAfricaConstitution/Interpretation.lean": [
        "hyundai_prefers_reasonably_available_constitutional_meaning",
        "hyundai_conforming_interpretation_stays_within_textual_meaning",
        "hyundai_reading_in_and_severance_are_post_invalidity_remedies",
    ],
    "SouthAfricaConstitution/Parliament.lean": [
        "section82_requires_constitutional_court_custody",
        "doctors_for_life_assembly_requires_meaningful_opportunity",
        "doctors_for_life_ncop_requires_meaningful_opportunity",
        "bhf_information_sufficiency_is_subject_matter_specific",
        "bhf_participation_information_is_not_substantive_rationality_review",
        "bhf_parliament_not_bound_to_adopt_public_submissions",
        "bhf_received_public_submission_must_be_considered",
        "premier_ncop_majority_requires_holistic_reasonableness",
        "premier_ncop_majority_requires_provincial_concerns_considered",
        "premier_ncop_majority_explains_missing_gauteng_report",
        "premier_ncop_majority_allows_holistic_assessment_despite_formal_defects",
        "premier_ncop_minority_identifies_three_cumulative_defects",
        "premier_ncop_minority_scales_procedural_care_to_impact",
    ],
    "SouthAfricaConstitution/Provinces.lean": [
        "doctors_for_life_provincial_legislature_requires_meaningful_opportunity",
    ],
    "SouthAfricaConstitution/Judiciary.lean": [
        "section173_authority_is_limited_to_three_named_courts",
        "section173_process_regulation_requires_interests_of_justice",
        "section173_common_law_development_requires_interests_of_justice",
        "section174_cc_other_judge_rejection_with_supplement_is_valid",
        "section174_other_court_judge_without_jsc_advice_is_invalid",
        "section174_other_judicial_officer_fair_process_is_valid",
        "section174_judge_oath_before_functions_is_valid",
        "section174_other_officer_oath_before_functions_is_valid",
        "section174_judicial_functions_before_oath_is_invalid",
        "section175_acting_constitutional_court_appointment_conditions",
        "section175_acting_deputy_chief_justice_eligibility",
        "section175_acting_constitutional_court_judge_has_no_s1744_rank_condition",
        "section175_senior_appointment_without_recommendation_is_invalid",
        "section175_senior_appointment_without_chief_justice_concurrence_is_invalid",
        "section175_other_court_must_appoint_after_consultation",
        "section175_other_court_appointment_without_senior_judge_consultation_is_invalid",
        "section176_twelve_year_limit_can_occur_first",
        "section176_age_limit_can_occur_first",
        "section176_term_beyond_ordinary_limit_requires_act_extension",
        "section176_other_judge_discharged_under_act_is_valid",
        "section176_judicial_remuneration_protection_is_compliant",
        "section176_reduction_of_judicial_remuneration_is_noncompliant",
        "section177_incapacity_ground_is_sufficient",
        "section177_gross_incompetence_ground_is_sufficient",
        "section177_gross_misconduct_ground_is_sufficient",
        "section177_removal_without_any_jsc_ground_is_invalid",
        "section177_two_thirds_boundary_is_sufficient",
        "section177_below_two_thirds_is_insufficient",
        "section177_president_must_remove_after_resolution",
        "section177_resolution_without_presidential_removal_is_invalid",
        "section177_suspension_requires_jsc_procedure_and_advice",
        "section177_suspension_without_jsc_advice_is_invalid",
        "section177_suspension_without_pending_procedure_is_invalid",
        "section178_valid_composition_is_valid",
        "section178_required_officeholders_are_present",
        "section178_membership_numbers_and_thresholds",
        "section178_one_k_requires_each_division_officeholder_or_validly_designated_alternate",
        "section178_valid_additional_rules_is_valid",
        "section178_professional_excess_without_consultation_is_invalid",
        "section178_three_NCOP_member_tenure_ends_on_joint_replacement_or_vacancy",
        "section178_four_commission_powers_and_functions",
        "section178_non_appointment_business_and_advisory_power",
        "section178_majority_decision_is_valid_proof",
        "section178_six_decision_requires_majority_of_all_members",
        "section178_judge_president_alternate_is_permitted",
        "section178_judge_president_alternate_wrong_manner_is_invalid",
        "section178_judge_president_alternate_without_temporary_inability_is_invalid",
        "section178_seven_deputy_chief_justice_acts_when_required",
        "section178_seven_deputy_sca_president_acts_when_required",
        "section178_eight_alternate_requires_same_manner_and_temporary_inability",
        "section179_valid_national_prosecuting_authority_is_compliant",
        "section179_multiple_prosecuting_authorities_is_noncompliant",
        "section179_ndpp_appointment_by_president_as_head_is_valid",
        "section179_review_power_does_not_compel_review",
        "section179_review_with_all_representations_is_valid",
        "section179_intervention_is_discretionary",
        "section179_intervention_without_directive_breach_is_invalid",
        "section179_authority_without_final_ministerial_responsibility_is_noncompliant",
        "section179_authority_without_residual_legislation_is_noncompliant",
    ],
    "SouthAfricaConstitution/SecurityServices.lean": [
        "section204_secretariat_functions_under_responsible_cabinet_member",
    ],
    "SouthAfricaConstitution/Finance.lean": [
        "section221_oneA_requires_both_list_compilation_participation_routes",
        "FinancialAndFiscalCommissionComposition.valid",
        "municipal_current_expenditure_loan_is_bridging_only",
    ],
    "SouthAfricaConstitution/LocalGovernment.lean": [
        "section159_council_remains_competent_until_successor_declared",
        "section161_provincial_privileges_require_national_framework",
        "section164_provincial_residual_legislation_requires_framework",
    ],
}
DOC = ROOT / "THEOREM_DEPENDENCIES.md"


def check_unique_dictionary_keys() -> None:
    """Python silently overwrites duplicate dict keys; reject that in CI."""
    tree = ast.parse(Path(__file__).read_text(encoding="utf-8"))
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(
            isinstance(target, ast.Name) and target.id in {"EXPECTED", "CHAIN_ANCHORS"}
            for target in node.targets
        ):
            if not isinstance(node.value, ast.Dict):
                raise SystemExit("EXPECTED must remain a literal dictionary")
            keys = [key.value for key in node.value.keys if isinstance(key, ast.Constant)]
            if len(keys) != len(set(keys)):
                raise SystemExit("EXPECTED contains duplicate module keys; an entry would silently overwrite another")
            if node.targets[0].id == "EXPECTED":
                if any(not isinstance(value, ast.List) or any(
                    not isinstance(item, ast.Constant) or not isinstance(item.value, str) or not item.value.startswith("import ")
                    for item in value.elts
                ) for value in node.value.values):
                    raise SystemExit("EXPECTED may contain only literal import-line lists; theorem anchors belong in CHAIN_ANCHORS")
            else:
                if any(not isinstance(value, ast.List) or any(
                    not isinstance(item, ast.Constant) or not isinstance(item.value, str)
                    for item in value.elts
                ) for value in node.value.values):
                    raise SystemExit("CHAIN_ANCHORS must contain only literal theorem-name lists")
                if any(len([item.value for item in value.elts]) != len(set(item.value for item in value.elts)) for value in node.value.values):
                    raise SystemExit("CHAIN_ANCHORS contains duplicate theorem names")
            return
    raise SystemExit("EXPECTED import-boundary dictionary was not found")


def main() -> None:
    root_source = (ROOT / "SouthAfricaConstitution.lean").read_text(encoding="utf-8")
    for module_import in ROOT_IMPORTS:
        if module_import not in root_source:
            raise SystemExit(f"Root aggregator missing {module_import}")

    for relative, expected_imports in EXPECTED.items():
        source = (ROOT / relative).read_text(encoding="utf-8")
        actual = [line.strip() for line in source.splitlines() if line.startswith("import ")]
        if actual != expected_imports:
            raise SystemExit(f"{relative} import boundary changed: {actual}")

    for relative, anchors in CHAIN_ANCHORS.items():
        source = (ROOT / relative).read_text(encoding="utf-8")
        for anchor in anchors:
            if anchor not in source:
                raise SystemExit(f"{relative} missing documented theorem-chain anchor {anchor}")

    # The evidence-bearing Section 9 wrappers must be declared before
    # theorem signatures that use them, and must consume the canonical
    # evidence-bearing actor-bound claim rather than the legacy compatibility
    # structure. This guards against the declaration-order regression found
    # during the December 2026 wrapper migration.
    rights_source = (ROOT / "SouthAfricaConstitution" / "Rights.lean").read_text(encoding="utf-8")
    wrapper_order = (
        ("structure Section9ThreeGroundedClaim", "theorem section9_3_evidence_wrapper_requires_state_route"),
        ("structure Section9FourGroundedClaim", "theorem section9_4_evidence_wrapper_requires_person_route"),
    )
    for declaration, dependent_theorem in wrapper_order:
        declaration_pos = rights_source.find(declaration)
        theorem_pos = rights_source.find(dependent_theorem)
        if declaration_pos < 0 or theorem_pos < 0 or declaration_pos >= theorem_pos:
            raise SystemExit(f"Section 9 wrapper declaration must precede {dependent_theorem}")
    if "Section9ActorBoundGroundedClaim" in rights_source:
        raise SystemExit("Retired Section9ActorBoundGroundedClaim compatibility type remains")
    for theorem in (
        "theorem section9_four_person_status_does_not_entail_section8_two_applicability",
        "theorem section9_four_prohibition_route_is_distinct_from_section8_two_extent",
    ):
        start = rights_source.find(theorem)
        if start < 0:
            raise SystemExit(f"Missing migrated Section 9 theorem: {theorem}")
        signature_end = rights_source.find(" := by", start)
        if signature_end < 0:
            raise SystemExit(f"Could not isolate migrated theorem signature: {theorem}")
        block = rights_source[start:signature_end]
        if "Section9EvidenceActorBoundClaim Person" not in block:
            raise SystemExit(f"{theorem} must consume Section9EvidenceActorBoundClaim")

    for declaration, next_declaration in (
        ("structure Section9ThreeGroundedClaim", "def Section9ThreeGroundedClaim.prohibited"),
        ("structure Section9FourGroundedClaim", "def Section9FourGroundedClaim.prohibited"),
    ):
        start = rights_source.find(declaration)
        end = rights_source.find(next_declaration, start)
        if start < 0 or end < 0:
            raise SystemExit(f"Could not isolate Section 9 wrapper {declaration}")
        wrapper = rights_source[start:end]
        if "claim : Section9EvidenceActorBoundClaim Person" not in wrapper:
            raise SystemExit(f"{declaration} must consume Section9EvidenceActorBoundClaim")

    documentation = DOC.read_text(encoding="utf-8")
    for anchor in (
        "exhaustive declaration-level dependency DAG has not yet been generated",
        "section36_no_justification_without_law_of_general_application",
        "section36_no_justification_when_a_relevant_factor_is_omitted",
        "section36_irrelevant_listed_factor_need_not_be_taken_into_account",
        "section38_appropriate_relief_must_protect_and_enforce",
        "section82_requires_constitutional_court_custody",
        "section204_secretariat_functions_under_responsible_cabinet_member",
        "section221_oneA_requires_both_list_compilation_participation_routes",
        "section164_provincial_residual_legislation_requires_framework",
        "section8_two_private_duty_confined_to_applicable_extent",
        "section8_three_b_limiting_development_requires_section36",
        "section8_four_no_entitlement_without_both_compatibilities",
        "section9_three_state_prohibition_source",
        "section9_no_prohibition_without_prohibition_source",
        "section9_no_prohibition_without_discrimination",
        "section9_five_listed_ground_presumption_flows_into_claim",
        "section231_no_signature_undermining_existing_access_right",
        "section231_signature_requires_constitutional_and_international_consideration",
        "bhf_parliament_not_bound_to_adopt_public_submissions",
        "bhf_received_public_submission_must_be_considered",
        "mazibuko_water_policy_requires_progressive_realisation",
        "mazibuko_reasonableness_review_does_not_substitute_preferred_policy",
        "premier_ncop_majority_requires_holistic_reasonableness",
        "premier_ncop_majority_explains_missing_gauteng_report",
        "premier_ncop_majority_allows_holistic_assessment_despite_formal_defects",
        "premier_ncop_minority_identifies_three_cumulative_defects",
        "section196_requires_single_national_commission",
        "section196_commission_independence_and_impartiality_are_required",
        "section196_state_must_assist_and_protect_commission",
        "section196_commission_must_promote_section195_values",
        "section196_commission_must_investigate_monitor_and_evaluate",
        "section196_commission_must_give_personnel_directions",
        "section196_commission_must_report_findings_and_compliance",
        "section196_additional_statutory_powers_require_act_route",
        "section196_fourteen_member_composition",
        "section196_appointment_routes",
        "section196_commissioner_must_meet_woman_or_man_description",
        "section196_removal_requires_one_of_three_findings",
        "section196_removal_requires_relevant_legislative_committee_finding",
        "section196_removal_resolution_requires_majority",
        "section196_national_removal_resolution_triggers_presidential_duty",
        "section196_provincial_removal_notification_triggers_presidential_duty",
        "section196_13_requires_national_legislation",
        "section197_public_service_must_exist_for_republic",
        "section197_public_service_function_must_follow_national_legislation",
        "section197_public_service_structure_must_follow_national_legislation",
        "section197_public_service_must_execute_lawful_policy",
        "section197_employment_conditions_require_national_legislation",
        "section197_employees_are_entitled_to_fair_pension",
        "section197_fair_pension_must_be_legislatively_regulated",
        "section197_no_employee_favoured_for_political_support",
        "section197_no_employee_prejudiced_for_political_support",
        "section197_provincial_government_responsible_for_recruitment",
        "section197_provincial_government_responsible_for_appointment",
        "section197_provincial_government_responsible_for_promotion",
        "section197_provincial_government_responsible_for_transfer",
        "section197_provincial_government_responsible_for_dismissal",
        "section197_provincial_responsibility_is_confined_to_its_administration",
        "section197_provincial_responsibility_requires_uniform_norms",
    ):
        if anchor not in documentation:
            raise SystemExit(f"THEOREM_DEPENDENCIES.md missing dependency-map anchor: {anchor}")

    print("Validated 16 domain-module import boundaries, root aggregation and selected theorem dependency chains.")


if __name__ == "__main__":
    main()
