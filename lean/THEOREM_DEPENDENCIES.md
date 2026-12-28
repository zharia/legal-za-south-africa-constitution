# Theorem and module dependency map

**Scope:** source-level dependency documentation, 18 December 2026.  
**Status:** module import graph and selected proof chains are documented; an exhaustive declaration-level dependency DAG has not yet been generated.

## 1. Module import graph

Most substantive chapter modules import only Lean's standard library (Lean). Two explicit module-to-module dependencies are now recorded:

SouthAfricaConstitution.Rights
    ↑
SouthAfricaConstitution.Rights.Detailed

SouthAfricaConstitution.Schedules
    ↑
SouthAfricaConstitution.Executive

The Executive-to-Schedules dependency binds section 86's presidential election to the typed Schedule 3 Part A process and Schedule 3 item 9 rulemaking model. The root aggregator imports Schedules before Executive.

The root SouthAfricaConstitution.lean aggregator imports the modules below and makes them part of the default library target. The aggregator is not a logical premise for declarations inside those modules; it is the project-level compilation entry point.

| Module | Imports | Domain |
|---|---|---|
| Rights | Lean | Bill of Rights architecture, state duties, horizontal application, limitations, emergency framework |
| Rights.Detailed | Rights | Right-specific structures and detailed guarantees |
| Government | Lean | Co-operative government |
| Executive | Lean, Schedules | President and national executive; section 86 binds to Schedule 3 Part A |
| Parliament | Lean | Legislative institutions, procedure, public participation and Acts |
| Provinces | Lean | Provincial government and legislatures |
| LocalGovernment | Lean | Municipal powers, duties and institutional rules |
| Judiciary | Lean | Courts, jurisdiction and judicial administration |
| Chapter9 | Lean | Chapter 9 institutions |
| PublicAdministration | Lean | Public administration and public service |
| SecurityServices | Lean | Defence, police and intelligence |
| TraditionalLeadership | Lean | Traditional leadership |
| Finance | Lean | Public finance, FFC, Reserve Bank and borrowing |
| GeneralProvisions | Lean | International law, definitions, transition and commencement |
| Schedules | Lean | Constitutional schedules and transitional provisions |
| Interpretation | Lean | Interpretation principles and source-linked authority framework |

The explicit Executive-to-Schedules dependency is narrowly scoped to a constitutional cross-reference. Other substantive domain modules remain independent. This keeps the dependency visible rather than relying on root-aggregator co-imports to imply a legal relationship.

## 2. Selected theorem dependency chains

These are source-level chains, not a machine-extracted exhaustive proof DAG.

### Section 7(2): duty matrix coverage

- Right × StateDuty
  - allSection7RightDutyPairs
    - section7_right_duty_matrix_has_108_cells
    - section7_right_duty_pairs_are_distinct
- RightDutyAssessmentBasis.recorded
  - RightDutyAssessment.compliant
    - section7_no_compliance_if_applicable_duty_undischarged
    - Section7DutyMatrix.complete
      - completeSection7MatrixHasExactly108UniqueAssessments

`StateDuty.polarity` is the bounded proposition linked to *Sonke Gender Justice* (paras 40–41): respect is negative, while protect, promote and fulfil are positive duties. This does not complete the right-specific application or assessment of any of the 108 cells.

The first chain proves the domain contains 108 distinct right/duty pairs. The second states what a completed assessment must contain: traceable authority, evidence, reasoning, an explicit applicability premise, discharge where applicable, complete coverage and no duplicate pair. It does not itself supply those legal or factual premises.

### First Amendment: deemed commencement and Schedule 6 amnesty date

- `FirstAmendmentCommencement.valid`
  - `first_amendment_deemed_effective_before_gazette_publication`
- `Schedule6AmnestyDateCorrection.valid`
  - `first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994`

The model distinguishes Gazette publication on 29 August 1997 from the Act's express deemed-effective date of 4 February 1997. The Schedule 6 item 22(2) correction is separately proved as a contextual reading of the previous Constitution's National Unity and Reconciliation provisions. This closes that bounded First Amendment chronology/model gap; it does not complete the replay of the other seventeen instruments.

### Schedule 1: national flag geometry

- FlagGeometry.valid
  - schedule1_flag_valid_requires_rectangularity
  - schedule1_flag_valid_requires_hoist_corner_y_start

The model records the 3:2 rectangle, the one-fifth green Y-band, one-fifteenth edging, one-third upper/lower bands, the Y-band's hoist-corner-to-centre-to-fly path, and the specified colours and edging. It is an exact ratio specification rather than a pixel or raster rendering.

### Section 30: language and cultural participation

- LanguageAndCultureRight.guaranteed
  - section30_language_claim_does_not_require_cultural_participation
  - section30_cultural_claim_does_not_require_language_use

The model separates the right to use a language of choice from the right to participate in the cultural life of one's choice; each retains the express consistency-with-the-Bill-of-Rights qualification.

### Section 25: expropriation compensation — *Du Toit*

- `PropertyExpropriation.relevantCircumstances`
  - `expropriationConsidersEveryRelevantCompensationCircumstance`
  - `section25DoesNotRequireEveryListedFactorInEveryCase`

This bounded proposition treats the section 25(3) list as open-ended and each listed factor as relevant only where applicable; it does not encode the full equitable-compensation doctrine or fact-specific valuation.

### Section 26: housing programme — *Grootboom*

- `GrootboomHousingProgramme.compliant`
  - `grootboom_reasonable_housing_programme_must_include_crisis_relief`
  - `grootboom_housing_programme_covers_all_time_horizons`

This is a bounded extraction of *Grootboom* paragraphs 42–44 and 52 and order paragraph 99: comprehensive and coordinated measures, reasonable design and implementation, balanced time horizons and relief for people in desperate need. It does not determine case-specific reasonableness or available resources.

### Section 27: health programme — *Treatment Action Campaign (No 2)*

- `TACMotherToChildTransmissionProgramme.compliant`
  - `tac_mother_to_child_programme_must_allow_medically_indicated_treatment`
  - `tac_programme_includes_counselling_testing_and_training`

This is limited to the mother-to-child HIV transmission programme in order paragraph 135: counselling, testing, risk-reduction advice, medically indicated treatment, clinical judgement and counsellor training. It is not a general clinical protocol or complete section 27 doctrine.

### Section 7(2): conditional evidence inference

- `Section7DutyEvidenceAssessment` separates the applicability proposition and evidential premise from the evidence-soundness implication.
- `section7_applicable_duty_evidence_supports_its_own_criterion` proves only that, if applicability and the stated evidential premise are independently established, the evidence supports the criterion assigned to that duty.
- It does not establish that the duty applies, that evidence exists or is sufficient, or that the State has discharged/breached the duty. All 108 right/duty cells remain unassessed.

### Sections 12, 14 and 16: included guarantees

- `section12_1_all_listed_protections_belong_to_freedom_and_security` and `section12_2_all_listed_guarantees_belong_to_bodily_and_psychological_integrity` map each listed guarantee to its textual umbrella right.
- `section14_every_included_protection_is_universally_held` and `section16_every_included_form_is_universally_held` connect the listed privacy and expression interests to universal person-level predicates.
- These are structural inclusion and holder-scope proofs; they do not make the lists exhaustive or settle the substantive doctrine.

### Sections 19–31: holder-scope and conditional models

- `section19_universal_electoral_model_instantiates_compact_record` links universal person/body electoral rights to the per-person/per-body record, including the adult-citizen/citizen relation.
- `section23_every_trade_union_has_collective_bargaining_right`, `section23_every_employers_organisation_has_collective_bargaining_right` and `section23_every_employer_has_collective_bargaining_right` prove the collective-bargaining entitlement separately for each of the three holder classes; all three anchors are now enforced by CI.
- `section25_universal_property_model_instantiates_compact_record`, `section26_everyone_has_right_to_access_adequate_housing` and `section27_every_person_has_core_access_rights` preserve universal holders and the distinct resource/measure duties.
- `section28_every_child_holds_each_listed_right`, `section29_everyone_has_basic_and_adult_basic_education_rights`, `section30_universal_model_instantiates_each_activity_right` and `section31_universal_model_instantiates_community_member_record` connect the respective right catalogues to their holder, activity and condition models.
- These theorems establish the stated model implications only. They do not prove current legal effect, factual compliance, statutory sufficiency or the resolution of open-textured constitutional standards.

### Sections 32–34: access and administrative justice

- `section32_everyone_may_access_state_held_information` and `section32_everyone_may_access_qualifying_third_party_information` preserve the two distinct information-holder limbs and their different thresholds.
- `section33_universal_model_instantiates_action_record` links a person/action-indexed model to the action-specific lawful, reasonable and procedurally fair guarantees; written reasons are separately triggered by adverse effect on rights.
- `section34_everyone_has_fair_public_hearing_for_legal_dispute` proves the universal holder/dispute rule for disputes capable of resolution by application of law.
- These structures do not decide the meaning of information, the substantive administrative-action tests, the appropriateness/independence of a particular tribunal, or case-specific remedies.

### Section 35: arrested, detained and accused holder classes

- `section35_arrested_and_detained_rights_partition_the_catalogue` proves the twelve arrest/detention categories split into six arrested-person rights and six detained-person rights.
- `section35_every_arrested_person_has_each_arrest_right` and `section35_every_detained_person_has_each_detention_right` quantify the appropriate rights over their respective holder classes.
- `section35_every_accused_person_has_each_fair_trial_right` keeps the seventeen fair-trial rights in a separate accused-person catalogue.
- The proofs do not resolve the substantive standards, procedural time calculations, legal-assistance thresholds, remedies, statutory implementation or case-specific application.

### Sections 38–39: standing and interpretive catalogue integrity

- `section38_standing_bases_are_distinct` supplements the five-standing-bases coverage theorem with a no-duplicates proof.
- `section39_instructions_are_distinct`, `section39_founding_values_are_distinct`, `section39_development_tasks_are_distinct` and `section39_additional_right_sources_are_distinct` ensure the four interpretive catalogues cannot satisfy their cardinality/coverage checks through duplicate constructors.
- These checks protect catalogue integrity; they do not determine standing in a real proceeding or resolve the substantive interpretation of the Bill of Rights.

### Section 24: environmental measure catalogue and qualification

- `section24_environmental_measure_catalogue_is_duplicate_free` and `section24_every_environmental_measure_is_listed` guard the three textual measure aims against omissions and duplicate constructors.
- `section24_sustainable_development_measure_retains_justifiable_development_qualification` links the justifiable economic/social development qualification specifically to the ecologically sustainable development and resource-use aim.
- The proofs preserve the two distinct environmental rights and the separate reasonable legislative/other measure forms. They do not establish environmental adequacy, actual implementation, ecological sustainability in a factual case or the judicial standard for harmfulness.

### Section 37: emergency extension and protected-extent integrity

- `valid_emergency_extension_follows_valid_declaration` prevents an extension record from standing alone without an underlying valid emergency declaration.
- `non_derogable_table_entries_are_distinct` and `section37_protected_extents_are_distinct` guard against duplicate entries satisfying the seven-provision and twenty-extent cardinality checks.
- The extension duration remains expressed in calendar months rather than an assumed 90-day conversion. The exact commencement/end-date computation and interpretation of calendar-month boundaries remain external temporal inputs.

### Sections 38–39: standing capacity and interpreter triggers

- `Section38StandingFacts.establishes` connects each of the five standing categories to its corresponding actor capacity. `Section38GroundedEnforcementClaim` carries the actor and facts, and `section38_grounded_claim_requires_its_standing_facts` ensures a category label alone cannot establish standing.
- `section38_no_approach_without_established_standing` and `section38_no_grounded_claim_without_standing_facts` preserve the standing condition alongside an alleged infringement/threat and competent-court availability. `section38_declaration_of_rights_is_a_form_of_appropriate_relief` links the permissive declaration option to the general appropriate-relief power.
- `Section39UniversalInterpretationDuties` quantifies the section 39(1) mandatory duties over courts, tribunals and forums, but only when they are interpreting the Bill of Rights. Foreign-law consideration remains permissive.
- `Section39UniversalDevelopmentDuties` binds the section 39(2) spirit/purport/objects duties to the listed interpreter and task.
- These models encode textual actor and trigger conditions; they do not resolve the doctrinal boundaries of standing, the substantive content of interpretive values, international-law weight or case-specific application.

### Section 36: limitation assessment

- section36Factors
  - section36_has_five_enumerated_factors
    - LimitationAssessment.permitted
      - section36_no_justification_without_law_of_general_application
      - section36_no_justification_when_a_relevant_factor_is_omitted

The negative theorems establish that the encoded section 36(1) route cannot be satisfied without a law of general application or while an enumerated consideration is omitted. They do not decide whether a particular limitation is reasonable and justifiable on evidence.

### Section 38: appropriate relief

- Section38RemedyAssessment.appropriate
  - section38_appropriate_relief_must_protect_and_enforce
  - section38_no_appropriate_relief_without_constitutional_need

The Fose remedial principle is recorded as interpretive lineage from the interim Constitution's predecessor provision. The model requires a selected remedy to be necessary to protect and enforce the Constitution and tailored to the circumstances; it does not treat constitutional damages as automatic.

### Section 178: Judicial Service Commission alternates

- JudicialServiceCommissionDeputyAlternates.compliant
  - section178_seven_deputy_chief_justice_acts_when_required
  - section178_seven_deputy_sca_president_acts_when_required
- JudicialServiceCommissionAlternateAppointment.permitted
  - section178_eight_alternate_requires_same_manner_and_temporary_inability

Subsection (7)'s deputy substitutions are distinct from subsection (8)'s optional alternates. Subsection (8) appointments are limited to the member categories enumerated by the provision, made in the same manner as the original designation, and serve only during temporary inability for incapacity, absence from the Republic or another sufficient reason.

### Section 82: safekeeping of Acts

- ParliamentaryActSafekeeping.valid
  - section82_requires_constitutional_court_custody

The model records the correct constitutional custodian: after publication, the signed copy is entrusted to the Constitutional Court, and the signed copy is conclusive evidence of the Act's provisions.

### Section 204: defence civilian secretariat

- DefenceForceMandate.compliant
  - section204_secretariat_functions_under_responsible_cabinet_member

Compliance entails both establishment by national legislation and operation under the direction of the Cabinet member responsible for defence.

### Section 221(1A): FFC nominee-list participation

- FinancialAndFiscalCommissionComposition.valid
  - section221_oneA_requires_both_list_compilation_participation_routes

The proof exposes both statutory participation routes: Premiers and organised local government must participate in compilation of their respective nominee lists.

### First Amendment: Acting President oath and amnesty transition

- `Schedule2PresidentOath.valid`
  - `first_amendment_schedule2_item1_covers_acting_president`
- `ActingPresidentAuthority.valid`
  - `section90_four_previously_sworn_acting_president_does_not_repeat_oath`
- `Schedule6AmnestyDateCorrection.valid`
  - `first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994`

The model distinguishes the President's oath from the Acting President's Schedule 2 oath, records the authorised oath administrator and substantive commitments, proves the section 90(4) non-repetition rule within the same inter-election period, and preserves the Schedule 6 item 22(2) date correction for the former Constitution's National Unity and Reconciliation provisions.

### Section 159: municipal council continuity

- MunicipalCouncilContinuity.valid
  - section159_council_remains_competent_until_successor_declared

The continuity rule applies after dissolution or expiry unless the Council was dissolved following a section 139 intervention, and ends when the successor Council is declared elected.

### Constitution-conforming interpretation: *Hyundai*

- `ConstitutionConformingInterpretation.valid`
  - `hyundai_prefers_reasonably_available_constitutional_meaning`
  - `hyundai_conforming_interpretation_stays_within_textual_meaning`
  - `hyundai_reading_in_and_severance_are_post_invalidity_remedies`

The model distinguishes section 39(2) interpretation from section 172 remedies: a reasonably available Bill-of-Rights-consistent meaning is preferred, but the interpretation must remain within the text and not be unduly strained. Reading in and severance follow only after invalidity; they are not interpretive shortcuts.

### Property expropriation factors: *Du Toit*

- `PropertyExpropriation.permitted`
  - `expropriationConsidersEveryRelevantCompensationCircumstance`
  - `section25DoesNotRequireEveryListedFactorInEveryCase`

The model treats section 25(3)'s listed circumstances as open-ended and case-specific: each relevant circumstance must be considered, but the entire list is not mechanically peremptory in every expropriation. This is a bounded proposition model, not a complete compensation or expropriation doctrine.

### Public participation information: *Board of Healthcare Funders* (2026)

- `ParliamentaryParticipationInformationAssessment.valid`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`

The CCT 251/25 unanimous judgment requires information sufficient for meaningful engagement, assessed by reference to the subject matter and legislative importance/impact. It does not impose a universal requirement for perfect or finalised information, and it distinguishes procedural participation review from substantive rationality. This is not a factual conclusion about any Bill. The separate CCT 269/25 majority and minority reasons are not collapsed into this model.

### Public participation: *Doctors for Life*

- `AssemblyPublicParticipation.compliant`
  - `doctors_for_life_assembly_requires_meaningful_opportunity`
- `NCOPPublicParticipation.valid`
  - `doctors_for_life_ncop_requires_meaningful_opportunity`
- `ProvincialLegislatureOpennessAndPrivilege.valid`
  - `doctors_for_life_provincial_legislature_requires_meaningful_opportunity`

The three proofs expose the two-part minimum identified in *Doctors for Life*: a meaningful opportunity to participate and measures enabling the public to use it. The model does not encode all context-sensitive reasonableness factors, the complete manner-and-form doctrine, or the full judgment's subsequent treatment.

### Public participation information — *Board of Healthcare Funders* (CCT 251/25)

- `ParliamentaryParticipationInformationAssessment`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`
- `ParliamentarySubmissionResponseAssessment`
  - `bhf_received_public_submission_must_be_considered`
  - `bhf_parliament_not_bound_to_adopt_public_submissions`

The submission-response model is separate from the information-sufficiency assessment: Parliament must consider submissions received through a meaningful process, but is not obliged to adopt them. This avoids making non-adoption a condition of adequate information. It does not collapse the distinct, split CCT 269/25 judgment or its majority/minority reasoning into the unanimous ruling.

### Schedule 3: NCOP party-delegate allocation

- `ncopPartyDelegateEntitlement` computes the base entitlement using the constitutional quota formula.
- `ncopPartyDelegateSurplus` computes the residual quota.
- `NCOPResidualDelegateAllocation.valid` constrains residual allocation to the highest surplus, then the votes tie-break, and finally a democratic provincial-legislature determination if the tie persists.
- `ncop_party_delegate_formula_zero_if_no_party_seats` supplies a basic boundary-case proof.

The formula and tie-break structure are mapped; exhaustive electoral-law implementation and fact-specific allocation disputes remain outside this theorem chain.

### Sections 161 and 164: local-government legislative authority

- MunicipalCouncilPrivilegeFramework.authorised
  - section161_provincial_privileges_require_national_framework
- ResidualLocalGovernmentLegislation.authorisedPrescription
  - section164_provincial_residual_legislation_requires_framework

The section 164 theorem prevents the provincial route from being used outside the national legislative framework. The section 161 predicate likewise constrains provincial privileges/immunities legislation to that framework.

### Sections 230 and 230A: borrowing

- ProvincialLoan.valid
  - provincial_current_expenditure_loan_is_bridging_only
- MunicipalLoan.valid
  - municipal_current_expenditure_loan_is_bridging_only
  - municipal_future_council_commitment_is_limited_to_loan_security

The two constitutional provisions remain separate in the model and in the canonical clause register: section 230A has its own provision_ref and clause paths 1, 1.1, 1.2 and 2, while section 230 retains paths 1 and 2.

## 3. Trust and interpretation boundary

A theorem's proof term depends on its declaration type, definitions unfolded by the elaborator, imported constants and any assumptions in its context. The absence of custom axioms does not remove the legal-source assumptions encoded as propositions or structure fields. Most legal premises are deliberately represented as inputs; the kernel verifies consequences of those inputs, not their truth in a dispute.

The following remain open:

- exhaustive theorem-level dependency extraction and cycle/assumption analysis;
- identification of all declarations whose proof is definitional or merely restates its predicate;
- a machine-checked trace from each theorem premise to an authoritative constitutional clause or binding judgment;
- negative consistency coverage across all rights, institutional powers, emergency rules and amendment procedures;
- independent legal review of the source-to-model mapping.

## 4. Reproduction

Run python3 scripts/check-theorem-dependencies.py from lean/. CI checks the module import boundary and the selected theorem-chain anchors in this document. The check is deliberately described as a source-level map, not a full theorem dependency graph.


## Section 8(2): contextual horizontal application

The section 8(2) refinement in `Rights.lean` separates the contextual
applicability determination from the consequence for a private duty-bearer:

- `HorizontalDutyAssessment.compliant` requires consideration of both the
  nature of the right and the nature of the duty, and constrains any duty
  imposed to the identified extent of applicability.
- `section8_two_private_duty_confined_to_applicable_extent` extracts that
  bound from a compliant assessment.
- `section8_two_no_private_duty_outside_applicable_extent` proves the
  negative consequence where the right is not applicable to the identified
  extent.
- `section8_three_b_limiting_development_requires_section36` proves that a
  common-law rule limiting a right cannot be permitted without section 36(1)
  compliance.
- `section8_four_no_entitlement_without_both_compatibilities` and
  `section8_four_no_entitlement_without_entity_compatibility` reject a
  juristic-person entitlement extent that is incompatible with either the
  nature of the right or the nature of the entity.

This is a formal constraint on the shape of a section 8(2) conclusion. It
does not decide the evaluative question of applicability, and does not
collapse the distinct section 8(3) common-law development or section 8(4)
juristic-person entitlement inquiries into the same test.


