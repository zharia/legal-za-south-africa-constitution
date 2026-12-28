import Lean

/-!
# Chapter 7: Local Government

This module formalises the constitutional status, objects, categories,
competence and core decision-making rules of municipalities and their
Municipal Councils.
-/

namespace SouthAfricaConstitution.LocalGovernment

inductive MunicipalityCategory where
  | categoryA
  | categoryB
  | categoryC
  deriving DecidableEq, Repr

/-- Ontology: `ZA-CONST:Institution` and `ZA-CONST:Competence`. -/
structure MunicipalityStatus where
  establishedForWholeRepublic : Prop
  authorityVestedInMunicipalCouncil : Prop
  governsLocalAffairsOnOwnInitiative : Prop
  subjectToConstitutionAndNationalProvincialLaw : Prop

def MunicipalityStatus.compliant (m : MunicipalityStatus) : Prop :=
  m.establishedForWholeRepublic ∧ m.authorityVestedInMunicipalCouncil ∧
  m.governsLocalAffairsOnOwnInitiative ∧
  m.subjectToConstitutionAndNationalProvincialLaw

/-- Section 151(4): national and provincial government are separately
prohibited from compromising or impeding the ability or right to exercise
municipal powers or perform municipal functions. -/
structure MunicipalHigherSphereNonInterference where
  nationalDoesNotCompromiseAbilityToExercisePowers : Prop
  nationalDoesNotCompromiseAbilityToPerformFunctions : Prop
  nationalDoesNotCompromiseRightToExercisePowers : Prop
  nationalDoesNotCompromiseRightToPerformFunctions : Prop
  nationalDoesNotImpedeAbilityToExercisePowers : Prop
  nationalDoesNotImpedeAbilityToPerformFunctions : Prop
  nationalDoesNotImpedeRightToExercisePowers : Prop
  nationalDoesNotImpedeRightToPerformFunctions : Prop
  provincialDoesNotCompromiseAbilityToExercisePowers : Prop
  provincialDoesNotCompromiseAbilityToPerformFunctions : Prop
  provincialDoesNotCompromiseRightToExercisePowers : Prop
  provincialDoesNotCompromiseRightToPerformFunctions : Prop
  provincialDoesNotImpedeAbilityToExercisePowers : Prop
  provincialDoesNotImpedeAbilityToPerformFunctions : Prop
  provincialDoesNotImpedeRightToExercisePowers : Prop
  provincialDoesNotImpedeRightToPerformFunctions : Prop

def MunicipalHigherSphereNonInterference.compliant
    (n : MunicipalHigherSphereNonInterference) : Prop :=
  n.nationalDoesNotCompromiseAbilityToExercisePowers ∧
  n.nationalDoesNotCompromiseAbilityToPerformFunctions ∧
  n.nationalDoesNotCompromiseRightToExercisePowers ∧
  n.nationalDoesNotCompromiseRightToPerformFunctions ∧
  n.nationalDoesNotImpedeAbilityToExercisePowers ∧
  n.nationalDoesNotImpedeAbilityToPerformFunctions ∧
  n.nationalDoesNotImpedeRightToExercisePowers ∧
  n.nationalDoesNotImpedeRightToPerformFunctions ∧
  n.provincialDoesNotCompromiseAbilityToExercisePowers ∧
  n.provincialDoesNotCompromiseAbilityToPerformFunctions ∧
  n.provincialDoesNotCompromiseRightToExercisePowers ∧
  n.provincialDoesNotCompromiseRightToPerformFunctions ∧
  n.provincialDoesNotImpedeAbilityToExercisePowers ∧
  n.provincialDoesNotImpedeAbilityToPerformFunctions ∧
  n.provincialDoesNotImpedeRightToExercisePowers ∧
  n.provincialDoesNotImpedeRightToPerformFunctions

/-- Section 152(2): the municipality must strive to achieve the subsection
(1) objects, subject to both financial and administrative capacity. -/
structure MunicipalObjectsDuty where
  strivesToAchieveSection152Objects : Prop
  withinFinancialCapacity : Prop
  withinAdministrativeCapacity : Prop

def MunicipalObjectsDuty.compliant (d : MunicipalObjectsDuty) : Prop :=
  d.strivesToAchieveSection152Objects ∧
  d.withinFinancialCapacity ∧ d.withinAdministrativeCapacity

/-- Ontology: `ZA-CONST:LegalNorm` and `ZA-CONST:Duty`. Section 152(1): the five objects of local government. -/
inductive LocalGovernmentObject where
  | democraticAndAccountableLocalGovernment
  | sustainableCommunityServices
  | socialAndEconomicDevelopment
  | safeAndHealthyEnvironment
  | communityInvolvement
  deriving DecidableEq, Repr

def section152Objects : List LocalGovernmentObject :=
  [ .democraticAndAccountableLocalGovernment, .sustainableCommunityServices
  , .socialAndEconomicDevelopment, .safeAndHealthyEnvironment
  , .communityInvolvement ]

theorem local_government_has_five_constitutional_objects :
    section152Objects.length = 5 := by rfl

/-- Ontology: `ZA-CONST:Duty`. Section 153(1): the administration/planning
process, its two stated purposes, and participation in both spheres'
development programmes. The capacity qualification belongs to section 152(2).
-/
structure MunicipalDevelopmentDuty where
  structuresAndManagesAdministrationBudgetingAndPlanning : Prop
  prioritisesBasicCommunityNeeds : Prop
  promotesSocialAndEconomicDevelopment : Prop
  participatesInNationalDevelopmentProgrammes : Prop
  participatesInProvincialDevelopmentProgrammes : Prop

def MunicipalDevelopmentDuty.compliant
    (d : MunicipalDevelopmentDuty) : Prop :=
  d.structuresAndManagesAdministrationBudgetingAndPlanning ∧
  d.prioritisesBasicCommunityNeeds ∧
  d.promotesSocialAndEconomicDevelopment ∧
  d.participatesInNationalDevelopmentProgrammes ∧
  d.participatesInProvincialDevelopmentProgrammes

/-- Ontology: `ZA-CONST:Institution` and `ZA-CONST:Competence`. Section 155(1): the constitutional authority arrangement for each
municipality category. -/
structure MunicipalityCategoryDefinition where
  category : MunicipalityCategory
  hasExclusiveAuthority : Prop
  sharesAuthorityWithCategoryC : Prop
  categoryCAuthorityCoversMultipleMunicipalities : Prop

def MunicipalityCategoryDefinition.valid
    (d : MunicipalityCategoryDefinition) : Prop :=
  match d.category with
  | .categoryA => d.hasExclusiveAuthority
  | .categoryB => d.sharesAuthorityWithCategoryC
  | .categoryC => d.categoryCAuthorityCoversMultipleMunicipalities

/-- Ontology: `ZA-CONST:Duty` and `ZA-CONST:Procedure`. Section 154: support/capacity-building and prior public comment on draft
legislation affecting local government. -/
structure IntergovernmentalMunicipalSupport where
  nationalGovernmentUsesLegislativeMeasures : Prop
  nationalGovernmentUsesOtherMeasures : Prop
  provincialGovernmentUsesLegislativeMeasures : Prop
  provincialGovernmentUsesOtherMeasures : Prop
  capacityToManageOwnAffairsSupportedAndStrengthened : Prop
  capacityToExercisePowersSupportedAndStrengthened : Prop
  capacityToPerformFunctionsSupportedAndStrengthened : Prop
  draftAffectsLocalGovernmentStatusInstitutionsPowersOrFunctions : Prop
  draftPublishedForPublicComment : Prop
  draftPublishedBeforeIntroduction : Prop
  organisedLocalGovernmentHasOpportunityToMakeRepresentations : Prop
  municipalitiesHaveOpportunityToMakeRepresentations : Prop
  otherInterestedPersonsHaveOpportunityToMakeRepresentations : Prop

def IntergovernmentalMunicipalSupport.compliant
    (s : IntergovernmentalMunicipalSupport) : Prop :=
  s.nationalGovernmentUsesLegislativeMeasures ∧
  s.nationalGovernmentUsesOtherMeasures ∧
  s.provincialGovernmentUsesLegislativeMeasures ∧
  s.provincialGovernmentUsesOtherMeasures ∧
  s.capacityToManageOwnAffairsSupportedAndStrengthened ∧
  s.capacityToExercisePowersSupportedAndStrengthened ∧
  s.capacityToPerformFunctionsSupportedAndStrengthened ∧
  (s.draftAffectsLocalGovernmentStatusInstitutionsPowersOrFunctions →
    s.draftPublishedForPublicComment ∧
    s.draftPublishedBeforeIntroduction ∧
    s.organisedLocalGovernmentHasOpportunityToMakeRepresentations ∧
    s.municipalitiesHaveOpportunityToMakeRepresentations ∧
    s.otherInterestedPersonsHaveOpportunityToMakeRepresentations)

theorem section154_1_support_duty_covers_each_sphere_and_capacity_dimension
    (s : IntergovernmentalMunicipalSupport) (h : s.compliant) :
    s.nationalGovernmentUsesLegislativeMeasures ∧
    s.nationalGovernmentUsesOtherMeasures ∧
    s.provincialGovernmentUsesLegislativeMeasures ∧
    s.provincialGovernmentUsesOtherMeasures ∧
    s.capacityToManageOwnAffairsSupportedAndStrengthened ∧
    s.capacityToExercisePowersSupportedAndStrengthened ∧
    s.capacityToPerformFunctionsSupportedAndStrengthened :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1,
    h.2.2.2.2.2.1, h.2.2.2.2.2.2.1⟩

theorem section154_2_publication_and_participation_triggered_only_by_affected_draft
    (s : IntergovernmentalMunicipalSupport) (h : s.compliant)
    (hAffected : s.draftAffectsLocalGovernmentStatusInstitutionsPowersOrFunctions) :
    s.draftPublishedForPublicComment ∧
    s.draftPublishedBeforeIntroduction ∧
    s.organisedLocalGovernmentHasOpportunityToMakeRepresentations ∧
    s.municipalitiesHaveOpportunityToMakeRepresentations ∧
    s.otherInterestedPersonsHaveOpportunityToMakeRepresentations :=
  h.2.2.2.2.2.2.2 hAffected

/-- Section 154(2): a draft that does not affect local-government status,
institutions, powers or functions does not trigger this publication duty. -/
def section154_unaffected_draft_needs_no_section154_publication :
    IntergovernmentalMunicipalSupport where
  nationalGovernmentUsesLegislativeMeasures := True
  nationalGovernmentUsesOtherMeasures := True
  provincialGovernmentUsesLegislativeMeasures := True
  provincialGovernmentUsesOtherMeasures := True
  capacityToManageOwnAffairsSupportedAndStrengthened := True
  capacityToExercisePowersSupportedAndStrengthened := True
  capacityToPerformFunctionsSupportedAndStrengthened := True
  draftAffectsLocalGovernmentStatusInstitutionsPowersOrFunctions := False
  draftPublishedForPublicComment := False
  draftPublishedBeforeIntroduction := False
  organisedLocalGovernmentHasOpportunityToMakeRepresentations := False
  municipalitiesHaveOpportunityToMakeRepresentations := False
  otherInterestedPersonsHaveOpportunityToMakeRepresentations := False

theorem section154_unaffected_draft_without_publication_is_compliant :
    section154_unaffected_draft_needs_no_section154_publication.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_unaffected_draft_needs_no_section154_publication]

/-- An affected draft published only after introduction fails section 154(2). -/
def section154_affected_draft_published_too_late :
    IntergovernmentalMunicipalSupport where
  nationalGovernmentUsesLegislativeMeasures := True
  nationalGovernmentUsesOtherMeasures := True
  provincialGovernmentUsesLegislativeMeasures := True
  provincialGovernmentUsesOtherMeasures := True
  capacityToManageOwnAffairsSupportedAndStrengthened := True
  capacityToExercisePowersSupportedAndStrengthened := True
  capacityToPerformFunctionsSupportedAndStrengthened := True
  draftAffectsLocalGovernmentStatusInstitutionsPowersOrFunctions := True
  draftPublishedForPublicComment := True
  draftPublishedBeforeIntroduction := False
  organisedLocalGovernmentHasOpportunityToMakeRepresentations := True
  municipalitiesHaveOpportunityToMakeRepresentations := True
  otherInterestedPersonsHaveOpportunityToMakeRepresentations := True

theorem section154_affected_draft_published_after_introduction_is_invalid :
    ¬ section154_affected_draft_published_too_late.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_affected_draft_published_too_late]

/-- A fully compliant affected draft demonstrates that the two
subsections can be satisfied together without treating actual submissions
as mandatory: the constitutional duty is to provide an opportunity. -/
def section154_compliant_affected_draft : IntergovernmentalMunicipalSupport where
  nationalGovernmentUsesLegislativeMeasures := True
  nationalGovernmentUsesOtherMeasures := True
  provincialGovernmentUsesLegislativeMeasures := True
  provincialGovernmentUsesOtherMeasures := True
  capacityToManageOwnAffairsSupportedAndStrengthened := True
  capacityToExercisePowersSupportedAndStrengthened := True
  capacityToPerformFunctionsSupportedAndStrengthened := True
  draftAffectsLocalGovernmentStatusInstitutionsPowersOrFunctions := True
  draftPublishedForPublicComment := True
  draftPublishedBeforeIntroduction := True
  organisedLocalGovernmentHasOpportunityToMakeRepresentations := True
  municipalitiesHaveOpportunityToMakeRepresentations := True
  otherInterestedPersonsHaveOpportunityToMakeRepresentations := True

theorem section154_compliant_affected_draft_is_valid :
    section154_compliant_affected_draft.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_compliant_affected_draft]

/-- Each independent support/capacity limb in subsection (1) is necessary
to the modelled cumulative duty. -/
def section154_missing_national_legislative_measure :=
  { section154_compliant_affected_draft with
    nationalGovernmentUsesLegislativeMeasures := False }

theorem section154_missing_national_legislative_measure_is_invalid :
    ¬ section154_missing_national_legislative_measure.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_missing_national_legislative_measure,
    section154_compliant_affected_draft]

def section154_missing_national_other_measure :=
  { section154_compliant_affected_draft with
    nationalGovernmentUsesOtherMeasures := False }

theorem section154_missing_national_other_measure_is_invalid :
    ¬ section154_missing_national_other_measure.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_missing_national_other_measure,
    section154_compliant_affected_draft]

def section154_missing_provincial_legislative_measure :=
  { section154_compliant_affected_draft with
    provincialGovernmentUsesLegislativeMeasures := False }

theorem section154_missing_provincial_legislative_measure_is_invalid :
    ¬ section154_missing_provincial_legislative_measure.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_missing_provincial_legislative_measure,
    section154_compliant_affected_draft]

def section154_missing_provincial_other_measure :=
  { section154_compliant_affected_draft with
    provincialGovernmentUsesOtherMeasures := False }

theorem section154_missing_provincial_other_measure_is_invalid :
    ¬ section154_missing_provincial_other_measure.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_missing_provincial_other_measure,
    section154_compliant_affected_draft]

def section154_missing_manage_own_affairs_capacity :=
  { section154_compliant_affected_draft with
    capacityToManageOwnAffairsSupportedAndStrengthened := False }

theorem section154_missing_manage_own_affairs_capacity_is_invalid :
    ¬ section154_missing_manage_own_affairs_capacity.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_missing_manage_own_affairs_capacity,
    section154_compliant_affected_draft]

def section154_missing_exercise_powers_capacity :=
  { section154_compliant_affected_draft with
    capacityToExercisePowersSupportedAndStrengthened := False }

theorem section154_missing_exercise_powers_capacity_is_invalid :
    ¬ section154_missing_exercise_powers_capacity.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_missing_exercise_powers_capacity,
    section154_compliant_affected_draft]

def section154_missing_perform_functions_capacity :=
  { section154_compliant_affected_draft with
    capacityToPerformFunctionsSupportedAndStrengthened := False }

theorem section154_missing_perform_functions_capacity_is_invalid :
    ¬ section154_missing_perform_functions_capacity.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_missing_perform_functions_capacity,
    section154_compliant_affected_draft]

/-- Each representation opportunity is separately required; the Constitution
does not require that a representation actually be submitted. -/
def section154_no_organised_local_government_opportunity :=
  { section154_compliant_affected_draft with
    organisedLocalGovernmentHasOpportunityToMakeRepresentations := False }

theorem section154_no_organised_local_government_opportunity_is_invalid :
    ¬ section154_no_organised_local_government_opportunity.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_no_organised_local_government_opportunity,
    section154_compliant_affected_draft]

def section154_no_municipalities_opportunity :=
  { section154_compliant_affected_draft with
    municipalitiesHaveOpportunityToMakeRepresentations := False }

theorem section154_no_municipalities_opportunity_is_invalid :
    ¬ section154_no_municipalities_opportunity.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_no_municipalities_opportunity,
    section154_compliant_affected_draft]

def section154_no_other_interested_persons_opportunity :=
  { section154_compliant_affected_draft with
    otherInterestedPersonsHaveOpportunityToMakeRepresentations := False }

theorem section154_no_other_interested_persons_opportunity_is_invalid :
    ¬ section154_no_other_interested_persons_opportunity.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_no_other_interested_persons_opportunity,
    section154_compliant_affected_draft]

def section154_affected_draft_not_published :=
  { section154_compliant_affected_draft with
    draftPublishedForPublicComment := False }

theorem section154_affected_draft_not_published_is_invalid :
    ¬ section154_affected_draft_not_published.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_affected_draft_not_published,
    section154_compliant_affected_draft]

def section154_affected_draft_not_published_before_introduction :=
  { section154_compliant_affected_draft with
    draftPublishedBeforeIntroduction := False }

theorem section154_affected_draft_not_published_before_introduction_is_invalid :
    ¬ section154_affected_draft_not_published_before_introduction.compliant := by
  simp [IntergovernmentalMunicipalSupport.compliant,
    section154_affected_draft_not_published_before_introduction,
    section154_compliant_affected_draft]

/-- Section 156: municipal administration of Part B Schedule 4/5 matters
and matters assigned by national or provincial legislation. -/
inductive MunicipalCompetenceBasis where
  | schedule4PartB
  | schedule5PartB
  | assignedByNationalLegislation
  | assignedByProvincialLegislation
  deriving DecidableEq, Repr

structure MunicipalLegislativeAuthority where
  basis : MunicipalCompetenceBasis
  bylawForEffectiveAdministration : Prop

/-- Section 156(3): a by-law conflicting with operative national/provincial
legislation is invalid; if the conflicting legislation is inoperative under
section 149, the by-law is treated as valid for that period. -/
structure MunicipalBylawConflict where
  conflictsWithHigherSphereLegislation : Prop
  higherSphereLegislationInoperativeUnderSection149 : Prop
  bylawInvalidWhileHigherLawOperative : Prop
  bylawTreatedAsValidWhileHigherLawInoperative : Prop

def MunicipalBylawConflict.validityRule
    (c : MunicipalBylawConflict) : Prop :=
  (c.conflictsWithHigherSphereLegislation ∧
    ¬ c.higherSphereLegislationInoperativeUnderSection149 →
      c.bylawInvalidWhileHigherLawOperative) ∧
  (c.conflictsWithHigherSphereLegislation ∧
    c.higherSphereLegislationInoperativeUnderSection149 →
      c.bylawTreatedAsValidWhileHigherLawInoperative)

theorem section156_3_conflicting_bylaw_is_valid_during_section149_inoperability
    (c : MunicipalBylawConflict) (h : c.validityRule)
    (hConflict : c.conflictsWithHigherSphereLegislation)
    (hInoperative : c.higherSphereLegislationInoperativeUnderSection149) :
    c.bylawTreatedAsValidWhileHigherLawInoperative :=
  h.2 ⟨hConflict, hInoperative⟩

/-- Section 156(3)'s temporary-validity rule is not triggered merely
because some higher-sphere legislation is inoperative: a conflict with that
legislation is also required. -/
def section156_3_inoperative_without_conflict_countermodel :
    MunicipalBylawConflict :=
  { conflictsWithHigherSphereLegislation := False
    higherSphereLegislationInoperativeUnderSection149 := True
    bylawInvalidWhileHigherLawOperative := False
    bylawTreatedAsValidWhileHigherLawInoperative := False }

theorem section156_3_inoperability_without_conflict_satisfies_rule :
    section156_3_inoperative_without_conflict_countermodel.validityRule := by
  unfold MunicipalBylawConflict.validityRule
    section156_3_inoperative_without_conflict_countermodel
  constructor
  · intro h
    exact False.elim h.1
  · intro h
    exact False.elim h.1

theorem section156_3_inoperability_without_conflict_does_not_validate_bylaw :
    ¬ section156_3_inoperative_without_conflict_countermodel.bylawTreatedAsValidWhileHigherLawInoperative := by
  simp [section156_3_inoperative_without_conflict_countermodel]

/-- Section 156(4): assignment of Part A functional-area administration
requires local necessity, effectiveness, capacity and agreement. -/
structure MunicipalFunctionAssignment where
  relatesNecessarilyToLocalGovernment : Prop
  mostEffectivelyAdministeredLocally : Prop
  municipalityHasAdministrativeCapacity : Prop
  nationalGovernmentAgrees : Prop
  provincialGovernmentAgrees : Prop
  agreementAndConditionsProvided : Prop
  assignmentMadeByNationalAndProvincialGovernments : Prop

def MunicipalFunctionAssignment.valid
    (a : MunicipalFunctionAssignment) : Prop :=
  ((a.relatesNecessarilyToLocalGovernment ∧
    a.mostEffectivelyAdministeredLocally ∧
    a.municipalityHasAdministrativeCapacity) →
    a.nationalGovernmentAgrees ∧
    a.provincialGovernmentAgrees ∧
    a.agreementAndConditionsProvided ∧
    a.assignmentMadeByNationalAndProvincialGovernments)

theorem section156_4_assignment_requires_agreement_of_both_spheres
    (a : MunicipalFunctionAssignment) (h : a.valid)
    (hConditions : a.relatesNecessarilyToLocalGovernment ∧
      a.mostEffectivelyAdministeredLocally ∧
      a.municipalityHasAdministrativeCapacity) :
    a.nationalGovernmentAgrees ∧ a.provincialGovernmentAgrees ∧
    a.agreementAndConditionsProvided ∧
    a.assignmentMadeByNationalAndProvincialGovernments :=
  h hConditions


def section156_valid_function_assignment : MunicipalFunctionAssignment where
  relatesNecessarilyToLocalGovernment := True
  mostEffectivelyAdministeredLocally := True
  municipalityHasAdministrativeCapacity := True
  nationalGovernmentAgrees := True
  provincialGovernmentAgrees := True
  agreementAndConditionsProvided := True
  assignmentMadeByNationalAndProvincialGovernments := True

theorem section156_valid_function_assignment_is_valid :
    section156_valid_function_assignment.valid := by
  simp [MunicipalFunctionAssignment.valid,
    section156_valid_function_assignment]

def section156_assignment_without_provincial_agreement :
    MunicipalFunctionAssignment where
  relatesNecessarilyToLocalGovernment := True
  mostEffectivelyAdministeredLocally := True
  municipalityHasAdministrativeCapacity := True
  nationalGovernmentAgrees := True
  provincialGovernmentAgrees := False
  agreementAndConditionsProvided := True
  assignmentMadeByNationalAndProvincialGovernments := True

theorem section156_assignment_without_provincial_agreement_is_invalid :
    ¬ section156_assignment_without_provincial_agreement.valid := by
  simp [MunicipalFunctionAssignment.valid,
    section156_assignment_without_provincial_agreement]

def section156_assignment_without_national_agreement :
    MunicipalFunctionAssignment where
  relatesNecessarilyToLocalGovernment := True
  mostEffectivelyAdministeredLocally := True
  municipalityHasAdministrativeCapacity := True
  nationalGovernmentAgrees := False
  provincialGovernmentAgrees := True
  agreementAndConditionsProvided := True
  assignmentMadeByNationalAndProvincialGovernments := True

theorem section156_assignment_without_national_agreement_is_invalid :
    ¬ section156_assignment_without_national_agreement.valid := by
  simp [MunicipalFunctionAssignment.valid,
    section156_assignment_without_national_agreement]

/-- Section 157: Municipal Councils may comprise elected members and, where
national legislation permits, members appointed by other Municipal Councils. -/
structure MunicipalCouncilComposition where
  electedMembers : Nat
  appointedMembers : Nat
  appointmentAuthorisedByNationalLegislation : Prop
  appointedByOtherMunicipalCouncilsToRepresentThem : Prop
  fairRepresentationOfAppointingCouncilPartiesAndInterests : Prop

def MunicipalCouncilComposition.valid
    (c : MunicipalCouncilComposition) : Prop :=
  (c.electedMembers > 0 ∨ c.appointedMembers > 0) ∧
  (c.appointedMembers > 0 →
    c.appointmentAuthorisedByNationalLegislation ∧
    c.appointedByOtherMunicipalCouncilsToRepresentThem ∧
    c.fairRepresentationOfAppointingCouncilPartiesAndInterests)

theorem section157_municipal_council_has_a_constitutionally_permitted_composition
    (c : MunicipalCouncilComposition) (h : c.valid) :
    c.electedMembers > 0 ∨ c.appointedMembers > 0 := h.1

/-- Section 157(1)(b)(i): national legislation may provide for a Council
composed of members appointed by other Municipal Councils, without elected
members. Such a composition remains subject to the statutory-authority and
fair-representation conditions. -/
def section157_appointed_members_only_example :
    MunicipalCouncilComposition where
  electedMembers := 0
  appointedMembers := 3
  appointmentAuthorisedByNationalLegislation := True
  appointedByOtherMunicipalCouncilsToRepresentThem := True
  fairRepresentationOfAppointingCouncilPartiesAndInterests := True

theorem section157_appointed_members_only_is_valid :
    section157_appointed_members_only_example.valid := by
  simp [MunicipalCouncilComposition.valid,
    section157_appointed_members_only_example]

/-- Appointments cannot be used as a composition route where national
legislation has not provided for them. -/
def section157_appointed_members_without_national_authority :
    MunicipalCouncilComposition where
  electedMembers := 0
  appointedMembers := 3
  appointmentAuthorisedByNationalLegislation := False
  appointedByOtherMunicipalCouncilsToRepresentThem := True
  fairRepresentationOfAppointingCouncilPartiesAndInterests := True

theorem section157_appointed_members_without_national_authority_is_invalid :
    ¬ section157_appointed_members_without_national_authority.valid := by
  simp [MunicipalCouncilComposition.valid,
    section157_appointed_members_without_national_authority]

/-- Section 159(3): a Municipal Council normally remains competent after
dissolution or expiry until its successor is declared elected. The express
exception is a Council dissolved following an intervention under section 139;
in that case the constitutional intervention framework provides for an
administrator until the new Council is declared elected. -/
structure MunicipalCouncilContinuity where
  councilDissolvedOrTermExpired : Prop
  dissolvedFollowingSection139Intervention : Prop
  successorCouncilDeclaredElected : Prop
  incumbentCouncilRemainsCompetent : Prop

def MunicipalCouncilContinuity.valid
    (c : MunicipalCouncilContinuity) : Prop :=
  (c.councilDissolvedOrTermExpired ∧
    ¬ c.dissolvedFollowingSection139Intervention ∧
    ¬ c.successorCouncilDeclaredElected) →
      c.incumbentCouncilRemainsCompetent

