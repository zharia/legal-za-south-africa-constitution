# Constitutional text theorem and module dependency map

**Controlling scope:** the Constitution of the Republic of South Africa, 1996, and the eighteen enacted constitutional Amendment Acts, limited to their effects on the constitutional text.

This is the active dependency map for the canonical constitutional model. It does not use ordinary Acts, regulations, proclamations, notices, maps, case law, commentary or administrative practice as premises. Where the Constitution refers to another law or instrument, the reference is represented as a bounded textual dependency; the referenced material is not imported or formalised.

## Canonical root imports

`SouthAfricaConstitution.lean` aggregates the Constitution-text modules:

- `Rights`
- `Government`
- `Parliament`
- `Schedules`
- `Executive`
- `Provinces`
- `LocalGovernment`
- `Judiciary`
- `Chapter9`
- `PublicAdministration`
- `SecurityServices`
- `TraditionalLeadership`
- `Finance`
- `GeneralProvisions`

The root deliberately does not import the separate detailed-rights or judicial-interpretation modules. Section 29(2)'s text model is housed directly in `Rights.lean`, so the constitutional root has no dependency on the legacy detailed-rights module.

## Amendment lineage proof chains

### First Amendment — Schedule 2 historical state

- `FirstAmendmentSchedule2Administrator`
- `FirstAmendmentSchedule2Item1`
- `first_amendment_schedule2_historical_item1_covers_acting_president`
- `section90_four_previously_sworn_acting_president_does_not_repeat_oath`

The First Amendment's original President of the Constitutional Court / designated-judge route is distinct from the Sixth Amendment's replacement Schedule 2 and current Chief Justice route.

### Twelfth Amendment — section 103(3) temporal separation

- `section103_advance_implementing_act_is_permitted`
- `section103_transfer_before_amendment_effect_is_invalid`
- `section103_all_transfers_after_amendment_are_valid`

The consequential Act may be enacted and implemented before the constitutional amendment takes effect, but transfers of provincial functions, assets, rights, obligations, duties or liabilities may occur only after the amendment takes effect. The contents of that implementing Act are not modelled.

### Section 178 and Section 179

- Section 178's JSC membership, alternate categories, tenure and decision proofs are in `Judiciary.lean`.
- Section 179's single NPA, NDPP appointment, prosecution-policy/directive duties, discretionary intervention and review, consultation and representation conditions, ministerial responsibility and residual legislative reservation are in `Judiciary.lean`.
- The Second, Sixth and Seventeenth Amendment effects remain separate replay records; the current wording is not used as a substitute for historical wording.

## Selected constitutional proof anchors

The following anchors are intentionally selected proof-chain checks, not an exhaustive dependency graph.

### Sections 8–9 and 36–38

- `section8_two_private_duty_confined_to_applicable_extent`
- `section8_three_b_limiting_development_requires_section36`
- `section8_four_no_entitlement_without_both_compatibilities`
- `section9_three_state_prohibition_source`
- `section9_no_prohibition_without_prohibition_source`
- `section9_no_prohibition_without_discrimination`
- `section9_five_listed_ground_presumption_flows_into_claim`
- `section36_no_justification_without_law_of_general_application`
- `section36_no_justification_when_a_relevant_factor_is_omitted`
- `section36_irrelevant_listed_factor_need_not_be_taken_into_account`
- `section38_appropriate_relief_must_protect_and_enforce`

### Section 29(2)

- `Section29ReasonableAlternativesAssessment`
- `Section29UniversalPublicEducationLanguageEntitlement`
- `section29_2_everyone_has_language_choice_right_when_reasonably_practicable`

The model records the language-choice condition and the express reasonable-alternatives inquiry, including single-medium institutions, equitable access, practicability and redress of past racial discrimination.

### Sections 82, 164, 204, 221 and 231

- `section82_requires_constitutional_court_custody`
- `section164_provincial_residual_legislation_requires_framework`
- `section204_secretariat_functions_under_responsible_cabinet_member`
- `section221_oneA_requires_both_list_compilation_participation_routes`
- `section231_no_signature_undermining_existing_access_right`
- `section231_signature_requires_constitutional_and_international_consideration`

### Section 196 — Public Service Commission

- `section196_requires_single_national_commission`
- `section196_commission_independence_and_impartiality_are_required`
- `section196_state_must_assist_and_protect_commission`
- `section196_commission_must_promote_section195_values`
- `section196_commission_must_investigate_monitor_and_evaluate`
- `section196_commission_must_give_personnel_directions`
- `section196_commission_must_report_findings_and_compliance`
- `section196_additional_statutory_powers_require_act_route`
- `section196_fourteen_member_composition`
- `section196_appointment_routes`
- `section196_commissioner_must_meet_woman_or_man_description`
- `section196_removal_requires_one_of_three_findings`
- `section196_removal_requires_relevant_legislative_committee_finding`
- `section196_removal_resolution_requires_majority`
- `section196_national_removal_resolution_triggers_presidential_duty`
- `section196_provincial_removal_notification_triggers_presidential_duty`
- `section196_13_requires_national_legislation`

### Section 197 — Public Service

- `section197_public_service_must_exist_for_republic`
- `section197_public_service_function_must_follow_national_legislation`
- `section197_public_service_structure_must_follow_national_legislation`
- `section197_public_service_must_execute_lawful_policy`
- `section197_employment_conditions_require_national_legislation`
- `section197_employees_are_entitled_to_fair_pension`
- `section197_fair_pension_must_be_legislatively_regulated`
- `section197_no_employee_favoured_for_political_support`
- `section197_no_employee_prejudiced_for_political_support`
- `section197_provincial_government_responsible_for_recruitment`
- `section197_provincial_government_responsible_for_appointment`
- `section197_provincial_government_responsible_for_promotion`
- `section197_provincial_government_responsible_for_transfer`
- `section197_provincial_government_responsible_for_dismissal`
- `section197_provincial_responsibility_is_confined_to_its_administration`
- `section197_provincial_responsibility_requires_uniform_norms`

## Verification boundary

A successful Lean build proves the checked propositions relative to their explicit definitions and premises. It does not prove factual implementation, commencement dates not established by the Amendment Act text, the contents of an external law, or the outcome of a real-world dispute.

An exhaustive declaration-level dependency DAG has not yet been generated; the active checker validates the canonical root import boundary and the selected constitutional proof anchors above.