## Section 9(1)–(2): equality guarantees and remedial measures

Section 9(1) is represented as three independent guarantees, each with
universal personal scope. The three projection theorems establish the
guarantee for an arbitrary member of the model's person type. Separate
counterexample witnesses establish that none of the three propositions
logically entails either of the other two; the aggregate conjunction is not
used as a substitute for the individual limbs.

Section 9(2)'s first sentence is represented as a normative inclusion of
full and equal enjoyment of every right and freedom within equality's
content. It is deliberately distinct from a factual proposition that a
person already enjoys a particular right fully and equally. A negative
witness records that distinction.

The remedial-measure representation now makes the text's alternatives
operative rather than decorative:

- EqualityAdvancementBeneficiary Person distinguishes one named person
  from a non-empty category of persons.
- EqualityAdvancementMeasureForm distinguishes legislative measures from
  other measures.
- The measure's target beneficiaries must be disadvantaged by unfair
  discrimination and fall within the measure's design to protect or advance.
- Qualification (authorised) and constitutional permission (mayBeTaken)
  are distinct propositions connected by an explicit permission rule.
  Actual adoption (actuallyTaken) is separate again.
- Counterexample witnesses demonstrate that a category can contain multiple
  persons, that an individual beneficiary contains only its named person,
  and that a permitted qualifying measure need not actually be adopted.

The Van Heerden three-limb internal test remains a separate doctrinal
assessment. It is not substituted for the bare text model, and the model
continues to record that strict necessity is not an additional limb. None of
these declarations decides whether a real measure satisfies the criteria;
that requires the relevant evidence and legal assessment.

CI guards the three Section 9(1) non-entailment witnesses and the Section
9(2) non-achievement, non-adoption and category-cardinality witnesses.
These guards preserve the audited distinctions; they do not establish
factual application or legal completeness.

## Section 9(3)–(5): discrimination

The equality model distinguishes actor classification, the source of a
constitutional prohibition and the substantive elements of a prohibited act:

- `DiscriminationActor` stores State capacity, natural-person status,
  juristic-person status and section 9(4) person status as independent inputs.
  The model does not infer the last classification from the others.
- `DiscriminationClaim.prohibitionSources` records section 9(3) where State
  capacity is established and section 9(4) where person status is established;
  both routes may apply to one actor where the legal classification supports
  both.
- `DiscriminationClaim.hasProhibitionSource` requires at least one applicable
  route. `DiscriminationClaim.prohibited` then requires that route together
  with an actual discrimination event and unfairness.
- `section9_no_prohibition_without_prohibition_source` and the concrete
  witness `section9_claim_without_actor_route_is_not_prohibited` prove that
  discrimination and unfairness inputs alone cannot create a prohibition
  where neither actor route applies;
  `section9_no_prohibition_without_discrimination` and
  `section9_no_prohibition_without_unfairness` establish the corresponding
  negative consistency constraints.
- `ListedGroundDiscrimination` remains separately typed over the sixteen
  enumerated grounds. Its conversion to a generic prohibited claim is
  conditional on an applicable actor route, so section 9(5)'s rebuttable
  unfairness presumption does not itself create a prohibition source.

The model does not decide whether a real actor is a State actor or a "person"
for section 9(4), whether discrimination occurred, or whether it was unfair;
those remain legal, evidential and context-dependent assessments.

Section 9(3)'s State-claim representation has also been tightened against
the clause's words "on one or more grounds":

- `Section9ThreeStateClaim.groundAssessments` carries a Harksen
  assessment for each pleaded ground, and `assessmentsMatchGrounds`
  requires exact correspondence between the assessment grounds and the
  pleaded ground list.
- `Section9ThreeStateClaim.discriminationOccurred` is derived from
  at least one matching assessment satisfying the listed-ground or
  analogous-ground test. It is no longer an unrelated free-standing
  proposition.
- `section9_3_every_pleaded_ground_has_matching_assessment` proves
  that no pleaded ground is silently omitted; the existential discrimination
  predicate allows a claim to be established by at least one qualifying
  ground assessment.
- Direct and indirect modes have separate representability witnesses, in
  addition to the exhaustive two-constructor proof.
- `section9_3_unlisted_ground_without_qualifying_impact_not_discrimination`
  is a negative witness: an unlisted attribute does not establish
  discrimination without the Harksen dignity/comparable-serious-impact
  threshold.

The unfairness input remains separate from discrimination. Section 9(5)'s
listed-ground presumption is still represented in its own model and has not
yet been wired into `Section9ThreeStateClaim`; that integration must preserve
the distinction between proving discrimination and determining unfairness.
The State is represented by the dedicated `Section9ThreeStateRule` type,
which supplies a claim for every person. The model does not establish that
any real institution or conduct falls within that constitutional category.



CI now guards the section 8 and section 9 theorem names as source anchors,
including `section8_two_private_duty_confined_to_applicable_extent`,
`section8_three_b_limiting_development_requires_section36`,
`section8_four_no_entitlement_without_both_compatibilities`,
`section9_three_state_prohibition_source`,
`section9_four_person_prohibition_source`,
`section9_no_prohibition_without_prohibition_source`,
`section9_no_prohibition_without_discrimination`,
`section9_no_prohibition_without_unfairness` and
`section9_claim_without_actor_route_is_not_prohibited`. This protects the documented
proof chain against accidental deletion or renaming; it does not prove that
the legal interpretation is exhaustive.


## Section 7(2): duty-specific discharge criteria

The section 7 model now separates the four forms of State obligation instead
of treating any generic positive measure as evidence of every positive duty:

- `Section7DutyContent.dischargeCriterion` selects the non-interference,
  protection, awareness/promotion or positive-realisation criterion according
  to the duty under review.
- `section7_respect_requires_noninterference_record`,
  `section7_protect_requires_protective_measures_record`,
  `section7_promote_requires_awareness_measures_record` and
  `section7_fulfil_requires_positive_measures_record` preserve those
  distinctions.
- `section7_applicable_duty_uses_its_own_criterion` requires recorded
  evidence for an applicable duty to entail the criterion selected for that
  duty.

The result is a typed proof obligation, not a conclusion that a duty applies
or has been discharged. The 108 right/duty cells still require contextual
legal analysis and, for discharge, evidence about actual State conduct.


## Sections 1 and 6: exhaustive enumerated catalogues

The root model now proves the structure of the section 1 founding-value list:
four groups with respective sizes 3, 2, 2 and 7; fourteen entries in total;
and no duplicate entry across groups. The guarded theorem anchors are
`section1_has_four_founding_value_groups`,
`section1_founding_value_group_sizes`,
`section1_founding_values_are_distinct` and
`section1_founding_value_count`.

For amended section 6(1), `official_languages_are_distinct` proves that the
twelve-entry list contains no duplicate language, and
`south_african_sign_language_is_official` proves the express inclusion of
South African Sign Language. These are exact catalogue proofs; they do not
decide the jurisprudential content of the founding values or the practical
adequacy of language measures.


## Glenister: section 7(2) and anti-corruption independence

The majority's holding in *Glenister v President* [2011] ZACC 6,
paragraphs 189–196, is represented by two deliberately separate records.
`GlenisterAntiCorruptionMechanism.constitutionallyAdequate` records the
institutional attributes: establishment, structural and operational autonomy,
and protection from undue political interference.
`GlenisterSection7Assessment.valid` records the State's reasonable/effective
measures and the interpretive requirement to consider international law.
The latter are assessment criteria, not fictional attributes of the agency.

The negative proof anchors are:

- `glenister_no_adequate_mechanism_without_establishment`
- `glenister_no_adequate_mechanism_without_structural_autonomy`
- `glenister_no_adequate_mechanism_without_operational_autonomy`
- `glenister_no_valid_assessment_without_reasonable_effective_measures`
- `glenister_no_valid_assessment_without_international_law_consideration`

This is a targeted formalisation of the majority's corruption-specific
application of section 7(2), not a universal institutional template. The
State retains a choice among reasonable forms; adequacy and independence
remain evaluative legal questions. The full majority/minority reasoning and
later treatment are not claimed to be exhaustively modelled.


## Helen Suzman Foundation v President (2014) ZACC 32

The main judgment is modelled separately from the earlier *Glenister* majority
holding. It held that the DPCI need not be absolutely independent; the
constitutional standard is adequate structural and operational independence.
The fact that the DPCI is located within SAPS, or is subject to ministerial
oversight, is not by itself disqualifying. The statutory autonomy-protecting
features remain decisive.

`HSFInstitutionalIndependenceAssessment.majorityAdequate` records the
adequacy criterion separately from absolute independence, location and
ministerial oversight. Its existential theorems establish that the model
does not treat absolute independence, SAPS location or ministerial oversight
as automatic prerequisites or bars:

- `hsf_adequate_independence_does_not_require_absolute`
- `hsf_saps_location_not_per_se_disqualifying`
- `hsf_ministerial_oversight_not_per_se_disqualifying`

These are abstract non-disqualification propositions, not a finding that
the actual DPCI satisfies the standard. Cameron J's separate concurrence
disagreed with the main judgment on the National Head's appointment; that
reasoning is expressly recorded as separate and is not attributed to the
majority.


## Section 36(1): relevance of the enumerated limitation factors

The limitation model has been corrected to follow the constitutional wording
"taking into account all relevant factors, including—". The five factors in
`section36Factors` remain an exact enumeration of paragraphs (a)–(e), but
they are not treated as five mandatory independent hurdles in every case.
`LimitationFactor.otherRelevantFactor` preserves the open-ended character
of "including". Each assessment records its relevant factors and must account
for every factor identified as relevant.

- `section36_no_justification_when_a_relevant_factor_is_omitted` proves that
  a factor identified as relevant cannot be omitted.
- `section36_irrelevant_listed_factor_need_not_be_taken_into_account`
  constructs a valid abstract assessment in which a listed factor is
  determined irrelevant and is not counted as a mandatory hurdle.

The relevance determination and the ultimate proportionality conclusion
remain evaluative inputs; the formal model does not decide them for a real
limitation case.


The section 9(5) listed-ground presumption is now connected to the claim
model rather than remaining an isolated status record.
`ListedGroundDiscrimination.toClaim` carries the listed ground, actor and
mode into `DiscriminationClaim`, with the rebuttable presumption supplying
the unfairness premise. Theorem
`section9_five_listed_ground_presumption_flows_into_claim` proves that the
resulting prohibition is exactly the presumption's discrimination-plus-
unrebutted-unfairness condition. The listed-ground type prevents this
presumption from being silently extended to the open-ended other-ground
category.


## Law Society of South Africa v President (2018) ZACC 51

The Mogoeng CJ majority's section 231(1) holding is represented by
`Section231SignatureAssessment.constitutionallyPermissible`. It separates
the executive's authority to negotiate and sign from the constitutional
constraints on exercising that authority. A signature may not undermine a
pre-existing access-to-justice right secured by the Constitution and a
binding international agreement while those protections remain in force;
international and constitutional obligations must be considered.

The proof anchors are:

- `section231_no_signature_undermining_existing_access_right`
- `section231_signature_requires_constitutional_and_international_consideration`

This is not a model of the whole SADC Tribunal dispute or of section 231(2)'s
parliamentary approval process. Cameron and Froneman JJ's concurring reasons
are preserved as distinct reasoning rather than attributed to the majority.


## Mazibuko: section 27 water-policy reasonableness

The *Mazibuko* model now separates the State's water-policy assessment from
the judicial-role holdings. `MazibukoWaterPolicyAssessment.reasonable`
records available resources, progressive realisation, reasonable measures
and contextual evaluation. The Court's refusal to prescribe a universal
water quantity and its restraint against substituting a preferred policy
are recorded separately in `MazibukoJudicialReviewApproach`.

Proof anchors:

- `mazibuko_water_policy_requires_progressive_realisation`
- `mazibuko_water_policy_requires_available_resources`
- `mazibuko_reasonableness_review_does_not_substitute_preferred_policy`
- `mazibuko_judgment_does_not_set_universal_fixed_water_quantity`

This is a bounded representation of the majority judgment, not a universal
numerical standard for water access. The actual reasonableness of a policy
remains dependent on its evidence, context and current circumstances.


The parallel detailed-rights module now distinguishes the institution's
structural/operational independence and protection from undue interference
from the State's section 7(2) reasonableness and international-law assessment,
and from the judicial principle that the State retains a choice among
reasonable institutional designs. Additional theorem anchors are
`glenister_anti_corruption_body_requires_structural_and_operational_independence`,
`glenister_anti_corruption_body_requires_protection_from_undue_interference`,
`glenister_state_duty_requires_reasonable_effective_measures`,
`glenister_state_duty_considers_international_law` and
`glenister_state_retains_reasonable_institutional_design_choice`.
Secure tenure, resources and investigative capacity remain recorded
institutional features for contextual evaluation rather than universal
conjunctive prerequisites.


## CCT 269/25: separate NCOP majority and minority judgments

The 2026 consolidated judgment in *Board of Healthcare Funders* / *Premier
of the Western Cape* [2026] ZACC 44 is now modelled as two distinct analyses.
The BHF CCT 251/25 unanimous judgment remains represented by
`ParliamentaryParticipationInformationAssessment`. The Premier CCT 269/25
split is separately recorded:

- `PremierNCOPMajorityAssessment.reasonable` models Kollapen J's majority:
  a holistic assessment; meaningful consideration of provincial concerns;
  the Gauteng report's absence and the late formal Western Cape mandate are
  not automatically fatal where the substance of those concerns reached the
  NCOP in time; and Parliament need not adopt every submission.
- `PremierNCOPMinorityAssessment.unreasonable` models Majiedt J's first
  judgment: the NHI Act's importance and impact require commensurate
  procedural care, and the three cumulative defects were the absence of
  deliberation on provincial amendments, the missing Gauteng report, and
  Western Cape inputs arriving too late to influence the decision.

The theorem anchors are
`premier_ncop_majority_requires_holistic_reasonableness`,
`premier_ncop_majority_requires_provincial_concerns_considered`,
`premier_ncop_majority_explains_missing_gauteng_report`,
`premier_ncop_majority_allows_holistic_assessment_despite_formal_defects`,
`premier_ncop_minority_identifies_three_cumulative_defects` and
`premier_ncop_minority_scales_procedural_care_to_impact`.

The two analyses are not collapsed. The majority's dismissal is the binding
outcome; the first judgment is preserved as minority reasoning. The model
records the competing standards and factual predicates but does not
re-adjudicate the evidential record or claim the minority's reasoning is the
Court's holding.


Section 15(1) source-catalogue traceability is checked by `section15_every_included_freedom_is_universally_held` and `section15_freedom_catalogue_is_duplicate_free` in `SouthAfricaConstitution/Rights/Detailed.lean`.

- section36Factors
  - section36_has_five_enumerated_factors
    - LimitationAssessment.permitted
      - section36_no_justification_without_law_of_general_application
      - section36_no_justification_when_a_relevant_factor_is_omitted

The negative theorems establish that the encoded section 36(1) route cannot be satisfied without a law of general application or while an enumerated consideration is omitted. They do not decide whether a particular limitation is reasonable and justifiable on evidence.

### Section 38: appropriate relief

- Section38RemedyAssessment.appropriate
  - section38_appropriate_relief_must_protect_and_enforce
  - section38_no_appropriate_relief_without_constitutional_need

The Fose remedial principle is recorded as interpretive lineage from the interim Constitution's predecessor provision. The model requires a selected remedy to be necessary to protect and enforce the Constitution and tailored to the circumstances; it does not treat constitutional damages as automatic.

### Section 178: Judicial Service Commission alternates

- JudicialServiceCommissionDeputyAlternates.compliant
  - section178_seven_deputy_chief_justice_acts_when_required
  - section178_seven_deputy_sca_president_acts_when_required
- JudicialServiceCommissionAlternateAppointment.permitted
  - section178_eight_alternate_requires_same_manner_and_temporary_inability

Subsection (7)'s deputy substitutions are distinct from subsection (8)'s optional alternates. Subsection (8) appointments are limited to the member categories enumerated by the provision, made in the same manner as the original designation, and serve only during temporary inability for incapacity, absence from the Republic or another sufficient reason.

### Section 82: safekeeping of Acts

- ParliamentaryActSafekeeping.valid
  - section82_requires_constitutional_court_custody

The model records the correct constitutional custodian: after publication, the signed copy is entrusted to the Constitutional Court, and the signed copy is conclusive evidence of the Act's provisions.

### Section 204: defence civilian secretariat

- DefenceForceMandate.compliant
  - section204_secretariat_functions_under_responsible_cabinet_member

Compliance entails both establishment by national legislation and operation under the direction of the Cabinet member responsible for defence.

### Section 221(1A): FFC nominee-list participation

- FinancialAndFiscalCommissionComposition.valid
  - section221_oneA_requires_both_list_compilation_participation_routes

The proof exposes both statutory participation routes: Premiers and organised local government must participate in compilation of their respective nominee lists.

### First Amendment: Acting President oath and amnesty transition

- `Schedule2PresidentOath.valid`
  - `first_amendment_schedule2_item1_covers_acting_president`
- `ActingPresidentAuthority.valid`
  - `section90_four_previously_sworn_acting_president_does_not_repeat_oath`
- `Schedule6AmnestyDateCorrection.valid`
  - `first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994`

The model distinguishes the President's oath from the Acting President's Schedule 2 oath, records the authorised oath administrator and substantive commitments, proves the section 90(4) non-repetition rule within the same inter-election period, and preserves the Schedule 6 item 22(2) date correction for the former Constitution's National Unity and Reconciliation provisions.

### Section 159: municipal council continuity

- MunicipalCouncilContinuity.valid
  - section159_council_remains_competent_until_successor_declared

The continuity rule applies after dissolution or expiry unless the Council was dissolved following a section 139 intervention, and ends when the successor Council is declared elected.

### Constitution-conforming interpretation: *Hyundai*

- `ConstitutionConformingInterpretation.valid`
  - `hyundai_prefers_reasonably_available_constitutional_meaning`
  - `hyundai_conforming_interpretation_stays_within_textual_meaning`
  - `hyundai_reading_in_and_severance_are_post_invalidity_remedies`

The model distinguishes section 39(2) interpretation from section 172 remedies: a reasonably available Bill-of-Rights-consistent meaning is preferred, but the interpretation must remain within the text and not be unduly strained. Reading in and severance follow only after invalidity; they are not interpretive shortcuts.

### Property expropriation factors: *Du Toit*

- `PropertyExpropriation.permitted`
  - `expropriationConsidersEveryRelevantCompensationCircumstance`
  - `section25DoesNotRequireEveryListedFactorInEveryCase`

The model treats section 25(3)'s listed circumstances as open-ended and case-specific: each relevant circumstance must be considered, but the entire list is not mechanically peremptory in every expropriation. This is a bounded proposition model, not a complete compensation or expropriation doctrine.

### Public participation information: *Board of Healthcare Funders* (2026)

- `ParliamentaryParticipationInformationAssessment.valid`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`

The CCT 251/25 unanimous judgment requires information sufficient for meaningful engagement, assessed by reference to the subject matter and legislative importance/impact. It does not impose a universal requirement for perfect or finalised information, and it distinguishes procedural participation review from substantive rationality. This is not a factual conclusion about any Bill. The separate CCT 269/25 majority and minority reasons are not collapsed into this model.

### Public participation: *Doctors for Life*

- `AssemblyPublicParticipation.compliant`
  - `doctors_for_life_assembly_requires_meaningful_opportunity`
- `NCOPPublicParticipation.valid`
  - `doctors_for_life_ncop_requires_meaningful_opportunity`
- `ProvincialLegislatureOpennessAndPrivilege.valid`
  - `doctors_for_life_provincial_legislature_requires_meaningful_opportunity`

The three proofs expose the two-part minimum identified in *Doctors for Life*: a meaningful opportunity to participate and measures enabling the public to use it. The model does not encode all context-sensitive reasonableness factors, the complete manner-and-form doctrine, or the full judgment's subsequent treatment.

### Public participation information — *Board of Healthcare Funders* (CCT 251/25)

- `ParliamentaryParticipationInformationAssessment`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`
- `ParliamentarySubmissionResponseAssessment`
  - `bhf_received_public_submission_must_be_considered`
  - `bhf_parliament_not_bound_to_adopt_public_submissions`

The submission-response model is separate from the information-sufficiency assessment: Parliament must consider submissions received through a meaningful process, but is not obliged to adopt them. This avoids making non-adoption a condition of adequate information. It does not collapse the distinct, split CCT 269/25 judgment or its majority/minority reasoning into the unanimous ruling.

### Schedule 3: NCOP party-delegate allocation

- `ncopPartyDelegateEntitlement` computes the base entitlement using the constitutional quota formula.
- `ncopPartyDelegateSurplus` computes the residual quota.
- `NCOPResidualDelegateAllocation.valid` constrains residual allocation to the highest surplus, then the votes tie-break, and finally a democratic provincial-legislature determination if the tie persists.
- `ncop_party_delegate_formula_zero_if_no_party_seats` supplies a basic boundary-case proof.

The formula and tie-break structure are mapped; exhaustive electoral-law implementation and fact-specific allocation disputes remain outside this theorem chain.

### Sections 161 and 164: local-government legislative authority

- MunicipalCouncilPrivilegeFramework.authorised
  - section161_provincial_privileges_require_national_framework
- ResidualLocalGovernmentLegislation.authorisedPrescription
  - section164_provincial_residual_legislation_requires_framework

The section 164 theorem prevents the provincial route from being used outside the national legislative framework. The section 161 predicate likewise constrains provincial privileges/immunities legislation to that framework.

### Sections 230 and 230A: borrowing