theorem section159_council_remains_competent_until_successor_declared
    (c : MunicipalCouncilContinuity)
    (h : c.valid)
    (hDissolvedOrExpired : c.councilDissolvedOrTermExpired)
    (hNotIntervention : ¬ c.dissolvedFollowingSection139Intervention)
    (hNoSuccessor : ¬ c.successorCouncilDeclaredElected) :
    c.incumbentCouncilRemainsCompetent :=
  h ⟨hDissolvedOrExpired, hNotIntervention, hNoSuccessor⟩

/-- Section 160(2): four Municipal Council functions are non-delegable. -/
inductive NonDelegableMunicipalFunction where
  | passBylaws
  | approveBudgets
  | imposeRatesTaxesLeviesAndDuties
  | raiseLoans
  deriving DecidableEq, Repr

def nonDelegableMunicipalFunctions : List NonDelegableMunicipalFunction :=
  [ .passBylaws, .approveBudgets, .imposeRatesTaxesLeviesAndDuties, .raiseLoans ]

theorem municipal_council_has_four_non_delegable_functions :
    nonDelegableMunicipalFunctions.length = 4 := by rfl

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Procedure`,
`ZA-CONST:LegalNorm`, `ZA-CONST:FormalModel` and `ZA-CONST:Proof`.
Section 160(3)–(4): Council quorum, voting thresholds, and the additional
notice/publication conditions for passing a by-law. -/
structure MunicipalCouncilVote where
  membersPresent : Nat
  totalMembers : Nat
  votesFor : Nat
  votesAgainst : Nat
  concernsNonDelegableFunction : Prop
  passingBylaw : Prop
  alternativeVotingRuleProvidedByConstitutionOrNationalLegislation : Prop := False
  alternativeVotingRuleSatisfied : Prop := False
  allMembersGivenReasonableBylawNotice : Prop
  proposedBylawPublishedForPublicComment : Prop

/-- A majority of all Council members must be present before any vote. -/
def MunicipalCouncilVote.quorumSatisfied (v : MunicipalCouncilVote) : Prop :=
  v.membersPresent * 2 > v.totalMembers

/-- Each recorded vote must be cast by a member present; abstentions are
permitted and are not counted as votes for or against. -/
def MunicipalCouncilVote.ballotWithinAttendance
    (v : MunicipalCouncilVote) : Prop :=
  v.membersPresent ≤ v.totalMembers ∧
  v.votesFor + v.votesAgainst ≤ v.membersPresent

/-- Section 160(3)–(4): ordinary questions require a majority of votes
cast unless the Constitution or national legislation provides otherwise.
By-laws separately require a majority of all Council members. The four
non-delegable functions are not, merely by being non-delegable, subject to
the by-law voting threshold. -/
def MunicipalCouncilVote.passed (v : MunicipalCouncilVote) : Prop :=
  (v.passingBylaw →
    (v.concernsNonDelegableFunction ∧
      v.votesFor * 2 > v.totalMembers)) ∧
  (¬ v.passingBylaw →
    ((v.alternativeVotingRuleProvidedByConstitutionOrNationalLegislation →
        v.alternativeVotingRuleSatisfied) ∧
     (¬ v.alternativeVotingRuleProvidedByConstitutionOrNationalLegislation →
        v.votesFor > v.votesAgainst)))

/-- A vote is constitutionally well-formed only if quorum and ballot bounds
are satisfied and the applicable voting threshold is met. -/
def MunicipalCouncilVote.validDecision (v : MunicipalCouncilVote) : Prop :=
  v.quorumSatisfied ∧ v.ballotWithinAttendance ∧ v.passed

theorem municipal_vote_requires_majority_quorum
    (v : MunicipalCouncilVote) (h : v.validDecision) :
    v.membersPresent * 2 > v.totalMembers :=
  h.1

theorem municipal_ordinary_vote_requires_majority_of_votes_cast
    (v : MunicipalCouncilVote) (h : v.validDecision)
    (hNotBylaw : ¬ v.passingBylaw)
    (hNoAlternativeRule :
      ¬ v.alternativeVotingRuleProvidedByConstitutionOrNationalLegislation) :
    v.votesFor > v.votesAgainst :=
  (h.2.2.2 hNotBylaw).2 hNoAlternativeRule

theorem municipal_vote_with_alternative_constitutional_or_national_threshold
    (v : MunicipalCouncilVote) (h : v.validDecision)
    (hNotBylaw : ¬ v.passingBylaw)
    (hAlternative :
      v.alternativeVotingRuleProvidedByConstitutionOrNationalLegislation) :
    v.alternativeVotingRuleSatisfied :=
  (h.2.2.2 hNotBylaw).1 hAlternative

/-- A non-delegable function such as budget approval may still pass under
the ordinary majority-of-votes-cast rule; non-delegability is not itself a
majority-of-all-members voting threshold. -/
def municipal_non_delegable_budget_vote_by_votes_cast :
    MunicipalCouncilVote where
  membersPresent := 6
  totalMembers := 10
  votesFor := 4
  votesAgainst := 2
  concernsNonDelegableFunction := True
  passingBylaw := False
  allMembersGivenReasonableBylawNotice := False
  proposedBylawPublishedForPublicComment := False

theorem municipal_non_delegable_budget_vote_by_votes_cast_is_valid :
    municipal_non_delegable_budget_vote_by_votes_cast.validDecision := by
  simp [MunicipalCouncilVote.validDecision,
    MunicipalCouncilVote.quorumSatisfied,
    MunicipalCouncilVote.ballotWithinAttendance,
    MunicipalCouncilVote.passed,
    municipal_non_delegable_budget_vote_by_votes_cast]

theorem municipal_non_delegable_budget_vote_need_not_have_majority_of_all_members :
    ¬ (municipal_non_delegable_budget_vote_by_votes_cast.votesFor * 2 >
      municipal_non_delegable_budget_vote_by_votes_cast.totalMembers) := by
  simp [municipal_non_delegable_budget_vote_by_votes_cast]

theorem municipal_vote_requires_ballot_within_attendance
    (v : MunicipalCouncilVote) (h : v.validDecision) :
    v.membersPresent ≤ v.totalMembers ∧
      v.votesFor + v.votesAgainst ≤ v.membersPresent :=
  h.2.1

theorem municipal_exactly_half_is_not_a_quorum
    (v : MunicipalCouncilVote)
    (hHalf : v.totalMembers = 2 * v.membersPresent) :
    ¬ v.quorumSatisfied := by
  unfold MunicipalCouncilVote.quorumSatisfied
  omega

theorem municipal_exactly_half_bylaw_votes_is_not_a_majority
    (v : MunicipalCouncilVote)
    (hHalf : v.totalMembers = 2 * v.votesFor) :
    ¬ v.votesFor * 2 > v.totalMembers := by
  omega

def MunicipalCouncilVote.bylawProcedureSatisfied
    (v : MunicipalCouncilVote) : Prop :=
  v.allMembersGivenReasonableBylawNotice ∧
  v.proposedBylawPublishedForPublicComment

/-- A by-law additionally requires the all-member notice and public-comment
publication conditions in section 160(4). -/
def MunicipalCouncilVote.validBylawDecision
    (v : MunicipalCouncilVote) : Prop :=
  v.passingBylaw →
    v.validDecision ∧
    v.concernsNonDelegableFunction ∧
    v.votesFor * 2 > v.totalMembers ∧
    v.bylawProcedureSatisfied

theorem municipal_bylaw_is_a_non_delegable_function
    (v : MunicipalCouncilVote) (h : v.validBylawDecision)
    (hBylaw : v.passingBylaw) :
    v.concernsNonDelegableFunction :=
  (h hBylaw).2.1

theorem municipal_bylaw_vote_requires_majority_of_all_members
    (v : MunicipalCouncilVote) (h : v.validBylawDecision)
    (hBylaw : v.passingBylaw) :
    v.votesFor * 2 > v.totalMembers :=
  (h hBylaw).2.2.1

theorem municipal_bylaw_requires_notice_and_publication
    (v : MunicipalCouncilVote) (h : v.validBylawDecision)
    (hBylaw : v.passingBylaw) :
    v.allMembersGivenReasonableBylawNotice ∧
      v.proposedBylawPublishedForPublicComment :=
  (h hBylaw).2.2.2


/-- Ordinary-question countermodel: six of ten members are present and
four vote in favour against two. The quorum and ordinary majority-of-votes-cast
rules are met. This is deliberately not a by-law decision and not a
subsection (2) non-delegable matter. -/
def section160_4_ordinary_majority_not_sufficient_for_bylaw :
    MunicipalCouncilVote :=
  { membersPresent := 6
    totalMembers := 10
    votesFor := 4
    votesAgainst := 2
    concernsNonDelegableFunction := False
    passingBylaw := False
    allMembersGivenReasonableBylawNotice := True
    proposedBylawPublishedForPublicComment := True }

/-- The same ballot is separately tested as an attempted by-law passage.
Because passing by-laws is non-delegable, the all-members majority in
section 160(3)(b) applies; four votes out of ten are insufficient. -/
def section160_4_bylaw_attempt_with_same_ballot :
    MunicipalCouncilVote :=
  { membersPresent := 6
    totalMembers := 10
    votesFor := 4
    votesAgainst := 2
    concernsNonDelegableFunction := True
    passingBylaw := True
    allMembersGivenReasonableBylawNotice := True
    proposedBylawPublishedForPublicComment := True }

theorem section160_4_countermodel_is_valid_ordinary_decision :
    section160_4_ordinary_majority_not_sufficient_for_bylaw.validDecision := by
  simp [MunicipalCouncilVote.validDecision,
    MunicipalCouncilVote.quorumSatisfied,
    MunicipalCouncilVote.ballotWithinAttendance,
    MunicipalCouncilVote.passed,
    section160_4_ordinary_majority_not_sufficient_for_bylaw]

theorem section160_4_countermodel_is_not_valid_bylaw_decision :
    ¬ section160_4_bylaw_attempt_with_same_ballot.validBylawDecision := by
  intro h
  have hDecision := h (by trivial)
  have hThreshold : 4 * 2 > 10 := hDecision.2.2.1
  omega


/-- A Municipal Council's four subsection (2) functions are never
delegable, irrespective of the Council's internal arrangements. -/
def NonDelegableMunicipalFunction.mayBeDelegated
    (_ : NonDelegableMunicipalFunction) : Prop := False

theorem section160_each_listed_function_is_non_delegable
    (f : NonDelegableMunicipalFunction) :
    ¬ f.mayBeDelegated := by
  cases f <;> simp [NonDelegableMunicipalFunction.mayBeDelegated]

theorem section160_passing_bylaws_is_non_delegable :
    ¬ NonDelegableMunicipalFunction.passBylaws.mayBeDelegated := by
  simp [NonDelegableMunicipalFunction.mayBeDelegated]

theorem section160_approving_budgets_is_non_delegable :
    ¬ NonDelegableMunicipalFunction.approveBudgets.mayBeDelegated := by
  simp [NonDelegableMunicipalFunction.mayBeDelegated]

theorem section160_imposing_rates_and_taxes_is_non_delegable :
    ¬ NonDelegableMunicipalFunction.imposeRatesTaxesLeviesAndDuties.mayBeDelegated := by
  simp [NonDelegableMunicipalFunction.mayBeDelegated]

theorem section160_raising_loans_is_non_delegable :
    ¬ NonDelegableMunicipalFunction.raiseLoans.mayBeDelegated := by
  simp [NonDelegableMunicipalFunction.mayBeDelegated]

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Procedure` and
`ZA-CONST:LegalNorm`. Section 160(7): Council business must be open; both
Council and committee sittings may be closed only on a reasonable basis having
regard to the nature of the business. -/
structure MunicipalCouncilOpenProceedings where
  businessConductedOpenly : Prop
  sittingClosed : Prop
  committeeSittingClosed : Prop
  anyClosureReasonableInLightOfNatureOfBusiness : Prop

def MunicipalCouncilOpenProceedings.compliant
    (p : MunicipalCouncilOpenProceedings) : Prop :=
  p.businessConductedOpenly ∧
  ((p.sittingClosed ∨ p.committeeSittingClosed) →
    p.anyClosureReasonableInLightOfNatureOfBusiness)

theorem municipal_closed_council_or_committee_sitting_requires_reasonableness
    (p : MunicipalCouncilOpenProceedings)
    (h : p.compliant)
    (hClosed : p.sittingClosed ∨ p.committeeSittingClosed) :
    p.anyClosureReasonableInLightOfNatureOfBusiness :=
  h.2 hClosed

/-- Ontology: `ZA-CONST:Right`, `ZA-CONST:Institution`,
`ZA-CONST:LegalNorm` and `ZA-CONST:FormalModel`. Section 160(8)(a)–(b):
Municipal Council members are entitled to participate in Council and committee
proceedings, subject to fair representation and democratic consistency. -/
structure MunicipalCouncilParticipation where
  membersEntitledToParticipateInCouncilProceedings : Prop
  membersEntitledToParticipateInCommitteeProceedings : Prop
  partiesAndInterestsFairlyRepresented : Prop
  participationConsistentWithDemocracy : Prop

def MunicipalCouncilParticipation.compliant
    (p : MunicipalCouncilParticipation) : Prop :=
  p.membersEntitledToParticipateInCouncilProceedings ∧
  p.membersEntitledToParticipateInCommitteeProceedings ∧
  p.partiesAndInterestsFairlyRepresented ∧
  p.participationConsistentWithDemocracy

theorem municipal_participation_requires_council_and_committee_entitlement
    (p : MunicipalCouncilParticipation) (h : p.compliant) :
    p.membersEntitledToParticipateInCouncilProceedings ∧
      p.membersEntitledToParticipateInCommitteeProceedings :=
  ⟨h.1, h.2.1⟩

theorem section160_participation_requires_fair_representation
    (p : MunicipalCouncilParticipation) (h : p.compliant) :
    p.partiesAndInterestsFairlyRepresented := h.2.2.1

theorem section160_participation_requires_democratic_consistency
    (p : MunicipalCouncilParticipation) (h : p.compliant) :
    p.participationConsistentWithDemocracy := h.2.2.2

/-- Ontology: `ZA-CONST:Power`, `ZA-CONST:Competence` and
`ZA-CONST:FormalModel`. Section 160(8)(c) permits national legislation to
regulate participation in Council and committee proceedings. This records
the scope of the power, not the enactment of any particular regulation. -/
inductive MunicipalParticipationRegulationSubject where
  | councilProceedings
  | committeeProceedings
  deriving DecidableEq, Repr

def section160_8_regulationSubjects : List MunicipalParticipationRegulationSubject :=
  [ .councilProceedings, .committeeProceedings ]

def NationalMunicipalParticipationRegulationPower.mayRegulate
    (subject : MunicipalParticipationRegulationSubject) : Prop :=
  subject ∈ section160_8_regulationSubjects

theorem section160_8_has_two_regulation_subjects :
    section160_8_regulationSubjects.length = 2 := by rfl

theorem section160_8_permits_regulation_of_council_participation :
    NationalMunicipalParticipationRegulationPower.mayRegulate
      .councilProceedings := by
  simp [NationalMunicipalParticipationRegulationPower.mayRegulate,
    section160_8_regulationSubjects]

theorem section160_8_permits_regulation_of_committee_participation :
    NationalMunicipalParticipationRegulationPower.mayRegulate
      .committeeProceedings := by
  simp [NationalMunicipalParticipationRegulationPower.mayRegulate,
    section160_8_regulationSubjects]

/-- Section 162: a by-law is enforceable only after publication in the
relevant provincial official gazette and must be publicly accessible. -/
structure MunicipalBylawPublication where
  publishedInRelevantProvincialGazette : Prop
  municipalityRequestsPublication : Prop
  provincialOfficialGazettePublishesUponRequest : Prop
  publiclyAccessible : Prop
  enforcementOccurs : Prop

/-- Publication on request is a separate duty from the publication
precondition for enforcement and the public-accessibility requirement. -/
def MunicipalBylawPublication.publicationRequestHonoured
    (p : MunicipalBylawPublication) : Prop :=
  p.municipalityRequestsPublication →
    p.provincialOfficialGazettePublishesUponRequest

def MunicipalBylawPublication.publicationRuleSatisfied
    (p : MunicipalBylawPublication) : Prop :=
  p.enforcementOccurs → p.publishedInRelevantProvincialGazette

/-- Section 162(3) imposes a distinct public-accessibility duty. It is not
written as an additional condition in subsection (1)'s publication rule.
The model records the enforcement event separately so that the rule states
a necessary precondition, not a claim that publication alone guarantees
enforceability under every other applicable law. -/
def MunicipalBylawPublication.accessibilityDutySatisfied
    (p : MunicipalBylawPublication) : Prop :=
  p.publiclyAccessible

/-- Gazette publication satisfies the section 162(1) enforcement
precondition even where the separate section 162(3) accessibility duty is
breached. The two requirements must not be conflated. -/
def section162_published_but_inaccessible_countermodel :
    MunicipalBylawPublication :=
  { publishedInRelevantProvincialGazette := True
    municipalityRequestsPublication := False
    provincialOfficialGazettePublishesUponRequest := False
    publiclyAccessible := False
    enforcementOccurs := True }

theorem section162_publication_without_accessibility_satisfies_publication_rule :
    section162_published_but_inaccessible_countermodel.publicationRuleSatisfied ∧
      ¬ section162_published_but_inaccessible_countermodel.accessibilityDutySatisfied := by
  simp [MunicipalBylawPublication.publicationRuleSatisfied,
    MunicipalBylawPublication.accessibilityDutySatisfied,
    section162_published_but_inaccessible_countermodel]

/-- Public accessibility alone does not replace the gazette-publication
precondition for enforcement under section 162(1). -/
def section162_accessible_but_unpublished_countermodel :
    MunicipalBylawPublication :=
  { publishedInRelevantProvincialGazette := False
    municipalityRequestsPublication := False
    provincialOfficialGazettePublishesUponRequest := False
    publiclyAccessible := True
    enforcementOccurs := True }

theorem section162_enforcement_without_publication_violates_subsection_one :
    ¬ section162_accessible_but_unpublished_countermodel.publicationRuleSatisfied := by
  simp [MunicipalBylawPublication.publicationRuleSatisfied,
    section162_accessible_but_unpublished_countermodel]


/-- Section 162(1): a published and publicly accessible by-law may
be enforced, subject to other applicable legal requirements. -/
def section162_published_accessible_bylaw : MunicipalBylawPublication where
  publishedInRelevantProvincialGazette := True
  municipalityRequestsPublication := True
  provincialOfficialGazettePublishesUponRequest := True
  publiclyAccessible := True
  enforcementOccurs := True

theorem section162_published_accessible_bylaw_is_compliant :
    section162_published_accessible_bylaw.publicationRuleSatisfied ∧
      section162_published_accessible_bylaw.accessibilityDutySatisfied := by
  simp [MunicipalBylawPublication.publicationRuleSatisfied,
    MunicipalBylawPublication.accessibilityDutySatisfied,
    section162_published_accessible_bylaw]

/-- Section 162(2): when a municipality requests publication, the
provincial official gazette must publish the by-law. -/
def section162_municipal_request_honoured : MunicipalBylawPublication where
  publishedInRelevantProvincialGazette := True
  municipalityRequestsPublication := True
  provincialOfficialGazettePublishesUponRequest := True
  publiclyAccessible := True
  enforcementOccurs := False

theorem section162_municipal_request_honoured_is_compliant :
    section162_municipal_request_honoured.publicationRequestHonoured := by
  simp [MunicipalBylawPublication.publicationRequestHonoured,
    section162_municipal_request_honoured]

def section162_municipal_request_ignored : MunicipalBylawPublication where
  publishedInRelevantProvincialGazette := False
  municipalityRequestsPublication := True
  provincialOfficialGazettePublishesUponRequest := False
  publiclyAccessible := False
  enforcementOccurs := False

theorem section162_municipal_request_ignored_is_invalid :
    ¬ section162_municipal_request_ignored.publicationRequestHonoured := by
  simp [MunicipalBylawPublication.publicationRequestHonoured,
    section162_municipal_request_ignored]

/-- Section 162(3): accessibility is a separate duty, independent of the
publication precondition for enforcement. -/
def section162_accessible_bylaw : MunicipalBylawPublication where
  publishedInRelevantProvincialGazette := True
  municipalityRequestsPublication := False
  provincialOfficialGazettePublishesUponRequest := False
  publiclyAccessible := True
  enforcementOccurs := False

theorem section162_accessible_bylaw_satisfies_accessibility_duty :
    section162_accessible_bylaw.accessibilityDutySatisfied := by
  simp [MunicipalBylawPublication.accessibilityDutySatisfied,
    section162_accessible_bylaw]

/-! ## Clause-level municipal powers, composition and democratic safeguards -/

/-- Section 155: establishment criteria, independent boundary determination,
equitable/sustainable service division and provincial support duties. -/
structure MunicipalEstablishmentFramework where
  nationalLawDefinesMunicipalityTypesByCategory : Prop
  nationalLawSetsCategoryAOrBAndCThresholds : Prop
  independentBoundaryAuthorityEstablishedByNationalLaw : Prop
  nationalLawProvidesBAndCPowerDivision : Prop
  bAndCPowerDivisionSubjectToSection229 : Prop
  subsection3LegislationTakesIntoAccountEquitableAndSustainableServices : Prop
  provincialLawDeterminesMunicipalityTypes : Prop
  provinceEstablishesMunicipalitiesUnderNationalFramework : Prop
  provincialMonitoringAndSupportProvided : Prop
  provincialCapacityDevelopmentPromoted : Prop

def MunicipalEstablishmentFramework.valid
    (f : MunicipalEstablishmentFramework) : Prop :=
  f.nationalLawDefinesMunicipalityTypesByCategory ∧
  f.nationalLawSetsCategoryAOrBAndCThresholds ∧
  f.independentBoundaryAuthorityEstablishedByNationalLaw ∧
  f.nationalLawProvidesBAndCPowerDivision ∧
  f.bAndCPowerDivisionSubjectToSection229 ∧
  f.subsection3LegislationTakesIntoAccountEquitableAndSustainableServices ∧
  f.provincialLawDeterminesMunicipalityTypes ∧
  f.provinceEstablishesMunicipalitiesUnderNationalFramework ∧
  f.provincialMonitoringAndSupportProvided ∧
  f.provincialCapacityDevelopmentPromoted

/-- Section 155(3)(c): a category B/category C power division is
subject to section 229, and the division for one category B municipality
may differ from the division for another category B municipality within the
same category C municipality. This records a permission for variation,
not a requirement that every pair receive different allocations. -/
structure MunicipalBAndCPowerDivisionPermission where
  divisionSubjectToSection229 : Prop
  differentDivisionForAnotherCategoryBMayBeProvided : Prop

def MunicipalBAndCPowerDivisionPermission.valid
    (p : MunicipalBAndCPowerDivisionPermission) : Prop :=
  p.divisionSubjectToSection229 ∧
  p.differentDivisionForAnotherCategoryBMayBeProvided

theorem section155_3c_power_division_is_subject_to_section229
    (p : MunicipalBAndCPowerDivisionPermission) (h : p.valid) :
    p.divisionSubjectToSection229 := h.1

theorem section155_3c_different_category_b_divisions_are_permitted
    (p : MunicipalBAndCPowerDivisionPermission) (h : p.valid) :
    p.differentDivisionForAnotherCategoryBMayBeProvided := h.2

def section155_valid_b_c_division_permission :
    MunicipalBAndCPowerDivisionPermission where
  divisionSubjectToSection229 := True
  differentDivisionForAnotherCategoryBMayBeProvided := True

theorem section155_valid_b_c_division_permission_is_valid :
    section155_valid_b_c_division_permission.valid := by
  simp [MunicipalBAndCPowerDivisionPermission.valid,
    section155_valid_b_c_division_permission]

def section155_b_c_division_without_section229_compliance :
    MunicipalBAndCPowerDivisionPermission where
  divisionSubjectToSection229 := False
  differentDivisionForAnotherCategoryBMayBeProvided := True

theorem section155_b_c_division_without_section229_compliance_is_invalid :
    ¬ section155_b_c_division_without_section229_compliance.valid := by
  simp [MunicipalBAndCPowerDivisionPermission.valid,
    section155_b_c_division_without_section229_compliance]

/-- Section 155(7): the national and provincial spheres possess
legislative and executive authority to regulate the exercise of municipal
executive authority for Schedule 4/5 functions. National regulation is
subject to section 44. This is a permissive competence, not a duty to
regulate every municipal function. -/
inductive MunicipalRegulatingSphere where
  | nationalGovernment
  | provincialGovernment
  deriving DecidableEq, Repr

structure MunicipalExecutiveAuthorityRegulation where
  sphere : MunicipalRegulatingSphere
  matterListedInSchedules4And5 : Prop
  aimsToEnsureEffectiveMunicipalFunctionPerformance : Prop
  regulatesExerciseOfMunicipalExecutiveAuthorityUnderSection156_1 : Prop
  legislativeRegulatoryAuthorityExists : Prop
  executiveRegulatoryAuthorityExists : Prop
  nationalRegulationWithinSection44 : Prop

def MunicipalExecutiveAuthorityRegulation.permitted
    (r : MunicipalExecutiveAuthorityRegulation) : Prop :=
  r.matterListedInSchedules4And5 ∧
  r.aimsToEnsureEffectiveMunicipalFunctionPerformance ∧
  r.regulatesExerciseOfMunicipalExecutiveAuthorityUnderSection156_1 ∧
  r.legislativeRegulatoryAuthorityExists ∧
  r.executiveRegulatoryAuthorityExists ∧
  (match r.sphere with
   | .nationalGovernment => r.nationalRegulationWithinSection44
   | .provincialGovernment => True)

theorem section155_7_regulatory_authority_is_limited_to_schedules4_and5_and_municipal_executive_authority
    (r : MunicipalExecutiveAuthorityRegulation) (h : r.permitted) :
    r.matterListedInSchedules4And5 ∧
      r.aimsToEnsureEffectiveMunicipalFunctionPerformance ∧
      r.regulatesExerciseOfMunicipalExecutiveAuthorityUnderSection156_1 :=
  ⟨h.1, h.2.1, h.2.2.1⟩

theorem section155_7_national_regulation_is_subject_to_section44
    (r : MunicipalExecutiveAuthorityRegulation) (h : r.permitted)
    (hNational : r.sphere = .nationalGovernment) :
    r.nationalRegulationWithinSection44 := by
  simpa [hNational] using h.2.2.2.2.2

/-- Historical section 155(6A), deleted by the Twelfth Amendment: an
interprovincial municipal boundary was permissible only where the section
155(3)(b) criteria could not otherwise be fulfilled, both provinces
concurred, and national legislation authorised the provincial executives.
The former legislation could establish an agreed municipality, regulate
provincial executive authority, and provide for boundary redetermination if
a province withdrew support. This is a historical model, not current power. -/
structure FormerInterprovincialMunicipalAreaFramework where
  ordinaryMunicipalCriteriaCannotOtherwiseBeFulfilled : Prop
  provincesConcernedConcur : Prop
  provincialExecutivesAuthorisedByNationalLegislation : Prop
  municipalityTypeAgreedBetweenProvinces : Prop
  nationalLawProvidesForMunicipalityEstablishment : Prop
  nationalLawFrameworkForProvincialExecutiveAuthority : Prop
  nationalLawAllowsBoundaryRedeterminationOnWithdrawalOfSupport : Prop