- ProvincialLoan.valid
  - provincial_current_expenditure_loan_is_bridging_only
- MunicipalLoan.valid
  - municipal_current_expenditure_loan_is_bridging_only
  - municipal_future_council_commitment_is_limited_to_loan_security

The two constitutional provisions remain separate in the model and in the canonical clause register: section 230A has its own provision_ref and clause paths 1, 1.1, 1.2 and 2, while section 230 retains paths 1 and 2.

## 3. Trust and interpretation boundary

A theorem's proof term depends on its declaration type, definitions unfolded by the elaborator, imported constants and any assumptions in its context. The absence of custom axioms does not remove the legal-source assumptions encoded as propositions or structure fields. Most legal premises are deliberately represented as inputs; the kernel verifies consequences of those inputs, not their truth in a dispute.

The following remain open:

- exhaustive theorem-level dependency extraction and cycle/assumption analysis;
- identification of all declarations whose proof is definitional or merely restates its predicate;
- a machine-checked trace from each theorem premise to an authoritative constitutional clause or binding judgment;
- negative consistency coverage across all rights, institutional powers, emergency rules and amendment procedures;
- independent legal review of the source-to-model mapping.

## 4. Reproduction

Run python3 scripts/check-theorem-dependencies.py from lean/. CI checks the module import boundary and the selected theorem-chain anchors in this document. The check is deliberately described as a source-level map, not a full theorem dependency graph.


## Section 8(2): contextual horizontal application

The section 8(2) refinement in `Rights.lean` separates the contextual
applicability determination from the consequence for a private duty-bearer:

- `HorizontalDutyAssessment.compliant` requires consideration of both the
  nature of the right and the nature of the duty, and constrains any duty
  imposed to the identified extent of applicability.
- `section8_two_private_duty_confined_to_applicable_extent` extracts that
  bound from a compliant assessment.
- `section8_two_no_private_duty_outside_applicable_extent` proves the
  negative consequence where the right is not applicable to the identified
  extent.
- `section8_three_b_limiting_development_requires_section36` proves that a
  common-law rule limiting a right cannot be permitted without section 36(1)
  compliance.
- `section8_four_no_entitlement_without_both_compatibilities` and
  `section8_four_no_entitlement_without_entity_compatibility` reject a
  juristic-person entitlement extent that is incompatible with either the
  nature of the right or the nature of the entity.

This is a formal constraint on the shape of a section 8(2) conclusion. It
does not decide the evaluative question of applicability, and does not
collapse the distinct section 8(3) common-law development or section 8(4)
juristic-person entitlement inquiries into the same test.


## Section 9(3)–(5): discrimination

The equality model now distinguishes the constitutional prohibition's source
from its substantive elements:

- `DiscriminationClaim.prohibitionSource` maps State conduct to section
  9(3), and conduct by any other person to section 9(4).
- `DiscriminationClaim.prohibited` requires both an actual discrimination
  event and unfairness.
- `section9_no_prohibition_without_discrimination` and
  `section9_no_prohibition_without_unfairness` establish the corresponding
  negative consistency constraints.
- `ListedGroundDiscrimination` remains separately typed over the sixteen
  enumerated grounds, preserving section 9(5)'s rebuttable fairness
  presumption without extending it automatically to other grounds.

The model does not decide whether discrimination occurred or whether it was
unfair; those remain evidence- and context-dependent legal assessments.


CI now guards the section 8 and section 9 theorem names as source anchors,
including `section8_two_private_duty_confined_to_applicable_extent`,
`section8_three_b_limiting_development_requires_section36`,
`section8_four_no_entitlement_without_both_compatibilities`,
`section9_three_state_prohibition_source`,
`section9_four_person_prohibition_source`,
`section9_no_prohibition_without_discrimination` and
`section9_no_prohibition_without_unfairness`. This protects the documented
proof chain against accidental deletion or renaming; it does not prove that
the legal interpretation is exhaustive.


## Section 7(2): duty-specific discharge criteria

The section 7 model now separates the four forms of State obligation instead
of treating any generic positive measure as evidence of every positive duty:

- `Section7DutyContent.dischargeCriterion` selects the non-interference,
  protection, awareness/promotion or positive-realisation criterion according
  to the duty under review.
- `section7_respect_requires_noninterference_record`,
  `section7_protect_requires_protective_measures_record`,
  `section7_promote_requires_awareness_measures_record` and
  `section7_fulfil_requires_positive_measures_record` preserve those
  distinctions.
- `section7_applicable_duty_uses_its_own_criterion` requires recorded
  evidence for an applicable duty to entail the criterion selected for that
  duty.

The result is a typed proof obligation, not a conclusion that a duty applies
or has been discharged. The 108 right/duty cells still require contextual
legal analysis and, for discharge, evidence about actual State conduct.


## Sections 1 and 6: exhaustive enumerated catalogues

The root model now proves the structure of the section 1 founding-value list:
four groups with respective sizes 3, 2, 2 and 7; fourteen entries in total;
and no duplicate entry across groups. The guarded theorem anchors are
`section1_has_four_founding_value_groups`,
`section1_founding_value_group_sizes`,
`section1_founding_values_are_distinct` and
`section1_founding_value_count`.

For amended section 6(1), `official_languages_are_distinct` proves that the
twelve-entry list contains no duplicate language, and
`south_african_sign_language_is_official` proves the express inclusion of
South African Sign Language. These are exact catalogue proofs; they do not
decide the jurisprudential content of the founding values or the practical
adequacy of language measures.


## Glenister: section 7(2) and anti-corruption independence

The majority's holding in *Glenister v President* [2011] ZACC 6,
paragraphs 189–196, is represented by two deliberately separate records.
`GlenisterAntiCorruptionMechanism.constitutionallyAdequate` records the
institutional attributes: establishment, structural and operational autonomy,
and protection from undue political interference.
`GlenisterSection7Assessment.valid` records the State's reasonable/effective
measures and the interpretive requirement to consider international law.
The latter are assessment criteria, not fictional attributes of the agency.

The negative proof anchors are:

- `glenister_no_adequate_mechanism_without_establishment`
- `glenister_no_adequate_mechanism_without_structural_autonomy`
- `glenister_no_adequate_mechanism_without_operational_autonomy`
- `glenister_no_valid_assessment_without_reasonable_effective_measures`
- `glenister_no_valid_assessment_without_international_law_consideration`

This is a targeted formalisation of the majority's corruption-specific
application of section 7(2), not a universal institutional template. The
State retains a choice among reasonable forms; adequacy and independence
remain evaluative legal questions. The full majority/minority reasoning and
later treatment are not claimed to be exhaustively modelled.


## Helen Suzman Foundation v President (2014) ZACC 32

The main judgment is modelled separately from the earlier *Glenister* majority
holding. It held that the DPCI need not be absolutely independent; the
constitutional standard is adequate structural and operational independence.
The fact that the DPCI is located within SAPS, or is subject to ministerial
oversight, is not by itself disqualifying. The statutory autonomy-protecting
features remain decisive.

`HSFInstitutionalIndependenceAssessment.majorityAdequate` records the
adequacy criterion separately from absolute independence, location and
ministerial oversight. Its existential theorems establish that the model
does not treat absolute independence, SAPS location or ministerial oversight
as automatic prerequisites or bars:

- `hsf_adequate_independence_does_not_require_absolute`
- `hsf_saps_location_not_per_se_disqualifying`
- `hsf_ministerial_oversight_not_per_se_disqualifying`

These are abstract non-disqualification propositions, not a finding that
the actual DPCI satisfies the standard. Cameron J's separate concurrence
disagreed with the main judgment on the National Head's appointment; that
reasoning is expressly recorded as separate and is not attributed to the
majority.


## Section 36(1): relevance of the enumerated limitation factors

The limitation model has been corrected to follow the constitutional wording
"taking into account all relevant factors, including—". The five factors in
`section36Factors` remain an exact enumeration of paragraphs (a)–(e), but
they are not treated as five mandatory independent hurdles in every case.
`LimitationFactor.otherRelevantFactor` preserves the open-ended character
of "including". Each assessment records its relevant factors and must account
for every factor identified as relevant.

- `section36_no_justification_when_a_relevant_factor_is_omitted` proves that
  a factor identified as relevant cannot be omitted.
- `section36_irrelevant_listed_factor_need_not_be_taken_into_account`
  constructs a valid abstract assessment in which a listed factor is
  determined irrelevant and is not counted as a mandatory hurdle.

The relevance determination and the ultimate proportionality conclusion
remain evaluative inputs; the formal model does not decide them for a real
limitation case.


The section 9(5) listed-ground presumption is now connected to the claim
model rather than remaining an isolated status record.
`ListedGroundDiscrimination.toClaim` carries the listed ground, actor and
mode into `DiscriminationClaim`, with the rebuttable presumption supplying
the unfairness premise. Theorem
`section9_five_listed_ground_presumption_flows_into_claim` proves that the
resulting prohibition is exactly the presumption's discrimination-plus-
unrebutted-unfairness condition. The listed-ground type prevents this
presumption from being silently extended to the open-ended other-ground
category.


## Law Society of South Africa v President (2018) ZACC 51

The Mogoeng CJ majority's section 231(1) holding is represented by
`Section231SignatureAssessment.constitutionallyPermissible`. It separates
the executive's authority to negotiate and sign from the constitutional
constraints on exercising that authority. A signature may not undermine a
pre-existing access-to-justice right secured by the Constitution and a
binding international agreement while those protections remain in force;
international and constitutional obligations must be considered.

The proof anchors are:

- `section231_no_signature_undermining_existing_access_right`
- `section231_signature_requires_constitutional_and_international_consideration`

This is not a model of the whole SADC Tribunal dispute or of section 231(2)'s
parliamentary approval process. Cameron and Froneman JJ's concurring reasons
are preserved as distinct reasoning rather than attributed to the majority.


## Mazibuko: section 27 water-policy reasonableness

The *Mazibuko* model now separates the State's water-policy assessment from
the judicial-role holdings. `MazibukoWaterPolicyAssessment.reasonable`
records available resources, progressive realisation, reasonable measures
and contextual evaluation. The Court's refusal to prescribe a universal
water quantity and its restraint against substituting a preferred policy
are recorded separately in `MazibukoJudicialReviewApproach`.

Proof anchors:

- `mazibuko_water_policy_requires_progressive_realisation`
- `mazibuko_water_policy_requires_available_resources`
- `mazibuko_reasonableness_review_does_not_substitute_preferred_policy`
- `mazibuko_judgment_does_not_set_universal_fixed_water_quantity`

This is a bounded representation of the majority judgment, not a universal
numerical standard for water access. The actual reasonableness of a policy
remains dependent on its evidence, context and current circumstances.


The parallel detailed-rights module now distinguishes the institution's
structural/operational independence and protection from undue interference
from the State's section 7(2) reasonableness and international-law assessment,
and from the judicial principle that the State retains a choice among
reasonable institutional designs. Additional theorem anchors are
`glenister_anti_corruption_body_requires_structural_and_operational_independence`,
`glenister_anti_corruption_body_requires_protection_from_undue_interference`,
`glenister_state_duty_requires_reasonable_effective_measures`,
`glenister_state_duty_considers_international_law` and
`glenister_state_retains_reasonable_institutional_design_choice`.
Secure tenure, resources and investigative capacity remain recorded
institutional features for contextual evaluation rather than universal
conjunctive prerequisites.


## CCT 269/25: separate NCOP majority and minority judgments

The 2026 consolidated judgment in *Board of Healthcare Funders* / *Premier
of the Western Cape* [2026] ZACC 44 is now modelled as two distinct analyses.
The BHF CCT 251/25 unanimous judgment remains represented by
`ParliamentaryParticipationInformationAssessment`. The Premier CCT 269/25
split is separately recorded:

- `PremierNCOPMajorityAssessment.reasonable` models Kollapen J's majority:
  a holistic assessment; meaningful consideration of provincial concerns;
  the Gauteng report's absence and the late formal Western Cape mandate are
  not automatically fatal where the substance of those concerns reached the
  NCOP in time; and Parliament need not adopt every submission.
- `PremierNCOPMinorityAssessment.unreasonable` models Majiedt J's first
  judgment: the NHI Act's importance and impact require commensurate
  procedural care, and the three cumulative defects were the absence of
  deliberation on provincial amendments, the missing Gauteng report, and
  Western Cape inputs arriving too late to influence the decision.

The theorem anchors are
`premier_ncop_majority_requires_holistic_reasonableness`,
`premier_ncop_majority_requires_provincial_concerns_considered`,
`premier_ncop_majority_explains_missing_gauteng_report`,
`premier_ncop_majority_allows_holistic_assessment_despite_formal_defects`,
`premier_ncop_minority_identifies_three_cumulative_defects` and
`premier_ncop_minority_scales_procedural_care_to_impact`.

The two analyses are not collapsed. The majority's dismissal is the binding
outcome; the first judgment is preserved as minority reasoning. The model
records the competing standards and factual predicates but does not
re-adjudicate the evidential record or claim the minority's reasoning is the
Court's holding.


Section 15(1) source-catalogue traceability is checked by `section15_every_included_freedom_is_universally_held` and `section15_freedom_catalogue_is_duplicate_free` in `SouthAfricaConstitution/Rights/Detailed.lean`.


## Section 9(5): listed-ground discrimination and ground-scoped fairness

The multi-ground model is `Section9FiveGroundClaim`. Each pleaded
listed ground has exactly one corresponding `Section9FiveGroundAssessment`.
Its discrimination conclusion is derived from the matching
`HarksenGroundAssessment`, rather than supplied as an independent
Boolean. `presumedUnfairOn` requires discrimination on that same ground
and the absence of an established fairness finding for that ground.
`presumedUnfair` aggregates only those ground-specific presumptions.

The proof anchors are:

- `section9_5_each_pleaded_ground_has_matching_assessment`
- `section9_5_presumption_requires_same_ground_discrimination`
- `section9_5_fairness_rebuts_only_its_own_ground`
- `section9_5_fairness_on_one_ground_does_not_transfer_to_another`

This preserves the distinction between discrimination and unfairness:
Section 9(5) does not create discrimination; it changes the unfairness
position only after listed-ground discrimination is established. An
unlisted ground cannot enter this listed-ground presumption type and remains
subject to the separate Harksen analogous-ground and claimant-unfairness
route. The older `Section9FiveListedGroundDiscrimination` record remains
a single-event compatibility abstraction; the ground-scoped claim is the
multi-ground model. These declarations formalise logical structure, not
evidence, factual causation, the substantive fairness merits, or a judicial
finding in an actual dispute.
## Section 9(3)–(5): integrated per-ground prohibition route

`Section9IntegratedClaim` joins the ground-specific Harksen assessment to the operative prohibition routes without collapsing their distinct legal burdens. Each ground is assessed independently. For a listed ground, unfairness follows the Section 9(5) route only after discrimination is established and fairness has not been established. For an unlisted ground, the claimant must separately establish unfairness; listed-ground fairness presumptions do not substitute for that burden. The actor's State status and Section 9(4) person status remain independent route inputs, so both routes may apply concurrently.

Proof anchors:

- `section9_integrated_listed_ground_uses_section9_five_presumption`
- `section9_integrated_unlisted_ground_keeps_claimant_burden`
- `section9_integrated_unlisted_ground_not_rebutted_by_listed_fairness`
- `section9_integrated_claim_requires_actor_route`
- `section9_integrated_prohibition_preserves_ground_specific_unfairness`

This is a formal structural model. It does not establish facts, causation, substantive fairness, horizontal applicability in a particular dispute, or the correctness of an actor classification.

### Compatibility boundary: legacy subsection wrappers

`Section9ThreeStateClaim` and `Section9FourPersonClaim` remain coarse-grained compatibility views. Their claim-level unfairness/discrimination propositions do not encode same-ground correspondence and must not be used to infer ground-sensitive multi-ground outcomes. `Section9IntegratedClaim` is the canonical ground-sensitive abstraction for that reasoning. Its route predicates are explicit and independent: `hasStateProhibitionRoute` and `hasSection9FourProhibitionRoute`. The overlap theorem establishes that both can hold for the same actor classification. The additional listed-ground fairness theorem confirms that established fairness defeats that ground's Section 9(5) unfairness presumption.


### Migration audit — legacy subsection wrappers (23 December 2026)

The legacy wrappers were inspected against the integrated claim's required data and invariants. Neither admits a semantics-preserving total conversion as currently defined:

- `Section9ThreeStateClaim` has an affected person, ground list, exact Harksen assessment correspondence and a claim-level unfairness proposition. It has no discriminator value or `DiscriminationActor` record. The integrated type requires both. More importantly, its free-standing `unfair` proposition cannot be assigned to any particular ground assessment without adding a new ground-indexed premise. Supplying an arbitrary actor/discriminator or copying `unfair` to every ground would invent facts or strengthen/weaken the claim.
- `Section9FourPersonClaim` has discriminator and target values and a ground list, but no actor-capacity classification, no Harksen assessment list, and independent claim-level `discriminationOccurred`/`unfair` propositions. Exact ground mapping alone cannot prove that the old discrimination proposition is equivalent to any assessment-derived discrimination conclusion, nor can the old unfairness proposition be assigned to the same ground.

Accordingly, no implicit or total adapter is sound. The wrappers remain source-compatible legacy views and are not canonical for multi-ground outcomes. A future migration should introduce clause-specific grounded records (or require explicit caller-supplied evidence/assessment correspondence) and prove one-way preservation theorems before replacing existing constructors. The Section 9(3) and Section 9(4) statutory routes must remain separately visible; the generic integrated claim's route disjunction must not erase their clause-specific scope.

This is a structural type audit, not a conclusion about the legal meaning of "State", "person", or the evidential burdens in a particular case.


## Section 9: actor-bound clause-specific claim layer (23 December 2026)

Added `Section9ActorBoundGroundedClaim`. Unlike the earlier generic integrated claim, this record stores one explicit discriminatorActor classification as part of the case-specific claim. It does not carry a free-standing classification function over every person; only the classification relevant to the identified discriminator is represented.

Added distinct `Section9ThreeGroundedClaim` and `Section9FourGroundedClaim` wrappers. Each requires its own route proof. Both reuse the same per-ground Harksen/fairness assessments, while their prohibited predicates remain route-specific. The shared unfair-discrimination condition still requires one and the same assessment to establish discrimination and unfairness.

Proof anchors:
- `section9_3_grounded_claim_uses_discriminator_actor`
- `section9_3_grounded_prohibition_requires_ground_specific_unfair_discrimination`
- `section9_4_grounded_claim_uses_discriminator_actor`
- `section9_4_grounded_prohibition_requires_ground_specific_unfair_discrimination`
- `section9_grounded_routes_remain_independent`
- `section9_grounded_no_state_route_no_section9_three_prohibition`
- `section9_grounded_no_person_route_no_section9_four_prohibition`

This is an additional grounded claim layer, not a silent rewrite of the legacy wrappers or the earlier integrated abstraction. The actor-classification function is an explicit legal input; the model does not determine whether a real actor is the State or a person for subsection (4). Nor does this layer decide evidential sufficiency, horizontal applicability, or substantive unfairness. The section-specific wrappers are the preferred representation for new Section 9(3) and 9(4) claims; the generic integrated type remains useful for comparative route reasoning but does not itself bind actor classification to discriminator identity.


### Section 9(4) and section 8(2): actor classification and horizontal extent (23 December 2026)

Refined the actor-bound record: Section9ActorBoundGroundedClaim now stores a single discriminatorActor : DiscriminationActor alongside the discriminator identity. This avoids representing a whole-person classification function when the claim needs only the classification of the named discriminator. The generic Section9IntegratedClaim remains unchanged and is still explicitly non-canonical for actor identity binding.

The section 9(4) person route and section 8(2) horizontal applicability are now separate predicates. prohibitedOnPersonRoute expresses the section 9(4) route and same-ground unfair-discrimination condition. enforceableOnPersonRoute additionally requires the actor's case-specific section8TwoHorizontalApplicability finding. This avoids treating natural/juristic person status as sufficient to prove that a particular right binds that actor to a particular extent, while also avoiding silently making section 8(2) a universal extra element of the section 9(4) prohibition definition.

New proof anchors:
- section9_four_person_status_does_not_entail_section8_two_applicability
- section9_four_prohibition_route_is_distinct_from_section8_two_extent

This is a structural separation, not a determination of horizontal applicability in any particular dispute. The section 8(2) conclusion remains a case-specific legal assessment informed by the nature of the right and the nature of the duty it imposes. No Section 9 clause audit status is promoted.


### Harksen: integrated unspecified-ground assessment (23 December 2026)

Added HarksenUnspecifiedGroundIntegratedAssessment as a ground-specific composition of the objective threshold for an unspecified ground and the separate claimant-borne unfairness assessment. Its discriminationAssessmentMatches invariant ties the unfairness record's discrimination proposition to the actual HarksenGroundAssessment result. The support predicate requires the qualifying discrimination finding, consideration of impact on the complainant and similarly situated persons, and claimant-established unfairness.

Proof anchors:
- harksen_unlisted_integrated_assessment_requires_qualifying_ground
- harksen_unlisted_integrated_assessment_uses_same_discrimination_finding
- harksen_unlisted_integrated_assessment_preserves_claimant_burden

Boundary: this is a new compositional assessment type. The older Section9IntegratedGroundAssessment still has a free-standing unlistedGroundUnfairnessEstablished proposition; the new type has not yet been threaded through the actor-bound claim's assessment list. That migration is deliberately outstanding rather than silently claimed complete.

## Section 9 evidence-bearing Harksen path (23 December 2026)

The newer `Section9EvidenceGroundAssessment` and
`Section9EvidenceActorBoundClaim` provide the evidence-bearing path for
ground-specific unfair-discrimination claims. They are deliberately distinct
from the earlier `Section9IntegratedGroundAssessment` and
`Section9ActorBoundGroundedClaim`, which remain compatibility views.

- Listed grounds retain the section 9(5) route: discrimination plus absence
  of established fairness. The new representation does not require an
  unlisted-ground assessment for listed grounds.
- An unlisted ground can establish unfairness only where an
  `HarksenUnspecifiedGroundIntegratedAssessment` is present, its
  `groundAssessment` is exactly the same Harksen assessment as the parent
  ground record, and its impact-consideration and claimant-borne unfairness
  propositions both hold.
- The evidence-bearing actor-bound claim derives its prohibition routes from
  those assessments and keeps section 8(2) horizontal applicability separate
  from section 9(4) person status.

Proof anchors:
`section9_evidence_unlisted_requires_same_harksen_assessment`,
`section9_evidence_unlisted_requires_claimant_borne_unfairness`,
`section9_evidence_listed_fairness_rebuts_presumption`,
`section9_evidence_unlisted_without_assessment_not_unfair`,
`section9_evidence_claim_no_state_route_no_state_prohibition`, and
`section9_evidence_claim_person_route_requires_section8_two_extent`.

This is a formal structure and proof-boundary improvement, not a finding
that any real-world ground, impact, unfairness, actor status or remedy has
been established. The older compatibility structures have not yet been
removed or migrated; downstream callers should migrate to the evidence-bearing
claim type before the old path is retired.

## Section 9 wrapper migration (23 December 2026)

The clause-specific `Section9ThreeGroundedClaim` and
`Section9FourGroundedClaim` wrappers now consume
`Section9EvidenceActorBoundClaim`, rather than the earlier
`Section9ActorBoundGroundedClaim`. This migrates the clause-specific
prohibition paths to evidence-bearing per-ground assessments.

Additional invariants:
- `section9_evidence_claim_ground_specificity` makes the ground-specific
  decomposition explicit: a claim-level unfair-discrimination finding exists
  exactly when some individual ground assessment supplies discrimination and
  unfairness for that same ground.
- `section9_3_evidence_wrapper_requires_state_route` and
  `section9_4_evidence_wrapper_requires_person_route` preserve the distinct
  actor routes at the clause wrappers.
- The section 8(2) horizontal-applicability predicate remains independent of
  section 9(4) person status.

The superseded `Section9ActorBoundGroundedClaim` has been retired after its two remaining theorem consumers were migrated to `Section9EvidenceActorBoundClaim`. The coarser `Section9IntegratedGroundAssessment` / `Section9IntegratedClaim` model remains as a historical compatibility abstraction with its own proof anchors; the evidence-bearing clause wrappers and section 8(2) route theorems do not consume it. The legacy `Section9ThreeStateClaim` and `Section9FourPersonClaim` remain separate compatibility views because no semantics-preserving total adapter exists from their current fields.

### Missing-evidence and cross-ground boundaries

Added explicit negative-boundary anchors:
- `harksen_unlisted_missing_impact_consideration_blocks_unfairness`
- `harksen_unlisted_missing_claimant_finding_blocks_unfairness`
- `section9_evidence_other_ground_fairness_is_independent`

The first two prevent an unlisted-ground unfairness conclusion when either
impact consideration or the complainant's affirmative unfairness finding is
absent. The third demonstrates that an unfairness proposition for one assessment and a fairness proposition for a distinct assessment can coexist. It is a logical independence property of the model, not a finding that either ground is established on real-world facts.


## Section 9 migration verification and external consumer audit (23 December 2026)

The clause-specific Section 9(3) and 9(4) wrappers now consume `Section9EvidenceActorBoundClaim`; they no longer depend on `Section9ActorBoundGroundedClaim` or the coarse-grained `Section9IntegratedGroundAssessment` path. The latter structures remain inside `Rights.lean` as compatibility representations and retain their existing theorem anchors.

A repository-wide scan enumerated all 17 Lean source files and searched the 16 other Lean modules for references to the old actor-bound/integrated claim types and the migrated wrappers. No external Lean-module consumers were found. This does not establish that the old declarations are unused within `Rights.lean`; internal retirement remains a separate API/declaration audit.

The declaration-order correction and comment repair are verified by full Lean CI on commit `8b713c263e16c44b0ad71736b4f0de1783cd5ecc`, workflow [51260098765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260098765). All 37 build jobs and configured repository guards passed, including this dependency guard. Section 9 clause statuses remain PARTIAL / HISTORICAL_SOURCE_ONLY; compilation is not legal acceptance.


The dependency guard additionally checks that each evidence-bearing clause wrapper is declared before theorem signatures that consume it, and that both wrappers' `claim` field uses `Section9EvidenceActorBoundClaim`. This is a source-order/type-boundary regression check, not a substitute for Lean compilation.


## Section 9 internal declaration retirement

The duplicate `Section9ActorBoundGroundedClaim` type has been removed. Its two remaining section 8(2) theorem consumers now use `Section9EvidenceActorBoundClaim`. The dependency guard checks both signatures and rejects reintroduction of the retired type. The older `Section9IntegratedGroundAssessment` and `Section9IntegratedClaim` remain solely as historical coarse-grained compatibility abstractions; they are not the canonical evidence-bearing path.


The cleanup and guard changes passed full Lean CI on commit `b4b312fc9bb0277f38eb11765895035878ac66a6` ([workflow 51261062863](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261062863)). The superseded actor-bound type is absent; the two retained section 8(2) theorem anchors consume the evidence-bearing claim. The older integrated claim/assessment declarations are documented in source as historical compatibility abstractions. Deployment pre-check succeeded; the deployment job was skipped.


The source comments were corrected and compiled on `de878a2a7a55551e4e7a34e22071242e6c45d9b0`; full Lean CI passed in [workflow 51261225108](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261225108). The evidence-bearing claim is the canonical clause-wrapper path; the integrated model is historical compatibility only.


## Section 12 — section 37(5) protected-extent mapping

The detailed section 12 model maps only three component guarantees to the section 37(5) non-derogable extent register: section 12(1)(d) freedom from torture; section 12(1)(e) freedom from cruel, inhuman or degrading treatment or punishment; and section 12(2)(c) no medical or scientific experiment without informed consent. The remaining section 12 components map to no non-derogable extent in this model.

Proof anchors:
- `section12_non_derogable_extent_catalogue_has_three_entries`
- `section12_non_derogable_extent_catalogue_is_duplicate_free`
- `section12_freedom_security_non_derogable_mapping_is_exact`
- `section12_integrity_non_derogable_mapping_is_exact`
- `section12_non_derogable_extents_are_section37_protected`

The dependency guard requires all five anchors. This formalises the cross-reference between section 12 and the section 37(5) table only; it does not elevate the section 12 clause audit from PARTIAL / HISTORICAL_SOURCE_ONLY or settle interpretation and limitations doctrine.


Verification note: the audit/queue trace mismatch discovered on the first Section 12 integration run was corrected by synchronising the three affected remediation-queue rows. The clause-remediation guard remains exact. Full Lean CI passed on commit `357563d483d1e2e7f388090cd455e4666ae1d2cd` ([workflow 51262231743](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51262231743)).


## Section 12(1)(c) — violence source, actor route and positive State protection

The clause-specific model separates (1) the source of violence, (2) the
constitutional route binding the actor alleged to have inflicted it, and
(3) a State protective-duty assessment where violence is committed by a
third party. Public institutional binding is represented through section
8(1); private natural/juristic-person binding requires an express,
right-specific section 8(2) applicability determination. Actor capacities
are independent rather than mutually exclusive.

The positive State-protection assessment keeps knowledge or reasonable
foreseeability, available protective measures, measures taken, the
constitutional duty, breach, and delictual wrongfulness, negligence and
causation as distinct inputs/findings. It proves both that private violence
can be the subject of a positive State-protection assessment and that the
mere occurrence of private violence does not, by itself, establish a State
duty or breach. The latter is a modelling boundary, not a legal test for
when the duty arises.

Proof anchors:
- `section12_violence_actor_route_requires_relevant_binding_route`
- `section12_positive_state_duty_is_separate_from_private_violence`
- `section12_positive_state_duty_can_address_private_violence`
- `section12_delictual_route_keeps_liability_elements_distinct`

Authority review is recorded in `lean/SECTION12_VIOLENCE_AUTHORITY_REVIEW.md`.
The model does not decide a case-specific duty, breach, negligence,
causation, remedy, horizontal extent or statutory route. Section 12(1)(c)
remains PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 12(1)(a)–(b) — deprivation of freedom and detention without trial

The clause-specific assessment for section 12(1)(a) separates substantive
and procedural facets. The substantive record retains objectively
determinable purpose, rational connection and just cause; procedural fairness
is a distinct conjunctive facet. The model proves that substantive
justification alone is insufficient. It does not decide the evidential or
doctrinal threshold on particular facts.

Section 12(1)(b) is modelled separately. The presence of pre-trial custody
and pending criminal proceedings does not, by itself, classify detention as
detention without trial. The model retains the legal characterisation,
judicial oversight and section 35 safeguards as separate assessment inputs.
This is not a conclusion that any particular remand detention is lawful.

Authority anchors: *Smit v Minister of Justice and Correctional Services*
[2020] ZACC 29 paras 99–102; *Lawyers for Human Rights v Minister of Home
Affairs* [2017] ZACC 22 paras 32–34; *De Klerk v Minister of Police* [2019]
ZACC 32 paras 62 and 130–160; *Zealand v Minister for Justice and
Constitutional Development* [2008] ZACC 3 paras 34–46.

Proof anchors:
- `section12_1a_justification_requires_substantive_and_procedural_facets`
- `section12_1a_substantive_justification_alone_is_insufficient`
- `section12_1b_pretrial_custody_is_not_automatically_detention_without_trial`

These records do not replace section 35(1), Criminal Procedure Act safeguards,
legality review, section 36 analysis, delictual remedies or fact-specific
evidential assessment. Both clause rows remain PARTIAL /
HISTORICAL_SOURCE_ONLY.
# Theorem and module dependency map

**Scope:** source-level dependency documentation, 18 December 2026.  
**Status:** module import graph and selected proof chains are documented; an exhaustive declaration-level dependency DAG has not yet been generated.

## 1. Module import graph

All substantive chapter modules import only Lean's standard library (Lean). The sole module-to-module import among the substantive modules is:

SouthAfricaConstitution.Rights
    ↑
SouthAfricaConstitution.Rights.Detailed

The root SouthAfricaConstitution.lean aggregator imports the modules below and makes them part of the default library target. The aggregator is not a logical premise for declarations inside those modules; it is the project-level compilation entry point.

| Module | Imports | Domain |
|---|---|---|
| Rights | Lean | Bill of Rights architecture, state duties, horizontal application, limitations, emergency framework |
| Rights.Detailed | Rights | Right-specific structures and detailed guarantees |
| Government | Lean | Co-operative government |
| Executive | Lean | President and national executive |
| Parliament | Lean | Legislative institutions, procedure, public participation and Acts |
| Provinces | Lean | Provincial government and legislatures |
| LocalGovernment | Lean | Municipal powers, duties and institutional rules |
| Judiciary | Lean | Courts, jurisdiction and judicial administration |
| Chapter9 | Lean | Chapter 9 institutions |
| PublicAdministration | Lean | Public administration and public service |
| SecurityServices | Lean | Defence, police and intelligence |
| TraditionalLeadership | Lean | Traditional leadership |
| Finance | Lean | Public finance, FFC, Reserve Bank and borrowing |
| GeneralProvisions | Lean | International law, definitions, transition and commencement |
| Schedules | Lean | Constitutional schedules and transitional provisions |
| Interpretation | Lean | Interpretation principles and source-linked authority framework |

There are no cross-chapter imports between the listed domain modules. This limits accidental logical coupling: a theorem in one chapter cannot silently acquire a premise from another chapter merely because the root aggregator imports both.

## 2. Selected theorem dependency chains

These are source-level chains, not a machine-extracted exhaustive proof DAG.

### Section 7(2): duty matrix coverage

- Right × StateDuty
  - allSection7RightDutyPairs
    - section7_right_duty_matrix_has_108_cells
    - section7_right_duty_pairs_are_distinct
- RightDutyAssessmentBasis.recorded
  - RightDutyAssessment.compliant
    - section7_no_compliance_if_applicable_duty_undischarged
    - Section7DutyMatrix.complete
      - completeSection7MatrixHasExactly108UniqueAssessments

`StateDuty.polarity` is the bounded proposition linked to *Sonke Gender Justice* (paras 40–41): respect is negative, while protect, promote and fulfil are positive duties. This does not complete the right-specific application or assessment of any of the 108 cells.

The first chain proves the domain contains 108 distinct right/duty pairs. The second states what a completed assessment must contain: traceable authority, evidence, reasoning, an explicit applicability premise, discharge where applicable, complete coverage and no duplicate pair. It does not itself supply those legal or factual premises.

### First Amendment: deemed commencement and Schedule 6 amnesty date

- `FirstAmendmentCommencement.valid`
  - `first_amendment_deemed_effective_before_gazette_publication`
- `Schedule6AmnestyDateCorrection.valid`
  - `first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994`

The model distinguishes Gazette publication on 29 August 1997 from the Act's express deemed-effective date of 4 February 1997. The Schedule 6 item 22(2) correction is separately proved as a contextual reading of the previous Constitution's National Unity and Reconciliation provisions. This closes that bounded First Amendment chronology/model gap; it does not complete the replay of the other seventeen instruments.

### Schedule 1: national flag geometry

- FlagGeometry.valid
  - schedule1_flag_valid_requires_rectangularity
  - schedule1_flag_valid_requires_hoist_corner_y_start

The model records the 3:2 rectangle, the one-fifth green Y-band, one-fifteenth edging, one-third upper/lower bands, the Y-band's hoist-corner-to-centre-to-fly path, and the specified colours and edging. It is an exact ratio specification rather than a pixel or raster rendering.

### Section 30: language and cultural participation

- LanguageAndCultureRight.guaranteed
  - section30_language_claim_does_not_require_cultural_participation
  - section30_cultural_claim_does_not_require_language_use

The model separates the right to use a language of choice from the right to participate in the cultural life of one's choice; each retains the express consistency-with-the-Bill-of-Rights qualification.

### Section 25: expropriation compensation — *Du Toit*

- `PropertyExpropriation.relevantCircumstances`
  - `expropriationConsidersEveryRelevantCompensationCircumstance`
  - `section25DoesNotRequireEveryListedFactorInEveryCase`

This bounded proposition treats the section 25(3) list as open-ended and each listed factor as relevant only where applicable; it does not encode the full equitable-compensation doctrine or fact-specific valuation.

### Section 26: housing programme — *Grootboom*

- `GrootboomHousingProgramme.compliant`
  - `grootboom_reasonable_housing_programme_must_include_crisis_relief`
  - `grootboom_housing_programme_covers_all_time_horizons`

This is a bounded extraction of *Grootboom* paragraphs 42–44 and 52 and order paragraph 99: comprehensive and coordinated measures, reasonable design and implementation, balanced time horizons and relief for people in desperate need. It does not determine case-specific reasonableness or available resources.

### Section 27: health programme — *Treatment Action Campaign (No 2)*

- `TACMotherToChildTransmissionProgramme.compliant`
  - `tac_mother_to_child_programme_must_allow_medically_indicated_treatment`
  - `tac_programme_includes_counselling_testing_and_training`

This is limited to the mother-to-child HIV transmission programme in order paragraph 135: counselling, testing, risk-reduction advice, medically indicated treatment, clinical judgement and counsellor training. It is not a general clinical protocol or complete section 27 doctrine.

### Section 7(2): conditional evidence inference

- `Section7DutyEvidenceAssessment` separates the applicability proposition and evidential premise from the evidence-soundness implication.
- `section7_applicable_duty_evidence_supports_its_own_criterion` proves only that, if applicability and the stated evidential premise are independently established, the evidence supports the criterion assigned to that duty.
- It does not establish that the duty applies, that evidence exists or is sufficient, or that the State has discharged/breached the duty. All 108 right/duty cells remain unassessed.

### Sections 12, 14 and 16: included guarantees

- `section12_1_all_listed_protections_belong_to_freedom_and_security` and `section12_2_all_listed_guarantees_belong_to_bodily_and_psychological_integrity` map each listed guarantee to its textual umbrella right.
- `section14_every_included_protection_is_universally_held` and `section16_every_included_form_is_universally_held` connect the listed privacy and expression interests to universal person-level predicates.
- These are structural inclusion and holder-scope proofs; they do not make the lists exhaustive or settle the substantive doctrine.

### Sections 19–31: holder-scope and conditional models

- `section19_universal_electoral_model_instantiates_compact_record` links universal person/body electoral rights to the per-person/per-body record, including the adult-citizen/citizen relation.
- `section23_every_trade_union_has_collective_bargaining_right`, `section23_every_employers_organisation_has_collective_bargaining_right` and `section23_every_employer_has_collective_bargaining_right` prove the collective-bargaining entitlement separately for each of the three holder classes; all three anchors are now enforced by CI.
- `section25_universal_property_model_instantiates_compact_record`, `section26_everyone_has_right_to_access_adequate_housing` and `section27_every_person_has_core_access_rights` preserve universal holders and the distinct resource/measure duties.
- `section28_every_child_holds_each_listed_right`, `section29_everyone_has_basic_and_adult_basic_education_rights`, `section30_universal_model_instantiates_each_activity_right` and `section31_universal_model_instantiates_community_member_record` connect the respective right catalogues to their holder, activity and condition models.
- These theorems establish the stated model implications only. They do not prove current legal effect, factual compliance, statutory sufficiency or the resolution of open-textured constitutional standards.

### Sections 32–34: access and administrative justice

- `section32_everyone_may_access_state_held_information` and `section32_everyone_may_access_qualifying_third_party_information` preserve the two distinct information-holder limbs and their different thresholds.
- `section33_universal_model_instantiates_action_record` links a person/action-indexed model to the action-specific lawful, reasonable and procedurally fair guarantees; written reasons are separately triggered by adverse effect on rights.
- `section34_everyone_has_fair_public_hearing_for_legal_dispute` proves the universal holder/dispute rule for disputes capable of resolution by application of law.
- These structures do not decide the meaning of information, the substantive administrative-action tests, the appropriateness/independence of a particular tribunal, or case-specific remedies.

### Section 35: arrested, detained and accused holder classes

- `section35_arrested_and_detained_rights_partition_the_catalogue` proves the twelve arrest/detention categories split into six arrested-person rights and six detained-person rights.
- `section35_every_arrested_person_has_each_arrest_right` and `section35_every_detained_person_has_each_detention_right` quantify the appropriate rights over their respective holder classes.
- `section35_every_accused_person_has_each_fair_trial_right` keeps the seventeen fair-trial rights in a separate accused-person catalogue.
- The proofs do not resolve the substantive standards, procedural time calculations, legal-assistance thresholds, remedies, statutory implementation or case-specific application.

### Sections 38–39: standing and interpretive catalogue integrity

- `section38_standing_bases_are_distinct` supplements the five-standing-bases coverage theorem with a no-duplicates proof.
- `section39_instructions_are_distinct`, `section39_founding_values_are_distinct`, `section39_development_tasks_are_distinct` and `section39_additional_right_sources_are_distinct` ensure the four interpretive catalogues cannot satisfy their cardinality/coverage checks through duplicate constructors.
- These checks protect catalogue integrity; they do not determine standing in a real proceeding or resolve the substantive interpretation of the Bill of Rights.

### Section 24: environmental measure catalogue and qualification

- `section24_environmental_measure_catalogue_is_duplicate_free` and `section24_every_environmental_measure_is_listed` guard the three textual measure aims against omissions and duplicate constructors.
- `section24_sustainable_development_measure_retains_justifiable_development_qualification` links the justifiable economic/social development qualification specifically to the ecologically sustainable development and resource-use aim.
- The proofs preserve the two distinct environmental rights and the separate reasonable legislative/other measure forms. They do not establish environmental adequacy, actual implementation, ecological sustainability in a factual case or the judicial standard for harmfulness.

### Section 37: emergency extension and protected-extent integrity

- `valid_emergency_extension_follows_valid_declaration` prevents an extension record from standing alone without an underlying valid emergency declaration.
- `non_derogable_table_entries_are_distinct` and `section37_protected_extents_are_distinct` guard against duplicate entries satisfying the seven-provision and twenty-extent cardinality checks.
- The extension duration remains expressed in calendar months rather than an assumed 90-day conversion. The exact commencement/end-date computation and interpretation of calendar-month boundaries remain external temporal inputs.

### Sections 38–39: standing capacity and interpreter triggers

- `Section38StandingFacts.establishes` connects each of the five standing categories to its corresponding actor capacity. `Section38GroundedEnforcementClaim` carries the actor and facts, and `section38_grounded_claim_requires_its_standing_facts` ensures a category label alone cannot establish standing.
- `section38_no_approach_without_established_standing` and `section38_no_grounded_claim_without_standing_facts` preserve the standing condition alongside an alleged infringement/threat and competent-court availability. `section38_declaration_of_rights_is_a_form_of_appropriate_relief` links the permissive declaration option to the general appropriate-relief power.
- `Section39UniversalInterpretationDuties` quantifies the section 39(1) mandatory duties over courts, tribunals and forums, but only when they are interpreting the Bill of Rights. Foreign-law consideration remains permissive.
- `Section39UniversalDevelopmentDuties` binds the section 39(2) spirit/purport/objects duties to the listed interpreter and task.
- These models encode textual actor and trigger conditions; they do not resolve the doctrinal boundaries of standing, the substantive content of interpretive values, international-law weight or case-specific application.

### Section 36: limitation assessment