def FormerInterprovincialMunicipalAreaFramework.valid
    (f : FormerInterprovincialMunicipalAreaFramework) : Prop :=
  f.ordinaryMunicipalCriteriaCannotOtherwiseBeFulfilled ∧
  f.provincesConcernedConcur ∧
  f.provincialExecutivesAuthorisedByNationalLegislation ∧
  (f.nationalLawProvidesForMunicipalityEstablishment →
    f.municipalityTypeAgreedBetweenProvinces) ∧
  f.nationalLawFrameworkForProvincialExecutiveAuthority ∧
  f.nationalLawAllowsBoundaryRedeterminationOnWithdrawalOfSupport

/-- Historical section 157(4)(b), deleted by the Twelfth Amendment: where
the former section 155(6A) route was used, a ward within that municipal
boundary could not extend across the provincial boundary concerned. -/
structure FormerInterprovincialWardBoundaryRule where
  municipalBoundaryDeterminedUnderFormerSection155_6A : Prop
  wardDelimitedWithinThatMunicipalBoundary : Prop
  wardDoesNotExtendAcrossProvincialBoundary : Prop

def FormerInterprovincialWardBoundaryRule.valid
    (r : FormerInterprovincialWardBoundaryRule) : Prop :=
  (r.municipalBoundaryDeterminedUnderFormerSection155_6A ∧
    r.wardDelimitedWithinThatMunicipalBoundary) →
    r.wardDoesNotExtendAcrossProvincialBoundary

theorem twelfth_amendment_replay_preserves_former_section155_6a_conditions
    (f : FormerInterprovincialMunicipalAreaFramework)
    (h : f.valid) :
    f.ordinaryMunicipalCriteriaCannotOtherwiseBeFulfilled ∧
    f.provincesConcernedConcur ∧
    f.provincialExecutivesAuthorisedByNationalLegislation :=
  ⟨h.1, h.2.1, h.2.2.1⟩

theorem twelfth_amendment_replay_preserves_former_section157_4b_ward_limit
    (r : FormerInterprovincialWardBoundaryRule) (h : r.valid)
    (hFormerBoundary :
      r.municipalBoundaryDeterminedUnderFormerSection155_6A ∧
      r.wardDelimitedWithinThatMunicipalBoundary) :
    r.wardDoesNotExtendAcrossProvincialBoundary := h hFormerBoundary

/-- Section 156: municipal competence includes Part B Schedule 4/5 matters,
legislative assignments and incidental powers. -/
structure MunicipalCompetence where
  basis : MunicipalCompetenceBasis
  withinSchedule4PartB : Prop
  withinSchedule5PartB : Prop
  assignedByNationalLegislation : Prop
  assignedByProvincialLegislation : Prop
  matterWithinMunicipalAdministrationCompetence : Prop
  powerReasonablyNecessaryOrIncidentalToEffectivePerformance : Prop

/-- Section 156(1): the competence basis and the matter's inclusion in the
municipality's administrative sphere define the relevant right to administer.
The predicate does not require proof that the municipality actually exercises
that right. -/
def MunicipalCompetence.valid (c : MunicipalCompetence) : Prop :=
  (match c.basis with
   | .schedule4PartB => c.withinSchedule4PartB
   | .schedule5PartB => c.withinSchedule5PartB
   | .assignedByNationalLegislation => c.assignedByNationalLegislation
   | .assignedByProvincialLegislation => c.assignedByProvincialLegislation) ∧
  c.matterWithinMunicipalAdministrationCompetence

/-- Section 156(2): a municipality has permission, not an obligation, to make
and administer by-laws for effective administration of matters within its
competence. -/
def MunicipalCompetence.mayMakeAndAdministerBylaws
    (c : MunicipalCompetence) : Prop :=
  c.valid

/-- Section 156(5): the municipality's incidental-power entitlement applies
to a power reasonably necessary for, or incidental to, effective performance
of its functions. This is a permission, not a duty to exercise the power. -/
def MunicipalCompetence.mayExerciseIncidentalPower
    (c : MunicipalCompetence) : Prop :=
  c.valid ∧ c.powerReasonablyNecessaryOrIncidentalToEffectivePerformance

theorem section156_by_law_authority_is_permissive
    (c : MunicipalCompetence) (h : c.valid) :
    c.mayMakeAndAdministerBylaws := h

theorem section156_incidental_power_is_conditioned_and_permissive
    (c : MunicipalCompetence) (h : c.mayExerciseIncidentalPower) :
    c.powerReasonablyNecessaryOrIncidentalToEffectivePerformance :=
  h.2

/-- Section 157: elected members use a generally proportional electoral
system; appointed members are permitted only by national legislation and
must fairly represent parties/interests of the appointing Council. -/
structure MunicipalCouncilElectoralSystem where
  nationalLegislationPrescribesSystem : Prop
  proportionalRepresentationFromMunicipalVotersRoll : Prop
  partyListOrderOfPreference : Prop
  mayCombineWardRepresentation : Prop
  wardBoundariesDelimitedByIndependentAuthority : Prop
  generallyProportionalResult : Prop

def MunicipalCouncilElectoralSystem.valid
    (e : MunicipalCouncilElectoralSystem) : Prop :=
  e.nationalLegislationPrescribesSystem ∧
  e.proportionalRepresentationFromMunicipalVotersRoll ∧
  e.partyListOrderOfPreference ∧
  (e.mayCombineWardRepresentation →
    e.wardBoundariesDelimitedByIndependentAuthority) ∧
  e.generallyProportionalResult

/-- Section 157(5) is a person-specific voting qualification, not a property
of the electoral system itself. -/
structure MunicipalVoterEligibility where
  registeredOnMunicipalSegment : Prop

def MunicipalVoterEligibility.eligible (v : MunicipalVoterEligibility) : Prop :=
  v.registeredOnMunicipalSegment


/-- Section 157(1): elected members are governed by the electoral
framework, while appointed members require national legislative authority
and fair representation. The mixed-composition case applies both conditions
to the route actually used. -/
def MunicipalCouncilComposition.validWithElectoralSystem
    (c : MunicipalCouncilComposition) (e : MunicipalCouncilElectoralSystem) : Prop :=
  c.valid ∧
  (c.electedMembers > 0 → e.valid)

/-- Section 158(3): the filling of an existing Municipal Council
vacancy is governed by national legislation. The model separates the
existence of a vacancy, the statutory framework, and the act of filling it. -/
structure MunicipalCouncilVacancy where
  vacancyExists : Prop
  nationalLegislationProvidesFillingProcedure : Prop
  vacancyFilledUnderThatLegislation : Prop

def MunicipalCouncilVacancy.valid (v : MunicipalCouncilVacancy) : Prop :=
  v.vacancyExists →
    v.nationalLegislationProvidesFillingProcedure ∧
    v.vacancyFilledUnderThatLegislation

/-- Section 158: municipal membership exclusions and candidate exceptions
are distinguished; vacancies are filled under national legislation.
Section 158(1)(c) retains its current cross-reference to section 47(1)(c),
(d) and (e). B13-2026 proposes adding paragraph (f), but the Bill is not
treated as operative law pending verified enactment and commencement. -/
structure MunicipalCouncilMembership where
  citizenAndQualifiedToVoteForCouncil : Prop
  employedByOrAppointedToMunicipalityForRemuneration : Prop
  exemptedFromMunicipalEmploymentDisqualificationByNationalLaw : Prop
  stateEmployeeInAnotherSphereForRemuneration : Prop
  disqualifiedByNationalLawForOtherSphereEmployment : Prop
  disqualifiedFromNationalAssemblyVoting : Prop
  disqualifiedUnderSection47_1_c_d_or_e : Prop
  memberOfNationalAssembly : Prop
  ncopDelegate : Prop
  provincialLegislatureMember : Prop
  localGovernmentNCOPRepresentative : Prop
  memberOfAnotherMunicipalCouncil : Prop
  representsCouncilInDifferentCategoryMunicipality : Prop
  nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility : Prop

def MunicipalCouncilMembership.eligible
    (m : MunicipalCouncilMembership) : Prop :=
  m.citizenAndQualifiedToVoteForCouncil ∧
  (¬ m.employedByOrAppointedToMunicipalityForRemuneration ∨
    m.exemptedFromMunicipalEmploymentDisqualificationByNationalLaw) ∧
  (¬ m.stateEmployeeInAnotherSphereForRemuneration ∨
    ¬ m.disqualifiedByNationalLawForOtherSphereEmployment) ∧
  ¬ m.disqualifiedFromNationalAssemblyVoting ∧
  ¬ m.disqualifiedUnderSection47_1_c_d_or_e ∧
  ¬ m.memberOfNationalAssembly ∧
  (¬ m.ncopDelegate ∨ m.localGovernmentNCOPRepresentative) ∧
  ¬ m.provincialLegislatureMember ∧
  (¬ m.memberOfAnotherMunicipalCouncil ∨
    m.representsCouncilInDifferentCategoryMunicipality)


/-- The section 158(1)(d) exception is confined to the NCOP delegate
representing local government. It does not exempt a National Assembly member
or a provincial legislator who also happens to hold that representative role. -/
def section158_national_assembly_member_with_ncop_role_countermodel :
    MunicipalCouncilMembership where
  citizenAndQualifiedToVoteForCouncil := True
  employedByOrAppointedToMunicipalityForRemuneration := False
  exemptedFromMunicipalEmploymentDisqualificationByNationalLaw := False
  stateEmployeeInAnotherSphereForRemuneration := False
  disqualifiedByNationalLawForOtherSphereEmployment := False
  disqualifiedFromNationalAssemblyVoting := False
  disqualifiedUnderSection47_1_c_d_or_e := False
  memberOfNationalAssembly := True
  ncopDelegate := True
  provincialLegislatureMember := False
  localGovernmentNCOPRepresentative := True
  memberOfAnotherMunicipalCouncil := False
  representsCouncilInDifferentCategoryMunicipality := False
  nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility := False

theorem section158_national_assembly_membership_not_saved_by_ncop_exception :
    ¬ section158_national_assembly_member_with_ncop_role_countermodel.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_national_assembly_member_with_ncop_role_countermodel]


/-- The exception remains available to the municipal representative who is
an NCOP delegate but is not simultaneously a National Assembly member or a
provincial legislator. -/
def section158_permitted_local_government_ncop_delegate :
    MunicipalCouncilMembership where
  citizenAndQualifiedToVoteForCouncil := True
  employedByOrAppointedToMunicipalityForRemuneration := False
  exemptedFromMunicipalEmploymentDisqualificationByNationalLaw := False
  stateEmployeeInAnotherSphereForRemuneration := False
  disqualifiedByNationalLawForOtherSphereEmployment := False
  disqualifiedFromNationalAssemblyVoting := False
  disqualifiedUnderSection47_1_c_d_or_e := False
  memberOfNationalAssembly := False
  ncopDelegate := True
  provincialLegislatureMember := False
  localGovernmentNCOPRepresentative := True
  memberOfAnotherMunicipalCouncil := False
  representsCouncilInDifferentCategoryMunicipality := False
  nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility := False

theorem section158_local_government_ncop_delegate_falls_within_exception :
    section158_permitted_local_government_ncop_delegate.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_permitted_local_government_ncop_delegate]




/-- Section 158(2) permits candidacy despite specified exclusions in
subsection (1)(a), (b), (d) and (e), but not the categorical exclusion in
subsection (1)(c). A national-law permission cannot cure a section 47
disqualification in this model. -/
def MunicipalCouncilMembership.mayStandAsCandidate
    (m : MunicipalCouncilMembership) : Prop :=
  m.eligible ∨
  (m.nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility ∧
    m.citizenAndQualifiedToVoteForCouncil ∧
    ¬ m.disqualifiedFromNationalAssemblyVoting ∧
    ¬ m.disqualifiedUnderSection47_1_c_d_or_e ∧
    ((m.employedByOrAppointedToMunicipalityForRemuneration ∧
        ¬ m.exemptedFromMunicipalEmploymentDisqualificationByNationalLaw) ∨
      (m.stateEmployeeInAnotherSphereForRemuneration ∧
        m.disqualifiedByNationalLawForOtherSphereEmployment) ∨
      (m.memberOfNationalAssembly ∨
        (m.ncopDelegate ∧ ¬ m.localGovernmentNCOPRepresentative) ∨
        m.provincialLegislatureMember) ∨
      (m.memberOfAnotherMunicipalCouncil ∧
        ¬ m.representsCouncilInDifferentCategoryMunicipality)))

def section158_section47_disqualification_countermodel :
    MunicipalCouncilMembership where
  citizenAndQualifiedToVoteForCouncil := True
  employedByOrAppointedToMunicipalityForRemuneration := False
  exemptedFromMunicipalEmploymentDisqualificationByNationalLaw := False
  stateEmployeeInAnotherSphereForRemuneration := False
  disqualifiedByNationalLawForOtherSphereEmployment := False
  disqualifiedFromNationalAssemblyVoting := False
  disqualifiedUnderSection47_1_c_d_or_e := True
  memberOfNationalAssembly := False
  ncopDelegate := False
  provincialLegislatureMember := False
  localGovernmentNCOPRepresentative := False
  memberOfAnotherMunicipalCouncil := False
  representsCouncilInDifferentCategoryMunicipality := False
  nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility := True

theorem section158_section47_disqualification_not_candidate :
    ¬ section158_section47_disqualification_countermodel.mayStandAsCandidate := by
  simp [MunicipalCouncilMembership.eligible,
    MunicipalCouncilMembership.mayStandAsCandidate,
    section158_section47_disqualification_countermodel]

/-- Section 159: councils dissolved through section 139 do not enjoy the
ordinary caretaker continuation after dissolution. -/
structure MunicipalCouncilElectionCycle where
  termYears : Nat
  dissolutionOrTermExpiry : Prop
  electionWithinDays : Nat
  dissolvedFollowingSection139Intervention : Prop
  successorCouncilDeclaredElected : Prop
  councilContinuesUntilNewCouncilDeclared : Prop

def MunicipalCouncilElectionCycle.valid
    (e : MunicipalCouncilElectionCycle) : Prop :=
  e.termYears ≤ 5 ∧
  (e.dissolutionOrTermExpiry → e.electionWithinDays ≤ 90) ∧
  (e.dissolutionOrTermExpiry ∧
    ¬ e.dissolvedFollowingSection139Intervention ∧
    ¬ e.successorCouncilDeclaredElected →
      e.councilContinuesUntilNewCouncilDeclared)

/-- Section 159(1): no ordinary municipal Council term may exceed five
years. This is a hard upper bound, not a statement that every Council must
serve a full five-year term. -/
theorem section159_council_term_never_exceeds_five_years
    (e : MunicipalCouncilElectionCycle)
    (h : e.valid) : e.termYears ≤ 5 :=
  h.1

/-- Section 159(2): where a Council is dissolved or its term expires,
the election must be held within 90 days. -/
theorem section159_dissolution_or_expiry_requires_election_within_90_days
    (e : MunicipalCouncilElectionCycle)
    (h : e.valid)
    (hEnd : e.dissolutionOrTermExpiry) :
    e.electionWithinDays ≤ 90 :=
  h.2.1 hEnd

theorem section159_ordinary_continuity_is_triggered_only_after_end_and_before_successor
    (e : MunicipalCouncilElectionCycle) (h : e.valid)
    (hEnd : e.dissolutionOrTermExpiry)
    (hNotIntervention : ¬ e.dissolvedFollowingSection139Intervention)
    (hNoSuccessor : ¬ e.successorCouncilDeclaredElected) :
    e.councilContinuesUntilNewCouncilDeclared :=
  h.2.2 ⟨hEnd, hNotIntervention, hNoSuccessor⟩

/-- Before dissolution or expiry, the caretaker-continuity rule is not
triggered; an ordinary sitting Council need not satisfy a post-dissolution
continuity condition. -/
def section159_no_end_no_caretaker_trigger : MunicipalCouncilElectionCycle where
  termYears := 2
  dissolutionOrTermExpiry := False
  electionWithinDays := 0
  dissolvedFollowingSection139Intervention := False
  successorCouncilDeclaredElected := False
  councilContinuesUntilNewCouncilDeclared := False

theorem section159_no_end_no_caretaker_trigger_is_valid :
    section159_no_end_no_caretaker_trigger.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_no_end_no_caretaker_trigger]


/-- Countermodel: a Council dissolved following a section 139 intervention
is not required by the ordinary continuation clause to remain in office
until the new Council is declared. -/
def section159_section139_dissolution_countermodel :
    MunicipalCouncilElectionCycle :=
  { termYears := 5
    dissolutionOrTermExpiry := True
    electionWithinDays := 90
    dissolvedFollowingSection139Intervention := True
    successorCouncilDeclaredElected := False
    councilContinuesUntilNewCouncilDeclared := False }

theorem section159_section139_dissolution_countermodel_is_valid :
    section159_section139_dissolution_countermodel.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_section139_dissolution_countermodel]

theorem section159_section139_dissolution_does_not_require_ordinary_continuation :
    ¬ section159_section139_dissolution_countermodel.councilContinuesUntilNewCouncilDeclared := by
  simp [section159_section139_dissolution_countermodel]

/-- Section 159(1): the five-year maximum is inclusive; a shorter
term is also permitted. -/
def section159_five_year_term_at_limit : MunicipalCouncilElectionCycle where
  termYears := 5
  dissolutionOrTermExpiry := False
  electionWithinDays := 0
  dissolvedFollowingSection139Intervention := False
  successorCouncilDeclaredElected := False
  councilContinuesUntilNewCouncilDeclared := False

theorem section159_five_year_term_at_limit_is_valid :
    section159_five_year_term_at_limit.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_five_year_term_at_limit]

def section159_six_year_term_is_invalid : MunicipalCouncilElectionCycle where
  termYears := 6
  dissolutionOrTermExpiry := False
  electionWithinDays := 0
  dissolvedFollowingSection139Intervention := False
  successorCouncilDeclaredElected := False
  councilContinuesUntilNewCouncilDeclared := False

theorem section159_six_year_term_is_invalid_proof :
    ¬ section159_six_year_term_is_invalid.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_six_year_term_is_invalid]

/-- Section 159(2): day 90 is included in the election deadline. -/
def section159_election_on_day_90 : MunicipalCouncilElectionCycle where
  termYears := 5
  dissolutionOrTermExpiry := True
  electionWithinDays := 90
  dissolvedFollowingSection139Intervention := False
  successorCouncilDeclaredElected := False
  councilContinuesUntilNewCouncilDeclared := True

theorem section159_election_on_day_90_is_valid :
    section159_election_on_day_90.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_election_on_day_90]

def section159_election_on_day_91 : MunicipalCouncilElectionCycle where
  termYears := 5
  dissolutionOrTermExpiry := True
  electionWithinDays := 91
  dissolvedFollowingSection139Intervention := False
  successorCouncilDeclaredElected := False
  councilContinuesUntilNewCouncilDeclared := True

theorem section159_election_on_day_91_is_invalid :
    ¬ section159_election_on_day_91.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_election_on_day_91]

/-- Section 159(3): ordinary continuity is mandatory after the Council's
term ends or it is dissolved, until the successor is declared elected,
unless dissolution followed a section 139 intervention. -/
def section159_ordinary_post_expiry_continuity : MunicipalCouncilElectionCycle where
  termYears := 5
  dissolutionOrTermExpiry := True
  electionWithinDays := 90
  dissolvedFollowingSection139Intervention := False
  successorCouncilDeclaredElected := False
  councilContinuesUntilNewCouncilDeclared := True

theorem section159_ordinary_post_expiry_continuity_is_valid :
    section159_ordinary_post_expiry_continuity.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_ordinary_post_expiry_continuity]

def section159_ordinary_post_expiry_without_continuity :=
  { section159_ordinary_post_expiry_continuity with
    councilContinuesUntilNewCouncilDeclared := False }

theorem section159_ordinary_post_expiry_without_continuity_is_invalid :
    ¬ section159_ordinary_post_expiry_without_continuity.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_ordinary_post_expiry_without_continuity,
    section159_ordinary_post_expiry_continuity]

/-- Once the successor Council has been declared elected, subsection (3)'s
caretaker-continuity requirement no longer applies. -/
def section159_successor_declared_no_caretaker_requirement :=
  { section159_ordinary_post_expiry_continuity with
    successorCouncilDeclaredElected := True
    councilContinuesUntilNewCouncilDeclared := False }

theorem section159_successor_declared_no_caretaker_requirement_is_valid :
    section159_successor_declared_no_caretaker_requirement.valid := by
  simp [MunicipalCouncilElectionCycle.valid,
    section159_successor_declared_no_caretaker_requirement,
    section159_ordinary_post_expiry_continuity]

/-- Section 160(1): Council decision-making and election of a
chairperson are mandatory. Committee election and personnel employment are
permissions, bounded respectively by national legislation and necessity for
effective performance; neither permission compels its exercise. -/
structure MunicipalCouncilGovernance where
  councilMakesDecisionsOnMunicipalPowersAndFunctions : Prop
  councilElectsChairperson : Prop
  nationalLegislationPermitsCommittees : Prop
  committeesElected : Prop
  personnelEmployed : Prop
  personnelNecessaryForEffectivePerformance : Prop

def MunicipalCouncilGovernance.mayElectCommittees
    (g : MunicipalCouncilGovernance) : Prop :=
  g.nationalLegislationPermitsCommittees

def MunicipalCouncilGovernance.mayEmployNecessaryPersonnel
    (g : MunicipalCouncilGovernance) : Prop :=
  g.personnelNecessaryForEffectivePerformance

def MunicipalCouncilGovernance.valid
    (g : MunicipalCouncilGovernance) : Prop :=
  g.councilMakesDecisionsOnMunicipalPowersAndFunctions ∧
  g.councilElectsChairperson ∧
  (g.committeesElected → g.mayElectCommittees) ∧
  (g.personnelEmployed → g.mayEmployNecessaryPersonnel)


/-- Section 160(1)(a)–(b): Council decision-making authority and
election of a chairperson are mandatory governance requirements. -/
theorem section160_council_retains_decision_authority
    (g : MunicipalCouncilGovernance) (h : g.valid) :
    g.councilMakesDecisionsOnMunicipalPowersAndFunctions := h.1

theorem section160_council_must_elect_chairperson
    (g : MunicipalCouncilGovernance) (h : g.valid) :
    g.councilElectsChairperson := h.2.1

/-- Section 160(1)(c): committee election is a permission constrained by
national legislation, not a mandatory act. -/
theorem section160_committee_election_requires_national_authorisation
    (g : MunicipalCouncilGovernance) (h : g.valid)
    (hElected : g.committeesElected) :
    g.nationalLegislationPermitsCommittees :=
  h.2.2.1 hElected

/-- Section 160(1)(d): personnel may be employed only where necessary for
the effective performance of municipal functions. -/
theorem section160_personnel_employment_is_necessity_limited
    (g : MunicipalCouncilGovernance) (h : g.valid)
    (hEmployed : g.personnelEmployed) :
    g.personnelNecessaryForEffectivePerformance :=
  h.2.2.2 hEmployed

/-- Ontology: `ZA-CONST:Power`, `ZA-CONST:LegalNorm` and
`ZA-CONST:FormalModel`. Section 160(5) identifies the matters for which
national legislation may provide Council/committee criteria. This is a
permissive legislative competence, not a requirement that criteria exist. -/
inductive MunicipalCouncilCriteriaSubject where
  | councilSize
  | whetherCommitteesMayBeElected
  | committeeSize
  deriving DecidableEq, Repr

def section160_5_criteriaSubjects : List MunicipalCouncilCriteriaSubject :=
  [ .councilSize, .whetherCommitteesMayBeElected, .committeeSize ]

def NationalMunicipalCouncilCriteriaPower.mayPrescribe
    (subject : MunicipalCouncilCriteriaSubject) : Prop :=
  subject ∈ section160_5_criteriaSubjects

theorem section160_5_has_three_criteria_subjects :
    section160_5_criteriaSubjects.length = 3 := by rfl

theorem section160_5_permits_council_size_criteria :
    NationalMunicipalCouncilCriteriaPower.mayPrescribe .councilSize := by
  simp [NationalMunicipalCouncilCriteriaPower.mayPrescribe,
    section160_5_criteriaSubjects]

theorem section160_5_permits_committee_election_criteria :
    NationalMunicipalCouncilCriteriaPower.mayPrescribe
      .whetherCommitteesMayBeElected := by
  simp [NationalMunicipalCouncilCriteriaPower.mayPrescribe,
    section160_5_criteriaSubjects]

theorem section160_5_permits_committee_size_criteria :
    NationalMunicipalCouncilCriteriaPower.mayPrescribe .committeeSize := by
  simp [NationalMunicipalCouncilCriteriaPower.mayPrescribe,
    section160_5_criteriaSubjects]

/-- Ontology: `ZA-CONST:Power`, `ZA-CONST:LegalNorm` and
`ZA-CONST:FormalModel`. Section 160(6) permits Municipal Councils to make
by-laws for exactly the three listed subject groups. The permission is not
an obligation to enact such by-laws. -/
inductive MunicipalCouncilBylawSubject where
  | internalArrangements
  | businessAndProceedings
  | committeeEstablishmentCompositionProceduresPowersAndFunctions
  deriving DecidableEq, Repr

def section160_6_bylawSubjects : List MunicipalCouncilBylawSubject :=
  [ .internalArrangements, .businessAndProceedings,
    .committeeEstablishmentCompositionProceduresPowersAndFunctions ]

def MunicipalCouncilBylawAuthority.mayPrescribe
    (subject : MunicipalCouncilBylawSubject) : Prop :=
  subject ∈ section160_6_bylawSubjects

theorem section160_6_has_three_bylaw_subject_groups :
    section160_6_bylawSubjects.length = 3 := by rfl

theorem section160_6_permits_internal_arrangement_bylaws :
    MunicipalCouncilBylawAuthority.mayPrescribe .internalArrangements := by
  simp [MunicipalCouncilBylawAuthority.mayPrescribe,
    section160_6_bylawSubjects]

theorem section160_6_permits_business_and_proceedings_bylaws :
    MunicipalCouncilBylawAuthority.mayPrescribe .businessAndProceedings := by
  simp [MunicipalCouncilBylawAuthority.mayPrescribe,
    section160_6_bylawSubjects]

theorem section160_6_permits_committee_bylaws :
    MunicipalCouncilBylawAuthority.mayPrescribe
      .committeeEstablishmentCompositionProceduresPowersAndFunctions := by
  simp [MunicipalCouncilBylawAuthority.mayPrescribe,
    section160_6_bylawSubjects]

/-- Canonical section 160(3)–(4) vote validity: retain the quorum,
attendance-bound ballot and applicable voting threshold from `validDecision`,
and add the independently mandatory all-members majority plus notice and
publication requirements whenever the matter is a by-law. -/
def MunicipalCouncilVote.valid (v : MunicipalCouncilVote) : Prop :=
  v.validDecision ∧ v.validBylawDecision


/-! ## Section 139: provincial intervention in municipalities -/