- section36Factors
  - section36_has_five_enumerated_factors
    - LimitationAssessment.permitted
      - section36_no_justification_without_law_of_general_application
      - section36_no_justification_when_a_relevant_factor_is_omitted

The negative theorems establish that the encoded section 36(1) route cannot be satisfied without a law of general application or while an enumerated consideration is omitted. They do not decide whether a particular limitation is reasonable and justifiable on evidence.

### Section 38: appropriate relief

- Section38RemedyAssessment.appropriate
  - section38_appropriate_relief_must_protect_and_enforce
  - section38_no_appropriate_relief_without_constitutional_need

The Fose remedial principle is recorded as interpretive lineage from the interim Constitution's predecessor provision. The model requires a selected remedy to be necessary to protect and enforce the Constitution and tailored to the circumstances; it does not treat constitutional damages as automatic.

### Section 178: Judicial Service Commission alternates

- JudicialServiceCommissionDeputyAlternates.compliant
  - section178_seven_deputy_chief_justice_acts_when_required
  - section178_seven_deputy_sca_president_acts_when_required
- JudicialServiceCommissionAlternateAppointment.permitted
  - section178_eight_alternate_requires_same_manner_and_temporary_inability

Subsection (7)'s deputy substitutions are distinct from subsection (8)'s optional alternates. Subsection (8) appointments are limited to the member categories enumerated by the provision, made in the same manner as the original designation, and serve only during temporary inability for incapacity, absence from the Republic or another sufficient reason.

### Section 82: safekeeping of Acts

- ParliamentaryActSafekeeping.valid
  - section82_requires_constitutional_court_custody

The model records the correct constitutional custodian: after publication, the signed copy is entrusted to the Constitutional Court, and the signed copy is conclusive evidence of the Act's provisions.

### Section 204: defence civilian secretariat

- DefenceForceMandate.compliant
  - section204_secretariat_functions_under_responsible_cabinet_member

Compliance entails both establishment by national legislation and operation under the direction of the Cabinet member responsible for defence.

### Section 221(1A): FFC nominee-list participation

- FinancialAndFiscalCommissionComposition.valid
  - section221_oneA_requires_both_list_compilation_participation_routes

The proof exposes both statutory participation routes: Premiers and organised local government must participate in compilation of their respective nominee lists.

### First Amendment: Acting President oath and amnesty transition

- `Schedule2PresidentOath.valid`
  - `first_amendment_schedule2_item1_covers_acting_president`
- `ActingPresidentAuthority.valid`
  - `section90_four_previously_sworn_acting_president_does_not_repeat_oath`
- `Schedule6AmnestyDateCorrection.valid`
  - `first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994`

The model distinguishes the President's oath from the Acting President's Schedule 2 oath, records the authorised oath administrator and substantive commitments, proves the section 90(4) non-repetition rule within the same inter-election period, and preserves the Schedule 6 item 22(2) date correction for the former Constitution's National Unity and Reconciliation provisions.

### Section 159: municipal council continuity

- MunicipalCouncilContinuity.valid
  - section159_council_remains_competent_until_successor_declared

The continuity rule applies after dissolution or expiry unless the Council was dissolved following a section 139 intervention, and ends when the successor Council is declared elected.

### Constitution-conforming interpretation: *Hyundai*

- `ConstitutionConformingInterpretation.valid`
  - `hyundai_prefers_reasonably_available_constitutional_meaning`
  - `hyundai_conforming_interpretation_stays_within_textual_meaning`
  - `hyundai_reading_in_and_severance_are_post_invalidity_remedies`

The model distinguishes section 39(2) interpretation from section 172 remedies: a reasonably available Bill-of-Rights-consistent meaning is preferred, but the interpretation must remain within the text and not be unduly strained. Reading in and severance follow only after invalidity; they are not interpretive shortcuts.

### Property expropriation factors: *Du Toit*

- `PropertyExpropriation.permitted`
  - `expropriationConsidersEveryRelevantCompensationCircumstance`
  - `section25DoesNotRequireEveryListedFactorInEveryCase`

The model treats section 25(3)'s listed circumstances as open-ended and case-specific: each relevant circumstance must be considered, but the entire list is not mechanically peremptory in every expropriation. This is a bounded proposition model, not a complete compensation or expropriation doctrine.

### Public participation information: *Board of Healthcare Funders* (2026)

- `ParliamentaryParticipationInformationAssessment.valid`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`

The CCT 251/25 unanimous judgment requires information sufficient for meaningful engagement, assessed by reference to the subject matter and legislative importance/impact. It does not impose a universal requirement for perfect or finalised information, and it distinguishes procedural participation review from substantive rationality. This is not a factual conclusion about any Bill. The separate CCT 269/25 majority and minority reasons are not collapsed into this model.

### Public participation: *Doctors for Life*

- `AssemblyPublicParticipation.compliant`
  - `doctors_for_life_assembly_requires_meaningful_opportunity`
- `NCOPPublicParticipation.valid`
  - `doctors_for_life_ncop_requires_meaningful_opportunity`
- `ProvincialLegislatureOpennessAndPrivilege.valid`
  - `doctors_for_life_provincial_legislature_requires_meaningful_opportunity`

The three proofs expose the two-part minimum identified in *Doctors for Life*: a meaningful opportunity to participate and measures enabling the public to use it. The model does not encode all context-sensitive reasonableness factors, the complete manner-and-form doctrine, or the full judgment's subsequent treatment.

### Public participation information — *Board of Healthcare Funders* (CCT 251/25)

- `ParliamentaryParticipationInformationAssessment`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`
- `ParliamentarySubmissionResponseAssessment`
  - `bhf_received_public_submission_must_be_considered`
  - `bhf_parliament_not_bound_to_adopt_public_submissions`

The submission-response model is separate from the information-sufficiency assessment: Parliament must consider submissions received through a meaningful process, but is not obliged to adopt them. This avoids making non-adoption a condition of adequate information. It does not collapse the distinct, split CCT 269/25 judgment or its majority/minority reasoning into the unanimous ruling.

### Schedule 3: NCOP party-delegate allocation

- `ncopPartyDelegateEntitlement` computes the base entitlement using the constitutional quota formula.
- `ncopPartyDelegateSurplus` computes the residual quota.
- `NCOPResidualDelegateAllocation.valid` constrains residual allocation to the highest surplus, then the votes tie-break, and finally a democratic provincial-legislature determination if the tie persists.
- `ncop_party_delegate_formula_zero_if_no_party_seats` supplies a basic boundary-case proof.

The formula and tie-break structure are mapped; exhaustive electoral-law implementation and fact-specific allocation disputes remain outside this theorem chain.

### Sections 161 and 164: local-government legislative authority

- MunicipalCouncilPrivilegeFramework.authorised
  - section161_provincial_privileges_require_national_framework
- ResidualLocalGovernmentLegislation.authorisedPrescription
  - section164_provincial_residual_legislation_requires_framework

The section 164 theorem prevents the provincial route from being used outside the national legislative framework. The section 161 predicate likewise constrains provincial privileges/immunities legislation to that framework.

### Sections 230 and 230A: borrowing

- ProvincialLoan.valid
  - provincial_current_expenditure_loan_is_bridging_only
- MunicipalLoan.valid
  - municipal_current_expenditure_loan_is_bridging_only
  - municipal_future_council_commitment_is_limited_to_loan_security

The two constitutional provisions remain separate in the model and in the canonical clause register: section 230A has its own provision_ref and clause paths 1, 1.1, 1.2 and 2, while section 230 retains paths 1 and 2.

## 3. Trust and interpretation boundary

A theorem's proof term depends on its declaration type, definitions unfolded by the elaborator, imported constants and any assumptions in its context. The absence of custom axioms does not remove the legal-source assumptions encoded as propositions or structure fields. Most legal premises are deliberately represented as inputs; the kernel verifies consequences of those inputs, not their truth in a dispute.

The following remain open:

- exhaustive theorem-level dependency extraction and cycle/assumption analysis;
- identification of all declarations whose proof is definitional or merely restates its predicate;
- a machine-checked trace from each theorem premise to an authoritative constitutional clause or binding judgment;
- negative consistency coverage across all rights, institutional powers, emergency rules and amendment procedures;
- independent legal review of the source-to-model mapping.

## 4. Reproduction

Run python3 scripts/check-theorem-dependencies.py from lean/. CI checks the module import boundary and the selected theorem-chain anchors in this document. The check is deliberately described as a source-level map, not a full theorem dependency graph.


## Section 8(2): contextual horizontal application

The section 8(2) refinement in `Rights.lean` separates the contextual
applicability determination from the consequence for a private duty-bearer:

- `HorizontalDutyAssessment.compliant` requires consideration of both the
  nature of the right and the nature of the duty, and constrains any duty
  imposed to the identified extent of applicability.
- `section8_two_private_duty_confined_to_applicable_extent` extracts that
  bound from a compliant assessment.
- `section8_two_no_private_duty_outside_applicable_extent` proves the
  negative consequence where the right is not applicable to the identified
  extent.
- `section8_three_b_limiting_development_requires_section36` proves that a
  common-law rule limiting a right cannot be permitted without section 36(1)
  compliance.
- `section8_four_no_entitlement_without_both_compatibilities` and
  `section8_four_no_entitlement_without_entity_compatibility` reject a
  juristic-person entitlement extent that is incompatible with either the
  nature of the right or the nature of the entity.

This is a formal constraint on the shape of a section 8(2) conclusion. It
does not decide the evaluative question of applicability, and does not
collapse the distinct section 8(3) common-law development or section 8(4)
juristic-person entitlement inquiries into the same test.


## Section 9(1)–(2): equality guarantees and remedial measures

Section 9(1) is represented as three independent guarantees, each with
universal personal scope. The three projection theorems establish the
guarantee for an arbitrary member of the model's person type. Separate
counterexample witnesses establish that none of the three propositions
logically entails either of the other two; the aggregate conjunction is not
used as a substitute for the individual limbs.

Section 9(2)'s first sentence is represented as a normative inclusion of
full and equal enjoyment of every right and freedom within equality's
content. It is deliberately distinct from a factual proposition that a
person already enjoys a particular right fully and equally. A negative
witness records that distinction.

The remedial-measure representation now makes the text's alternatives
operative rather than decorative:

- EqualityAdvancementBeneficiary Person distinguishes one named person
  from a non-empty category of persons.
- EqualityAdvancementMeasureForm distinguishes legislative measures from
  other measures.
- The measure's target beneficiaries must be disadvantaged by unfair
  discrimination and fall within the measure's design to protect or advance.
- Qualification (authorised) and constitutional permission (mayBeTaken)
  are distinct propositions connected by an explicit permission rule.
  Actual adoption (actuallyTaken) is separate again.
- Counterexample witnesses demonstrate that a category can contain multiple
  persons, that an individual beneficiary contains only its named person,
  and that a permitted qualifying measure need not actually be adopted.

The Van Heerden three-limb internal test remains a separate doctrinal
assessment. It is not substituted for the bare text model, and the model
continues to record that strict necessity is not an additional limb. None of
these declarations decides whether a real measure satisfies the criteria;
that requires the relevant evidence and legal assessment.

CI guards the three Section 9(1) non-entailment witnesses and the Section
9(2) non-achievement, non-adoption and category-cardinality witnesses.
These guards preserve the audited distinctions; they do not establish
factual application or legal completeness.

## Section 9(3)–(5): discrimination

The equality model distinguishes actor classification, the source of a
constitutional prohibition and the substantive elements of a prohibited act:

- `DiscriminationActor` stores State capacity, natural-person status,
  juristic-person status and section 9(4) person status as independent inputs.
  The model does not infer the last classification from the others.
- `DiscriminationClaim.prohibitionSources` records section 9(3) where State
  capacity is established and section 9(4) where person status is established;
  both routes may apply to one actor where the legal classification supports
  both.
- `DiscriminationClaim.hasProhibitionSource` requires at least one applicable
  route. `DiscriminationClaim.prohibited` then requires that route together
  with an actual discrimination event and unfairness.
- `section9_no_prohibition_without_prohibition_source` and the concrete
  witness `section9_claim_without_actor_route_is_not_prohibited` prove that
  discrimination and unfairness inputs alone cannot create a prohibition
  where neither actor route applies;
  `section9_no_prohibition_without_discrimination` and
  `section9_no_prohibition_without_unfairness` establish the corresponding
  negative consistency constraints.
- `ListedGroundDiscrimination` remains separately typed over the sixteen
  enumerated grounds. Its conversion to a generic prohibited claim is
  conditional on an applicable actor route, so section 9(5)'s rebuttable
  unfairness presumption does not itself create a prohibition source.

The model does not decide whether a real actor is a State actor or a "person"
for section 9(4), whether discrimination occurred, or whether it was unfair;
those remain legal, evidential and context-dependent assessments.

Section 9(3)'s State-claim representation has also been tightened against
the clause's words "on one or more grounds":

- `Section9ThreeStateClaim.groundAssessments` carries a Harksen
  assessment for each pleaded ground, and `assessmentsMatchGrounds`
  requires exact correspondence between the assessment grounds and the
  pleaded ground list.
- `Section9ThreeStateClaim.discriminationOccurred` is derived from
  at least one matching assessment satisfying the listed-ground or
  analogous-ground test. It is no longer an unrelated free-standing
  proposition.
- `section9_3_every_pleaded_ground_has_matching_assessment` proves
  that no pleaded ground is silently omitted; the existential discrimination
  predicate allows a claim to be established by at least one qualifying
  ground assessment.
- Direct and indirect modes have separate representability witnesses, in
  addition to the exhaustive two-constructor proof.
- `section9_3_unlisted_ground_without_qualifying_impact_not_discrimination`
  is a negative witness: an unlisted attribute does not establish
  discrimination without the Harksen dignity/comparable-serious-impact
  threshold.

The unfairness input remains separate from discrimination. Section 9(5)'s
listed-ground presumption is still represented in its own model and has not
yet been wired into `Section9ThreeStateClaim`; that integration must preserve
the distinction between proving discrimination and determining unfairness.
The State is represented by the dedicated `Section9ThreeStateRule` type,
which supplies a claim for every person. The model does not establish that
any real institution or conduct falls within that constitutional category.



CI now guards the section 8 and section 9 theorem names as source anchors,
including `section8_two_private_duty_confined_to_applicable_extent`,
`section8_three_b_limiting_development_requires_section36`,
`section8_four_no_entitlement_without_both_compatibilities`,
`section9_three_state_prohibition_source`,
`section9_four_person_prohibition_source`,
`section9_no_prohibition_without_prohibition_source`,
`section9_no_prohibition_without_discrimination`,
`section9_no_prohibition_without_unfairness` and
`section9_claim_without_actor_route_is_not_prohibited`. This protects the documented
proof chain against accidental deletion or renaming; it does not prove that
the legal interpretation is exhaustive.


## Section 7(2): duty-specific discharge criteria

The section 7 model now separates the four forms of State obligation instead
of treating any generic positive measure as evidence of every positive duty:

- `Section7DutyContent.dischargeCriterion` selects the non-interference,
  protection, awareness/promotion or positive-realisation criterion according
  to the duty under review.
- `section7_respect_requires_noninterference_record`,
  `section7_protect_requires_protective_measures_record`,
  `section7_promote_requires_awareness_measures_record` and
  `section7_fulfil_requires_positive_measures_record` preserve those
  distinctions.
- `section7_applicable_duty_uses_its_own_criterion` requires recorded
  evidence for an applicable duty to entail the criterion selected for that
  duty.

The result is a typed proof obligation, not a conclusion that a duty applies
or has been discharged. The 108 right/duty cells still require contextual
legal analysis and, for discharge, evidence about actual State conduct.


## Sections 1 and 6: exhaustive enumerated catalogues

The root model now proves the structure of the section 1 founding-value list:
four groups with respective sizes 3, 2, 2 and 7; fourteen entries in total;
and no duplicate entry across groups. The guarded theorem anchors are
`section1_has_four_founding_value_groups`,
`section1_founding_value_group_sizes`,
`section1_founding_values_are_distinct` and
`section1_founding_value_count`.

For amended section 6(1), `official_languages_are_distinct` proves that the
twelve-entry list contains no duplicate language, and
`south_african_sign_language_is_official` proves the express inclusion of
South African Sign Language. These are exact catalogue proofs; they do not
decide the jurisprudential content of the founding values or the practical
adequacy of language measures.


## Glenister: section 7(2) and anti-corruption independence

The majority's holding in *Glenister v President* [2011] ZACC 6,
paragraphs 189–196, is represented by two deliberately separate records.
`GlenisterAntiCorruptionMechanism.constitutionallyAdequate` records the
institutional attributes: establishment, structural and operational autonomy,
and protection from undue political interference.
`GlenisterSection7Assessment.valid` records the State's reasonable/effective
measures and the interpretive requirement to consider international law.
The latter are assessment criteria, not fictional attributes of the agency.

The negative proof anchors are:

- `glenister_no_adequate_mechanism_without_establishment`
- `glenister_no_adequate_mechanism_without_structural_autonomy`
- `glenister_no_adequate_mechanism_without_operational_autonomy`
- `glenister_no_valid_assessment_without_reasonable_effective_measures`
- `glenister_no_valid_assessment_without_international_law_consideration`

This is a targeted formalisation of the majority's corruption-specific
application of section 7(2), not a universal institutional template. The
State retains a choice among reasonable forms; adequacy and independence
remain evaluative legal questions. The full majority/minority reasoning and
later treatment are not claimed to be exhaustively modelled.


## Helen Suzman Foundation v President (2014) ZACC 32

The main judgment is modelled separately from the earlier *Glenister* majority
holding. It held that the DPCI need not be absolutely independent; the
constitutional standard is adequate structural and operational independence.
The fact that the DPCI is located within SAPS, or is subject to ministerial
oversight, is not by itself disqualifying. The statutory autonomy-protecting
features remain decisive.

`HSFInstitutionalIndependenceAssessment.majorityAdequate` records the
adequacy criterion separately from absolute independence, location and
ministerial oversight. Its existential theorems establish that the model
does not treat absolute independence, SAPS location or ministerial oversight
as automatic prerequisites or bars:

- `hsf_adequate_independence_does_not_require_absolute`
- `hsf_saps_location_not_per_se_disqualifying`
- `hsf_ministerial_oversight_not_per_se_disqualifying`

These are abstract non-disqualification propositions, not a finding that
the actual DPCI satisfies the standard. Cameron J's separate concurrence
disagreed with the main judgment on the National Head's appointment; that
reasoning is expressly recorded as separate and is not attributed to the
majority.


## Section 36(1): relevance of the enumerated limitation factors

The limitation model has been corrected to follow the constitutional wording
"taking into account all relevant factors, including—". The five factors in
`section36Factors` remain an exact enumeration of paragraphs (a)–(e), but
they are not treated as five mandatory independent hurdles in every case.
`LimitationFactor.otherRelevantFactor` preserves the open-ended character
of "including". Each assessment records its relevant factors and must account
for every factor identified as relevant.

- `section36_no_justification_when_a_relevant_factor_is_omitted` proves that
  a factor identified as relevant cannot be omitted.
- `section36_irrelevant_listed_factor_need_not_be_taken_into_account`
  constructs a valid abstract assessment in which a listed factor is
  determined irrelevant and is not counted as a mandatory hurdle.

The relevance determination and the ultimate proportionality conclusion
remain evaluative inputs; the formal model does not decide them for a real
limitation case.


The section 9(5) listed-ground presumption is now connected to the claim
model rather than remaining an isolated status record.
`ListedGroundDiscrimination.toClaim` carries the listed ground, actor and
mode into `DiscriminationClaim`, with the rebuttable presumption supplying
the unfairness premise. Theorem
`section9_five_listed_ground_presumption_flows_into_claim` proves that the
resulting prohibition is exactly the presumption's discrimination-plus-
unrebutted-unfairness condition. The listed-ground type prevents this
presumption from being silently extended to the open-ended other-ground
category.


## Law Society of South Africa v President (2018) ZACC 51

The Mogoeng CJ majority's section 231(1) holding is represented by
`Section231SignatureAssessment.constitutionallyPermissible`. It separates
the executive's authority to negotiate and sign from the constitutional
constraints on exercising that authority. A signature may not undermine a
pre-existing access-to-justice right secured by the Constitution and a
binding international agreement while those protections remain in force;
international and constitutional obligations must be considered.

The proof anchors are:

- `section231_no_signature_undermining_existing_access_right`
- `section231_signature_requires_constitutional_and_international_consideration`

This is not a model of the whole SADC Tribunal dispute or of section 231(2)'s
parliamentary approval process. Cameron and Froneman JJ's concurring reasons
are preserved as distinct reasoning rather than attributed to the majority.


## Mazibuko: section 27 water-policy reasonableness

The *Mazibuko* model now separates the State's water-policy assessment from
the judicial-role holdings. `MazibukoWaterPolicyAssessment.reasonable`
records available resources, progressive realisation, reasonable measures
and contextual evaluation. The Court's refusal to prescribe a universal
water quantity and its restraint against substituting a preferred policy
are recorded separately in `MazibukoJudicialReviewApproach`.

Proof anchors:

- `mazibuko_water_policy_requires_progressive_realisation`
- `mazibuko_water_policy_requires_available_resources`
- `mazibuko_reasonableness_review_does_not_substitute_preferred_policy`
- `mazibuko_judgment_does_not_set_universal_fixed_water_quantity`

This is a bounded representation of the majority judgment, not a universal
numerical standard for water access. The actual reasonableness of a policy
remains dependent on its evidence, context and current circumstances.