structure ProvincialMunicipalIntervention where
  interventionTaken : Prop
  municipalityFailsOrIsUnableToFulfilExecutiveObligation : Prop
  obligationArisesUnderConstitution : Prop
  obligationArisesUnderLegislation : Prop
  appropriateStepsTakenToEnsureFulfilment : Prop
  directiveIssuedToMunicipality : Prop
  directiveDescribesFailureAndRequiredSteps : Prop
  provincialExecutiveAssumesResponsibility : Prop
  responsibilityAssumedOnlyToNecessaryExtent : Prop
  essentialOrMinimumServiceStandardsMaintained : Prop
  unreasonablePrejudiceToAnotherMunicipalityOrProvincePrevented : Prop
  economicUnityMaintained : Prop
  municipalityDissolvedInExceptionalCircumstances : Prop
  administratorAppointedUntilNewCouncil : Prop
  dissolutionNoticeImmediatelySubmitted : Prop
  dissolutionEffectiveAfter14Days : Prop
  dissolutionSetAsideBeforeEffectiveDate : Prop
  writtenNoticeWithin14DaysForResponsibilityAssumption : Prop
  ministerApprovesWithin28Days : Prop
  ncopApprovesWithin180Days : Prop
  interventionReviewedRegularly : Prop
  budgetOrRevenueMeasuresFailure : Prop
  appropriateBudgetStepsTaken : Prop
  temporaryBudgetOrRevenueMeasuresApproved : Prop
  financialCrisis : Prop
  recoveryPlanImposed : Prop
  recoveryPlanPreparedUnderNationalLegislation : Prop
  recoveryPlanBindsOnlyToNecessaryExtent : Prop
  municipalityFailsToAdoptRecoveryMeasures : Prop
  councilDissolvedForRecoveryPlan : Prop
  administratorAppointedForRecoveryPlan : Prop
  temporaryMeasuresApprovedForRecoveryPlan : Prop
  provincialExecutiveAssumesRecoveryImplementation : Prop
  noticeForSubsection4Or5WithinSevenDays : Prop
  provincialExecutiveCannotOrFailsOrInadequatelyExercisesPowers : Prop
  nationalExecutiveIntervenesInProvincialExecutiveStead : Prop
  electionWithinDaysAfterDissolution : Nat

def ProvincialMunicipalIntervention.valid
    (i : ProvincialMunicipalIntervention) : Prop :=
  (i.interventionTaken →
    (i.municipalityFailsOrIsUnableToFulfilExecutiveObligation ∧
      (i.obligationArisesUnderConstitution ∨
        i.obligationArisesUnderLegislation) ∧
      i.appropriateStepsTakenToEnsureFulfilment)) ∧
  (i.directiveIssuedToMunicipality →
    i.directiveDescribesFailureAndRequiredSteps) ∧
  (i.provincialExecutiveAssumesResponsibility →
    i.responsibilityAssumedOnlyToNecessaryExtent ∧
    (i.essentialOrMinimumServiceStandardsMaintained ∨
      i.unreasonablePrejudiceToAnotherMunicipalityOrProvincePrevented ∨
      i.economicUnityMaintained) ∧
    i.writtenNoticeWithin14DaysForResponsibilityAssumption ∧
    i.ministerApprovesWithin28Days ∧ i.ncopApprovesWithin180Days ∧
    i.interventionReviewedRegularly) ∧
  (i.municipalityDissolvedInExceptionalCircumstances →
    i.administratorAppointedUntilNewCouncil ∧
    i.dissolutionNoticeImmediatelySubmitted ∧
    i.dissolutionEffectiveAfter14Days ∧
    i.electionWithinDaysAfterDissolution ≤ 90) ∧
  (i.dissolutionSetAsideBeforeEffectiveDate →
    i.municipalityDissolvedInExceptionalCircumstances) ∧
  (i.budgetOrRevenueMeasuresFailure →
    i.appropriateBudgetStepsTaken ∧
    i.temporaryBudgetOrRevenueMeasuresApproved) ∧
  (i.financialCrisis →
    i.recoveryPlanImposed ∧ i.recoveryPlanPreparedUnderNationalLegislation ∧
    i.recoveryPlanBindsOnlyToNecessaryExtent) ∧
  (i.municipalityFailsToAdoptRecoveryMeasures →
    (i.councilDissolvedForRecoveryPlan ∧
      i.administratorAppointedForRecoveryPlan ∧
      i.temporaryMeasuresApprovedForRecoveryPlan) ∨
    (¬ i.councilDissolvedForRecoveryPlan ∧
      i.provincialExecutiveAssumesRecoveryImplementation)) ∧
  ((i.budgetOrRevenueMeasuresFailure ∨ i.financialCrisis) →
    i.noticeForSubsection4Or5WithinSevenDays) ∧
  ((i.budgetOrRevenueMeasuresFailure ∨ i.financialCrisis) ∧
    i.provincialExecutiveCannotOrFailsOrInadequatelyExercisesPowers →
    i.nationalExecutiveIntervenesInProvincialExecutiveStead)


/-- Section 139(1): a provincial intervention is not constitutionally
triggered by a municipal failure unrelated to an obligation arising under
the Constitution or legislation. -/
theorem section139_intervention_requires_municipal_executive_failure
    (i : ProvincialMunicipalIntervention) (h : i.valid)
    (hIntervention : i.interventionTaken) :
    i.municipalityFailsOrIsUnableToFulfilExecutiveObligation :=
  (h.1 hIntervention).1

theorem section139_failed_municipal_obligation_must_arise_under_constitution_or_legislation
    (i : ProvincialMunicipalIntervention) (h : i.valid)
    (hIntervention : i.interventionTaken) :
    i.obligationArisesUnderConstitution ∨
      i.obligationArisesUnderLegislation :=
  (h.1 hIntervention).2.1

theorem section139_intervention_steps_must_be_appropriate
    (i : ProvincialMunicipalIntervention) (h : i.valid)
    (hIntervention : i.interventionTaken) :
    i.appropriateStepsTakenToEnsureFulfilment :=
  (h.1 hIntervention).2.2

/-- Section 139(1) is permissive: a municipality's failure does not compel
the provincial executive to intervene. Without an intervention, the
appropriate-steps and source preconditions are not activated. -/
def section139_no_intervention_despite_municipal_failure :
    ProvincialMunicipalIntervention where
  interventionTaken := False
  municipalityFailsOrIsUnableToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := False
  obligationArisesUnderLegislation := False
  appropriateStepsTakenToEnsureFulfilment := False
  directiveIssuedToMunicipality := False
  directiveDescribesFailureAndRequiredSteps := False
  provincialExecutiveAssumesResponsibility := False
  responsibilityAssumedOnlyToNecessaryExtent := False
  essentialOrMinimumServiceStandardsMaintained := False
  unreasonablePrejudiceToAnotherMunicipalityOrProvincePrevented := False
  economicUnityMaintained := False
  municipalityDissolvedInExceptionalCircumstances := False
  administratorAppointedUntilNewCouncil := False
  dissolutionNoticeImmediatelySubmitted := False
  dissolutionEffectiveAfter14Days := False
  dissolutionSetAsideBeforeEffectiveDate := False
  writtenNoticeWithin14DaysForResponsibilityAssumption := False
  ministerApprovesWithin28Days := False
  ncopApprovesWithin180Days := False
  interventionReviewedRegularly := False
  budgetOrRevenueMeasuresFailure := False
  appropriateBudgetStepsTaken := False
  temporaryBudgetOrRevenueMeasuresApproved := False
  financialCrisis := False
  recoveryPlanImposed := False
  recoveryPlanPreparedUnderNationalLegislation := False
  recoveryPlanBindsOnlyToNecessaryExtent := False
  municipalityFailsToAdoptRecoveryMeasures := False
  councilDissolvedForRecoveryPlan := False
  administratorAppointedForRecoveryPlan := False
  temporaryMeasuresApprovedForRecoveryPlan := False
  provincialExecutiveAssumesRecoveryImplementation := False
  noticeForSubsection4Or5WithinSevenDays := False
  provincialExecutiveCannotOrFailsOrInadequatelyExercisesPowers := False
  nationalExecutiveIntervenesInProvincialExecutiveStead := False
  electionWithinDaysAfterDissolution := 0

theorem section139_no_intervention_does_not_create_mandatory_step_duty :
    section139_no_intervention_despite_municipal_failure.valid := by
  simp [ProvincialMunicipalIntervention.valid,
    section139_no_intervention_despite_municipal_failure]

/-- Countermodel: even if appropriate steps are proposed, an alleged
municipal failure with no constitutional or legislative source is not a
valid section 139(1) intervention trigger. -/
def section139_failure_without_constitutional_or_legislative_source :
    ProvincialMunicipalIntervention where
  interventionTaken := True
  municipalityFailsOrIsUnableToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := False
  obligationArisesUnderLegislation := False
  appropriateStepsTakenToEnsureFulfilment := True
  directiveIssuedToMunicipality := False
  directiveDescribesFailureAndRequiredSteps := False
  provincialExecutiveAssumesResponsibility := False
  responsibilityAssumedOnlyToNecessaryExtent := False
  essentialOrMinimumServiceStandardsMaintained := False
  unreasonablePrejudiceToAnotherMunicipalityOrProvincePrevented := False
  economicUnityMaintained := False
  municipalityDissolvedInExceptionalCircumstances := False
  administratorAppointedUntilNewCouncil := False
  dissolutionNoticeImmediatelySubmitted := False
  dissolutionEffectiveAfter14Days := False
  dissolutionSetAsideBeforeEffectiveDate := False
  writtenNoticeWithin14DaysForResponsibilityAssumption := False
  ministerApprovesWithin28Days := False
  ncopApprovesWithin180Days := False
  interventionReviewedRegularly := False
  budgetOrRevenueMeasuresFailure := False
  appropriateBudgetStepsTaken := False
  temporaryBudgetOrRevenueMeasuresApproved := False
  financialCrisis := False
  recoveryPlanImposed := False
  recoveryPlanPreparedUnderNationalLegislation := False
  recoveryPlanBindsOnlyToNecessaryExtent := False
  municipalityFailsToAdoptRecoveryMeasures := False
  councilDissolvedForRecoveryPlan := False
  administratorAppointedForRecoveryPlan := False
  temporaryMeasuresApprovedForRecoveryPlan := False
  provincialExecutiveAssumesRecoveryImplementation := False
  noticeForSubsection4Or5WithinSevenDays := False
  provincialExecutiveCannotOrFailsOrInadequatelyExercisesPowers := False
  nationalExecutiveIntervenesInProvincialExecutiveStead := False
  electionWithinDaysAfterDissolution := 0

theorem section139_failure_without_constitutional_or_legislative_source_is_invalid :
    ¬ section139_failure_without_constitutional_or_legislative_source.valid := by
  simp [ProvincialMunicipalIntervention.valid,
    section139_failure_without_constitutional_or_legislative_source]


/-! ## Section 163: organised local government -/

/-- Section 163(1) imposes a mandatory duty on Parliament to enact a
section 76 Act providing for recognition of national and provincial
municipal organisations and procedures through which local government may
consult, designate NCOP representatives and participate in the section
221(1)(c) process. The model requires the procedures to be established; it
does not require local government actually to exercise every optional
participatory route. -/
structure OrganisedLocalGovernment where
  nationalActEnacted : Prop
  section76ProcedureFollowed : Prop
  nationalAndProvincialMunicipalOrganisationsRecognised : Prop
  consultationProcedureDetermined : Prop
  ncopRepresentativeDesignationProcedureDetermined : Prop
  section221ProcessParticipationProcedureDetermined : Prop

def OrganisedLocalGovernment.valid (o : OrganisedLocalGovernment) : Prop :=
  o.nationalActEnacted ∧
  o.section76ProcedureFollowed ∧
  o.nationalAndProvincialMunicipalOrganisationsRecognised ∧
  o.consultationProcedureDetermined ∧
  o.ncopRepresentativeDesignationProcedureDetermined ∧
  o.section221ProcessParticipationProcedureDetermined

theorem section163_requires_section76_national_legislation
    (o : OrganisedLocalGovernment) (h : o.valid) :
    o.nationalActEnacted ∧ o.section76ProcedureFollowed := by
  exact ⟨h.1, h.2.1⟩

theorem section163_requires_all_three_participation_procedures
    (o : OrganisedLocalGovernment) (h : o.valid) :
    o.consultationProcedureDetermined ∧
      o.ncopRepresentativeDesignationProcedureDetermined ∧
      o.section221ProcessParticipationProcedureDetermined := by
  exact ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

/-- A compliant section 163 national Act is enacted under section 76,
recognises both levels of organised local government, and determines all
three constitutionally listed participation procedures. -/
def section163_compliant_organised_local_government :
    OrganisedLocalGovernment where
  nationalActEnacted := True
  section76ProcedureFollowed := True
  nationalAndProvincialMunicipalOrganisationsRecognised := True
  consultationProcedureDetermined := True
  ncopRepresentativeDesignationProcedureDetermined := True
  section221ProcessParticipationProcedureDetermined := True

theorem section163_compliant_organised_local_government_is_valid :
    section163_compliant_organised_local_government.valid := by
  simp [OrganisedLocalGovernment.valid,
    section163_compliant_organised_local_government]

def section163_no_national_act :=
  { section163_compliant_organised_local_government with
    nationalActEnacted := False }

theorem section163_no_national_act_is_invalid :
    ¬ section163_no_national_act.valid := by
  simp [OrganisedLocalGovernment.valid, section163_no_national_act,
    section163_compliant_organised_local_government]

def section163_act_not_enacted_under_section76 :=
  { section163_compliant_organised_local_government with
    section76ProcedureFollowed := False }

theorem section163_act_not_enacted_under_section76_is_invalid :
    ¬ section163_act_not_enacted_under_section76.valid := by
  simp [OrganisedLocalGovernment.valid,
    section163_act_not_enacted_under_section76,
    section163_compliant_organised_local_government]

def section163_organisations_not_recognised :=
  { section163_compliant_organised_local_government with
    nationalAndProvincialMunicipalOrganisationsRecognised := False }

theorem section163_organisations_not_recognised_is_invalid :
    ¬ section163_organisations_not_recognised.valid := by
  simp [OrganisedLocalGovernment.valid,
    section163_organisations_not_recognised,
    section163_compliant_organised_local_government]

def section163_consultation_procedure_omitted :=
  { section163_compliant_organised_local_government with
    consultationProcedureDetermined := False }

theorem section163_consultation_procedure_omitted_is_invalid :
    ¬ section163_consultation_procedure_omitted.valid := by
  simp [OrganisedLocalGovernment.valid,
    section163_consultation_procedure_omitted,
    section163_compliant_organised_local_government]

def section163_ncop_designation_procedure_omitted :=
  { section163_compliant_organised_local_government with
    ncopRepresentativeDesignationProcedureDetermined := False }

theorem section163_ncop_designation_procedure_omitted_is_invalid :
    ¬ section163_ncop_designation_procedure_omitted.valid := by
  simp [OrganisedLocalGovernment.valid,
    section163_ncop_designation_procedure_omitted,
    section163_compliant_organised_local_government]

def section163_section221_procedure_omitted :=
  { section163_compliant_organised_local_government with
    section221ProcessParticipationProcedureDetermined := False }

theorem section163_section221_procedure_omitted_is_invalid :
    ¬ section163_section221_procedure_omitted.valid := by
  simp [OrganisedLocalGovernment.valid,
    section163_section221_procedure_omitted,
    section163_compliant_organised_local_government]

/-- Section 161 is permissive at constitutional level. Read with
section 28 of the Local Government: Municipal Structures Act 117 of 1998,
however, provincial legislation must provide at least the statutory minimum
privileges and immunities; the national Act also supplies an interim default
until provincial legislation is enacted. -/
structure MunicipalCouncilPrivilegeFramework where
  nationalLegislationFrameworkExists : Prop
  provincialLegislationWithinNationalFramework : Prop
  privilegesOrImmunitiesProvided : Prop

def MunicipalCouncilPrivilegeFramework.authorised
    (p : MunicipalCouncilPrivilegeFramework) : Prop :=
  p.privilegesOrImmunitiesProvided →
    p.nationalLegislationFrameworkExists ∧
    p.provincialLegislationWithinNationalFramework

theorem section161_provincial_privileges_require_national_framework
    (p : MunicipalCouncilPrivilegeFramework)
    (h : p.authorised) :
    p.privilegesOrImmunitiesProvided →
      p.nationalLegislationFrameworkExists ∧
      p.provincialLegislationWithinNationalFramework := h


/-- Section 161 is permissive: provincial legislation may provide
privileges/immunities only within the national legislative framework; the
Constitution does not require a province to provide them. -/
def section161_valid_privilege_framework : MunicipalCouncilPrivilegeFramework where
  nationalLegislationFrameworkExists := True
  provincialLegislationWithinNationalFramework := True
  privilegesOrImmunitiesProvided := True

theorem section161_valid_privilege_framework_is_authorised :
    section161_valid_privilege_framework.authorised := by
  simp [MunicipalCouncilPrivilegeFramework.authorised,
    section161_valid_privilege_framework]

/-- No privilege legislation is not itself a constitutional breach of
section 161: the provincial competence is permissive, not mandatory. -/
def section161_no_privileges_provided_is_permitted :
    MunicipalCouncilPrivilegeFramework where
  nationalLegislationFrameworkExists := False
  provincialLegislationWithinNationalFramework := False
  privilegesOrImmunitiesProvided := False

theorem section161_no_privileges_provided_is_authorised :
    section161_no_privileges_provided_is_permitted.authorised := by
  simp [MunicipalCouncilPrivilegeFramework.authorised,
    section161_no_privileges_provided_is_permitted]

def section161_privileges_without_national_framework :=
  { section161_valid_privilege_framework with
    nationalLegislationFrameworkExists := False }

theorem section161_privileges_without_national_framework_are_unauthorised :
    ¬ section161_privileges_without_national_framework.authorised := by
  simp [MunicipalCouncilPrivilegeFramework.authorised,
    section161_privileges_without_national_framework,
    section161_valid_privilege_framework]

def section161_privileges_outside_national_framework :=
  { section161_valid_privilege_framework with
    provincialLegislationWithinNationalFramework := False }

theorem section161_privileges_outside_national_framework_are_unauthorised :
    ¬ section161_privileges_outside_national_framework.authorised := by
  simp [MunicipalCouncilPrivilegeFramework.authorised,
    section161_privileges_outside_national_framework,
    section161_valid_privilege_framework]

/-- Section 161 read with section 28 of the Local Government: Municipal
Structures Act 117 of 1998. The national framework requires provincial
legislation, when enacted, to provide the stated minimum protections. Until
that provincial legislation is enacted, the statutory privileges apply to
all Municipal Councils in the province. This models the statutory floor and
interim default, not the content or commencement of any particular provincial
Act or the complete judicial interpretation of the privilege. -/
structure MunicipalCouncilPrivilegeMinimums where
  provincialLegislationEnacted : Prop
  provincialLegislationWithinNationalFramework : Prop
  provincialLawProvidesFreedomOfSpeech : Prop
  freedomOfSpeechSubjectToCouncilRulesAndOrders : Prop
  provincialLawProvidesSpecifiedImmunity : Prop
  immunityCoversCouncilAndCommitteeStatements : Prop
  immunityCoversConsequentRevelations : Prop
  interimPrivilegesApplyToAllMunicipalCouncilsInProvince : Prop

def MunicipalCouncilPrivilegeMinimums.compliant
    (f : MunicipalCouncilPrivilegeMinimums) : Prop :=
  (f.provincialLegislationEnacted →
    f.provincialLegislationWithinNationalFramework ∧
    f.provincialLawProvidesFreedomOfSpeech ∧
    f.freedomOfSpeechSubjectToCouncilRulesAndOrders ∧
    f.provincialLawProvidesSpecifiedImmunity ∧
    f.immunityCoversCouncilAndCommitteeStatements ∧
    f.immunityCoversConsequentRevelations) ∧
  (¬ f.provincialLegislationEnacted →
    f.interimPrivilegesApplyToAllMunicipalCouncilsInProvince)

/-- Section 28(1): enacted provincial legislation must meet the national
minimum for freedom of speech, subject to Council rules, and specified
immunity for Council/committee statements and resulting revelations. -/
theorem section161_national_framework_requires_provincial_minimums
    (f : MunicipalCouncilPrivilegeMinimums)
    (h : f.compliant)
    (hProvincialLaw : f.provincialLegislationEnacted) :
    f.provincialLegislationWithinNationalFramework ∧
    f.provincialLawProvidesFreedomOfSpeech ∧
    f.freedomOfSpeechSubjectToCouncilRulesAndOrders ∧
    f.provincialLawProvidesSpecifiedImmunity ∧
    f.immunityCoversCouncilAndCommitteeStatements ∧
    f.immunityCoversConsequentRevelations :=
  h.1 hProvincialLaw

/-- Section 28(2): the national statutory privileges apply to every
Municipal Council in a province until the contemplated provincial law is
enacted. -/
theorem section161_interim_privileges_apply_until_provincial_law
    (f : MunicipalCouncilPrivilegeMinimums)
    (h : f.compliant)
    (hNoProvincialLaw : ¬ f.provincialLegislationEnacted) :
    f.interimPrivilegesApplyToAllMunicipalCouncilsInProvince :=
  h.2 hNoProvincialLaw

/-- Section 164: residual local-government matters may be prescribed by
national legislation or by provincial legislation within the framework of
national legislation. This is a legislative-authority rule, not a duty to
legislate on every residual matter. -/
structure ResidualLocalGovernmentLegislation where
  matterNotDealtWithInConstitution : Prop
  prescribedByNationalLegislation : Prop
  prescribedByProvincialLegislation : Prop
  provincialLegislationWithinNationalFramework : Prop

def ResidualLocalGovernmentLegislation.authorisedPrescription
    (r : ResidualLocalGovernmentLegislation) : Prop :=
  r.matterNotDealtWithInConstitution ∧
    (r.prescribedByNationalLegislation ∨
      (r.prescribedByProvincialLegislation ∧
        r.provincialLegislationWithinNationalFramework))

theorem section164_provincial_residual_legislation_requires_framework
    (r : ResidualLocalGovernmentLegislation)
    (h : r.authorisedPrescription)
    (hNotNational : ¬ r.prescribedByNationalLegislation) :
    r.provincialLegislationWithinNationalFramework := by
  exact h.2.resolve_left hNotNational |>.2


/-- Section 164 permits residual national legislation for a local-
government matter not otherwise dealt with in the Constitution. -/
def section164_national_residual_legislation : ResidualLocalGovernmentLegislation where
  matterNotDealtWithInConstitution := True
  prescribedByNationalLegislation := True
  prescribedByProvincialLegislation := False
  provincialLegislationWithinNationalFramework := False

theorem section164_national_residual_legislation_is_authorised :
    section164_national_residual_legislation.authorisedPrescription := by
  simp [ResidualLocalGovernmentLegislation.authorisedPrescription,
    section164_national_residual_legislation]

/-- Provincial residual legislation is authorised only within the national
legislative framework. -/
def section164_provincial_residual_legislation_within_framework :
    ResidualLocalGovernmentLegislation where
  matterNotDealtWithInConstitution := True
  prescribedByNationalLegislation := False
  prescribedByProvincialLegislation := True
  provincialLegislationWithinNationalFramework := True

theorem section164_provincial_residual_legislation_within_framework_is_authorised :
    section164_provincial_residual_legislation_within_framework.authorisedPrescription := by
  simp [ResidualLocalGovernmentLegislation.authorisedPrescription,
    section164_provincial_residual_legislation_within_framework]

def section164_provincial_residual_legislation_outside_framework :=
  { section164_provincial_residual_legislation_within_framework with
    provincialLegislationWithinNationalFramework := False }

theorem section164_provincial_residual_legislation_outside_framework_is_unauthorised :
    ¬ section164_provincial_residual_legislation_outside_framework.authorisedPrescription := by
  simp [ResidualLocalGovernmentLegislation.authorisedPrescription,
    section164_provincial_residual_legislation_outside_framework,
    section164_provincial_residual_legislation_within_framework]

def section164_matter_already_dealt_with_in_constitution :=
  { section164_national_residual_legislation with
    matterNotDealtWithInConstitution := False }

theorem section164_matter_already_dealt_with_in_constitution_is_unauthorised :
    ¬ section164_matter_already_dealt_with_in_constitution.authorisedPrescription := by
  simp [ResidualLocalGovernmentLegislation.authorisedPrescription,
    section164_matter_already_dealt_with_in_constitution,
    section164_national_residual_legislation]

/-! ## Direct proof anchors for Sections 151–153 -/

/-- Section 151(1): the municipal local-government sphere covers the whole
territory of the Republic. -/
theorem section151_requires_municipal_establishment_for_whole_republic
    (m : MunicipalityStatus) (h : m.compliant) :
    m.establishedForWholeRepublic := h.1

/-- Section 151(2): municipal executive and legislative authority is vested
in the Municipal Council. -/
theorem section151_vests_municipal_authority_in_council
    (m : MunicipalityStatus) (h : m.compliant) :
    m.authorityVestedInMunicipalCouncil := h.2.1

/-- Section 151(3): municipal self-government is exercised on the
municipality's own initiative, subject to the Constitution and national and
provincial legislation. -/
theorem section151_self_government_is_subject_to_higher_law
    (m : MunicipalityStatus) (h : m.compliant) :
    m.governsLocalAffairsOnOwnInitiative ∧
      m.subjectToConstitutionAndNationalProvincialLaw :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- Section 151(4): all sixteen actor/action/interest combinations are
represented separately for both higher spheres. -/
theorem section151_binds_both_higher_spheres_to_non_interference
    (n : MunicipalHigherSphereNonInterference)
    (h : n.compliant) :
    n.nationalDoesNotCompromiseAbilityToExercisePowers ∧
    n.nationalDoesNotCompromiseAbilityToPerformFunctions ∧
    n.nationalDoesNotCompromiseRightToExercisePowers ∧
    n.nationalDoesNotCompromiseRightToPerformFunctions ∧
    n.nationalDoesNotImpedeAbilityToExercisePowers ∧
    n.nationalDoesNotImpedeAbilityToPerformFunctions ∧
    n.nationalDoesNotImpedeRightToExercisePowers ∧
    n.nationalDoesNotImpedeRightToPerformFunctions ∧
    n.provincialDoesNotCompromiseAbilityToExercisePowers ∧
    n.provincialDoesNotCompromiseAbilityToPerformFunctions ∧
    n.provincialDoesNotCompromiseRightToExercisePowers ∧
    n.provincialDoesNotCompromiseRightToPerformFunctions ∧
    n.provincialDoesNotImpedeAbilityToExercisePowers ∧
    n.provincialDoesNotImpedeAbilityToPerformFunctions ∧
    n.provincialDoesNotImpedeRightToExercisePowers ∧
    n.provincialDoesNotImpedeRightToPerformFunctions := h

/-- Positive witness: the four Section 151(1)–(3) status requirements hold
together for a constitutionally compliant municipality. -/
def section151_compliant_municipality_status : MunicipalityStatus where
  establishedForWholeRepublic := True
  authorityVestedInMunicipalCouncil := True
  governsLocalAffairsOnOwnInitiative := True
  subjectToConstitutionAndNationalProvincialLaw := True

theorem section151_compliant_municipality_status_is_compliant :
    section151_compliant_municipality_status.compliant := by
  simp [MunicipalityStatus.compliant,
    section151_compliant_municipality_status]

/-- Municipalities must be established for the whole territory of the
Republic; a status model omitting that requirement is invalid. -/
def section151_municipality_not_established_for_whole_republic :
    MunicipalityStatus :=
  { section151_compliant_municipality_status with
    establishedForWholeRepublic := False }

theorem section151_municipality_not_established_for_whole_republic_is_invalid :
    ¬ section151_municipality_not_established_for_whole_republic.compliant := by
  simp [MunicipalityStatus.compliant,
    section151_municipality_not_established_for_whole_republic,
    section151_compliant_municipality_status]

/-- Municipal executive and legislative authority must be vested in the
Municipal Council. -/
def section151_municipal_authority_not_vested_in_council :
    MunicipalityStatus :=
  { section151_compliant_municipality_status with
    authorityVestedInMunicipalCouncil := False }

theorem section151_municipal_authority_not_vested_in_council_is_invalid :
    ¬ section151_municipal_authority_not_vested_in_council.compliant := by
  simp [MunicipalityStatus.compliant,
    section151_municipal_authority_not_vested_in_council,
    section151_compliant_municipality_status]

/-- Self-government on a municipality's own initiative is an express
component of Section 151(3). -/
def section151_self_government_without_own_initiative :
    MunicipalityStatus :=
  { section151_compliant_municipality_status with
    governsLocalAffairsOnOwnInitiative := False }

theorem section151_self_government_without_own_initiative_is_invalid :
    ¬ section151_self_government_without_own_initiative.compliant := by
  simp [MunicipalityStatus.compliant,
    section151_self_government_without_own_initiative,
    section151_compliant_municipality_status]

/-- Municipal initiative remains subject to the Constitution and national
and provincial legislation. -/
def section151_self_government_without_higher_law_constraint :
    MunicipalityStatus :=
  { section151_compliant_municipality_status with
    subjectToConstitutionAndNationalProvincialLaw := False }

theorem section151_self_government_without_higher_law_constraint_is_invalid :
    ¬ section151_self_government_without_higher_law_constraint.compliant := by
  simp [MunicipalityStatus.compliant,
    section151_self_government_without_higher_law_constraint,
    section151_compliant_municipality_status]

/-- Positive witness: all sixteen non-interference combinations apply
separately to national and provincial government. -/
def section151_both_higher_spheres_respect_municipal_powers :
    MunicipalHigherSphereNonInterference where
  nationalDoesNotCompromiseAbilityToExercisePowers := True
  nationalDoesNotCompromiseAbilityToPerformFunctions := True
  nationalDoesNotCompromiseRightToExercisePowers := True
  nationalDoesNotCompromiseRightToPerformFunctions := True
  nationalDoesNotImpedeAbilityToExercisePowers := True
  nationalDoesNotImpedeAbilityToPerformFunctions := True
  nationalDoesNotImpedeRightToExercisePowers := True
  nationalDoesNotImpedeRightToPerformFunctions := True
  provincialDoesNotCompromiseAbilityToExercisePowers := True
  provincialDoesNotCompromiseAbilityToPerformFunctions := True
  provincialDoesNotCompromiseRightToExercisePowers := True
  provincialDoesNotCompromiseRightToPerformFunctions := True
  provincialDoesNotImpedeAbilityToExercisePowers := True
  provincialDoesNotImpedeAbilityToPerformFunctions := True
  provincialDoesNotImpedeRightToExercisePowers := True
  provincialDoesNotImpedeRightToPerformFunctions := True

theorem section151_both_higher_spheres_respect_municipal_powers_is_compliant :
    section151_both_higher_spheres_respect_municipal_powers.compliant := by
  simp [MunicipalHigherSphereNonInterference.compliant,
    section151_both_higher_spheres_respect_municipal_powers]

/-- Countermodel: provincial government may not impede a municipality's
right to perform its functions. -/
def section151_provincial_government_impedes_municipal_right_to_perform_functions :
    MunicipalHigherSphereNonInterference :=
  { section151_both_higher_spheres_respect_municipal_powers with
    provincialDoesNotImpedeRightToPerformFunctions := False }

theorem section151_provincial_government_impedes_municipal_right_to_perform_functions_is_invalid :
    ¬ section151_provincial_government_impedes_municipal_right_to_perform_functions.compliant := by
  simp [MunicipalHigherSphereNonInterference.compliant,
    section151_provincial_government_impedes_municipal_right_to_perform_functions,
    section151_both_higher_spheres_respect_municipal_powers]

/-- Section 152(1): the source text enumerates exactly five local-government
objects. This is a structural count, not a claim that the objects are
exhaustively interpreted. -/
theorem section152_enumerates_five_objects :
    section152Objects.length = 5 := by rfl

/-- Section 152(2): the duty to strive for the five subsection (1) objects
is qualified by both financial and administrative capacity. -/
theorem section152_striving_duty_is_capacity_qualified
    (d : MunicipalObjectsDuty) (h : d.compliant) :
    d.strivesToAchieveSection152Objects ∧
    d.withinFinancialCapacity ∧ d.withinAdministrativeCapacity := h

theorem section152_object_catalogue_is_duplicate_free :
    section152Objects.Nodup := by
  simp [section152Objects]

theorem section152_includes_democratic_accountable_local_government :
    LocalGovernmentObject.democraticAndAccountableLocalGovernment ∈ section152Objects := by
  simp [section152Objects]

theorem section152_includes_sustainable_community_services :
    LocalGovernmentObject.sustainableCommunityServices ∈ section152Objects := by
  simp [section152Objects]

theorem section152_includes_social_and_economic_development :
    LocalGovernmentObject.socialAndEconomicDevelopment ∈ section152Objects := by
  simp [section152Objects]

theorem section152_includes_safe_and_healthy_environment :
    LocalGovernmentObject.safeAndHealthyEnvironment ∈ section152Objects := by
  simp [section152Objects]

theorem section152_includes_community_involvement :
    LocalGovernmentObject.communityInvolvement ∈ section152Objects := by
  simp [section152Objects]

/-- Positive witness: a municipality strives for all five objects within
both independent capacity constraints. -/
def section152_compliant_municipal_objects_duty : MunicipalObjectsDuty where
  strivesToAchieveSection152Objects := True
  withinFinancialCapacity := True
  withinAdministrativeCapacity := True

theorem section152_compliant_municipal_objects_duty_is_valid :
    section152_compliant_municipal_objects_duty.compliant := by
  simp [MunicipalObjectsDuty.compliant,
    section152_compliant_municipal_objects_duty]

/-- The constitutional duty is to strive; omission of the striving duty
itself is non-compliant. -/
def section152_municipality_does_not_strive :
    MunicipalObjectsDuty :=
  { section152_compliant_municipal_objects_duty with
    strivesToAchieveSection152Objects := False }

theorem section152_municipality_does_not_strive_is_invalid :
    ¬ section152_municipality_does_not_strive.compliant := by
  simp [MunicipalObjectsDuty.compliant,
    section152_municipality_does_not_strive,
    section152_compliant_municipal_objects_duty]

/-- The striving duty is qualified by financial capacity. -/
def section152_striving_exceeds_financial_capacity :
    MunicipalObjectsDuty :=
  { section152_compliant_municipal_objects_duty with
    withinFinancialCapacity := False }

theorem section152_striving_exceeds_financial_capacity_is_invalid :
    ¬ section152_striving_exceeds_financial_capacity.compliant := by
  simp [MunicipalObjectsDuty.compliant,
    section152_striving_exceeds_financial_capacity,
    section152_compliant_municipal_objects_duty]

/-- The striving duty is independently qualified by administrative capacity. -/
def section152_striving_exceeds_administrative_capacity :
    MunicipalObjectsDuty :=
  { section152_compliant_municipal_objects_duty with
    withinAdministrativeCapacity := False }

theorem section152_striving_exceeds_administrative_capacity_is_invalid :
    ¬ section152_striving_exceeds_administrative_capacity.compliant := by
  simp [MunicipalObjectsDuty.compliant,
    section152_striving_exceeds_administrative_capacity,
    section152_compliant_municipal_objects_duty]

/-- Section 153(1): the administration/planning requirements and participation
in national and provincial development programmes are cumulative duties. -/
theorem section153_requires_all_developmental_duties
    (d : MunicipalDevelopmentDuty) (h : d.compliant) :
    d.structuresAndManagesAdministrationBudgetingAndPlanning ∧
    d.prioritisesBasicCommunityNeeds ∧
    d.promotesSocialAndEconomicDevelopment ∧
    d.participatesInNationalDevelopmentProgrammes ∧
    d.participatesInProvincialDevelopmentProgrammes := h

theorem section153_planning_process_prioritises_basic_needs
    (d : MunicipalDevelopmentDuty) (h : d.compliant) :
    d.prioritisesBasicCommunityNeeds := h.2.1

theorem section153_planning_process_promotes_social_economic_development
    (d : MunicipalDevelopmentDuty) (h : d.compliant) :
    d.promotesSocialAndEconomicDevelopment := h.2.2.1

theorem section153_participates_in_national_development_programmes
    (d : MunicipalDevelopmentDuty) (h : d.compliant) :
    d.participatesInNationalDevelopmentProgrammes := h.2.2.2.1

theorem section153_participates_in_provincial_development_programmes
    (d : MunicipalDevelopmentDuty) (h : d.compliant) :
    d.participatesInProvincialDevelopmentProgrammes := h.2.2.2.2

/-- Positive witness: the municipality structures its administration,
budgeting and planning around community needs and development, and
participates in both national and provincial programmes. -/
def section153_compliant_development_duty : MunicipalDevelopmentDuty where
  structuresAndManagesAdministrationBudgetingAndPlanning := True
  prioritisesBasicCommunityNeeds := True
  promotesSocialAndEconomicDevelopment := True
  participatesInNationalDevelopmentProgrammes := True
  participatesInProvincialDevelopmentProgrammes := True

theorem section153_compliant_development_duty_is_valid :
    section153_compliant_development_duty.compliant := by
  simp [MunicipalDevelopmentDuty.compliant,
    section153_compliant_development_duty]

/-- Each of the five Section 153(1) requirements is independently
necessary; this countermodel omits the planning-process duty. -/
def section153_omits_planning_process_duty : MunicipalDevelopmentDuty :=
  { section153_compliant_development_duty with
    structuresAndManagesAdministrationBudgetingAndPlanning := False }

theorem section153_omits_planning_process_duty_is_invalid :
    ¬ section153_omits_planning_process_duty.compliant := by
  simp [MunicipalDevelopmentDuty.compliant,
    section153_omits_planning_process_duty,
    section153_compliant_development_duty]

def section153_omits_basic_needs_priority : MunicipalDevelopmentDuty :=
  { section153_compliant_development_duty with
    prioritisesBasicCommunityNeeds := False }

theorem section153_omits_basic_needs_priority_is_invalid :
    ¬ section153_omits_basic_needs_priority.compliant := by
  simp [MunicipalDevelopmentDuty.compliant,
    section153_omits_basic_needs_priority,
    section153_compliant_development_duty]

def section153_omits_social_economic_development : MunicipalDevelopmentDuty :=
  { section153_compliant_development_duty with
    promotesSocialAndEconomicDevelopment := False }

theorem section153_omits_social_economic_development_is_invalid :
    ¬ section153_omits_social_economic_development.compliant := by
  simp [MunicipalDevelopmentDuty.compliant,
    section153_omits_social_economic_development,
    section153_compliant_development_duty]

def section153_omits_national_programme_participation : MunicipalDevelopmentDuty :=
  { section153_compliant_development_duty with
    participatesInNationalDevelopmentProgrammes := False }

theorem section153_omits_national_programme_participation_is_invalid :
    ¬ section153_omits_national_programme_participation.compliant := by
  simp [MunicipalDevelopmentDuty.compliant,
    section153_omits_national_programme_participation,
    section153_compliant_development_duty]

def section153_omits_provincial_programme_participation : MunicipalDevelopmentDuty :=
  { section153_compliant_development_duty with
    participatesInProvincialDevelopmentProgrammes := False }

theorem section153_omits_provincial_programme_participation_is_invalid :
    ¬ section153_omits_provincial_programme_participation.compliant := by
  simp [MunicipalDevelopmentDuty.compliant,
    section153_omits_provincial_programme_participation,
    section153_compliant_development_duty]


/-! ## Direct proof anchors for Sections 154–157 -/

/-- Section 154(1): both national and provincial governments bear
separate legislative/other-measures duties across all three capacity
dimensions. -/
theorem section154_requires_intergovernmental_capacity_support
    (s : IntergovernmentalMunicipalSupport) (h : s.compliant) :
    s.nationalGovernmentUsesLegislativeMeasures ∧
    s.nationalGovernmentUsesOtherMeasures ∧
    s.provincialGovernmentUsesLegislativeMeasures ∧
    s.provincialGovernmentUsesOtherMeasures ∧
    s.capacityToManageOwnAffairsSupportedAndStrengthened ∧
    s.capacityToExercisePowersSupportedAndStrengthened ∧
    s.capacityToPerformFunctionsSupportedAndStrengthened :=
  section154_1_support_duty_covers_each_sphere_and_capacity_dimension s h

/-- Section 154(2): only an affected draft triggers prior publication and
the three representation opportunities. -/
theorem section154_requires_prior_publication_and_representations
    (s : IntergovernmentalMunicipalSupport) (h : s.compliant)
    (hAffected : s.draftAffectsLocalGovernmentStatusInstitutionsPowersOrFunctions) :
    s.draftPublishedForPublicComment ∧
      s.draftPublishedBeforeIntroduction ∧
      s.organisedLocalGovernmentHasOpportunityToMakeRepresentations ∧
      s.municipalitiesHaveOpportunityToMakeRepresentations ∧
      s.otherInterestedPersonsHaveOpportunityToMakeRepresentations :=
  section154_2_publication_and_participation_triggered_only_by_affected_draft
    s h hAffected

/-- Section 155(1)–(3): national legislation defines municipality types,
category thresholds and the independent boundary authority; the category
arrangement must also provide for the division of powers between category B
and C municipalities. -/
theorem section155_requires_national_establishment_framework
    (f : MunicipalEstablishmentFramework) (h : f.valid) :
    f.nationalLawDefinesMunicipalityTypesByCategory ∧
      f.nationalLawSetsCategoryAOrBAndCThresholds ∧
      f.independentBoundaryAuthorityEstablishedByNationalLaw ∧
      f.nationalLawProvidesBAndCPowerDivision :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Section 155(4): all national legislation required by subsection (3)
must take account of the need for equitable and sustainable municipal
service provision. -/
theorem section155_subsection3_legislation_accounts_for_equitable_sustainable_services
    (f : MunicipalEstablishmentFramework) (h : f.valid) :
    f.subsection3LegislationTakesIntoAccountEquitableAndSustainableServices := by
  rcases h with ⟨_, _, _, _, _, hServices, _, _, _, _⟩
  exact hServices

/-- Section 155(6)–(7): provincial establishment and support functions
remain bounded by the national framework represented in the model. -/
theorem section155_requires_provincial_establishment_and_support
    (f : MunicipalEstablishmentFramework) (h : f.valid) :
    f.provinceEstablishesMunicipalitiesUnderNationalFramework ∧
      f.provincialMonitoringAndSupportProvided ∧
      f.provincialCapacityDevelopmentPromoted :=
  by
    rcases h with ⟨_, _, _, _, _, _, hProvincialLaw, hEstablish, hMonitor, hCapacity⟩
    exact ⟨hEstablish, hMonitor, hCapacity⟩

/-- Section 155(5): provincial legislation determines the types of
municipality to be established in the province. -/
theorem section155_provincial_law_determines_municipality_types
    (f : MunicipalEstablishmentFramework) (h : f.valid) :
    f.provincialLawDeterminesMunicipalityTypes := by
  rcases h with ⟨_, _, _, _, _, _, hProvincialLaw, _, _, _⟩
  exact hProvincialLaw

/-- Section 155(1): concrete witnesses preserve the distinct authority
arrangements for categories A, B and C. -/
def section155_category_a_definition : MunicipalityCategoryDefinition where
  category := .categoryA
  hasExclusiveAuthority := True
  sharesAuthorityWithCategoryC := False
  categoryCAuthorityCoversMultipleMunicipalities := False

theorem section155_category_a_definition_is_valid :
    section155_category_a_definition.valid := by
  simp [MunicipalityCategoryDefinition.valid, section155_category_a_definition]

def section155_category_b_definition : MunicipalityCategoryDefinition where
  category := .categoryB
  hasExclusiveAuthority := False
  sharesAuthorityWithCategoryC := True
  categoryCAuthorityCoversMultipleMunicipalities := False

theorem section155_category_b_definition_is_valid :
    section155_category_b_definition.valid := by
  simp [MunicipalityCategoryDefinition.valid, section155_category_b_definition]

def section155_category_c_definition : MunicipalityCategoryDefinition where
  category := .categoryC
  hasExclusiveAuthority := False
  sharesAuthorityWithCategoryC := False
  categoryCAuthorityCoversMultipleMunicipalities := True

theorem section155_category_c_definition_is_valid :
    section155_category_c_definition.valid := by
  simp [MunicipalityCategoryDefinition.valid, section155_category_c_definition]

def section155_category_a_without_exclusive_authority : MunicipalityCategoryDefinition :=
  { section155_category_a_definition with hasExclusiveAuthority := False }

theorem section155_category_a_without_exclusive_authority_is_invalid :
    ¬ section155_category_a_without_exclusive_authority.valid := by
  simp [MunicipalityCategoryDefinition.valid,
    section155_category_a_without_exclusive_authority,
    section155_category_a_definition]

def section155_category_b_without_shared_authority : MunicipalityCategoryDefinition :=
  { section155_category_b_definition with sharesAuthorityWithCategoryC := False }

theorem section155_category_b_without_shared_authority_is_invalid :
    ¬ section155_category_b_without_shared_authority.valid := by
  simp [MunicipalityCategoryDefinition.valid,
    section155_category_b_without_shared_authority,
    section155_category_b_definition]

def section155_category_c_without_multi_municipality_area : MunicipalityCategoryDefinition :=
  { section155_category_c_definition with
    categoryCAuthorityCoversMultipleMunicipalities := False }

theorem section155_category_c_without_multi_municipality_area_is_invalid :
    ¬ section155_category_c_without_multi_municipality_area.valid := by
  simp [MunicipalityCategoryDefinition.valid,
    section155_category_c_without_multi_municipality_area,
    section155_category_c_definition]

/-- A positive model of the full Section 155(2)–(6) establishment
framework. Each component is kept distinct so the audit can trace the
national and provincial allocations separately. -/
def section155_compliant_establishment_framework : MunicipalEstablishmentFramework where
  nationalLawDefinesMunicipalityTypesByCategory := True
  nationalLawSetsCategoryAOrBAndCThresholds := True
  independentBoundaryAuthorityEstablishedByNationalLaw := True
  nationalLawProvidesBAndCPowerDivision := True
  bAndCPowerDivisionSubjectToSection229 := True
  subsection3LegislationTakesIntoAccountEquitableAndSustainableServices := True
  provincialLawDeterminesMunicipalityTypes := True
  provinceEstablishesMunicipalitiesUnderNationalFramework := True
  provincialMonitoringAndSupportProvided := True
  provincialCapacityDevelopmentPromoted := True

theorem section155_compliant_establishment_framework_is_valid :
    section155_compliant_establishment_framework.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_compliant_establishment_framework]

def section155_national_types_not_defined :=
  { section155_compliant_establishment_framework with
    nationalLawDefinesMunicipalityTypesByCategory := False }

theorem section155_national_types_not_defined_is_invalid :
    ¬ section155_national_types_not_defined.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_national_types_not_defined,
    section155_compliant_establishment_framework]

def section155_category_thresholds_not_established :=
  { section155_compliant_establishment_framework with
    nationalLawSetsCategoryAOrBAndCThresholds := False }

theorem section155_category_thresholds_not_established_is_invalid :
    ¬ section155_category_thresholds_not_established.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_category_thresholds_not_established,
    section155_compliant_establishment_framework]

def section155_independent_boundary_authority_not_established :=
  { section155_compliant_establishment_framework with
    independentBoundaryAuthorityEstablishedByNationalLaw := False }

theorem section155_independent_boundary_authority_not_established_is_invalid :
    ¬ section155_independent_boundary_authority_not_established.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_independent_boundary_authority_not_established,
    section155_compliant_establishment_framework]

def section155_b_c_power_division_not_provided :=
  { section155_compliant_establishment_framework with
    nationalLawProvidesBAndCPowerDivision := False }

theorem section155_b_c_power_division_not_provided_is_invalid :
    ¬ section155_b_c_power_division_not_provided.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_b_c_power_division_not_provided,
    section155_compliant_establishment_framework]

def section155_b_c_power_division_not_subject_to_section229 :=
  { section155_compliant_establishment_framework with
    bAndCPowerDivisionSubjectToSection229 := False }

theorem section155_b_c_power_division_not_subject_to_section229_is_invalid :
    ¬ section155_b_c_power_division_not_subject_to_section229.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_b_c_power_division_not_subject_to_section229,
    section155_compliant_establishment_framework]

def section155_subsection3_omits_service_equity :=
  { section155_compliant_establishment_framework with
    subsection3LegislationTakesIntoAccountEquitableAndSustainableServices := False }

theorem section155_subsection3_omits_service_equity_is_invalid :
    ¬ section155_subsection3_omits_service_equity.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_subsection3_omits_service_equity,
    section155_compliant_establishment_framework]

def section155_provincial_types_not_determined :=
  { section155_compliant_establishment_framework with
    provincialLawDeterminesMunicipalityTypes := False }

theorem section155_provincial_types_not_determined_is_invalid :
    ¬ section155_provincial_types_not_determined.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_provincial_types_not_determined,
    section155_compliant_establishment_framework]

def section155_province_does_not_establish_municipalities :=
  { section155_compliant_establishment_framework with
    provinceEstablishesMunicipalitiesUnderNationalFramework := False }

theorem section155_province_does_not_establish_municipalities_is_invalid :
    ¬ section155_province_does_not_establish_municipalities.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_province_does_not_establish_municipalities,
    section155_compliant_establishment_framework]

def section155_provincial_monitoring_not_provided :=
  { section155_compliant_establishment_framework with
    provincialMonitoringAndSupportProvided := False }

theorem section155_provincial_monitoring_not_provided_is_invalid :
    ¬ section155_provincial_monitoring_not_provided.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_provincial_monitoring_not_provided,
    section155_compliant_establishment_framework]

def section155_provincial_capacity_development_not_promoted :=
  { section155_compliant_establishment_framework with
    provincialCapacityDevelopmentPromoted := False }

theorem section155_provincial_capacity_development_not_promoted_is_invalid :
    ¬ section155_provincial_capacity_development_not_promoted.valid := by
  simp [MunicipalEstablishmentFramework.valid,
    section155_provincial_capacity_development_not_promoted,
    section155_compliant_establishment_framework]

/-- Section 155(7) is a permission with bounded subject matter, purpose,
and regulatory object; national exercise additionally observes section 44. -/
def section155_valid_national_executive_authority_regulation :
    MunicipalExecutiveAuthorityRegulation where
  sphere := .nationalGovernment
  matterListedInSchedules4And5 := True
  aimsToEnsureEffectiveMunicipalFunctionPerformance := True
  regulatesExerciseOfMunicipalExecutiveAuthorityUnderSection156_1 := True
  legislativeRegulatoryAuthorityExists := True
  executiveRegulatoryAuthorityExists := True
  nationalRegulationWithinSection44 := True

theorem section155_valid_national_executive_authority_regulation_is_permitted :
    section155_valid_national_executive_authority_regulation.permitted := by
  simp [MunicipalExecutiveAuthorityRegulation.permitted,
    section155_valid_national_executive_authority_regulation]

def section155_regulation_outside_schedules4_and5 :=
  { section155_valid_national_executive_authority_regulation with
    matterListedInSchedules4And5 := False }

theorem section155_regulation_outside_schedules4_and5_is_not_permitted :
    ¬ section155_regulation_outside_schedules4_and5.permitted := by
  simp [MunicipalExecutiveAuthorityRegulation.permitted,
    section155_regulation_outside_schedules4_and5,
    section155_valid_national_executive_authority_regulation]

def section155_national_regulation_not_subject_to_section44 :=
  { section155_valid_national_executive_authority_regulation with
    nationalRegulationWithinSection44 := False }

theorem section155_national_regulation_not_subject_to_section44_is_not_permitted :
    ¬ section155_national_regulation_not_subject_to_section44.permitted := by
  simp [MunicipalExecutiveAuthorityRegulation.permitted,
    section155_national_regulation_not_subject_to_section44,
    section155_valid_national_executive_authority_regulation]

/-- Section 156: a municipality must satisfy the competence condition
associated with the selected Schedule or legislative-assignment basis. -/
theorem section156_requires_selected_competence_basis
    (c : MunicipalCompetence) (h : c.valid) :
    (match c.basis with
     | .schedule4PartB => c.withinSchedule4PartB
     | .schedule5PartB => c.withinSchedule5PartB
     | .assignedByNationalLegislation => c.assignedByNationalLegislation
     | .assignedByProvincialLegislation => c.assignedByProvincialLegislation) :=
  h.1

/-- Section 156(4): where local necessity, effective local administration
and municipal capacity are present, assignment is conditioned on agreement
and its conditions. -/
theorem section156_assignment_requires_agreement_and_conditions
    (a : MunicipalFunctionAssignment) (h : a.valid)
    (hNecessary : a.relatesNecessarilyToLocalGovernment)
    (hEffective : a.mostEffectivelyAdministeredLocally)
    (hCapacity : a.municipalityHasAdministrativeCapacity) :
    a.nationalGovernmentAgrees ∧
      a.provincialGovernmentAgrees ∧
      a.agreementAndConditionsProvided ∧
      a.assignmentMadeByNationalAndProvincialGovernments :=
  h ⟨hNecessary, hEffective, hCapacity⟩

/-- A missing section 156(4)(a)–(c) condition does not trigger the
mandatory-assignment implication. This countermodel is deliberately narrow:
it does not assert that government may disregard an assignment duty once all
three constitutional conditions are satisfied. -/
def section156_assignment_without_capacity_countermodel :
    MunicipalFunctionAssignment :=
  { relatesNecessarilyToLocalGovernment := True
    mostEffectivelyAdministeredLocally := True
    municipalityHasAdministrativeCapacity := False
    nationalGovernmentAgrees := False
    provincialGovernmentAgrees := False
    agreementAndConditionsProvided := False
    assignmentMadeByNationalAndProvincialGovernments := False }

theorem section156_assignment_without_capacity_is_valid_countermodel :
    section156_assignment_without_capacity_countermodel.valid := by
  unfold MunicipalFunctionAssignment.valid
    section156_assignment_without_capacity_countermodel
  intro h
  exact False.elim h.2.2

theorem section156_absent_capacity_does_not_entail_assignment :
    ¬ section156_assignment_without_capacity_countermodel.assignmentMadeByNationalAndProvincialGovernments := by
  simp [section156_assignment_without_capacity_countermodel]

theorem section156_absent_capacity_does_not_entail_agreement :
    ¬ section156_assignment_without_capacity_countermodel.agreementAndConditionsProvided := by
  simp [section156_assignment_without_capacity_countermodel]

/-- Section 156(1): positive witnesses for each distinct competence
basis, without conflating Schedule matters with legislative assignments. -/
def section156_schedule4_part_b_competence : MunicipalCompetence where
  basis := .schedule4PartB
  withinSchedule4PartB := True
  withinSchedule5PartB := False
  assignedByNationalLegislation := False
  assignedByProvincialLegislation := False
  matterWithinMunicipalAdministrationCompetence := True
  powerReasonablyNecessaryOrIncidentalToEffectivePerformance := True