The parallel detailed-rights module now distinguishes the institution's
structural/operational independence and protection from undue interference
from the State's section 7(2) reasonableness and international-law assessment,
and from the judicial principle that the State retains a choice among
reasonable institutional designs. Additional theorem anchors are
`glenister_anti_corruption_body_requires_structural_and_operational_independence`,
`glenister_anti_corruption_body_requires_protection_from_undue_interference`,
`glenister_state_duty_requires_reasonable_effective_measures`,
`glenister_state_duty_considers_international_law` and
`glenister_state_retains_reasonable_institutional_design_choice`.
Secure tenure, resources and investigative capacity remain recorded
institutional features for contextual evaluation rather than universal
conjunctive prerequisites.


## CCT 269/25: separate NCOP majority and minority judgments

The 2026 consolidated judgment in *Board of Healthcare Funders* / *Premier
of the Western Cape* [2026] ZACC 44 is now modelled as two distinct analyses.
The BHF CCT 251/25 unanimous judgment remains represented by
`ParliamentaryParticipationInformationAssessment`. The Premier CCT 269/25
split is separately recorded:

- `PremierNCOPMajorityAssessment.reasonable` models Kollapen J's majority:
  a holistic assessment; meaningful consideration of provincial concerns;
  the Gauteng report's absence and the late formal Western Cape mandate are
  not automatically fatal where the substance of those concerns reached the
  NCOP in time; and Parliament need not adopt every submission.
- `PremierNCOPMinorityAssessment.unreasonable` models Majiedt J's first
  judgment: the NHI Act's importance and impact require commensurate
  procedural care, and the three cumulative defects were the absence of
  deliberation on provincial amendments, the missing Gauteng report, and
  Western Cape inputs arriving too late to influence the decision.

The theorem anchors are
`premier_ncop_majority_requires_holistic_reasonableness`,
`premier_ncop_majority_requires_provincial_concerns_considered`,
`premier_ncop_majority_explains_missing_gauteng_report`,
`premier_ncop_majority_allows_holistic_assessment_despite_formal_defects`,
`premier_ncop_minority_identifies_three_cumulative_defects` and
`premier_ncop_minority_scales_procedural_care_to_impact`.

The two analyses are not collapsed. The majority's dismissal is the binding
outcome; the first judgment is preserved as minority reasoning. The model
records the competing standards and factual predicates but does not
re-adjudicate the evidential record or claim the minority's reasoning is the
Court's holding.


Section 15(1) source-catalogue traceability is checked by `section15_every_included_freedom_is_universally_held` and `section15_freedom_catalogue_is_duplicate_free` in `SouthAfricaConstitution/Rights/Detailed.lean`.

- section36Factors
  - section36_has_five_enumerated_factors
    - LimitationAssessment.permitted
      - section36_no_justification_without_law_of_general_application
      - section36_no_justification_when_a_relevant_factor_is_omitted

The negative theorems establish that the encoded section 36(1) route cannot be satisfied without a law of general application or while an enumerated consideration is omitted. They do not decide whether a particular limitation is reasonable and justifiable on evidence.

### Section 38: appropriate relief

- Section38RemedyAssessment.appropriate
  - section38_appropriate_relief_must_protect_and_enforce
  - section38_no_appropriate_relief_without_constitutional_need

The Fose remedial principle is recorded as interpretive lineage from the interim Constitution's predecessor provision. The model requires a selected remedy to be necessary to protect and enforce the Constitution and tailored to the circumstances; it does not treat constitutional damages as automatic.

### Section 178: Judicial Service Commission alternates

- JudicialServiceCommissionDeputyAlternates.compliant
  - section178_seven_deputy_chief_justice_acts_when_required
  - section178_seven_deputy_sca_president_acts_when_required
- JudicialServiceCommissionAlternateAppointment.permitted
  - section178_eight_alternate_requires_same_manner_and_temporary_inability

Subsection (7)'s deputy substitutions are distinct from subsection (8)'s optional alternates. Subsection (8) appointments are limited to the member categories enumerated by the provision, made in the same manner as the original designation, and serve only during temporary inability for incapacity, absence from the Republic or another sufficient reason.

### Section 82: safekeeping of Acts

- ParliamentaryActSafekeeping.valid
  - section82_requires_constitutional_court_custody

The model records the correct constitutional custodian: after publication, the signed copy is entrusted to the Constitutional Court, and the signed copy is conclusive evidence of the Act's provisions.

### Section 204: defence civilian secretariat

- DefenceForceMandate.compliant
  - section204_secretariat_functions_under_responsible_cabinet_member

Compliance entails both establishment by national legislation and operation under the direction of the Cabinet member responsible for defence.

### Section 221(1A): FFC nominee-list participation

- FinancialAndFiscalCommissionComposition.valid
  - section221_oneA_requires_both_list_compilation_participation_routes

The proof exposes both statutory participation routes: Premiers and organised local government must participate in compilation of their respective nominee lists.

### First Amendment: Acting President oath and amnesty transition

- `Schedule2PresidentOath.valid`
  - `first_amendment_schedule2_item1_covers_acting_president`
- `ActingPresidentAuthority.valid`
  - `section90_four_previously_sworn_acting_president_does_not_repeat_oath`
- `Schedule6AmnestyDateCorrection.valid`
  - `first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994`

The model distinguishes the President's oath from the Acting President's Schedule 2 oath, records the authorised oath administrator and substantive commitments, proves the section 90(4) non-repetition rule within the same inter-election period, and preserves the Schedule 6 item 22(2) date correction for the former Constitution's National Unity and Reconciliation provisions.

### Section 159: municipal council continuity

- MunicipalCouncilContinuity.valid
  - section159_council_remains_competent_until_successor_declared

The continuity rule applies after dissolution or expiry unless the Council was dissolved following a section 139 intervention, and ends when the successor Council is declared elected.

### Constitution-conforming interpretation: *Hyundai*

- `ConstitutionConformingInterpretation.valid`
  - `hyundai_prefers_reasonably_available_constitutional_meaning`
  - `hyundai_conforming_interpretation_stays_within_textual_meaning`
  - `hyundai_reading_in_and_severance_are_post_invalidity_remedies`

The model distinguishes section 39(2) interpretation from section 172 remedies: a reasonably available Bill-of-Rights-consistent meaning is preferred, but the interpretation must remain within the text and not be unduly strained. Reading in and severance follow only after invalidity; they are not interpretive shortcuts.

### Property expropriation factors: *Du Toit*

- `PropertyExpropriation.permitted`
  - `expropriationConsidersEveryRelevantCompensationCircumstance`
  - `section25DoesNotRequireEveryListedFactorInEveryCase`

The model treats section 25(3)'s listed circumstances as open-ended and case-specific: each relevant circumstance must be considered, but the entire list is not mechanically peremptory in every expropriation. This is a bounded proposition model, not a complete compensation or expropriation doctrine.

### Public participation information: *Board of Healthcare Funders* (2026)