theorem section156_schedule4_part_b_competence_is_valid :
    section156_schedule4_part_b_competence.valid := by
  simp [MunicipalCompetence.valid, section156_schedule4_part_b_competence]

def section156_schedule5_part_b_competence : MunicipalCompetence where
  basis := .schedule5PartB
  withinSchedule4PartB := False
  withinSchedule5PartB := True
  assignedByNationalLegislation := False
  assignedByProvincialLegislation := False
  matterWithinMunicipalAdministrationCompetence := True
  powerReasonablyNecessaryOrIncidentalToEffectivePerformance := True

theorem section156_schedule5_part_b_competence_is_valid :
    section156_schedule5_part_b_competence.valid := by
  simp [MunicipalCompetence.valid, section156_schedule5_part_b_competence]

def section156_nationally_assigned_competence : MunicipalCompetence where
  basis := .assignedByNationalLegislation
  withinSchedule4PartB := False
  withinSchedule5PartB := False
  assignedByNationalLegislation := True
  assignedByProvincialLegislation := False
  matterWithinMunicipalAdministrationCompetence := True
  powerReasonablyNecessaryOrIncidentalToEffectivePerformance := True

theorem section156_nationally_assigned_competence_is_valid :
    section156_nationally_assigned_competence.valid := by
  simp [MunicipalCompetence.valid, section156_nationally_assigned_competence]

def section156_provincially_assigned_competence : MunicipalCompetence where
  basis := .assignedByProvincialLegislation
  withinSchedule4PartB := False
  withinSchedule5PartB := False
  assignedByNationalLegislation := False
  assignedByProvincialLegislation := True
  matterWithinMunicipalAdministrationCompetence := True
  powerReasonablyNecessaryOrIncidentalToEffectivePerformance := True

theorem section156_provincially_assigned_competence_is_valid :
    section156_provincially_assigned_competence.valid := by
  simp [MunicipalCompetence.valid, section156_provincially_assigned_competence]

def section156_schedule4_matter_outside_part_b :=
  { section156_schedule4_part_b_competence with withinSchedule4PartB := False }

theorem section156_schedule4_matter_outside_part_b_is_invalid :
    ¬ section156_schedule4_matter_outside_part_b.valid := by
  simp [MunicipalCompetence.valid, section156_schedule4_matter_outside_part_b,
    section156_schedule4_part_b_competence]

def section156_schedule5_matter_outside_part_b :=
  { section156_schedule5_part_b_competence with withinSchedule5PartB := False }

theorem section156_schedule5_matter_outside_part_b_is_invalid :
    ¬ section156_schedule5_matter_outside_part_b.valid := by
  simp [MunicipalCompetence.valid, section156_schedule5_matter_outside_part_b,
    section156_schedule5_part_b_competence]

def section156_national_assignment_without_legislation :=
  { section156_nationally_assigned_competence with
    assignedByNationalLegislation := False }

theorem section156_national_assignment_without_legislation_is_invalid :
    ¬ section156_national_assignment_without_legislation.valid := by
  simp [MunicipalCompetence.valid, section156_national_assignment_without_legislation,
    section156_nationally_assigned_competence]

def section156_provincial_assignment_without_legislation :=
  { section156_provincially_assigned_competence with
    assignedByProvincialLegislation := False }

theorem section156_provincial_assignment_without_legislation_is_invalid :
    ¬ section156_provincial_assignment_without_legislation.valid := by
  simp [MunicipalCompetence.valid, section156_provincial_assignment_without_legislation,
    section156_provincially_assigned_competence]

/-- Section 156(2) permission follows from a valid competence basis; it
does not impose a duty to enact or administer a by-law. -/
theorem section156_valid_competence_permits_bylaw_administration :
    section156_schedule4_part_b_competence.mayMakeAndAdministerBylaws :=
  section156_by_law_authority_is_permissive
    section156_schedule4_part_b_competence
    section156_schedule4_part_b_competence_is_valid

theorem section156_schedule4_competence_permits_incidental_power :
    section156_schedule4_part_b_competence.mayExerciseIncidentalPower := by
  simp [MunicipalCompetence.mayExerciseIncidentalPower,
    MunicipalCompetence.valid, section156_schedule4_part_b_competence]

/-- Section 156(3): a by-law conflicting with operative higher-sphere
legislation is invalid. -/
theorem section156_3_conflicting_bylaw_is_invalid_while_higher_law_operates
    (c : MunicipalBylawConflict) (h : c.validityRule)
    (hConflict : c.conflictsWithHigherSphereLegislation)
    (hOperative : ¬ c.higherSphereLegislationInoperativeUnderSection149) :
    c.bylawInvalidWhileHigherLawOperative :=
  h.1 ⟨hConflict, hOperative⟩

def section156_3_conflicting_bylaw_against_operative_higher_law :
    MunicipalBylawConflict where
  conflictsWithHigherSphereLegislation := True
  higherSphereLegislationInoperativeUnderSection149 := False
  bylawInvalidWhileHigherLawOperative := True
  bylawTreatedAsValidWhileHigherLawInoperative := False

theorem section156_3_conflicting_bylaw_against_operative_higher_law_is_valid :
    section156_3_conflicting_bylaw_against_operative_higher_law.validityRule := by
  simp [MunicipalBylawConflict.validityRule,
    section156_3_conflicting_bylaw_against_operative_higher_law]

def section156_3_conflicting_bylaw_wrongly_treated_as_valid :
    MunicipalBylawConflict where
  conflictsWithHigherSphereLegislation := True
  higherSphereLegislationInoperativeUnderSection149 := False
  bylawInvalidWhileHigherLawOperative := False
  bylawTreatedAsValidWhileHigherLawInoperative := True

theorem section156_3_conflicting_bylaw_wrongly_treated_as_valid_is_invalid :
    ¬ section156_3_conflicting_bylaw_wrongly_treated_as_valid.validityRule := by
  simp [MunicipalBylawConflict.validityRule,
    section156_3_conflicting_bylaw_wrongly_treated_as_valid]

/-- The assignment duty under section 156(4) is triggered only when all
three substantive conditions are present; absence of either necessity or
effective local administration does not activate the mandatory implication. -/
def section156_assignment_without_local_necessity : MunicipalFunctionAssignment :=
  { section156_valid_function_assignment with
    relatesNecessarilyToLocalGovernment := False
    nationalGovernmentAgrees := False
    provincialGovernmentAgrees := False
    agreementAndConditionsProvided := False
    assignmentMadeByNationalAndProvincialGovernments := False }

theorem section156_assignment_without_local_necessity_is_valid_boundary :
    section156_assignment_without_local_necessity.valid := by
  simp [MunicipalFunctionAssignment.valid,
    section156_assignment_without_local_necessity,
    section156_valid_function_assignment]

theorem section156_absent_local_necessity_does_not_entail_assignment :
    ¬ section156_assignment_without_local_necessity.assignmentMadeByNationalAndProvincialGovernments := by
  simp [section156_assignment_without_local_necessity]

def section156_assignment_without_effective_local_administration : MunicipalFunctionAssignment :=
  { section156_valid_function_assignment with
    mostEffectivelyAdministeredLocally := False
    nationalGovernmentAgrees := False
    provincialGovernmentAgrees := False
    agreementAndConditionsProvided := False
    assignmentMadeByNationalAndProvincialGovernments := False }

theorem section156_assignment_without_effective_local_administration_is_valid_boundary :
    section156_assignment_without_effective_local_administration.valid := by
  simp [MunicipalFunctionAssignment.valid,
    section156_assignment_without_effective_local_administration,
    section156_valid_function_assignment]

theorem section156_absent_effective_local_administration_does_not_entail_assignment :
    ¬ section156_assignment_without_effective_local_administration.assignmentMadeByNationalAndProvincialGovernments := by
  simp [section156_assignment_without_effective_local_administration]

/-- Section 156(5) grants only a conditioned incidental-power permission;
it does not make a non-incidental power available. -/
def section156_non_incidental_power_competence :=
  { section156_schedule4_part_b_competence with
    powerReasonablyNecessaryOrIncidentalToEffectivePerformance := False }

theorem section156_non_incidental_power_is_not_available :
    ¬ section156_non_incidental_power_competence.mayExerciseIncidentalPower := by
  simp [MunicipalCompetence.mayExerciseIncidentalPower,
    MunicipalCompetence.valid, section156_non_incidental_power_competence,
    section156_schedule4_part_b_competence]

/-- Section 157(1): a Municipal Council has at least one member and
uses only the elected route, the nationally authorised appointed route, or
both; each route is subject to its own constitutional conditions. -/
theorem section157_elected_members_follow_subsections_two_and_three
    (c : MunicipalCouncilComposition) (e : MunicipalCouncilElectoralSystem)
    (h : c.validWithElectoralSystem e)
    (hElected : c.electedMembers > 0) :
    e.valid := h.2 hElected

theorem section157_appointed_members_require_national_law_other_council_representation_and_fair_representation
    (c : MunicipalCouncilComposition) (e : MunicipalCouncilElectoralSystem)
    (h : c.validWithElectoralSystem e) (hAppointed : c.appointedMembers > 0) :
    c.appointmentAuthorisedByNationalLegislation ∧
      c.appointedByOtherMunicipalCouncilsToRepresentThem ∧
      c.fairRepresentationOfAppointingCouncilPartiesAndInterests :=
  h.1.2 hAppointed

theorem section157_council_composition_is_nonempty
    (c : MunicipalCouncilComposition) (e : MunicipalCouncilElectoralSystem)
    (h : c.validWithElectoralSystem e) :
    c.electedMembers + c.appointedMembers > 0 := by
  rcases h.1.1 with hElected | hAppointed
  · omega
  · omega

/-- Section 157(2)–(3): the national electoral framework must provide
proportional representation based on the municipal segment of the national
common voters roll, with party-list ordering, and a generally proportional
result. -/
theorem section157_requires_proportional_electoral_framework
    (e : MunicipalCouncilElectoralSystem) (h : e.valid) :
    e.nationalLegislationPrescribesSystem ∧
      e.proportionalRepresentationFromMunicipalVotersRoll ∧
      e.partyListOrderOfPreference ∧ e.generallyProportionalResult :=
  by
    rcases h with ⟨hNational, hProportional, hLists, _, hGeneral⟩
    exact ⟨hNational, hProportional, hLists, hGeneral⟩

/-- Section 157(4): where ward representation is used, ward delimitation
must be undertaken by an independent authority. -/
theorem section157_ward_delimitation_requires_independent_authority
    (e : MunicipalCouncilElectoralSystem) (h : e.valid)
    (hWardSystem : e.mayCombineWardRepresentation) :
    e.wardBoundariesDelimitedByIndependentAuthority :=
  h.2.2.2.1 hWardSystem

/-- Section 157(5): a person may vote in a municipality only when
registered on that municipality's segment of the national common voters roll. -/
theorem section157_voting_requires_registration_on_municipal_roll_segment
    (v : MunicipalVoterEligibility) (h : v.eligible) :
    v.registeredOnMunicipalSegment := h

/-- Section 157(6): appointments from another Council are constrained by
national legislation and fair representation of that Council's parties
and interests. -/
theorem section157_appointments_require_fair_representation
    (c : MunicipalCouncilComposition) (h : c.valid)
    (hAppointed : c.appointedMembers > 0) :
    c.appointmentAuthorisedByNationalLegislation ∧
      c.appointedByOtherMunicipalCouncilsToRepresentThem ∧
      c.fairRepresentationOfAppointingCouncilPartiesAndInterests :=
  h.2 hAppointed


/-- A valid ward-based electoral system satisfies the prescribed
national framework, municipal-roll proportionality, party-list ordering,
independent ward delimitation and general proportionality. -/
def section157_valid_ward_electoral_system : MunicipalCouncilElectoralSystem where
  nationalLegislationPrescribesSystem := True
  proportionalRepresentationFromMunicipalVotersRoll := True
  partyListOrderOfPreference := True
  mayCombineWardRepresentation := True
  wardBoundariesDelimitedByIndependentAuthority := True
  generallyProportionalResult := True

theorem section157_valid_ward_electoral_system_is_valid :
    section157_valid_ward_electoral_system.valid := by
  simp [MunicipalCouncilElectoralSystem.valid,
    section157_valid_ward_electoral_system]

/-- Where no ward system is used, the independent ward-delimitation
condition is not activated. -/
def section157_valid_non_ward_electoral_system : MunicipalCouncilElectoralSystem where
  nationalLegislationPrescribesSystem := True
  proportionalRepresentationFromMunicipalVotersRoll := True
  partyListOrderOfPreference := True
  mayCombineWardRepresentation := False
  wardBoundariesDelimitedByIndependentAuthority := False
  generallyProportionalResult := True

theorem section157_non_ward_system_needs_no_ward_delimitation_is_valid :
    section157_valid_non_ward_electoral_system.valid := by
  simp [MunicipalCouncilElectoralSystem.valid,
    section157_valid_non_ward_electoral_system]

def section157_electoral_system_without_national_law :=
  { section157_valid_ward_electoral_system with
    nationalLegislationPrescribesSystem := False }

theorem section157_electoral_system_without_national_law_is_invalid :
    ¬ section157_electoral_system_without_national_law.valid := by
  simp [MunicipalCouncilElectoralSystem.valid,
    section157_electoral_system_without_national_law,
    section157_valid_ward_electoral_system]

def section157_electoral_system_without_proportional_representation :=
  { section157_valid_ward_electoral_system with
    proportionalRepresentationFromMunicipalVotersRoll := False }

theorem section157_electoral_system_without_proportional_representation_is_invalid :
    ¬ section157_electoral_system_without_proportional_representation.valid := by
  simp [MunicipalCouncilElectoralSystem.valid,
    section157_electoral_system_without_proportional_representation,
    section157_valid_ward_electoral_system]

def section157_electoral_system_without_party_list_order :=
  { section157_valid_ward_electoral_system with
    partyListOrderOfPreference := False }

theorem section157_electoral_system_without_party_list_order_is_invalid :
    ¬ section157_electoral_system_without_party_list_order.valid := by
  simp [MunicipalCouncilElectoralSystem.valid,
    section157_electoral_system_without_party_list_order,
    section157_valid_ward_electoral_system]

def section157_electoral_system_without_general_proportionality :=
  { section157_valid_ward_electoral_system with
    generallyProportionalResult := False }

theorem section157_electoral_system_without_general_proportionality_is_invalid :
    ¬ section157_electoral_system_without_general_proportionality.valid := by
  simp [MunicipalCouncilElectoralSystem.valid,
    section157_electoral_system_without_general_proportionality,
    section157_valid_ward_electoral_system]

def section157_ward_system_without_independent_boundary_authority :=
  { section157_valid_ward_electoral_system with
    wardBoundariesDelimitedByIndependentAuthority := False }

theorem section157_ward_system_without_independent_boundary_authority_is_invalid :
    ¬ section157_ward_system_without_independent_boundary_authority.valid := by
  simp [MunicipalCouncilElectoralSystem.valid,
    section157_ward_system_without_independent_boundary_authority,
    section157_valid_ward_electoral_system]

/-- Elected-only and mixed Councils are both permitted composition routes;
appointment-specific conditions attach only when appointed members exist. -/
def section157_elected_only_council : MunicipalCouncilComposition where
  electedMembers := 10
  appointedMembers := 0
  appointmentAuthorisedByNationalLegislation := False
  appointedByOtherMunicipalCouncilsToRepresentThem := False
  fairRepresentationOfAppointingCouncilPartiesAndInterests := False

theorem section157_elected_only_council_is_valid :
    section157_elected_only_council.validWithElectoralSystem
      section157_valid_ward_electoral_system := by
  simp [MunicipalCouncilComposition.validWithElectoralSystem,
    MunicipalCouncilComposition.valid, section157_elected_only_council,
    MunicipalCouncilElectoralSystem.valid,
    section157_valid_ward_electoral_system]

def section157_mixed_elected_and_appointed_council : MunicipalCouncilComposition where
  electedMembers := 7
  appointedMembers := 3
  appointmentAuthorisedByNationalLegislation := True
  appointedByOtherMunicipalCouncilsToRepresentThem := True
  fairRepresentationOfAppointingCouncilPartiesAndInterests := True

theorem section157_mixed_elected_and_appointed_council_is_valid :
    section157_mixed_elected_and_appointed_council.validWithElectoralSystem
      section157_valid_ward_electoral_system := by
  simp [MunicipalCouncilComposition.validWithElectoralSystem,
    MunicipalCouncilComposition.valid, section157_mixed_elected_and_appointed_council,
    MunicipalCouncilElectoralSystem.valid,
    section157_valid_ward_electoral_system]

def section157_appointed_members_not_representing_other_councils :=
  { section157_appointed_members_only_example with
    appointedByOtherMunicipalCouncilsToRepresentThem := False }

theorem section157_appointed_members_not_representing_other_councils_is_invalid :
    ¬ section157_appointed_members_not_representing_other_councils.valid := by
  simp [MunicipalCouncilComposition.valid,
    section157_appointed_members_not_representing_other_councils,
    section157_appointed_members_only_example]

def section157_appointed_members_without_fair_representation :=
  { section157_appointed_members_only_example with
    fairRepresentationOfAppointingCouncilPartiesAndInterests := False }

theorem section157_appointed_members_without_fair_representation_is_invalid :
    ¬ section157_appointed_members_without_fair_representation.valid := by
  simp [MunicipalCouncilComposition.valid,
    section157_appointed_members_without_fair_representation,
    section157_appointed_members_only_example]

def section157_registered_voter : MunicipalVoterEligibility where
  registeredOnMunicipalSegment := True

theorem section157_registered_voter_is_eligible :
    section157_registered_voter.eligible := by
  simp [MunicipalVoterEligibility.eligible, section157_registered_voter]

def section157_voter_not_registered_on_municipal_segment : MunicipalVoterEligibility where
  registeredOnMunicipalSegment := False

theorem section157_voter_not_registered_is_ineligible :
    ¬ section157_voter_not_registered_on_municipal_segment.eligible := by
  simp [MunicipalVoterEligibility.eligible,
    section157_voter_not_registered_on_municipal_segment]

/-- Section 157(4) source structure: paragraph (a) remains operative;
paragraph (b) is retained only as a historical deletion marker after the
Twelfth Amendment and creates no current constitutional requirement. -/
inductive Section157SubsectionFourSourceEntry where
  | paragraphAActive
  | paragraphBDeletedByTwelfthAmendment
  deriving DecidableEq, Repr

def section157_subsection_four_source_entries :
    List Section157SubsectionFourSourceEntry :=
  [.paragraphAActive, .paragraphBDeletedByTwelfthAmendment]

def section157_subsection_four_current_entries :
    List Section157SubsectionFourSourceEntry :=
  [.paragraphAActive]

theorem section157_4_parent_has_only_one_current_operational_paragraph :
    section157_subsection_four_current_entries = [.paragraphAActive] := by
  rfl

theorem section157_4_2_is_deleted_historical_placeholder :
    .paragraphBDeletedByTwelfthAmendment ∈ section157_subsection_four_source_entries := by
  simp [section157_subsection_four_source_entries]

theorem section157_4_2_is_not_a_current_operational_requirement :
    .paragraphBDeletedByTwelfthAmendment ∉ section157_subsection_four_current_entries := by
  simp [section157_subsection_four_current_entries]

/-! ## Sections 158–160: direct clause-level proof anchors -/

/-- Section 158(1): eligibility begins with citizenship and qualification
to vote for the relevant Municipal Council. -/
theorem section158_membership_requires_citizen_qualified_to_vote
    (m : MunicipalCouncilMembership) (h : m.eligible) :
    m.citizenAndQualifiedToVoteForCouncil := h.1

/-- Section 158(1)(a): remunerated municipal employment is disqualifying
unless national legislation provides an exemption. -/
theorem section158_municipal_employment_requires_exemption
    (m : MunicipalCouncilMembership) (h : m.eligible)
    (hEmployed : m.employedByOrAppointedToMunicipalityForRemuneration) :
    m.exemptedFromMunicipalEmploymentDisqualificationByNationalLaw :=
  h.2.1.elim (fun hNotEmployed => False.elim (hNotEmployed hEmployed)) id

/-- Section 158(1)(b): service in another sphere is disqualifying only
where national legislation has disqualified the person. -/
theorem section158_other_sphere_disqualification_is_legislation_dependent
    (m : MunicipalCouncilMembership) (h : m.eligible)
    (hEmployee : m.stateEmployeeInAnotherSphereForRemuneration) :
    ¬ m.disqualifiedByNationalLawForOtherSphereEmployment :=
  h.2.2.1.elim (fun hNotEmployee => False.elim (hNotEmployee hEmployee)) id

/-- Section 158(1)(c): National Assembly voting disqualification and the
specified section 47(1) disqualifications remain categorical exclusions. -/
theorem section158_national_assembly_disqualifications_exclude
    (m : MunicipalCouncilMembership) (h : m.eligible) :
    ¬ m.disqualifiedFromNationalAssemblyVoting ∧
      ¬ m.disqualifiedUnderSection47_1_c_d_or_e :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

/-- Section 158(1)(d): legislative membership is incompatible with
Municipal Council membership except for the express local-government NCOP
representative exception. -/
theorem section158_legislative_membership_requires_exception
    (m : MunicipalCouncilMembership) (h : m.eligible) :
    ¬ m.memberOfNationalAssembly ∧
      (¬ m.ncopDelegate ∨ m.localGovernmentNCOPRepresentative) ∧
      ¬ m.provincialLegislatureMember :=
  ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1⟩

/-- Section 158(1)(e): membership of another Municipal Council is
incompatible except when representing that Council in a different category. -/
theorem section158_other_council_membership_requires_different_category
    (m : MunicipalCouncilMembership) (h : m.eligible) :
    ¬ m.memberOfAnotherMunicipalCouncil ∨
      m.representsCouncilInDifferentCategoryMunicipality :=
  h.2.2.2.2.2.2.2.2

/-- Section 158(2): the candidacy exception is confined to the four
specified incompatibility classes and cannot override subsection (1)(c). -/
theorem section158_candidate_exception_is_bounded
    (m : MunicipalCouncilMembership)
    (h : m.mayStandAsCandidate)
    (hNotEligible : ¬ m.eligible) :
    m.nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility ∧
      m.citizenAndQualifiedToVoteForCouncil ∧
      ¬ m.disqualifiedFromNationalAssemblyVoting ∧
      ¬ m.disqualifiedUnderSection47_1_c_d_or_e ∧
      ((m.employedByOrAppointedToMunicipalityForRemuneration ∧
          ¬ m.exemptedFromMunicipalEmploymentDisqualificationByNationalLaw) ∨
        (m.stateEmployeeInAnotherSphereForRemuneration ∧
          m.disqualifiedByNationalLawForOtherSphereEmployment) ∨
        (m.memberOfNationalAssembly ∨
          (m.ncopDelegate ∧ ¬ m.localGovernmentNCOPRepresentative) ∨
          m.provincialLegislatureMember) ∨
        (m.memberOfAnotherMunicipalCouncil ∧
          ¬ m.representsCouncilInDifferentCategoryMunicipality)) := by
  rcases h with hEligible | hException
  · exact False.elim (hNotEligible hEligible)
  · exact hException

/-- A baseline eligible municipal councillor satisfies the citizenship
and voting qualification and has none of the enumerated incompatibilities. -/
def section158_ordinary_eligible_member : MunicipalCouncilMembership where
  citizenAndQualifiedToVoteForCouncil := True
  employedByOrAppointedToMunicipalityForRemuneration := False
  exemptedFromMunicipalEmploymentDisqualificationByNationalLaw := False
  stateEmployeeInAnotherSphereForRemuneration := False
  disqualifiedByNationalLawForOtherSphereEmployment := False
  disqualifiedFromNationalAssemblyVoting := False
  disqualifiedUnderSection47_1_c_d_or_e := False
  memberOfNationalAssembly := False
  ncopDelegate := False
  provincialLegislatureMember := False
  localGovernmentNCOPRepresentative := False
  memberOfAnotherMunicipalCouncil := False
  representsCouncilInDifferentCategoryMunicipality := False
  nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility := False

theorem section158_ordinary_eligible_member_is_eligible :
    section158_ordinary_eligible_member.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_ordinary_eligible_member]

def section158_remunerated_municipal_employee_without_exemption :=
  { section158_ordinary_eligible_member with
    employedByOrAppointedToMunicipalityForRemuneration := True }

theorem section158_remunerated_municipal_employee_without_exemption_is_ineligible :
    ¬ section158_remunerated_municipal_employee_without_exemption.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_remunerated_municipal_employee_without_exemption,
    section158_ordinary_eligible_member]

def section158_other_sphere_employee_disqualified_by_national_law :=
  { section158_ordinary_eligible_member with
    stateEmployeeInAnotherSphereForRemuneration := True
    disqualifiedByNationalLawForOtherSphereEmployment := True }

theorem section158_other_sphere_employee_disqualified_by_national_law_is_ineligible :
    ¬ section158_other_sphere_employee_disqualified_by_national_law.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_other_sphere_employee_disqualified_by_national_law,
    section158_ordinary_eligible_member]

def section158_person_disqualified_from_national_assembly_voting :=
  { section158_ordinary_eligible_member with
    disqualifiedFromNationalAssemblyVoting := True }

theorem section158_national_assembly_voting_disqualification_is_ineligible :
    ¬ section158_person_disqualified_from_national_assembly_voting.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_person_disqualified_from_national_assembly_voting,
    section158_ordinary_eligible_member]

def section158_provincial_legislature_member :=
  { section158_ordinary_eligible_member with
    provincialLegislatureMember := True }

theorem section158_provincial_legislature_member_is_ineligible :
    ¬ section158_provincial_legislature_member.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_provincial_legislature_member,
    section158_ordinary_eligible_member]

def section158_other_municipal_council_member_same_category :=
  { section158_ordinary_eligible_member with
    memberOfAnotherMunicipalCouncil := True
    representsCouncilInDifferentCategoryMunicipality := False }

theorem section158_other_municipal_council_member_same_category_is_ineligible :
    ¬ section158_other_municipal_council_member_same_category.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_other_municipal_council_member_same_category,
    section158_ordinary_eligible_member]

def section158_other_municipal_council_representative_different_category :=
  { section158_ordinary_eligible_member with
    memberOfAnotherMunicipalCouncil := True
    representsCouncilInDifferentCategoryMunicipality := True }

theorem section158_other_municipal_council_representative_different_category_is_eligible :
    section158_other_municipal_council_representative_different_category.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_other_municipal_council_representative_different_category,
    section158_ordinary_eligible_member]

def section158_other_sphere_employee_not_disqualified_by_national_law :=
  { section158_ordinary_eligible_member with
    stateEmployeeInAnotherSphereForRemuneration := True
    disqualifiedByNationalLawForOtherSphereEmployment := False }

theorem section158_other_sphere_employee_not_disqualified_by_national_law_is_eligible :
    section158_other_sphere_employee_not_disqualified_by_national_law.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_other_sphere_employee_not_disqualified_by_national_law,
    section158_ordinary_eligible_member]

def section158_municipal_employee_exempted_by_national_law :=
  { section158_ordinary_eligible_member with
    employedByOrAppointedToMunicipalityForRemuneration := True
    exemptedFromMunicipalEmploymentDisqualificationByNationalLaw := True }

theorem section158_municipal_employee_exempted_by_national_law_is_eligible :
    section158_municipal_employee_exempted_by_national_law.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_municipal_employee_exempted_by_national_law,
    section158_ordinary_eligible_member]

/-- Section 158(2) can permit candidacy despite the specified municipal
employment incompatibility, but does not convert the candidate into an
eligible Council member. -/
def section158_candidate_permitted_despite_municipal_employment :=
  { section158_remunerated_municipal_employee_without_exemption with
    nationalLawPermitsCandidacyDespiteSpecifiedIncompatibility := True }

theorem section158_candidate_exception_permits_specified_incompatibility :
    section158_candidate_permitted_despite_municipal_employment.mayStandAsCandidate := by
  simp [MunicipalCouncilMembership.eligible,
    MunicipalCouncilMembership.mayStandAsCandidate,
    section158_candidate_permitted_despite_municipal_employment,
    section158_remunerated_municipal_employee_without_exemption,
    section158_ordinary_eligible_member]

theorem section158_candidate_exception_does_not_make_member_eligible :
    ¬ section158_candidate_permitted_despite_municipal_employment.eligible := by
  simp [MunicipalCouncilMembership.eligible,
    section158_candidate_permitted_despite_municipal_employment,
    section158_remunerated_municipal_employee_without_exemption,
    section158_ordinary_eligible_member]

/-- Section 158(3): an existing vacancy must be filled under national
legislation. -/
def section158_vacancy_filled_under_national_law : MunicipalCouncilVacancy where
  vacancyExists := True
  nationalLegislationProvidesFillingProcedure := True
  vacancyFilledUnderThatLegislation := True

theorem section158_vacancy_filled_under_national_law_is_valid :
    section158_vacancy_filled_under_national_law.valid := by
  simp [MunicipalCouncilVacancy.valid,
    section158_vacancy_filled_under_national_law]

def section158_vacancy_without_national_procedure : MunicipalCouncilVacancy where
  vacancyExists := True
  nationalLegislationProvidesFillingProcedure := False
  vacancyFilledUnderThatLegislation := False

theorem section158_vacancy_without_national_procedure_is_invalid :
    ¬ section158_vacancy_without_national_procedure.valid := by
  simp [MunicipalCouncilVacancy.valid,
    section158_vacancy_without_national_procedure]

def section158_no_vacancy_needs_no_filling_process : MunicipalCouncilVacancy where
  vacancyExists := False
  nationalLegislationProvidesFillingProcedure := False
  vacancyFilledUnderThatLegislation := False

theorem section158_no_vacancy_needs_no_filling_process_is_valid :
    section158_no_vacancy_needs_no_filling_process.valid := by
  simp [MunicipalCouncilVacancy.valid,
    section158_no_vacancy_needs_no_filling_process]

/-! ## Historical Eighth Amendment municipal floor-crossing regime

The Eighth Amendment's Schedule 6A was a temporary constitutional regime,
not part of current section 157. It was later renumbered Schedule 6B by the
Tenth Amendment and repealed by the Fifteenth Amendment. These predicates
preserve its historical conditions without treating floor crossing as a
present constitutional entitlement. -/

/-- Schedule 6A item 1: outside the express retention exceptions, a
party-list councillor lost membership on leaving the nominating party; a ward
councillor lost membership on leaving the nominating party, or an independent
ward councillor lost membership on joining a party. -/
structure EighthAmendmentCouncilMembershipLoss where
  partyListCouncillorLeavesNominatingParty : Prop
  wardPartyNomineeLeavesNominatingParty : Prop
  independentWardCouncillorJoinsParty : Prop
  schedule6ARetentionExceptionApplies : Prop
  councilMembershipLost : Prop

def EighthAmendmentCouncilMembershipLoss.valid
    (m : EighthAmendmentCouncilMembershipLoss) : Prop :=
  ((m.partyListCouncillorLeavesNominatingParty ∨
    m.wardPartyNomineeLeavesNominatingParty ∨
    m.independentWardCouncillorJoinsParty) ∧
    ¬ m.schedule6ARetentionExceptionApplies) →
      m.councilMembershipLost

/-- Schedule 6A item 9 permitted amendment of the schedule only by an Act
of Parliament passed under section 76(1). -/
structure EighthAmendmentScheduleAmendmentRoute where
  amendedByActOfParliament : Prop
  section76_1ProcedureFollowed : Prop

def EighthAmendmentScheduleAmendmentRoute.valid
    (r : EighthAmendmentScheduleAmendmentRoute) : Prop :=
  r.amendedByActOfParliament → r.section76_1ProcedureFollowed

/-- Schedule 6A item 2: a councillor's party change retained Council
membership only during a permitted window and, for the ordinary route,
when the participating councillors reached at least ten per cent of the
original party's seats in that Council. -/
structure EighthAmendmentCouncilPartyChange where
  originalPartyRepresentedInCouncil : Prop
  originalPartyRepresentationRequired : Prop
  councillorRepresentsWard : Prop
  originalPartyNominatedCouncillor : Prop
  councillorCeasesOriginalParty : Prop
  councillorJoinsNewParty : Prop
  originalPartySeats : Nat
  participatingCouncillors : Nat
  participatingCouncillorsCeasedOriginalPartyDuringWindow : Prop
  tenPercentThresholdApplies : Prop
  permittedWindow : Prop
  requiredWrittenElectoralCommissionNotice : Prop
  partyAcceptanceConfirmedInWriting : Prop
  seatOrWardReallocationRecorded : Prop

def EighthAmendmentCouncilPartyChange.valid
    (c : EighthAmendmentCouncilPartyChange) : Prop :=
  (c.originalPartyRepresentationRequired → c.originalPartyRepresentedInCouncil) ∧
  (c.councillorJoinsNewParty ∨
    (c.councillorRepresentsWard ∧ c.originalPartyNominatedCouncillor ∧
      c.councillorCeasesOriginalParty)) ∧
  c.permittedWindow ∧
  (c.tenPercentThresholdApplies →
    c.originalPartySeats > 0 ∧
    c.participatingCouncillors * 10 ≥ c.originalPartySeats ∧
    c.participatingCouncillorsCeasedOriginalPartyDuringWindow) ∧
  c.requiredWrittenElectoralCommissionNotice ∧
  (c.councillorJoinsNewParty → c.partyAcceptanceConfirmedInWriting) ∧
  c.seatOrWardReallocationRecorded

/-- Schedule 6A item 3: a represented party could merge, subdivide, or
subdivide and merge during a permitted window. A departing subdivision
needed at least ten per cent of the original party's Council seats. -/
structure EighthAmendmentCouncilPartyReorganisation where
  originalPartyRepresentedInCouncil : Prop
  originalPartySeats : Nat
  departingSubdivisionCouncillors : Nat
  departingSubdivisionCouncillorsLeftOriginalPartyDuringWindow : Prop
  subdivisionOccurs : Prop
  permittedWindow : Prop
  mergerOrSubdivisionNotifiedInWritingToElectoralCommission : Prop
  councillorsIdentifiedAndPartyAcceptanceConfirmed : Prop
  councilMembershipRetained : Prop
  seatsReallocatedToResultingParty : Prop

def EighthAmendmentCouncilPartyReorganisation.valid
    (r : EighthAmendmentCouncilPartyReorganisation) : Prop :=
  r.originalPartyRepresentedInCouncil ∧
  r.permittedWindow ∧
  (r.subdivisionOccurs →
    r.originalPartySeats > 0 ∧
    r.departingSubdivisionCouncillors * 10 ≥ r.originalPartySeats ∧
    r.departingSubdivisionCouncillorsLeftOriginalPartyDuringWindow) ∧
  r.mergerOrSubdivisionNotifiedInWritingToElectoralCommission ∧
  r.councillorsIdentifiedAndPartyAcceptanceConfirmed ∧
  r.councilMembershipRetained ∧ r.seatsReallocatedToResultingParty

/-- Schedule 6A item 4: the ordinary floor-crossing windows were the first
15 days of September in the second and fourth 365-day years after a local
election. They did not apply during the year ending 31 December 2002. -/
structure EighthAmendmentCouncilWindow where
  yearAfterElection : Nat
  dayOfSeptember : Nat
  yearEnding2002 : Prop
  councillorOrPartyActsOnlyOnce : Prop
  partyCannotSuspendOrTerminateWithoutCouncillorConsent : Prop

def EighthAmendmentCouncilWindow.valid
    (w : EighthAmendmentCouncilWindow) : Prop :=
  (w.yearAfterElection = 2 ∨ w.yearAfterElection = 4) ∧
  1 ≤ w.dayOfSeptember ∧ w.dayOfSeptember ≤ 15 ∧
  ¬ w.yearEnding2002 ∧
  w.councillorOrPartyActsOnlyOnce ∧
  w.partyCannotSuspendOrTerminateWithoutCouncillorConsent

/-- Schedule 6A item 7, as inserted by the Eighth Amendment: the
first fifteen days after commencement formed a distinct transitional route
for the specified councillor changes and party reorganisations. The model
records only the enacted schedule text; it does not import later judicial
orders or calendar dates. -/
structure EighthAmendmentInitialTransitionText where
  first15DaysImmediatelyAfterScheduleCommencement : Prop
  partyListCouncillorMayJoinNewParty : Prop
  wardPartyNomineeMayChangeOrLeaveParty : Prop
  independentWardCouncillorMayJoinParty : Prop
  representedPartyMayMergeOrSubdivide : Prop
  affectedCouncillorsRemainCouncilMembers : Prop
  seatsOrWardsAllocatedToResultingPartyOrCouncillor : Prop
  item4Subitem2ProcedureApplies : Prop
  item5CompositionContinuityApplies : Prop
  item6ReconstitutionApplies : Prop

def EighthAmendmentInitialTransitionText.valid
    (t : EighthAmendmentInitialTransitionText) : Prop :=
  t.first15DaysImmediatelyAfterScheduleCommencement →
    t.partyListCouncillorMayJoinNewParty ∧
    t.wardPartyNomineeMayChangeOrLeaveParty ∧
    t.independentWardCouncillorMayJoinParty ∧
    t.representedPartyMayMergeOrSubdivide ∧
    t.affectedCouncillorsRemainCouncilMembers ∧
    t.seatsOrWardsAllocatedToResultingPartyOrCouncillor ∧
    t.item4Subitem2ProcedureApplies ∧
    t.item5CompositionContinuityApplies ∧
    t.item6ReconstitutionApplies

theorem eighth_amendment_initial_transition_preserves_item7_text
    (t : EighthAmendmentInitialTransitionText) (h : t.valid)
    (hWindow : t.first15DaysImmediatelyAfterScheduleCommencement) :
    t.partyListCouncillorMayJoinNewParty ∧
    t.wardPartyNomineeMayChangeOrLeaveParty ∧
    t.independentWardCouncillorMayJoinParty ∧
    t.representedPartyMayMergeOrSubdivide ∧
    t.affectedCouncillorsRemainCouncilMembers ∧
    t.seatsOrWardsAllocatedToResultingPartyOrCouncillor ∧
    t.item4Subitem2ProcedureApplies ∧
    t.item5CompositionContinuityApplies ∧
    t.item6ReconstitutionApplies :=
  h hWindow

/-- Schedule 6A items 5 and 6: Council composition produced by a
permitted reconstitution continued until the next general election, a later
permitted reconstitution or a by-election. Appointing Councils and Council
structures then had statutory 15-day and 30-day reconstitution deadlines. -/
structure EighthAmendmentCouncilPostWindowTransition where
  councilCompositionMaintainedUntilSpecifiedEndpoint : Prop
  appointingCouncilRepeatsAppointmentProcedureWithin15Days : Prop
  categoryAAndBStructuresReconstitutedWithin30Days : Prop
  categoryCStructuresReconstitutedAfterAppointmentsWithin30Days : Prop

def EighthAmendmentCouncilPostWindowTransition.valid
    (t : EighthAmendmentCouncilPostWindowTransition) : Prop :=
  t.councilCompositionMaintainedUntilSpecifiedEndpoint ∧
  t.appointingCouncilRepeatsAppointmentProcedureWithin15Days ∧
  t.categoryAAndBStructuresReconstitutedWithin30Days ∧
  t.categoryCStructuresReconstitutedAfterAppointmentsWithin30Days

/-- Schedule 6A item 8 made Council vacancies subject to national
legislation. This historical rule is distinct from the later addition of
section 158(3) by the Fifteenth Amendment. -/
structure EighthAmendmentHistoricalVacancyRule where
  vacancyFilledUnderNationalLegislation : Prop

def EighthAmendmentHistoricalVacancyRule.valid
    (v : EighthAmendmentHistoricalVacancyRule) : Prop :=
  v.vacancyFilledUnderNationalLegislation

/-- The Eighth Amendment schedule's lineage: Schedule 6A (2002), Schedule
6B after the Tenth Amendment (2003), and repeal by the Fifteenth Amendment
(2008). It is not current constitutional law. -/
structure EighthAmendmentScheduleLineage where
  insertedAsSchedule6AIn2002 : Prop
  renumberedSchedule6BByTenthAmendment2003 : Prop
  repealedByFifteenthAmendment2008 : Prop
  notCurrentLaw : Prop

def EighthAmendmentScheduleLineage.valid
    (s : EighthAmendmentScheduleLineage) : Prop :=
  s.insertedAsSchedule6AIn2002 ∧
  s.renumberedSchedule6BByTenthAmendment2003 ∧
  s.repealedByFifteenthAmendment2008 ∧ s.notCurrentLaw

theorem eighth_amendment_party_change_requires_ten_percent
    (c : EighthAmendmentCouncilPartyChange)
    (h : c.valid) :
    c.tenPercentThresholdApplies →
    c.participatingCouncillors * 10 ≥ c.originalPartySeats := by
  rcases h with ⟨_, _, _, hThreshold, _, _, _⟩
  intro hApplies
  exact (hThreshold hApplies).2.1

theorem eighth_amendment_party_reorganisation_requires_ten_percent
    (r : EighthAmendmentCouncilPartyReorganisation)
    (h : r.valid) :
    r.subdivisionOccurs →
    r.departingSubdivisionCouncillors * 10 ≥ r.originalPartySeats := by
  rcases h with ⟨_, _, hThreshold, _, _, _, _⟩
  intro hSubdivision
  exact (hThreshold hSubdivision).2.1

theorem eighth_amendment_initial_window_follows_constitutional_court_order
    (t : EighthAmendmentCourtOrderedTransition)
    (h : t.valid) :
    t.initialWindowDeemedToCommence8October2002 := by
  rcases h with ⟨_, _, _, _, hInitial, _, _⟩
  exact hInitial

theorem eighth_amendment_schedule_is_historical_not_current
    (s : EighthAmendmentScheduleLineage)
    (h : s.valid) :
    s.repealedByFifteenthAmendment2008 ∧ s.notCurrentLaw :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- Section 158(3): when a Municipal Council vacancy exists, its
filling must be provided for and effected under national legislation. -/
theorem section158_vacancy_filled_under_national_legislation
    (v : MunicipalCouncilVacancy) (h : v.valid)
    (hVacancy : v.vacancyExists) :
    v.nationalLegislationProvidesFillingProcedure ∧
      v.vacancyFilledUnderThatLegislation :=
  h hVacancy

/-- Section 159(1): the Council term is capped at five years. -/
theorem section159_council_term_cannot_exceed_five_years
    (e : MunicipalCouncilElectionCycle) (h : e.valid) :
    e.termYears ≤ 5 := h.1

/-- Section 159(2): dissolution or expiry triggers an election within
90 days. -/
theorem section159_election_due_within_ninety_days
    (e : MunicipalCouncilElectionCycle) (h : e.valid)
    (hDissolvedOrExpired : e.dissolutionOrTermExpiry) :
    e.electionWithinDays ≤ 90 :=
  h.2.1 hDissolvedOrExpired

/-- Section 159(3): caretaker continuity applies unless dissolution
followed a section 139 intervention. -/
theorem section159_continuity_excludes_section139_dissolution
    (e : MunicipalCouncilElectionCycle) (h : e.valid)
    (hEnd : e.dissolutionOrTermExpiry)
    (hNotIntervention : ¬ e.dissolvedFollowingSection139Intervention)
    (hNoSuccessor : ¬ e.successorCouncilDeclaredElected) :
    e.councilContinuesUntilNewCouncilDeclared :=
  h.2.2 ⟨hEnd, hNotIntervention, hNoSuccessor⟩

/-! ## Direct proof anchors for Sections 161–164 -/

/-- A positive Section 160(1) governance witness exercises each
mandatory duty and each optional power only within its stated condition. -/
def section160_compliant_governance : MunicipalCouncilGovernance where
  councilMakesDecisionsOnMunicipalPowersAndFunctions := True
  councilElectsChairperson := True
  nationalLegislationPermitsCommittees := True
  committeesElected := True
  personnelEmployed := True
  personnelNecessaryForEffectivePerformance := True

theorem section160_compliant_governance_is_valid :
    section160_compliant_governance.valid := by
  simp [MunicipalCouncilGovernance.valid,
    MunicipalCouncilGovernance.mayElectCommittees,
    MunicipalCouncilGovernance.mayEmployNecessaryPersonnel,
    section160_compliant_governance]

def section160_council_omits_decision_duty :=
  { section160_compliant_governance with
    councilMakesDecisionsOnMunicipalPowersAndFunctions := False }

theorem section160_council_omits_decision_duty_is_invalid :
    ¬ section160_council_omits_decision_duty.valid := by
  simp [MunicipalCouncilGovernance.valid,
    MunicipalCouncilGovernance.mayElectCommittees,
    MunicipalCouncilGovernance.mayEmployNecessaryPersonnel,
    section160_council_omits_decision_duty,
    section160_compliant_governance]

def section160_council_omits_chairperson_election :=
  { section160_compliant_governance with councilElectsChairperson := False }

theorem section160_council_omits_chairperson_election_is_invalid :
    ¬ section160_council_omits_chairperson_election.valid := by
  simp [MunicipalCouncilGovernance.valid,
    MunicipalCouncilGovernance.mayElectCommittees,
    MunicipalCouncilGovernance.mayEmployNecessaryPersonnel,
    section160_council_omits_chairperson_election,
    section160_compliant_governance]

def section160_committees_elected_without_national_authorisation :=
  { section160_compliant_governance with
    nationalLegislationPermitsCommittees := False }

theorem section160_committees_elected_without_national_authorisation_is_invalid :
    ¬ section160_committees_elected_without_national_authorisation.valid := by
  simp [MunicipalCouncilGovernance.valid,
    MunicipalCouncilGovernance.mayElectCommittees,
    MunicipalCouncilGovernance.mayEmployNecessaryPersonnel,
    section160_committees_elected_without_national_authorisation,
    section160_compliant_governance]

def section160_personnel_employed_without_necessity :=
  { section160_compliant_governance with
    personnelNecessaryForEffectivePerformance := False }

theorem section160_personnel_employed_without_necessity_is_invalid :
    ¬ section160_personnel_employed_without_necessity.valid := by
  simp [MunicipalCouncilGovernance.valid,
    MunicipalCouncilGovernance.mayElectCommittees,
    MunicipalCouncilGovernance.mayEmployNecessaryPersonnel,
    section160_personnel_employed_without_necessity,
    section160_compliant_governance]

/-- A fully compliant by-law vote meets quorum, the majority of all
members, reasonable notice to every member and public-comment publication. -/
def section160_valid_bylaw_vote : MunicipalCouncilVote where
  membersPresent := 8
  totalMembers := 10
  votesFor := 6
  votesAgainst := 2
  concernsNonDelegableFunction := True
  passingBylaw := True
  allMembersGivenReasonableBylawNotice := True
  proposedBylawPublishedForPublicComment := True

theorem section160_valid_bylaw_vote_is_valid :
    section160_valid_bylaw_vote.validBylawDecision := by
  simp [MunicipalCouncilVote.validBylawDecision,
    MunicipalCouncilVote.validDecision,
    MunicipalCouncilVote.quorumSatisfied,
    MunicipalCouncilVote.ballotWithinAttendance,
    MunicipalCouncilVote.passed,
    MunicipalCouncilVote.bylawProcedureSatisfied,
    section160_valid_bylaw_vote]

def section160_bylaw_vote_without_notice :=
  { section160_valid_bylaw_vote with
    allMembersGivenReasonableBylawNotice := False }

theorem section160_bylaw_vote_without_notice_is_invalid :
    ¬ section160_bylaw_vote_without_notice.validBylawDecision := by
  simp [MunicipalCouncilVote.validBylawDecision,
    MunicipalCouncilVote.validDecision,
    MunicipalCouncilVote.quorumSatisfied,
    MunicipalCouncilVote.ballotWithinAttendance,
    MunicipalCouncilVote.passed,
    MunicipalCouncilVote.bylawProcedureSatisfied,
    section160_bylaw_vote_without_notice,
    section160_valid_bylaw_vote]

def section160_bylaw_vote_without_publication :=
  { section160_valid_bylaw_vote with
    proposedBylawPublishedForPublicComment := False }

theorem section160_bylaw_vote_without_publication_is_invalid :
    ¬ section160_bylaw_vote_without_publication.validBylawDecision := by
  simp [MunicipalCouncilVote.validBylawDecision,
    MunicipalCouncilVote.validDecision,
    MunicipalCouncilVote.quorumSatisfied,
    MunicipalCouncilVote.ballotWithinAttendance,
    MunicipalCouncilVote.passed,
    MunicipalCouncilVote.bylawProcedureSatisfied,
    section160_bylaw_vote_without_publication,
    section160_valid_bylaw_vote]

/-- Criteria and by-law subject catalogues are exhaustive: their finite
inductive types contain exactly the constitutional subject groups. -/
theorem section160_every_criteria_subject_is_listed
    (s : MunicipalCouncilCriteriaSubject) :
    s ∈ section160_5_criteriaSubjects := by
  cases s <;> simp [section160_5_criteriaSubjects]

theorem section160_every_bylaw_subject_is_listed
    (s : MunicipalCouncilBylawSubject) :
    s ∈ section160_6_bylawSubjects := by
  cases s <;> simp [section160_6_bylawSubjects]

/-- Open Council business is valid; a closed Council/committee sitting
requires a reasonableness predicate tied to the nature of its business. -/
def section160_open_council_business : MunicipalCouncilOpenProceedings where
  businessConductedOpenly := True
  sittingClosed := False
  committeeSittingClosed := False
  anyClosureReasonableInLightOfNatureOfBusiness := False

theorem section160_open_council_business_is_compliant :
    section160_open_council_business.compliant := by
  simp [MunicipalCouncilOpenProceedings.compliant,
    section160_open_council_business]

def section160_reasonably_closed_committee_sitting :=
  { section160_open_council_business with
    committeeSittingClosed := True
    anyClosureReasonableInLightOfNatureOfBusiness := True }

theorem section160_reasonably_closed_committee_sitting_is_compliant :
    section160_reasonably_closed_committee_sitting.compliant := by
  simp [MunicipalCouncilOpenProceedings.compliant,
    section160_reasonably_closed_committee_sitting,
    section160_open_council_business]

def section160_unreasonably_closed_council_sitting :=
  { section160_open_council_business with
    sittingClosed := True
    anyClosureReasonableInLightOfNatureOfBusiness := False }

theorem section160_unreasonably_closed_council_sitting_is_invalid :
    ¬ section160_unreasonably_closed_council_sitting.compliant := by
  simp [MunicipalCouncilOpenProceedings.compliant,
    section160_unreasonably_closed_council_sitting,
    section160_open_council_business]

def section160_business_not_conducted_openly :=
  { section160_open_council_business with businessConductedOpenly := False }

theorem section160_business_not_conducted_openly_is_invalid :
    ¬ section160_business_not_conducted_openly.compliant := by
  simp [MunicipalCouncilOpenProceedings.compliant,
    section160_business_not_conducted_openly,
    section160_open_council_business]

/-- Member participation must include Council and committee proceedings,
fair representation of parties/interests and democratic consistency. -/
def section160_compliant_participation : MunicipalCouncilParticipation where
  membersEntitledToParticipateInCouncilProceedings := True
  membersEntitledToParticipateInCommitteeProceedings := True
  partiesAndInterestsFairlyRepresented := True
  participationConsistentWithDemocracy := True

theorem section160_compliant_participation_is_valid :
    section160_compliant_participation.compliant := by
  simp [MunicipalCouncilParticipation.compliant,
    section160_compliant_participation]

def section160_participation_without_council_entitlement :=
  { section160_compliant_participation with
    membersEntitledToParticipateInCouncilProceedings := False }

theorem section160_participation_without_council_entitlement_is_invalid :
    ¬ section160_participation_without_council_entitlement.compliant := by
  simp [MunicipalCouncilParticipation.compliant,
    section160_participation_without_council_entitlement,
    section160_compliant_participation]

def section160_participation_without_committee_entitlement :=
  { section160_compliant_participation with
    membersEntitledToParticipateInCommitteeProceedings := False }

theorem section160_participation_without_committee_entitlement_is_invalid :
    ¬ section160_participation_without_committee_entitlement.compliant := by
  simp [MunicipalCouncilParticipation.compliant,
    section160_participation_without_committee_entitlement,
    section160_compliant_participation]

def section160_participation_without_fair_representation :=
  { section160_compliant_participation with
    partiesAndInterestsFairlyRepresented := False }

theorem section160_participation_without_fair_representation_is_invalid :
    ¬ section160_participation_without_fair_representation.compliant := by
  simp [MunicipalCouncilParticipation.compliant,
    section160_participation_without_fair_representation,
    section160_compliant_participation]

def section160_participation_inconsistent_with_democracy :=
  { section160_compliant_participation with
    participationConsistentWithDemocracy := False }

theorem section160_participation_inconsistent_with_democracy_is_invalid :
    ¬ section160_participation_inconsistent_with_democracy.compliant := by
  simp [MunicipalCouncilParticipation.compliant,
    section160_participation_inconsistent_with_democracy,
    section160_compliant_participation]

/-- Section 161: provincial privileges and immunities are authorised only
within the framework of national legislation; the provision is permissive. -/
theorem section161_privileges_are_conditionally_authorised
    (p : MunicipalCouncilPrivilegeFramework)
    (h : p.authorised)
    (hProvided : p.privilegesOrImmunitiesProvided) :
    p.nationalLegislationFrameworkExists ∧
      p.provincialLegislationWithinNationalFramework :=
  h hProvided

/-- Section 162(1): enforcement presupposes publication in the relevant
provincial official gazette. -/
theorem section162_enforcement_requires_gazette_publication
    (p : MunicipalBylawPublication)
    (h : p.publicationRuleSatisfied)
    (hEnforcement : p.enforcementOccurs) :
    p.publishedInRelevantProvincialGazette :=
  h hEnforcement

/-- Section 162(2): the provincial official gazette must publish a by-law
when the municipality requests publication. -/
theorem section162_gazette_must_publish_on_municipal_request
    (p : MunicipalBylawPublication)
    (h : p.publicationRequestHonoured)
    (hRequested : p.municipalityRequestsPublication) :
    p.provincialOfficialGazettePublishesUponRequest :=
  h hRequested

/-- Section 162(3): municipal by-laws must be publicly accessible. -/
theorem section162_by_laws_must_be_publicly_accessible
    (p : MunicipalBylawPublication)
    (h : p.accessibilityDutySatisfied) :
    p.publiclyAccessible := h

/-- Section 163(1): the section 76 Act must recognise national and
provincial organisations representing municipalities. -/
theorem section163_requires_recognition_of_municipal_organisations
    (o : OrganisedLocalGovernment) (h : o.valid) :
    o.nationalAndProvincialMunicipalOrganisationsRecognised :=
  h.2.2.1