- `ParliamentaryParticipationInformationAssessment.valid`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`

The CCT 251/25 unanimous judgment requires information sufficient for meaningful engagement, assessed by reference to the subject matter and legislative importance/impact. It does not impose a universal requirement for perfect or finalised information, and it distinguishes procedural participation review from substantive rationality. This is not a factual conclusion about any Bill. The separate CCT 269/25 majority and minority reasons are not collapsed into this model.

### Public participation: *Doctors for Life*

- `AssemblyPublicParticipation.compliant`
  - `doctors_for_life_assembly_requires_meaningful_opportunity`
- `NCOPPublicParticipation.valid`
  - `doctors_for_life_ncop_requires_meaningful_opportunity`
- `ProvincialLegislatureOpennessAndPrivilege.valid`
  - `doctors_for_life_provincial_legislature_requires_meaningful_opportunity`

The three proofs expose the two-part minimum identified in *Doctors for Life*: a meaningful opportunity to participate and measures enabling the public to use it. The model does not encode all context-sensitive reasonableness factors, the complete manner-and-form doctrine, or the full judgment's subsequent treatment.

### Public participation information — *Board of Healthcare Funders* (CCT 251/25)

- `ParliamentaryParticipationInformationAssessment`
  - `bhf_information_sufficiency_is_subject_matter_specific`
  - `bhf_participation_information_is_not_substantive_rationality_review`
- `ParliamentarySubmissionResponseAssessment`
  - `bhf_received_public_submission_must_be_considered`
  - `bhf_parliament_not_bound_to_adopt_public_submissions`

The submission-response model is separate from the information-sufficiency assessment: Parliament must consider submissions received through a meaningful process, but is not obliged to adopt them. This avoids making non-adoption a condition of adequate information. It does not collapse the distinct, split CCT 269/25 judgment or its majority/minority reasoning into the unanimous ruling.

### Schedule 3: NCOP party-delegate allocation

- `ncopPartyDelegateEntitlement` computes the base entitlement using the constitutional quota formula.
- `ncopPartyDelegateSurplus` computes the residual quota.
- `NCOPResidualDelegateAllocation.valid` constrains residual allocation to the highest surplus, then the votes tie-break, and finally a democratic provincial-legislature determination if the tie persists.
- `ncop_party_delegate_formula_zero_if_no_party_seats` supplies a basic boundary-case proof.

The formula and tie-break structure are mapped; exhaustive electoral-law implementation and fact-specific allocation disputes remain outside this theorem chain.

### Sections 161 and 164: local-government legislative authority

- MunicipalCouncilPrivilegeFramework.authorised
  - section161_provincial_privileges_require_national_framework
- ResidualLocalGovernmentLegislation.authorisedPrescription
  - section164_provincial_residual_legislation_requires_framework

The section 164 theorem prevents the provincial route from being used outside the national legislative framework. The section 161 predicate likewise constrains provincial privileges/immunities legislation to that framework.

### Sections 230 and 230A: borrowing

- ProvincialLoan.valid
  - provincial_current_expenditure_loan_is_bridging_only
- MunicipalLoan.valid
  - municipal_current_expenditure_loan_is_bridging_only
  - municipal_future_council_commitment_is_limited_to_loan_security

The two constitutional provisions remain separate in the model and in the canonical clause register: section 230A has its own provision_ref and clause paths 1, 1.1, 1.2 and 2, while section 230 retains paths 1 and 2.

## 3. Trust and interpretation boundary

A theorem's proof term depends on its declaration type, definitions unfolded by the elaborator, imported constants and any assumptions in its context. The absence of custom axioms does not remove the legal-source assumptions encoded as propositions or structure fields. Most legal premises are deliberately represented as inputs; the kernel verifies consequences of those inputs, not their truth in a dispute.

The following remain open:

- exhaustive theorem-level dependency extraction and cycle/assumption analysis;
- identification of all declarations whose proof is definitional or merely restates its predicate;
- a machine-checked trace from each theorem premise to an authoritative constitutional clause or binding judgment;
- negative consistency coverage across all rights, institutional powers, emergency rules and amendment procedures;
- independent legal review of the source-to-model mapping.

## 4. Reproduction

Run python3 scripts/check-theorem-dependencies.py from lean/. CI checks the module import boundary and the selected theorem-chain anchors in this document. The check is deliberately described as a source-level map, not a full theorem dependency graph.


## Section 8(2): contextual horizontal application

The section 8(2) refinement in `Rights.lean` separates the contextual
applicability determination from the consequence for a private duty-bearer:

- `HorizontalDutyAssessment.compliant` requires consideration of both the
  nature of the right and the nature of the duty, and constrains any duty
  imposed to the identified extent of applicability.
- `section8_two_private_duty_confined_to_applicable_extent` extracts that
  bound from a compliant assessment.
- `section8_two_no_private_duty_outside_applicable_extent` proves the
  negative consequence where the right is not applicable to the identified
  extent.
- `section8_three_b_limiting_development_requires_section36` proves that a
  common-law rule limiting a right cannot be permitted without section 36(1)
  compliance.
- `section8_four_no_entitlement_without_both_compatibilities` and
  `section8_four_no_entitlement_without_entity_compatibility` reject a
  juristic-person entitlement extent that is incompatible with either the
  nature of the right or the nature of the entity.

This is a formal constraint on the shape of a section 8(2) conclusion. It
does not decide the evaluative question of applicability, and does not
collapse the distinct section 8(3) common-law development or section 8(4)
juristic-person entitlement inquiries into the same test.


## Section 9(3)–(5): discrimination

The equality model now distinguishes the constitutional prohibition's source
from its substantive elements:

- `DiscriminationClaim.prohibitionSource` maps State conduct to section
  9(3), and conduct by any other person to section 9(4).
- `DiscriminationClaim.prohibited` requires both an actual discrimination
  event and unfairness.
- `section9_no_prohibition_without_discrimination` and
  `section9_no_prohibition_without_unfairness` establish the corresponding
  negative consistency constraints.
- `ListedGroundDiscrimination` remains separately typed over the sixteen
  enumerated grounds, preserving section 9(5)'s rebuttable fairness
  presumption without extending it automatically to other grounds.

The model does not decide whether discrimination occurred or whether it was
unfair; those remain evidence- and context-dependent legal assessments.


CI now guards the section 8 and section 9 theorem names as source anchors,
including `section8_two_private_duty_confined_to_applicable_extent`,
`section8_three_b_limiting_development_requires_section36`,
`section8_four_no_entitlement_without_both_compatibilities`,
`section9_three_state_prohibition_source`,
`section9_four_person_prohibition_source`,
`section9_no_prohibition_without_discrimination` and
`section9_no_prohibition_without_unfairness`. This protects the documented
proof chain against accidental deletion or renaming; it does not prove that
the legal interpretation is exhaustive.


## Section 7(2): duty-specific discharge criteria

The section 7 model now separates the four forms of State obligation instead
of treating any generic positive measure as evidence of every positive duty:

- `Section7DutyContent.dischargeCriterion` selects the non-interference,
  protection, awareness/promotion or positive-realisation criterion according
  to the duty under review.
- `section7_respect_requires_noninterference_record`,
  `section7_protect_requires_protective_measures_record`,
  `section7_promote_requires_awareness_measures_record` and
  `section7_fulfil_requires_positive_measures_record` preserve those
  distinctions.
- `section7_applicable_duty_uses_its_own_criterion` requires recorded
  evidence for an applicable duty to entail the criterion selected for that
  duty.

The result is a typed proof obligation, not a conclusion that a duty applies
or has been discharged. The 108 right/duty cells still require contextual
legal analysis and, for discharge, evidence about actual State conduct.


## Sections 1 and 6: exhaustive enumerated catalogues

The root model now proves the structure of the section 1 founding-value list:
four groups with respective sizes 3, 2, 2 and 7; fourteen entries in total;
and no duplicate entry across groups. The guarded theorem anchors are
`section1_has_four_founding_value_groups`,
`section1_founding_value_group_sizes`,
`section1_founding_values_are_distinct` and
`section1_founding_value_count`.

For amended section 6(1), `official_languages_are_distinct` proves that the
twelve-entry list contains no duplicate language, and
`south_african_sign_language_is_official` proves the express inclusion of
South African Sign Language. These are exact catalogue proofs; they do not
decide the jurisprudential content of the founding values or the practical
adequacy of language measures.


## Glenister: section 7(2) and anti-corruption independence

The majority's holding in *Glenister v President* [2011] ZACC 6,
paragraphs 189–196, is represented by two deliberately separate records.
`GlenisterAntiCorruptionMechanism.constitutionallyAdequate` records the
institutional attributes: establishment, structural and operational autonomy,
and protection from undue political interference.
`GlenisterSection7Assessment.valid` records the State's reasonable/effective
measures and the interpretive requirement to consider international law.
The latter are assessment criteria, not fictional attributes of the agency.

The negative proof anchors are:

- `glenister_no_adequate_mechanism_without_establishment`
- `glenister_no_adequate_mechanism_without_structural_autonomy`
- `glenister_no_adequate_mechanism_without_operational_autonomy`
- `glenister_no_valid_assessment_without_reasonable_effective_measures`
- `glenister_no_valid_assessment_without_international_law_consideration`

This is a targeted formalisation of the majority's corruption-specific
application of section 7(2), not a universal institutional template. The
State retains a choice among reasonable forms; adequacy and independence
remain evaluative legal questions. The full majority/minority reasoning and
later treatment are not claimed to be exhaustively modelled.


## Helen Suzman Foundation v President (2014) ZACC 32

The main judgment is modelled separately from the earlier *Glenister* majority
holding. It held that the DPCI need not be absolutely independent; the
constitutional standard is adequate structural and operational independence.
The fact that the DPCI is located within SAPS, or is subject to ministerial
oversight, is not by itself disqualifying. The statutory autonomy-protecting
features remain decisive.

`HSFInstitutionalIndependenceAssessment.majorityAdequate` records the
adequacy criterion separately from absolute independence, location and
ministerial oversight. Its existential theorems establish that the model
does not treat absolute independence, SAPS location or ministerial oversight
as automatic prerequisites or bars:

- `hsf_adequate_independence_does_not_require_absolute`
- `hsf_saps_location_not_per_se_disqualifying`
- `hsf_ministerial_oversight_not_per_se_disqualifying`

These are abstract non-disqualification propositions, not a finding that
the actual DPCI satisfies the standard. Cameron J's separate concurrence
disagreed with the main judgment on the National Head's appointment; that
reasoning is expressly recorded as separate and is not attributed to the
majority.


## Section 36(1): relevance of the enumerated limitation factors

The limitation model has been corrected to follow the constitutional wording
"taking into account all relevant factors, including—". The five factors in
`section36Factors` remain an exact enumeration of paragraphs (a)–(e), but
they are not treated as five mandatory independent hurdles in every case.
`LimitationFactor.otherRelevantFactor` preserves the open-ended character
of "including". Each assessment records its relevant factors and must account
for every factor identified as relevant.

- `section36_no_justification_when_a_relevant_factor_is_omitted` proves that
  a factor identified as relevant cannot be omitted.
- `section36_irrelevant_listed_factor_need_not_be_taken_into_account`
  constructs a valid abstract assessment in which a listed factor is
  determined irrelevant and is not counted as a mandatory hurdle.

The relevance determination and the ultimate proportionality conclusion
remain evaluative inputs; the formal model does not decide them for a real
limitation case.


The section 9(5) listed-ground presumption is now connected to the claim
model rather than remaining an isolated status record.
`ListedGroundDiscrimination.toClaim` carries the listed ground, actor and
mode into `DiscriminationClaim`, with the rebuttable presumption supplying
the unfairness premise. Theorem
`section9_five_listed_ground_presumption_flows_into_claim` proves that the
resulting prohibition is exactly the presumption's discrimination-plus-
unrebutted-unfairness condition. The listed-ground type prevents this
presumption from being silently extended to the open-ended other-ground
category.


## Law Society of South Africa v President (2018) ZACC 51

The Mogoeng CJ majority's section 231(1) holding is represented by
`Section231SignatureAssessment.constitutionallyPermissible`. It separates
the executive's authority to negotiate and sign from the constitutional
constraints on exercising that authority. A signature may not undermine a
pre-existing access-to-justice right secured by the Constitution and a
binding international agreement while those protections remain in force;
international and constitutional obligations must be considered.

The proof anchors are:

- `section231_no_signature_undermining_existing_access_right`
- `section231_signature_requires_constitutional_and_international_consideration`

This is not a model of the whole SADC Tribunal dispute or of section 231(2)'s
parliamentary approval process. Cameron and Froneman JJ's concurring reasons
are preserved as distinct reasoning rather than attributed to the majority.


## Mazibuko: section 27 water-policy reasonableness

The *Mazibuko* model now separates the State's water-policy assessment from
the judicial-role holdings. `MazibukoWaterPolicyAssessment.reasonable`
records available resources, progressive realisation, reasonable measures
and contextual evaluation. The Court's refusal to prescribe a universal
water quantity and its restraint against substituting a preferred policy
are recorded separately in `MazibukoJudicialReviewApproach`.

Proof anchors:

- `mazibuko_water_policy_requires_progressive_realisation`
- `mazibuko_water_policy_requires_available_resources`
- `mazibuko_reasonableness_review_does_not_substitute_preferred_policy`
- `mazibuko_judgment_does_not_set_universal_fixed_water_quantity`

This is a bounded representation of the majority judgment, not a universal
numerical standard for water access. The actual reasonableness of a policy
remains dependent on its evidence, context and current circumstances.


The parallel detailed-rights module now distinguishes the institution's
structural/operational independence and protection from undue interference
from the State's section 7(2) reasonableness and international-law assessment,
and from the judicial principle that the State retains a choice among
reasonable institutional designs. Additional theorem anchors are
`glenister_anti_corruption_body_requires_structural_and_operational_independence`,
`glenister_anti_corruption_body_requires_protection_from_undue_interference`,
`glenister_state_duty_requires_reasonable_effective_measures`,
`glenister_state_duty_considers_international_law` and
`glenister_state_retains_reasonable_institutional_design_choice`.
Secure tenure, resources and investigative capacity remain recorded
institutional features for contextual evaluation rather than universal
conjunctive prerequisites.


## CCT 269/25: separate NCOP majority and minority judgments

The 2026 consolidated judgment in *Board of Healthcare Funders* / *Premier
of the Western Cape* [2026] ZACC 44 is now modelled as two distinct analyses.
The BHF CCT 251/25 unanimous judgment remains represented by
`ParliamentaryParticipationInformationAssessment`. The Premier CCT 269/25
split is separately recorded:

- `PremierNCOPMajorityAssessment.reasonable` models Kollapen J's majority:
  a holistic assessment; meaningful consideration of provincial concerns;
  the Gauteng report's absence and the late formal Western Cape mandate are
  not automatically fatal where the substance of those concerns reached the
  NCOP in time; and Parliament need not adopt every submission.
- `PremierNCOPMinorityAssessment.unreasonable` models Majiedt J's first
  judgment: the NHI Act's importance and impact require commensurate
  procedural care, and the three cumulative defects were the absence of
  deliberation on provincial amendments, the missing Gauteng report, and
  Western Cape inputs arriving too late to influence the decision.

The theorem anchors are
`premier_ncop_majority_requires_holistic_reasonableness`,
`premier_ncop_majority_requires_provincial_concerns_considered`,
`premier_ncop_majority_explains_missing_gauteng_report`,
`premier_ncop_majority_allows_holistic_assessment_despite_formal_defects`,
`premier_ncop_minority_identifies_three_cumulative_defects` and
`premier_ncop_minority_scales_procedural_care_to_impact`.

The two analyses are not collapsed. The majority's dismissal is the binding
outcome; the first judgment is preserved as minority reasoning. The model
records the competing standards and factual predicates but does not
re-adjudicate the evidential record or claim the minority's reasoning is the
Court's holding.


Section 15(1) source-catalogue traceability is checked by `section15_every_included_freedom_is_universally_held` and `section15_freedom_catalogue_is_duplicate_free` in `SouthAfricaConstitution/Rights/Detailed.lean`.


## Section 9(5): listed-ground discrimination and ground-scoped fairness

The multi-ground model is `Section9FiveGroundClaim`. Each pleaded
listed ground has exactly one corresponding `Section9FiveGroundAssessment`.
Its discrimination conclusion is derived from the matching
`HarksenGroundAssessment`, rather than supplied as an independent
Boolean. `presumedUnfairOn` requires discrimination on that same ground
and the absence of an established fairness finding for that ground.
`presumedUnfair` aggregates only those ground-specific presumptions.

The proof anchors are:

- `section9_5_each_pleaded_ground_has_matching_assessment`
- `section9_5_presumption_requires_same_ground_discrimination`
- `section9_5_fairness_rebuts_only_its_own_ground`
- `section9_5_fairness_on_one_ground_does_not_transfer_to_another`

This preserves the distinction between discrimination and unfairness:
Section 9(5) does not create discrimination; it changes the unfairness
position only after listed-ground discrimination is established. An
unlisted ground cannot enter this listed-ground presumption type and remains
subject to the separate Harksen analogous-ground and claimant-unfairness
route. The older `Section9FiveListedGroundDiscrimination` record remains
a single-event compatibility abstraction; the ground-scoped claim is the
multi-ground model. These declarations formalise logical structure, not
evidence, factual causation, the substantive fairness merits, or a judicial
finding in an actual dispute.
## Section 9(3)–(5): integrated per-ground prohibition route

`Section9IntegratedClaim` joins the ground-specific Harksen assessment to the operative prohibition routes without collapsing their distinct legal burdens. Each ground is assessed independently. For a listed ground, unfairness follows the Section 9(5) route only after discrimination is established and fairness has not been established. For an unlisted ground, the claimant must separately establish unfairness; listed-ground fairness presumptions do not substitute for that burden. The actor's State status and Section 9(4) person status remain independent route inputs, so both routes may apply concurrently.

Proof anchors:

- `section9_integrated_listed_ground_uses_section9_five_presumption`
- `section9_integrated_unlisted_ground_keeps_claimant_burden`
- `section9_integrated_unlisted_ground_not_rebutted_by_listed_fairness`
- `section9_integrated_claim_requires_actor_route`
- `section9_integrated_prohibition_preserves_ground_specific_unfairness`

This is a formal structural model. It does not establish facts, causation, substantive fairness, horizontal applicability in a particular dispute, or the correctness of an actor classification.

### Compatibility boundary: legacy subsection wrappers

`Section9ThreeStateClaim` and `Section9FourPersonClaim` remain coarse-grained compatibility views. Their claim-level unfairness/discrimination propositions do not encode same-ground correspondence and must not be used to infer ground-sensitive multi-ground outcomes. `Section9IntegratedClaim` is the canonical ground-sensitive abstraction for that reasoning. Its route predicates are explicit and independent: `hasStateProhibitionRoute` and `hasSection9FourProhibitionRoute`. The overlap theorem establishes that both can hold for the same actor classification. The additional listed-ground fairness theorem confirms that established fairness defeats that ground's Section 9(5) unfairness presumption.


### Migration audit — legacy subsection wrappers (23 December 2026)

The legacy wrappers were inspected against the integrated claim's required data and invariants. Neither admits a semantics-preserving total conversion as currently defined:

- `Section9ThreeStateClaim` has an affected person, ground list, exact Harksen assessment correspondence and a claim-level unfairness proposition. It has no discriminator value or `DiscriminationActor` record. The integrated type requires both. More importantly, its free-standing `unfair` proposition cannot be assigned to any particular ground assessment without adding a new ground-indexed premise. Supplying an arbitrary actor/discriminator or copying `unfair` to every ground would invent facts or strengthen/weaken the claim.
- `Section9FourPersonClaim` has discriminator and target values and a ground list, but no actor-capacity classification, no Harksen assessment list, and independent claim-level `discriminationOccurred`/`unfair` propositions. Exact ground mapping alone cannot prove that the old discrimination proposition is equivalent to any assessment-derived discrimination conclusion, nor can the old unfairness proposition be assigned to the same ground.

Accordingly, no implicit or total adapter is sound. The wrappers remain source-compatible legacy views and are not canonical for multi-ground outcomes. A future migration should introduce clause-specific grounded records (or require explicit caller-supplied evidence/assessment correspondence) and prove one-way preservation theorems before replacing existing constructors. The Section 9(3) and Section 9(4) statutory routes must remain separately visible; the generic integrated claim's route disjunction must not erase their clause-specific scope.

This is a structural type audit, not a conclusion about the legal meaning of "State", "person", or the evidential burdens in a particular case.


## Section 9: actor-bound clause-specific claim layer (23 December 2026)

Added `Section9ActorBoundGroundedClaim`. Unlike the earlier generic integrated claim, this record stores one explicit discriminatorActor classification as part of the case-specific claim. It does not carry a free-standing classification function over every person; only the classification relevant to the identified discriminator is represented.

Added distinct `Section9ThreeGroundedClaim` and `Section9FourGroundedClaim` wrappers. Each requires its own route proof. Both reuse the same per-ground Harksen/fairness assessments, while their prohibited predicates remain route-specific. The shared unfair-discrimination condition still requires one and the same assessment to establish discrimination and unfairness.

Proof anchors:
- `section9_3_grounded_claim_uses_discriminator_actor`
- `section9_3_grounded_prohibition_requires_ground_specific_unfair_discrimination`
- `section9_4_grounded_claim_uses_discriminator_actor`
- `section9_4_grounded_prohibition_requires_ground_specific_unfair_discrimination`
- `section9_grounded_routes_remain_independent`
- `section9_grounded_no_state_route_no_section9_three_prohibition`
- `section9_grounded_no_person_route_no_section9_four_prohibition`

This is an additional grounded claim layer, not a silent rewrite of the legacy wrappers or the earlier integrated abstraction. The actor-classification function is an explicit legal input; the model does not determine whether a real actor is the State or a person for subsection (4). Nor does this layer decide evidential sufficiency, horizontal applicability, or substantive unfairness. The section-specific wrappers are the preferred representation for new Section 9(3) and 9(4) claims; the generic integrated type remains useful for comparative route reasoning but does not itself bind actor classification to discriminator identity.


### Section 9(4) and section 8(2): actor classification and horizontal extent (23 December 2026)

Refined the actor-bound record: Section9ActorBoundGroundedClaim now stores a single discriminatorActor : DiscriminationActor alongside the discriminator identity. This avoids representing a whole-person classification function when the claim needs only the classification of the named discriminator. The generic Section9IntegratedClaim remains unchanged and is still explicitly non-canonical for actor identity binding.

The section 9(4) person route and section 8(2) horizontal applicability are now separate predicates. prohibitedOnPersonRoute expresses the section 9(4) route and same-ground unfair-discrimination condition. enforceableOnPersonRoute additionally requires the actor's case-specific section8TwoHorizontalApplicability finding. This avoids treating natural/juristic person status as sufficient to prove that a particular right binds that actor to a particular extent, while also avoiding silently making section 8(2) a universal extra element of the section 9(4) prohibition definition.

New proof anchors:
- section9_four_person_status_does_not_entail_section8_two_applicability
- section9_four_prohibition_route_is_distinct_from_section8_two_extent

This is a structural separation, not a determination of horizontal applicability in any particular dispute. The section 8(2) conclusion remains a case-specific legal assessment informed by the nature of the right and the nature of the duty it imposes. No Section 9 clause audit status is promoted.


### Harksen: integrated unspecified-ground assessment (23 December 2026)

Added HarksenUnspecifiedGroundIntegratedAssessment as a ground-specific composition of the objective threshold for an unspecified ground and the separate claimant-borne unfairness assessment. Its discriminationAssessmentMatches invariant ties the unfairness record's discrimination proposition to the actual HarksenGroundAssessment result. The support predicate requires the qualifying discrimination finding, consideration of impact on the complainant and similarly situated persons, and claimant-established unfairness.

Proof anchors:
- harksen_unlisted_integrated_assessment_requires_qualifying_ground
- harksen_unlisted_integrated_assessment_uses_same_discrimination_finding
- harksen_unlisted_integrated_assessment_preserves_claimant_burden

Boundary: this is a new compositional assessment type. The older Section9IntegratedGroundAssessment still has a free-standing unlistedGroundUnfairnessEstablished proposition; the new type has not yet been threaded through the actor-bound claim's assessment list. That migration is deliberately outstanding rather than silently claimed complete.

## Section 9 evidence-bearing Harksen path (23 December 2026)

The newer `Section9EvidenceGroundAssessment` and
`Section9EvidenceActorBoundClaim` provide the evidence-bearing path for
ground-specific unfair-discrimination claims. They are deliberately distinct
from the earlier `Section9IntegratedGroundAssessment` and
`Section9ActorBoundGroundedClaim`, which remain compatibility views.

- Listed grounds retain the section 9(5) route: discrimination plus absence
  of established fairness. The new representation does not require an
  unlisted-ground assessment for listed grounds.
- An unlisted ground can establish unfairness only where an
  `HarksenUnspecifiedGroundIntegratedAssessment` is present, its
  `groundAssessment` is exactly the same Harksen assessment as the parent
  ground record, and its impact-consideration and claimant-borne unfairness
  propositions both hold.
- The evidence-bearing actor-bound claim derives its prohibition routes from
  those assessments and keeps section 8(2) horizontal applicability separate
  from section 9(4) person status.

Proof anchors:
`section9_evidence_unlisted_requires_same_harksen_assessment`,
`section9_evidence_unlisted_requires_claimant_borne_unfairness`,
`section9_evidence_listed_fairness_rebuts_presumption`,
`section9_evidence_unlisted_without_assessment_not_unfair`,
`section9_evidence_claim_no_state_route_no_state_prohibition`, and
`section9_evidence_claim_person_route_requires_section8_two_extent`.

This is a formal structure and proof-boundary improvement, not a finding
that any real-world ground, impact, unfairness, actor status or remedy has
been established. The older compatibility structures have not yet been
removed or migrated; downstream callers should migrate to the evidence-bearing
claim type before the old path is retired.

## Section 9 wrapper migration (23 December 2026)

The clause-specific `Section9ThreeGroundedClaim` and
`Section9FourGroundedClaim` wrappers now consume
`Section9EvidenceActorBoundClaim`, rather than the earlier
`Section9ActorBoundGroundedClaim`. This migrates the clause-specific
prohibition paths to evidence-bearing per-ground assessments.

Additional invariants:
- `section9_evidence_claim_ground_specificity` makes the ground-specific
  decomposition explicit: a claim-level unfair-discrimination finding exists
  exactly when some individual ground assessment supplies discrimination and
  unfairness for that same ground.
- `section9_3_evidence_wrapper_requires_state_route` and
  `section9_4_evidence_wrapper_requires_person_route` preserve the distinct
  actor routes at the clause wrappers.
- The section 8(2) horizontal-applicability predicate remains independent of
  section 9(4) person status.

The superseded `Section9ActorBoundGroundedClaim` has been retired after its two remaining theorem consumers were migrated to `Section9EvidenceActorBoundClaim`. The coarser `Section9IntegratedGroundAssessment` / `Section9IntegratedClaim` model remains as a historical compatibility abstraction with its own proof anchors; the evidence-bearing clause wrappers and section 8(2) route theorems do not consume it. The legacy `Section9ThreeStateClaim` and `Section9FourPersonClaim` remain separate compatibility views because no semantics-preserving total adapter exists from their current fields.

### Missing-evidence and cross-ground boundaries

Added explicit negative-boundary anchors:
- `harksen_unlisted_missing_impact_consideration_blocks_unfairness`
- `harksen_unlisted_missing_claimant_finding_blocks_unfairness`
- `section9_evidence_other_ground_fairness_is_independent`

The first two prevent an unlisted-ground unfairness conclusion when either
impact consideration or the complainant's affirmative unfairness finding is
absent. The third demonstrates that an unfairness proposition for one assessment and a fairness proposition for a distinct assessment can coexist. It is a logical independence property of the model, not a finding that either ground is established on real-world facts.


## Section 9 migration verification and external consumer audit (23 December 2026)

The clause-specific Section 9(3) and 9(4) wrappers now consume `Section9EvidenceActorBoundClaim`; they no longer depend on `Section9ActorBoundGroundedClaim` or the coarse-grained `Section9IntegratedGroundAssessment` path. The latter structures remain inside `Rights.lean` as compatibility representations and retain their existing theorem anchors.

A repository-wide scan enumerated all 17 Lean source files and searched the 16 other Lean modules for references to the old actor-bound/integrated claim types and the migrated wrappers. No external Lean-module consumers were found. This does not establish that the old declarations are unused within `Rights.lean`; internal retirement remains a separate API/declaration audit.

The declaration-order correction and comment repair are verified by full Lean CI on commit `8b713c263e16c44b0ad71736b4f0de1783cd5ecc`, workflow [51260098765](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51260098765). All 37 build jobs and configured repository guards passed, including this dependency guard. Section 9 clause statuses remain PARTIAL / HISTORICAL_SOURCE_ONLY; compilation is not legal acceptance.


The dependency guard additionally checks that each evidence-bearing clause wrapper is declared before theorem signatures that consume it, and that both wrappers' `claim` field uses `Section9EvidenceActorBoundClaim`. This is a source-order/type-boundary regression check, not a substitute for Lean compilation.


## Section 9 internal declaration retirement

The duplicate `Section9ActorBoundGroundedClaim` type has been removed. Its two remaining section 8(2) theorem consumers now use `Section9EvidenceActorBoundClaim`. The dependency guard checks both signatures and rejects reintroduction of the retired type. The older `Section9IntegratedGroundAssessment` and `Section9IntegratedClaim` remain solely as historical coarse-grained compatibility abstractions; they are not the canonical evidence-bearing path.


The cleanup and guard changes passed full Lean CI on commit `b4b312fc9bb0277f38eb11765895035878ac66a6` ([workflow 51261062863](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261062863)). The superseded actor-bound type is absent; the two retained section 8(2) theorem anchors consume the evidence-bearing claim. The older integrated claim/assessment declarations are documented in source as historical compatibility abstractions. Deployment pre-check succeeded; the deployment job was skipped.


The source comments were corrected and compiled on `de878a2a7a55551e4e7a34e22071242e6c45d9b0`; full Lean CI passed in [workflow 51261225108](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51261225108). The evidence-bearing claim is the canonical clause-wrapper path; the integrated model is historical compatibility only.


## Section 12 — section 37(5) protected-extent mapping

The detailed section 12 model maps only three component guarantees to the section 37(5) non-derogable extent register: section 12(1)(d) freedom from torture; section 12(1)(e) freedom from cruel, inhuman or degrading treatment or punishment; and section 12(2)(c) no medical or scientific experiment without informed consent. The remaining section 12 components map to no non-derogable extent in this model.

Proof anchors:
- `section12_non_derogable_extent_catalogue_has_three_entries`
- `section12_non_derogable_extent_catalogue_is_duplicate_free`
- `section12_freedom_security_non_derogable_mapping_is_exact`
- `section12_integrity_non_derogable_mapping_is_exact`
- `section12_non_derogable_extents_are_section37_protected`

The dependency guard requires all five anchors. This formalises the cross-reference between section 12 and the section 37(5) table only; it does not elevate the section 12 clause audit from PARTIAL / HISTORICAL_SOURCE_ONLY or settle interpretation and limitations doctrine.


Verification note: the audit/queue trace mismatch discovered on the first Section 12 integration run was corrected by synchronising the three affected remediation-queue rows. The clause-remediation guard remains exact. Full Lean CI passed on commit `357563d483d1e2e7f388090cd455e4666ae1d2cd` ([workflow 51262231743](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51262231743)).


## Section 12(1)(c) — violence source, actor route and positive State protection

The clause-specific model separates (1) the source of violence, (2) the
constitutional route binding the actor alleged to have inflicted it, and
(3) a State protective-duty assessment where violence is committed by a
third party. Public institutional binding is represented through section
8(1); private natural/juristic-person binding requires an express,
right-specific section 8(2) applicability determination. Actor capacities
are independent rather than mutually exclusive.

The positive State-protection assessment keeps knowledge or reasonable
foreseeability, available protective measures, measures taken, the
constitutional duty, breach, and delictual wrongfulness, negligence and
causation as distinct inputs/findings. It proves both that private violence
can be the subject of a positive State-protection assessment and that the
mere occurrence of private violence does not, by itself, establish a State
duty or breach. The latter is a modelling boundary, not a legal test for
when the duty arises.

Proof anchors:
- `section12_violence_actor_route_requires_relevant_binding_route`
- `section12_positive_state_duty_is_separate_from_private_violence`
- `section12_positive_state_duty_can_address_private_violence`
- `section12_delictual_route_keeps_liability_elements_distinct`

Authority review is recorded in `lean/SECTION12_VIOLENCE_AUTHORITY_REVIEW.md`.
The model does not decide a case-specific duty, breach, negligence,
causation, remedy, horizontal extent or statutory route. Section 12(1)(c)
remains PARTIAL / HISTORICAL_SOURCE_ONLY.


## Section 12(1)(a)–(b) — deprivation of freedom and detention without trial

The clause-specific assessment for section 12(1)(a) separates substantive
and procedural facets. The substantive record retains objectively
determinable purpose, rational connection and just cause; procedural fairness
is a distinct conjunctive facet. The model proves that substantive
justification alone is insufficient. It does not decide the evidential or
doctrinal threshold on particular facts.

Section 12(1)(b) is modelled separately. The presence of pre-trial custody
and pending criminal proceedings does not, by itself, classify detention as
detention without trial. The model retains the legal characterisation,
judicial oversight and section 35 safeguards as separate assessment inputs.
This is not a conclusion that any particular remand detention is lawful.

Authority anchors: *Smit v Minister of Justice and Correctional Services*
[2020] ZACC 29 paras 99–102; *Lawyers for Human Rights v Minister of Home
Affairs* [2017] ZACC 22 paras 32–34; *De Klerk v Minister of Police* [2019]
ZACC 32 paras 62 and 130–160; *Zealand v Minister for Justice and
Constitutional Development* [2008] ZACC 3 paras 34–46.

Proof anchors:
- `section12_1a_justification_requires_substantive_and_procedural_facets`
- `section12_1a_substantive_justification_alone_is_insufficient`
- `section12_1b_pretrial_custody_is_not_automatically_detention_without_trial`

These records do not replace section 35(1), Criminal Procedure Act safeguards,
legality review, section 36 analysis, delictual remedies or fact-specific
evidential assessment. Both clause rows remain PARTIAL /
HISTORICAL_SOURCE_ONLY.


## Section 12(2)(a) — reproductive decision-making

The clause-specific model records the ability to make a decision concerning
reproduction separately from any guaranteed reproductive outcome. It adds an
authority-sensitive assessment with separate fields for the impugned law or
conduct, prevention or inhibition of the decision, reproductive subject
matter, detrimental psychological effect, the claimant's own reproductive
body, a third-party body, and section 36 justification.

**Critical authority distinction — *AB v Minister of Social Development*
[2016] ZACC 43:** Khampepe J's three-part inquiry at paras 70–75 is the
minority approach. Nkabinde J's judgment at paras 307–316 is the majority
judgment. The majority did not accept the minority's application of section
12(2)(a) to the commissioning parent's decision in the circumstances of
surrogacy where the claimant's own body was not implicated and the surrogate's
body was. The model therefore records the minority's three-part approach as
an attributed approach, not as a universal binding test. It separately
records the majority's own-body focus and the case-specific holding. It does
not attempt to derive a comprehensive majority test from the case.

The model also keeps identification of an interference distinct from
section 36 justification. Neither an interference nor a reproductive
decision-making right guarantees a particular outcome or a positive
entitlement to a specific reproductive technology.

Proof anchors:
- `section12_2a_minority_test_requires_interference_reproductive_subject_and_psychological_effect`
- `section12_2a_decision_protection_does_not_guarantee_specific_outcome`
- `section12_2a_minor_approach_can_diverge_from_own_body_focus`

Authority anchors: *AB* [2016] ZACC 43 (Khampepe J, minority, paras 70–75,
93–96, 129–130; Nkabinde J, majority, paras 307–316); *Christian Lawyers
Association v Minister of Health* 2004 (10) BCLR 1086 (T) (High Court
treatment of reproductive choice in the termination-of-pregnancy context).
The *AB* majority/minority distinction is mandatory in any subsequent
doctrinal synthesis.

Section 12(2)(a) remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does
not determine the legal scope of every reproductive decision, the effect of
consent/capacity, statutory eligibility, reproductive healthcare duties,
third-party interests, section 36 proportionality, remedies or the
fact-specific application of any statutory scheme.


## Section 12(2)(b) — security in and control over the body

The model gives separate predicates to bodily security (protection against
intrusion into the claimant's body) and bodily control (interference with the
claimant's ability to exercise autonomy over their own body). The distinction
is consistent with the text and the separate treatment of sections 12(2)(a)
and (b) in *AB*; the *AB* judgments must still be read with their majority /
minority attribution recorded above.

Consent, capacity and voluntariness, a lawful basis, and section 36
justification are separate fields. The model does not treat every
non-consensual bodily intervention as automatically unlawful, nor does it
treat the existence of a statutory basis as sufficient proof of constitutional
justification. Section 12(2)(c)'s express informed-consent protection for
medical or scientific experiments remains a distinct clause and is not
imported wholesale into every section 12(2)(b) bodily intervention.

Proof anchors:
- `section12_2b_interference_requires_claimant_body_and_security_or_control`
- `section12_2b_security_and_control_can_be_independently_engaged`
- `section12_2b_absence_of_consent_is_not_the_entire_justification_analysis`
- `section12_2b_lawful_basis_alone_does_not_establish_justification`

Authority anchors: *AB and Another v Minister of Social Development* [2016]
ZACC 43 (majority, Nkabinde J, paras 307–316; minority, Khampepe J, paras
70–72); *S v Orrie and Another* [2003] ZAWCHC 63, particularly paras 13–17
(on statutory authority and the constitutional treatment of non-consensual
blood sampling; the judgment's reasoning is not elevated to Constitutional
Court authority). The National Health Act 61 of 2003 and its consent,
health-user-rights and treatment provisions require separate current-text
reconciliation before the model is applied to clinical treatment.

Section 12(2)(b) remains PARTIAL / HISTORICAL_SOURCE_ONLY. The model does not
decide the full scope of bodily autonomy, medical decision-making capacity,
emergency treatment, refusal of treatment, statutory authorisation, section
36 proportionality, or fact-specific application.

## Section 14 — privacy and the general limitation clause

The existing universal privacy model and four-item source catalogue remain
unchanged. The additional `Section14PrivacyLimitationAssessment` separates
whether a prima facie privacy interference is established from whether that
interference is constitutionally permitted under section 36. Where an
interference is established, the typed `LimitationAssessment.permitted`
predicate is required. Where no interference is established, section 36
justification is not a prerequisite. The model does not assume that every
search, seizure or communications interference automatically violates
section 14.

Proof anchors:
- `section14_privacy_interference_requires_section36_justification`
- `section14_no_privacy_interference_needs_no_section36_justification`

This is a Constitution-only cross-clause integration. The substantive
thresholds for privacy interference and fact-specific section 36 balancing
remain open; the section 14 row remains `TARGETED_MODEL_REVIEWED` /
`HISTORICAL_SOURCE_ONLY`.

## Section 13 — slavery, servitude and forced labour

The section 13 source catalogue contains three distinct prohibitions, each
mapped to a universal person-level protection. The Constitution's own
section 37(5)(c) table protects only the slavery and servitude extents from
emergency derogation. The model maps those two categories to
`NonDerogableExtent.section13Slavery` and
`NonDerogableExtent.section13Servitude`; it deliberately gives forced labour
no section 37(5)(c) protected-extent mapping.

Proof anchors:
- `section13_non_derogable_mapping_is_exact`
- `section13_non_derogable_extents_have_two_distinct_entries`
- `section13_non_derogable_extents_are_section37_protected`
- `section13_forced_labour_has_no_section37_5_non_derogable_mapping`

This is a transcription of the constitutional cross-reference, not a
conclusion that forced labour is otherwise unregulated or automatically
derogable in every setting. The section 13 categories' substantive boundaries
and factual classification remain unresolved. The 101-effect replay of the
eighteen enacted Constitutional Amendment Acts records no direct amendment
effect targeting section 13; that bounded finding does not certify every
indirect or transitional consequence.

## Section 12(2)(c) — experimentation without informed consent

The model `Section12ExperimentConsentAssessment` separates the constitutional
predicate (living person, medical or scientific experiment, subjection, and
absence of informed consent) from the evidential quality of consent and from
statutory/research-governance gates.

The declared consent evidence dimensions are specificity to the experiment,
voluntariness, participant understanding, assessment of capacity or any
representation route, and disclosure of the research/experiment's objects and
possible positive and negative health consequences. These are not declared an
exhaustive judicial definition of informed consent.

The National Health Act 61 of 2003, section 71, is modelled as a separate
statutory gate: written consent, disclosure of objects and possible positive
and negative health consequences, and compliance with the prescribed manner.
Minor-specific safeguards are recorded separately. The 2014 Regulations
separately require registered research ethics committee review for health
research involving human participants, appropriate consent processes and
specific participant information. Ethics approval is not a substitute for
participant consent; neither is a signed form alone proof of disclosure or
comprehension.

The model does not equate medical treatment with experimentation, nor does it
decide the full constitutional boundary of "medical or scientific
experiments". It does not settle capacity, substitute consent, withdrawal,
therapeutic/non-therapeutic minor research, or the complete current statutory
position.

Proof anchors:
- `section12_2c_prohibition_requires_experiment_and_absence_of_informed_consent`
- `section12_2c_medical_treatment_without_experiment_is_not_enough`
- `section12_2c_ethics_approval_does_not_substitute_for_informed_consent`
- `section12_2c_written_form_alone_does_not_establish_disclosure`
- `section12_2c_section71_requirements_are_separately_recorded`

All Section 12(2)(c) audit and remediation records remain PARTIAL /
HISTORICAL_SOURCE_ONLY pending full source reconciliation and independent
legal review.

The separate health-consent authority register (`HEALTH_CONSENT_AUTHORITY_REGISTER.tsv`)
also identifies National Health Act section 11. For a health service provided
by a health establishment for experimental or research purposes, section 11
requires prior written authorisation by the user, responsible treating
provider, head of the establishment and relevant health research ethics
committee (or authorised delegate). This is a distinct statutory route from
section 71's written consent for research or experimentation on a living
person. The model now records the section 11 authorisations independently
and proves that the section 11 authorisation record does not itself establish
the section 71 written-consent gate.

The NDoH 2024 Guidelines v3.2 (document history updated May 2026) describe
informed consent as a voluntary, information-based process, potentially
ongoing and renegotiated as research develops. They address comprehension,
undue influence, refusal, withdrawal, minors and adults with factual
decision-making incapacity. They also contemplate REC-approved waivers and
alternative consent formats in specified circumstances.

A statutory tension is deliberately left unresolved: NHA s 71 states that
research or experimentation on a living person may only be conducted in the
prescribed manner and with written consent. The Guidelines discuss waiver
and alternative-format pathways while acknowledging the Act's written-
consent requirement. The model records an REC waiver or alternative format
as a separate ethics decision; it does not treat either as constitutional
informed consent or as an automatic exception to s 71. Further legal
interpretation is required before encoding a legal exception.

## Section 12(1)(c) — positive State protection against third-party violence

The `Section12PositiveStateProtectionAssessment` records more than the
existence of private violence. Its `contextualReviewComplete` predicate
requires separate assessment of:
- whether the risk concerned a specific person or class;
- the nature, severity and likelihood of the risk;
- its timeframe and immediacy;
- State knowledge or reasonable foreseeability;
- the constitutional/statutory mandate and institutional control/function;
- reasonable measures available;
- operational resources and priorities;
- measures actually taken and the reasonableness of those measures; and
- alternative accountability or remedial routes.

The review-completeness predicate is not a substantive threshold for a duty
and does not require that each underlying factual proposition be true. The
model keeps assessment-completed flags distinct from the truth values being
assessed. A contextual record can therefore be complete while the evidence
does not establish a positive duty.

The delictual route now records wrongfulness, negligence/fault, damage and
causation separately from the public-law duty/breach. A constitutional
protective-duty breach alone does not prove a damages claim.

Authority anchors:
- *Carmichele v Minister of Safety and Security* [2001] ZACC 22, paras 25,
  43–45 and 62.
- *Van Eeden v Minister of Safety and Security* [2002] ZASCA 132, paras
  13–18.
- *Minister of Safety and Security v Van Duivenboden* [2002] ZASCA 79,
  paras 20–23 (accountability, alternative remedies, operational choices,
  resources and priorities).
- *Rail Commuters Action Group v Transnet Ltd t/a Metrorail* [2004] ZACC 20,
  paras 84–88 (context-driven public duty to ensure reasonable security
  measures; nature of duty, institutional function, social/economic context,
  threat and harm intensity).
- *Mashongwa v Passenger Rail Agency of South Africa* [2015] ZACC 36,
  paras 13, 18, 29–42, 52 and 66–70 (unanimous judgment; reasonable organ of
  State standard, evidence of resources and available measures, distinct
  wrongfulness, negligence and causation).
- *AK v Minister of Police* [2022] ZACC 14: Tlaletsi AJ's majority judgment
  at paras 1–129 and Theron J's concurring judgment at paras 130–148. The
  case addresses police search/investigation obligations and harm from
  omissions. The separate Pillay AJ dissent at paras 149–287 is not treated
  as the majority holding.

These authorities do not establish one universal operational-risk formula.
The positive duty and reasonable measures inquiry remains context-sensitive.
The model deliberately avoids hard-coding a single foreseeability or
immediacy threshold as a universal rule.

The contextual positive-protection review now records explicit assessment of
the section 7(2) duty to protect, the applicability of section 205(3)'s police
mandate, and whether section 39(2) common-law development is implicated.
These are assessment flags, not presumptions that section 205(3) applies to
every State institution or that every case requires common-law development.
The source and scope of any case-specific duty remain legal inputs.

Section 12(2)(a) and (b) now carry a typed `LimitationAssessment` record.
Their justification predicates derive from `LimitationAssessment.permitted`
rather than a free-standing Boolean. Illustrative true/false witness values
exercise the shared section 36 model only; they are not findings about any
real law or interference. The section 36 factors remain case-sensitive and
only factors relevant to the particular limitation must be taken into
account.

The `Section12PositiveProtectionRemedyAssessment` links the Section 12(1)(c)
public-law breach route to the section 38 `Section38RemedyAssessment`.
Public-law relief requires the section 38 necessity-and-tailoring assessment.
The separate delictual damages route continues to require wrongfulness,
negligence/fault, damage and causation; a theorem witness shows that
appropriate public-law relief does not itself establish damages liability.

## Section 15 — subsection 15(1) freedoms and the general limitation clause

- `section15_freedom_interference_requires_section36_justification`
- `section15_no_freedom_interference_needs_no_section36_justification`

These anchors apply the shared typed section 36 assessment only after a
prima facie interference with a section 15(1) freedom is identified. They do
not classify every section 15(2) observance or section 15(3) recognition
arrangement as such an interference.

## Section 16 — exact subsection 16(2) exclusions and section 36

- `section16_has_three_expression_exclusions`
- `section16_expression_exclusions_are_duplicate_free`
- `section16_every_expression_exclusion_is_listed`
- `section16_has_four_hatred_grounds`
- `section16_hatred_grounds_are_duplicate_free`
- `section16_every_hatred_ground_is_listed`
- `section16_expression_interference_requires_section36_justification`
- `section16_no_expression_interference_needs_no_section36_justification`

The three subsection 16(2) categories and four grounds for the hatred limb
are separately enumerated, with exact catalogue checks. The section 36 route
applies only after a prima facie interference with expression protected by
section 16(1) is identified; subsection 16(2)'s scope exclusions are not
relabelled as section 36 limitations.

## Sections 17 and 18 — assembly, association and section 36

- `section17_protected_assembly_interference_requires_section36_justification`
- `section17_no_protected_assembly_interference_needs_no_section36_justification`
- `section18_association_interference_requires_section36_justification`
- `section18_no_association_interference_needs_no_section36_justification`

For section 17, peacefulness and being unarmed remain the constitutional
conditions defining the protected exercise; the typed section 36 route is
separate and applies only after prima facie interference with such an
exercise is established. Section 18's universal association entitlement is
likewise kept separate from the fact-specific section 36 assessment.

## Section 19 — political-rights clauses and section 36

- `section19_has_four_distinct_numbered_rights_clauses`
- `section19_numbered_rights_clauses_are_duplicate_free`
- `section19_every_numbered_rights_clause_is_listed`
- `section19_political_rights_interference_requires_section36_justification`
- `section19_no_political_rights_interference_needs_no_section36_justification`

The four catalogue entries correspond to section 19(1), 19(2), 19(3)(a)
and 19(3)(b). The existing model's distinction between citizen and
adult-citizen entitlements remains intact. The typed section 36 route applies
only after prima facie interference with an entitlement within one of these
clauses is established.

## Section 86 — presidential election and Schedule 3 Part A

- `section86_schedule3_presidential_process_is_valid`
- `section86_schedule3_process_is_bound_and_valid`
- `section86_presiding_judge_is_authorised`
- `section86_election_occurs_on_authorised_occasion`

The Executive module imports the Schedule model explicitly. A PresidentialElection now carries a typed Schedule3ElectionProcess bound to the National Assembly presidential election, plus a valid Schedule3Rulemaking record. This connects the constitutional office-specific election rule to Schedule 3 Part A's forum, nomination, ballot, elimination, tie and further-meeting requirements rather than treating the cross-reference as an unstructured Boolean.

## Section 20 — non-deprivation of citizenship and section 36

- `section20_citizenship_deprivation_requires_section36_justification`
- `section20_no_citizenship_deprivation_needs_no_section36_justification`

The universal citizen-specific prohibition remains unchanged. The typed
section 36 assessment is a separate constitutional layer and is required
only where prima facie deprivation engaging section 20 is established.
The model does not conclude that any particular deprivation is justifiable.

## Section 21 — movement, exit, residence and section 36

- `section21_has_four_numbered_movement_clauses`
- `section21_movement_clauses_are_duplicate_free`
- `section21_every_movement_clause_is_listed`
- `section21_movement_rights_interference_requires_section36_justification`
- `section21_no_movement_rights_interference_needs_no_section36_justification`

The four catalogue entries preserve the distinction between rights held by
everyone (movement and exit) and those held by citizens (entry, remaining,
residence and passport). The typed section 36 route does not alter those
holder conditions.


## Sections 173–174 — judicial authority, appointments and Schedule 2

- `section173_authority_is_limited_to_three_named_courts`
- `section173_process_regulation_requires_interests_of_justice`
- `section173_common_law_development_requires_interests_of_justice`
- `section174_cc_other_judge_rejection_with_supplement_is_valid`
- `section174_other_court_judge_without_jsc_advice_is_invalid`
- `section174_other_judicial_officer_fair_process_is_valid`
- `section174_judge_oath_before_functions_is_valid`
- `section174_other_officer_oath_before_functions_is_valid`
- `section174_judicial_functions_before_oath_is_invalid`

The Judiciary module imports the in-repository Schedules module because
section 174(8) expressly requires the Schedule 2 oath or solemn affirmation
before judicial functions begin. The proof chain binds judges/acting judges
to Schedule 2 item 6(1)–(2), and other judicial officers to item 6(3)'s
nationally prescribed route. This is a constitutional internal dependency;
the contents of the referenced national legislation are not audited here.


## Section 175 — acting judicial appointments (Seventeenth Amendment)

- `section175_acting_constitutional_court_appointment_conditions`
- `section175_acting_deputy_chief_justice_eligibility`
- `section175_acting_constitutional_court_judge_has_no_s1744_rank_condition`
- `section175_senior_appointment_without_recommendation_is_invalid`
- `section175_senior_appointment_without_chief_justice_concurrence_is_invalid`
- `section175_other_court_must_appoint_after_consultation`
- `section175_other_court_appointment_without_senior_judge_consultation_is_invalid`

Section 175 is the Seventeenth Amendment's full substitution. The two
appointment routes remain distinct: the President's permissive senior-court
route has vacancy/absence, recommendation and concurrence conditions; the
justice Cabinet member's other-court route uses mandatory language and
requires consultation with the senior judge. The section 174(4) prior-
appointment condition applies only to an acting Deputy Chief Justice.


## Section 176 — judicial tenure and remuneration

- `section176_twelve_year_limit_can_occur_first`
- `section176_age_limit_can_occur_first`
- `section176_ordinary_term_cannot_end_before_either_limit`
- `section176_statutory_extension_is_exception`
- `section176_constitutional_court_term_is_nonrenewable`
- `section176_term_beyond_ordinary_limit_requires_act_extension`
- `section176_other_judges_hold_office_until_statutory_discharge`
- `section176_judicial_remuneration_protection_is_compliant`
- `section176_reduction_of_judicial_remuneration_is_noncompliant`

The Constitutional Court term model is kept separate from the general
judicial-remuneration protection. Section 176(2)'s statutory discharge
reference is represented as a bounded dependency; the external Act is not
researched in this workstream. The Sixth Amendment substitution is the
current constitutional wording for section 176(1).


## Section 177 — removal and suspension of judges

- `section177_incapacity_ground_is_sufficient`
- `section177_gross_incompetence_ground_is_sufficient`
- `section177_gross_misconduct_ground_is_sufficient`
- `section177_removal_without_any_jsc_ground_is_invalid`
- `section177_two_thirds_boundary_is_sufficient`
- `section177_below_two_thirds_is_insufficient`
- `section177_president_must_remove_after_resolution`
- `section177_resolution_without_presidential_removal_is_invalid`
- `section177_suspension_requires_jsc_procedure_and_advice`
- `section177_suspension_without_jsc_advice_is_invalid`
- `section177_suspension_without_pending_procedure_is_invalid`

The model distinguishes the three alternative JSC findings, the two-thirds
vote of the full National Assembly membership, the President's mandatory
removal duty after a qualifying resolution, and the separate discretionary
suspension route requiring both a pending procedure and JSC advice.


## Section 178 — Judicial Service Commission

- `section178_valid_composition_is_valid`
- `section178_required_officeholders_are_present`
- `section178_membership_numbers_and_thresholds`
- `section178_one_k_requires_each_division_officeholder_or_validly_designated_alternate`
- `section178_valid_additional_rules_is_valid`
- `section178_professional_excess_without_consultation_is_invalid`
- `section178_three_NCOP_member_tenure_ends_on_joint_replacement_or_vacancy`
- `section178_four_commission_powers_and_functions`
- `section178_non_appointment_business_and_advisory_power`
- `section178_majority_decision_is_valid_proof`
- `section178_six_decision_requires_majority_of_all_members`
- `section178_seven_deputy_chief_justice_acts_when_required`
- `section178_seven_deputy_sca_president_acts_when_required`
- `section178_judge_president_alternate_is_permitted`
- `section178_judge_president_alternate_wrong_manner_is_invalid`
- `section178_judge_president_alternate_without_temporary_inability_is_invalid`

The alternate-category model contains five subsection (8) categories,
including the Judge President designated under subsection (1)(c). The
Second, Sixth and Seventeenth Amendment replay rows preserve the successive
office titles and the specific-Division trigger; they are not collapsed into
one undated rule.


## Section 179 — prosecuting authority

- `section179_valid_national_prosecuting_authority_is_compliant`
- `section179_multiple_prosecuting_authorities_is_noncompliant`
- `section179_ndpp_appointment_by_president_as_head_is_valid`
- `section179_review_power_does_not_compel_review`
- `section179_review_with_all_representations_is_valid`
- `section179_intervention_is_discretionary`
- `section179_intervention_without_directive_breach_is_invalid`
- `section179_authority_without_final_ministerial_responsibility_is_noncompliant`
- `section179_authority_without_residual_legislation_is_noncompliant`

Section 179's mandatory policy/directive duties are distinguished from the
NDPP's discretionary intervention and review powers. A review requires
consultation with the relevant DPP and representations from the accused,
complainant and any other person or party the NDPP considers relevant,
within the specified period. References to Acts are recorded as bounded
constitutional dependencies; their contents are not audited here.


## Section 196 — Public Service Commission

- `section196_requires_single_national_commission`
- `section196_commission_independence_and_impartiality_are_required`
- `section196_state_must_assist_and_protect_commission`
- `section196_interference_with_commission_is_prohibited`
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

Section 196's 41 numbered records are mapped to clause-specific proof sets.
The model distinguishes the single national Commission, its independence,
the State's assistance/protection duty and non-interference prohibition,
each listed standing function and the conditional additional-function route,
accountability and annual reporting, the fourteen-member national/provincial
composition, both appointment routes and their majority conditions,
commissioner eligibility and renewable-once tenure, the three alternative
removal grounds, the relevant committee finding, majority resolution,
the two mandatory presidential-removal triggers, and the conditional
provincial exercise authority. References to other Acts remain bounded
constitutional dependencies; their contents are outside this workstream.


## Section 197 — Public Service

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

The Section 197 model is now limited to the Constitution's own propositions:
the public service's existence, statutory functioning and structure, loyal
execution of lawful government policy, regulated employment conditions,
fair-pension entitlement and regulation, the two political-neutrality
prohibitions, and the five provincial personnel responsibilities subject to
their own-administration and uniform-norms conditions. Earlier broad fields
that imported ability/objectivity/fairness or a general non-discrimination
standard have been removed from this Section 197 model because those words
are not stated in section 197 itself.


## Historical First Amendment Schedule 2 state

- `FirstAmendmentSchedule2Administrator`
- `FirstAmendmentSchedule2Item1`
- `first_amendment_schedule2_historical_item1_covers_acting_president`

The historical President of the Constitutional Court / designated-judge
route is distinct from the Sixth Amendment's replacement Schedule 2 and its
Chief Justice route.

## Twelfth Amendment section 103(3) timing boundary

- `section103_advance_implementing_act_is_permitted`
- `section103_transfer_before_amendment_effect_is_invalid`
- `section103_all_transfers_after_amendment_are_valid`

The model permits advance enactment and implementation of the consequential
Act but requires the constitutional amendment to have taken effect before
any listed provincial transfer.