/-- Section 163(1)(b): the national Act must establish all three listed
local-government participation procedures. -/
theorem section163_requires_consultation_ncop_and_section221_procedures
    (o : OrganisedLocalGovernment) (h : o.valid) :
    o.consultationProcedureDetermined ∧
      o.ncopRepresentativeDesignationProcedureDetermined ∧
      o.section221ProcessParticipationProcedureDetermined :=
  ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

/-- Section 163(1)(b)(i): organised local government must have a
procedure for consultation with national or provincial government. -/
theorem section163_requires_intergovernmental_consultation_procedure
    (o : OrganisedLocalGovernment) (h : o.valid) :
    o.consultationProcedureDetermined := h.2.2.2.1

/-- Section 163(1)(b)(ii): organised local government must have a
procedure for designating NCOP representatives. -/
theorem section163_requires_ncop_representative_procedure
    (o : OrganisedLocalGovernment) (h : o.valid) :
    o.ncopRepresentativeDesignationProcedureDetermined :=
  h.2.2.2.2.1

/-- Section 163(1)(b)(iii): organised local government must have a
procedure for participation in the section 221(1)(c) process. -/
theorem section163_requires_section221_process_procedure
    (o : OrganisedLocalGovernment) (h : o.valid) :
    o.section221ProcessParticipationProcedureDetermined :=
  h.2.2.2.2.2

/-- Section 164: residual matters must be outside the Constitution and
prescribed through one of the two constitutionally permitted legislative
routes. -/
theorem section164_residual_matter_requires_permitted_legislative_route
    (r : ResidualLocalGovernmentLegislation)
    (h : r.authorisedPrescription) :
    r.matterNotDealtWithInConstitution ∧
      (r.prescribedByNationalLegislation ∨
        (r.prescribedByProvincialLegislation ∧
          r.provincialLegislationWithinNationalFramework)) :=
  h


end SouthAfricaConstitution.LocalGovernment


/-! ## Fifteenth Amendment: municipal composition, vacancies and floor-crossing

The Act removes the remaining Schedule 6A qualification from section 157(1),
adds section 158(3), and repeals the municipal Schedule 6B. The amendment's
section 157 text itself says "Schedule 6A", although the municipal schedule
had been renumbered Schedule 6B by the Tenth Amendment. The source wording
is preserved here; the separate schedule lineage remains explicit.
-/

/-- Sections 157(1) and 158(3), and the related municipal schedule repeal. -/
structure FifteenthAmendmentMunicipalCouncilRules where
  section157FormerSchedule6AQualificationRemoved : Prop
  municipalCouncilVacanciesFilledUnderNationalLegislation : Prop
  municipalSchedule6BRepealed : Prop
  commencementOn17April2009 : Prop

def FifteenthAmendmentMunicipalCouncilRules.valid
    (r : FifteenthAmendmentMunicipalCouncilRules) : Prop :=
  r.section157FormerSchedule6AQualificationRemoved ∧
  r.municipalCouncilVacanciesFilledUnderNationalLegislation ∧
  r.municipalSchedule6BRepealed ∧
  r.commencementOn17April2009

theorem fifteenth_amendment_removes_section157_schedule_qualification
    (r : FifteenthAmendmentMunicipalCouncilRules) (h : r.valid) :
    r.section157FormerSchedule6AQualificationRemoved := h.1

theorem fifteenth_amendment_requires_national_legislation_for_municipal_vacancies
    (r : FifteenthAmendmentMunicipalCouncilRules) (h : r.valid) :
    r.municipalCouncilVacanciesFilledUnderNationalLegislation := h.2.1

theorem fifteenth_amendment_repeals_municipal_schedule6b
    (r : FifteenthAmendmentMunicipalCouncilRules) (h : r.valid) :
    r.municipalSchedule6BRepealed := h.2.2.1


/-! ## Section 139(2)–(3): intervention oversight and dissolution control

This model separates the subsection (1)(b) assumption-of-responsibility route
from the subsection (1)(c) dissolution route. The time limits are measured from
the event identified by the constitutional text; notice to the provincial
legislature is not incorrectly treated as a separate approval requirement.
-/

namespace SouthAfricaConstitution.LocalGovernment

/-- Section 139(2): the subsection (1)(b) intervention notice must be
written and delivered to all three constitutionally identified recipients
within 14 days after the intervention began. -/
structure Section139AssumptionNotice where
  interventionUnderSubsection1b : Prop
  writtenNotice : Prop
  noticeDayAfterInterventionBegan : Nat
  notifiedCabinetMemberResponsibleForLocalGovernment : Prop
  notifiedRelevantProvincialLegislature : Prop
  notifiedNationalCouncilOfProvinces : Prop

def Section139AssumptionNotice.compliant
    (n : Section139AssumptionNotice) : Prop :=
  n.interventionUnderSubsection1b →
    n.writtenNotice ∧
    n.noticeDayAfterInterventionBegan ≤ 14 ∧
    n.notifiedCabinetMemberResponsibleForLocalGovernment ∧
    n.notifiedRelevantProvincialLegislature ∧
    n.notifiedNationalCouncilOfProvinces

theorem section139_2_notice_requires_all_three_recipients
    (n : Section139AssumptionNotice)
    (h : n.compliant)
    (hIntervention : n.interventionUnderSubsection1b) :
    n.notifiedCabinetMemberResponsibleForLocalGovernment ∧
    n.notifiedRelevantProvincialLegislature ∧
    n.notifiedNationalCouncilOfProvinces := by
  rcases h hIntervention with ⟨_, _, hCabinet, hLegislature, hCouncil⟩
  exact ⟨hCabinet, hLegislature, hCouncil⟩

theorem section139_2_notice_deadline_is_fourteen_days
    (n : Section139AssumptionNotice)
    (h : n.compliant)
    (hIntervention : n.interventionUnderSubsection1b) :
    n.noticeDayAfterInterventionBegan ≤ 14 := by
  exact (h hIntervention).2.1

/-- Section 139(2)(b): disapproval by the responsible Cabinet member within
28 days, or failure to approve by the end of that period, terminates the
subsection (1)(b) intervention. The NCOP has a separate 180-day approval
window. -/
structure Section139AssumptionContinuation where
  interventionUnderSubsection1b : Prop
  daysSinceInterventionBegan : Nat
  cabinetMemberDisapprovedWithin28Days : Prop
  cabinetMemberApprovedWithin28Days : Prop
  ncopDisapprovedWithin180Days : Prop
  ncopApprovedWithin180Days : Prop
  interventionHasEnded : Prop
  ncopReviewsInterventionRegularlyWhileContinuing : Prop
  ncopMakesRecommendation : Prop

def Section139AssumptionContinuation.compliant
    (c : Section139AssumptionContinuation) : Prop :=
  c.interventionUnderSubsection1b →
    ((c.cabinetMemberDisapprovedWithin28Days →
        c.interventionHasEnded) ∧
      (c.daysSinceInterventionBegan ≥ 28 ∧
        ¬ c.cabinetMemberApprovedWithin28Days →
          c.interventionHasEnded) ∧
      (c.ncopDisapprovedWithin180Days →
        c.interventionHasEnded) ∧
      (c.daysSinceInterventionBegan ≥ 180 ∧
        ¬ c.ncopApprovedWithin180Days →
          c.interventionHasEnded) ∧
      (¬ c.interventionHasEnded →
        c.ncopReviewsInterventionRegularlyWhileContinuing))

theorem section139_2_cabinet_disapproval_terminates_intervention
    (c : Section139AssumptionContinuation)
    (h : c.compliant)
    (hIntervention : c.interventionUnderSubsection1b)
    (hDisapproved : c.cabinetMemberDisapprovedWithin28Days) :
    c.interventionHasEnded :=
  (h hIntervention).1 hDisapproved

theorem section139_2_late_nonapproval_terminates_intervention
    (c : Section139AssumptionContinuation)
    (h : c.compliant)
    (hIntervention : c.interventionUnderSubsection1b)
    (hDeadline : c.daysSinceInterventionBegan ≥ 28)
    (hNotApproved : ¬ c.cabinetMemberApprovedWithin28Days) :
    c.interventionHasEnded :=
  (h hIntervention).2.1 ⟨hDeadline, hNotApproved⟩

theorem section139_2_ncop_disapproval_terminates_intervention
    (c : Section139AssumptionContinuation)
    (h : c.compliant)
    (hIntervention : c.interventionUnderSubsection1b)
    (hDisapproved : c.ncopDisapprovedWithin180Days) :
    c.interventionHasEnded :=
  (h hIntervention).2.2.1 hDisapproved

theorem section139_2_late_ncop_nonapproval_terminates_intervention
    (c : Section139AssumptionContinuation)
    (h : c.compliant)
    (hIntervention : c.interventionUnderSubsection1b)
    (hDeadline : c.daysSinceInterventionBegan ≥ 180)
    (hNotApproved : ¬ c.ncopApprovedWithin180Days) :
    c.interventionHasEnded :=
  (h hIntervention).2.2.2.1 ⟨hDeadline, hNotApproved⟩

theorem section139_2_continuing_intervention_requires_regular_ncop_review
    (c : Section139AssumptionContinuation)
    (h : c.compliant)
    (hIntervention : c.interventionUnderSubsection1b)
    (hContinuing : ¬ c.interventionHasEnded) :
    c.ncopReviewsInterventionRegularlyWhileContinuing :=
  (h hIntervention).2.2.2.2 hContinuing

/-- Section 139(3): following dissolution under subsection (1)(c), written
notice must immediately be submitted to the Cabinet member, the relevant
provincial legislature and the NCOP. The 14-day period for effectiveness is
measured from receipt of the notice by the Municipal Council. -/
structure Section139DissolutionNotice where
  dissolvedUnderSubsection1c : Prop
  exceptionalCircumstancesWarrantDissolution : Prop
  administratorAppointedUntilSuccessorDeclaredElected : Prop
  writtenNoticeSubmittedImmediately : Prop
  notifiedCabinetMemberResponsibleForLocalGovernment : Prop
  notifiedRelevantProvincialLegislature : Prop
  notifiedNationalCouncilOfProvinces : Prop
  daysSinceCouncilReceivedNotice : Nat
  setAsideByCabinetMemberBeforeExpiry : Prop
  setAsideByNationalCouncilBeforeExpiry : Prop
  dissolutionHasTakenEffect : Prop

def Section139DissolutionNotice.compliant
    (d : Section139DissolutionNotice) : Prop :=
  d.dissolvedUnderSubsection1c →
    d.exceptionalCircumstancesWarrantDissolution ∧
    d.administratorAppointedUntilSuccessorDeclaredElected ∧
    d.writtenNoticeSubmittedImmediately ∧
    d.notifiedCabinetMemberResponsibleForLocalGovernment ∧
    d.notifiedRelevantProvincialLegislature ∧
    d.notifiedNationalCouncilOfProvinces ∧
    (d.dissolutionHasTakenEffect ↔
      d.daysSinceCouncilReceivedNotice ≥ 14 ∧
      ¬ d.setAsideByCabinetMemberBeforeExpiry ∧
      ¬ d.setAsideByNationalCouncilBeforeExpiry)

theorem section139_3_dissolution_requires_immediate_written_notice_to_all_recipients
    (d : Section139DissolutionNotice)
    (h : d.compliant)
    (hDissolved : d.dissolvedUnderSubsection1c) :
    d.writtenNoticeSubmittedImmediately ∧
    d.notifiedCabinetMemberResponsibleForLocalGovernment ∧
    d.notifiedRelevantProvincialLegislature ∧
    d.notifiedNationalCouncilOfProvinces := by
  rcases h hDissolved with
    ⟨_, _, hWritten, hCabinet, hLegislature, hCouncil, _⟩
  exact ⟨hWritten, hCabinet, hLegislature, hCouncil⟩

theorem section139_3_dissolution_effective_only_after_fourteen_days_and_no_set_aside
    (d : Section139DissolutionNotice)
    (h : d.compliant)
    (hDissolved : d.dissolvedUnderSubsection1c)
    (hEffective : d.dissolutionHasTakenEffect) :
    d.daysSinceCouncilReceivedNotice ≥ 14 ∧
    ¬ d.setAsideByCabinetMemberBeforeExpiry ∧
    ¬ d.setAsideByNationalCouncilBeforeExpiry :=
  (h hDissolved).2.2.2.2.2.2.mp hEffective

theorem section139_3_set_aside_prevents_dissolution_taking_effect
    (d : Section139DissolutionNotice)
    (h : d.compliant)
    (hDissolved : d.dissolvedUnderSubsection1c)
    (hCabinetSetAside : d.setAsideByCabinetMemberBeforeExpiry) :
    ¬ d.dissolutionHasTakenEffect := by
  intro hEffective
  exact ((h hDissolved).2.2.2.2.2.2.mp hEffective).2.1 hCabinetSetAside

theorem section139_3_council_set_aside_prevents_dissolution_taking_effect
    (d : Section139DissolutionNotice)
    (h : d.compliant)
    (hDissolved : d.dissolvedUnderSubsection1c)
    (hCouncilSetAside : d.setAsideByNationalCouncilBeforeExpiry) :
    ¬ d.dissolutionHasTakenEffect := by
  intro hEffective
  exact ((h hDissolved).2.2.2.2.2.2.mp hEffective).2.2 hCouncilSetAside

end SouthAfricaConstitution.LocalGovernment


/-! ## Section 139(4)–(8): budget intervention, financial recovery and national substitution -/

namespace SouthAfricaConstitution.LocalGovernment

/-- Section 139(4): failure or inability to approve a budget or revenue
measures necessary to give effect to it triggers a mandatory provincial
intervention. Dissolution is one permitted intervention route; when that
route is used, an administrator and temporary budget/revenue measures are
required. -/
structure Section139BudgetIntervention where
  cannotOrDoesNotApproveBudgetOrNecessaryRevenueMeasures : Prop
  provincialExecutiveIntervenes : Prop
  municipalCouncilDissolved : Prop
  administratorAppointedUntilSuccessorDeclaredElected : Prop
  temporaryBudgetOrRevenueMeasuresApproved : Prop

def Section139BudgetIntervention.compliant
    (b : Section139BudgetIntervention) : Prop :=
  (b.cannotOrDoesNotApproveBudgetOrNecessaryRevenueMeasures →
    b.provincialExecutiveIntervenes) ∧
  (b.municipalCouncilDissolved →
    b.cannotOrDoesNotApproveBudgetOrNecessaryRevenueMeasures ∧
    b.administratorAppointedUntilSuccessorDeclaredElected ∧
    b.temporaryBudgetOrRevenueMeasuresApproved)

theorem section139_4_budget_failure_requires_provincial_intervention
    (b : Section139BudgetIntervention)
    (h : b.compliant)
    (hFailure : b.cannotOrDoesNotApproveBudgetOrNecessaryRevenueMeasures) :
    b.provincialExecutiveIntervenes :=
  h.1 hFailure

theorem section139_4_dissolution_requires_administrator_and_temporary_measures
    (b : Section139BudgetIntervention)
    (h : b.compliant)
    (hDissolved : b.municipalCouncilDissolved) :
    b.administratorAppointedUntilSuccessorDeclaredElected ∧
    b.temporaryBudgetOrRevenueMeasuresApproved := by
  rcases h.2 hDissolved with ⟨_, hAdministrator, hTemporary⟩
  exact ⟨hAdministrator, hTemporary⟩

/-- Section 139(5): the financial-crisis trigger is disjunctive. A crisis
must be accompanied by a serious or persistent material breach concerning
basic services or financial commitments, or by an admission of inability to
meet those obligations or commitments. -/
structure Section139FinancialRecovery where
  crisisInMunicipalFinancialAffairs : Prop
  seriousOrPersistentMaterialBreachOfBasicServices : Prop
  seriousOrPersistentMaterialBreachOfFinancialCommitments : Prop
  municipalityAdmitsUnableToMeetBasicServiceObligations : Prop
  municipalityAdmitsUnableToMeetFinancialCommitments : Prop
  recoveryPlanImposed : Prop
  recoveryPlanPreparedUnderNationalLegislation : Prop
  recoveryPlanBindsLegislativeAndExecutiveAuthority : Prop
  recoveryPlanBindingLimitedToExtentNecessaryToSolveCrisis : Prop
  municipalityCannotOrDoesNotApproveNecessaryRecoveryMeasures : Prop
  councilDissolvedForRecoveryPlan : Prop
  administratorAppointedUntilSuccessorDeclaredElected : Prop
  temporaryBudgetRevenueOrOtherMeasuresApproved : Prop
  municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan : Prop
  provincialExecutiveAssumesRecoveryImplementationToNecessaryExtent : Prop

def Section139FinancialRecovery.crisisTrigger
    (r : Section139FinancialRecovery) : Prop :=
  r.crisisInMunicipalFinancialAffairs ∧
    (r.seriousOrPersistentMaterialBreachOfBasicServices ∨
      r.seriousOrPersistentMaterialBreachOfFinancialCommitments ∨
      r.municipalityAdmitsUnableToMeetBasicServiceObligations ∨
      r.municipalityAdmitsUnableToMeetFinancialCommitments)

def Section139FinancialRecovery.compliant
    (r : Section139FinancialRecovery) : Prop :=
  (r.crisisTrigger →
    r.recoveryPlanImposed ∧
    r.recoveryPlanPreparedUnderNationalLegislation ∧
    r.recoveryPlanBindsLegislativeAndExecutiveAuthority ∧
    r.recoveryPlanBindingLimitedToExtentNecessaryToSolveCrisis) ∧
  ((r.recoveryPlanImposed ∧
      r.municipalityCannotOrDoesNotApproveNecessaryRecoveryMeasures) →
    r.councilDissolvedForRecoveryPlan ∧
    r.administratorAppointedUntilSuccessorDeclaredElected ∧
    r.temporaryBudgetRevenueOrOtherMeasuresApproved) ∧
  ((r.recoveryPlanImposed ∧
      ¬ r.councilDissolvedForRecoveryPlan ∧
      r.municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan) →
    r.provincialExecutiveAssumesRecoveryImplementationToNecessaryExtent)

theorem section139_5_financial_crisis_requires_nationally_prepared_recovery_plan
    (r : Section139FinancialRecovery)
    (h : r.compliant)
    (hTrigger : r.crisisTrigger) :
    r.recoveryPlanImposed ∧
    r.recoveryPlanPreparedUnderNationalLegislation ∧
    r.recoveryPlanBindsLegislativeAndExecutiveAuthority ∧
    r.recoveryPlanBindingLimitedToExtentNecessaryToSolveCrisis :=
  h.1 hTrigger

theorem section139_5_failure_to_adopt_recovery_measures_requires_dissolution_package
    (r : Section139FinancialRecovery)
    (h : r.compliant)
    (hPlan : r.recoveryPlanImposed)
    (hFailure : r.municipalityCannotOrDoesNotApproveNecessaryRecoveryMeasures) :
    r.councilDissolvedForRecoveryPlan ∧
    r.administratorAppointedUntilSuccessorDeclaredElected ∧
    r.temporaryBudgetRevenueOrOtherMeasuresApproved :=
  h.2.1 ⟨hPlan, hFailure⟩

theorem section139_5_undissolved_council_requires_provincial_implementation_if_municipality_fails
    (r : Section139FinancialRecovery)
    (h : r.compliant)
    (hPlan : r.recoveryPlanImposed)
    (hNotDissolved : ¬ r.councilDissolvedForRecoveryPlan)
    (hMunicipalFailure :
      r.municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan) :
    r.provincialExecutiveAssumesRecoveryImplementationToNecessaryExtent :=
  h.2.2 ⟨hPlan, hNotDissolved, hMunicipalFailure⟩

/-- Section 139(6): notices for interventions under subsections (4) and
(5) are due within seven days and must go to the Cabinet member, the relevant
provincial legislature and the NCOP. -/
structure Section139FinancialInterventionNotice where
  interventionUnderSubsection4Or5 : Prop
  writtenNoticeSubmitted : Prop
  noticeDayAfterInterventionBegan : Nat
  notifiedCabinetMemberResponsibleForLocalGovernment : Prop
  notifiedRelevantProvincialLegislature : Prop
  notifiedNationalCouncilOfProvinces : Prop

def Section139FinancialInterventionNotice.compliant
    (n : Section139FinancialInterventionNotice) : Prop :=
  n.interventionUnderSubsection4Or5 →
    n.writtenNoticeSubmitted ∧
    n.noticeDayAfterInterventionBegan ≤ 7 ∧
    n.notifiedCabinetMemberResponsibleForLocalGovernment ∧
    n.notifiedRelevantProvincialLegislature ∧
    n.notifiedNationalCouncilOfProvinces

theorem section139_6_financial_intervention_notice_has_seven_day_limit
    (n : Section139FinancialInterventionNotice)
    (h : n.compliant)
    (hIntervention : n.interventionUnderSubsection4Or5) :
    n.noticeDayAfterInterventionBegan ≤ 7 :=
  (h hIntervention).2.1

theorem section139_6_financial_intervention_notice_requires_all_recipients
    (n : Section139FinancialInterventionNotice)
    (h : n.compliant)
    (hIntervention : n.interventionUnderSubsection4Or5) :
    n.notifiedCabinetMemberResponsibleForLocalGovernment ∧
    n.notifiedRelevantProvincialLegislature ∧
    n.notifiedNationalCouncilOfProvinces := by
  rcases h hIntervention with ⟨_, _, hCabinet, hLegislature, hCouncil⟩
  exact ⟨hCabinet, hLegislature, hCouncil⟩

/-- Section 139(7): inability, non-exercise or inadequate exercise by the
provincial executive triggers a mandatory national intervention in its stead.
-/
structure Section139NationalSubstitution where
  provincialExecutiveCannotExercisePowers : Prop
  provincialExecutiveDoesNotExercisePowers : Prop
  provincialExecutiveInadequatelyExercisesPowers : Prop
  nationalExecutiveIntervenesInProvincialExecutivesStead : Prop
  nationalExecutiveIntervenesInTermsOfSubsection4Or5 : Prop

def Section139NationalSubstitution.compliant
    (s : Section139NationalSubstitution) : Prop :=
  (s.provincialExecutiveCannotExercisePowers ∨
    s.provincialExecutiveDoesNotExercisePowers ∨
    s.provincialExecutiveInadequatelyExercisesPowers) →
      s.nationalExecutiveIntervenesInProvincialExecutivesStead ∧
      s.nationalExecutiveIntervenesInTermsOfSubsection4Or5

theorem section139_7_provincial_failure_requires_national_substitution
    (s : Section139NationalSubstitution)
    (h : s.compliant)
    (hProvincialFailure :
      s.provincialExecutiveCannotExercisePowers ∨
      s.provincialExecutiveDoesNotExercisePowers ∨
      s.provincialExecutiveInadequatelyExercisesPowers) :
    s.nationalExecutiveIntervenesInProvincialExecutivesStead :=
  (h hProvincialFailure).1

theorem section139_7_national_substitution_uses_subsection4_or5
    (s : Section139NationalSubstitution)
    (h : s.compliant)
    (hProvincialFailure :
      s.provincialExecutiveCannotExercisePowers ∨
      s.provincialExecutiveDoesNotExercisePowers ∨
      s.provincialExecutiveInadequatelyExercisesPowers) :
    s.nationalExecutiveIntervenesInTermsOfSubsection4Or5 :=
  (h hProvincialFailure).2

/-- Section 139(8): national legislation may regulate both the
implementation of section 139 generally and the processes established by it.
The permission to legislate is distinct from the enactment of such legislation. -/
inductive Section139RegulationSubject where
  | implementationOfSection
  | processesEstablishedBySection
  deriving DecidableEq, Repr

def section139_8_regulationSubjects : List Section139RegulationSubject :=
  [ .implementationOfSection, .processesEstablishedBySection ]

def NationalSection139ImplementationPower.mayRegulate
    (subject : Section139RegulationSubject) : Prop :=
  subject ∈ section139_8_regulationSubjects

theorem section139_8_has_two_regulation_subjects :
    section139_8_regulationSubjects.length = 2 := by rfl

theorem section139_8_permits_regulating_implementation :
    NationalSection139ImplementationPower.mayRegulate
      .implementationOfSection := by
  simp [NationalSection139ImplementationPower.mayRegulate,
    section139_8_regulationSubjects]

theorem section139_8_permits_regulating_established_processes :
    NationalSection139ImplementationPower.mayRegulate
      .processesEstablishedBySection := by
  simp [NationalSection139ImplementationPower.mayRegulate,
    section139_8_regulationSubjects]

/-! ## Section 139 countermodels: intervention does not imply dissolution -/

namespace SouthAfricaConstitution.LocalGovernment

/-- A budget-approval failure can be met by provincial intervention without
dissolving the Municipal Council. This countermodel prevents the permissive
dissolution route in subsection (4) from being misread as mandatory in every
budget intervention. -/
def section139_4_budget_intervention_without_dissolution :
    Section139BudgetIntervention where
  cannotOrDoesNotApproveBudgetOrNecessaryRevenueMeasures := True
  provincialExecutiveIntervenes := True
  municipalCouncilDissolved := False
  administratorAppointedUntilSuccessorDeclaredElected := False
  temporaryBudgetOrRevenueMeasuresApproved := False

theorem section139_4_budget_failure_does_not_itself_require_dissolution :
    section139_4_budget_intervention_without_dissolution.compliant ∧
    section139_4_budget_intervention_without_dissolution.provincialExecutiveIntervenes ∧
    ¬ section139_4_budget_intervention_without_dissolution.municipalCouncilDissolved := by
  simp [section139_4_budget_intervention_without_dissolution,
    Section139BudgetIntervention.compliant]

/-- In the absence of the constitutional financial-crisis trigger, the
model permits no recovery plan. This is a countermodel to any reading that
section 139(5) imposes a recovery plan merely because a municipality has
financial difficulty in some unspecified sense. -/
def section139_5_no_crisis_no_recovery_plan :
    Section139FinancialRecovery where
  crisisInMunicipalFinancialAffairs := False
  seriousOrPersistentMaterialBreachOfBasicServices := False
  seriousOrPersistentMaterialBreachOfFinancialCommitments := False
  municipalityAdmitsUnableToMeetBasicServiceObligations := False
  municipalityAdmitsUnableToMeetFinancialCommitments := False
  recoveryPlanImposed := False
  recoveryPlanPreparedUnderNationalLegislation := False
  recoveryPlanBindsLegislativeAndExecutiveAuthority := False
  recoveryPlanBindingLimitedToExtentNecessaryToSolveCrisis := False
  municipalityCannotOrDoesNotApproveNecessaryRecoveryMeasures := False
  councilDissolvedForRecoveryPlan := False
  administratorAppointedUntilSuccessorDeclaredElected := False
  temporaryBudgetRevenueOrOtherMeasuresApproved := False
  municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan := False
  provincialExecutiveAssumesRecoveryImplementationToNecessaryExtent := False

theorem section139_5_no_crisis_does_not_trigger_recovery_plan :
    ¬ section139_5_no_crisis_no_recovery_plan.crisisTrigger ∧
    ¬ section139_5_no_crisis_no_recovery_plan.recoveryPlanImposed ∧
    section139_5_no_crisis_no_recovery_plan.compliant := by
  simp [section139_5_no_crisis_no_recovery_plan,
    Section139FinancialRecovery.crisisTrigger,
    Section139FinancialRecovery.compliant]


end SouthAfricaConstitution.LocalGovernment
