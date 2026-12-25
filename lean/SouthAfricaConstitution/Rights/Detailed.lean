import SouthAfricaConstitution.Rights

/-!
# Chapter 2: detailed rights catalogue

This module adds clause-level structures for the rights not yet given detailed
records in the core structural module. It deliberately records textual
conditions separately from conclusions about whether a real-world claim meets
those conditions.
-/

namespace SouthAfricaConstitution.Rights.Detailed

/-- Ontology: `ZA-CONST:Right` and `ZA-CONST:ProtectedInterest`. Section 12(1): the five expressly enumerated freedom-and-security
protections. The list describes alternative protected interests, not five
conditions that a claimant must experience together. -/
inductive FreedomSecurityProtection where
  | noArbitraryOrUnjustifiedDeprivationOfFreedom
  | noDetentionWithoutTrial
  | freedomFromPublicOrPrivateViolence
  | noTorture
  | noCruelInhumanOrDegradingTreatmentOrPunishment
  deriving DecidableEq, Repr

def section12FreedomSecurityProtections : List FreedomSecurityProtection :=
  [ .noArbitraryOrUnjustifiedDeprivationOfFreedom
  , .noDetentionWithoutTrial
  , .freedomFromPublicOrPrivateViolence
  , .noTorture
  , .noCruelInhumanOrDegradingTreatmentOrPunishment ]

theorem section12_has_five_freedom_security_protections :
    section12FreedomSecurityProtections.length = 5 := by rfl

theorem section12_freedom_security_catalogue_is_duplicate_free :
    section12FreedomSecurityProtections.Nodup := by
  decide

theorem section12_every_freedom_security_constructor_is_listed :
    ∀ protection : FreedomSecurityProtection,
      protection ∈ section12FreedomSecurityProtections := by
  intro protection
  cases protection <;> simp [section12FreedomSecurityProtections]

/-- Section 12(2): bodily and psychological integrity. -/
inductive BodilyIntegrityGuarantee where
  | reproductiveDecision
  | securityAndControlOverBody
  | noExperimentWithoutInformedConsent
  deriving DecidableEq, Repr

def section12IntegrityGuarantees : List BodilyIntegrityGuarantee :=
  [ .reproductiveDecision, .securityAndControlOverBody
  , .noExperimentWithoutInformedConsent ]

theorem section12_has_three_integrity_guarantees :
    section12IntegrityGuarantees.length = 3 := by rfl

theorem section12_integrity_catalogue_is_duplicate_free :
    section12IntegrityGuarantees.Nodup := by
  decide

theorem section12_every_integrity_constructor_is_listed :
    ∀ guarantee : BodilyIntegrityGuarantee,
      guarantee ∈ section12IntegrityGuarantees := by
  intro guarantee
  cases guarantee <;> simp [section12IntegrityGuarantees]

/-- The two umbrella rights named by section 12(1) and (2). -/
inductive Section12UmbrellaRight where
  | freedomAndSecurity
  | bodilyAndPsychologicalIntegrity
  deriving DecidableEq, Repr

/-- Section 12(1)'s five listed protections are components of the
freedom-and-security umbrella right. This is a structural inclusion
relationship; it does not assert that the component predicates entail
one another or exhaust every possible aspect of the umbrella right. -/
def FreedomSecurityProtection.parentRight
    (_protection : FreedomSecurityProtection) : Section12UmbrellaRight :=
  .freedomAndSecurity

/-- Section 12(2)'s three listed guarantees are components of the bodily
and psychological integrity umbrella right. -/
def BodilyIntegrityGuarantee.parentRight
    (_guarantee : BodilyIntegrityGuarantee) : Section12UmbrellaRight :=
  .bodilyAndPsychologicalIntegrity

theorem section12_1_all_listed_protections_belong_to_freedom_and_security :
    ∀ protection ∈ section12FreedomSecurityProtections,
      protection.parentRight = .freedomAndSecurity := by
  intro protection _membership
  cases protection <;> rfl

theorem section12_2_all_listed_guarantees_belong_to_bodily_and_psychological_integrity :
    ∀ guarantee ∈ section12IntegrityGuarantees,
      guarantee.parentRight = .bodilyAndPsychologicalIntegrity := by
  intro guarantee _membership
  cases guarantee <;> rfl

theorem section12_umbrella_rights_are_distinct :
    Section12UmbrellaRight.freedomAndSecurity ≠
      Section12UmbrellaRight.bodilyAndPsychologicalIntegrity := by
  decide

/-- Section 12's express guarantees, universally quantified over persons.
The eight included protections are represented as distinct entitlements:
the first five belong to section 12(1), and the latter three to section
12(2). This is a normative model, not a factual assessment of compliance. -/
structure Section12UniversalGuarantees (Person : Type) where
  freedomAndSecurity : Person → Prop
  noArbitraryOrUnjustifiedDeprivation : Person → Prop
  noDetentionWithoutTrial : Person → Prop
  freedomFromPublicOrPrivateViolence : Person → Prop
  freedomFromTorture : Person → Prop
  freedomFromCruelInhumanOrDegradingTreatmentOrPunishment : Person → Prop
  bodilyAndPsychologicalIntegrity : Person → Prop
  reproductiveDecisionMaking : Person → Prop
  bodilySecurityAndControl : Person → Prop
  noExperimentWithoutInformedConsent : Person → Prop
  everyoneHasFreedomAndSecurity : ∀ person, freedomAndSecurity person
  everyoneHasNoArbitraryOrUnjustifiedDeprivation :
    ∀ person, noArbitraryOrUnjustifiedDeprivation person
  everyoneHasNoDetentionWithoutTrial :
    ∀ person, noDetentionWithoutTrial person
  everyoneHasFreedomFromPublicOrPrivateViolence :
    ∀ person, freedomFromPublicOrPrivateViolence person
  everyoneHasFreedomFromTorture : ∀ person, freedomFromTorture person
  everyoneHasFreedomFromCruelInhumanOrDegradingTreatmentOrPunishment :
    ∀ person, freedomFromCruelInhumanOrDegradingTreatmentOrPunishment person
  everyoneHasBodilyAndPsychologicalIntegrity :
    ∀ person, bodilyAndPsychologicalIntegrity person
  everyoneHasReproductiveDecisionMaking :
    ∀ person, reproductiveDecisionMaking person
  everyoneHasBodilySecurityAndControl :
    ∀ person, bodilySecurityAndControl person
  everyoneHasNoExperimentWithoutInformedConsent :
    ∀ person, noExperimentWithoutInformedConsent person

theorem section12_1_everyone_has_freedom_and_security
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.freedomAndSecurity person :=
  r.everyoneHasFreedomAndSecurity person

theorem section12_1_everyone_is_protected_from_arbitrary_deprivation
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.noArbitraryOrUnjustifiedDeprivation person :=
  r.everyoneHasNoArbitraryOrUnjustifiedDeprivation person

theorem section12_1_everyone_is_protected_from_detention_without_trial
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.noDetentionWithoutTrial person :=
  r.everyoneHasNoDetentionWithoutTrial person


/-- Section 12(1)(a): the substantive and procedural facets of a
deprivation-of-freedom assessment are conjunctive. This structure records
the elements to be assessed; it does not itself determine whether the
underlying facts establish them. -/
structure Section12ArbitraryDeprivationAssessment where
  deprivationOfFreedom : Prop
  objectivelyDeterminatePurpose : Prop
  rationalConnectionToPurpose : Prop
  justCauseEstablished : Prop
  procedurallyFair : Prop

def Section12ArbitraryDeprivationAssessment.substantivelyJustified
    (a : Section12ArbitraryDeprivationAssessment) : Prop :=
  a.objectivelyDeterminatePurpose ∧ a.rationalConnectionToPurpose ∧
  a.justCauseEstablished

def Section12ArbitraryDeprivationAssessment.constitutionallyJustified
    (a : Section12ArbitraryDeprivationAssessment) : Prop :=
  a.substantivelyJustified ∧ a.procedurallyFair

theorem section12_1a_justification_requires_substantive_and_procedural_facets
    (a : Section12ArbitraryDeprivationAssessment)
    (h : a.constitutionallyJustified) :
    a.objectivelyDeterminatePurpose ∧ a.rationalConnectionToPurpose ∧
    a.justCauseEstablished ∧ a.procedurallyFair := by
  exact ⟨h.1.1, h.1.2.1, h.1.2.2, h.2⟩

theorem section12_1a_substantive_justification_alone_is_insufficient :
    ∃ a : Section12ArbitraryDeprivationAssessment,
      a.substantivelyJustified ∧ ¬ a.constitutionallyJustified := by
  refine ⟨{
    deprivationOfFreedom := True
    objectivelyDeterminatePurpose := True
    rationalConnectionToPurpose := True
    justCauseEstablished := True
    procedurallyFair := False
  }, ?_⟩
  simp [Section12ArbitraryDeprivationAssessment.substantivelyJustified,
    Section12ArbitraryDeprivationAssessment.constitutionallyJustified]

/-- Section 12(1)(b) is kept distinct from section 12(1)(a). Pre-trial
custody is not, merely by its temporal character, classified as detention
without trial. The legal characterisation and applicable safeguards remain
matters for case-specific legal assessment. -/
structure Section12DetentionWithoutTrialAssessment where
  detentionOccurred : Prop
  detentionWithoutTrialCharacterEstablished : Prop
  preTrialCustody : Prop
  criminalProceedingsPending : Prop
  judicialOversightAvailable : Prop
  section35SafeguardsAssessed : Prop

def Section12DetentionWithoutTrialAssessment.section12OneBreach
    (a : Section12DetentionWithoutTrialAssessment) : Prop :=
  a.detentionOccurred ∧ a.detentionWithoutTrialCharacterEstablished

theorem section12_1b_pretrial_custody_is_not_automatically_detention_without_trial :
    ∃ a : Section12DetentionWithoutTrialAssessment,
      a.preTrialCustody ∧ a.criminalProceedingsPending ∧
      ¬ a.detentionWithoutTrialCharacterEstablished := by
  exact ⟨{
    detentionOccurred := True
    detentionWithoutTrialCharacterEstablished := False
    preTrialCustody := True
    criminalProceedingsPending := True
    judicialOversightAvailable := True
    section35SafeguardsAssessed := True
  }, trivial, trivial, by simp⟩
theorem section12_1_everyone_is_protected_from_public_or_private_violence
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.freedomFromPublicOrPrivateViolence person :=
  r.everyoneHasFreedomFromPublicOrPrivateViolence person


/-- Section 12(1)(c) recognises violence from both public and private
sources. The source of violence and the actor against whom a constitutional
duty is assessed are kept distinct: the State may owe a protective duty
against violence committed by a third party. -/
inductive Section12ViolenceSource where
  | publicSource
  | privateSource
  deriving DecidableEq, Repr

/-- A non-infliction route identifies the duty-bearer's own constitutional
route. Public institutional actors are assessed under section 8(1); private
natural or juristic persons require an express section 8(2) applicability
determination. The two capacity flags are independent, not mutually
exclusive. -/
structure Section12ViolenceNonInflictionRoute where
  sourceOfViolence : Section12ViolenceSource
  dutyBearerIsStateInstitution : Prop
  dutyBearerIsPrivatePerson : Prop
  section8OneBindingEstablished : Prop
  section8TwoApplicableExtentEstablished : Prop
  dutyNotToInflictViolenceEstablished : Prop

def Section12ViolenceNonInflictionRoute.valid
    (r : Section12ViolenceNonInflictionRoute) : Prop :=
  r.dutyNotToInflictViolenceEstablished ∧
  (r.dutyBearerIsStateInstitution → r.section8OneBindingEstablished) ∧
  (r.dutyBearerIsPrivatePerson → r.section8TwoApplicableExtentEstablished)

theorem section12_violence_actor_route_requires_relevant_binding_route
    (r : Section12ViolenceNonInflictionRoute) (h : r.valid) :
    r.dutyNotToInflictViolenceEstablished ∧
    (r.dutyBearerIsStateInstitution → r.section8OneBindingEstablished) ∧
    (r.dutyBearerIsPrivatePerson → r.section8TwoApplicableExtentEstablished) :=
  h

/-- Positive State protection against violence by a third party is a
separate assessment from the perpetrator's non-infliction duty. The
knowledge/foreseeability, available measures, response, constitutional
duty/breach, and delictual elements are explicit inputs/findings; this
structure does not manufacture a legal conclusion from private violence
alone. -/
structure Section12PositiveStateProtectionAssessment where
  thirdPartyViolence : Prop
  specificPersonOrClassRiskAssessed : Prop
  natureSeverityAndLikelihoodOfRiskAssessed : Prop
  riskTimeframeAndImmediacyAssessed : Prop
  stateKnowledgeOrReasonableForeseeability : Prop
  stateKnowledgeAssessmentCompleted : Prop
  constitutionalOrStatutoryMandateIdentified : Prop
  mandateAssessmentCompleted : Prop
  section7TwoProtectDutyAssessed : Prop
  section205ThreeApplicabilityAssessed : Prop
  section39TwoCommonLawDevelopmentAssessed : Prop
  institutionalControlAndFunctionAssessed : Prop
  reasonableProtectiveMeasuresAvailable : Prop
  availableMeasuresAssessmentCompleted : Prop
  operationalResourcesAndPrioritiesAssessed : Prop
  protectiveMeasuresTaken : Prop
  protectiveMeasuresTakenAssessed : Prop
  reasonablenessOfMeasuresAssessed : Prop
  alternativeAccountabilityOrRemedyAssessed : Prop
  positiveConstitutionalDutyEstablished : Prop
  failureToDischargeDutyEstablished : Prop
  delictualWrongfulnessEstablished : Prop
  negligenceEstablished : Prop
  damageEstablished : Prop
  causationEstablished : Prop

/-- A contextual evidence record is complete only when the risk, State
knowledge, institutional mandate/control, available measures, operational
constraints, actual response and its reasonableness have each been assessed.
This is a record-completeness predicate, not a substantive threshold for
establishing a positive duty. -/
def Section12PositiveStateProtectionAssessment.contextualReviewComplete
    (a : Section12PositiveStateProtectionAssessment) : Prop :=
  a.specificPersonOrClassRiskAssessed ∧
  a.natureSeverityAndLikelihoodOfRiskAssessed ∧
  a.riskTimeframeAndImmediacyAssessed ∧
  a.stateKnowledgeAssessmentCompleted ∧
  a.mandateAssessmentCompleted ∧
  a.section7TwoProtectDutyAssessed ∧
  a.section205ThreeApplicabilityAssessed ∧
  a.section39TwoCommonLawDevelopmentAssessed ∧
  a.institutionalControlAndFunctionAssessed ∧
  a.availableMeasuresAssessmentCompleted ∧
  a.operationalResourcesAndPrioritiesAssessed ∧
  a.protectiveMeasuresTakenAssessed ∧
  a.reasonablenessOfMeasuresAssessed ∧
  a.alternativeAccountabilityOrRemedyAssessed

def Section12PositiveStateProtectionAssessment.constitutionalBreach
    (a : Section12PositiveStateProtectionAssessment) : Prop :=
  a.positiveConstitutionalDutyEstablished ∧
  a.failureToDischargeDutyEstablished

/-- A damages route is not collapsed into the existence of a constitutional
protective duty: wrongfulness, negligence/fault, damage and causation remain
separate delictual elements. -/
def Section12PositiveStateProtectionAssessment.delictualDamagesRoute
    (a : Section12PositiveStateProtectionAssessment) : Prop :=
  a.constitutionalBreach ∧ a.delictualWrongfulnessEstablished ∧
  a.negligenceEstablished ∧ a.damageEstablished ∧ a.causationEstablished

theorem section12_positive_state_duty_is_separate_from_private_violence :
    ∃ a : Section12PositiveStateProtectionAssessment,
      a.thirdPartyViolence ∧ ¬ a.positiveConstitutionalDutyEstablished ∧
      ¬ a.constitutionalBreach := by
  refine ⟨{
    thirdPartyViolence := True
    specificPersonOrClassRiskAssessed := False
    natureSeverityAndLikelihoodOfRiskAssessed := False
    riskTimeframeAndImmediacyAssessed := False
    stateKnowledgeOrReasonableForeseeability := False
    stateKnowledgeAssessmentCompleted := False
    constitutionalOrStatutoryMandateIdentified := False
    mandateAssessmentCompleted := False
    section7TwoProtectDutyAssessed := False
    section205ThreeApplicabilityAssessed := False
    section39TwoCommonLawDevelopmentAssessed := False
    institutionalControlAndFunctionAssessed := False
    reasonableProtectiveMeasuresAvailable := False
    availableMeasuresAssessmentCompleted := False
    operationalResourcesAndPrioritiesAssessed := False
    protectiveMeasuresTaken := False
    protectiveMeasuresTakenAssessed := False
    reasonablenessOfMeasuresAssessed := False
    alternativeAccountabilityOrRemedyAssessed := False
    positiveConstitutionalDutyEstablished := False
    failureToDischargeDutyEstablished := False
    delictualWrongfulnessEstablished := False
    negligenceEstablished := False
    damageEstablished := False
    causationEstablished := False
  }, ?_⟩
  simp [Section12PositiveStateProtectionAssessment.constitutionalBreach]

theorem section12_positive_state_duty_can_address_private_violence :
    ∃ a : Section12PositiveStateProtectionAssessment,
      a.thirdPartyViolence ∧ a.positiveConstitutionalDutyEstablished := by
  exact ⟨{
    thirdPartyViolence := True
    specificPersonOrClassRiskAssessed := True
    natureSeverityAndLikelihoodOfRiskAssessed := True
    riskTimeframeAndImmediacyAssessed := True
    stateKnowledgeOrReasonableForeseeability := False
    stateKnowledgeAssessmentCompleted := True
    constitutionalOrStatutoryMandateIdentified := True
    mandateAssessmentCompleted := True
    section7TwoProtectDutyAssessed := True
    section205ThreeApplicabilityAssessed := True
    section39TwoCommonLawDevelopmentAssessed := True
    institutionalControlAndFunctionAssessed := True
    reasonableProtectiveMeasuresAvailable := False
    availableMeasuresAssessmentCompleted := True
    operationalResourcesAndPrioritiesAssessed := True
    protectiveMeasuresTaken := False
    protectiveMeasuresTakenAssessed := False
    reasonablenessOfMeasuresAssessed := True
    alternativeAccountabilityOrRemedyAssessed := True
    positiveConstitutionalDutyEstablished := True
    failureToDischargeDutyEstablished := False
    delictualWrongfulnessEstablished := False
    negligenceEstablished := False
    damageEstablished := False
    causationEstablished := False
  }, trivial, trivial⟩

theorem section12_positive_state_duty_assessment_records_contextual_factors
    (a : Section12PositiveStateProtectionAssessment)
    (h : a.contextualReviewComplete) :
    a.specificPersonOrClassRiskAssessed ∧
    a.natureSeverityAndLikelihoodOfRiskAssessed ∧
    a.riskTimeframeAndImmediacyAssessed ∧
    a.stateKnowledgeAssessmentCompleted ∧
    a.mandateAssessmentCompleted ∧
    a.section7TwoProtectDutyAssessed ∧
    a.section205ThreeApplicabilityAssessed ∧
    a.section39TwoCommonLawDevelopmentAssessed ∧
    a.institutionalControlAndFunctionAssessed ∧
    a.availableMeasuresAssessmentCompleted ∧
    a.operationalResourcesAndPrioritiesAssessed ∧
    a.protectiveMeasuresTakenAssessed ∧
    a.reasonablenessOfMeasuresAssessed ∧
    a.alternativeAccountabilityOrRemedyAssessed :=
  h

theorem section12_positive_state_contextual_factors_do_not_automatically_establish_duty :
    ∃ a : Section12PositiveStateProtectionAssessment,
      a.contextualReviewComplete ∧
      ¬ a.positiveConstitutionalDutyEstablished := by
  refine ⟨{
    thirdPartyViolence := True
    specificPersonOrClassRiskAssessed := True
    natureSeverityAndLikelihoodOfRiskAssessed := True
    riskTimeframeAndImmediacyAssessed := True
    stateKnowledgeOrReasonableForeseeability := True
    stateKnowledgeAssessmentCompleted := True
    constitutionalOrStatutoryMandateIdentified := True
    mandateAssessmentCompleted := True
    section7TwoProtectDutyAssessed := True
    section205ThreeApplicabilityAssessed := True
    section39TwoCommonLawDevelopmentAssessed := True
    institutionalControlAndFunctionAssessed := True
    reasonableProtectiveMeasuresAvailable := True
    availableMeasuresAssessmentCompleted := True
    operationalResourcesAndPrioritiesAssessed := True
    protectiveMeasuresTaken := False
    protectiveMeasuresTakenAssessed := True
    reasonablenessOfMeasuresAssessed := True
    alternativeAccountabilityOrRemedyAssessed := True
    positiveConstitutionalDutyEstablished := False
    failureToDischargeDutyEstablished := False
    delictualWrongfulnessEstablished := False
    negligenceEstablished := False
    damageEstablished := False
    causationEstablished := False
  }, ?_⟩
  simp [Section12PositiveStateProtectionAssessment.contextualReviewComplete]

theorem section12_positive_state_duty_breach_does_not_alone_establish_damages :
    ∃ a : Section12PositiveStateProtectionAssessment,
      a.constitutionalBreach ∧
      ¬ a.delictualDamagesRoute := by
  refine ⟨{
    thirdPartyViolence := True
    specificPersonOrClassRiskAssessed := True
    natureSeverityAndLikelihoodOfRiskAssessed := True
    riskTimeframeAndImmediacyAssessed := True
    stateKnowledgeOrReasonableForeseeability := True
    stateKnowledgeAssessmentCompleted := True
    constitutionalOrStatutoryMandateIdentified := True
    mandateAssessmentCompleted := True
    section7TwoProtectDutyAssessed := True
    section205ThreeApplicabilityAssessed := True
    section39TwoCommonLawDevelopmentAssessed := True
    institutionalControlAndFunctionAssessed := True
    reasonableProtectiveMeasuresAvailable := True
    availableMeasuresAssessmentCompleted := True
    operationalResourcesAndPrioritiesAssessed := True
    protectiveMeasuresTaken := False
    protectiveMeasuresTakenAssessed := False
    reasonablenessOfMeasuresAssessed := True
    alternativeAccountabilityOrRemedyAssessed := True
    positiveConstitutionalDutyEstablished := True
    failureToDischargeDutyEstablished := True
    delictualWrongfulnessEstablished := False
    negligenceEstablished := False
    damageEstablished := False
    causationEstablished := False
  }, ?_⟩
  simp [Section12PositiveStateProtectionAssessment.constitutionalBreach,
    Section12PositiveStateProtectionAssessment.delictualDamagesRoute]

theorem section12_delictual_route_keeps_liability_elements_distinct
    (a : Section12PositiveStateProtectionAssessment)
    (h : a.delictualDamagesRoute) :
    a.constitutionalBreach ∧ a.delictualWrongfulnessEstablished ∧
    a.negligenceEstablished ∧ a.damageEstablished ∧ a.causationEstablished :=
  h


/-- Section 12 positive-protection breach and section 38 public-law relief
are separate assessment stages. The selected relief must satisfy the generic
section 38 necessity and tailoring assessment. Delictual damages remain a
separate route and are not inferred from the availability of public-law relief. -/
structure Section12PositiveProtectionRemedyAssessment where
  positiveConstitutionalBreach : Prop
  section38Remedy : Section38RemedyAssessment
  delictualWrongfulnessEstablished : Prop
  negligenceEstablished : Prop
  damageEstablished : Prop
  causationEstablished : Prop

def Section12PositiveProtectionRemedyAssessment.publicLawReliefAppropriate
    (a : Section12PositiveProtectionRemedyAssessment) : Prop :=
  a.positiveConstitutionalBreach ∧
    a.section38Remedy.allegedInfringementOrThreat ∧
    a.section38Remedy.appropriate

def Section12PositiveProtectionRemedyAssessment.delictualDamagesAvailable
    (a : Section12PositiveProtectionRemedyAssessment) : Prop :=
  a.positiveConstitutionalBreach ∧
    a.delictualWrongfulnessEstablished ∧ a.negligenceEstablished ∧
    a.damageEstablished ∧ a.causationEstablished

theorem section12_positive_protection_public_law_relief_requires_section38_necessity_and_tailoring
    (a : Section12PositiveProtectionRemedyAssessment)
    (h : a.publicLawReliefAppropriate) :
    a.section38Remedy.necessaryToProtectAndEnforceConstitution ∧
      a.section38Remedy.tailoredToCircumstancesOfCase :=
  h.2.2 h.2.1

theorem section12_positive_protection_public_law_relief_does_not_imply_damages :
    ∃ a : Section12PositiveProtectionRemedyAssessment,
      a.publicLawReliefAppropriate ∧
      ¬ a.delictualDamagesAvailable := by
  refine ⟨{
    positiveConstitutionalBreach := True
    section38Remedy := {
      allegedInfringementOrThreat := True
      form := .mandamus
      necessaryToProtectAndEnforceConstitution := True
      tailoredToCircumstancesOfCase := True
    }
    delictualWrongfulnessEstablished := False
    negligenceEstablished := False
    damageEstablished := False
    causationEstablished := False
  }, ?_⟩
  simp [Section12PositiveProtectionRemedyAssessment.publicLawReliefAppropriate,
    Section12PositiveProtectionRemedyAssessment.delictualDamagesAvailable,
    Section38RemedyAssessment.appropriate]


theorem section12_1_everyone_is_protected_from_torture
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.freedomFromTorture person :=
  r.everyoneHasFreedomFromTorture person

theorem section12_1_everyone_is_protected_from_cruel_inhuman_or_degrading_treatment
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) :
    r.freedomFromCruelInhumanOrDegradingTreatmentOrPunishment person :=
  r.everyoneHasFreedomFromCruelInhumanOrDegradingTreatmentOrPunishment person

theorem section12_2_everyone_has_bodily_and_psychological_integrity
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.bodilyAndPsychologicalIntegrity person :=
  r.everyoneHasBodilyAndPsychologicalIntegrity person

theorem section12_2_everyone_has_reproductive_decision_right
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.reproductiveDecisionMaking person :=
  r.everyoneHasReproductiveDecisionMaking person


/-- Illustrative witnesses only: these values exercise the general
section 36 assessment structure. They are not legal conclusions about any
real interference or any particular law. -/
def section12IllustrativeUnjustifiedLimitationAssessment : LimitationAssessment :=
  { lawOfGeneralApplication := False
    openAndDemocraticSociety := False
    basedOnHumanDignityEqualityAndFreedom := False
    reasonableAndJustifiable := False
    relevantFactors := []
    factorsTakenIntoAccount := []
    relevanceAssessmentComplete := False }

def section12IllustrativeJustifiedLimitationAssessment : LimitationAssessment :=
  { lawOfGeneralApplication := True
    openAndDemocraticSociety := True
    basedOnHumanDignityEqualityAndFreedom := True
    reasonableAndJustifiable := True
    relevantFactors := [.natureOfRight]
    factorsTakenIntoAccount := [.natureOfRight]
    relevanceAssessmentComplete := True }

/-- Section 12(2)(a) authority-sensitive assessment. The record separates
the existence of an impugned law/conduct, interference with the ability to
decide, the reproductive subject-matter, psychological effect, the claimant's
own body, and any third-party body. The AB minority's three-part approach
and the majority's own-body analysis are not collapsed into one settled test. -/
structure Section12ReproductiveDecisionAssessment where
  impugnedLawOrConduct : Prop
  decisionPreventedOrInhibited : Prop
  decisionConcernsReproduction : Prop
  detrimentalPsychologicalEffect : Prop
  claimantOwnReproductiveBodyImplicated : Prop
  thirdPartyBodyImplicated : Prop
  particularReproductiveOutcomeGuaranteed : Prop
  section36Assessment : LimitationAssessment

/-- Khampepe J's minority formulation in AB, paras 70–75: an impugned
law/conduct prevents or inhibits a decision; the decision concerns
reproduction; and the interference detrimentally affects psychological
integrity. This is recorded as a minority approach, not as the binding
majority holding. -/
def Section12ReproductiveDecisionAssessment.minorityThreePartApproach
    (a : Section12ReproductiveDecisionAssessment) : Prop :=
  a.impugnedLawOrConduct ∧
  a.decisionPreventedOrInhibited ∧
  a.decisionConcernsReproduction ∧
  a.detrimentalPsychologicalEffect

/-- The limitation/justification question under section 36 is kept separate
from the identification of an interference under the minority approach. -/
def Section12ReproductiveDecisionAssessment.minorityApproachJustified
    (a : Section12ReproductiveDecisionAssessment) : Prop :=
  a.minorityThreePartApproach ∧ SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section12_2a_minority_test_requires_interference_reproductive_subject_and_psychological_effect
    (a : Section12ReproductiveDecisionAssessment)
    (h : a.minorityThreePartApproach) :
    a.impugnedLawOrConduct ∧ a.decisionPreventedOrInhibited ∧
    a.decisionConcernsReproduction ∧ a.detrimentalPsychologicalEffect :=
  h

theorem section12_2a_decision_protection_does_not_guarantee_specific_outcome :
    ∃ a : Section12ReproductiveDecisionAssessment,
      a.minorityThreePartApproach ∧
      ¬ a.particularReproductiveOutcomeGuaranteed := by
  exact ⟨{
    impugnedLawOrConduct := True
    decisionPreventedOrInhibited := True
    decisionConcernsReproduction := True
    detrimentalPsychologicalEffect := True
    claimantOwnReproductiveBodyImplicated := True
    thirdPartyBodyImplicated := False
    particularReproductiveOutcomeGuaranteed := False
    section36Assessment := section12IllustrativeUnjustifiedLimitationAssessment
  }, by simp [Section12ReproductiveDecisionAssessment.minorityThreePartApproach], by simp⟩

/-- The AB majority/minority disagreement is preserved: the minority's
three-part approach can be satisfied in a model where the claimant's own
reproductive body is not implicated and a third party's body is. This
witness does not decide which approach governs outside the AB holding. -/
theorem section12_2a_minor_approach_can_diverge_from_own_body_focus :
    ∃ a : Section12ReproductiveDecisionAssessment,
      a.minorityThreePartApproach ∧
      ¬ a.claimantOwnReproductiveBodyImplicated ∧
      a.thirdPartyBodyImplicated := by
  exact ⟨{
    impugnedLawOrConduct := True
    decisionPreventedOrInhibited := True
    decisionConcernsReproduction := True
    detrimentalPsychologicalEffect := True
    claimantOwnReproductiveBodyImplicated := False
    thirdPartyBodyImplicated := True
    particularReproductiveOutcomeGuaranteed := False
    section36Assessment := section12IllustrativeUnjustifiedLimitationAssessment
  }, by simp [Section12ReproductiveDecisionAssessment.minorityThreePartApproach], by simp, trivial⟩

theorem section12_2_everyone_has_bodily_security_and_control
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.bodilySecurityAndControl person :=
  r.everyoneHasBodilySecurityAndControl person


/-- Section 12(2)(b) separates bodily security from bodily control. Consent,
capacity/voluntariness, a lawful basis and section 36 justification are
recorded independently: absence of consent is not silently treated as the
whole legal analysis, and statutory authority is not itself a complete
section 36 conclusion. -/
structure Section12BodilySecurityControlAssessment where
  claimantBodyIsSubject : Prop
  bodilySecurityIntrusion : Prop
  bodilyControlInterference : Prop
  consentGiven : Prop
  capacityAndVoluntarinessAssessed : Prop
  lawfulBasisEstablished : Prop
  section36Assessment : LimitationAssessment

def Section12BodilySecurityControlAssessment.primaFacieInterference
    (a : Section12BodilySecurityControlAssessment) : Prop :=
  a.claimantBodyIsSubject ∧
    (a.bodilySecurityIntrusion ∨ a.bodilyControlInterference)

def Section12BodilySecurityControlAssessment.justifiedLimitation
    (a : Section12BodilySecurityControlAssessment) : Prop :=
  a.primaFacieInterference ∧ a.lawfulBasisEstablished ∧
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

def Section12BodilySecurityControlAssessment.unjustifiedInterference
    (a : Section12BodilySecurityControlAssessment) : Prop :=
  a.primaFacieInterference ∧ ¬ a.justifiedLimitation

theorem section12_2b_interference_requires_claimant_body_and_security_or_control
    (a : Section12BodilySecurityControlAssessment)
    (h : a.primaFacieInterference) :
    a.claimantBodyIsSubject ∧
      (a.bodilySecurityIntrusion ∨ a.bodilyControlInterference) :=
  h

theorem section12_2b_security_and_control_can_be_independently_engaged :
    (∃ a : Section12BodilySecurityControlAssessment,
      a.primaFacieInterference ∧ a.bodilySecurityIntrusion ∧
      ¬ a.bodilyControlInterference) ∧
    (∃ a : Section12BodilySecurityControlAssessment,
      a.primaFacieInterference ∧ a.bodilyControlInterference ∧
      ¬ a.bodilySecurityIntrusion) := by
  constructor
  · exact ⟨{
      claimantBodyIsSubject := True
      bodilySecurityIntrusion := True
      bodilyControlInterference := False
      consentGiven := False
      capacityAndVoluntarinessAssessed := True
      lawfulBasisEstablished := False
      section36Assessment := section12IllustrativeUnjustifiedLimitationAssessment
    }, by simp [Section12BodilySecurityControlAssessment.primaFacieInterference],
      trivial, by simp⟩
  · exact ⟨{
      claimantBodyIsSubject := True
      bodilySecurityIntrusion := False
      bodilyControlInterference := True
      consentGiven := False
      capacityAndVoluntarinessAssessed := True
      lawfulBasisEstablished := False
      section36Assessment := section12IllustrativeUnjustifiedLimitationAssessment
    }, by simp [Section12BodilySecurityControlAssessment.primaFacieInterference],
      trivial, by simp⟩

theorem section12_2b_absence_of_consent_is_not_the_entire_justification_analysis :
    ∃ a : Section12BodilySecurityControlAssessment,
      a.primaFacieInterference ∧ ¬ a.consentGiven ∧
      a.lawfulBasisEstablished ∧ SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment ∧
      a.justifiedLimitation := by
  refine ⟨{
    claimantBodyIsSubject := True
    bodilySecurityIntrusion := True
    bodilyControlInterference := False
    consentGiven := False
    capacityAndVoluntarinessAssessed := True
    lawfulBasisEstablished := True
    section36Assessment := section12IllustrativeJustifiedLimitationAssessment
  }, ?_⟩
  simp [Section12BodilySecurityControlAssessment.primaFacieInterference,
    Section12BodilySecurityControlAssessment.justifiedLimitation,
    LimitationAssessment.permitted,
    section12IllustrativeJustifiedLimitationAssessment]

theorem section12_2b_lawful_basis_alone_does_not_establish_justification :
    ∃ a : Section12BodilySecurityControlAssessment,
      a.primaFacieInterference ∧ a.lawfulBasisEstablished ∧
      ¬ SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment ∧
      ¬ a.justifiedLimitation := by
  refine ⟨{
    claimantBodyIsSubject := True
    bodilySecurityIntrusion := True
    bodilyControlInterference := False
    consentGiven := False
    capacityAndVoluntarinessAssessed := True
    lawfulBasisEstablished := True
    section36Assessment := section12IllustrativeUnjustifiedLimitationAssessment
  }, ?_⟩
  simp [Section12BodilySecurityControlAssessment.primaFacieInterference,
    Section12BodilySecurityControlAssessment.justifiedLimitation,
    LimitationAssessment.permitted,
    section12IllustrativeUnjustifiedLimitationAssessment]

theorem section12_2_experiment_requires_informed_consent_protection
    {Person : Type} (r : Section12UniversalGuarantees Person)
    (person : Person) : r.noExperimentWithoutInformedConsent person :=
  r.everyoneHasNoExperimentWithoutInformedConsent person


/-- Section 12(2)(c) assessment. This is an evidence and rule-structure
record, not a complete judicial definition of "informed consent". The
National Health Act and research regulations are represented as separate
statutory/governance gates rather than being collapsed into the constitutional
predicate. -/
structure Section12ExperimentConsentAssessment where
  livingPersonSubject : Prop
  medicalOrScientificExperiment : Prop
  personSubjectedToExperiment : Prop
  informedConsentObtained : Prop
  consentSpecificToExperiment : Prop
  consentVoluntarinessAssessed : Prop
  participantUnderstandingAssessed : Prop
  capacityOrRepresentationRouteAssessed : Prop
  objectsOfResearchOrExperimentDisclosed : Prop
  possiblePositiveHealthConsequencesDisclosed : Prop
  possibleNegativeHealthConsequencesDisclosed : Prop
  writtenConsentRecorded : Prop
  prescribedResearchMannerSatisfied : Prop
  researchEthicsApprovalWhereRequired : Prop
  minorSafeguardsSatisfiedWhereApplicable : Prop
  participantIsMinor : Prop
  researchIsTherapeuticForMinor : Prop
  parentOrGuardianConsent : Prop
  minorConsentIfCapable : Prop
  ministerialConsentForNonTherapeuticMinorResearch : Prop
  experimentalPurposeHealthServiceAtHealthEstablishment : Prop
  userPriorWrittenAuthorisationForSection11 : Prop
  treatingProviderPriorWrittenAuthorisationForSection11 : Prop
  establishmentHeadPriorWrittenAuthorisationForSection11 : Prop
  ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11 : Prop
  researchEthicsWaiverOfConsentApproved : Prop
  alternativeConsentFormatApprovedByResearchEthicsCommittee : Prop

/-- The constitutional prohibition is engaged only where a living person is
subjected to a medical or scientific experiment without informed consent.
Whether the facts satisfy these inputs remains an evidential/legal question. -/
def Section12ExperimentConsentAssessment.constitutionalProhibitionEngaged
    (a : Section12ExperimentConsentAssessment) : Prop :=
  a.livingPersonSubject ∧ a.medicalOrScientificExperiment ∧
    a.personSubjectedToExperiment ∧ ¬ a.informedConsentObtained

/-- Evidence relevant to the quality of consent is deliberately decomposed.
This record is not declared to be an exhaustive or conclusive legal test. -/
def Section12ExperimentConsentAssessment.consentQualityEvidenceRecorded
    (a : Section12ExperimentConsentAssessment) : Prop :=
  a.consentSpecificToExperiment ∧ a.consentVoluntarinessAssessed ∧
    a.participantUnderstandingAssessed ∧
    a.capacityOrRepresentationRouteAssessed ∧
    a.objectsOfResearchOrExperimentDisclosed ∧
    a.possiblePositiveHealthConsequencesDisclosed ∧
    a.possibleNegativeHealthConsequencesDisclosed

/-- The section 71 statutory core is kept distinct from the constitutional
question: written consent, disclosure of objects and possible health
consequences, and compliance with the prescribed manner are separate inputs. -/
def Section12ExperimentConsentAssessment.section71CoreRequirementsRecorded
    (a : Section12ExperimentConsentAssessment) : Prop :=
  a.writtenConsentRecorded ∧ a.objectsOfResearchOrExperimentDisclosed ∧
    a.possiblePositiveHealthConsequencesDisclosed ∧
    a.possibleNegativeHealthConsequencesDisclosed ∧
    a.prescribedResearchMannerSatisfied

/-- Research ethics approval and minor-specific safeguards are additional
governance questions; neither is substituted for the participant-consent
question. The approval field is conditional ("where required"). -/
def Section12ExperimentConsentAssessment.researchGovernanceRecorded
    (a : Section12ExperimentConsentAssessment) : Prop :=
  a.researchEthicsApprovalWhereRequired ∧
    a.minorSafeguardsSatisfiedWhereApplicable

/-- National Health Act s 11 prior written authorisation for a health service
provided by a health establishment for experimental or research purposes.
This is not the same statutory gate as s 71's consent for research or
experimentation on a living person. -/
def Section12ExperimentConsentAssessment.section11AuthorisationRecorded
    (a : Section12ExperimentConsentAssessment) : Prop :=
  a.experimentalPurposeHealthServiceAtHealthEstablishment ∧
    a.userPriorWrittenAuthorisationForSection11 ∧
    a.treatingProviderPriorWrittenAuthorisationForSection11 ∧
    a.establishmentHeadPriorWrittenAuthorisationForSection11 ∧
    a.ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11

/-- A REC-approved waiver or alternative consent format is recorded as a
research-ethics decision. It is not defined as constitutional informed
consent, nor as an amendment to the statutory wording of NHA s 71. -/
def Section12ExperimentConsentAssessment.ethicsConsentModificationRecorded
    (a : Section12ExperimentConsentAssessment) : Prop :=
  a.researchEthicsWaiverOfConsentApproved ∨
    a.alternativeConsentFormatApprovedByResearchEthicsCommittee


/-- Section 71(2) and (3) distinguish therapeutic from non-therapeutic
research involving a minor. The two statutory pathways must not be collapsed
into one generic parental-consent rule. -/
inductive Section71MinorResearchPurpose where
  | therapeutic
  | nonTherapeutic
  deriving DecidableEq, Repr

/-- Evidence record for the minor-specific statutory safeguards in NHA s 71.
The record separates the therapeutic best-interests condition from the
non-therapeutic ministerial-consent restrictions in s 71(3)(b). It is not a
factual finding or a claim that these are the only applicable legal rules. -/
structure Section71MinorResearchSafeguards where
  purpose : Section71MinorResearchPurpose
  prescribedMannerSatisfied : Prop
  bestInterestsOfMinorEstablished : Prop
  parentOrGuardianConsent : Prop
  minorCapableOfUnderstanding : Prop
  minorConsentIfCapable : Prop
  ministerialConsentGranted : Prop
  ministerialConsentAuthorityValid : Prop
  researchObjectivesCannotBeAchievedWithAdults : Prop
  likelySignificantImprovementAndSignificantBenefitForMinorOrOtherMinors : Prop
  consentReasonsConsistentWithPublicPolicy : Prop
  significantRiskToMinor : Prop
  someRiskToHealthOrWellbeing : Prop
  potentialBenefitSignificantlyOutweighsRisk : Prop

/-- Section 71(3)(b) restricts when ministerial consent may be given.
The conditions are cumulative: an adult alternative, insufficient scientific
prospect, public-policy incompatibility, significant risk, or an inadequately
outweighed risk each bars ministerial consent on the statutory wording. -/
def Section71MinorResearchSafeguards.ministerialConsentConditionsSatisfied
    (a : Section71MinorResearchSafeguards) : Prop :=
  a.researchObjectivesCannotBeAchievedWithAdults ∧
    a.likelySignificantImprovementAndSignificantBenefitForMinorOrOtherMinors ∧
    a.consentReasonsConsistentWithPublicPolicy ∧
    ¬ a.significantRiskToMinor ∧
    (¬ a.someRiskToHealthOrWellbeing ∨
      a.potentialBenefitSignificantlyOutweighsRisk)

/-- Statutory requirements recorded for the therapeutic minor pathway:
best interests, prescribed manner, parent/guardian consent and (where the
minor is capable of understanding) the minor's own consent. Ministerial
consent is not a requirement of s 71(2). -/
def Section71MinorResearchSafeguards.therapeuticPathwaySatisfied
    (a : Section71MinorResearchSafeguards) : Prop :=
  a.purpose = .therapeutic ∧
    a.bestInterestsOfMinorEstablished ∧
    a.prescribedMannerSatisfied ∧
    a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable)

/-- Statutory requirements recorded for the non-therapeutic minor pathway:
prescribed manner, ministerial consent (or validly delegated consent),
parent/guardian consent, and the minor's consent if capable, subject to the
ministerial non-consent restrictions in s 71(3)(b). -/
def Section71MinorResearchSafeguards.nonTherapeuticPathwaySatisfied
    (a : Section71MinorResearchSafeguards) : Prop :=
  a.purpose = .nonTherapeutic ∧
    a.prescribedMannerSatisfied ∧
    a.ministerialConsentGranted ∧
    a.ministerialConsentAuthorityValid ∧
    a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) ∧
    a.ministerialConsentConditionsSatisfied

/-- The disjunctive statutory pathway record. It does not make a ministerial
decision itself; it records the conditions against which that decision is
reviewed. -/
def Section71MinorResearchSafeguards.pathwayRequirementsSatisfied
    (a : Section71MinorResearchSafeguards) : Prop :=
  a.therapeuticPathwaySatisfied ∨ a.nonTherapeuticPathwaySatisfied

theorem section71_therapeutic_minor_pathway_requires_best_interests_parental_and_capable_minor_consent
    (a : Section71MinorResearchSafeguards)
    (h : a.therapeuticPathwaySatisfied) :
    a.bestInterestsOfMinorEstablished ∧ a.prescribedMannerSatisfied ∧
      a.parentOrGuardianConsent ∧
      (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) := by
  change a.purpose = .therapeutic ∧ a.bestInterestsOfMinorEstablished ∧
    a.prescribedMannerSatisfied ∧ a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) at h
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩

theorem section71_nontherapeutic_minor_pathway_requires_ministerial_and_parental_consent
    (a : Section71MinorResearchSafeguards)
    (h : a.nonTherapeuticPathwaySatisfied) :
    a.ministerialConsentGranted ∧ a.ministerialConsentAuthorityValid ∧
      a.parentOrGuardianConsent ∧
      (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) := by
  change a.purpose = .nonTherapeutic ∧ a.prescribedMannerSatisfied ∧
    a.ministerialConsentGranted ∧ a.ministerialConsentAuthorityValid ∧
    a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) ∧
    a.ministerialConsentConditionsSatisfied at h
  exact ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩

theorem section71_ministerial_consent_barred_where_adult_alternative_exists
    (a : Section71MinorResearchSafeguards)
    (h : a.nonTherapeuticPathwaySatisfied)
    (hAdultAlternative : ¬ a.researchObjectivesCannotBeAchievedWithAdults) :
    False := by
  change a.purpose = .nonTherapeutic ∧ a.prescribedMannerSatisfied ∧
    a.ministerialConsentGranted ∧ a.ministerialConsentAuthorityValid ∧
    a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) ∧
    a.ministerialConsentConditionsSatisfied at h
  rcases h with ⟨_, _, _, _, _, _, hConditions⟩
  exact hAdultAlternative hConditions.1

theorem section71_ministerial_consent_barred_by_significant_risk
    (a : Section71MinorResearchSafeguards)
    (h : a.nonTherapeuticPathwaySatisfied)
    (hSignificantRisk : a.significantRiskToMinor) :
    False := by
  change a.purpose = .nonTherapeutic ∧ a.prescribedMannerSatisfied ∧
    a.ministerialConsentGranted ∧ a.ministerialConsentAuthorityValid ∧
    a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) ∧
    a.ministerialConsentConditionsSatisfied at h
  rcases h with ⟨_, _, _, _, _, _, hConditions⟩
  exact hConditions.2.2.2.1 hSignificantRisk

theorem section71_therapeutic_and_nontherapeutic_pathways_are_distinct
    (a : Section71MinorResearchSafeguards) :
    ¬ (a.therapeuticPathwaySatisfied ∧
      a.nonTherapeuticPathwaySatisfied) := by
  intro h
  change (a.purpose = .therapeutic ∧ a.bestInterestsOfMinorEstablished ∧
    a.prescribedMannerSatisfied ∧ a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable)) ∧
    (a.purpose = .nonTherapeutic ∧ a.prescribedMannerSatisfied ∧
    a.ministerialConsentGranted ∧ a.ministerialConsentAuthorityValid ∧
    a.parentOrGuardianConsent ∧
    (a.minorCapableOfUnderstanding → a.minorConsentIfCapable) ∧
    a.ministerialConsentConditionsSatisfied) at h
  exact Section71MinorResearchPurpose.noConfusion (h.1.1.symm.trans h.2.1)


/-- GN R.719 regulation 4.1's additional minor-research risk routes. This
regulatory eligibility test is kept separate from the NHA s 71(2)/(3)
consent pathways and from ministerial permission. -/
inductive Section71RegulationMinorRiskRoute where
  | noMoreThanMinimalRisk
  | greaterThanMinimalWithProspectOfDirectBenefit
  | minorIncreaseOverMinimalWithoutDirectBenefit
  deriving DecidableEq, Repr

structure Section71RegulationMinorResearchEligibility where
  adultsNotAppropriateParticipants : Prop
  riskRoute : Section71RegulationMinorRiskRoute
  generalizableKnowledgeAboutConditionUnderStudy : Prop

def Section71RegulationMinorResearchEligibility.satisfiesRegulation4_1
    (a : Section71RegulationMinorResearchEligibility) : Prop :=
  a.adultsNotAppropriateParticipants ∧
    match a.riskRoute with
    | .noMoreThanMinimalRisk => True
    | .greaterThanMinimalWithProspectOfDirectBenefit => True
    | .minorIncreaseOverMinimalWithoutDirectBenefit =>
        a.generalizableKnowledgeAboutConditionUnderStudy

theorem section71_regulation4_1_requires_adults_not_appropriate
    (a : Section71RegulationMinorResearchEligibility)
    (h : a.satisfiesRegulation4_1) :
    a.adultsNotAppropriateParticipants :=
  h.1

theorem section71_regulation4_1_minor_increase_route_requires_condition_knowledge
    (a : Section71RegulationMinorResearchEligibility)
    (hRoute : a.riskRoute =
      .minorIncreaseOverMinimalWithoutDirectBenefit)
    (h : a.satisfiesRegulation4_1) :
    a.generalizableKnowledgeAboutConditionUnderStudy := by
  rcases h with ⟨_, hRisk⟩
  rw [hRoute] at hRisk
  exact hRisk

/-- Regulatory eligibility under R.719 reg 4.1 does not itself grant the
separate ministerial consent required by NHA s 71(3)(a)(ii) for
non-therapeutic minor research. -/
structure Section71MinorResearchRegulatoryAssessment where
  eligibility : Section71RegulationMinorResearchEligibility
  researchIsNonTherapeutic : Prop
  ministerialConsentGranted : Prop

theorem section71_regulation_eligibility_does_not_itself_grant_ministerial_consent :
    ∃ a : Section71MinorResearchRegulatoryAssessment,
      a.eligibility.satisfiesRegulation4_1 ∧
      a.researchIsNonTherapeutic ∧ ¬ a.ministerialConsentGranted := by
  refine ⟨{
    eligibility := {
      adultsNotAppropriateParticipants := True
      riskRoute := .minorIncreaseOverMinimalWithoutDirectBenefit
      generalizableKnowledgeAboutConditionUnderStudy := True
    }
    researchIsNonTherapeutic := True
    ministerialConsentGranted := False
  }, ?_⟩
  simp [Section71RegulationMinorResearchEligibility.satisfiesRegulation4_1]

-- Guidelines-based waivers and independent-choice recommendations are
-- recorded separately from statutory s 71 consent. The Guidelines describe
-- older adolescence (especially 16+) and minimal risk as contextual factors
-- ("especially" / "generally"), not categorical preconditions. A waiver of
-- written parental permission does not itself prove statutory consent.
structure Section71MinorGuidelineDeparture where
  olderAdolescent : Prop
  specialCircumstancesJustifyIndependentChoice : Prop
  minimalRiskResearch : Prop
  communityStakeholdersEngaged : Prop
  communityAcceptanceEvidenceSubmittedToREC : Prop
  RECApprovalRecorded : Prop
  RECDecisionAndProcessDocumented : Prop
  writtenParentalPermissionWaiverRecommendedOrApproved : Prop
  independentMinorChoiceRecorded : Prop
  statutoryParentOrGuardianConsentSatisfied : Prop
  statutoryMinorConsentIfCapableSatisfied : Prop

def Section71MinorGuidelineDeparture.independentChoiceWithoutRecordedParentConsent
    (a : Section71MinorGuidelineDeparture) : Prop :=
  a.independentMinorChoiceRecorded ∧
    ¬ a.statutoryParentOrGuardianConsentSatisfied

theorem section71_written_permission_waiver_does_not_entail_absence_of_parental_consent :
    ∃ a : Section71MinorGuidelineDeparture,
      a.writtenParentalPermissionWaiverRecommendedOrApproved ∧
      a.statutoryParentOrGuardianConsentSatisfied := by
  exact ⟨{
    olderAdolescent := True
    specialCircumstancesJustifyIndependentChoice := True
    minimalRiskResearch := True
    communityStakeholdersEngaged := True
    communityAcceptanceEvidenceSubmittedToREC := True
    RECApprovalRecorded := True
    RECDecisionAndProcessDocumented := True
    writtenParentalPermissionWaiverRecommendedOrApproved := True
    independentMinorChoiceRecorded := False
    statutoryParentOrGuardianConsentSatisfied := True
    statutoryMinorConsentIfCapableSatisfied := True
  }, trivial, trivial⟩

/-- A request is supported by special circumstances and evidenced
community engagement/support. Older age and minimal risk remain important
REC considerations, but the Guidelines phrase them as "especially" and
"generally", not as absolute categorical gates. -/
def Section71MinorGuidelineDeparture.guidelineIndependentChoiceRequestJustified
    (a : Section71MinorGuidelineDeparture) : Prop :=
  a.specialCircumstancesJustifyIndependentChoice ∧
    a.communityStakeholdersEngaged ∧
    a.communityAcceptanceEvidenceSubmittedToREC

def Section71MinorGuidelineDeparture.guidelineIndependentChoiceRouteRecorded
    (a : Section71MinorGuidelineDeparture) : Prop :=
  a.guidelineIndependentChoiceRequestJustified ∧
    a.RECApprovalRecorded ∧
    a.RECDecisionAndProcessDocumented ∧
    a.writtenParentalPermissionWaiverRecommendedOrApproved ∧
    a.independentMinorChoiceRecorded

-- This is a countermodel to the inference from a recorded guideline route
-- to satisfaction of the separate statutory parent/guardian-consent field.
-- It does not decide whether the guideline route is legally available under
-- NHA s 71 or another statutory power.
theorem section71_guideline_independent_choice_does_not_itself_establish_statutory_parental_consent :
    ∃ a : Section71MinorGuidelineDeparture,
      a.guidelineIndependentChoiceRouteRecorded ∧
      ¬ a.statutoryParentOrGuardianConsentSatisfied ∧
      a.statutoryMinorConsentIfCapableSatisfied := by
  refine ⟨{
    olderAdolescent := True
    specialCircumstancesJustifyIndependentChoice := True
    minimalRiskResearch := True
    communityStakeholdersEngaged := True
    communityAcceptanceEvidenceSubmittedToREC := True
    RECApprovalRecorded := True
    RECDecisionAndProcessDocumented := True
    writtenParentalPermissionWaiverRecommendedOrApproved := True
    independentMinorChoiceRecorded := True
    statutoryParentOrGuardianConsentSatisfied := False
    statutoryMinorConsentIfCapableSatisfied := True
  }, ?_⟩
  exact ⟨⟨⟨trivial, trivial, trivial⟩, trivial, trivial, trivial, trivial⟩, id, trivial⟩

-- A justified request does not oblige an REC to grant a waiver.
theorem section71_guideline_justified_independent_choice_request_does_not_guarantee_REC_approval :
    ∃ a : Section71MinorGuidelineDeparture,
      a.guidelineIndependentChoiceRequestJustified ∧
      ¬ a.RECApprovalRecorded := by
  refine ⟨{
    olderAdolescent := True
    specialCircumstancesJustifyIndependentChoice := True
    minimalRiskResearch := True
    communityStakeholdersEngaged := True
    communityAcceptanceEvidenceSubmittedToREC := True
    RECApprovalRecorded := False
    RECDecisionAndProcessDocumented := False
    writtenParentalPermissionWaiverRecommendedOrApproved := False
    independentMinorChoiceRecorded := False
    statutoryParentOrGuardianConsentSatisfied := True
    statutoryMinorConsentIfCapableSatisfied := True
  }, ?_⟩
  exact ⟨⟨trivial, trivial, trivial⟩, id⟩

-- Withdrawal from participation and withdrawal of permission to retain
-- stored human biological material/data are distinct consent decisions.
structure Section71GuidelineParticipationWithdrawal where
  participantWithdrawalRequested : Prop
  futureParticipationCeased : Prop
  withdrawalWithoutExplanation : Prop
  noPenaltyOrPrejudice : Prop

def Section71GuidelineParticipationWithdrawal.withdrawalRespectSatisfied
    (a : Section71GuidelineParticipationWithdrawal) : Prop :=
  a.participantWithdrawalRequested →
    a.futureParticipationCeased ∧
      a.withdrawalWithoutExplanation ∧ a.noPenaltyOrPrejudice

theorem section71_guideline_participation_withdrawal_requires_cessation_without_prejudice
    (a : Section71GuidelineParticipationWithdrawal)
    (h : a.withdrawalRespectSatisfied)
    (hRequested : a.participantWithdrawalRequested) :
    a.futureParticipationCeased ∧
      a.withdrawalWithoutExplanation ∧ a.noPenaltyOrPrejudice :=
  h hRequested

structure Section71GuidelineStorageWithdrawal where
  storageWithdrawalRequested : Prop
  withdrawalEffectFeasible : Prop
  samplesReturnedOrDestroyed : Prop
  dataReturnedOrDestroyed : Prop
  furtherUseCeased : Prop
  remainingHumanBiologicalMaterialReturnedOrDestroyed : Prop
  withdrawalLimitationsExplainedDuringConsent : Prop
  continuedDataRetentionHasIndependentLawfulBasis : Prop

def Section71GuidelineStorageWithdrawal.storageWithdrawalRespectSatisfied
    (a : Section71GuidelineStorageWithdrawal) : Prop :=
  a.storageWithdrawalRequested →
    a.furtherUseCeased ∧
      a.remainingHumanBiologicalMaterialReturnedOrDestroyed ∧
      (a.withdrawalEffectFeasible →
        a.samplesReturnedOrDestroyed ∧ a.dataReturnedOrDestroyed) ∧
      (¬ a.withdrawalEffectFeasible →
        a.withdrawalLimitationsExplainedDuringConsent ∧
          a.continuedDataRetentionHasIndependentLawfulBasis)

theorem section71_guideline_storage_withdrawal_always_stops_further_use_and_returns_remaining_material
    (a : Section71GuidelineStorageWithdrawal)
    (h : a.storageWithdrawalRespectSatisfied)
    (hRequested : a.storageWithdrawalRequested) :
    a.furtherUseCeased ∧ a.remainingHumanBiologicalMaterialReturnedOrDestroyed := by
  have hResult := h hRequested
  exact ⟨hResult.1, hResult.2.1⟩

theorem section71_guideline_feasible_storage_withdrawal_returns_or_destroys_samples_and_data
    (a : Section71GuidelineStorageWithdrawal)
    (h : a.storageWithdrawalRespectSatisfied)
    (hRequested : a.storageWithdrawalRequested)
    (hFeasible : a.withdrawalEffectFeasible) :
    a.samplesReturnedOrDestroyed ∧ a.dataReturnedOrDestroyed := by
  have hResult := h hRequested
  exact hResult.2.2.1 hFeasible

theorem section71_guideline_infeasible_data_withdrawal_requires_disclosed_limits_and_lawful_retention
    (a : Section71GuidelineStorageWithdrawal)
    (h : a.storageWithdrawalRespectSatisfied)
    (hRequested : a.storageWithdrawalRequested)
    (hInfeasible : ¬ a.withdrawalEffectFeasible) :
    a.withdrawalLimitationsExplainedDuringConsent ∧
      a.continuedDataRetentionHasIndependentLawfulBasis := by
  have hResult := h hRequested
  exact hResult.2.2.2 hInfeasible

/-- POPIA s 35(1)(d) provides a conditional legal basis for processing
children's personal information for historical, statistical or research
purposes. It is a data-processing authorisation, not permission for the
child to participate in research under NHA s 71. -/
structure Section35ChildResearchDataProcessing where
  researchPurpose : Prop
  purposeServesPublicInterest : Prop
  processingNecessaryForPurpose : Prop
  obtainingConsentImpossibleOrDisproportionate : Prop
  sufficientGuaranteesAgainstDisproportionatePrivacyImpact : Prop
  nhaSection71ParentOrGuardianConsentSatisfied : Prop

def Section35ChildResearchDataProcessing.authorisedBySection35_1_d
    (a : Section35ChildResearchDataProcessing) : Prop :=
  a.researchPurpose ∧
    ((a.purposeServesPublicInterest ∧ a.processingNecessaryForPurpose) ∨
      (a.obtainingConsentImpossibleOrDisproportionate ∧
        a.sufficientGuaranteesAgainstDisproportionatePrivacyImpact))

/-- A POPIA s 35(1)(d) data-processing basis can be satisfied while the
separate NHA s 71 parent/guardian-consent requirement remains unsatisfied.
The model deliberately does not infer participation consent from data
processing authority. -/
theorem section35_child_research_data_processing_basis_does_not_supply_nha_parental_consent :
    ∃ a : Section35ChildResearchDataProcessing,
      a.authorisedBySection35_1_d ∧
      ¬ a.nhaSection71ParentOrGuardianConsentSatisfied := by
  refine ⟨{
    researchPurpose := True
    purposeServesPublicInterest := True
    processingNecessaryForPurpose := True
    obtainingConsentImpossibleOrDisproportionate := False
    sufficientGuaranteesAgainstDisproportionatePrivacyImpact := False
    nhaSection71ParentOrGuardianConsentSatisfied := False
  }, ?_⟩
  exact ⟨⟨trivial, Or.inl ⟨trivial, trivial⟩⟩, id⟩


/-- POPIA s 27(1)(d) separately authorises qualifying research processing
of special personal information. Health information is a special category
under s 26(a). -/
structure Section27SpecialPersonalInformationResearchProcessing where
  researchPurpose : Prop
  purposeServesPublicInterest : Prop
  processingNecessaryForPurpose : Prop
  obtainingConsentImpossibleOrDisproportionate : Prop
  sufficientGuaranteesAgainstDisproportionatePrivacyImpact : Prop

def Section27SpecialPersonalInformationResearchProcessing.authorisedBySection27_1_d
    (a : Section27SpecialPersonalInformationResearchProcessing) : Prop :=
  a.researchPurpose ∧
    ((a.purposeServesPublicInterest ∧ a.processingNecessaryForPurpose) ∨
      (a.obtainingConsentImpossibleOrDisproportionate ∧
        a.sufficientGuaranteesAgainstDisproportionatePrivacyImpact))

/-- POPIA s 27(2) is a separate Regulator-authorisation route. The model
requires an application by the responsible party, public interest, appropriate
safeguards, authorisation by Gazette notice, and compliance with any reasonable
conditions the Regulator actually imposes. -/
structure Section27SpecialPersonalInformationRegulatorAuthorisation where
  applicationMadeByResponsibleParty : Prop
  processingInPublicInterest : Prop
  appropriateSafeguardsInPlace : Prop
  authorisationNoticePublishedInGazette : Prop
  regulatorAuthorisationGranted : Prop
  reasonableConditionsImposed : Prop
  imposedConditionsSatisfied : Prop

def Section27SpecialPersonalInformationRegulatorAuthorisation.satisfied
    (a : Section27SpecialPersonalInformationRegulatorAuthorisation) : Prop :=
  a.applicationMadeByResponsibleParty ∧
    a.processingInPublicInterest ∧
    a.appropriateSafeguardsInPlace ∧
    a.authorisationNoticePublishedInGazette ∧
    a.regulatorAuthorisationGranted ∧
    (a.reasonableConditionsImposed → a.imposedConditionsSatisfied)

/-- POPIA s 35(2) supplies a distinct Regulator-authorisation route for child
personal information. Section 35(3) conditions are represented conditionally:
they bind where the Regulator imposes them, rather than being treated as
automatic requirements in every authorisation. -/
structure Section35ChildDataRegulatorAuthorisation where
  applicationMadeByResponsibleParty : Prop
  processingInPublicInterest : Prop
  appropriateSafeguardsInPlace : Prop
  authorisationNoticePublishedInGazette : Prop
  regulatorAuthorisationGranted : Prop
  reasonableConditionsImposed : Prop
  imposedConditionsSatisfied : Prop

def Section35ChildDataRegulatorAuthorisation.satisfied
    (a : Section35ChildDataRegulatorAuthorisation) : Prop :=
  a.applicationMadeByResponsibleParty ∧
    a.processingInPublicInterest ∧
    a.appropriateSafeguardsInPlace ∧
    a.authorisationNoticePublishedInGazette ∧
    a.regulatorAuthorisationGranted ∧
    (a.reasonableConditionsImposed → a.imposedConditionsSatisfied)

/-- For a child's special personal information, s 4(5) requires both regimes.
For the research routes modelled here, each regime may be met through its
general research authorisation or its separate s 27(2)/s 35(2) Regulator
authorisation. The ordinary Chapter 3 conditions remain independently
applicable under s 4(5). -/
structure Section4_5ChildSpecialPersonalInformationResearchRoutes where
  section27GeneralResearchBasis : Prop
  section27RegulatorAuthorisation : Section27SpecialPersonalInformationRegulatorAuthorisation
  section35GeneralResearchBasis : Prop
  section35RegulatorAuthorisation : Section35ChildDataRegulatorAuthorisation

def Section4_5ChildSpecialPersonalInformationResearchRoutes.satisfied
    (a : Section4_5ChildSpecialPersonalInformationResearchRoutes) : Prop :=
  (a.section27GeneralResearchBasis ∨ a.section27RegulatorAuthorisation.satisfied) ∧
    (a.section35GeneralResearchBasis ∨ a.section35RegulatorAuthorisation.satisfied)

theorem section4_5_child_special_personal_information_regulator_routes_require_both_regimes
    (a : Section4_5ChildSpecialPersonalInformationResearchRoutes)
    (h : a.satisfied) :
    (a.section27GeneralResearchBasis ∨ a.section27RegulatorAuthorisation.satisfied) ∧
      (a.section35GeneralResearchBasis ∨ a.section35RegulatorAuthorisation.satisfied) :=
  h

theorem section27_regulator_authorisation_requires_gazette_notice_and_safeguards
    (a : Section27SpecialPersonalInformationRegulatorAuthorisation)
    (h : a.satisfied) :
    a.authorisationNoticePublishedInGazette ∧ a.appropriateSafeguardsInPlace :=
  ⟨h.2.2.2.1, h.2.2.1⟩

theorem section35_regulator_authorisation_requires_gazette_notice_and_safeguards
    (a : Section35ChildDataRegulatorAuthorisation)
    (h : a.satisfied) :
    a.authorisationNoticePublishedInGazette ∧ a.appropriateSafeguardsInPlace :=
  ⟨h.2.2.2.1, h.2.2.1⟩

/-- POPIA s 4(5) requires both the section 27 and section 35 regimes when the
child's data is also special personal information. The Chapter 3 processing
conditions remain applicable, subject to the Act's other provisions. -/
structure Section4_5ChildSpecialPersonalInformationResearchException where
  section27ResearchException : Section27SpecialPersonalInformationResearchProcessing
  section35ResearchException : Section35ChildResearchDataProcessing

def Section4_5ChildSpecialPersonalInformationResearchException.researchExceptionSatisfied
    (a : Section4_5ChildSpecialPersonalInformationResearchException) : Prop :=
  a.section27ResearchException.authorisedBySection27_1_d ∧
    a.section35ResearchException.authorisedBySection35_1_d

theorem section4_5_child_special_personal_information_research_exception_requires_both_section27_and_section35_research_bases
    (a : Section4_5ChildSpecialPersonalInformationResearchException)
    (h : a.researchExceptionSatisfied) :
    a.section27ResearchException.authorisedBySection27_1_d ∧
      a.section35ResearchException.authorisedBySection35_1_d :=
  h

/-- A section 35 child-data research basis alone does not satisfy s 4(5) for
a child's special personal information: the separate s 27 route is absent. -/
theorem section35_child_research_exception_alone_does_not_authorise_child_special_personal_information :
    ∃ a : Section4_5ChildSpecialPersonalInformationResearchException,
      a.section35ResearchException.authorisedBySection35_1_d ∧
      ¬ a.section27ResearchException.authorisedBySection27_1_d ∧
      ¬ a.researchExceptionSatisfied := by
  refine ⟨{
    section27ResearchException := {
      researchPurpose := True
      purposeServesPublicInterest := False
      processingNecessaryForPurpose := False
      obtainingConsentImpossibleOrDisproportionate := False
      sufficientGuaranteesAgainstDisproportionatePrivacyImpact := False
    }
    section35ResearchException := {
      researchPurpose := True
      purposeServesPublicInterest := True
      processingNecessaryForPurpose := True
      obtainingConsentImpossibleOrDisproportionate := False
      sufficientGuaranteesAgainstDisproportionatePrivacyImpact := False
      nhaSection71ParentOrGuardianConsentSatisfied := False
    }
  }, ?_⟩
  simp [Section4_5ChildSpecialPersonalInformationResearchException.researchExceptionSatisfied,
    Section27SpecialPersonalInformationResearchProcessing.authorisedBySection27_1_d,
    Section35ChildResearchDataProcessing.authorisedBySection35_1_d]

theorem section12_2c_prohibition_requires_experiment_and_absence_of_informed_consent
    (a : Section12ExperimentConsentAssessment)
    (h : a.constitutionalProhibitionEngaged) :
    a.livingPersonSubject ∧ a.medicalOrScientificExperiment ∧
      a.personSubjectedToExperiment ∧ ¬ a.informedConsentObtained := by
  change a.livingPersonSubject ∧ a.medicalOrScientificExperiment ∧
    a.personSubjectedToExperiment ∧ ¬ a.informedConsentObtained at h
  exact h

theorem section12_2c_medical_treatment_without_experiment_is_not_enough :
    ∃ a : Section12ExperimentConsentAssessment,
      a.livingPersonSubject ∧ ¬ a.medicalOrScientificExperiment ∧
      a.personSubjectedToExperiment ∧ ¬ a.informedConsentObtained ∧
      ¬ a.constitutionalProhibitionEngaged := by
  refine ⟨{
    livingPersonSubject := True
    medicalOrScientificExperiment := False
    personSubjectedToExperiment := True
    informedConsentObtained := False
    consentSpecificToExperiment := False
    consentVoluntarinessAssessed := True
    participantUnderstandingAssessed := True
    capacityOrRepresentationRouteAssessed := True
    objectsOfResearchOrExperimentDisclosed := False
    possiblePositiveHealthConsequencesDisclosed := False
    possibleNegativeHealthConsequencesDisclosed := False
    writtenConsentRecorded := False
    prescribedResearchMannerSatisfied := False
    researchEthicsApprovalWhereRequired := False
    minorSafeguardsSatisfiedWhereApplicable := True
    participantIsMinor := False
    researchIsTherapeuticForMinor := False
    parentOrGuardianConsent := False
    minorConsentIfCapable := False
    ministerialConsentForNonTherapeuticMinorResearch := False
    experimentalPurposeHealthServiceAtHealthEstablishment := False
    userPriorWrittenAuthorisationForSection11 := False
    treatingProviderPriorWrittenAuthorisationForSection11 := False
    establishmentHeadPriorWrittenAuthorisationForSection11 := False
    ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11 := False
    researchEthicsWaiverOfConsentApproved := False
    alternativeConsentFormatApprovedByResearchEthicsCommittee := False
  }, ?_⟩
  simp [Section12ExperimentConsentAssessment.constitutionalProhibitionEngaged]

theorem section12_2c_ethics_approval_does_not_substitute_for_informed_consent :
    ∃ a : Section12ExperimentConsentAssessment,
      a.researchEthicsApprovalWhereRequired ∧
      a.constitutionalProhibitionEngaged := by
  refine ⟨{
    livingPersonSubject := True
    medicalOrScientificExperiment := True
    personSubjectedToExperiment := True
    informedConsentObtained := False
    consentSpecificToExperiment := False
    consentVoluntarinessAssessed := True
    participantUnderstandingAssessed := False
    capacityOrRepresentationRouteAssessed := True
    objectsOfResearchOrExperimentDisclosed := False
    possiblePositiveHealthConsequencesDisclosed := False
    possibleNegativeHealthConsequencesDisclosed := False
    writtenConsentRecorded := False
    prescribedResearchMannerSatisfied := True
    researchEthicsApprovalWhereRequired := True
    minorSafeguardsSatisfiedWhereApplicable := True
    participantIsMinor := False
    researchIsTherapeuticForMinor := False
    parentOrGuardianConsent := False
    minorConsentIfCapable := False
    ministerialConsentForNonTherapeuticMinorResearch := False
    experimentalPurposeHealthServiceAtHealthEstablishment := False
    userPriorWrittenAuthorisationForSection11 := False
    treatingProviderPriorWrittenAuthorisationForSection11 := False
    establishmentHeadPriorWrittenAuthorisationForSection11 := False
    ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11 := False
    researchEthicsWaiverOfConsentApproved := False
    alternativeConsentFormatApprovedByResearchEthicsCommittee := False
  }, ?_⟩
  simp [Section12ExperimentConsentAssessment.constitutionalProhibitionEngaged]

theorem section12_2c_written_form_alone_does_not_establish_disclosure :
    ∃ a : Section12ExperimentConsentAssessment,
      a.writtenConsentRecorded ∧
      ¬ a.objectsOfResearchOrExperimentDisclosed ∧
      ¬ a.consentQualityEvidenceRecorded := by
  refine ⟨{
    livingPersonSubject := True
    medicalOrScientificExperiment := True
    personSubjectedToExperiment := True
    informedConsentObtained := True
    consentSpecificToExperiment := True
    consentVoluntarinessAssessed := True
    participantUnderstandingAssessed := True
    capacityOrRepresentationRouteAssessed := True
    objectsOfResearchOrExperimentDisclosed := False
    possiblePositiveHealthConsequencesDisclosed := True
    possibleNegativeHealthConsequencesDisclosed := True
    writtenConsentRecorded := True
    prescribedResearchMannerSatisfied := True
    researchEthicsApprovalWhereRequired := True
    minorSafeguardsSatisfiedWhereApplicable := True
    participantIsMinor := False
    researchIsTherapeuticForMinor := False
    parentOrGuardianConsent := False
    minorConsentIfCapable := False
    ministerialConsentForNonTherapeuticMinorResearch := False
    experimentalPurposeHealthServiceAtHealthEstablishment := False
    userPriorWrittenAuthorisationForSection11 := False
    treatingProviderPriorWrittenAuthorisationForSection11 := False
    establishmentHeadPriorWrittenAuthorisationForSection11 := False
    ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11 := False
    researchEthicsWaiverOfConsentApproved := False
    alternativeConsentFormatApprovedByResearchEthicsCommittee := False
  }, ?_⟩
  simp [Section12ExperimentConsentAssessment.consentQualityEvidenceRecorded]

theorem section12_2c_ethics_waiver_is_not_itself_constitutional_consent :
    ∃ a : Section12ExperimentConsentAssessment,
      a.researchEthicsWaiverOfConsentApproved ∧
      a.constitutionalProhibitionEngaged := by
  refine ⟨{
    livingPersonSubject := True
    medicalOrScientificExperiment := True
    personSubjectedToExperiment := True
    informedConsentObtained := False
    consentSpecificToExperiment := False
    consentVoluntarinessAssessed := True
    participantUnderstandingAssessed := False
    capacityOrRepresentationRouteAssessed := True
    objectsOfResearchOrExperimentDisclosed := False
    possiblePositiveHealthConsequencesDisclosed := False
    possibleNegativeHealthConsequencesDisclosed := False
    writtenConsentRecorded := False
    prescribedResearchMannerSatisfied := False
    researchEthicsApprovalWhereRequired := True
    minorSafeguardsSatisfiedWhereApplicable := True
    participantIsMinor := False
    researchIsTherapeuticForMinor := False
    parentOrGuardianConsent := False
    minorConsentIfCapable := False
    ministerialConsentForNonTherapeuticMinorResearch := False
    experimentalPurposeHealthServiceAtHealthEstablishment := False
    userPriorWrittenAuthorisationForSection11 := False
    treatingProviderPriorWrittenAuthorisationForSection11 := False
    establishmentHeadPriorWrittenAuthorisationForSection11 := False
    ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11 := False
    researchEthicsWaiverOfConsentApproved := True
    alternativeConsentFormatApprovedByResearchEthicsCommittee := False
  }, ?_⟩
  simp [Section12ExperimentConsentAssessment.constitutionalProhibitionEngaged]

theorem section12_2c_section11_authorisation_does_not_replace_section71_consent :
    ∃ a : Section12ExperimentConsentAssessment,
      a.section11AuthorisationRecorded ∧
      ¬ a.writtenConsentRecorded ∧
      ¬ a.section71CoreRequirementsRecorded := by
  refine ⟨{
    livingPersonSubject := True
    medicalOrScientificExperiment := True
    personSubjectedToExperiment := True
    informedConsentObtained := False
    consentSpecificToExperiment := False
    consentVoluntarinessAssessed := True
    participantUnderstandingAssessed := False
    capacityOrRepresentationRouteAssessed := True
    objectsOfResearchOrExperimentDisclosed := False
    possiblePositiveHealthConsequencesDisclosed := False
    possibleNegativeHealthConsequencesDisclosed := False
    writtenConsentRecorded := False
    prescribedResearchMannerSatisfied := True
    researchEthicsApprovalWhereRequired := True
    minorSafeguardsSatisfiedWhereApplicable := True
    participantIsMinor := False
    researchIsTherapeuticForMinor := False
    parentOrGuardianConsent := False
    minorConsentIfCapable := False
    ministerialConsentForNonTherapeuticMinorResearch := False
    experimentalPurposeHealthServiceAtHealthEstablishment := True
    userPriorWrittenAuthorisationForSection11 := True
    treatingProviderPriorWrittenAuthorisationForSection11 := True
    establishmentHeadPriorWrittenAuthorisationForSection11 := True
    ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11 := True
    researchEthicsWaiverOfConsentApproved := False
    alternativeConsentFormatApprovedByResearchEthicsCommittee := False
  }, ?_⟩
  simp [Section12ExperimentConsentAssessment.section11AuthorisationRecorded,
    Section12ExperimentConsentAssessment.section71CoreRequirementsRecorded]

theorem section12_2c_section71_requirements_are_separately_recorded :
    ∃ a : Section12ExperimentConsentAssessment,
      a.section71CoreRequirementsRecorded ∧
      a.researchGovernanceRecorded ∧
      a.informedConsentObtained := by
  refine ⟨{
    livingPersonSubject := True
    medicalOrScientificExperiment := True
    personSubjectedToExperiment := True
    informedConsentObtained := True
    consentSpecificToExperiment := True
    consentVoluntarinessAssessed := True
    participantUnderstandingAssessed := True
    capacityOrRepresentationRouteAssessed := True
    objectsOfResearchOrExperimentDisclosed := True
    possiblePositiveHealthConsequencesDisclosed := True
    possibleNegativeHealthConsequencesDisclosed := True
    writtenConsentRecorded := True
    prescribedResearchMannerSatisfied := True
    researchEthicsApprovalWhereRequired := True
    minorSafeguardsSatisfiedWhereApplicable := True
    participantIsMinor := False
    researchIsTherapeuticForMinor := False
    parentOrGuardianConsent := False
    minorConsentIfCapable := False
    ministerialConsentForNonTherapeuticMinorResearch := False
    experimentalPurposeHealthServiceAtHealthEstablishment := False
    userPriorWrittenAuthorisationForSection11 := False
    treatingProviderPriorWrittenAuthorisationForSection11 := False
    establishmentHeadPriorWrittenAuthorisationForSection11 := False
    ethicsCommitteeOrDelegatePriorWrittenAuthorisationForSection11 := False
    researchEthicsWaiverOfConsentApproved := False
    alternativeConsentFormatApprovedByResearchEthicsCommittee := False
  }, ?_⟩
  simp [Section12ExperimentConsentAssessment.section71CoreRequirementsRecorded,
    Section12ExperimentConsentAssessment.researchGovernanceRecorded]

theorem section12_preserves_distinct_subsection_groups :
    section12FreedomSecurityProtections.length = 5 ∧
    section12IntegrityGuarantees.length = 3 := by
  exact ⟨rfl, rfl⟩

/-- The section 37(5) table protects three specific section 12 extents:
section 12(1)(d), 12(1)(e), and 12(2)(c). This mapping deliberately does
not mark all of section 12, or every listed section 12 guarantee, as
non-derogable. -/
def FreedomSecurityProtection.nonDerogableExtent :
    FreedomSecurityProtection → Option NonDerogableExtent
  | .noTorture => some .section12Subsection1ParagraphD
  | .noCruelInhumanOrDegradingTreatmentOrPunishment =>
      some .section12Subsection1ParagraphE
  | _ => none

def BodilyIntegrityGuarantee.nonDerogableExtent :
    BodilyIntegrityGuarantee → Option NonDerogableExtent
  | .noExperimentWithoutInformedConsent =>
      some .section12Subsection2ParagraphC
  | _ => none

def section12NonDerogableExtents : List NonDerogableExtent :=
  [ .section12Subsection1ParagraphD
  , .section12Subsection1ParagraphE
  , .section12Subsection2ParagraphC
  ]

theorem section12_non_derogable_extent_catalogue_has_three_entries :
    section12NonDerogableExtents.length = 3 := by rfl

theorem section12_non_derogable_extent_catalogue_is_duplicate_free :
    section12NonDerogableExtents.Nodup := by decide

/-- Every section 12(1) component marked non-derogable maps to exactly the
section 37(5) table extent; the other three components map to none. -/
theorem section12_freedom_security_non_derogable_mapping_is_exact :
    section12FreedomSecurityProtections.filterMap
      FreedomSecurityProtection.nonDerogableExtent =
        [ .section12Subsection1ParagraphD
        , .section12Subsection1ParagraphE ] := by
  decide

/-- Only section 12(2)(c), not the reproductive-decision or bodily-control
guarantees, is listed as a non-derogable section 12 extent. -/
theorem section12_integrity_non_derogable_mapping_is_exact :
    section12IntegrityGuarantees.filterMap
      BodilyIntegrityGuarantee.nonDerogableExtent =
        [ .section12Subsection2ParagraphC ] := by
  decide

/-- Each mapped section 12 extent is present in the section 37(5) protected
extent register. -/
theorem section12_non_derogable_extents_are_section37_protected :
    ∀ extent ∈ section12NonDerogableExtents,
      extent ∈ section37ProtectedExtents := by
  decide


/-- Ontology: `ZA-CONST:Prohibition` and `ZA-CONST:LegalNorm`. Section 13 keeps slavery, servitude and forced labour distinct. -/
inductive Section13Prohibition where
  | slavery
  | servitude
  | forcedLabour
  deriving DecidableEq, Repr

def section13Prohibitions : List Section13Prohibition :=
  [ .slavery, .servitude, .forcedLabour ]

theorem section13_has_three_distinct_prohibition_categories :
    section13Prohibitions.length = 3 := by rfl

/-- Section 13's universal prohibition is represented as three separate
person-level protections. The predicates preserve the constitutional
categories without supplying judicial or statutory definitions for them. -/
structure Section13UniversalProhibitions (Person : Type) where
  notSubjectedToSlavery : Person → Prop
  notSubjectedToServitude : Person → Prop
  notSubjectedToForcedLabour : Person → Prop
  noOneIsSubjectedToSlavery : ∀ person, notSubjectedToSlavery person
  noOneIsSubjectedToServitude : ∀ person, notSubjectedToServitude person
  noOneIsSubjectedToForcedLabour : ∀ person, notSubjectedToForcedLabour person

/-- Link each of the three source categories to its universal person-level
prohibition. This mapping preserves the distinct categories without
attempting to define their legal boundaries. -/
def Section13UniversalProhibitions.includedProhibition
    {Person : Type} (r : Section13UniversalProhibitions Person) :
    Section13Prohibition → Person → Prop
  | .slavery => r.notSubjectedToSlavery
  | .servitude => r.notSubjectedToServitude
  | .forcedLabour => r.notSubjectedToForcedLabour

theorem section13_every_included_prohibition_is_universal
    {Person : Type} (r : Section13UniversalProhibitions Person) :
    ∀ prohibition person, r.includedProhibition prohibition person := by
  intro prohibition person
  cases prohibition with
  | slavery => exact r.noOneIsSubjectedToSlavery person
  | servitude => exact r.noOneIsSubjectedToServitude person
  | forcedLabour => exact r.noOneIsSubjectedToForcedLabour person

theorem section13_prohibition_catalogue_is_duplicate_free :
    section13Prohibitions.Nodup := by
  decide

theorem section13_every_prohibition_constructor_is_listed :
    ∀ prohibition : Section13Prohibition,
      prohibition ∈ section13Prohibitions := by
  intro prohibition
  cases prohibition <;> simp [section13Prohibitions]

theorem section13_no_one_is_subject_to_slavery
    {Person : Type} (r : Section13UniversalProhibitions Person)
    (person : Person) : r.notSubjectedToSlavery person :=
  r.noOneIsSubjectedToSlavery person

theorem section13_no_one_is_subject_to_servitude
    {Person : Type} (r : Section13UniversalProhibitions Person)
    (person : Person) : r.notSubjectedToServitude person :=
  r.noOneIsSubjectedToServitude person

theorem section13_no_one_is_subject_to_forced_labour
    {Person : Type} (r : Section13UniversalProhibitions Person)
    (person : Person) : r.notSubjectedToForcedLabour person :=
  r.noOneIsSubjectedToForcedLabour person

/-- Section 37(5)(c) protects the slavery and servitude extents of section 13
from emergency derogation. Forced labour is deliberately not included in this
specific protected-extent mapping. This is a precise transcription of the
constitutional table, not a conclusion that forced labour is otherwise
unregulated or automatically derogable in every legal setting. -/
def Section13Prohibition.nonDerogableExtent :
    Section13Prohibition → Option NonDerogableExtent
  | .slavery => some .section13Slavery
  | .servitude => some .section13Servitude
  | .forcedLabour => none

def section13NonDerogableExtents : List NonDerogableExtent :=
  [ .section13Slavery, .section13Servitude ]

theorem section13_non_derogable_mapping_is_exact :
    Section13Prohibition.slavery.nonDerogableExtent =
        some .section13Slavery ∧
    Section13Prohibition.servitude.nonDerogableExtent =
        some .section13Servitude ∧
    Section13Prohibition.forcedLabour.nonDerogableExtent = none := by
  exact ⟨rfl, rfl, rfl⟩

theorem section13_non_derogable_extents_have_two_distinct_entries :
    section13NonDerogableExtents.length = 2 ∧
    section13NonDerogableExtents.Nodup := by
  exact ⟨by rfl, by decide⟩

theorem section13_non_derogable_extents_are_section37_protected :
    ∀ extent ∈ section13NonDerogableExtents,
      extent ∈ section37ProtectedExtents := by
  decide

theorem section13_forced_labour_has_no_section37_5_non_derogable_mapping :
    Section13Prohibition.forcedLabour.nonDerogableExtent = none := by
  rfl

/-- Ontology: `ZA-CONST:Assessment` and `ZA-CONST:Evidence`. -/
structure Section13ProhibitionClaim where
  prohibition : Section13Prohibition
  personIsSubjectedToProhibitedCondition : Prop

def Section13ProhibitionClaim.violation
    (c : Section13ProhibitionClaim) : Prop :=
  c.personIsSubjectedToProhibitedCondition

/-- Section 17 protects each listed form of peaceful and unarmed activity
independently; a person need not engage in all four forms at once. -/
inductive AssemblyActivity where
  | assemble
  | demonstrate
  | picket
  | presentPetitions
  deriving DecidableEq, Repr

def section17Activities : List AssemblyActivity :=
  [ .assemble, .demonstrate, .picket, .presentPetitions ]

theorem section17_has_four_protected_activities :
    section17Activities.length = 4 := by rfl

theorem section17_activity_catalogue_is_duplicate_free :
    section17Activities.Nodup := by
  decide

theorem section17_every_activity_constructor_is_listed :
    ∀ activity : AssemblyActivity, activity ∈ section17Activities := by
  intro activity
  cases activity <;> simp [section17Activities]

structure AssemblyRight where
  peaceful : Prop
  unarmed : Prop
  activity : AssemblyActivity

def AssemblyRight.withinSection17 (r : AssemblyRight) : Prop :=
  r.peaceful ∧ r.unarmed

/-- Section 17's universal holder and its four alternative activities.
The entitlement is indexed by one selected activity; peacefulness and
being unarmed are cumulative conditions on that exercise, not a demand
that a person undertake all four activities together. -/
structure Section17UniversalAssemblyEntitlement (Person : Type) where
  entitlement : Person → AssemblyRight → Prop
  universalWhenPeacefulAndUnarmed :
    ∀ person conditions,
      AssemblyRight.withinSection17 conditions →
      entitlement person conditions

theorem section17_every_person_has_each_activity
    {Person : Type} (right : Section17UniversalAssemblyEntitlement Person) :
    ∀ person conditions,
      AssemblyRight.withinSection17 conditions →
      right.entitlement person conditions :=
  right.universalWhenPeacefulAndUnarmed

theorem section17_activity_is_individually_selectable
    {Person : Type} (right : Section17UniversalAssemblyEntitlement Person)
    (person : Person) (conditions : AssemblyRight)
    (within : AssemblyRight.withinSection17 conditions) :
    right.entitlement person conditions :=
  right.universalWhenPeacefulAndUnarmed person conditions within


/-! ## Section 17 and section 36: peaceful and unarmed assembly

The peaceful-and-unarmed conditions define the constitutional exercise
represented by section 17. They are not themselves replaced by a section 36
assessment. Where a prima facie interference with an exercise within those
conditions is established, the general limitation assessment is separately
required. -/

structure Section17AssemblyLimitationAssessment where
  primaFacieProtectedAssemblyInterference : Prop
  section36Assessment : SouthAfricaConstitution.Rights.LimitationAssessment

def Section17AssemblyLimitationAssessment.constitutionallyPermitted
    (a : Section17AssemblyLimitationAssessment) : Prop :=
  ¬ a.primaFacieProtectedAssemblyInterference ∨
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section17_protected_assembly_interference_requires_section36_justification
    (a : Section17AssemblyLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hInterference : a.primaFacieProtectedAssemblyInterference) :
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoInterference | hJustified
  · exact False.elim (hNoInterference hInterference)
  · exact hJustified

theorem section17_no_protected_assembly_interference_needs_no_section36_justification
    (a : Section17AssemblyLimitationAssessment)
    (hNoInterference : ¬ a.primaFacieProtectedAssemblyInterference) :
    a.constitutionallyPermitted :=
  Or.inl hNoInterference

/-- Section 19(1): the citizen's political-choice right and its four
separately represented source alternatives. Participation in a party's
activities and recruiting its members are independent alternatives within
paragraph (b), not a single cumulative requirement. -/
inductive PoliticalChoiceActivity where
  | formPoliticalParty
  | participateInPoliticalPartyActivities
  | recruitMembersForPoliticalParty
  | campaignForPartyOrCause
  deriving DecidableEq, Repr

def section19PoliticalChoiceActivities : List PoliticalChoiceActivity :=
  [ .formPoliticalParty, .participateInPoliticalPartyActivities
  , .recruitMembersForPoliticalParty, .campaignForPartyOrCause ]

theorem section19_has_four_distinct_political_choice_alternatives :
    section19PoliticalChoiceActivities.length = 4 ∧
    section19PoliticalChoiceActivities.Nodup := by decide

theorem section19_political_choice_catalogue_is_duplicate_free :
    section19PoliticalChoiceActivities.Nodup := by
  exact section19_has_four_distinct_political_choice_alternatives.2

theorem section19_every_political_choice_constructor_is_listed :
    ∀ activity : PoliticalChoiceActivity,
      activity ∈ section19PoliticalChoiceActivities := by
  intro activity
  cases activity <;> simp [section19PoliticalChoiceActivities]

/-- The umbrella right named in section 19(1). -/
inductive Section19PoliticalChoiceRight where
  | politicalChoice
  deriving DecidableEq, Repr

/-- Each listed political-choice activity is a component of the general
freedom to make political choices. -/
def PoliticalChoiceActivity.parentRight
    (_activity : PoliticalChoiceActivity) : Section19PoliticalChoiceRight :=
  .politicalChoice

/-- Section 19(1): every citizen has the general freedom of political choice
and each of the four separately represented activity entitlements. -/
structure Section19PoliticalChoiceEntitlement (Person : Type) where
  citizen : Person → Prop
  freeToMakePoliticalChoices : Person → Prop
  mayFormPoliticalParty : Person → Prop
  mayParticipateInPoliticalPartyActivities : Person → Prop
  mayRecruitMembersForPoliticalParty : Person → Prop
  mayCampaignForPoliticalPartyOrCause : Person → Prop

/-- Resolve each activity catalogue constructor to its corresponding
person-indexed entitlement. -/
def Section19PoliticalChoiceEntitlement.includedActivity
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person) :
    PoliticalChoiceActivity → Person → Prop
  | .formPoliticalParty => r.mayFormPoliticalParty
  | .participateInPoliticalPartyActivities => r.mayParticipateInPoliticalPartyActivities
  | .recruitMembersForPoliticalParty => r.mayRecruitMembersForPoliticalParty
  | .campaignForPartyOrCause => r.mayCampaignForPoliticalPartyOrCause

theorem section19_all_listed_activities_belong_to_political_choice :
    ∀ activity ∈ section19PoliticalChoiceActivities,
      activity.parentRight = .politicalChoice := by
  intro activity _membership
  cases activity <;> rfl

def Section19PoliticalChoiceEntitlement.guaranteed
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person) : Prop :=
  ∀ person, r.citizen person →
    r.freeToMakePoliticalChoices person ∧
    r.mayFormPoliticalParty person ∧
    r.mayParticipateInPoliticalPartyActivities person ∧
    r.mayRecruitMembersForPoliticalParty person ∧
    r.mayCampaignForPoliticalPartyOrCause person

theorem section19_every_citizen_is_free_to_make_political_choices
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person)
    (person : Person) (hCitizen : r.citizen person)
    (h : r.guaranteed) :
    r.freeToMakePoliticalChoices person :=
  (h person hCitizen).1

theorem section19_every_citizen_may_form_political_party
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person)
    (person : Person) (hCitizen : r.citizen person)
    (h : r.guaranteed) :
    r.mayFormPoliticalParty person :=
  (h person hCitizen).2.1

theorem section19_every_citizen_may_participate_in_party_activities
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person)
    (person : Person) (hCitizen : r.citizen person)
    (h : r.guaranteed) :
    r.mayParticipateInPoliticalPartyActivities person :=
  (h person hCitizen).2.2.1

theorem section19_every_citizen_may_recruit_party_members
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person)
    (person : Person) (hCitizen : r.citizen person)
    (h : r.guaranteed) :
    r.mayRecruitMembersForPoliticalParty person :=
  (h person hCitizen).2.2.2.1

theorem section19_every_citizen_may_campaign_for_political_party_or_cause
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person)
    (person : Person) (hCitizen : r.citizen person)
    (h : r.guaranteed) :
    r.mayCampaignForPoliticalPartyOrCause person :=
  (h person hCitizen).2.2.2.2

theorem section19_every_included_activity_is_guaranteed_to_each_citizen
    {Person : Type} (r : Section19PoliticalChoiceEntitlement Person)
    (hGuaranteed : r.guaranteed) :
    ∀ activity person, r.citizen person →
      r.includedActivity activity person := by
  intro activity person hCitizen
  cases activity with
  | formPoliticalParty =>
      exact section19_every_citizen_may_form_political_party r person hCitizen hGuaranteed
  | participateInPoliticalPartyActivities =>
      exact section19_every_citizen_may_participate_in_party_activities
        r person hCitizen hGuaranteed
  | recruitMembersForPoliticalParty =>
      exact section19_every_citizen_may_recruit_party_members
        r person hCitizen hGuaranteed
  | campaignForPartyOrCause =>
      exact section19_every_citizen_may_campaign_for_political_party_or_cause
        r person hCitizen hGuaranteed

/-- A compact per-person/per-body electoral record. The explicit
implication prevents the adult-citizen entitlements from being detached
from citizenship. -/
structure ElectoralRight where
  citizen : Prop
  freeFairAndRegularLegislativeElections : Prop
  adultCitizen : Prop
  adultCitizenImpliesCitizen : adultCitizen → citizen
  mayVoteInLegislativeElection : Prop
  voteInSecret : Prop
  standForPublicOffice : Prop
  holdOfficeIfElected : Prop

def ElectoralRight.guaranteed (r : ElectoralRight) : Prop :=
  r.citizen ∧ r.freeFairAndRegularLegislativeElections ∧
  (r.adultCitizen →
    r.mayVoteInLegislativeElection ∧ r.voteInSecret ∧
    r.standForPublicOffice ∧ r.holdOfficeIfElected)

/-- Section 19(2)–(3) quantified over every citizen and every legislative
body established in terms of the Constitution. The adult-citizen predicate
is explicitly constrained to citizens; voting/secret ballot are body-specific,
while standing for and holding public office are not tied to a particular
legislative body. -/
structure Section19UniversalElectoralEntitlement
    (Person LegislativeBody : Type) where
  citizen : Person → Prop
  adultCitizen : Person → Prop
  constitutionalLegislativeBody : LegislativeBody → Prop
  freeFairAndRegularElections : Person → LegislativeBody → Prop
  mayVoteInElection : Person → LegislativeBody → Prop
  voteInSecret : Person → LegislativeBody → Prop
  mayStandForPublicOffice : Person → Prop
  mayHoldOfficeIfElected : Person → Prop
  everyAdultCitizenIsCitizen :
    ∀ person, adultCitizen person → citizen person
  everyCitizenHasFreeFairAndRegularElections :
    ∀ person body, citizen person →
      constitutionalLegislativeBody body →
      freeFairAndRegularElections person body
  everyAdultCitizenMayVoteAndVoteInSecret :
    ∀ person body, adultCitizen person →
      constitutionalLegislativeBody body →
      mayVoteInElection person body ∧ voteInSecret person body
  everyAdultCitizenMayStandAndHoldOffice :
    ∀ person, adultCitizen person →
      mayStandForPublicOffice person ∧ mayHoldOfficeIfElected person

theorem section19_every_citizen_has_free_fair_regular_elections
    {Person LegislativeBody : Type}
    (e : Section19UniversalElectoralEntitlement Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hCitizen : e.citizen person)
    (hBody : e.constitutionalLegislativeBody body) :
    e.freeFairAndRegularElections person body :=
  e.everyCitizenHasFreeFairAndRegularElections person body hCitizen hBody

theorem section19_every_adult_citizen_may_vote_in_secret
    {Person LegislativeBody : Type}
    (e : Section19UniversalElectoralEntitlement Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hAdultCitizen : e.adultCitizen person)
    (hBody : e.constitutionalLegislativeBody body) :
    e.mayVoteInElection person body ∧ e.voteInSecret person body :=
  e.everyAdultCitizenMayVoteAndVoteInSecret person body hAdultCitizen hBody

theorem section19_every_adult_citizen_may_stand_and_hold_public_office
    {Person LegislativeBody : Type}
    (e : Section19UniversalElectoralEntitlement Person LegislativeBody)
    (person : Person) (hAdultCitizen : e.adultCitizen person) :
    e.mayStandForPublicOffice person ∧ e.mayHoldOfficeIfElected person :=
  e.everyAdultCitizenMayStandAndHoldOffice person hAdultCitizen

def Section19UniversalElectoralEntitlement.atPersonAndBody
    {Person LegislativeBody : Type}
    (e : Section19UniversalElectoralEntitlement Person LegislativeBody)
    (person : Person) (body : LegislativeBody) : ElectoralRight :=
  { citizen := e.citizen person
    freeFairAndRegularLegislativeElections :=
      e.freeFairAndRegularElections person body
    adultCitizen := e.adultCitizen person
    adultCitizenImpliesCitizen := e.everyAdultCitizenIsCitizen person
    mayVoteInLegislativeElection := e.mayVoteInElection person body
    voteInSecret := e.voteInSecret person body
    standForPublicOffice := e.mayStandForPublicOffice person
    holdOfficeIfElected := e.mayHoldOfficeIfElected person }

theorem section19_universal_electoral_model_instantiates_compact_record
    {Person LegislativeBody : Type}
    (e : Section19UniversalElectoralEntitlement Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hCitizen : e.citizen person)
    (hBody : e.constitutionalLegislativeBody body) :
    (e.atPersonAndBody person body).guaranteed := by
  change e.citizen person ∧
    e.freeFairAndRegularElections person body ∧
    (e.adultCitizen person →
      e.mayVoteInElection person body ∧ e.voteInSecret person body ∧
      e.mayStandForPublicOffice person ∧ e.mayHoldOfficeIfElected person)
  refine ⟨hCitizen,

    e.everyCitizenHasFreeFairAndRegularElections person body hCitizen hBody,
    ?_⟩
  intro hAdultCitizen
  have hVote :=
    e.everyAdultCitizenMayVoteAndVoteInSecret person body hAdultCitizen hBody
  have hOffice :=
    e.everyAdultCitizenMayStandAndHoldOffice person hAdultCitizen
  exact ⟨hVote.1, hVote.2, hOffice.1, hOffice.2⟩


/-! ## Section 19 and section 36: political-rights limitation route

The four numbered limbs of section 19 are retained as distinct constitutional
subjects: political choice, free/fair/regular elections, voting and secret
ballot, and standing for/holding public office. The limitation assessment
does not erase their different citizen and adult-citizen conditions. It is
engaged only once prima facie interference with an entitlement within one
of these limbs is established. -/

inductive Section19PoliticalRightClause where
  | politicalChoice
  | freeFairAndRegularElections
  | voteAndSecretBallot
  | standForAndHoldPublicOffice
  deriving DecidableEq, Repr

def section19PoliticalRightClauses : List Section19PoliticalRightClause :=
  [ .politicalChoice, .freeFairAndRegularElections
  , .voteAndSecretBallot, .standForAndHoldPublicOffice ]

theorem section19_has_four_distinct_numbered_rights_clauses :
    section19PoliticalRightClauses.length = 4 := by rfl

theorem section19_numbered_rights_clauses_are_duplicate_free :
    section19PoliticalRightClauses.Nodup := by
  decide

theorem section19_every_numbered_rights_clause_is_listed
    (clause : Section19PoliticalRightClause) :
    clause ∈ section19PoliticalRightClauses := by
  cases clause <;> simp [section19PoliticalRightClauses]

structure Section19PoliticalRightsLimitationAssessment where
  protectedClause : Section19PoliticalRightClause
  primaFaciePoliticalRightsInterference : Prop
  section36Assessment : SouthAfricaConstitution.Rights.LimitationAssessment

def Section19PoliticalRightsLimitationAssessment.constitutionallyPermitted
    (a : Section19PoliticalRightsLimitationAssessment) : Prop :=
  ¬ a.primaFaciePoliticalRightsInterference ∨
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section19_political_rights_interference_requires_section36_justification
    (a : Section19PoliticalRightsLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hInterference : a.primaFaciePoliticalRightsInterference) :
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoInterference | hJustified
  · exact False.elim (hNoInterference hInterference)
  · exact hJustified

theorem section19_no_political_rights_interference_needs_no_section36_justification
    (a : Section19PoliticalRightsLimitationAssessment)
    (hNoInterference : ¬ a.primaFaciePoliticalRightsInterference) :
    a.constitutionallyPermitted :=
  Or.inl hNoInterference

theorem adultCitizenElectoralRightIncludesVoteAndSecretBallot
    (r : ElectoralRight)
    (h : r.guaranteed)
    (hAdultCitizen : r.adultCitizen) :
    r.mayVoteInLegislativeElection ∧ r.voteInSecret := by
  have hRights := h.2.2 hAdultCitizen
  exact ⟨hRights.1, hRights.2.1⟩

/-- Section 20: citizenship may not be taken from a citizen. -/
structure CitizenshipNonDeprivation where
  personIsCitizen : Prop
  citizenshipNotDeprived : Prop

def CitizenshipNonDeprivation.compliant (r : CitizenshipNonDeprivation) : Prop :=
  r.personIsCitizen → r.citizenshipNotDeprived

/-- Section 20: no person who is a citizen may be deprived of citizenship. -/
structure Section20UniversalCitizenshipProtection (Person : Type) where
  citizen : Person → Prop
  deprivedOfCitizenship : Person → Prop
  protection : ∀ person, citizen person → ¬ deprivedOfCitizenship person

theorem section20_no_citizen_may_be_deprived_of_citizenship
    {Person : Type} (right : Section20UniversalCitizenshipProtection Person)
    (person : Person) (hCitizen : right.citizen person) :
    ¬ right.deprivedOfCitizenship person :=
  right.protection person hCitizen

/-- The compact section 20 record is a per-person view of the universal
citizenship protection, not an independent premise. -/
def Section20UniversalCitizenshipProtection.atPerson
    {Person : Type} (right : Section20UniversalCitizenshipProtection Person)
    (person : Person) : CitizenshipNonDeprivation :=
  { personIsCitizen := right.citizen person
    citizenshipNotDeprived := ¬ right.deprivedOfCitizenship person }

theorem section20_universal_model_instantiates_compact_record
    {Person : Type} (right : Section20UniversalCitizenshipProtection Person)
    (person : Person) :
    (right.atPerson person).compliant := by
  change right.citizen person → ¬ right.deprivedOfCitizenship person
  intro hCitizen
  exact right.protection person hCitizen


/-! ## Section 20 and section 36: non-deprivation of citizenship

The categorical wording of section 20 is preserved as a prohibition on
depriving a citizen of citizenship. The general section 36 limitation
assessment is modelled separately: if a prima facie deprivation engaging
the section 20 protection is established, constitutional permission requires
the section 36 assessment. This does not imply that any particular
deprivation can satisfy that test. -/

structure Section20CitizenshipLimitationAssessment where
  primaFacieCitizenshipDeprivation : Prop
  section36Assessment : SouthAfricaConstitution.Rights.LimitationAssessment

def Section20CitizenshipLimitationAssessment.constitutionallyPermitted
    (a : Section20CitizenshipLimitationAssessment) : Prop :=
  ¬ a.primaFacieCitizenshipDeprivation ∨
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section20_citizenship_deprivation_requires_section36_justification
    (a : Section20CitizenshipLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hDeprivation : a.primaFacieCitizenshipDeprivation) :
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoDeprivation | hJustified
  · exact False.elim (hNoDeprivation hDeprivation)
  · exact hJustified

theorem section20_no_citizenship_deprivation_needs_no_section36_justification
    (a : Section20CitizenshipLimitationAssessment)
    (hNoDeprivation : ¬ a.primaFacieCitizenshipDeprivation) :
    a.constitutionallyPermitted :=
  Or.inl hNoDeprivation

/-- Section 21 distinguishes everyone's movement/exit rights from the
entry, residence and passport rights held specifically by citizens. -/
structure MovementAndResidenceRight where
  claimantIsCitizen : Prop
  everyoneHasFreedomOfMovement : Prop
  everyoneMayLeaveRepublic : Prop
  citizenMayEnterRepublic : Prop
  citizenMayRemainInRepublic : Prop
  citizenMayResideAnywhereInRepublic : Prop
  citizenHasRightToPassport : Prop

def MovementAndResidenceRight.guaranteed (r : MovementAndResidenceRight) : Prop :=
  r.everyoneHasFreedomOfMovement ∧ r.everyoneMayLeaveRepublic ∧
  (r.claimantIsCitizen →
    r.citizenMayEnterRepublic ∧ r.citizenMayRemainInRepublic ∧
    r.citizenMayResideAnywhereInRepublic ∧ r.citizenHasRightToPassport)

theorem citizenMovementRightsApplyToCitizen
    (r : MovementAndResidenceRight)
    (h : r.guaranteed)
    (hCitizen : r.claimantIsCitizen) :
    r.citizenMayEnterRepublic ∧ r.citizenMayRemainInRepublic ∧
      r.citizenMayResideAnywhereInRepublic ∧ r.citizenHasRightToPassport :=
  h.2.2 hCitizen

theorem nonCitizenMovementRightsNeedNoCitizenEntitlements
    (r : MovementAndResidenceRight)
    (h : r.guaranteed)
    (_hNonCitizen : ¬ r.claimantIsCitizen) :
    r.everyoneHasFreedomOfMovement ∧ r.everyoneMayLeaveRepublic :=
  ⟨h.1, h.2.1⟩

/-- Section 22: the choice right belongs to citizens. -/
structure TradeOccupationProfessionRight where
  claimantIsCitizen : Prop
  citizenMayChooseFreely : Prop

def TradeOccupationProfessionRight.guaranteed
    (r : TradeOccupationProfessionRight) : Prop :=
  r.claimantIsCitizen → r.citizenMayChooseFreely

/-- Section 22: every citizen has a person-indexed right to choose a trade,
occupation or profession freely. The separate power to regulate practice by
law remains in TradeOccupationProfessionRegulation. -/
structure Section22UniversalTradeOccupationProfessionRight (Person : Type) where
  citizen : Person → Prop
  mayChooseTradeOccupationOrProfessionFreely : Person → Prop
  universalChoice : ∀ person, citizen person →
    mayChooseTradeOccupationOrProfessionFreely person

theorem section22_every_citizen_may_choose_trade_occupation_or_profession_freely
    {Person : Type} (right : Section22UniversalTradeOccupationProfessionRight Person)
    (person : Person) (hCitizen : right.citizen person) :
    right.mayChooseTradeOccupationOrProfessionFreely person :=
  right.universalChoice person hCitizen

/-- The compact section 22 choice record is derived per person from the
universal citizen-indexed entitlement. -/
def Section22UniversalTradeOccupationProfessionRight.atPerson
    {Person : Type} (right : Section22UniversalTradeOccupationProfessionRight Person)
    (person : Person) : TradeOccupationProfessionRight :=
  { claimantIsCitizen := right.citizen person
    citizenMayChooseFreely := right.mayChooseTradeOccupationOrProfessionFreely person }

theorem section22_universal_model_instantiates_compact_person_record
    {Person : Type} (right : Section22UniversalTradeOccupationProfessionRight Person)
    (person : Person) :
    (right.atPerson person).guaranteed := by
  intro hCitizen
  exact right.universalChoice person hCitizen

/-- Section 22 permits regulation of professional practice by law; it does
not make regulation mandatory or allow regulation without legal authority. -/
structure TradeOccupationProfessionRegulation where
  practiceIsRegulated : Prop
  regulationAuthorisedByLaw : Prop

def TradeOccupationProfessionRegulation.permitted
    (r : TradeOccupationProfessionRegulation) : Prop :=
  r.practiceIsRegulated → r.regulationAuthorisedByLaw

/-- An unregulated practice is compatible with section 22's permissive
regulatory limb. This countermodel prevents the permission from being read
as a duty to regulate every trade, occupation or profession. -/
def TradeOccupationProfessionRegulation.noRegulation :
    TradeOccupationProfessionRegulation :=
  { practiceIsRegulated := False
    regulationAuthorisedByLaw := False }

theorem section22_regulation_is_not_mandatory :
    ¬ TradeOccupationProfessionRegulation.noRegulation.practiceIsRegulated := by
  simp [TradeOccupationProfessionRegulation.noRegulation]

theorem section22_no_regulation_satisfies_regulatory_legality_condition :
    TradeOccupationProfessionRegulation.noRegulation.permitted := by
  simp [TradeOccupationProfessionRegulation.permitted,
    TradeOccupationProfessionRegulation.noRegulation]


/-- The two recognised forms of a negative impact on occupational choice:
a legal barrier to entry/continuation, or an effective barrier that makes
practice so undesirable, difficult or unprofitable that choice is limited.
The objective assessment remains an explicit premise; the model does not
infer it merely from the existence of regulation. -/
structure Section22ChoiceImpactEvidence where
  objectiveAssessmentSupportsImpact : Prop
  legalBarrierToEntryOrContinuation : Prop
  effectiveLimitMakesPracticeUndesirableDifficultOrUnprofitable : Prop

def Section22ChoiceImpactEvidence.indicatesNegativeImpact
    (e : Section22ChoiceImpactEvidence) : Prop :=
  e.objectiveAssessmentSupportsImpact ∧
    (e.legalBarrierToEntryOrContinuation ∨
      e.effectiveLimitMakesPracticeUndesirableDifficultOrUnprofitable)

/-- A legal barrier is one recognised route to an objectively established
negative impact on occupational choice. -/
theorem section22_legal_barrier_establishes_choice_impact
    (e : Section22ChoiceImpactEvidence)
    (hObjective : e.objectiveAssessmentSupportsImpact)
    (hBarrier : e.legalBarrierToEntryOrContinuation) :
    e.indicatesNegativeImpact :=
  ⟨hObjective, Or.inl hBarrier⟩

/-- An effective barrier is a distinct route to an objectively established
negative impact even where the law does not expressly prohibit entry or
continuation. -/
theorem section22_effective_limit_establishes_choice_impact
    (e : Section22ChoiceImpactEvidence)
    (hObjective : e.objectiveAssessmentSupportsImpact)
    (hEffectiveLimit :
      e.effectiveLimitMakesPracticeUndesirableDifficultOrUnprofitable) :
    e.indicatesNegativeImpact :=
  ⟨hObjective, Or.inr hEffectiveLimit⟩


/-- Bounded transcription of Nursing Act 33 of 2005, section 31(1)–(2):
practice as a nursing practitioner requires registration in a category
listed in subsection (1), or in a further category created by Gazette notice
under subsection (2), subject to the section 37 exception. -/
structure NursingActSection31RegistrationGate where
  registeredUnderSubsectionOneOrTwo : Prop
  section37ExceptionApplies : Prop

def NursingActSection31RegistrationGate.mayPractise
    (gate : NursingActSection31RegistrationGate) : Prop :=
  gate.registeredUnderSubsectionOneOrTwo ∨ gate.section37ExceptionApplies

/-- The section 31 gate prohibits practice where neither a recognised
registration nor the section 37 exception applies. -/
theorem nursing_section31_unregistered_practice_is_prohibited
    (gate : NursingActSection31RegistrationGate)
    (hNotRegistered : ¬ gate.registeredUnderSubsectionOneOrTwo)
    (hNoException : ¬ gate.section37ExceptionApplies) :
    ¬ gate.mayPractise := by
  simp [NursingActSection31RegistrationGate.mayPractise,
    hNotRegistered, hNoException]

/-- The registration gate can constitute a formal legal barrier relevant to
section 22 where a person seeks to practise, lacks any section 31(1)–(2)
registration, and has no section 37 exception. An objective assessment of
the impact remains an explicit premise; the theorem does not decide whether
the statutory criteria are justified. -/
structure NursingActSection31ChoiceImpactAssessment where
  personSeeksToPractise : Prop
  registrationUnderSubsectionOneOrTwo : Prop
  section37ExceptionApplies : Prop
  objectiveAssessmentSupportsImpact : Prop

def NursingActSection31ChoiceImpactAssessment.practiceIsProhibited
    (a : NursingActSection31ChoiceImpactAssessment) : Prop :=
  a.personSeeksToPractise ∧
    ¬ a.registrationUnderSubsectionOneOrTwo ∧
    ¬ a.section37ExceptionApplies

def NursingActSection31ChoiceImpactAssessment.section22Evidence
    (a : NursingActSection31ChoiceImpactAssessment) :
    Section22ChoiceImpactEvidence :=
  { objectiveAssessmentSupportsImpact := a.objectiveAssessmentSupportsImpact
    legalBarrierToEntryOrContinuation := a.practiceIsProhibited
    effectiveLimitMakesPracticeUndesirableDifficultOrUnprofitable := False }

/-- When the individual facts establish that section 31 prohibits the
person's intended practice, and an objective impact assessment supports
negative impact, the statutory gate supplies the legal-barrier route in the
section 22 evidence schema. -/
theorem nursing_section31_gate_can_supply_section22_choice_impact
    (a : NursingActSection31ChoiceImpactAssessment)
    (hObjective : a.objectiveAssessmentSupportsImpact)
    (hSeeks : a.personSeeksToPractise)
    (hNotRegistered : ¬ a.registrationUnderSubsectionOneOrTwo)
    (hNoException : ¬ a.section37ExceptionApplies) :
    a.section22Evidence.indicatesNegativeImpact := by
  exact section22_legal_barrier_establishes_choice_impact
    a.section22Evidence hObjective
    ⟨hSeeks, hNotRegistered, hNoException⟩


/-- Bounded transcription of Pharmacy Act 53 of 1974, section 13 as
substituted by section 12 of Pharmacy Amendment Act 88 of 1997: providing
services specially pertaining to pharmacy practice requires registration
in a prescribed category. -/
structure PharmacyActSection13RegistrationGate where
  registeredInPrescribedCategory : Prop
  seeksSpecialistPharmacyPractice : Prop
  specialityRegisteredForPerson : Prop

def PharmacyActSection13RegistrationGate.mayProvidePharmacyServices
    (gate : PharmacyActSection13RegistrationGate) : Prop :=
  gate.registeredInPrescribedCategory

def PharmacyActSection13RegistrationGate.mayPractiseAsSpecialist
    (gate : PharmacyActSection13RegistrationGate) : Prop :=
  gate.registeredInPrescribedCategory ∧
    (¬ gate.seeksSpecialistPharmacyPractice ∨
      gate.specialityRegisteredForPerson)

/-- The section 13 registration gate excludes a person from providing
services specially pertaining to pharmacy practice when the person is not
registered in a prescribed category. -/
theorem pharmacy_section13_unregistered_practice_is_prohibited
    (gate : PharmacyActSection13RegistrationGate)
    (hNotRegistered : ¬ gate.registeredInPrescribedCategory) :
    ¬ gate.mayProvidePharmacyServices := by
  exact hNotRegistered

/-- Specialist pharmacy practice additionally requires registration of the
speciality in respect of the practitioner. -/
theorem pharmacy_section13_specialist_practice_requires_speciality_registration
    (gate : PharmacyActSection13RegistrationGate)
    (hSeeksSpecialist : gate.seeksSpecialistPharmacyPractice)
    (hMayPractise : gate.mayPractiseAsSpecialist) :
    gate.specialityRegisteredForPerson :=
  hMayPractise.2.resolve_left
    (fun hNotSpecialist => hNotSpecialist hSeeksSpecialist)

/-- Pharmacy Amendment Act 1 of 2000, section 1, inserted section 14A:
a person registering for the first time as a pharmacist must perform
remunerated pharmaceutical community service for one year and is entitled
to registration to practise as a pharmacist on completion. -/
structure PharmacyActSection14ACommunityService where
  registeringForFirstTimeAsPharmacist : Prop
  completedOneYearRemuneratedCommunityService : Prop

def PharmacyActSection14ACommunityService.mustPerformCommunityService
    (a : PharmacyActSection14ACommunityService) : Prop :=
  a.registeringForFirstTimeAsPharmacist

def PharmacyActSection14ACommunityService.entitledToRegistrationOnCompletion
    (a : PharmacyActSection14ACommunityService) : Prop :=
  a.registeringForFirstTimeAsPharmacist →
    a.completedOneYearRemuneratedCommunityService

/-- A first-time pharmacist registration applicant falls within the
statutory community-service duty. -/
theorem pharmacy_section14A_first_registration_requires_community_service
    (a : PharmacyActSection14ACommunityService)
    (hFirstTime : a.registeringForFirstTimeAsPharmacist) :
    a.mustPerformCommunityService :=
  hFirstTime

/-- Completion of the one-year service satisfies the completion condition
for the statutory entitlement to registration. -/
theorem pharmacy_section14A_completion_satisfies_registration_condition
    (a : PharmacyActSection14ACommunityService)
    (hFirstTime : a.registeringForFirstTimeAsPharmacist)
    (hCompleted : a.completedOneYearRemuneratedCommunityService) :
    a.entitledToRegistrationOnCompletion :=
  fun _ => hCompleted


/-- Allied Health Professions Act 63 of 1982, section 19(4), inserted by
Act 50 of 2000: practitioner registration requires graduation and completion
of the prescribed internship. These are necessary conditions, not a complete
statement of every registration criterion. -/
structure AlliedHealthSection19PractitionerRegistrationGate where
  registeredAsPractitioner : Prop
  hasGraduated : Prop
  completedPrescribedInternship : Prop
  registrationOnlyIfPrerequisites :
    registeredAsPractitioner →
      hasGraduated ∧ completedPrescribedInternship

def AlliedHealthSection19PractitionerRegistrationGate.registrationPrerequisites
    (a : AlliedHealthSection19PractitionerRegistrationGate) : Prop :=
  a.hasGraduated ∧ a.completedPrescribedInternship

/-- Registration as an allied-health practitioner entails graduation and
completion of the prescribed internship under section 19(4). -/
theorem allied_health_section19_registration_requires_graduation_and_internship
    (a : AlliedHealthSection19PractitionerRegistrationGate)
    (hRegistered : a.registeredAsPractitioner) :
    a.registrationPrerequisites :=
  a.registrationOnlyIfPrerequisites hRegistered

/-- Bounded transcription of Allied Health Professions Act section 31(1)–(2)
as substituted by Act 50 of 2000, with the separate section 41 saving. The
statutory offence applies to specified for-gain practice/acts, holding out or
protected-title use by an unregistered person, subject to the express
cross-profession and section 41 exceptions. -/
structure AlliedHealthSection31UnregisteredPracticeGate where
  registeredInParticularProfession : Prop
  practisesProfessionForGain : Prop
  performsActForGainSpeciallyPertainingToProfession : Prop
  holdsOutAsPractitioner : Prop
  usesProtectedProfessionalTitle : Prop
  section31SubsectionTwoExceptionApplies : Prop
  section41SavingApplies : Prop

def AlliedHealthSection31UnregisteredPracticeGate.prohibitedConduct
    (a : AlliedHealthSection31UnregisteredPracticeGate) : Prop :=
  a.practisesProfessionForGain ∨
    a.performsActForGainSpeciallyPertainingToProfession ∨
    a.holdsOutAsPractitioner ∨ a.usesProtectedProfessionalTitle

def AlliedHealthSection31UnregisteredPracticeGate.commitsOffence
    (a : AlliedHealthSection31UnregisteredPracticeGate) : Prop :=
  ¬ a.registeredInParticularProfession ∧
    a.prohibitedConduct ∧
    ¬ a.section31SubsectionTwoExceptionApplies ∧
    ¬ a.section41SavingApplies

/-- The section 31 offence requires the absence of registration in the
particular profession and the absence of both express statutory savings. -/
theorem allied_health_section31_offence_requires_unregistered_status_and_no_savings
    (a : AlliedHealthSection31UnregisteredPracticeGate)
    (hOffence : a.commitsOffence) :
    ¬ a.registeredInParticularProfession ∧
      ¬ a.section31SubsectionTwoExceptionApplies ∧
      ¬ a.section41SavingApplies :=
  ⟨hOffence.1, hOffence.2.2.1, hOffence.2.2.2⟩

/-- Where a person seeks to practise for gain, is unregistered in the
particular profession, and neither statutory saving applies, section 31
supplies a formal legal barrier relevant to section 22. Objective assessment
of the impact remains a separate premise. -/
structure AlliedHealthSection31ChoiceImpactAssessment where
  personSeeksToPractiseForGain : Prop
  registeredInParticularProfession : Prop
  section31SubsectionTwoExceptionApplies : Prop
  section41SavingApplies : Prop
  objectiveAssessmentSupportsImpact : Prop

def AlliedHealthSection31ChoiceImpactAssessment.section22Evidence
    (a : AlliedHealthSection31ChoiceImpactAssessment) :
    Section22ChoiceImpactEvidence :=
  { objectiveAssessmentSupportsImpact := a.objectiveAssessmentSupportsImpact
    legalBarrierToEntryOrContinuation :=
      a.personSeeksToPractiseForGain ∧
      ¬ a.registeredInParticularProfession ∧
      ¬ a.section31SubsectionTwoExceptionApplies ∧
      ¬ a.section41SavingApplies
    effectiveLimitMakesPracticeUndesirableDifficultOrUnprofitable := False }

/-- The allied-health registration offence can feed the section 22
legal-barrier evidence route only on the stated individual facts and with
an explicit objective impact premise. -/
theorem allied_health_section31_gate_can_supply_section22_choice_impact
    (a : AlliedHealthSection31ChoiceImpactAssessment)
    (hObjective : a.objectiveAssessmentSupportsImpact)
    (hSeeks : a.personSeeksToPractiseForGain)
    (hNotRegistered : ¬ a.registeredInParticularProfession)
    (hNoS31Exception : ¬ a.section31SubsectionTwoExceptionApplies)
    (hNoS41Saving : ¬ a.section41SavingApplies) :
    a.section22Evidence.indicatesNegativeImpact := by
  exact section22_legal_barrier_establishes_choice_impact
    a.section22Evidence hObjective
    ⟨hSeeks, hNotRegistered, hNoS31Exception, hNoS41Saving⟩


/-- Dental Technicians Act 19 of 1979, section 27(3) as substituted by
Dental Technicians Amendment Act 43 of 1997: for-gain practice or performance
of acts specially pertaining to dental technology requires registration,
subject to the section 27(9) exceptions. -/
structure DentalTechniciansActSection27RegistrationGate where
  registeredInRelevantCategory : Prop
  practisesOrPerformsActForGain : Prop
  section27NineExceptionApplies : Prop

def DentalTechniciansActSection27RegistrationGate.commitsOffence
    (a : DentalTechniciansActSection27RegistrationGate) : Prop :=
  ¬ a.registeredInRelevantCategory ∧
    a.practisesOrPerformsActForGain ∧
    ¬ a.section27NineExceptionApplies

/-- The section 27(3) offence requires for-gain practice/acts by a person
unregistered in the relevant category, with no section 27(9) exception. -/
theorem dental_technicians_section27_offence_requires_unregistered_status_and_no_exception
    (a : DentalTechniciansActSection27RegistrationGate)
    (hOffence : a.commitsOffence) :
    ¬ a.registeredInRelevantCategory ∧
      a.practisesOrPerformsActForGain ∧
      ¬ a.section27NineExceptionApplies :=
  hOffence

/-- Section 27(6), as substituted by Act 43 of 1997, makes the National
Higher Diploma in Dental Technology a condition for a registered dental
technician to practise on their own account or participate in a relevant
partnership/juristic person, subject to the express grandfathering in
paragraph (b). This is distinct from the ordinary registration gate. -/
structure DentalTechniciansActSection27IndependentPracticeGate where
  registeredAsDentalTechnician : Prop
  hasNationalHigherDiploma : Prop
  grandfatheredUnderParagraphB : Prop

def DentalTechniciansActSection27IndependentPracticeGate.mayPractiseIndependently
    (a : DentalTechniciansActSection27IndependentPracticeGate) : Prop :=
  a.registeredAsDentalTechnician ∧
    (a.hasNationalHigherDiploma ∨ a.grandfatheredUnderParagraphB)

/-- A registered technician who has neither the National Higher Diploma nor
the section 27(6)(b) grandfathering cannot practise independently under
the represented statutory gate. -/
theorem dental_technicians_section27_independent_practice_requires_diploma_or_grandfathering
    (a : DentalTechniciansActSection27IndependentPracticeGate)
    (hNoDiploma : ¬ a.hasNationalHigherDiploma)
    (hNoGrandfathering : ¬ a.grandfatheredUnderParagraphB) :
    ¬ a.mayPractiseIndependently := by
  simp [DentalTechniciansActSection27IndependentPracticeGate.mayPractiseIndependently,
    hNoDiploma, hNoGrandfathering]

/-- A National Higher Diploma restriction can supply section 22 legal-barrier
evidence for a registered technician seeking independent practice, but only
where the person is not grandfathered and an objective impact assessment
supports the conclusion. -/
structure DentalTechniciansIndependentPracticeImpactAssessment where
  personSeeksIndependentPractice : Prop
  registeredAsDentalTechnician : Prop
  hasNationalHigherDiploma : Prop
  grandfatheredUnderParagraphB : Prop
  objectiveAssessmentSupportsImpact : Prop

def DentalTechniciansIndependentPracticeImpactAssessment.section22Evidence
    (a : DentalTechniciansIndependentPracticeImpactAssessment) :
    Section22ChoiceImpactEvidence :=
  { objectiveAssessmentSupportsImpact := a.objectiveAssessmentSupportsImpact
    legalBarrierToEntryOrContinuation :=
      a.personSeeksIndependentPractice ∧
      a.registeredAsDentalTechnician ∧
      ¬ a.hasNationalHigherDiploma ∧
      ¬ a.grandfatheredUnderParagraphB
    effectiveLimitMakesPracticeUndesirableDifficultOrUnprofitable := False }

/-- The independent-practice diploma rule feeds the section 22 legal-barrier
route only on the stated individual facts and with an explicit objective
impact premise. -/
theorem dental_technicians_independent_practice_gate_can_supply_section22_choice_impact
    (a : DentalTechniciansIndependentPracticeImpactAssessment)
    (hObjective : a.objectiveAssessmentSupportsImpact)
    (hSeeks : a.personSeeksIndependentPractice)
    (hRegistered : a.registeredAsDentalTechnician)
    (hNoDiploma : ¬ a.hasNationalHigherDiploma)
    (hNoGrandfathering : ¬ a.grandfatheredUnderParagraphB) :
    a.section22Evidence.indicatesNegativeImpact := by
  exact section22_legal_barrier_establishes_choice_impact
    a.section22Evidence hObjective
    ⟨hSeeks, hRegistered, hNoDiploma, hNoGrandfathering⟩

/-- Section 22 doctrine, following *Affordable Medicines* paras 62–80 and
*South African Diamond Producers Organisation* paras 65–71: regulation of
practice that objectively affects occupational choice, or limits another
Bill of Rights right, must satisfy section 36. -/
structure Section22PracticeRegulationAssessment where
  regulationAuthorisedByLaw : Prop
  legitimateGovernmentPurpose : Prop
  rationallyRelatedToPurpose : Prop
  choiceImpactEvidence : Section22ChoiceImpactEvidence
  limitsAnotherBillOfRightsRight : Prop
  section36Assessment : LimitationAssessment

/-- The baseline constitutional constraints on a legislative regulation of
practice. Rationality is required; where the measure negatively affects
occupational choice or limits another Bill of Rights right, section 36
justification is additionally required. -/
def Section22PracticeRegulationAssessment.constitutionallyPermissible
    (a : Section22PracticeRegulationAssessment) : Prop :=
  a.regulationAuthorisedByLaw ∧
  a.legitimateGovernmentPurpose ∧
  a.rationallyRelatedToPurpose ∧
  ((a.choiceImpactEvidence.indicatesNegativeImpact ∨
    a.limitsAnotherBillOfRightsRight) →
      a.section36Assessment.permitted)

/-- If practice regulation objectively impairs occupational choice, the
section 36 route is required; the law cannot shelter the impairment merely
by labelling it regulation of practice. -/
theorem section22_choice_impairing_regulation_requires_section36
    (a : Section22PracticeRegulationAssessment)
    (hPermitted : a.constitutionallyPermissible)
    (hChoiceImpact : a.choiceImpactEvidence.indicatesNegativeImpact) :
    a.section36Assessment.permitted :=
  hPermitted.2.2.2 (Or.inl hChoiceImpact)

/-- A practice regulation that also limits another Bill of Rights right
must satisfy section 36, even where no negative effect on occupational
choice is established. -/
theorem section22_other_right_limitation_requires_section36
    (a : Section22PracticeRegulationAssessment)
    (hPermitted : a.constitutionallyPermissible)
    (hOtherRight : a.limitsAnotherBillOfRightsRight) :
    a.section36Assessment.permitted :=
  hPermitted.2.2.2 (Or.inr hOtherRight)

/-- Where neither occupational choice nor another Bill of Rights right is
negatively affected, the section 22 practice-regulation route still requires
legal authority, a legitimate purpose and objective rationality. -/
theorem section22_unobjectionable_practice_regulation_requires_rationality
    (a : Section22PracticeRegulationAssessment)
    (hPermitted : a.constitutionallyPermissible) :
    a.regulationAuthorisedByLaw ∧ a.legitimateGovernmentPurpose ∧
      a.rationallyRelatedToPurpose :=
  ⟨hPermitted.1, hPermitted.2.1, hPermitted.2.2.1⟩

/-- Section 23: rights are separated by worker, employer and organisation. -/
inductive LabourRight where
  | everyoneFairLabourPractices
  | workerFormAndJoinTradeUnion
  | workerParticipateInUnionActivities
  | workerStrike
  | employerFormAndJoinEmployersOrganisation
  | employerParticipateInOrganisationActivities
  | organisationDetermineAdministrationAndProgrammes
  | organisationOrganise
  | organisationFormAndJoinFederation
  | unionEmployerAndEmployerCollectiveBargaining
  deriving DecidableEq, Repr

def section23LabourRights : List LabourRight :=
  [ .everyoneFairLabourPractices, .workerFormAndJoinTradeUnion
  , .workerParticipateInUnionActivities, .workerStrike
  , .employerFormAndJoinEmployersOrganisation
  , .employerParticipateInOrganisationActivities
  , .organisationDetermineAdministrationAndProgrammes
  , .organisationOrganise, .organisationFormAndJoinFederation
  , .unionEmployerAndEmployerCollectiveBargaining ]

theorem section23_labour_right_catalogue_is_duplicate_free :
    section23LabourRights.Nodup := by
  decide

theorem section23_every_labour_right_constructor_is_listed :
    ∀ right : LabourRight, right ∈ section23LabourRights := by
  intro right
  cases right <;> simp [section23LabourRights]

/-- Section 23(1): everyone has a universal right to fair labour practices.
The model records the holder scope without inventing a substantive test for
fairness. -/
structure Section23UniversalFairLabourPracticesEntitlement (Person : Type) where
  hasRightToFairLabourPractices : Person → Prop
  universal : ∀ person, hasRightToFairLabourPractices person

theorem section23_everyone_has_right_to_fair_labour_practices
    {Person : Type} (right : Section23UniversalFairLabourPracticesEntitlement Person)
    (person : Person) :
    right.hasRightToFairLabourPractices person :=
  right.universal person

/-- Section 23(2): each worker has three distinct rights concerning trade
unions and industrial action. -/
structure Section23WorkerRightsEntitlement (Person : Type) where
  worker : Person → Prop
  mayFormAndJoinTradeUnion : Person → Prop
  mayParticipateInTradeUnionActivitiesAndProgrammes : Person → Prop
  mayStrike : Person → Prop
  universalWorkerRights :
    ∀ person, worker person →
      mayFormAndJoinTradeUnion person ∧
      mayParticipateInTradeUnionActivitiesAndProgrammes person ∧
      mayStrike person

theorem section23_every_worker_may_form_and_join_trade_union
    {Person : Type} (right : Section23WorkerRightsEntitlement Person)
    (person : Person) (hWorker : right.worker person) :
    right.mayFormAndJoinTradeUnion person :=
  (right.universalWorkerRights person hWorker).1

theorem section23_every_worker_may_participate_in_trade_union_activities
    {Person : Type} (right : Section23WorkerRightsEntitlement Person)
    (person : Person) (hWorker : right.worker person) :
    right.mayParticipateInTradeUnionActivitiesAndProgrammes person :=
  (right.universalWorkerRights person hWorker).2.1

theorem section23_every_worker_may_strike
    {Person : Type} (right : Section23WorkerRightsEntitlement Person)
    (person : Person) (hWorker : right.worker person) :
    right.mayStrike person :=
  (right.universalWorkerRights person hWorker).2.2

/-- Section 23(3): every employer has separate rights to form/join an
employers' organisation and participate in its activities and programmes. -/
structure Section23EmployerRightsEntitlement (Person : Type) where
  employer : Person → Prop
  mayFormAndJoinEmployersOrganisation : Person → Prop
  mayParticipateInEmployersOrganisationActivitiesAndProgrammes : Person → Prop
  universalEmployerRights :
    ∀ person, employer person →
      mayFormAndJoinEmployersOrganisation person ∧
      mayParticipateInEmployersOrganisationActivitiesAndProgrammes person

theorem section23_every_employer_may_form_and_join_employers_organisation
    {Person : Type} (right : Section23EmployerRightsEntitlement Person)
    (person : Person) (hEmployer : right.employer person) :
    right.mayFormAndJoinEmployersOrganisation person :=
  (right.universalEmployerRights person hEmployer).1

theorem section23_every_employer_may_participate_in_employers_organisation_activities
    {Person : Type} (right : Section23EmployerRightsEntitlement Person)
    (person : Person) (hEmployer : right.employer person) :
    right.mayParticipateInEmployersOrganisationActivitiesAndProgrammes person :=
  (right.universalEmployerRights person hEmployer).2

/-- Section 23(4): every trade union and every employers' organisation has
the same three separately represented organisational rights. -/
structure Section23OrganisationRightsEntitlement (Organisation : Type) where
  isTradeUnion : Organisation → Prop
  isEmployersOrganisation : Organisation → Prop
  mayDetermineOwnAdministrationProgrammesAndActivities : Organisation → Prop
  mayOrganise : Organisation → Prop
  mayFormAndJoinFederation : Organisation → Prop
  universalOrganisationRights :
    ∀ organisation,
      (isTradeUnion organisation ∨ isEmployersOrganisation organisation) →
        mayDetermineOwnAdministrationProgrammesAndActivities organisation ∧
        mayOrganise organisation ∧
        mayFormAndJoinFederation organisation

theorem section23_every_labour_organisation_may_determine_own_administration_programmes_and_activities
    {Organisation : Type} (right : Section23OrganisationRightsEntitlement Organisation)
    (organisation : Organisation)
    (hOrganisation : right.isTradeUnion organisation ∨ right.isEmployersOrganisation organisation) :
    right.mayDetermineOwnAdministrationProgrammesAndActivities organisation :=
  (right.universalOrganisationRights organisation hOrganisation).1

theorem section23_every_labour_organisation_may_organise
    {Organisation : Type} (right : Section23OrganisationRightsEntitlement Organisation)
    (organisation : Organisation)
    (hOrganisation : right.isTradeUnion organisation ∨ right.isEmployersOrganisation organisation) :
    right.mayOrganise organisation :=
  (right.universalOrganisationRights organisation hOrganisation).2.1

theorem section23_every_labour_organisation_may_form_and_join_federation
    {Organisation : Type} (right : Section23OrganisationRightsEntitlement Organisation)
    (organisation : Organisation)
    (hOrganisation : right.isTradeUnion organisation ∨ right.isEmployersOrganisation organisation) :
    right.mayFormAndJoinFederation organisation :=
  (right.universalOrganisationRights organisation hOrganisation).2.2

/-- Section 23(5): every trade union, employers' organisation and
employer has a right to engage in collective bargaining. The three holder
classes remain distinct rather than being collapsed into one undifferentiated
actor domain. -/
structure Section23CollectiveBargainingEntitlement
    (TradeUnion EmployerOrganisation Employer : Type) where
  tradeUnionMayEngageInCollectiveBargaining : TradeUnion → Prop
  everyTradeUnionMayEngage :
    ∀ union, tradeUnionMayEngageInCollectiveBargaining union
  employersOrganisationMayEngageInCollectiveBargaining :
    EmployerOrganisation → Prop
  everyEmployersOrganisationMayEngage :
    ∀ organisation, employersOrganisationMayEngageInCollectiveBargaining organisation
  employerMayEngageInCollectiveBargaining : Employer → Prop
  everyEmployerMayEngage :
    ∀ employer, employerMayEngageInCollectiveBargaining employer

theorem section23_every_trade_union_has_collective_bargaining_right
    {TradeUnion EmployerOrganisation Employer : Type}
    (r : Section23CollectiveBargainingEntitlement TradeUnion EmployerOrganisation Employer)
    (union : TradeUnion) :
    r.tradeUnionMayEngageInCollectiveBargaining union :=
  r.everyTradeUnionMayEngage union

theorem section23_every_employers_organisation_has_collective_bargaining_right
    {TradeUnion EmployerOrganisation Employer : Type}
    (r : Section23CollectiveBargainingEntitlement TradeUnion EmployerOrganisation Employer)
    (organisation : EmployerOrganisation) :
    r.employersOrganisationMayEngageInCollectiveBargaining organisation :=
  r.everyEmployersOrganisationMayEngage organisation

theorem section23_every_employer_has_collective_bargaining_right
    {TradeUnion EmployerOrganisation Employer : Type}
    (r : Section23CollectiveBargainingEntitlement TradeUnion EmployerOrganisation Employer)
    (employer : Employer) :
    r.employerMayEngageInCollectiveBargaining employer :=
  r.everyEmployerMayEngage employer

/-- Sections 23(5)–(6): statutory regulation/security arrangements may limit
Chapter 2 rights only in compliance with section 36(1). -/
structure LabourRightsLimitation where
  legislationLimitsChapter2Right : Prop
  compliesWithSection36 : Prop

def LabourRightsLimitation.permitted (l : LabourRightsLimitation) : Prop :=
  l.legislationLimitsChapter2Right → l.compliesWithSection36

/-- Section 23(5): national legislation may regulate collective bargaining;
any resulting limitation of a Chapter 2 right must satisfy section 36(1). -/
structure CollectiveBargainingRegulation where
  nationalLegislationEnacted : Prop
  regulatesCollectiveBargaining : Prop
  limitsChapter2Right : Prop
  compliesWithSection36 : Prop

def CollectiveBargainingRegulation.permitted
    (r : CollectiveBargainingRegulation) : Prop :=
  r.nationalLegislationEnacted ∧ r.regulatesCollectiveBargaining ∧
  (r.limitsChapter2Right → r.compliesWithSection36)

/-- Section 23(6): union-security arrangements must be contained in a
collective agreement and recognised by national legislation; any limitation
of a Chapter 2 right must satisfy section 36(1). -/
structure UnionSecurityArrangementRecognition where
  arrangementContainedInCollectiveAgreement : Prop
  recognisedByLegislation : Prop
  limitsChapter2Right : Prop
  compliesWithSection36 : Prop

def UnionSecurityArrangementRecognition.permitted
    (r : UnionSecurityArrangementRecognition) : Prop :=
  r.arrangementContainedInCollectiveAgreement ∧
  r.recognisedByLegislation ∧
  (r.limitsChapter2Right → r.compliesWithSection36)

theorem section23_5_collective_bargaining_regulation_uses_national_legislation
    (r : CollectiveBargainingRegulation)
    (h : r.permitted) :
    r.nationalLegislationEnacted ∧ r.regulatesCollectiveBargaining :=
  ⟨h.1, h.2.1⟩

theorem section23_5_any_legislative_limitation_requires_section36
    (r : CollectiveBargainingRegulation)
    (h : r.permitted)
    (hLimits : r.limitsChapter2Right) :
    r.compliesWithSection36 :=
  h.2.2 hLimits

theorem section23_6_union_security_requires_collective_agreement_and_legislation
    (r : UnionSecurityArrangementRecognition)
    (h : r.permitted) :
    r.arrangementContainedInCollectiveAgreement ∧ r.recognisedByLegislation :=
  ⟨h.1, h.2.1⟩

theorem section23_6_any_union_security_limitation_requires_section36
    (r : UnionSecurityArrangementRecognition)
    (h : r.permitted)
    (hLimits : r.limitsChapter2Right) :
    r.compliesWithSection36 :=
  h.2.2 hLimits

/-- Section 23(5): the words "may be enacted" confer a legislative
permission, not a constitutional command to enact regulating legislation.
The permission is represented separately from the factual question whether
Parliament has enacted such legislation. -/
structure Section23CollectiveBargainingLegislativeOption where
  mayEnactRegulation : Prop
  legislationActuallyEnacted : Prop

/-- A permissive legislative power does not itself entail that legislation
has in fact been enacted. -/
def section23_5_permission_without_enactment :
    Section23CollectiveBargainingLegislativeOption :=
  { mayEnactRegulation := True
    legislationActuallyEnacted := False }

theorem section23_5_may_enact_does_not_entail_actual_enactment :
    section23_5_permission_without_enactment.mayEnactRegulation ∧
      ¬ section23_5_permission_without_enactment.legislationActuallyEnacted :=
  ⟨True.intro, fun h => h⟩

/-- Section 23(6): recognition of union-security arrangements is likewise a
legislative option. A permission to recognise qualifying arrangements must
not be mistaken for automatic recognition or a duty to recognise every
collective-agreement term. -/
structure Section23UnionSecurityLegislativeOption where
  mayRecogniseQualifyingArrangements : Prop
  qualifyingArrangementActuallyRecognised : Prop

def section23_6_permission_without_recognition :
    Section23UnionSecurityLegislativeOption :=
  { mayRecogniseQualifyingArrangements := True
    qualifyingArrangementActuallyRecognised := False }

theorem section23_6_may_recognise_does_not_entail_actual_recognition :
    section23_6_permission_without_recognition.mayRecogniseQualifyingArrangements ∧
      ¬ section23_6_permission_without_recognition.qualifyingArrangementActuallyRecognised :=
  ⟨True.intro, fun h => h⟩

/-- Section 24: the environmental right has a personal limb and a
present-and-future-generations protection limb. -/
inductive EnvironmentalMeasure where
  | preventPollutionAndEcologicalDegradation
  | promoteConservation
  | secureEcologicallySustainableDevelopmentAndResourceUse
  deriving DecidableEq, Repr

def section24EnvironmentalMeasures : List EnvironmentalMeasure :=
  [ .preventPollutionAndEcologicalDegradation, .promoteConservation
  , .secureEcologicallySustainableDevelopmentAndResourceUse ]

theorem section24_has_three_environmental_measures :
    section24EnvironmentalMeasures.length = 3 := by rfl

theorem section24_environmental_measure_catalogue_is_duplicate_free :
    section24EnvironmentalMeasures.Nodup := by decide

theorem section24_every_environmental_measure_is_listed :
    ∀ measure : EnvironmentalMeasure,
      measure ∈ section24EnvironmentalMeasures := by
  intro measure
  cases measure <;> simp [section24EnvironmentalMeasures]

/-- The section 24(b) protection programme keeps the two constitutional
forms of measures distinct. Each of the three textual aims must be addressed
by at least one of those forms; the final development qualification remains
attached to ecologically sustainable development and resource use. -/
structure EnvironmentalRight where
  environmentNotHarmfulToHealthOrWellbeing : Prop
  environmentProtectedForPresentGenerations : Prop
  environmentProtectedForFutureGenerations : Prop
  reasonableLegislativeMeasures : List EnvironmentalMeasure
  reasonableOtherMeasures : List EnvironmentalMeasure
  /-- These are explicit interpretive/evidential inputs. A measure is not
  deemed reasonable merely because it appears in a list or is labelled as
  reasonable by the model. -/
  legislativeMeasuresAreReasonable : Prop
  otherMeasuresAreReasonable : Prop
  economicAndSocialDevelopmentJustifiablyPromoted : Prop

def EnvironmentalRight.guaranteed (r : EnvironmentalRight) : Prop :=
  r.environmentNotHarmfulToHealthOrWellbeing ∧
  r.environmentProtectedForPresentGenerations ∧
  r.environmentProtectedForFutureGenerations ∧
  r.legislativeMeasuresAreReasonable ∧
  r.otherMeasuresAreReasonable ∧
  r.reasonableLegislativeMeasures ≠ [] ∧
  r.reasonableOtherMeasures ≠ [] ∧
  (∀ m, m ∈ section24EnvironmentalMeasures →
    m ∈ r.reasonableLegislativeMeasures ∨ m ∈ r.reasonableOtherMeasures) ∧
  r.economicAndSocialDevelopmentJustifiablyPromoted

/-- Section 24's opening words confer both environmental rights on everyone.
The person domain is unrestricted: no citizenship or other status condition is
introduced. -/
structure Section24UniversalEnvironmentalEntitlement (Person : Type) where
  rightToEnvironmentNotHarmfulToHealthOrWellbeing : Person → Prop
  rightToEnvironmentProtectedForPresentAndFutureGenerations : Person → Prop
  universalRights :
    ∀ person,
      rightToEnvironmentNotHarmfulToHealthOrWellbeing person ∧
      rightToEnvironmentProtectedForPresentAndFutureGenerations person

theorem section24_everyone_has_right_to_environment_not_harmful_to_health_or_wellbeing
    {Person : Type} (right : Section24UniversalEnvironmentalEntitlement Person)
    (person : Person) :
    right.rightToEnvironmentNotHarmfulToHealthOrWellbeing person :=
  (right.universalRights person).1

theorem section24_everyone_has_right_to_environment_protected_for_present_and_future_generations
    {Person : Type} (right : Section24UniversalEnvironmentalEntitlement Person)
    (person : Person) :
    right.rightToEnvironmentProtectedForPresentAndFutureGenerations person :=
  (right.universalRights person).2

/-- Section 24(b) requires both forms of measures, and their
reasonableness remains an explicit premise rather than a label-based
inference. -/
theorem section24_environmental_right_uses_both_measure_forms
    (right : EnvironmentalRight) (h : right.guaranteed) :
    right.reasonableLegislativeMeasures ≠ [] ∧
      right.reasonableOtherMeasures ≠ [] := by
  rcases h with ⟨_, _, _, _, _, hLegislative, hOther, _, _⟩
  exact ⟨hLegislative, hOther⟩

theorem section24_b_requires_reasonable_legislative_and_other_measures
    (right : EnvironmentalRight) (h : right.guaranteed) :
    right.legislativeMeasuresAreReasonable ∧
      right.otherMeasuresAreReasonable := by
  rcases h with ⟨_, _, _, hLegislative, hOther, _, _, _, _⟩
  exact ⟨hLegislative, hOther⟩

theorem section24_environmental_right_covers_all_three_measure_aims
    (right : EnvironmentalRight) (h : right.guaranteed) :
    ∀ measure, measure ∈ section24EnvironmentalMeasures →
      measure ∈ right.reasonableLegislativeMeasures ∨
        measure ∈ right.reasonableOtherMeasures := by
  rcases h with ⟨_, _, _, _, _, _, _, hMeasures, _⟩
  exact hMeasures

theorem section24_b_requires_pollution_prevention
    (right : EnvironmentalRight) (h : right.guaranteed) :
    EnvironmentalMeasure.preventPollutionAndEcologicalDegradation ∈
      right.reasonableLegislativeMeasures ∨
    EnvironmentalMeasure.preventPollutionAndEcologicalDegradation ∈
      right.reasonableOtherMeasures :=
  section24_environmental_right_covers_all_three_measure_aims right h
    .preventPollutionAndEcologicalDegradation
    (by simp [section24EnvironmentalMeasures])

theorem section24_b_requires_conservation
    (right : EnvironmentalRight) (h : right.guaranteed) :
    EnvironmentalMeasure.promoteConservation ∈
      right.reasonableLegislativeMeasures ∨
    EnvironmentalMeasure.promoteConservation ∈
      right.reasonableOtherMeasures :=
  section24_environmental_right_covers_all_three_measure_aims right h
    .promoteConservation
    (by simp [section24EnvironmentalMeasures])

theorem section24_b_requires_ecologically_sustainable_development_and_resource_use
    (right : EnvironmentalRight) (h : right.guaranteed) :
    EnvironmentalMeasure.secureEcologicallySustainableDevelopmentAndResourceUse ∈
      right.reasonableLegislativeMeasures ∨
    EnvironmentalMeasure.secureEcologicallySustainableDevelopmentAndResourceUse ∈
      right.reasonableOtherMeasures :=
  section24_environmental_right_covers_all_three_measure_aims right h
    .secureEcologicallySustainableDevelopmentAndResourceUse
    (by simp [section24EnvironmentalMeasures])

theorem section24_ecologically_sustainable_development_retains_justifiable_development_qualification
    (right : EnvironmentalRight) (h : right.guaranteed) :
    right.economicAndSocialDevelopmentJustifiablyPromoted := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hDevelopment⟩
  exact hDevelopment

theorem section24_sustainable_development_measure_retains_justifiable_development_qualification
    (right : EnvironmentalRight) (h : right.guaranteed) :
    (EnvironmentalMeasure.secureEcologicallySustainableDevelopmentAndResourceUse ∈
      right.reasonableLegislativeMeasures ∨
     EnvironmentalMeasure.secureEcologicallySustainableDevelopmentAndResourceUse ∈
      right.reasonableOtherMeasures) ∧
      right.economicAndSocialDevelopmentJustifiablyPromoted := by
  rcases h with ⟨_, _, _, _, _, _, _, hMeasures, hDevelopment⟩
  exact ⟨hMeasures
    .secureEcologicallySustainableDevelopmentAndResourceUse
    (by simp [section24EnvironmentalMeasures]), hDevelopment⟩

/-- A section 24(b) model that omits legislative measures cannot satisfy the
constitutional implementation form, even if it includes other measures. -/
def section24_omits_legislative_measures : EnvironmentalRight where
  environmentNotHarmfulToHealthOrWellbeing := True
  environmentProtectedForPresentGenerations := True
  environmentProtectedForFutureGenerations := True
  reasonableLegislativeMeasures := []
  reasonableOtherMeasures := section24EnvironmentalMeasures
  legislativeMeasuresAreReasonable := True
  otherMeasuresAreReasonable := True
  economicAndSocialDevelopmentJustifiablyPromoted := True

theorem section24_legislative_measures_are_required :
    ¬ section24_omits_legislative_measures.guaranteed := by
  intro h
  rcases h with ⟨_, _, _, _, _, hLegislative, _, _, _⟩
  simp [section24_omits_legislative_measures] at hLegislative

/-- A section 24(b) model that omits other measures cannot satisfy the
constitutional implementation form, even if it includes legislative measures. -/
def section24_omits_other_measures : EnvironmentalRight where
  environmentNotHarmfulToHealthOrWellbeing := True
  environmentProtectedForPresentGenerations := True
  environmentProtectedForFutureGenerations := True
  reasonableLegislativeMeasures := section24EnvironmentalMeasures
  reasonableOtherMeasures := []
  legislativeMeasuresAreReasonable := True
  otherMeasuresAreReasonable := True
  economicAndSocialDevelopmentJustifiablyPromoted := True

theorem section24_other_measures_are_required :
    ¬ section24_omits_other_measures.guaranteed := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, hOther, _, _⟩
  simp [section24_omits_other_measures] at hOther

/-- Omitting pollution prevention from both measure forms violates section
24(b), even if conservation and sustainable development are addressed. -/
def section24_omits_pollution_prevention : EnvironmentalRight where
  environmentNotHarmfulToHealthOrWellbeing := True
  environmentProtectedForPresentGenerations := True
  environmentProtectedForFutureGenerations := True
  reasonableLegislativeMeasures :=
    [.promoteConservation, .secureEcologicallySustainableDevelopmentAndResourceUse]
  reasonableOtherMeasures :=
    [.promoteConservation, .secureEcologicallySustainableDevelopmentAndResourceUse]
  legislativeMeasuresAreReasonable := True
  otherMeasuresAreReasonable := True
  economicAndSocialDevelopmentJustifiablyPromoted := True

theorem section24_pollution_prevention_is_required :
    ¬ section24_omits_pollution_prevention.guaranteed := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, hMeasures, _⟩
  have hMissing := hMeasures .preventPollutionAndEcologicalDegradation
    (by simp [section24EnvironmentalMeasures])
  simp [section24_omits_pollution_prevention] at hMissing

/-- Omitting conservation from both measure forms violates section 24(b),
even if the other two measure aims are addressed. -/
def section24_omits_conservation : EnvironmentalRight where
  environmentNotHarmfulToHealthOrWellbeing := True
  environmentProtectedForPresentGenerations := True
  environmentProtectedForFutureGenerations := True
  reasonableLegislativeMeasures :=
    [.preventPollutionAndEcologicalDegradation, .secureEcologicallySustainableDevelopmentAndResourceUse]
  reasonableOtherMeasures :=
    [.preventPollutionAndEcologicalDegradation, .secureEcologicallySustainableDevelopmentAndResourceUse]
  legislativeMeasuresAreReasonable := True
  otherMeasuresAreReasonable := True
  economicAndSocialDevelopmentJustifiablyPromoted := True

theorem section24_conservation_is_required :
    ¬ section24_omits_conservation.guaranteed := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, hMeasures, _⟩
  have hMissing := hMeasures .promoteConservation
    (by simp [section24EnvironmentalMeasures])
  simp [section24_omits_conservation] at hMissing

/-- Omitting sustainable development and natural-resource use from both
measure forms violates section 24(b), even if the other two aims are met. -/
def section24_omits_sustainable_development : EnvironmentalRight where
  environmentNotHarmfulToHealthOrWellbeing := True
  environmentProtectedForPresentGenerations := True
  environmentProtectedForFutureGenerations := True
  reasonableLegislativeMeasures :=
    [.preventPollutionAndEcologicalDegradation, .promoteConservation]
  reasonableOtherMeasures :=
    [.preventPollutionAndEcologicalDegradation, .promoteConservation]
  legislativeMeasuresAreReasonable := True
  otherMeasuresAreReasonable := True
  economicAndSocialDevelopmentJustifiablyPromoted := True

theorem section24_sustainable_development_is_required :
    ¬ section24_omits_sustainable_development.guaranteed := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, hMeasures, _⟩
  have hMissing := hMeasures .secureEcologicallySustainableDevelopmentAndResourceUse
    (by simp [section24EnvironmentalMeasures])
  simp [section24_omits_sustainable_development] at hMissing

/-- Section 25(1)–(3): deprivation, expropriation and compensation are
separate legal questions. -/
structure PropertyDeprivation where
  deprivationOccurs : Prop
  lawOfGeneralApplication : Prop
  deprivationNotArbitrary : Prop
  noLawPermitsArbitraryDeprivation : Prop

def PropertyDeprivation.permitted (p : PropertyDeprivation) : Prop :=
  p.noLawPermitsArbitraryDeprivation ∧
    (p.deprivationOccurs →
      p.lawOfGeneralApplication ∧ p.deprivationNotArbitrary)

theorem section25_1_no_law_may_permit_arbitrary_deprivation
    (p : PropertyDeprivation) (h : p.permitted) :
    p.noLawPermitsArbitraryDeprivation :=
  h.1

theorem section25_1_deprivation_requires_general_law_and_non_arbitrariness
    (p : PropertyDeprivation) (h : p.permitted)
    (hDeprivation : p.deprivationOccurs) :
    p.lawOfGeneralApplication ∧ p.deprivationNotArbitrary :=
  h.2 hDeprivation

/-- Section 25(1): the deprivation rule is person-indexed, and the separate
prohibition on laws permitting arbitrary deprivation is retained globally. -/
structure Section25UniversalPropertyProtection (Person : Type) where
  propertyHolder : Person → Prop
  deprivationOccurs : Person → Prop
  deprivationInTermsOfGeneralApplicationLaw : Person → Prop
  deprivationNotArbitrary : Person → Prop
  noLawPermitsArbitraryDeprivation : Prop
  noLawPermitsArbitraryDeprivationEvidence : noLawPermitsArbitraryDeprivation
  protection :
    ∀ person, propertyHolder person → deprivationOccurs person →
      deprivationInTermsOfGeneralApplicationLaw person ∧
      deprivationNotArbitrary person

def Section25UniversalPropertyProtection.atPerson
    {Person : Type} (right : Section25UniversalPropertyProtection Person)
    (person : Person) : PropertyDeprivation :=
  { deprivationOccurs := right.propertyHolder person ∧ right.deprivationOccurs person
    lawOfGeneralApplication := right.deprivationInTermsOfGeneralApplicationLaw person
    deprivationNotArbitrary := right.deprivationNotArbitrary person
    noLawPermitsArbitraryDeprivation := right.noLawPermitsArbitraryDeprivation }

theorem section25_universal_property_model_instantiates_compact_record
    {Person : Type} (right : Section25UniversalPropertyProtection Person)
    (person : Person) :
    (right.atPerson person).permitted := by
  change right.noLawPermitsArbitraryDeprivation ∧
    ((right.propertyHolder person ∧ right.deprivationOccurs person) →
      right.deprivationInTermsOfGeneralApplicationLaw person ∧
      right.deprivationNotArbitrary person)
  refine ⟨right.noLawPermitsArbitraryDeprivationEvidence, ?_⟩
  intro hDeprivation
  exact right.protection person hDeprivation.1 hDeprivation.2

/-- The five circumstances expressly enumerated in section 25(3), plus an
open constructor for any additional circumstance that is relevant in a
particular case. The word "including" makes the constitutional list
illustrative rather than exhaustive. -/
inductive CompensationCircumstance where
  | currentUse
  | historyOfAcquisitionAndUse
  | marketValue
  | directStateInvestmentAndSubsidy
  | purposeOfExpropriation
  | otherRelevantCircumstance (description : String)
  deriving DecidableEq, Repr

/-- This list contains exactly the five express examples in section 25(3);
it is not the closed universe of all circumstances that may be relevant. -/
def section25CompensationCircumstances : List CompensationCircumstance :=
  [ .currentUse, .historyOfAcquisitionAndUse, .marketValue
  , .directStateInvestmentAndSubsidy, .purposeOfExpropriation ]

theorem section25_compensation_catalogue_is_duplicate_free :
    section25CompensationCircumstances.Nodup := by
  decide

theorem section25_express_compensation_factors_are_listed :
    section25CompensationCircumstances =
      [ .currentUse, .historyOfAcquisitionAndUse, .marketValue
      , .directStateInvestmentAndSubsidy, .purposeOfExpropriation ] := by
  rfl

theorem section25_additional_relevant_circumstances_remain_representable
    (description : String) :
    CompensationCircumstance.otherRelevantCircumstance description =
      .otherRelevantCircumstance description := by
  rfl

structure PropertyExpropriation where
  expropriationOccurs : Prop
  lawOfGeneralApplication : Prop
  publicPurposeOrPublicInterest : Prop
  compensationPayable : Prop
  compensationAmountTimeAndMannerAgreedOrDecidedOrApprovedByCourt : Prop
  compensationJustAndEquitable : Prop
  equitableBalanceOfPublicAndAffectedInterests : Prop
  /-- Every circumstance found relevant in this particular case, including
  additional circumstances beyond the five express examples. -/
  relevantCircumstances : List CompensationCircumstance
  circumstancesTakenIntoAccount : List CompensationCircumstance
  relevantCircumstancesConsidered : Prop

def PropertyExpropriation.permitted (p : PropertyExpropriation) : Prop :=
  p.expropriationOccurs →
    p.lawOfGeneralApplication ∧ p.publicPurposeOrPublicInterest ∧
    p.compensationPayable ∧
    p.compensationAmountTimeAndMannerAgreedOrDecidedOrApprovedByCourt ∧
    p.compensationJustAndEquitable ∧
    p.equitableBalanceOfPublicAndAffectedInterests ∧
    (∀ circumstance, circumstance ∈ p.relevantCircumstances →
      circumstance ∈ p.circumstancesTakenIntoAccount) ∧
    p.relevantCircumstancesConsidered

theorem expropriationConsidersEveryRelevantCompensationCircumstance
    (p : PropertyExpropriation)
    (h : p.permitted)
    (hExpropriation : p.expropriationOccurs) :
    ∀ circumstance, circumstance ∈ p.relevantCircumstances →
      circumstance ∈ p.circumstancesTakenIntoAccount := by
  rcases h hExpropriation with
    ⟨_, _, _, _, _, _, hCircumstances, _⟩
  exact hCircumstances

/-- Section 25(2)(a): an expropriation must be in terms of a law of general
application and for a public purpose or in the public interest. -/
theorem section25_2_1_expropriation_requires_general_law_and_public_purpose_or_interest
    (p : PropertyExpropriation)
    (h : p.permitted)
    (hExpropriation : p.expropriationOccurs) :
    p.lawOfGeneralApplication ∧ p.publicPurposeOrPublicInterest := by
  rcases h hExpropriation with ⟨hLaw, hPurpose, _, _, _, _, _, _⟩
  exact ⟨hLaw, hPurpose⟩

/-- Section 25(2)(b): compensation must be payable, and its amount, time and
manner of payment must have been agreed or judicially decided/approved. -/
theorem section25_2_2_expropriation_requires_payable_compensation_and_authorised_determination
    (p : PropertyExpropriation)
    (h : p.permitted)
    (hExpropriation : p.expropriationOccurs) :
    p.compensationPayable ∧
      p.compensationAmountTimeAndMannerAgreedOrDecidedOrApprovedByCourt := by
  rcases h hExpropriation with ⟨_, _, hPayable, hDetermination, _, _, _, _⟩
  exact ⟨hPayable, hDetermination⟩

/-- Section 25(2): when an expropriation occurs, each constitutional
condition is cumulative: general law, public purpose or public interest,
payable compensation, an authorised determination of its amount/time/manner,
and just-and-equitable compensation reflecting an equitable balance. All
relevant circumstances, including any additional relevant factor, must be
considered. -/
theorem section25_2_expropriation_requires_full_constitutional_conditions
    (p : PropertyExpropriation)
    (h : p.permitted)
    (hExpropriation : p.expropriationOccurs) :
    p.lawOfGeneralApplication ∧
      p.publicPurposeOrPublicInterest ∧
      p.compensationPayable ∧
      p.compensationAmountTimeAndMannerAgreedOrDecidedOrApprovedByCourt ∧
      p.compensationJustAndEquitable ∧
      p.equitableBalanceOfPublicAndAffectedInterests ∧
      p.relevantCircumstancesConsidered := by
  rcases h hExpropriation with
    ⟨hLaw, hPurpose, hPayable, hDetermination, hJust, hBalance, _hFactors, hRelevant⟩
  exact ⟨hLaw, hPurpose, hPayable, hDetermination, hJust, hBalance, hRelevant⟩

/-- Section 25(3): compensation is not merely a market-value calculation.
The model requires just-and-equitable compensation and an equitable balance
between public and affected interests, with every relevant circumstance
taken into account. -/
theorem section25_3_compensation_requires_just_and_equitable_balance
    (p : PropertyExpropriation)
    (h : p.permitted)
    (hExpropriation : p.expropriationOccurs) :
    p.compensationJustAndEquitable ∧
      p.equitableBalanceOfPublicAndAffectedInterests ∧
      (∀ circumstance, circumstance ∈ p.relevantCircumstances →
        circumstance ∈ p.circumstancesTakenIntoAccount) := by
  rcases h hExpropriation with
    ⟨_, _, _, _, hJust, hBalance, hFactors, _⟩
  exact ⟨hJust, hBalance, hFactors⟩

/-- Each express section 25(3) example must be considered if it is relevant
in the particular expropriation. -/
theorem section25_3_current_use_is_considered_when_relevant
    (p : PropertyExpropriation) (h : p.permitted)
    (hExpropriation : p.expropriationOccurs)
    (hRelevant : CompensationCircumstance.currentUse ∈ p.relevantCircumstances) :
    CompensationCircumstance.currentUse ∈ p.circumstancesTakenIntoAccount :=
  expropriationConsidersEveryRelevantCompensationCircumstance
    p h hExpropriation .currentUse hRelevant

theorem section25_3_history_of_acquisition_and_use_is_considered_when_relevant
    (p : PropertyExpropriation) (h : p.permitted)
    (hExpropriation : p.expropriationOccurs)
    (hRelevant : CompensationCircumstance.historyOfAcquisitionAndUse ∈ p.relevantCircumstances) :
    CompensationCircumstance.historyOfAcquisitionAndUse ∈ p.circumstancesTakenIntoAccount :=
  expropriationConsidersEveryRelevantCompensationCircumstance
    p h hExpropriation .historyOfAcquisitionAndUse hRelevant

theorem section25_3_market_value_is_considered_when_relevant
    (p : PropertyExpropriation) (h : p.permitted)
    (hExpropriation : p.expropriationOccurs)
    (hRelevant : CompensationCircumstance.marketValue ∈ p.relevantCircumstances) :
    CompensationCircumstance.marketValue ∈ p.circumstancesTakenIntoAccount :=
  expropriationConsidersEveryRelevantCompensationCircumstance
    p h hExpropriation .marketValue hRelevant

theorem section25_3_state_investment_and_subsidy_are_considered_when_relevant
    (p : PropertyExpropriation) (h : p.permitted)
    (hExpropriation : p.expropriationOccurs)
    (hRelevant : CompensationCircumstance.directStateInvestmentAndSubsidy ∈ p.relevantCircumstances) :
    CompensationCircumstance.directStateInvestmentAndSubsidy ∈ p.circumstancesTakenIntoAccount :=
  expropriationConsidersEveryRelevantCompensationCircumstance
    p h hExpropriation .directStateInvestmentAndSubsidy hRelevant

theorem section25_3_purpose_of_expropriation_is_considered_when_relevant
    (p : PropertyExpropriation) (h : p.permitted)
    (hExpropriation : p.expropriationOccurs)
    (hRelevant : CompensationCircumstance.purposeOfExpropriation ∈ p.relevantCircumstances) :
    CompensationCircumstance.purposeOfExpropriation ∈ p.circumstancesTakenIntoAccount :=
  expropriationConsidersEveryRelevantCompensationCircumstance
    p h hExpropriation .purposeOfExpropriation hRelevant

/-- Section 25(3) does not make every illustrative listed factor relevant
in every expropriation. Relevance is assessed in the particular case. -/
theorem section25DoesNotRequireEveryListedFactorInEveryCase :
    ∃ p : PropertyExpropriation,
      p.permitted ∧
      (∀ circumstance, circumstance ∈ section25CompensationCircumstances →
        circumstance ∉ p.relevantCircumstances) := by
  let p : PropertyExpropriation :=
    { expropriationOccurs := True
      lawOfGeneralApplication := True
      publicPurposeOrPublicInterest := True
      compensationPayable := True
      compensationAmountTimeAndMannerAgreedOrDecidedOrApprovedByCourt := True
      compensationJustAndEquitable := True
      equitableBalanceOfPublicAndAffectedInterests := True
      relevantCircumstances := []
      circumstancesTakenIntoAccount := []
      relevantCircumstancesConsidered := True }
  refine ⟨p, ?_, ?_⟩
  · simp [PropertyExpropriation.permitted, p]
  · intro circumstance hListed
    simp [p]

/-- A non-vacuous section 25(3) witness: a non-empty proper subset of the
five express examples is relevant in this case, and every relevant factor is
considered. Additional non-enumerated circumstances remain representable. -/
theorem section25_3_nonempty_proper_subset_of_relevant_factors_is_sufficient :
    ∃ p : PropertyExpropriation,
      p.permitted ∧
      p.relevantCircumstances ≠ [] ∧
      p.relevantCircumstances.length <
        section25CompensationCircumstances.length ∧
      (∀ circumstance,
        circumstance ∈ p.relevantCircumstances →
        circumstance ∈ p.circumstancesTakenIntoAccount) := by
  let relevant : List CompensationCircumstance :=
    [.currentUse, .marketValue]
  let p : PropertyExpropriation :=
    { expropriationOccurs := True
      lawOfGeneralApplication := True
      publicPurposeOrPublicInterest := True
      compensationPayable := True
      compensationAmountTimeAndMannerAgreedOrDecidedOrApprovedByCourt := True
      compensationJustAndEquitable := True
      equitableBalanceOfPublicAndAffectedInterests := True
      relevantCircumstances := relevant
      circumstancesTakenIntoAccount := relevant
      relevantCircumstancesConsidered := True }
  refine ⟨p, ?_, ?_, ?_, ?_⟩
  · simp [PropertyExpropriation.permitted, p, relevant]
  · simp [p, relevant]
  · simp [p, relevant, section25CompensationCircumstances]
  · intro circumstance hRelevant
    exact hRelevant

/-- Section 25(4): "property" is not confined to land, and public interest
includes the constitutional commitment to land reform and equitable access
to all South Africa's natural resources. -/
structure Section25PropertyAndPublicInterestScope where
  propertyIsNotLimitedToLand : Prop
  publicInterestIncludesNationalCommitmentToLandReform : Prop
  publicInterestIncludesReformForEquitableAccessToAllNaturalResources : Prop

def Section25PropertyAndPublicInterestScope.complete
    (s : Section25PropertyAndPublicInterestScope) : Prop :=
  s.propertyIsNotLimitedToLand ∧
  s.publicInterestIncludesNationalCommitmentToLandReform ∧
  s.publicInterestIncludesReformForEquitableAccessToAllNaturalResources

theorem section25_4_property_is_not_limited_to_land
    (s : Section25PropertyAndPublicInterestScope) (h : s.complete) :
    s.propertyIsNotLimitedToLand :=
  h.1

theorem section25_4_public_interest_includes_land_reform_and_equitable_natural_resource_access
    (s : Section25PropertyAndPublicInterestScope) (h : s.complete) :
    s.publicInterestIncludesNationalCommitmentToLandReform ∧
    s.publicInterestIncludesReformForEquitableAccessToAllNaturalResources :=
  ⟨h.2.1, h.2.2⟩

theorem section25_4_1_public_interest_includes_land_reform
    (s : Section25PropertyAndPublicInterestScope) (h : s.complete) :
    s.publicInterestIncludesNationalCommitmentToLandReform :=
  h.2.1

theorem section25_4_1_public_interest_includes_equitable_access_to_all_natural_resources
    (s : Section25PropertyAndPublicInterestScope) (h : s.complete) :
    s.publicInterestIncludesReformForEquitableAccessToAllNaturalResources :=
  h.2.2

theorem section25_4_2_property_is_not_limited_to_land
    (s : Section25PropertyAndPublicInterestScope) (h : s.complete) :
    s.propertyIsNotLimitedToLand :=
  h.1

/-- Sections 25(5)–(9): land access, tenure security, restitution/redress and
land-reform measures are kept distinct. The two tenure remedies and the two
restitution remedies are represented as alternatives, not cumulative duties. -/
structure LandReformObligation where
  reasonableLegislativeMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess : Prop
  reasonableOtherMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess : Prop
  legallyInsecureTenureDueToPastRacialDiscrimination : Prop
  legallySecureTenureProvidedAsLegislationProvides : Prop
  comparableRedressProvidedAsLegislationProvides : Prop
  dispossessionAfter19June1913DueToPastRacialDiscrimination : Prop
  restitutionOfPropertyProvidedAsLegislationProvides : Prop
  equitableRedressProvidedAsLegislationProvides : Prop
  /-- Section 25(8) protects the state's ability to take qualifying land,
  water and related reform measures; this is distinct from the condition
  governing a departure from another section 25 provision. -/
  stateNotImpededFromTakingQualifyingReformMeasures : Prop
  reformMeasureDepartsFromSection25 : Prop
  reformMeasureForLandWaterOrRelatedReformToRedressPastRacialDiscrimination : Prop
  section36CompliantWhereDepartureOccurs : Prop
  /-- Section 25(9) is a distinct legislative duty; it is not a universal
  precondition to the operation of the section 25(5)–(8) obligations. -/
  section25Subsection9LegislationEnacted : Prop

def LandReformObligation.compliant (r : LandReformObligation) : Prop :=
  r.reasonableLegislativeMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess ∧
  r.reasonableOtherMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess ∧
  r.stateNotImpededFromTakingQualifyingReformMeasures ∧
  (r.legallyInsecureTenureDueToPastRacialDiscrimination →
    r.legallySecureTenureProvidedAsLegislationProvides ∨
    r.comparableRedressProvidedAsLegislationProvides) ∧
  (r.dispossessionAfter19June1913DueToPastRacialDiscrimination →
    r.restitutionOfPropertyProvidedAsLegislationProvides ∨
    r.equitableRedressProvidedAsLegislationProvides) ∧
  (r.reformMeasureDepartsFromSection25 →
    r.reformMeasureForLandWaterOrRelatedReformToRedressPastRacialDiscrimination ∧
    r.section36CompliantWhereDepartureOccurs)

/-- Section 25(5): both reasonable legislative and other measures, within
available resources, are required to foster equitable citizen access to land. -/
theorem section25_5_requires_both_measure_forms_within_available_resources
    (r : LandReformObligation) (h : r.compliant) :
    r.reasonableLegislativeMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess ∧
    r.reasonableOtherMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess :=
  ⟨h.1, h.2.1⟩

/-- Section 25(6): where qualifying tenure insecurity exists, legislation
must provide either legally secure tenure or comparable redress. -/
theorem section25_6_tenure_or_comparable_redress_are_alternatives
    (r : LandReformObligation) (h : r.compliant)
    (hInsecure : r.legallyInsecureTenureDueToPastRacialDiscrimination) :
    r.legallySecureTenureProvidedAsLegislationProvides ∨
      r.comparableRedressProvidedAsLegislationProvides :=
  h.2.2.2.1 hInsecure

/-- Section 25(7): where qualifying post-1913 dispossession exists, legislation
must provide either restitution of the property or equitable redress. -/
theorem section25_7_restitution_or_equitable_redress_are_alternatives
    (r : LandReformObligation) (h : r.compliant)
    (hDispossessed : r.dispossessionAfter19June1913DueToPastRacialDiscrimination) :
    r.restitutionOfPropertyProvidedAsLegislationProvides ∨
      r.equitableRedressProvidedAsLegislationProvides :=
  h.2.2.2.2.1 hDispossessed

/-- Section 25(8) prevents the rest of section 25 from impeding the
state's qualifying land, water and related reform measures. -/
theorem section25_8_state_must_not_be_impeded_from_qualifying_reform
    (r : LandReformObligation) (h : r.compliant) :
    r.stateNotImpededFromTakingQualifyingReformMeasures :=
  h.2.2.1

/-- Section 25(8): a departure is permitted only for land, water or related
reform directed at redressing past racial discrimination, and only if the
departure complies with section 36(1). -/
theorem section25_8_reform_departure_requires_purpose_and_section36
    (r : LandReformObligation) (h : r.compliant)
    (hDeparture : r.reformMeasureDepartsFromSection25) :
    r.reformMeasureForLandWaterOrRelatedReformToRedressPastRacialDiscrimination ∧
      r.section36CompliantWhereDepartureOccurs :=
  h.2.2.2.2.2 hDeparture

/-- Section 25(9): Parliament's enactment duty is tracked independently from
the case-specific tenure, restitution and land-access compliance assessment. -/
def LandReformObligation.legislativeDutyDischarged
    (r : LandReformObligation) : Prop :=
  r.section25Subsection9LegislationEnacted

/-- Section 25(9) imposes a distinct mandatory duty on Parliament to enact
the legislation referred to in subsection (6). -/
theorem section25_9_parliament_must_enact_subsection6_legislation
    (r : LandReformObligation) (h : r.legislativeDutyDischarged) :
    r.section25Subsection9LegislationEnacted :=
  h

theorem landReformAssessmentDoesNotConflateSection25NineDuty
    (r : LandReformObligation)
    (hLegislativeMeasures :
      r.reasonableLegislativeMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess)
    (hOtherMeasures :
      r.reasonableOtherMeasuresWithinAvailableResourcesForCitizensToGainEquitableLandAccess)
    (hNoInsecureTenure :
      ¬ r.legallyInsecureTenureDueToPastRacialDiscrimination)
    (hNoQualifyingDispossession :
      ¬ r.dispossessionAfter19June1913DueToPastRacialDiscrimination)
    (hNoImpediment : r.stateNotImpededFromTakingQualifyingReformMeasures)
    (hNoDeparture : ¬ r.reformMeasureDepartsFromSection25)
    (hLegislationAbsent : ¬ r.legislativeDutyDischarged) :
    r.compliant ∧ ¬ r.legislativeDutyDischarged := by
  refine ⟨?_, hLegislationAbsent⟩
  refine ⟨hLegislativeMeasures, hOtherMeasures, hNoImpediment, ?_, ?_, ?_⟩
  · intro h
    exact False.elim (hNoInsecureTenure h)
  · intro h
    exact False.elim (hNoQualifyingDispossession h)
  · intro h
    exact False.elim (hNoDeparture h)

/-- Section 26: access and progressive-realisation duties are distinct
from the procedural protections triggered by an eviction or demolition. -/
structure HousingRight where
  accessToAdequateHousing : Prop
  reasonableLegislativeMeasuresWithinAvailableResources : Prop
  reasonableOtherMeasuresWithinAvailableResources : Prop
  progressiveRealisation : Prop
  evictionOrDemolitionOccurs : Prop
  evictionOrDemolitionOnlyByCourtOrder : Prop
  allRelevantCircumstancesConsideredBeforeOrder : Prop
  noLegislationPermittingArbitraryEvictions : Prop

def HousingRight.guaranteed (r : HousingRight) : Prop :=
  r.accessToAdequateHousing ∧
  r.reasonableLegislativeMeasuresWithinAvailableResources ∧
  r.reasonableOtherMeasuresWithinAvailableResources ∧
  r.progressiveRealisation ∧
  (r.evictionOrDemolitionOccurs →
    r.evictionOrDemolitionOnlyByCourtOrder ∧
    r.allRelevantCircumstancesConsideredBeforeOrder) ∧
  r.noLegislationPermittingArbitraryEvictions

theorem section26_2_requires_both_measure_forms_and_progressive_realisation
    (r : HousingRight) (h : r.guaranteed) :
    r.reasonableLegislativeMeasuresWithinAvailableResources ∧
      r.reasonableOtherMeasuresWithinAvailableResources ∧
      r.progressiveRealisation := by
  rcases h with ⟨_, hLegislative, hOther, hProgressive, _, _⟩
  exact ⟨hLegislative, hOther, hProgressive⟩

theorem housingEvictionRequiresCourtOrderAndCircumstances
    (r : HousingRight)
    (h : r.guaranteed)
    (hEviction : r.evictionOrDemolitionOccurs) :
    r.evictionOrDemolitionOnlyByCourtOrder ∧
      r.allRelevantCircumstancesConsideredBeforeOrder := by
  rcases h with ⟨_, _, _, _, hEvictionRules, _⟩
  exact hEvictionRules hEviction

/-- Section 26(3) separately prohibits legislation permitting arbitrary
evictions; this prohibition does not depend on an eviction occurring. -/
theorem section26_3_no_legislation_may_permit_arbitrary_evictions
    (r : HousingRight) (h : r.guaranteed) :
    r.noLegislationPermittingArbitraryEvictions :=
  h.2.2.2.2.2

/-- Section 26(3): the court-order and prior-consideration safeguards apply
when an eviction or demolition occurs. -/
theorem section26_3_eviction_requires_court_order_and_all_relevant_circumstances
    (r : HousingRight) (h : r.guaranteed)
    (hEviction : r.evictionOrDemolitionOccurs) :
    r.evictionOrDemolitionOnlyByCourtOrder ∧
      r.allRelevantCircumstancesConsideredBeforeOrder :=
  housingEvictionRequiresCourtOrderAndCircumstances r h hEviction

/-- A housing model with an eviction or demolition but no court order
violates section 26(3). -/
def section26_3_omits_court_order : HousingRight where
  accessToAdequateHousing := True
  reasonableLegislativeMeasuresWithinAvailableResources := True
  reasonableOtherMeasuresWithinAvailableResources := True
  progressiveRealisation := True
  evictionOrDemolitionOccurs := True
  evictionOrDemolitionOnlyByCourtOrder := False
  allRelevantCircumstancesConsideredBeforeOrder := True
  noLegislationPermittingArbitraryEvictions := True

theorem section26_3_court_order_is_required :
    ¬ section26_3_omits_court_order.guaranteed := by
  simp [HousingRight.guaranteed, section26_3_omits_court_order]

/-- A housing model that omits prior consideration of all relevant
circumstances violates section 26(3). -/
def section26_3_omits_relevant_circumstances : HousingRight where
  accessToAdequateHousing := True
  reasonableLegislativeMeasuresWithinAvailableResources := True
  reasonableOtherMeasuresWithinAvailableResources := True
  progressiveRealisation := True
  evictionOrDemolitionOccurs := True
  evictionOrDemolitionOnlyByCourtOrder := True
  allRelevantCircumstancesConsideredBeforeOrder := False
  noLegislationPermittingArbitraryEvictions := True

theorem section26_3_all_relevant_circumstances_are_required :
    ¬ section26_3_omits_relevant_circumstances.guaranteed := by
  simp [HousingRight.guaranteed, section26_3_omits_relevant_circumstances]

/-- The statutory prohibition on arbitrary-eviction legislation is
independent of whether an eviction is presently occurring. -/
def section26_3_arbitrary_eviction_legislation_countermodel : HousingRight where
  accessToAdequateHousing := True
  reasonableLegislativeMeasuresWithinAvailableResources := True
  reasonableOtherMeasuresWithinAvailableResources := True
  progressiveRealisation := True
  evictionOrDemolitionOccurs := False
  evictionOrDemolitionOnlyByCourtOrder := True
  allRelevantCircumstancesConsideredBeforeOrder := True
  noLegislationPermittingArbitraryEvictions := False

theorem section26_3_arbitrary_eviction_legislation_is_prohibited :
    ¬ section26_3_arbitrary_eviction_legislation_countermodel.guaranteed := by
  simp [HousingRight.guaranteed, section26_3_arbitrary_eviction_legislation_countermodel]

/-- Section 26(1): every person has the right to access adequate housing. -/
structure Section26UniversalHousingEntitlement (Person : Type) where
  rightToAccessAdequateHousing : Person → Prop
  universalAccess : ∀ person, rightToAccessAdequateHousing person

theorem section26_everyone_has_right_to_access_adequate_housing
    {Person : Type} (right : Section26UniversalHousingEntitlement Person)
    (person : Person) :
    right.rightToAccessAdequateHousing person :=
  right.universalAccess person


/-- Section 21: movement and exit belong to everyone; entry, remaining,
residence and passport rights are reserved by the text to citizens. -/
structure Section21UniversalMovementAndResidenceEntitlement (Person : Type) where
  citizen : Person → Prop
  hasFreedomOfMovement : Person → Prop
  mayLeaveRepublic : Person → Prop
  mayEnterRepublic : Person → Prop
  mayRemainInRepublic : Person → Prop
  mayResideAnywhereInRepublic : Person → Prop
  hasRightToPassport : Person → Prop
  universalMovement : ∀ person, hasFreedomOfMovement person
  universalExit : ∀ person, mayLeaveRepublic person
  citizenEntryResidencePassport :
    ∀ person, citizen person →
      mayEnterRepublic person ∧
      mayRemainInRepublic person ∧
      mayResideAnywhereInRepublic person ∧
      hasRightToPassport person

theorem section21_everyone_has_freedom_of_movement
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) :
    right.hasFreedomOfMovement person :=
  right.universalMovement person

theorem section21_everyone_may_leave_the_republic
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) :
    right.mayLeaveRepublic person :=
  right.universalExit person

theorem section21_every_citizen_may_enter_the_republic
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) (hCitizen : right.citizen person) :
    right.mayEnterRepublic person :=
  (right.citizenEntryResidencePassport person hCitizen).1

theorem section21_every_citizen_may_remain_in_the_republic
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) (hCitizen : right.citizen person) :
    right.mayRemainInRepublic person :=
  (right.citizenEntryResidencePassport person hCitizen).2.1

theorem section21_every_citizen_may_reside_anywhere_in_the_republic
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) (hCitizen : right.citizen person) :
    right.mayResideAnywhereInRepublic person :=
  (right.citizenEntryResidencePassport person hCitizen).2.2.1

theorem section21_every_citizen_has_right_to_a_passport
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) (hCitizen : right.citizen person) :
    right.hasRightToPassport person :=
  (right.citizenEntryResidencePassport person hCitizen).2.2.2

/-- The compact section 21 record is a per-person projection from the
universal model; the citizen-only entitlements remain conditional on the
person's citizenship predicate. -/
def Section21UniversalMovementAndResidenceEntitlement.atPerson
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) : MovementAndResidenceRight :=
  { claimantIsCitizen := right.citizen person
    everyoneHasFreedomOfMovement := right.hasFreedomOfMovement person
    everyoneMayLeaveRepublic := right.mayLeaveRepublic person
    citizenMayEnterRepublic := right.mayEnterRepublic person
    citizenMayRemainInRepublic := right.mayRemainInRepublic person
    citizenMayResideAnywhereInRepublic := right.mayResideAnywhereInRepublic person
    citizenHasRightToPassport := right.hasRightToPassport person }

theorem section21_universal_model_instantiates_compact_person_record
    {Person : Type} (right : Section21UniversalMovementAndResidenceEntitlement Person)
    (person : Person) :
    (right.atPerson person).guaranteed := by
  refine ⟨right.universalMovement person, right.universalExit person, ?_⟩
  intro hCitizen
  exact right.citizenEntryResidencePassport person hCitizen


/-! ## Section 21 and section 36: movement and residence limitations

The four numbered limbs remain distinct: everyone's freedom of movement,
everyone's right to leave the Republic, citizens' rights to enter/remain/
reside in the Republic, and citizens' right to a passport. The section 36
assessment is separate from the constitutional holder conditions. -/

inductive Section21MovementRightClause where
  | freedomOfMovement
  | leaveRepublic
  | citizenEntryResidenceAndRemaining
  | citizenPassport
  deriving DecidableEq, Repr

def section21MovementRightClauses : List Section21MovementRightClause :=
  [ .freedomOfMovement, .leaveRepublic
  , .citizenEntryResidenceAndRemaining, .citizenPassport ]

theorem section21_has_four_numbered_movement_clauses :
    section21MovementRightClauses.length = 4 := by rfl

theorem section21_movement_clauses_are_duplicate_free :
    section21MovementRightClauses.Nodup := by
  decide

theorem section21_every_movement_clause_is_listed
    (clause : Section21MovementRightClause) :
    clause ∈ section21MovementRightClauses := by
  cases clause <;> simp [section21MovementRightClauses]

structure Section21MovementLimitationAssessment where
  protectedClause : Section21MovementRightClause
  primaFacieMovementRightsInterference : Prop
  section36Assessment : SouthAfricaConstitution.Rights.LimitationAssessment

def Section21MovementLimitationAssessment.constitutionallyPermitted
    (a : Section21MovementLimitationAssessment) : Prop :=
  ¬ a.primaFacieMovementRightsInterference ∨
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section21_movement_rights_interference_requires_section36_justification
    (a : Section21MovementLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hInterference : a.primaFacieMovementRightsInterference) :
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoInterference | hJustified
  · exact False.elim (hNoInterference hInterference)
  · exact hJustified

theorem section21_no_movement_rights_interference_needs_no_section36_justification
    (a : Section21MovementLimitationAssessment)
    (hNoInterference : ¬ a.primaFacieMovementRightsInterference) :
    a.constitutionallyPermitted :=
  Or.inl hNoInterference
theorem housingProtectionWithoutEvictionDoesNotDemandCourtOrder
    (r : HousingRight)
    (hAccess : r.accessToAdequateHousing)
    (hLegislativeMeasures : r.reasonableLegislativeMeasuresWithinAvailableResources)
    (hOtherMeasures : r.reasonableOtherMeasuresWithinAvailableResources)
    (hProgress : r.progressiveRealisation)
    (hNoEviction : ¬ r.evictionOrDemolitionOccurs)
    (hNoArbitraryLaw : r.noLegislationPermittingArbitraryEvictions) :
    r.guaranteed := by
  refine ⟨hAccess, hLegislativeMeasures, hOtherMeasures, hProgress, ?_,
    hNoArbitraryLaw⟩
  intro hEviction
  exact False.elim (hNoEviction hEviction)

/-- Section 27: health, food, water, social security and emergency treatment. -/
inductive SocialRight where
  | accessToHealthCareIncludingReproductiveCare
  | accessToSufficientFood
  | accessToSufficientWater
  | accessToSocialSecurity
  | appropriateSocialAssistanceWhenUnableToSupportSelfAndDependants
  deriving DecidableEq, Repr

def section27CoreAccessRights : List SocialRight :=
  [ .accessToHealthCareIncludingReproductiveCare, .accessToSufficientFood
  , .accessToSufficientWater, .accessToSocialSecurity ]

structure SocialRightsGuarantee where
  accessRights : List SocialRight
  unableToSupportSelfAndDependants : Prop
  accessToAppropriateSocialAssistance : Prop
  reasonableLegislativeMeasures : SocialRight → Prop
  reasonableOtherMeasures : SocialRight → Prop
  measuresWithinAvailableResources : SocialRight → Prop
  progressiveRealisation : SocialRight → Prop
  emergencyMedicalTreatmentNotRefused : Prop

def SocialRightsGuarantee.complete (r : SocialRightsGuarantee) : Prop :=
  (∀ right, right ∈ section27CoreAccessRights →
    right ∈ r.accessRights) ∧
  (r.unableToSupportSelfAndDependants →
    SocialRight.appropriateSocialAssistanceWhenUnableToSupportSelfAndDependants ∈
      r.accessRights) ∧
  (r.unableToSupportSelfAndDependants → r.accessToAppropriateSocialAssistance) ∧
  (∀ right, right ∈ r.accessRights →
    r.reasonableLegislativeMeasures right ∧
    r.reasonableOtherMeasures right ∧
    r.measuresWithinAvailableResources right ∧
    r.progressiveRealisation right) ∧
  r.emergencyMedicalTreatmentNotRefused

/-- Section 27(2): each right included in the access-right set requires all
four distinct implementation predicates: reasonable legislative measures,
reasonable other measures, available resources and progressive realisation. -/
theorem section27_2_every_included_access_right_has_all_measure_requirements
    (r : SocialRightsGuarantee) (h : r.complete) :
    ∀ right, right ∈ r.accessRights →
      r.reasonableLegislativeMeasures right ∧
      r.reasonableOtherMeasures right ∧
      r.measuresWithinAvailableResources right ∧
      r.progressiveRealisation right :=
  h.2.2.2.1

/-- Section 27(2): each of the four core access rights listed in subsection
(1)(a) has its own measure, resources and progressive-realisation route. -/
theorem section27_2_each_core_access_right_has_progressive_measures
    (r : SocialRightsGuarantee) (h : r.complete) :
    ∀ right, right ∈ section27CoreAccessRights →
      r.reasonableLegislativeMeasures right ∧
      r.reasonableOtherMeasures right ∧
      r.measuresWithinAvailableResources right ∧
      r.progressiveRealisation right := by
  intro right hCore
  have hIncluded : right ∈ r.accessRights := h.1 right hCore
  exact section27_2_every_included_access_right_has_all_measure_requirements r h
    right hIncluded

/-- A social-rights programme omitting reasonable legislative measures for
one core access right cannot satisfy section 27(2). -/
def section27_2_omits_legislative_measures : SocialRightsGuarantee where
  accessRights := section27CoreAccessRights
  unableToSupportSelfAndDependants := False
  accessToAppropriateSocialAssistance := False
  reasonableLegislativeMeasures := fun _ => False
  reasonableOtherMeasures := fun _ => True
  measuresWithinAvailableResources := fun _ => True
  progressiveRealisation := fun _ => True
  emergencyMedicalTreatmentNotRefused := True

theorem section27_2_legislative_measures_are_required :
    ¬ section27_2_omits_legislative_measures.complete := by
  intro h
  have hIncluded : SocialRight.accessToHealthCareIncludingReproductiveCare ∈
      section27_2_omits_legislative_measures.accessRights :=
    h.1 .accessToHealthCareIncludingReproductiveCare (by
      simp [section27_2_omits_legislative_measures, section27CoreAccessRights])
  have hMeasures :=
    section27_2_every_included_access_right_has_all_measure_requirements
      section27_2_omits_legislative_measures h
      .accessToHealthCareIncludingReproductiveCare hIncluded
  exact hMeasures.1

/-- Section 27(1) and (3): the access rights belong to everyone; appropriate
social assistance is conditional on inability to support oneself and
dependants, while emergency medical treatment may not be refused to anyone. -/
structure Section27UniversalSocialRightsEntitlement (Person : Type) where
  accessToHealthcareIncludingReproductiveCare : Person → Prop
  accessToSufficientFood : Person → Prop
  accessToSufficientWater : Person → Prop
  accessToSocialSecurity : Person → Prop
  unableToSupportSelfAndDependants : Person → Prop
  accessToAppropriateSocialAssistance : Person → Prop
  emergencyMedicalTreatmentNotRefused : Person → Prop
  universalCoreAccess :
    ∀ person,
      accessToHealthcareIncludingReproductiveCare person ∧
      accessToSufficientFood person ∧
      accessToSufficientWater person ∧ accessToSocialSecurity person
  assistanceWhenUnable :
    ∀ person, unableToSupportSelfAndDependants person →
      accessToAppropriateSocialAssistance person
  emergencyTreatmentUniversal :
    ∀ person, emergencyMedicalTreatmentNotRefused person

theorem section27_every_person_has_core_access_rights
    {Person : Type} (right : Section27UniversalSocialRightsEntitlement Person)
    (person : Person) :
    right.accessToHealthcareIncludingReproductiveCare person ∧
    right.accessToSufficientFood person ∧
    right.accessToSufficientWater person ∧ right.accessToSocialSecurity person :=
  right.universalCoreAccess person


/-- Section 27(1)(a)(i): the universal health-care access limb, including
reproductive health care, can be projected independently. -/
theorem section27_every_person_has_access_to_healthcare_including_reproductive_care
    {Person : Type} (right : Section27UniversalSocialRightsEntitlement Person)
    (person : Person) :
    right.accessToHealthcareIncludingReproductiveCare person := by
  exact (right.universalCoreAccess person).1

/-- Section 27(1)(a)(ii): the sufficient-food access limb is independent. -/
theorem section27_every_person_has_access_to_sufficient_food
    {Person : Type} (right : Section27UniversalSocialRightsEntitlement Person)
    (person : Person) :
    right.accessToSufficientFood person := by
  exact (right.universalCoreAccess person).2.1

/-- Section 27(1)(a)(ii): the sufficient-water access limb is independent. -/
theorem section27_every_person_has_access_to_sufficient_water
    {Person : Type} (right : Section27UniversalSocialRightsEntitlement Person)
    (person : Person) :
    right.accessToSufficientWater person := by
  exact (right.universalCoreAccess person).2.2.1

/-- Section 27(1)(a)(iii): the social-security access limb is independent
of the separately conditional appropriate-social-assistance entitlement. -/
theorem section27_every_person_has_access_to_social_security
    {Person : Type} (right : Section27UniversalSocialRightsEntitlement Person)
    (person : Person) :
    right.accessToSocialSecurity person := by
  exact (right.universalCoreAccess person).2.2.2

theorem section27_everyone_universally_protected_from_refusal_of_emergency_treatment
    {Person : Type} (right : Section27UniversalSocialRightsEntitlement Person)
    (person : Person) :
    right.emergencyMedicalTreatmentNotRefused person :=
  right.emergencyTreatmentUniversal person

theorem section27_appropriate_social_assistance_is_conditional
    {Person : Type} (right : Section27UniversalSocialRightsEntitlement Person)
    (person : Person) (hUnable : right.unableToSupportSelfAndDependants person) :
    right.accessToAppropriateSocialAssistance person :=
  right.assistanceWhenUnable person hUnable

/-- Section 28: the enumerated child-rights categories. Distinct
requirements within paragraphs (f), (g), (j) and (k) are kept separate. -/
inductive ChildRight where
  | nameAndNationalityFromBirth
  | familyOrParentalOrAppropriateAlternativeCare
  | basicNutritionShelterBasicHealthAndSocialServices
  | protectionFromMaltreatmentNeglectAbuseOrDegradation
  | protectionFromExploitativeLabour
  | protectionFromAgeInappropriateWork
  | protectionFromWorkRiskingWellbeingEducationHealthOrDevelopment
  | detentionOnlyAsLastResortAndForShortestAppropriatePeriod
  | separateFromDetainedAdults
  | ageAppropriateTreatmentAndConditions
  | stateFundedLegalPractitionerWhereSubstantialInjusticeWouldOtherwiseResult
  | notUsedDirectlyInArmedConflict
  | protectedDuringArmedConflict
  deriving DecidableEq, Repr

def section28ChildRights : List ChildRight :=
  [ .nameAndNationalityFromBirth, .familyOrParentalOrAppropriateAlternativeCare
  , .basicNutritionShelterBasicHealthAndSocialServices
  , .protectionFromMaltreatmentNeglectAbuseOrDegradation
  , .protectionFromExploitativeLabour, .protectionFromAgeInappropriateWork
  , .protectionFromWorkRiskingWellbeingEducationHealthOrDevelopment
  , .detentionOnlyAsLastResortAndForShortestAppropriatePeriod
  , .separateFromDetainedAdults, .ageAppropriateTreatmentAndConditions
  , .stateFundedLegalPractitionerWhereSubstantialInjusticeWouldOtherwiseResult
  , .notUsedDirectlyInArmedConflict, .protectedDuringArmedConflict ]

theorem section28_has_thirteen_distinct_listed_rights :
    section28ChildRights.length = 13 ∧ section28ChildRights.Nodup := by
  exact ⟨by rfl, by decide⟩

theorem section28_every_child_right_constructor_is_listed :
    ∀ right : ChildRight, right ∈ section28ChildRights := by
  intro right
  cases right <;> simp [section28ChildRights]

/-- Section 28(1): every child holds each of the enumerated rights. The
right predicate is indexed by both the child and the catalogue constructor,
so separate paragraphs are not collapsed into one undifferentiated claim. -/
structure Section28UniversalChildRightsEntitlement (Person : Type) where
  isChild : Person → Prop
  holdsListedRight : ChildRight → Person → Prop
  everyChildHoldsEveryListedRight :
    ∀ person, isChild person →
      ∀ right, right ∈ section28ChildRights →
        holdsListedRight right person

theorem section28_every_child_holds_each_listed_right
    {Person : Type} (rights : Section28UniversalChildRightsEntitlement Person)
    (person : Person) (hChild : rights.isChild person)
    (right : ChildRight) (hListed : right ∈ section28ChildRights) :
    rights.holdsListedRight right person :=
  rights.everyChildHoldsEveryListedRight person hChild right hListed

/-- Sections 28(1)(a) and (b): identity entitlements are distinct, family
and parental care are alternatives, and appropriate alternative care is
required when a child is removed from the family environment. -/
structure ChildIdentityAndCareEntitlements (Person : Type) where
  isChild : Person → Prop
  entitledToNameFromBirth : Person → Prop
  entitledToNationalityFromBirth : Person → Prop
  entitledToFamilyCare : Person → Prop
  entitledToParentalCare : Person → Prop
  removedFromFamilyEnvironment : Person → Prop
  entitledToAppropriateAlternativeCare : Person → Prop

def ChildIdentityAndCareEntitlements.compliant
    {Person : Type} (r : ChildIdentityAndCareEntitlements Person) : Prop :=
  (∀ child, r.isChild child → r.entitledToNameFromBirth child) ∧
  (∀ child, r.isChild child → r.entitledToNationalityFromBirth child) ∧
  (∀ child, r.isChild child →
    r.entitledToFamilyCare child ∨ r.entitledToParentalCare child) ∧
  (∀ child, r.isChild child →
    r.removedFromFamilyEnvironment child →
      r.entitledToAppropriateAlternativeCare child)

theorem section28_every_child_has_name_and_nationality_from_birth
    {Person : Type} (r : ChildIdentityAndCareEntitlements Person)
    (h : r.compliant) :
    (∀ child, r.isChild child → r.entitledToNameFromBirth child) ∧
    (∀ child, r.isChild child → r.entitledToNationalityFromBirth child) :=
  ⟨h.1, h.2.1⟩

theorem section28_every_child_has_family_or_parental_care
    {Person : Type} (r : ChildIdentityAndCareEntitlements Person)
    (h : r.compliant) :
    ∀ child, r.isChild child →
      r.entitledToFamilyCare child ∨ r.entitledToParentalCare child :=
  h.2.2.1

theorem section28_removed_child_has_right_to_appropriate_alternative_care
    {Person : Type} (r : ChildIdentityAndCareEntitlements Person)
    (h : r.compliant) :
    ∀ child, r.isChild child →
      r.removedFromFamilyEnvironment child →
        r.entitledToAppropriateAlternativeCare child :=
  h.2.2.2

def section28_missing_alternative_care_countermodel :
    ChildIdentityAndCareEntitlements Unit where
  isChild := fun _ => True
  entitledToNameFromBirth := fun _ => True
  entitledToNationalityFromBirth := fun _ => True
  entitledToFamilyCare := fun _ => True
  entitledToParentalCare := fun _ => False
  removedFromFamilyEnvironment := fun _ => True
  entitledToAppropriateAlternativeCare := fun _ => False

theorem section28_alternative_care_is_required_on_removal :
    ¬ section28_missing_alternative_care_countermodel.compliant := by
  intro h
  exact (h.2.2.2 () True.intro) True.intro

/-- Section 28(1)(c): basic nutrition, shelter, basic health-care services
and social services are four separate entitlements of every child. -/
structure ChildBasicServicesEntitlements (Person : Type) where
  isChild : Person → Prop
  entitledToBasicNutrition : Person → Prop
  entitledToShelter : Person → Prop
  entitledToBasicHealthCareServices : Person → Prop
  entitledToSocialServices : Person → Prop

def ChildBasicServicesEntitlements.compliant
    {Person : Type} (r : ChildBasicServicesEntitlements Person) : Prop :=
  (∀ child, r.isChild child → r.entitledToBasicNutrition child) ∧
  (∀ child, r.isChild child → r.entitledToShelter child) ∧
  (∀ child, r.isChild child → r.entitledToBasicHealthCareServices child) ∧
  (∀ child, r.isChild child → r.entitledToSocialServices child)

theorem section28_every_child_has_each_basic_service_entitlement
    {Person : Type} (r : ChildBasicServicesEntitlements Person)
    (h : r.compliant) :
    (∀ child, r.isChild child → r.entitledToBasicNutrition child) ∧
    (∀ child, r.isChild child → r.entitledToShelter child) ∧
    (∀ child, r.isChild child → r.entitledToBasicHealthCareServices child) ∧
    (∀ child, r.isChild child → r.entitledToSocialServices child) :=
  h

def section28_missing_basic_healthcare_countermodel :
    ChildBasicServicesEntitlements Unit where
  isChild := fun _ => True
  entitledToBasicNutrition := fun _ => True
  entitledToShelter := fun _ => True
  entitledToBasicHealthCareServices := fun _ => False
  entitledToSocialServices := fun _ => True

theorem section28_basic_healthcare_is_a_distinct_required_entitlement :
    ¬ section28_missing_basic_healthcare_countermodel.compliant := by
  intro h
  exact (h.2.2.1 () True.intro).elim

/-- Section 28(1)(d) and (e): protection from maltreatment, neglect, abuse
and degradation are distinct, as is protection from exploitative labour. -/
structure ChildProtectionEntitlements (Person : Type) where
  isChild : Person → Prop
  protectedFromMaltreatment : Person → Prop
  protectedFromNeglect : Person → Prop
  protectedFromAbuse : Person → Prop
  protectedFromDegradation : Person → Prop
  protectedFromExploitativeLabour : Person → Prop

def ChildProtectionEntitlements.compliant
    {Person : Type} (r : ChildProtectionEntitlements Person) : Prop :=
  (∀ child, r.isChild child → r.protectedFromMaltreatment child) ∧
  (∀ child, r.isChild child → r.protectedFromNeglect child) ∧
  (∀ child, r.isChild child → r.protectedFromAbuse child) ∧
  (∀ child, r.isChild child → r.protectedFromDegradation child) ∧
  (∀ child, r.isChild child → r.protectedFromExploitativeLabour child)

theorem section28_every_child_has_each_maltreatment_and_labour_protection
    {Person : Type} (r : ChildProtectionEntitlements Person)
    (h : r.compliant) :
    (∀ child, r.isChild child → r.protectedFromMaltreatment child) ∧
    (∀ child, r.isChild child → r.protectedFromNeglect child) ∧
    (∀ child, r.isChild child → r.protectedFromAbuse child) ∧
    (∀ child, r.isChild child → r.protectedFromDegradation child) ∧
    (∀ child, r.isChild child → r.protectedFromExploitativeLabour child) :=
  h

def section28_missing_neglect_protection_countermodel :
    ChildProtectionEntitlements Unit where
  isChild := fun _ => True
  protectedFromMaltreatment := fun _ => True
  protectedFromNeglect := fun _ => False
  protectedFromAbuse := fun _ => True
  protectedFromDegradation := fun _ => True
  protectedFromExploitativeLabour := fun _ => True

theorem section28_neglect_protection_is_distinct_and_required :
    ¬ section28_missing_neglect_protection_countermodel.compliant := by
  intro h
  exact (h.2.1 () True.intro).elim


/-- Section 28(1)(f)(ii): the seven named interests are represented
separately; risk to any one of them is sufficient to engage the prohibition. -/
structure ChildWorkRiskInterests where
  wellbeing : Prop
  education : Prop
  physicalHealth : Prop
  mentalHealth : Prop
  spiritualDevelopment : Prop
  moralDevelopment : Prop
  socialDevelopment : Prop

def ChildWorkRiskInterests.anyRisk (r : ChildWorkRiskInterests) : Prop :=
  r.wellbeing ∨ r.education ∨ r.physicalHealth ∨ r.mentalHealth ∨
    r.spiritualDevelopment ∨ r.moralDevelopment ∨ r.socialDevelopment

/-- Section 28(1)(f): work or services are prohibited where either the
age-inappropriateness or any one of the seven specified risk conditions is
present. -/
structure ChildLabourProtection where
  workOrServiceRequiredOrPermitted : Prop
  inappropriateForChildAge : Prop
  riskInterests : ChildWorkRiskInterests

def ChildLabourProtection.compliant (p : ChildLabourProtection) : Prop :=
  p.workOrServiceRequiredOrPermitted →
    ¬ p.inappropriateForChildAge ∧ ¬ p.riskInterests.anyRisk

theorem section28_1_f_work_requires_age_appropriateness_and_no_developmental_risk
    (p : ChildLabourProtection) (h : p.compliant)
    (hWork : p.workOrServiceRequiredOrPermitted) :
    ¬ p.inappropriateForChildAge ∧ ¬ p.riskInterests.anyRisk :=
  h hWork

theorem section28_1_f_no_work_risk_to_each_named_interest
    (p : ChildLabourProtection) (h : p.compliant)
    (hWork : p.workOrServiceRequiredOrPermitted) :
    ¬ p.riskInterests.wellbeing ∧
    ¬ p.riskInterests.education ∧
    ¬ p.riskInterests.physicalHealth ∧
    ¬ p.riskInterests.mentalHealth ∧
    ¬ p.riskInterests.spiritualDevelopment ∧
    ¬ p.riskInterests.moralDevelopment ∧
    ¬ p.riskInterests.socialDevelopment := by
  have hNoRisk := (h hWork).2
  simp [ChildWorkRiskInterests.anyRisk] at hNoRisk
  exact hNoRisk

def section28_1_f_age_inappropriate_work_countermodel : ChildLabourProtection where
  workOrServiceRequiredOrPermitted := True
  inappropriateForChildAge := True
  riskInterests := ⟨False, False, False, False, False, False, False⟩

theorem section28_1_f_age_inappropriate_work_is_prohibited :
    ¬ section28_1_f_age_inappropriate_work_countermodel.compliant := by
  intro h
  exact (h True.intro).1 True.intro

def section28_1_f_risky_work_countermodel : ChildLabourProtection where
  workOrServiceRequiredOrPermitted := True
  inappropriateForChildAge := False
  riskInterests := ⟨False, False, True, False, False, False, False⟩

theorem section28_1_f_work_risk_is_prohibited :
    ¬ section28_1_f_risky_work_countermodel.compliant := by
  intro h
  exact (h True.intro).2 (Or.inr (Or.inr (Or.inl True.intro)))

/-- Section 28(1)(g): detention is permitted only as a last resort and for
the shortest appropriate period; the child retains sections 12 and 35 rights
and receives the specified separation and age-appropriate conditions. -/
structure ChildDetentionConditions where
  detentionOccurs : Prop
  measureOfLastResort : Prop
  shortestAppropriatePeriod : Prop
  retainsRightsUnderSections12And35 : Prop
  keptSeparateFromPersonsOver18 : Prop
  treatedAndKeptInAgeAppropriateConditions : Prop

def ChildDetentionConditions.compliant
    (d : ChildDetentionConditions) : Prop :=
  d.detentionOccurs →
    d.measureOfLastResort ∧ d.shortestAppropriatePeriod ∧
    d.retainsRightsUnderSections12And35 ∧
    d.keptSeparateFromPersonsOver18 ∧
    d.treatedAndKeptInAgeAppropriateConditions

theorem section28_1_g_detention_is_last_resort_and_shortest_appropriate_period
    (d : ChildDetentionConditions) (h : d.compliant)
    (hDetention : d.detentionOccurs) :
    d.measureOfLastResort ∧ d.shortestAppropriatePeriod :=
  ⟨(h hDetention).1, (h hDetention).2.1⟩

theorem section28_1_g_retains_rights_separation_and_age_appropriate_conditions
    (d : ChildDetentionConditions) (h : d.compliant)
    (hDetention : d.detentionOccurs) :
    d.retainsRightsUnderSections12And35 ∧
      d.keptSeparateFromPersonsOver18 ∧
      d.treatedAndKeptInAgeAppropriateConditions := by
  rcases h hDetention with ⟨_, _, hRights, hSeparate, hConditions⟩
  exact ⟨hRights, hSeparate, hConditions⟩

def section28_1_g_not_last_resort_countermodel : ChildDetentionConditions where
  detentionOccurs := True
  measureOfLastResort := False
  shortestAppropriatePeriod := True
  retainsRightsUnderSections12And35 := True
  keptSeparateFromPersonsOver18 := True
  treatedAndKeptInAgeAppropriateConditions := True

theorem section28_1_g_detention_must_be_last_resort :
    ¬ section28_1_g_not_last_resort_countermodel.compliant := by
  intro h
  exact (h True.intro).1

/-- Section 28(1)(j): the assignment and state-expense conditions attach
where substantial injustice would otherwise result in civil proceedings
affecting the child. -/
structure ChildCivilLegalPractitionerAssignment where
  civilProceedingsAffectChild : Prop
  substantialInjusticeWouldOtherwiseResult : Prop
  practitionerAssignedByState : Prop
  practitionerAtStateExpense : Prop

def ChildCivilLegalPractitionerAssignment.required
    (a : ChildCivilLegalPractitionerAssignment) : Prop :=
  (a.civilProceedingsAffectChild ∧
    a.substantialInjusticeWouldOtherwiseResult) →
      a.practitionerAssignedByState ∧ a.practitionerAtStateExpense

theorem section28_1_h_state_must_assign_practitioner_at_state_expense
    (a : ChildCivilLegalPractitionerAssignment) (h : a.required)
    (hProceedings : a.civilProceedingsAffectChild)
    (hInjustice : a.substantialInjusticeWouldOtherwiseResult) :
    a.practitionerAssignedByState ∧ a.practitionerAtStateExpense :=
  h ⟨hProceedings, hInjustice⟩

def section28_1_h_omits_assignment_countermodel : ChildCivilLegalPractitionerAssignment where
  civilProceedingsAffectChild := True
  substantialInjusticeWouldOtherwiseResult := True
  practitionerAssignedByState := False
  practitionerAtStateExpense := True

theorem section28_1_h_assignment_is_required_when_substantial_injustice :
    ¬ section28_1_h_omits_assignment_countermodel.required := by
  intro h
  exact (h ⟨True.intro, True.intro⟩).1

/-- Section 28(1)(k): direct use of children in armed conflict is prohibited;
the protection duty is engaged in times of armed conflict. -/
structure ChildArmedConflictProtection where
  armedConflictOccurs : Prop
  childUsedDirectlyInArmedConflict : Prop
  childProtectedDuringArmedConflict : Prop

def ChildArmedConflictProtection.compliant
    (a : ChildArmedConflictProtection) : Prop :=
  ¬ a.childUsedDirectlyInArmedConflict ∧
  (a.armedConflictOccurs → a.childProtectedDuringArmedConflict)

theorem section28_1_i_direct_use_in_armed_conflict_is_prohibited
    (a : ChildArmedConflictProtection) (h : a.compliant) :
    ¬ a.childUsedDirectlyInArmedConflict :=
  h.1

theorem section28_1_i_child_must_be_protected_during_armed_conflict
    (a : ChildArmedConflictProtection) (h : a.compliant)
    (hConflict : a.armedConflictOccurs) :
    a.childProtectedDuringArmedConflict :=
  h.2 hConflict

def section28_1_i_direct_use_countermodel : ChildArmedConflictProtection where
  armedConflictOccurs := True
  childUsedDirectlyInArmedConflict := True
  childProtectedDuringArmedConflict := True

theorem section28_1_i_direct_use_is_invalid :
    ¬ section28_1_i_direct_use_countermodel.compliant := by
  intro h
  exact h.1 True.intro

/-- Section 28(2): the best-interests principle applies in every matter
concerning a child. Its application is modelled conditionally on that
jurisdictional/contextual trigger, not as a free-standing conclusion about
matters that do not concern a child. -/
structure ChildBestInterests where
  matterConcernsChild : Prop
  childBestInterestsAreParamount : Prop

def ChildBestInterests.applies (b : ChildBestInterests) : Prop :=
  b.matterConcernsChild → b.childBestInterestsAreParamount

theorem section28_best_interests_are_paramount_when_matter_concerns_child
    (b : ChildBestInterests) (h : b.applies)
    (hMatter : b.matterConcernsChild) :
    b.childBestInterestsAreParamount :=
  h hMatter

/-- Section 28(3): age is measured in completed years for this abstract
age predicate; production applications should use date-of-birth arithmetic. -/
structure ChildDefinition where
  ageInYears : Nat

def ChildDefinition.isChild (p : ChildDefinition) : Prop :=
  p.ageInYears < 18

theorem section28_3_child_is_a_person_under_eighteen
    (p : ChildDefinition) (h : p.isChild) :
    p.ageInYears < 18 :=
  h

theorem section28_3_person_aged_eighteen_is_not_a_child
    (p : ChildDefinition) (h : p.ageInYears = 18) :
    ¬ p.isChild := by
  simp [ChildDefinition.isChild, h]

/-- Section 30 protects language use and participation in cultural life
as distinct activities; neither is a precondition for the other. -/
inductive LanguageCultureActivity where
  | useLanguageOfChoice
  | participateInCulturalLifeOfChoice
  deriving DecidableEq, Repr

def section30Activities : List LanguageCultureActivity :=
  [ .useLanguageOfChoice, .participateInCulturalLifeOfChoice ]

theorem section30_has_two_distinct_activities :
    section30Activities.length = 2 := by rfl

/-- Section 30(1): everyone has separate rights to use a language of
choice and to participate in the cultural life of choice. -/
structure Section30UniversalLanguageCultureEntitlement (Person : Type) where
  rightToUseLanguageOfChoice : Person → Prop
  rightToParticipateInCulturalLifeOfChoice : Person → Prop
  universalLanguageRight : ∀ person, rightToUseLanguageOfChoice person
  universalCulturalRight :
    ∀ person, rightToParticipateInCulturalLifeOfChoice person

theorem section30_everyone_has_language_and_cultural_choice_rights
    {Person : Type} (right : Section30UniversalLanguageCultureEntitlement Person)
    (person : Person) :
    right.rightToUseLanguageOfChoice person ∧
      right.rightToParticipateInCulturalLifeOfChoice person :=
  ⟨right.universalLanguageRight person, right.universalCulturalRight person⟩

structure LanguageAndCultureRight where
  activity : LanguageCultureActivity
  personHasRightToExerciseActivity : Prop
  exerciseOccurs : Prop
  exerciseConsistentWithBillOfRights : Prop

/-- The consistency qualification governs exercise; it does not extinguish
the underlying entitlement when no exercise occurs. -/
def LanguageAndCultureRight.guaranteed (r : LanguageAndCultureRight) : Prop :=
  r.personHasRightToExerciseActivity ∧
    (r.exerciseOccurs → r.exerciseConsistentWithBillOfRights)

theorem section30_language_claim_does_not_require_cultural_participation
    (hEntitled hExercise hConsistent : Prop)
    (hEntitledProof : hEntitled)
    (hConsistencyProof : hExercise → hConsistent) :
    (LanguageAndCultureRight.mk .useLanguageOfChoice hEntitled hExercise hConsistent).guaranteed :=
  ⟨hEntitledProof, hConsistencyProof⟩

theorem section30_cultural_claim_does_not_require_language_use
    (hEntitled hExercise hConsistent : Prop)
    (hEntitledProof : hEntitled)
    (hConsistencyProof : hExercise → hConsistent) :
    (LanguageAndCultureRight.mk .participateInCulturalLifeOfChoice
      hEntitled hExercise hConsistent).guaranteed :=
  ⟨hEntitledProof, hConsistencyProof⟩

def Section30UniversalLanguageCultureEntitlement.atPerson
    {Person : Type} (right : Section30UniversalLanguageCultureEntitlement Person)
    (person : Person) (activity : LanguageCultureActivity)
    (exerciseOccurs : Prop) (exerciseConsistentWithBillOfRights : Prop) :
    LanguageAndCultureRight :=
  { activity := activity
    personHasRightToExerciseActivity :=
      match activity with
      | .useLanguageOfChoice => right.rightToUseLanguageOfChoice person
      | .participateInCulturalLifeOfChoice =>
          right.rightToParticipateInCulturalLifeOfChoice person
    exerciseOccurs := exerciseOccurs
    exerciseConsistentWithBillOfRights := exerciseConsistentWithBillOfRights }

theorem section30_universal_model_instantiates_each_activity_right
    {Person : Type} (right : Section30UniversalLanguageCultureEntitlement Person)
    (person : Person) (activity : LanguageCultureActivity)
    (exerciseOccurs exerciseConsistentWithBillOfRights : Prop)
    (hExerciseConsistency : exerciseOccurs → exerciseConsistentWithBillOfRights) :
    (right.atPerson person activity exerciseOccurs
      exerciseConsistentWithBillOfRights).guaranteed := by
  cases activity with
  | useLanguageOfChoice =>
      exact ⟨right.universalLanguageRight person, hExerciseConsistency⟩
  | participateInCulturalLifeOfChoice =>
      exact ⟨right.universalCulturalRight person, hExerciseConsistency⟩

/-- A Section 30 exercise must be consistent with every provision in the
Bill of Rights, not merely with a selected or convenient subset. The
provision type is supplied by the constitutional model using this assessment. -/
structure Section30ExerciseConsistency (BillOfRightsProvision : Type) where
  activity : LanguageCultureActivity
  exerciseOccurs : Prop
  consistentWithProvision : BillOfRightsProvision → Prop
  exerciseRespectsEveryProvision :
    exerciseOccurs → ∀ provision : BillOfRightsProvision,
      consistentWithProvision provision

theorem section30_exercise_consistency_covers_every_bill_of_rights_provision
    {BillOfRightsProvision : Type}
    (assessment : Section30ExerciseConsistency BillOfRightsProvision)
    (hExercise : assessment.exerciseOccurs)
    (provision : BillOfRightsProvision) :
    assessment.consistentWithProvision provision :=
  assessment.exerciseRespectsEveryProvision hExercise provision

/-- The consistency qualification applies to exercise; the underlying
entitlement remains when the person is not exercising the activity. -/
theorem section30_entitlement_persists_without_exercise
    (right : LanguageAndCultureRight)
    (hEntitled : right.personHasRightToExerciseActivity)
    (hNotExercising : ¬ right.exerciseOccurs) :
    right.guaranteed := by
  refine ⟨hEntitled, ?_⟩
  intro hExercise
  exact False.elim (hNotExercising hExercise)

/-- Section 31 protects five distinct community activities, each subject to
the consistency qualification; no claimant must exercise all five together. -/
inductive CommunityCulturalActivity where
  | enjoyCultureWithOtherMembers
  | practiseReligionWithOtherMembers
  | useLanguageWithOtherMembers
  | formJoinAndMaintainAssociations
  | formJoinAndMaintainOtherOrgansOfCivilSociety
  deriving DecidableEq, Repr

def section31Activities : List CommunityCulturalActivity :=
  [ .enjoyCultureWithOtherMembers, .practiseReligionWithOtherMembers
  , .useLanguageWithOtherMembers, .formJoinAndMaintainAssociations
  , .formJoinAndMaintainOtherOrgansOfCivilSociety ]

theorem section31_has_five_distinct_activities :
    section31Activities.length = 5 := by rfl

/-- Section 31(1)(b): forming, joining and maintaining each of the three
named association classes are separate activities; the same three actions
are separately represented for other organs of civil society. -/
inductive Section31AssociationalActivity where
  | formCulturalAssociation
  | joinCulturalAssociation
  | maintainCulturalAssociation
  | formReligiousAssociation
  | joinReligiousAssociation
  | maintainReligiousAssociation
  | formLinguisticAssociation
  | joinLinguisticAssociation
  | maintainLinguisticAssociation
  | formOtherOrganOfCivilSociety
  | joinOtherOrganOfCivilSociety
  | maintainOtherOrganOfCivilSociety
  deriving DecidableEq, Repr

def section31AssociationalActivities : List Section31AssociationalActivity :=
  [ .formCulturalAssociation, .joinCulturalAssociation, .maintainCulturalAssociation
  , .formReligiousAssociation, .joinReligiousAssociation, .maintainReligiousAssociation
  , .formLinguisticAssociation, .joinLinguisticAssociation, .maintainLinguisticAssociation
  , .formOtherOrganOfCivilSociety, .joinOtherOrganOfCivilSociety
  , .maintainOtherOrganOfCivilSociety
  ]

theorem section31_has_twelve_distinct_associational_activities :
    section31AssociationalActivities.length = 12 ∧
    section31AssociationalActivities.Nodup := by
  exact ⟨by rfl, by decide⟩

/-- Section 31(1): the entitlement is indexed by both the person and
the cultural, religious or linguistic community to which that person belongs. -/
structure Section31UniversalCommunityEntitlement (Person Community : Type) where
  belongsToCommunity : Person → Community → Prop
  rightAvailableWithOtherMembers :
    CommunityCulturalActivity → Person → Community → Prop
  everyMemberHasEachCommunityRight :
    ∀ person community, belongsToCommunity person community →
      ∀ activity, rightAvailableWithOtherMembers activity person community

structure CommunityCulturalEntitlement where
  activity : CommunityCulturalActivity
  personBelongsToCommunity : Prop
  rightAvailableWithOtherMembers : Prop

def CommunityCulturalEntitlement.guaranteed
    (r : CommunityCulturalEntitlement) : Prop :=
  r.personBelongsToCommunity → r.rightAvailableWithOtherMembers

def Section31UniversalCommunityEntitlement.atPerson
    {Person Community : Type}
    (right : Section31UniversalCommunityEntitlement Person Community)
    (person : Person) (community : Community)
    (activity : CommunityCulturalActivity) : CommunityCulturalEntitlement :=
  { activity := activity
    personBelongsToCommunity := right.belongsToCommunity person community
    rightAvailableWithOtherMembers :=
      right.rightAvailableWithOtherMembers activity person community }

theorem section31_community_member_has_non_denial_entitlement
    (r : CommunityCulturalEntitlement)
    (hMember : r.personBelongsToCommunity)
    (hGuarantee : r.guaranteed) :
    r.rightAvailableWithOtherMembers :=
  hGuarantee hMember

theorem section31_universal_model_instantiates_community_member_record
    {Person Community : Type}
    (right : Section31UniversalCommunityEntitlement Person Community)
    (person : Person) (community : Community)
    (activity : CommunityCulturalActivity)
    (hMember : right.belongsToCommunity person community) :
    (right.atPerson person community activity).guaranteed := by
  change right.belongsToCommunity person community →
    right.rightAvailableWithOtherMembers activity person community
  exact fun _ => right.everyMemberHasEachCommunityRight
    person community hMember activity

/-- Section 31(1)(a): every member of a protected community has each of
the three separate culture, religion and language rights with other members. -/
theorem section31_every_member_has_culture_religion_and_language_rights
    {Person Community : Type}
    (right : Section31UniversalCommunityEntitlement Person Community)
    (person : Person) (community : Community)
    (hMember : right.belongsToCommunity person community) :
    right.rightAvailableWithOtherMembers .enjoyCultureWithOtherMembers person community ∧
    right.rightAvailableWithOtherMembers .practiseReligionWithOtherMembers person community ∧
    right.rightAvailableWithOtherMembers .useLanguageWithOtherMembers person community := by
  exact ⟨right.everyMemberHasEachCommunityRight person community hMember
      .enjoyCultureWithOtherMembers,
    right.everyMemberHasEachCommunityRight person community hMember
      .practiseReligionWithOtherMembers,
    right.everyMemberHasEachCommunityRight person community hMember
      .useLanguageWithOtherMembers⟩

/-- Section 31(1)(b): each member has each of the twelve separately
enumerated association/other-civil-society actions with other members. -/
structure Section31DetailedAssociationalEntitlement (Person Community : Type) where
  belongsToCommunity : Person → Community → Prop
  rightAvailableWithOtherMembers :
    Section31AssociationalActivity → Person → Community → Prop

def Section31DetailedAssociationalEntitlement.compliant
    {Person Community : Type}
    (right : Section31DetailedAssociationalEntitlement Person Community) : Prop :=
  ∀ person community, right.belongsToCommunity person community →
    ∀ activity : Section31AssociationalActivity,
      right.rightAvailableWithOtherMembers activity person community

theorem section31_every_member_has_each_associational_action
    {Person Community : Type}
    (right : Section31DetailedAssociationalEntitlement Person Community)
    (h : right.compliant) (person : Person) (community : Community)
    (hMember : right.belongsToCommunity person community)
    (activity : Section31AssociationalActivity) :
    right.rightAvailableWithOtherMembers activity person community :=
  h person community hMember activity

/-- Countermodel: the right to join a linguistic association is not
subsumed by the rights to form or maintain it, or by other association rights. -/
def section31_missing_join_linguistic_association_countermodel :
    Section31DetailedAssociationalEntitlement Unit Unit where
  belongsToCommunity := fun _ _ => True
  rightAvailableWithOtherMembers := fun activity _ _ =>
    activity ≠ .joinLinguisticAssociation

theorem section31_join_linguistic_association_is_distinct_and_required :
    ¬ section31_missing_join_linguistic_association_countermodel.compliant := by
  intro h
  exact h () () True.intro .joinLinguisticAssociation rfl

/-- Section 31(2): the consistency limitation governs exercise of a
subsection (1) right, rather than extinguishing the underlying entitlement. -/
structure CommunityCulturalRight where
  activity : CommunityCulturalActivity
  exerciseOccurs : Prop
  exerciseConsistentWithBillOfRights : Prop

def CommunityCulturalRight.exercisePermitted
    (r : CommunityCulturalRight) : Prop :=
  r.exerciseOccurs → r.exerciseConsistentWithBillOfRights

/-- Section 31(2): an exercise of a community right must be consistent with
every provision in the Bill of Rights, not merely a selected subset. -/
structure Section31ExerciseConsistency (BillOfRightsProvision : Type) where
  activity : CommunityCulturalActivity
  exerciseOccurs : Prop
  consistentWithProvision : BillOfRightsProvision → Prop
  exerciseRespectsEveryProvision :
    exerciseOccurs → ∀ provision : BillOfRightsProvision,
      consistentWithProvision provision

theorem section31_exercise_consistency_covers_every_bill_of_rights_provision
    {BillOfRightsProvision : Type}
    (assessment : Section31ExerciseConsistency BillOfRightsProvision)
    (hExercise : assessment.exerciseOccurs)
    (provision : BillOfRightsProvision) :
    assessment.consistentWithProvision provision :=
  assessment.exerciseRespectsEveryProvision hExercise provision

/-- The consistency condition governs exercise and does not deny the
underlying community entitlement when the activity is not exercised. -/
theorem section31_nonexercise_does_not_trigger_consistency_condition
    (right : CommunityCulturalRight)
    (hNotExercising : ¬ right.exerciseOccurs) :
    right.exercisePermitted := by
  intro hExercise
  exact False.elim (hNotExercising hExercise)


/-- Section 32 distinguishes information held by the state from information
held by another person and required to exercise or protect a right. -/
inductive InformationHolder where
  | state
  | anotherPerson
  deriving DecidableEq, Repr

structure AccessToInformationClaim where
  holder : InformationHolder
  informationHeld : Prop
  requiredForExerciseOrProtectionOfRight : Prop

/-- Section 32(1): everyone has access to information held by the state;
information held by another person is covered when required to exercise or
protect a right. The two limbs are deliberately not collapsed. -/
def AccessToInformationClaim.withinSection32
    (c : AccessToInformationClaim) : Prop :=
  c.informationHeld ∧
  (c.holder = InformationHolder.state ∨
   c.requiredForExerciseOrProtectionOfRight)

/-- Section 32(1): the access entitlement is indexed by person and
information. State-held information has no additional rights-purpose
condition; third-party information does. -/
structure Section32UniversalAccessToInformationEntitlement
    (Person Information : Type) where
  heldByState : Information → Prop
  heldByAnotherPerson : Information → Prop
  requiredForExerciseOrProtectionOfRight : Person → Information → Prop
  mayAccessInformation : Person → Information → Prop
  everyoneMayAccessStateInformation :
    ∀ person information, heldByState information →
      mayAccessInformation person information
  everyoneMayAccessRequiredThirdPartyInformation :
    ∀ person information, heldByAnotherPerson information →
      requiredForExerciseOrProtectionOfRight person information →
      mayAccessInformation person information

theorem section32_everyone_may_access_state_held_information
    {Person Information : Type}
    (right : Section32UniversalAccessToInformationEntitlement Person Information)
    (person : Person) (information : Information)
    (hHeld : right.heldByState information) :
    right.mayAccessInformation person information :=
  right.everyoneMayAccessStateInformation person information hHeld

theorem section32_everyone_may_access_qualifying_third_party_information
    {Person Information : Type}
    (right : Section32UniversalAccessToInformationEntitlement Person Information)
    (person : Person) (information : Information)
    (hHeld : right.heldByAnotherPerson information)
    (hPurpose : right.requiredForExerciseOrProtectionOfRight person information) :
    right.mayAccessInformation person information :=
  right.everyoneMayAccessRequiredThirdPartyInformation
    person information hHeld hPurpose

/-- Section 32(2): Parliament must enact national legislation to give effect
to the access right. Any burden-alleviation measures included in that
legislation are permissive, but must be reasonable. -/
structure AccessToInformationImplementation where
  nationalLegislationEnacted : Prop
  burdenAlleviationMeasuresProvided : Prop
  burdenAlleviationMeasuresReasonable : Prop

def AccessToInformationImplementation.compliant
    (i : AccessToInformationImplementation) : Prop :=
  i.nationalLegislationEnacted ∧
    (i.burdenAlleviationMeasuresProvided →
      i.burdenAlleviationMeasuresReasonable)

def AccessToInformationImplementation.implementationDutyDischarged
    (i : AccessToInformationImplementation) : Prop :=
  i.nationalLegislationEnacted

theorem section32_implementation_requires_national_legislation
    (i : AccessToInformationImplementation)
    (h : i.compliant) :
    i.nationalLegislationEnacted :=
  h.1

theorem section32_optional_burden_relief_must_be_reasonable
    (i : AccessToInformationImplementation)
    (h : i.compliant)
    (hProvided : i.burdenAlleviationMeasuresProvided) :
    i.burdenAlleviationMeasuresReasonable :=
  h.2 hProvided

theorem stateHeldInformationDoesNotDependOnPurpose
    (c : AccessToInformationClaim)
    (hHeld : c.informationHeld)
    (hState : c.holder = InformationHolder.state) :
    c.withinSection32 := by
  exact ⟨hHeld, Or.inl hState⟩

theorem thirdPartyInformationRequiresRightsPurpose
    (c : AccessToInformationClaim)
    (h : c.withinSection32)
    (hOther : c.holder = InformationHolder.anotherPerson) :
    c.requiredForExerciseOrProtectionOfRight := by
  rcases h with ⟨_, hScope⟩
  rcases hScope with hState | hPurpose
  · have hImpossible : InformationHolder.anotherPerson = InformationHolder.state :=
      hOther.symm.trans hState
    cases hImpossible
  · exact hPurpose

theorem stateInformationRightSurvivesAbsentImplementingLegislation
    (c : AccessToInformationClaim)
    (i : AccessToInformationImplementation)
    (hHeld : c.informationHeld)
    (hState : c.holder = InformationHolder.state)
    (hNoLegislation : ¬ i.nationalLegislationEnacted) :
    c.withinSection32 ∧ ¬ i.implementationDutyDischarged := by
  exact ⟨stateHeldInformationDoesNotDependOnPurpose c hHeld hState,
    hNoLegislation⟩

/-- Both section 32(1) access routes require the information to be held;
the additional rights-purpose condition belongs only to the third-party
route. -/
theorem section32_access_requires_information_to_be_held
    (c : AccessToInformationClaim) (h : c.withinSection32) :
    c.informationHeld :=
  h.1

/-- Countermodel: information held by the State remains within section 32(1)
even when it is not required for the exercise or protection of a right. -/
def section32_state_information_without_rights_purpose :
    AccessToInformationClaim where
  holder := .state
  informationHeld := True
  requiredForExerciseOrProtectionOfRight := False

theorem section32_state_information_does_not_require_rights_purpose :
    section32_state_information_without_rights_purpose.withinSection32 := by
  exact ⟨trivial, Or.inl rfl⟩

/-- Countermodel: third-party information that is held but has no rights-
exercise/protection purpose does not meet the section 32(1)(b) condition. -/
def section32_third_party_information_without_rights_purpose :
    AccessToInformationClaim where
  holder := .anotherPerson
  informationHeld := True
  requiredForExerciseOrProtectionOfRight := False

theorem section32_third_party_information_requires_rights_purpose :
    ¬ section32_third_party_information_without_rights_purpose.withinSection32 := by
  intro h
  exact thirdPartyInformationRequiresRightsPurpose
    section32_third_party_information_without_rights_purpose h rfl

/-- Countermodel: national legislation is mandatory even when no optional
burden-alleviation measure is provided. -/
def section32_no_legislation_countermodel : AccessToInformationImplementation where
  nationalLegislationEnacted := False
  burdenAlleviationMeasuresProvided := False
  burdenAlleviationMeasuresReasonable := False

theorem section32_national_legislation_is_mandatory :
    ¬ section32_no_legislation_countermodel.compliant := by
  intro h
  exact h.1

/-- A compliant implementation may omit optional burden-alleviation
measures; reasonableness constrains measures if provided, not their provision. -/
def section32_no_burden_relief_countermodel : AccessToInformationImplementation where
  nationalLegislationEnacted := True
  burdenAlleviationMeasuresProvided := False
  burdenAlleviationMeasuresReasonable := False

theorem section32_burden_relief_is_permissive_not_mandatory :
    section32_no_burden_relief_countermodel.compliant := by
  exact ⟨trivial, fun h => False.elim h⟩

/-- Countermodel: any burden-alleviation measure actually provided must be
reasonable; the permission does not authorise unreasonable measures. -/
def section32_unreasonable_burden_relief_countermodel :
    AccessToInformationImplementation where
  nationalLegislationEnacted := True
  burdenAlleviationMeasuresProvided := True
  burdenAlleviationMeasuresReasonable := False

theorem section32_unreasonable_burden_relief_is_noncompliant :
    ¬ section32_unreasonable_burden_relief_countermodel.compliant := by
  intro h
  exact h.2 True.intro

/-- Section 33(1)–(2): guarantees governing a particular administrative
action are conditional on that action occurring. The written-reasons right is
further conditional on the action adversely affecting rights. -/
structure AdministrativeActionRight where
  administrativeActionOccurs : Prop
  actionLawful : Prop
  actionReasonable : Prop
  actionProcedurallyFair : Prop
  adverseEffectOnRights : Prop
  writtenReasonsProvided : Prop

def AdministrativeActionRight.compliant
    (a : AdministrativeActionRight) : Prop :=
  a.administrativeActionOccurs →
    a.actionLawful ∧ a.actionReasonable ∧ a.actionProcedurallyFair ∧
    (a.adverseEffectOnRights → a.writtenReasonsProvided)

/-- Section 33(1)–(2): universal holder/action model. The right to lawful,
reasonable and procedurally fair administrative action applies when action
affects the person; written reasons are separately triggered by adverse
effect on that person's rights. -/
structure Section33UniversalAdministrativeActionEntitlement
    (Person Action : Type) where
  actionAffectsPerson : Person → Action → Prop
  actionLawful : Action → Prop
  actionReasonable : Action → Prop
  actionProcedurallyFair : Action → Prop
  adverselyAffectsRights : Person → Action → Prop
  writtenReasonsProvided : Person → Action → Prop
  standardsForEveryAffectedPerson :
    ∀ person action, actionAffectsPerson person action →
      actionLawful action ∧ actionReasonable action ∧
      actionProcedurallyFair action ∧
      (adverselyAffectsRights person action →
        writtenReasonsProvided person action)

def Section33UniversalAdministrativeActionEntitlement.atPersonAndAction
    {Person Action : Type}
    (right : Section33UniversalAdministrativeActionEntitlement Person Action)
    (person : Person) (action : Action) : AdministrativeActionRight :=
  { administrativeActionOccurs := right.actionAffectsPerson person action
    actionLawful := right.actionLawful action
    actionReasonable := right.actionReasonable action
    actionProcedurallyFair := right.actionProcedurallyFair action
    adverseEffectOnRights := right.adverselyAffectsRights person action
    writtenReasonsProvided := right.writtenReasonsProvided person action }

theorem section33_universal_model_instantiates_action_record
    {Person Action : Type}
    (right : Section33UniversalAdministrativeActionEntitlement Person Action)
    (person : Person) (action : Action) :
    (right.atPersonAndAction person action).compliant := by
  change right.actionAffectsPerson person action →
    right.actionLawful action ∧ right.actionReasonable action ∧
    right.actionProcedurallyFair action ∧
    (right.adverselyAffectsRights person action →
      right.writtenReasonsProvided person action)
  exact right.standardsForEveryAffectedPerson person action

/-- Section 33(3): the national legislative framework is a distinct State
implementation duty, not a condition of an individual administrative-action
claim. The review route is either a court or, where appropriate, an
independent and impartial tribunal. -/
structure AdministrativeJusticeImplementation where
  nationalLegislationEnacted : Prop
  legislationProvidesCourtReview : Prop
  legislationProvidesTribunalReview : Prop
  tribunalReviewIsAppropriate : Prop
  tribunalIsIndependent : Prop
  tribunalIsImpartial : Prop
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo : Prop
  legislationPromotesEfficientAdministration : Prop

def AdministrativeJusticeImplementation.hasQualifiedReviewRoute
    (i : AdministrativeJusticeImplementation) : Prop :=
  i.legislationProvidesCourtReview ∨
    (i.legislationProvidesTribunalReview ∧ i.tribunalReviewIsAppropriate ∧
      i.tribunalIsIndependent ∧ i.tribunalIsImpartial)

def AdministrativeJusticeImplementation.compliant
    (i : AdministrativeJusticeImplementation) : Prop :=
  i.nationalLegislationEnacted ∧
    i.hasQualifiedReviewRoute ∧
    i.legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo ∧
    i.legislationPromotesEfficientAdministration

theorem administrativeActionMustMeetSection33Standards
    (a : AdministrativeActionRight)
    (h : a.compliant)
    (hAction : a.administrativeActionOccurs) :
    a.actionLawful ∧ a.actionReasonable ∧ a.actionProcedurallyFair ∧
      (a.adverseEffectOnRights → a.writtenReasonsProvided) :=
  h hAction

theorem section33_adverse_effect_requires_written_reasons
    (a : AdministrativeActionRight) (h : a.compliant)
    (hAction : a.administrativeActionOccurs)
    (hAdverse : a.adverseEffectOnRights) :
    a.writtenReasonsProvided :=
  (h hAction).2.2.2 hAdverse

theorem absenceOfAdministrativeActionDoesNotEngageActionSpecificConditions
    (a : AdministrativeActionRight)
    (hNoAction : ¬ a.administrativeActionOccurs) :
    a.compliant := by
  intro hAction
  exact False.elim (hNoAction hAction)

/-- Countermodel: where administrative action adversely affects rights,
failure to provide written reasons violates subsection (2). -/
def section33_adverse_effect_without_written_reasons_countermodel :
    AdministrativeActionRight where
  administrativeActionOccurs := True
  actionLawful := True
  actionReasonable := True
  actionProcedurallyFair := True
  adverseEffectOnRights := True
  writtenReasonsProvided := False

theorem section33_adverse_effect_without_reasons_is_noncompliant :
    ¬ section33_adverse_effect_without_written_reasons_countermodel.compliant := by
  intro h
  exact (h True.intro).2.2.2 True.intro

/-- Countermodel: in the absence of administrative action, the action-
specific standards and reasons trigger are not engaged. -/
def section33_no_administrative_action_countermodel :
    AdministrativeActionRight where
  administrativeActionOccurs := False
  actionLawful := False
  actionReasonable := False
  actionProcedurallyFair := False
  adverseEffectOnRights := True
  writtenReasonsProvided := False

theorem section33_no_action_does_not_trigger_action_standards :
    section33_no_administrative_action_countermodel.compliant := by
  intro hAction
  exact False.elim hAction

theorem section33_implementationRequiresNationalLegislation
    (i : AdministrativeJusticeImplementation)
    (h : i.compliant) :
    i.nationalLegislationEnacted :=
  h.1

theorem section33_implementationProvidesQualifiedReviewRoute
    (i : AdministrativeJusticeImplementation)
    (h : i.compliant) :
    i.legislationProvidesCourtReview ∨
      (i.legislationProvidesTribunalReview ∧ i.tribunalReviewIsAppropriate ∧
        i.tribunalIsIndependent ∧ i.tribunalIsImpartial) :=
  h.2.1

theorem section33_implementationImposesStateDuty
    (i : AdministrativeJusticeImplementation)
    (h : i.compliant) :
    i.legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo :=
  h.2.2.1

theorem section33_implementationPromotesEfficientAdministration
    (i : AdministrativeJusticeImplementation)
    (h : i.compliant) :
    i.legislationPromotesEfficientAdministration :=
  h.2.2.2

def section33_no_legislation_countermodel : AdministrativeJusticeImplementation where
  nationalLegislationEnacted := False
  legislationProvidesCourtReview := True
  legislationProvidesTribunalReview := True
  tribunalReviewIsAppropriate := True
  tribunalIsIndependent := True
  tribunalIsImpartial := True
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo := True
  legislationPromotesEfficientAdministration := True

theorem section33_national_legislation_is_mandatory :
    ¬ section33_no_legislation_countermodel.compliant := by
  intro h
  exact h.1

def section33_no_review_route_countermodel : AdministrativeJusticeImplementation where
  nationalLegislationEnacted := True
  legislationProvidesCourtReview := False
  legislationProvidesTribunalReview := False
  tribunalReviewIsAppropriate := False
  tribunalIsIndependent := False
  tribunalIsImpartial := False
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo := True
  legislationPromotesEfficientAdministration := True

theorem section33_review_route_is_mandatory :
    ¬ section33_no_review_route_countermodel.compliant := by
  intro h
  have hRoute := h.2.1
  simp [AdministrativeJusticeImplementation.hasQualifiedReviewRoute, section33_no_review_route_countermodel] at hRoute


def section33_unqualified_tribunal_countermodel : AdministrativeJusticeImplementation where
  nationalLegislationEnacted := True
  legislationProvidesCourtReview := False
  legislationProvidesTribunalReview := True
  tribunalReviewIsAppropriate := False
  tribunalIsIndependent := True
  tribunalIsImpartial := True
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo := True
  legislationPromotesEfficientAdministration := True

theorem section33_tribunal_route_requires_appropriateness :
    ¬ section33_unqualified_tribunal_countermodel.compliant := by
  intro h
  have hRoute := h.2.1
  simp [AdministrativeJusticeImplementation.hasQualifiedReviewRoute, section33_unqualified_tribunal_countermodel] at hRoute


def section33_nonindependent_tribunal_countermodel : AdministrativeJusticeImplementation where
  nationalLegislationEnacted := True
  legislationProvidesCourtReview := False
  legislationProvidesTribunalReview := True
  tribunalReviewIsAppropriate := True
  tribunalIsIndependent := False
  tribunalIsImpartial := True
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo := True
  legislationPromotesEfficientAdministration := True

theorem section33_tribunal_route_requires_independence :
    ¬ section33_nonindependent_tribunal_countermodel.compliant := by
  intro h
  have hRoute := h.2.1
  simp [AdministrativeJusticeImplementation.hasQualifiedReviewRoute, section33_nonindependent_tribunal_countermodel] at hRoute


def section33_nonimpartial_tribunal_countermodel : AdministrativeJusticeImplementation where
  nationalLegislationEnacted := True
  legislationProvidesCourtReview := False
  legislationProvidesTribunalReview := True
  tribunalReviewIsAppropriate := True
  tribunalIsIndependent := True
  tribunalIsImpartial := False
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo := True
  legislationPromotesEfficientAdministration := True

theorem section33_tribunal_route_requires_impartiality :
    ¬ section33_nonimpartial_tribunal_countermodel.compliant := by
  intro h
  have hRoute := h.2.1
  simp [AdministrativeJusticeImplementation.hasQualifiedReviewRoute, section33_nonimpartial_tribunal_countermodel] at hRoute


def section33_no_state_duty_countermodel : AdministrativeJusticeImplementation where
  nationalLegislationEnacted := True
  legislationProvidesCourtReview := True
  legislationProvidesTribunalReview := False
  tribunalReviewIsAppropriate := False
  tribunalIsIndependent := False
  tribunalIsImpartial := False
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo := False
  legislationPromotesEfficientAdministration := True

theorem section33_state_duty_is_mandatory :
    ¬ section33_no_state_duty_countermodel.compliant := by
  intro h
  exact h.2.2.1

def section33_no_efficiency_duty_countermodel : AdministrativeJusticeImplementation where
  nationalLegislationEnacted := True
  legislationProvidesCourtReview := True
  legislationProvidesTribunalReview := False
  tribunalReviewIsAppropriate := False
  tribunalIsIndependent := False
  tribunalIsImpartial := False
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo := True
  legislationPromotesEfficientAdministration := False

theorem section33_efficiency_requirement_is_mandatory :
    ¬ section33_no_efficiency_duty_countermodel.compliant := by
  intro h
  exact h.2.2.2

/-- Section 34's alternative decision-maker rule. A court is an
independent route; another tribunal or forum is available only where
appropriate and where it is both independent and impartial. -/
structure Section34DecisionRoute where
  hearingBeforeCourt : Prop
  hearingBeforeOtherBody : Prop
  otherBodyIsAppropriate : Prop
  otherBodyIsIndependent : Prop
  otherBodyIsImpartial : Prop

def Section34DecisionRoute.qualifying (r : Section34DecisionRoute) : Prop :=
  r.hearingBeforeCourt ∨
    (r.hearingBeforeOtherBody ∧ r.otherBodyIsAppropriate ∧
      r.otherBodyIsIndependent ∧ r.otherBodyIsImpartial)

/-- A source-bounded record for a particular section 34 dispute. The fair
public hearing and decision-maker route are triggered only for a dispute
resolvable by application of law. -/
structure AccessToCourtsRight where
  disputeResolvableByLaw : Prop
  fairPublicHearing : Prop
  decisionRoute : Section34DecisionRoute

def AccessToCourtsRight.guaranteed (r : AccessToCourtsRight) : Prop :=
  r.disputeResolvableByLaw →
    r.fairPublicHearing ∧ r.decisionRoute.qualifying

/-- Universal holder/dispute model. The legal-resolvability trigger, fair
public hearing, court route and qualified alternative forum route remain
separate predicates, rather than being hidden in one opaque Boolean. -/
structure Section34UniversalAccessToCourtsEntitlement
    (Person Dispute : Type) where
  disputeResolvableByLaw : Dispute → Prop
  fairPublicHearing : Person → Dispute → Prop
  hearingBeforeCourt : Person → Dispute → Prop
  hearingBeforeOtherBody : Person → Dispute → Prop
  otherBodyIsAppropriate : Person → Dispute → Prop
  otherBodyIsIndependent : Person → Dispute → Prop
  otherBodyIsImpartial : Person → Dispute → Prop
  everyoneHasFairPublicHearing :
    ∀ person dispute, disputeResolvableByLaw dispute →
      fairPublicHearing person dispute ∧
      (hearingBeforeCourt person dispute ∨
        (hearingBeforeOtherBody person dispute ∧
          otherBodyIsAppropriate person dispute ∧
          otherBodyIsIndependent person dispute ∧
          otherBodyIsImpartial person dispute))

def Section34UniversalAccessToCourtsEntitlement.atPersonAndDispute
    {Person Dispute : Type}
    (right : Section34UniversalAccessToCourtsEntitlement Person Dispute)
    (person : Person) (dispute : Dispute) : AccessToCourtsRight :=
  { disputeResolvableByLaw := right.disputeResolvableByLaw dispute
    fairPublicHearing := right.fairPublicHearing person dispute
    decisionRoute :=
      { hearingBeforeCourt := right.hearingBeforeCourt person dispute
        hearingBeforeOtherBody := right.hearingBeforeOtherBody person dispute
        otherBodyIsAppropriate := right.otherBodyIsAppropriate person dispute
        otherBodyIsIndependent := right.otherBodyIsIndependent person dispute
        otherBodyIsImpartial := right.otherBodyIsImpartial person dispute } }

theorem section34_everyone_has_fair_public_hearing_for_legal_dispute
    {Person Dispute : Type}
    (right : Section34UniversalAccessToCourtsEntitlement Person Dispute)
    (person : Person) (dispute : Dispute)
    (hResolvable : right.disputeResolvableByLaw dispute) :
    right.fairPublicHearing person dispute ∧
      (right.hearingBeforeCourt person dispute ∨
        (right.hearingBeforeOtherBody person dispute ∧
          right.otherBodyIsAppropriate person dispute ∧
          right.otherBodyIsIndependent person dispute ∧
          right.otherBodyIsImpartial person dispute)) :=
  right.everyoneHasFairPublicHearing person dispute hResolvable

theorem section34_universal_model_instantiates_dispute_record
    {Person Dispute : Type}
    (right : Section34UniversalAccessToCourtsEntitlement Person Dispute)
    (person : Person) (dispute : Dispute) :
    (right.atPersonAndDispute person dispute).guaranteed := by
  change right.disputeResolvableByLaw dispute →
    right.fairPublicHearing person dispute ∧
      (right.hearingBeforeCourt person dispute ∨
        (right.hearingBeforeOtherBody person dispute ∧
          right.otherBodyIsAppropriate person dispute ∧
          right.otherBodyIsIndependent person dispute ∧
          right.otherBodyIsImpartial person dispute))
  exact right.everyoneHasFairPublicHearing person dispute

theorem section34_court_route_does_not_require_alternative_forum
    (r : Section34DecisionRoute)
    (hCourt : r.hearingBeforeCourt) :
    r.qualifying := Or.inl hCourt

theorem section34_other_forum_requires_appropriateness_independence_and_impartiality
    (r : Section34DecisionRoute) (h : r.qualifying)
    (hNoCourt : ¬ r.hearingBeforeCourt) :
    r.hearingBeforeOtherBody ∧ r.otherBodyIsAppropriate ∧
      r.otherBodyIsIndependent ∧ r.otherBodyIsImpartial := by
  rcases h with hCourt | hOther
  · exact False.elim (hNoCourt hCourt)
  · exact hOther

/-- Countermodel: an alternative forum which is not independent cannot
satisfy section 34, even if it is appropriate and impartial. -/
def section34_nonindependent_forum_countermodel : AccessToCourtsRight where
  disputeResolvableByLaw := True
  fairPublicHearing := True
  decisionRoute :=
    { hearingBeforeCourt := False
      hearingBeforeOtherBody := True
      otherBodyIsAppropriate := True
      otherBodyIsIndependent := False
      otherBodyIsImpartial := True }

theorem section34_nonindependent_forum_is_not_qualifying :
    ¬ section34_nonindependent_forum_countermodel.guaranteed := by
  intro h
  rcases h True.intro with ⟨_, hRoute⟩
  rcases hRoute with hCourt | ⟨_, _, hIndependent, _⟩
  · exact hCourt
  · exact hIndependent

/-- Countermodel: a tribunal/forum is not a constitutional alternative
where it is not appropriate, notwithstanding independence and impartiality. -/
def section34_inappropriate_forum_countermodel : AccessToCourtsRight where
  disputeResolvableByLaw := True
  fairPublicHearing := True
  decisionRoute :=
    { hearingBeforeCourt := False
      hearingBeforeOtherBody := True
      otherBodyIsAppropriate := False
      otherBodyIsIndependent := True
      otherBodyIsImpartial := True }

theorem section34_inappropriate_forum_is_not_qualifying :
    ¬ section34_inappropriate_forum_countermodel.guaranteed := by
  intro h
  rcases h True.intro with ⟨_, hRoute⟩
  rcases hRoute with hCourt | ⟨_, hAppropriate, _, _⟩
  · exact hCourt
  · exact hAppropriate

/-- Countermodel: a tribunal/forum must be impartial as well as independent. -/
def section34_partial_forum_countermodel : AccessToCourtsRight where
  disputeResolvableByLaw := True
  fairPublicHearing := True
  decisionRoute :=
    { hearingBeforeCourt := False
      hearingBeforeOtherBody := True
      otherBodyIsAppropriate := True
      otherBodyIsIndependent := True
      otherBodyIsImpartial := False }

theorem section34_partial_forum_is_not_qualifying :
    ¬ section34_partial_forum_countermodel.guaranteed := by
  intro h
  rcases h True.intro with ⟨_, hRoute⟩
  rcases hRoute with hCourt | ⟨_, _, _, hImpartial⟩
  · exact hCourt
  · exact hImpartial

/-- The section 35(1) and (2) arrest/detention guarantees are itemised without
collapsing the different procedural stages. -/
inductive ArrestAndDetentionRight where
  | arrestedRightToSilence
  | promptNoticeOfSilenceRightAndConsequences
  | noCompelledConfessionOrAdmission
  | broughtBeforeCourtWithinConstitutionalTime
  | chargedInformedOrReleasedAtFirstAppearance
  | releaseWhenInterestsOfJusticePermitSubjectToConditions
  | detaineePromptlyInformedOfReasons
  | detaineeMayConsultLegalPractitioner
  | stateFundedPractitionerWhenSubstantialInjusticeOtherwise
  | challengeLawfulnessOfDetentionAndReleaseIfUnlawful
  | conditionsConsistentWithHumanDignity
  | communicateWithAndReceiveVisits
  deriving DecidableEq, Repr

def section35ArrestAndDetentionRights : List ArrestAndDetentionRight :=
  [ .arrestedRightToSilence, .promptNoticeOfSilenceRightAndConsequences
  , .noCompelledConfessionOrAdmission
  , .broughtBeforeCourtWithinConstitutionalTime
  , .chargedInformedOrReleasedAtFirstAppearance
  , .releaseWhenInterestsOfJusticePermitSubjectToConditions
  , .detaineePromptlyInformedOfReasons, .detaineeMayConsultLegalPractitioner
  , .stateFundedPractitionerWhenSubstantialInjusticeOtherwise
  , .challengeLawfulnessOfDetentionAndReleaseIfUnlawful
  , .conditionsConsistentWithHumanDignity, .communicateWithAndReceiveVisits ]

/-- The fair-trial rights in section 35(3), retaining the textual paragraph
labels as data so the special exclusion of paragraph (d) in section 37's
non-derogable table remains auditable. Paragraph (h)'s presumption of
innocence, right to remain silent and protection against compelled testimony
are represented as three distinct guarantees. -/
inductive FairTrialRight where
  | chargeWithSufficientDetail
  | adequateTimeAndFacilitiesForDefence
  | publicTrialBeforeOrdinaryCourt
  | trialWithoutUnreasonableDelay
  | presentAtTrial
  | chooseAndBeRepresentedByLegalPractitioner
  | stateFundedPractitionerWhenSubstantialInjusticeOtherwise
  | presumedInnocent
  | mayRemainSilent
  | notRequiredToTestifyDuringProceedings
  | adduceAndChallengeEvidence
  | noCompelledSelfIncrimination
  | trialInUnderstoodLanguageOrInterpretation
  | noRetroactiveCriminalOffence
  | noDoubleJeopardy
  | leastSevereApplicablePunishment
  | appealOrReviewByHigherCourt
  deriving DecidableEq, Repr

def section35FairTrialRights : List FairTrialRight :=
  [ .chargeWithSufficientDetail, .adequateTimeAndFacilitiesForDefence
  , .publicTrialBeforeOrdinaryCourt, .trialWithoutUnreasonableDelay
  , .presentAtTrial, .chooseAndBeRepresentedByLegalPractitioner
  , .stateFundedPractitionerWhenSubstantialInjusticeOtherwise
  , .presumedInnocent, .mayRemainSilent, .notRequiredToTestifyDuringProceedings
  , .adduceAndChallengeEvidence
  , .noCompelledSelfIncrimination, .trialInUnderstoodLanguageOrInterpretation
  , .noRetroactiveCriminalOffence, .noDoubleJeopardy
  , .leastSevereApplicablePunishment, .appealOrReviewByHigherCourt ]

theorem section35_arrest_detention_catalogue_is_duplicate_free :
    section35ArrestAndDetentionRights.Nodup := by
  decide

theorem section35_every_arrest_detention_constructor_is_listed :
    ∀ right : ArrestAndDetentionRight,
      right ∈ section35ArrestAndDetentionRights := by
  intro right
  cases right <;> simp [section35ArrestAndDetentionRights]

theorem section35_fair_trial_catalogue_is_duplicate_free :
    section35FairTrialRights.Nodup := by
  decide

theorem section35_every_fair_trial_constructor_is_listed :
    ∀ right : FairTrialRight, right ∈ section35FairTrialRights := by
  intro right
  cases right <;> simp [section35FairTrialRights]

/-- Section 35(1) and (2) rights are classified by the procedural stage and
holder class in the text; the combined catalogue does not erase that split. -/
inductive Section35ProceduralStage where
  | arrested
  | detained
  deriving DecidableEq, Repr

def ArrestAndDetentionRight.proceduralStage :
    ArrestAndDetentionRight → Section35ProceduralStage
  | .arrestedRightToSilence => .arrested
  | .promptNoticeOfSilenceRightAndConsequences => .arrested
  | .noCompelledConfessionOrAdmission => .arrested
  | .broughtBeforeCourtWithinConstitutionalTime => .arrested
  | .chargedInformedOrReleasedAtFirstAppearance => .arrested
  | .releaseWhenInterestsOfJusticePermitSubjectToConditions => .arrested
  | .detaineePromptlyInformedOfReasons => .detained
  | .detaineeMayConsultLegalPractitioner => .detained
  | .stateFundedPractitionerWhenSubstantialInjusticeOtherwise => .detained
  | .challengeLawfulnessOfDetentionAndReleaseIfUnlawful => .detained
  | .conditionsConsistentWithHumanDignity => .detained
  | .communicateWithAndReceiveVisits => .detained

def section35ArrestedPersonRights : List ArrestAndDetentionRight :=
  section35ArrestAndDetentionRights.filter
    (fun right => right.proceduralStage = .arrested)

def section35DetainedPersonRights : List ArrestAndDetentionRight :=
  section35ArrestAndDetentionRights.filter
    (fun right => right.proceduralStage = .detained)

theorem section35_arrested_and_detained_rights_partition_the_catalogue :
    section35ArrestedPersonRights.length = 6 ∧
    section35DetainedPersonRights.length = 6 ∧
    section35ArrestedPersonRights.length +
      section35DetainedPersonRights.length =
        section35ArrestAndDetentionRights.length := by
  decide

theorem section35_arrested_and_detained_lists_are_disjoint :
    ∀ right, right ∈ section35ArrestedPersonRights →
      right ∉ section35DetainedPersonRights := by
  intro right
  cases right <;> decide

theorem section35_every_procedural_right_has_exactly_one_stage :
    ∀ right : ArrestAndDetentionRight,
      (right ∈ section35ArrestedPersonRights ∧
        right ∉ section35DetainedPersonRights) ∨
      (right ∈ section35DetainedPersonRights ∧
        right ∉ section35ArrestedPersonRights) := by
  intro right
  cases right <;> decide

theorem section35_every_arrest_right_is_classified_as_arrested :
    ∀ right ∈ section35ArrestedPersonRights,
      right.proceduralStage = .arrested := by
  intro right hMember
  have hFilter := List.mem_filter.mp hMember
  exact of_decide_eq_true hFilter.2

theorem section35_every_detention_right_is_classified_as_detained :
    ∀ right ∈ section35DetainedPersonRights,
      right.proceduralStage = .detained := by
  intro right hMember
  have hFilter := List.mem_filter.mp hMember
  exact of_decide_eq_true hFilter.2

/-- Section 35 holder classes are universal but stage-specific: arrested
persons, all detained persons (including sentenced prisoners), and accused
persons receive distinct indexed catalogues. -/
structure Section35UniversalProceduralRights (Person : Type) where
  arrestedForAllegedOffence : Person → Prop
  detained : Person → Prop
  accused : Person → Prop
  arrestedPersonRight : ArrestAndDetentionRight → Person → Prop
  detainedPersonRight : ArrestAndDetentionRight → Person → Prop
  accusedFairTrialRight : FairTrialRight → Person → Prop
  everyArrestedPersonHasEachRight :
    ∀ person, arrestedForAllegedOffence person →
      ∀ right, right ∈ section35ArrestedPersonRights →
        arrestedPersonRight right person
  everyDetainedPersonHasEachRight :
    ∀ person, detained person →
      ∀ right, right ∈ section35DetainedPersonRights →
        detainedPersonRight right person
  everyAccusedPersonHasEachFairTrialRight :
    ∀ person, accused person →
      ∀ right, right ∈ section35FairTrialRights →
        accusedFairTrialRight right person

theorem section35_every_arrested_person_has_each_arrest_right
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hArrested : rights.arrestedForAllegedOffence person)
    (right : ArrestAndDetentionRight)
    (hListed : right ∈ section35ArrestedPersonRights) :
    rights.arrestedPersonRight right person :=
  rights.everyArrestedPersonHasEachRight person hArrested right hListed

/-- Section 35(1) parent guarantee: every person arrested for allegedly
committing an offence receives each of the six distinct arrested-stage
rights enumerated in paragraphs (a)–(f). The six-member catalogue is
separately proved to be disjoint from the six detained-person rights. -/
theorem section35_1_every_arrested_person_has_all_six_arrest_stage_rights
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hArrested : rights.arrestedForAllegedOffence person) :
    section35ArrestedPersonRights.length = 6 ∧
      ∀ right, right ∈ section35ArrestedPersonRights →
        rights.arrestedPersonRight right person := by
  constructor
  · exact (section35_arrested_and_detained_rights_partition_the_catalogue).1
  · intro right hListed
    exact section35_every_arrested_person_has_each_arrest_right
      rights person hArrested right hListed

/-- Section 35(1)(a): the arrested-person right to remain silent is
projected from the arrested-stage catalogue, not borrowed from the
accused-person fair-trial catalogue. -/
theorem section35_1_a_every_arrested_person_has_right_to_remain_silent
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hArrested : rights.arrestedForAllegedOffence person) :
    rights.arrestedPersonRight .arrestedRightToSilence person :=
  section35_every_arrested_person_has_each_arrest_right rights person hArrested
    .arrestedRightToSilence (by decide)

/-- A compliant arrested-person rights model cannot omit the distinct
section 35(1)(a) silence guarantee. -/
theorem section35_1_a_silence_right_cannot_be_omitted
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hArrested : rights.arrestedForAllegedOffence person)
    (hOmitted : ¬ rights.arrestedPersonRight .arrestedRightToSilence person) :
    False :=
  hOmitted (section35_1_a_every_arrested_person_has_right_to_remain_silent
    rights person hArrested)

/-- Section 35(1)(b): notice has three independent dimensions. An arrested
person must be informed of the silence right, its consequences, and receive
that information promptly. -/
structure Section35ArrestedSilenceNotice (Person : Type) where
  arrestedForAllegedOffence : Person → Prop
  informedOfRightToSilence : Person → Prop
  informedOfConsequencesOfSilence : Person → Prop
  informedPromptly : Person → Prop

def Section35ArrestedSilenceNotice.compliant
    {Person : Type} (n : Section35ArrestedSilenceNotice Person) : Prop :=
  ∀ person, n.arrestedForAllegedOffence person →
    n.informedOfRightToSilence person ∧
    n.informedOfConsequencesOfSilence person ∧
    n.informedPromptly person

theorem section35_1_b_every_arrested_person_receives_prompt_complete_notice
    {Person : Type} (n : Section35ArrestedSilenceNotice Person)
    (h : n.compliant) (person : Person)
    (hArrested : n.arrestedForAllegedOffence person) :
    n.informedOfRightToSilence person ∧
      n.informedOfConsequencesOfSilence person ∧
      n.informedPromptly person :=
  h person hArrested

/-- Section 35(1)(b)(i): the silence-right notice is a distinct mandatory
content element for every arrested person. -/
theorem section35_1_b_i_every_arrested_person_is_informed_of_silence_right
    {Person : Type} (n : Section35ArrestedSilenceNotice Person)
    (h : n.compliant) (person : Person)
    (hArrested : n.arrestedForAllegedOffence person) :
    n.informedOfRightToSilence person :=
  (h person hArrested).1

/-- Section 35(1)(b)(ii): notice of the consequences of silence is a
separate mandatory content element for every arrested person. -/
theorem section35_1_b_ii_every_arrested_person_is_informed_of_consequences
    {Person : Type} (n : Section35ArrestedSilenceNotice Person)
    (h : n.compliant) (person : Person)
    (hArrested : n.arrestedForAllegedOffence person) :
    n.informedOfConsequencesOfSilence person :=
  (h person hArrested).2.1

def section35_1_b_missing_silence_right_notice_countermodel :
    Section35ArrestedSilenceNotice Unit where
  arrestedForAllegedOffence := fun _ => True
  informedOfRightToSilence := fun _ => False
  informedOfConsequencesOfSilence := fun _ => True
  informedPromptly := fun _ => True

theorem section35_1_b_silence_right_notice_is_required :
    ¬ section35_1_b_missing_silence_right_notice_countermodel.compliant := by
  intro h
  exact (h () True.intro).1

def section35_1_b_missing_consequences_notice_countermodel :
    Section35ArrestedSilenceNotice Unit where
  arrestedForAllegedOffence := fun _ => True
  informedOfRightToSilence := fun _ => True
  informedOfConsequencesOfSilence := fun _ => False
  informedPromptly := fun _ => True

theorem section35_1_b_consequences_notice_is_required :
    ¬ section35_1_b_missing_consequences_notice_countermodel.compliant := by
  intro h
  exact (h () True.intro).2.1

def section35_1_b_late_notice_countermodel :
    Section35ArrestedSilenceNotice Unit where
  arrestedForAllegedOffence := fun _ => True
  informedOfRightToSilence := fun _ => True
  informedOfConsequencesOfSilence := fun _ => True
  informedPromptly := fun _ => False

theorem section35_1_b_notice_must_be_prompt :
    ¬ section35_1_b_late_notice_countermodel.compliant := by
  intro h
  exact (h () True.intro).2.2

/-- Section 35(1)(c): compulsion is prohibited where the resulting
confession or admission could be used in evidence against the arrested
person. The model does not extend this clause to unrelated statements. -/
structure Section35ArrestedCompulsionRule (Person : Type) where
  arrestedForAllegedOffence : Person → Prop
  compelledToMakeConfessionOrAdmission : Person → Prop
  statementCouldBeUsedInEvidenceAgainstPerson : Person → Prop

def Section35ArrestedCompulsionRule.compliant
    {Person : Type} (r : Section35ArrestedCompulsionRule Person) : Prop :=
  ∀ person, r.arrestedForAllegedOffence person →
    ¬ (r.compelledToMakeConfessionOrAdmission person ∧
      r.statementCouldBeUsedInEvidenceAgainstPerson person)

theorem section35_1_c_no_compelled_usable_confession_or_admission
    {Person : Type} (r : Section35ArrestedCompulsionRule Person)
    (h : r.compliant) (person : Person)
    (hArrested : r.arrestedForAllegedOffence person)
    (hUsable : r.statementCouldBeUsedInEvidenceAgainstPerson person) :
    ¬ r.compelledToMakeConfessionOrAdmission person := by
  intro hCompelled
  exact h person hArrested ⟨hCompelled, hUsable⟩

def section35_1_c_compelled_usable_statement_countermodel :
    Section35ArrestedCompulsionRule Unit where
  arrestedForAllegedOffence := fun _ => True
  compelledToMakeConfessionOrAdmission := fun _ => True
  statementCouldBeUsedInEvidenceAgainstPerson := fun _ => True

theorem section35_1_c_compulsion_of_usable_statement_is_prohibited :
    ¬ section35_1_c_compelled_usable_statement_countermodel.compliant := by
  intro h
  exact h () True.intro ⟨True.intro, True.intro⟩

/-- The constitutional prohibition is not modelled as a ban on every
statement regardless of evidential use. -/
def section35_1_c_nonusable_statement_countermodel :
    Section35ArrestedCompulsionRule Unit where
  arrestedForAllegedOffence := fun _ => True
  compelledToMakeConfessionOrAdmission := fun _ => True
  statementCouldBeUsedInEvidenceAgainstPerson := fun _ => False

theorem section35_1_c_nonusable_statement_is_outside_this_prohibition :
    section35_1_c_nonusable_statement_countermodel.compliant := by
  intro person hArrested hProhibited
  exact hProhibited.2

theorem section35_every_detained_person_has_each_detention_right
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hDetained : rights.detained person)
    (right : ArrestAndDetentionRight)
    (hListed : right ∈ section35DetainedPersonRights) :
    rights.detainedPersonRight right person :=
  rights.everyDetainedPersonHasEachRight person hDetained right hListed

/-- Section 35(2)(a): the reason-notice duty covers all detained
persons and expressly includes sentenced prisoners. Notice must be prompt. -/
structure Section35DetentionReasonNotice (Person : Type) where
  detained : Person → Prop
  sentencedPrisoner : Person → Prop
  informedOfReason : Person → Prop
  informedPromptly : Person → Prop

def Section35DetentionReasonNotice.compliant
    {Person : Type} (n : Section35DetentionReasonNotice Person) : Prop :=
  ∀ person, (n.detained person ∨ n.sentencedPrisoner person) →
    n.informedOfReason person ∧ n.informedPromptly person

theorem section35_2_a_every_detained_or_sentenced_person_receives_prompt_reason_notice
    {Person : Type} (n : Section35DetentionReasonNotice Person)
    (h : n.compliant) (person : Person)
    (hCovered : n.detained person ∨ n.sentencedPrisoner person) :
    n.informedOfReason person ∧ n.informedPromptly person :=
  h person hCovered

def section35_2_a_sentenced_prisoner_without_prompt_notice_countermodel :
    Section35DetentionReasonNotice Unit where
  detained := fun _ => False
  sentencedPrisoner := fun _ => True
  informedOfReason := fun _ => True
  informedPromptly := fun _ => False

theorem section35_2_a_sentenced_prisoners_are_included_and_notice_is_prompt :
    ¬ section35_2_a_sentenced_prisoner_without_prompt_notice_countermodel.compliant := by
  simp [Section35DetentionReasonNotice.compliant,
    section35_2_a_sentenced_prisoner_without_prompt_notice_countermodel]

/-- Section 35(2)(b): detained persons, including sentenced prisoners,
must be able to choose and consult a legal practitioner and must be informed
promptly of this right. -/
structure Section35DetentionLegalPractitionerChoice (Person : Type) where
  detained : Person → Prop
  sentencedPrisoner : Person → Prop
  mayChooseLegalPractitioner : Person → Prop
  mayConsultLegalPractitioner : Person → Prop
  informedPromptlyOfRight : Person → Prop

def Section35DetentionLegalPractitionerChoice.compliant
    {Person : Type} (r : Section35DetentionLegalPractitionerChoice Person) : Prop :=
  ∀ person, (r.detained person ∨ r.sentencedPrisoner person) →
    r.mayChooseLegalPractitioner person ∧
    r.mayConsultLegalPractitioner person ∧
    r.informedPromptlyOfRight person

theorem section35_2_b_every_detained_or_sentenced_person_has_practitioner_choice_and_consultation
    {Person : Type} (r : Section35DetentionLegalPractitionerChoice Person)
    (h : r.compliant) (person : Person)
    (hCovered : r.detained person ∨ r.sentencedPrisoner person) :
    r.mayChooseLegalPractitioner person ∧
      r.mayConsultLegalPractitioner person ∧
      r.informedPromptlyOfRight person :=
  h person hCovered

def section35_2_b_missing_choice_countermodel :
    Section35DetentionLegalPractitionerChoice Unit where
  detained := fun _ => True
  sentencedPrisoner := fun _ => False
  mayChooseLegalPractitioner := fun _ => False
  mayConsultLegalPractitioner := fun _ => True
  informedPromptlyOfRight := fun _ => True

theorem section35_2_b_choice_is_required :
    ¬ section35_2_b_missing_choice_countermodel.compliant := by
  simp [Section35DetentionLegalPractitionerChoice.compliant,
    section35_2_b_missing_choice_countermodel]

def section35_2_b_missing_consultation_countermodel :
    Section35DetentionLegalPractitionerChoice Unit where
  detained := fun _ => False
  sentencedPrisoner := fun _ => True
  mayChooseLegalPractitioner := fun _ => True
  mayConsultLegalPractitioner := fun _ => False
  informedPromptlyOfRight := fun _ => True

theorem section35_2_b_consultation_is_required :
    ¬ section35_2_b_missing_consultation_countermodel.compliant := by
  simp [Section35DetentionLegalPractitionerChoice.compliant,
    section35_2_b_missing_consultation_countermodel]

def section35_2_b_late_information_countermodel :
    Section35DetentionLegalPractitionerChoice Unit where
  detained := fun _ => True
  sentencedPrisoner := fun _ => False
  mayChooseLegalPractitioner := fun _ => True
  mayConsultLegalPractitioner := fun _ => True
  informedPromptlyOfRight := fun _ => False

theorem section35_2_b_information_must_be_prompt :
    ¬ section35_2_b_late_information_countermodel.compliant := by
  simp [Section35DetentionLegalPractitionerChoice.compliant,
    section35_2_b_late_information_countermodel]

theorem section35_every_accused_person_has_each_fair_trial_right
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hAccused : rights.accused person)
    (right : FairTrialRight) (hListed : right ∈ section35FairTrialRights) :
    rights.accusedFairTrialRight right person :=
  rights.everyAccusedPersonHasEachFairTrialRight person hAccused right hListed

/-- Parent-level section 35(3) projection: every accused person has
each of the seventeen distinct guarantees in the fair-trial catalogue,
covering the source's paragraphs (a)–(o) without collapsing their separate
substantive predicates. -/
theorem section35_3_every_accused_person_has_all_enumerated_fair_trial_rights
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hAccused : rights.accused person) :
    ∀ right ∈ section35FairTrialRights,
      rights.accusedFairTrialRight right person := by
  intro right hListed
  exact section35_every_accused_person_has_each_fair_trial_right
    rights person hAccused right hListed

/-- Section 35(3)(a): each accused person must be informed of the
charge with enough detail to answer it. -/
structure Section35AccusedChargeInformation (Person : Type) where
  accused : Person → Prop
  informedOfCharge : Person → Prop
  chargeHasSufficientDetailToAnswer : Person → Prop

def Section35AccusedChargeInformation.compliant
    {Person : Type} (n : Section35AccusedChargeInformation Person) : Prop :=
  ∀ person, n.accused person →
    n.informedOfCharge person ∧
    n.chargeHasSufficientDetailToAnswer person

theorem section35_3_a_every_accused_person_receives_sufficient_charge_information
    {Person : Type} (n : Section35AccusedChargeInformation Person)
    (h : n.compliant) (person : Person) (hAccused : n.accused person) :
    n.informedOfCharge person ∧
      n.chargeHasSufficientDetailToAnswer person :=
  h person hAccused

def section35_3_a_no_charge_notice_countermodel :
    Section35AccusedChargeInformation Unit where
  accused := fun _ => True
  informedOfCharge := fun _ => False
  chargeHasSufficientDetailToAnswer := fun _ => True

theorem section35_3_a_charge_notice_is_required :
    ¬ section35_3_a_no_charge_notice_countermodel.compliant := by
  simp [Section35AccusedChargeInformation.compliant,
    section35_3_a_no_charge_notice_countermodel]

def section35_3_a_insufficient_detail_countermodel :
    Section35AccusedChargeInformation Unit where
  accused := fun _ => True
  informedOfCharge := fun _ => True
  chargeHasSufficientDetailToAnswer := fun _ => False

theorem section35_3_a_charge_detail_must_enable_answer :
    ¬ section35_3_a_insufficient_detail_countermodel.compliant := by
  simp [Section35AccusedChargeInformation.compliant,
    section35_3_a_insufficient_detail_countermodel]

/-- Section 35(3)(b): every accused person must have adequate time and
adequate facilities to prepare a defence; these are independent requirements. -/
structure Section35AccusedDefencePreparation (Person : Type) where
  accused : Person → Prop
  adequateTimeToPrepareDefence : Person → Prop
  adequateFacilitiesToPrepareDefence : Person → Prop

def Section35AccusedDefencePreparation.compliant
    {Person : Type} (p : Section35AccusedDefencePreparation Person) : Prop :=
  ∀ person, p.accused person →
    p.adequateTimeToPrepareDefence person ∧
    p.adequateFacilitiesToPrepareDefence person

theorem section35_3_b_every_accused_person_has_time_and_facilities
    {Person : Type} (p : Section35AccusedDefencePreparation Person)
    (h : p.compliant) (person : Person) (hAccused : p.accused person) :
    p.adequateTimeToPrepareDefence person ∧
      p.adequateFacilitiesToPrepareDefence person :=
  h person hAccused

def section35_3_b_inadequate_time_countermodel :
    Section35AccusedDefencePreparation Unit where
  accused := fun _ => True
  adequateTimeToPrepareDefence := fun _ => False
  adequateFacilitiesToPrepareDefence := fun _ => True

theorem section35_3_b_adequate_time_is_required :
    ¬ section35_3_b_inadequate_time_countermodel.compliant := by
  simp [Section35AccusedDefencePreparation.compliant,
    section35_3_b_inadequate_time_countermodel]

def section35_3_b_inadequate_facilities_countermodel :
    Section35AccusedDefencePreparation Unit where
  accused := fun _ => True
  adequateTimeToPrepareDefence := fun _ => True
  adequateFacilitiesToPrepareDefence := fun _ => False

theorem section35_3_b_adequate_facilities_are_required :
    ¬ section35_3_b_inadequate_facilities_countermodel.compliant := by
  simp [Section35AccusedDefencePreparation.compliant,
    section35_3_b_inadequate_facilities_countermodel]

/-- Section 35(3)(c): every accused person has the right to a
public trial, and the trial must be before an ordinary court. -/
structure Section35AccusedPublicOrdinaryTrial (Person : Type) where
  accused : Person → Prop
  trialIsPublic : Person → Prop
  trialBeforeOrdinaryCourt : Person → Prop

def Section35AccusedPublicOrdinaryTrial.compliant
    {Person : Type} (t : Section35AccusedPublicOrdinaryTrial Person) : Prop :=
  ∀ person, t.accused person →
    t.trialIsPublic person ∧ t.trialBeforeOrdinaryCourt person

theorem section35_3_c_every_accused_person_has_public_trial_before_ordinary_court
    {Person : Type} (t : Section35AccusedPublicOrdinaryTrial Person)
    (h : t.compliant) (person : Person) (hAccused : t.accused person) :
    t.trialIsPublic person ∧ t.trialBeforeOrdinaryCourt person :=
  h person hAccused

def section35_3_c_nonpublic_trial_countermodel :
    Section35AccusedPublicOrdinaryTrial Unit where
  accused := fun _ => True
  trialIsPublic := fun _ => False
  trialBeforeOrdinaryCourt := fun _ => True

theorem section35_3_c_trial_must_be_public :
    ¬ section35_3_c_nonpublic_trial_countermodel.compliant := by
  simp [Section35AccusedPublicOrdinaryTrial.compliant,
    section35_3_c_nonpublic_trial_countermodel]

def section35_3_c_nonordinary_court_countermodel :
    Section35AccusedPublicOrdinaryTrial Unit where
  accused := fun _ => True
  trialIsPublic := fun _ => True
  trialBeforeOrdinaryCourt := fun _ => False

theorem section35_3_c_trial_must_be_before_ordinary_court :
    ¬ section35_3_c_nonordinary_court_countermodel.compliant := by
  simp [Section35AccusedPublicOrdinaryTrial.compliant,
    section35_3_c_nonordinary_court_countermodel]

/-- Section 35(3)(d): the trial must begin and conclude without
unreasonable delay. The two temporal requirements remain independent;
reasonableness is an external legal/factual input. -/
structure Section35AccusedTrialDelay (Person : Type) where
  accused : Person → Prop
  trialBeginsWithoutUnreasonableDelay : Person → Prop
  trialConcludesWithoutUnreasonableDelay : Person → Prop

def Section35AccusedTrialDelay.compliant
    {Person : Type} (t : Section35AccusedTrialDelay Person) : Prop :=
  ∀ person, t.accused person →
    t.trialBeginsWithoutUnreasonableDelay person ∧
    t.trialConcludesWithoutUnreasonableDelay person

theorem section35_3_d_every_accused_trial_begins_and_concludes_without_unreasonable_delay
    {Person : Type} (t : Section35AccusedTrialDelay Person)
    (h : t.compliant) (person : Person) (hAccused : t.accused person) :
    t.trialBeginsWithoutUnreasonableDelay person ∧
      t.trialConcludesWithoutUnreasonableDelay person :=
  h person hAccused

def section35_3_d_unreasonable_start_delay_countermodel :
    Section35AccusedTrialDelay Unit where
  accused := fun _ => True
  trialBeginsWithoutUnreasonableDelay := fun _ => False
  trialConcludesWithoutUnreasonableDelay := fun _ => True

theorem section35_3_d_trial_must_begin_without_unreasonable_delay :
    ¬ section35_3_d_unreasonable_start_delay_countermodel.compliant := by
  simp [Section35AccusedTrialDelay.compliant,
    section35_3_d_unreasonable_start_delay_countermodel]

def section35_3_d_unreasonable_conclusion_delay_countermodel :
    Section35AccusedTrialDelay Unit where
  accused := fun _ => True
  trialBeginsWithoutUnreasonableDelay := fun _ => True
  trialConcludesWithoutUnreasonableDelay := fun _ => False

theorem section35_3_d_trial_must_conclude_without_unreasonable_delay :
    ¬ section35_3_d_unreasonable_conclusion_delay_countermodel.compliant := by
  simp [Section35AccusedTrialDelay.compliant,
    section35_3_d_unreasonable_conclusion_delay_countermodel]

/-- Section 35(3)(e): every accused person must be able to be
present when tried. -/
structure Section35AccusedTrialPresence (Person : Type) where
  accused : Person → Prop
  mayBePresentAtTrial : Person → Prop

def Section35AccusedTrialPresence.compliant
    {Person : Type} (p : Section35AccusedTrialPresence Person) : Prop :=
  ∀ person, p.accused person → p.mayBePresentAtTrial person

theorem section35_3_e_every_accused_person_may_be_present_at_trial
    {Person : Type} (p : Section35AccusedTrialPresence Person)
    (h : p.compliant) (person : Person) (hAccused : p.accused person) :
    p.mayBePresentAtTrial person :=
  h person hAccused

def section35_3_e_excluded_accused_countermodel :
    Section35AccusedTrialPresence Unit where
  accused := fun _ => True
  mayBePresentAtTrial := fun _ => False

theorem section35_3_e_presence_is_required :
    ¬ section35_3_e_excluded_accused_countermodel.compliant := by
  simp [Section35AccusedTrialPresence.compliant,
    section35_3_e_excluded_accused_countermodel]

/-- Section 35(3)(f): each accused person may choose and be represented by
a legal practitioner and must be informed promptly of this right. -/
structure Section35AccusedPractitionerChoice (Person : Type) where
  accused : Person → Prop
  mayChooseLegalPractitioner : Person → Prop
  mayBeRepresentedByLegalPractitioner : Person → Prop
  informedPromptlyOfRight : Person → Prop

def Section35AccusedPractitionerChoice.compliant
    {Person : Type} (r : Section35AccusedPractitionerChoice Person) : Prop :=
  ∀ person, r.accused person →
    r.mayChooseLegalPractitioner person ∧
    r.mayBeRepresentedByLegalPractitioner person ∧
    r.informedPromptlyOfRight person

theorem section35_3_f_every_accused_person_has_practitioner_choice_representation_and_prompt_notice
    {Person : Type} (r : Section35AccusedPractitionerChoice Person)
    (h : r.compliant) (person : Person) (hAccused : r.accused person) :
    r.mayChooseLegalPractitioner person ∧
      r.mayBeRepresentedByLegalPractitioner person ∧
      r.informedPromptlyOfRight person :=
  h person hAccused

def section35_3_f_missing_practitioner_choice_countermodel :
    Section35AccusedPractitionerChoice Unit where
  accused := fun _ => True
  mayChooseLegalPractitioner := fun _ => False
  mayBeRepresentedByLegalPractitioner := fun _ => True
  informedPromptlyOfRight := fun _ => True

theorem section35_3_f_choice_is_required :
    ¬ section35_3_f_missing_practitioner_choice_countermodel.compliant := by
  simp [Section35AccusedPractitionerChoice.compliant,
    section35_3_f_missing_practitioner_choice_countermodel]

def section35_3_f_missing_representation_countermodel :
    Section35AccusedPractitionerChoice Unit where
  accused := fun _ => True
  mayChooseLegalPractitioner := fun _ => True
  mayBeRepresentedByLegalPractitioner := fun _ => False
  informedPromptlyOfRight := fun _ => True

theorem section35_3_f_representation_is_required :
    ¬ section35_3_f_missing_representation_countermodel.compliant := by
  simp [Section35AccusedPractitionerChoice.compliant,
    section35_3_f_missing_representation_countermodel]

def section35_3_f_late_notice_countermodel :
    Section35AccusedPractitionerChoice Unit where
  accused := fun _ => True
  mayChooseLegalPractitioner := fun _ => True
  mayBeRepresentedByLegalPractitioner := fun _ => True
  informedPromptlyOfRight := fun _ => False

theorem section35_3_f_practitioner_right_notice_must_be_prompt :
    ¬ section35_3_f_late_notice_countermodel.compliant := by
  simp [Section35AccusedPractitionerChoice.compliant,
    section35_3_f_late_notice_countermodel]



/-- Section 35(4): information required by section 35 must be communicated
in a language the person understands. -/
structure ProceduralInformationLanguage where
  informationRequiredBySection35 : Prop
  informationGivenInLanguagePersonUnderstands : Prop

def ProceduralInformationLanguage.compliant
    (i : ProceduralInformationLanguage) : Prop :=
  i.informationRequiredBySection35 →
  i.informationGivenInLanguagePersonUnderstands

/-- Section 35(4) universal model: for every person and every item of
information required to be given under section 35, communication must be in
a language that person understands. It does not extend the rule to unrelated
communications. -/
structure Section35UniversalInformationLanguage
    (Person Information : Type) where
  informationRequiredBySection35 : Person → Information → Prop
  informationGivenInLanguagePersonUnderstands : Person → Information → Prop
  everyRequiredItemIsUnderstood :
    ∀ person information,
      informationRequiredBySection35 person information →
        informationGivenInLanguagePersonUnderstands person information

def Section35UniversalInformationLanguage.atPersonAndInformation
    {Person Information : Type}
    (rule : Section35UniversalInformationLanguage Person Information)
    (person : Person) (information : Information) :
    ProceduralInformationLanguage :=
  { informationRequiredBySection35 :=
      rule.informationRequiredBySection35 person information
    informationGivenInLanguagePersonUnderstands :=
      rule.informationGivenInLanguagePersonUnderstands person information }

theorem section35_4_universal_rule_instantiates_information_record
    {Person Information : Type}
    (rule : Section35UniversalInformationLanguage Person Information)
    (person : Person) (information : Information) :
    (rule.atPersonAndInformation person information).compliant := by
  change rule.informationRequiredBySection35 person information →
    rule.informationGivenInLanguagePersonUnderstands person information
  exact rule.everyRequiredItemIsUnderstood person information

def section35_4_missing_understood_language_countermodel :
    ProceduralInformationLanguage where
  informationRequiredBySection35 := True
  informationGivenInLanguagePersonUnderstands := False

theorem section35_4_required_information_must_be_understood :
    ¬ section35_4_missing_understood_language_countermodel.compliant := by
  intro h
  exact h True.intro

/-- Boundary witness: section 35(4) does not impose its language duty
on information that section 35 does not require to be given. This is a
scope boundary, not a conclusion about any particular communication. -/
def section35_4_unrequired_information_boundary_witness :
    ProceduralInformationLanguage where
  informationRequiredBySection35 := False
  informationGivenInLanguagePersonUnderstands := False

theorem section35_4_unrequired_information_is_outside_the_duty :
    section35_4_unrequired_information_boundary_witness.compliant := by
  intro hRequired
  exact hRequired

structure EvidenceExclusionRule where
  evidenceObtainedInViolationOfBillOfRights : Prop
  admissionWouldRenderTrialUnfair : Prop
  admissionWouldBeDetrimentalToAdministrationOfJustice : Prop
  evidenceIsExcluded : Prop

/-- Section 35(5) states two alternative consequences that independently
trigger exclusion; neither ground is made dependent on the other. -/
def EvidenceExclusionRule.mustExclude
    (e : EvidenceExclusionRule) : Prop :=
  (e.evidenceObtainedInViolationOfBillOfRights ∧
    (e.admissionWouldRenderTrialUnfair ∨
     e.admissionWouldBeDetrimentalToAdministrationOfJustice)) →
    e.evidenceIsExcluded

theorem section35_evidence_exclusion_unfair_trial_ground
    (e : EvidenceExclusionRule)
    (h : e.mustExclude)
    (hViolation : e.evidenceObtainedInViolationOfBillOfRights)
    (hUnfair : e.admissionWouldRenderTrialUnfair) :
    e.evidenceIsExcluded :=
  h ⟨hViolation, Or.inl hUnfair⟩

theorem section35_evidence_exclusion_administration_of_justice_ground
    (e : EvidenceExclusionRule)
    (h : e.mustExclude)
    (hViolation : e.evidenceObtainedInViolationOfBillOfRights)
    (hDetrimental : e.admissionWouldBeDetrimentalToAdministrationOfJustice) :
    e.evidenceIsExcluded :=
  h ⟨hViolation, Or.inr hDetrimental⟩

/-- Countermodel: a Bill of Rights violation is necessary but not sufficient
for mandatory exclusion under section 35(5); neither unfair-trial effect nor
detriment to the administration of justice is present here. -/
def section35_5_no_consequence_countermodel : EvidenceExclusionRule where
  evidenceObtainedInViolationOfBillOfRights := True
  admissionWouldRenderTrialUnfair := False
  admissionWouldBeDetrimentalToAdministrationOfJustice := False
  evidenceIsExcluded := False

theorem section35_5_violation_alone_does_not_trigger_mandatory_exclusion :
    section35_5_no_consequence_countermodel.mustExclude := by
  intro hTrigger
  rcases hTrigger with ⟨_, hConsequence⟩
  rcases hConsequence with hUnfair | hDetrimental
  · exact hUnfair
  · exact hDetrimental

/-- Both statutory consequences remain independent alternatives: exclusion
is mandatory if either consequence is established alongside a Bill of Rights
violation. -/
theorem section35_5_either_consequence_triggers_exclusion
    (e : EvidenceExclusionRule) (h : e.mustExclude)
    (hViolation : e.evidenceObtainedInViolationOfBillOfRights)
    (hUnfair : e.admissionWouldRenderTrialUnfair ∨
      e.admissionWouldBeDetrimentalToAdministrationOfJustice) :
    e.evidenceIsExcluded :=
  h ⟨hViolation, hUnfair⟩



/-- Universal section 35(5) evidence-exclusion duty across persons and
evidence items. A Bill of Rights violation is necessary, and either
unfairness to the trial or detriment to the administration of justice
independently triggers mandatory exclusion. -/
structure Section35UniversalEvidenceExclusion (Person Evidence : Type) where
  obtainedInViolationOfBillOfRights : Person → Evidence → Prop
  admissionWouldRenderTrialUnfair : Person → Evidence → Prop
  admissionWouldBeDetrimentalToAdministrationOfJustice : Person → Evidence → Prop
  evidenceIsExcluded : Person → Evidence → Prop

def Section35UniversalEvidenceExclusion.compliant
    {Person Evidence : Type}
    (e : Section35UniversalEvidenceExclusion Person Evidence) : Prop :=
  ∀ person item,
    e.obtainedInViolationOfBillOfRights person item →
      (e.admissionWouldRenderTrialUnfair person item ∨
        e.admissionWouldBeDetrimentalToAdministrationOfJustice person item) →
          e.evidenceIsExcluded person item

theorem section35_5_every_qualifying_evidence_item_is_excluded
    {Person Evidence : Type}
    (e : Section35UniversalEvidenceExclusion Person Evidence)
    (h : e.compliant) (person : Person) (item : Evidence)
    (hv : e.obtainedInViolationOfBillOfRights person item)
    (hc : e.admissionWouldRenderTrialUnfair person item ∨
      e.admissionWouldBeDetrimentalToAdministrationOfJustice person item) :
    e.evidenceIsExcluded person item :=
  h person item hv hc

def section35_5_unfair_trial_evidence_not_excluded_countermodel :
    Section35UniversalEvidenceExclusion Unit Unit where
  obtainedInViolationOfBillOfRights := fun _ _ => True
  admissionWouldRenderTrialUnfair := fun _ _ => True
  admissionWouldBeDetrimentalToAdministrationOfJustice := fun _ _ => False
  evidenceIsExcluded := fun _ _ => False

theorem section35_5_unfair_trial_ground_requires_exclusion :
    ¬ section35_5_unfair_trial_evidence_not_excluded_countermodel.compliant := by
  simp [Section35UniversalEvidenceExclusion.compliant,
    section35_5_unfair_trial_evidence_not_excluded_countermodel]

def section35_5_administration_detriment_evidence_not_excluded_countermodel :
    Section35UniversalEvidenceExclusion Unit Unit where
  obtainedInViolationOfBillOfRights := fun _ _ => True
  admissionWouldRenderTrialUnfair := fun _ _ => False
  admissionWouldBeDetrimentalToAdministrationOfJustice := fun _ _ => True
  evidenceIsExcluded := fun _ _ => False

theorem section35_5_administration_detriment_ground_requires_exclusion :
    ¬ section35_5_administration_detriment_evidence_not_excluded_countermodel.compliant := by
  simp [Section35UniversalEvidenceExclusion.compliant,
    section35_5_administration_detriment_evidence_not_excluded_countermodel]

def section35_5_no_violation_no_mandatory_exclusion_countermodel :
    Section35UniversalEvidenceExclusion Unit Unit where
  obtainedInViolationOfBillOfRights := fun _ _ => False
  admissionWouldRenderTrialUnfair := fun _ _ => True
  admissionWouldBeDetrimentalToAdministrationOfJustice := fun _ _ => True
  evidenceIsExcluded := fun _ _ => False

theorem section35_5_violation_is_necessary_for_mandatory_exclusion :
    section35_5_no_violation_no_mandatory_exclusion_countermodel.compliant := by
  simp [Section35UniversalEvidenceExclusion.compliant,
    section35_5_no_violation_no_mandatory_exclusion_countermodel]


/-! ## Sections 15, 16, 18 and 29: conscience, expression, association and education -/

/-- Section 15(1): freedom of conscience, religion, thought, belief and opinion. -/
inductive ConscienceAndReligionFreedom where
  | conscience
  | religion
  | thought
  | belief
  | opinion
  deriving DecidableEq, Repr

def section15Freedoms : List ConscienceAndReligionFreedom :=
  [ .conscience, .religion, .thought, .belief, .opinion ]

theorem section15_has_five_freedom_categories :
    section15Freedoms.length = 5 := by rfl

/-- Section 15(1): each person holds each of the five expressly named
freedoms. These are separate guarantees, not a single indivisible predicate. -/
structure Section15UniversalFreedoms (Person : Type) where
  freedomOfConscience : Person → Prop
  freedomOfReligion : Person → Prop
  freedomOfThought : Person → Prop
  freedomOfBelief : Person → Prop
  freedomOfOpinion : Person → Prop
  everyoneHasFreedomOfConscience : ∀ person, freedomOfConscience person
  everyoneHasFreedomOfReligion : ∀ person, freedomOfReligion person
  everyoneHasFreedomOfThought : ∀ person, freedomOfThought person
  everyoneHasFreedomOfBelief : ∀ person, freedomOfBelief person
  everyoneHasFreedomOfOpinion : ∀ person, freedomOfOpinion person

/-- Connect the five-item source catalogue to the corresponding universal
person-indexed entitlement. The catalogue is a source inventory, not a
claim that no other conscience or religious interest can be protected. -/
def Section15UniversalFreedoms.includedFreedom
    {Person : Type} (g : Section15UniversalFreedoms Person) :
    ConscienceAndReligionFreedom → Person → Prop
  | .conscience => g.freedomOfConscience
  | .religion => g.freedomOfReligion
  | .thought => g.freedomOfThought
  | .belief => g.freedomOfBelief
  | .opinion => g.freedomOfOpinion

theorem section15_every_included_freedom_is_universally_held
    {Person : Type} (g : Section15UniversalFreedoms Person) :
    ∀ freedom person, g.includedFreedom freedom person := by
  intro freedom person
  cases freedom with
  | conscience => exact g.everyoneHasFreedomOfConscience person
  | religion => exact g.everyoneHasFreedomOfReligion person
  | thought => exact g.everyoneHasFreedomOfThought person
  | belief => exact g.everyoneHasFreedomOfBelief person
  | opinion => exact g.everyoneHasFreedomOfOpinion person

theorem section15_freedom_catalogue_is_duplicate_free :
    section15Freedoms.Nodup := by
  decide

theorem section15_every_freedom_constructor_is_listed :
    ∀ freedom : ConscienceAndReligionFreedom,
      freedom ∈ section15Freedoms := by
  intro freedom
  cases freedom <;> simp [section15Freedoms]

theorem section15_everyone_has_freedom_of_conscience
    (g : Section15UniversalFreedoms Person) (person : Person) :
    g.freedomOfConscience person :=
  g.everyoneHasFreedomOfConscience person

theorem section15_everyone_has_freedom_of_religion
    (g : Section15UniversalFreedoms Person) (person : Person) :
    g.freedomOfReligion person :=
  g.everyoneHasFreedomOfReligion person

theorem section15_everyone_has_freedom_of_thought
    (g : Section15UniversalFreedoms Person) (person : Person) :
    g.freedomOfThought person :=
  g.everyoneHasFreedomOfThought person

theorem section15_everyone_has_freedom_of_belief
    (g : Section15UniversalFreedoms Person) (person : Person) :
    g.freedomOfBelief person :=
  g.everyoneHasFreedomOfBelief person

theorem section15_everyone_has_freedom_of_opinion
    (g : Section15UniversalFreedoms Person) (person : Person) :
    g.freedomOfOpinion person :=
  g.everyoneHasFreedomOfOpinion person


/-- Section 15(3)(a)(i)–(b): marriages under a tradition or a system of
religious, personal or family law may be recognised by legislation, subject
to consistency with section 15 and the other provisions of the Constitution. -/
structure MarriageRecognition where
  marriageUnderTraditionReligionOrPersonalFamilyLaw : Prop
  recognisedByLegislation : Prop
  recognitionConsistentWithSection15AndConstitution : Prop

def MarriageRecognition.valid (m : MarriageRecognition) : Prop :=
  (m.marriageUnderTraditionReligionOrPersonalFamilyLaw ∧
    m.recognisedByLegislation) →
    m.recognitionConsistentWithSection15AndConstitution

/-- Section 15(3)(a)(ii)–(b): legislation may recognise systems of personal
and family law under any tradition or adhered to by persons professing a
particular religion, subject to consistency with section 15 and the other
provisions of the Constitution. -/
structure PersonalFamilyLawSystemRecognition where
  systemUnderTraditionOrReligiousPersonalFamilyLaw : Prop
  recognisedByLegislation : Prop
  recognitionConsistentWithSection15AndConstitution : Prop

def PersonalFamilyLawSystemRecognition.valid
    (r : PersonalFamilyLawSystemRecognition) : Prop :=
  (r.systemUnderTraditionOrReligiousPersonalFamilyLaw ∧
    r.recognisedByLegislation) →
    r.recognitionConsistentWithSection15AndConstitution


/-! ## Section 15(1): freedom limitation and section 36

The section 15(1) freedoms remain distinct entitlements. A prima facie
interference with one of those freedoms is kept separate from the
Constitution's general limitation assessment. This route does not presume
that every regulation of religious observance under section 15(2), or every
recognition provision under section 15(3), is itself a limitation of
section 15(1). -/

/-- Section 15(1) limitation assessment, using the shared section 36 test. -/
structure Section15FreedomLimitationAssessment where
  primaFacieFreedomInterference : Prop
  section36Assessment : SouthAfricaConstitution.Rights.LimitationAssessment

def Section15FreedomLimitationAssessment.constitutionallyPermitted
    (a : Section15FreedomLimitationAssessment) : Prop :=
  ¬ a.primaFacieFreedomInterference ∨
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section15_freedom_interference_requires_section36_justification
    (a : Section15FreedomLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hInterference : a.primaFacieFreedomInterference) :
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoInterference | hJustified
  · exact False.elim (hNoInterference hInterference)
  · exact hJustified

theorem section15_no_freedom_interference_needs_no_section36_justification
    (a : Section15FreedomLimitationAssessment)
    (hNoInterference : ¬ a.primaFacieFreedomInterference) :
    a.constitutionallyPermitted :=
  Or.inl hNoInterference

/-- Section 15(2): observances at state or state-aided institutions are
permitted only under appropriate public-authority rules, on an equitable
basis, and with free and voluntary attendance. -/
structure PublicInstitutionReligiousObservance where
  conductedAtStateOrStateAidedInstitution : Prop
  followsAppropriatePublicAuthorityRules : Prop
  conductedOnEquitableBasis : Prop
  attendanceFreeAndVoluntary : Prop

def PublicInstitutionReligiousObservance.permitted
    (r : PublicInstitutionReligiousObservance) : Prop :=
  r.conductedAtStateOrStateAidedInstitution →
    r.followsAppropriatePublicAuthorityRules ∧
    r.conductedOnEquitableBasis ∧ r.attendanceFreeAndVoluntary

/-- Section 16(1): the five express forms within freedom of expression. -/
inductive ExpressionGuarantee where
  | freedomOfPressAndOtherMedia
  | receiveOrImpartInformationAndIdeas
  | freedomOfArtisticCreativity
  | academicFreedom
  | freedomOfScientificResearch
  deriving DecidableEq, Repr

def section16ExpressionGuarantees : List ExpressionGuarantee :=
  [ .freedomOfPressAndOtherMedia, .receiveOrImpartInformationAndIdeas
  , .freedomOfArtisticCreativity, .academicFreedom
  , .freedomOfScientificResearch ]

theorem section16_has_five_expression_guarantees :
    section16ExpressionGuarantees.length = 5 := by rfl

theorem section16_expression_catalogue_is_duplicate_free :
    section16ExpressionGuarantees.Nodup := by
  decide

theorem section16_every_expression_constructor_is_listed :
    ∀ guarantee : ExpressionGuarantee,
      guarantee ∈ section16ExpressionGuarantees := by
  intro guarantee
  cases guarantee <;> simp [section16ExpressionGuarantees]

/-- The umbrella right named in section 16(1). -/
inductive Section16UmbrellaRight where
  | freedomOfExpression
  deriving DecidableEq, Repr

/-- The five expressly listed forms are components of freedom of
expression; the list is not treated as exhaustive of every expression
interest. -/
def ExpressionGuarantee.parentRight
    (_guarantee : ExpressionGuarantee) : Section16UmbrellaRight :=
  .freedomOfExpression

theorem section16_all_listed_guarantees_belong_to_expression :
    ∀ guarantee ∈ section16ExpressionGuarantees,
      guarantee.parentRight = .freedomOfExpression := by
  intro guarantee _membership
  cases guarantee <;> rfl

/-- Section 16(1): everyone holds the general expression right and each
expressly included form. The inclusion list does not exhaust all possible
expression interests or settle their doctrinal scope. -/
structure Section16UniversalExpressionRights (Person : Type) where
  freedomOfExpression : Person → Prop
  freedomOfPressAndOtherMedia : Person → Prop
  freedomToReceiveOrImpartInformationAndIdeas : Person → Prop
  freedomOfArtisticCreativity : Person → Prop
  academicFreedom : Person → Prop
  freedomOfScientificResearch : Person → Prop
  everyoneHasFreedomOfExpression : ∀ person, freedomOfExpression person
  everyoneHasFreedomOfPressAndOtherMedia :
    ∀ person, freedomOfPressAndOtherMedia person
  everyoneMayReceiveOrImpartInformationAndIdeas :
    ∀ person, freedomToReceiveOrImpartInformationAndIdeas person
  everyoneHasFreedomOfArtisticCreativity :
    ∀ person, freedomOfArtisticCreativity person
  everyoneHasAcademicFreedom : ∀ person, academicFreedom person
  everyoneHasFreedomOfScientificResearch :
    ∀ person, freedomOfScientificResearch person

/-- Resolve each catalogue constructor to its corresponding universal
person-level entitlement, keeping the catalogue and model fields connected. -/
def Section16UniversalExpressionRights.includedGuarantee
    {Person : Type} (g : Section16UniversalExpressionRights Person) :
    ExpressionGuarantee → Person → Prop
  | .freedomOfPressAndOtherMedia => g.freedomOfPressAndOtherMedia
  | .receiveOrImpartInformationAndIdeas =>
      g.freedomToReceiveOrImpartInformationAndIdeas
  | .freedomOfArtisticCreativity => g.freedomOfArtisticCreativity
  | .academicFreedom => g.academicFreedom
  | .freedomOfScientificResearch => g.freedomOfScientificResearch

theorem section16_every_included_form_is_universally_held
    {Person : Type} (g : Section16UniversalExpressionRights Person) :
    ∀ guarantee person, g.includedGuarantee guarantee person := by
  intro guarantee person
  cases guarantee with
  | freedomOfPressAndOtherMedia =>
      exact g.everyoneHasFreedomOfPressAndOtherMedia person
  | receiveOrImpartInformationAndIdeas =>
      exact g.everyoneMayReceiveOrImpartInformationAndIdeas person
  | freedomOfArtisticCreativity =>
      exact g.everyoneHasFreedomOfArtisticCreativity person
  | academicFreedom =>
      exact g.everyoneHasAcademicFreedom person
  | freedomOfScientificResearch =>
      exact g.everyoneHasFreedomOfScientificResearch person

theorem section16_everyone_has_freedom_of_expression
    (g : Section16UniversalExpressionRights Person) (person : Person) :
    g.freedomOfExpression person :=
  g.everyoneHasFreedomOfExpression person

theorem section16_everyone_has_press_and_media_freedom
    (g : Section16UniversalExpressionRights Person) (person : Person) :
    g.freedomOfPressAndOtherMedia person :=
  g.everyoneHasFreedomOfPressAndOtherMedia person

theorem section16_everyone_may_receive_or_impart_information_and_ideas
    (g : Section16UniversalExpressionRights Person) (person : Person) :
    g.freedomToReceiveOrImpartInformationAndIdeas person :=
  g.everyoneMayReceiveOrImpartInformationAndIdeas person

theorem section16_everyone_has_artistic_creativity_freedom
    (g : Section16UniversalExpressionRights Person) (person : Person) :
    g.freedomOfArtisticCreativity person :=
  g.everyoneHasFreedomOfArtisticCreativity person

theorem section16_everyone_has_academic_freedom
    (g : Section16UniversalExpressionRights Person) (person : Person) :
    g.academicFreedom person :=
  g.everyoneHasAcademicFreedom person

theorem section16_everyone_has_scientific_research_freedom
    (g : Section16UniversalExpressionRights Person) (person : Person) :
    g.freedomOfScientificResearch person :=
  g.everyoneHasFreedomOfScientificResearch person


/-- Section 16(2): these categories are outside the protection conferred by
section 16(1), with the incitement-to-harm element required for the hatred limb. -/
structure ExpressionExclusion where
  propagandaForWar : Prop
  incitementOfImminentViolence : Prop
  advocacyOfHatredBasedOnRaceEthnicityGenderOrReligion : Prop
  constitutesIncitementToCauseHarm : Prop

def ExpressionExclusion.outsideSection16Protection
    (e : ExpressionExclusion) : Prop :=
  e.propagandaForWar ∨ e.incitementOfImminentViolence ∨
  (e.advocacyOfHatredBasedOnRaceEthnicityGenderOrReligion ∧
    e.constitutesIncitementToCauseHarm)

theorem hatredAdvocacyAloneIsNotTheSection16TwoExclusion
    (e : ExpressionExclusion)
    (hNoWar : ¬ e.propagandaForWar)
    (hNoViolence : ¬ e.incitementOfImminentViolence)
    (hNoIncitementToHarm : ¬ e.constitutesIncitementToCauseHarm) :
    ¬ e.outsideSection16Protection := by
  intro h
  rcases h with hWar | hViolence | ⟨_, hHarm⟩
  · exact hNoWar hWar
  · exact hNoViolence hViolence
  · exact hNoIncitementToHarm hHarm

/-- Section 18: everyone has the right to freedom of association. -/
structure FreedomOfAssociation where
  everyoneHasFreedomOfAssociation : Prop

def FreedomOfAssociation.guaranteed (a : FreedomOfAssociation) : Prop :=
  a.everyoneHasFreedomOfAssociation

/-- Section 18: the freedom of association belongs to every person. -/
structure Section18UniversalAssociationEntitlement (Person : Type) where
  hasFreedomOfAssociation : Person → Prop
  universal : ∀ person, hasFreedomOfAssociation person

theorem section18_every_person_has_freedom_of_association
    {Person : Type} (right : Section18UniversalAssociationEntitlement Person)
    (person : Person) :
    right.hasFreedomOfAssociation person :=
  right.universal person


/-! ## Section 18 and section 36: freedom of association

The universal association entitlement is retained independently of any
fact-specific limitation. A prima facie interference with that entitlement
engages the shared section 36 assessment; absence of an interference does
not require a section 36 justification. -/

structure Section18AssociationLimitationAssessment where
  primaFacieAssociationInterference : Prop
  section36Assessment : SouthAfricaConstitution.Rights.LimitationAssessment

def Section18AssociationLimitationAssessment.constitutionallyPermitted
    (a : Section18AssociationLimitationAssessment) : Prop :=
  ¬ a.primaFacieAssociationInterference ∨
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section18_association_interference_requires_section36_justification
    (a : Section18AssociationLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hInterference : a.primaFacieAssociationInterference) :
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoInterference | hJustified
  · exact False.elim (hNoInterference hInterference)
  · exact hJustified

theorem section18_no_association_interference_needs_no_section36_justification
    (a : Section18AssociationLimitationAssessment)
    (hNoInterference : ¬ a.primaFacieAssociationInterference) :
    a.constitutionallyPermitted :=
  Or.inl hNoInterference

/-- Section 29(1): basic education (including adult basic education) is
distinct from further education, which must be made progressively available
and accessible through reasonable measures. -/
structure EducationAccessRight where
  basicEducationEveryone : Prop
  adultBasicEducationIncluded : Prop
  furtherEducationProgressivelyAvailableAndAccessible : Prop
  reasonableMeasuresTakenForFurtherEducation : Prop

def EducationAccessRight.guaranteed (e : EducationAccessRight) : Prop :=
  e.basicEducationEveryone ∧ e.adultBasicEducationIncluded ∧
  e.furtherEducationProgressivelyAvailableAndAccessible ∧
  e.reasonableMeasuresTakenForFurtherEducation

/-- Section 29(1): basic education (including adult basic education) and
further education are rights held by everyone; the progressive State duty
for further education remains separately represented in EducationAccessRight. -/
structure Section29UniversalEducationEntitlement (Person : Type) where
  rightToBasicEducation : Person → Prop
  rightToAdultBasicEducation : Person → Prop
  rightToFurtherEducation : Person → Prop
  everyoneHasBasicAndAdultBasicEducation :
    ∀ person, rightToBasicEducation person ∧ rightToAdultBasicEducation person
  everyoneHasRightToFurtherEducation :
    ∀ person, rightToFurtherEducation person

theorem section29_everyone_has_basic_and_adult_basic_education_rights
    {Person : Type} (right : Section29UniversalEducationEntitlement Person)
    (person : Person) :
    right.rightToBasicEducation person ∧ right.rightToAdultBasicEducation person :=
  right.everyoneHasBasicAndAdultBasicEducation person

theorem section29_everyone_has_right_to_further_education
    {Person : Type} (right : Section29UniversalEducationEntitlement Person)
    (person : Person) :
    right.rightToFurtherEducation person :=
  right.everyoneHasRightToFurtherEducation person

/-- Section 29(2): language-of-choice rights in public education are
qualified by reasonable practicability, equitable access and redress. -/
structure PublicEducationLanguageRight where
  publicEducationalInstitution : Prop
  officialLanguageOfChoiceProvided : Prop
  reasonablyPracticable : Prop
  allReasonableEducationalAlternativesConsidered : Prop
  equitableAccessConsidered : Prop
  practicabilityConsidered : Prop
  needToRedressPastRacialDiscriminationConsidered : Prop

def PublicEducationLanguageRight.guaranteed
    (r : PublicEducationLanguageRight) : Prop :=
  r.publicEducationalInstitution →
    ((r.reasonablyPracticable → r.officialLanguageOfChoiceProvided) ∧
      r.allReasonableEducationalAlternativesConsidered ∧
      r.equitableAccessConsidered ∧ r.practicabilityConsidered ∧
      r.needToRedressPastRacialDiscriminationConsidered)

/-- Section 29(2): the State's reasonable-alternatives inquiry expressly
includes single-medium institutions and must take account of each of the
three considerations named in paragraphs (a)–(c). This records the required
scope of the inquiry; it does not decide whether a real process was reasonable
or whether its evidence supports the conclusions reached. -/
structure Section29ReasonableAlternativesAssessment where
  allReasonableEducationalAlternativesConsidered : Prop
  singleMediumInstitutionsIncluded : Prop
  equitableAccessConsidered : Prop
  practicabilityConsidered : Prop
  needToRedressPastRacialDiscriminationConsidered : Prop

def Section29ReasonableAlternativesAssessment.constitutionallyComplete
    (a : Section29ReasonableAlternativesAssessment) : Prop :=
  a.allReasonableEducationalAlternativesConsidered ∧
  a.singleMediumInstitutionsIncluded ∧
  a.equitableAccessConsidered ∧
  a.practicabilityConsidered ∧
  a.needToRedressPastRacialDiscriminationConsidered

theorem section29_two_inquiry_includes_all_reasonable_educational_alternatives
    (a : Section29ReasonableAlternativesAssessment)
    (h : a.constitutionallyComplete) :
    a.allReasonableEducationalAlternativesConsidered := h.1

theorem section29_two_inquiry_includes_single_medium_institutions
    (a : Section29ReasonableAlternativesAssessment)
    (h : a.constitutionallyComplete) :
    a.singleMediumInstitutionsIncluded := h.2.1

theorem section29_two_inquiry_considers_equitable_access
    (a : Section29ReasonableAlternativesAssessment)
    (h : a.constitutionallyComplete) :
    a.equitableAccessConsidered := h.2.2.1

theorem section29_two_inquiry_considers_practicability
    (a : Section29ReasonableAlternativesAssessment)
    (h : a.constitutionallyComplete) :
    a.practicabilityConsidered := h.2.2.2.1

theorem section29_two_inquiry_considers_need_to_redress_past_racial_discrimination
    (a : Section29ReasonableAlternativesAssessment)
    (h : a.constitutionallyComplete) :
    a.needToRedressPastRacialDiscriminationConsidered := h.2.2.2.2

/-- Section 29(2): the language-of-choice entitlement is person-indexed
and ranges over an explicit official-language domain. A caller may instantiate
that domain with the amended constitutional official-language type. The
right is triggered only for public educational institutions where education
in the chosen official language is reasonably practicable. The State's
alternatives inquiry is a separate institution-indexed obligation. -/
structure Section29UniversalPublicEducationLanguageEntitlement
    (Person Institution Language : Type) where
  isOfficialLanguage : Language → Prop
  isPublicEducationalInstitution : Institution → Prop
  choosesOfficialLanguage : Person → Language → Prop
  languageEducationReasonablyPracticable : Institution → Language → Prop
  hasRightToReceiveEducationInChosenOfficialLanguage :
    Person → Institution → Language → Prop
  alternativesAssessment : Institution → Section29ReasonableAlternativesAssessment
  everyoneHasQualifiedLanguageRight :
    ∀ person institution language,
      isOfficialLanguage language →
      isPublicEducationalInstitution institution →
      choosesOfficialLanguage person language →
      languageEducationReasonablyPracticable institution language →
      hasRightToReceiveEducationInChosenOfficialLanguage person institution language
  stateConsidersAllReasonableAlternatives :
    ∀ institution, isPublicEducationalInstitution institution →
      (alternativesAssessment institution).constitutionallyComplete

theorem section29_2_everyone_has_language_choice_right_when_reasonably_practicable
    {Person Institution Language : Type}
    (r : Section29UniversalPublicEducationLanguageEntitlement Person Institution Language)
    (person : Person) (institution : Institution) (language : Language)
    (hOfficial : r.isOfficialLanguage language)
    (hPublic : r.isPublicEducationalInstitution institution)
    (hChoice : r.choosesOfficialLanguage person language)
    (hPracticable : r.languageEducationReasonablyPracticable institution language) :
    r.hasRightToReceiveEducationInChosenOfficialLanguage person institution language :=
  r.everyoneHasQualifiedLanguageRight person institution language hOfficial hPublic hChoice hPracticable

theorem section29_2_state_must_consider_all_alternatives_and_single_medium
    {Person Institution Language : Type}
    (r : Section29UniversalPublicEducationLanguageEntitlement Person Institution Language)
    (institution : Institution)
    (hPublic : r.isPublicEducationalInstitution institution) :
    (r.alternativesAssessment institution).allReasonableEducationalAlternativesConsidered ∧
    (r.alternativesAssessment institution).singleMediumInstitutionsIncluded :=
  ⟨(r.stateConsidersAllReasonableAlternatives institution hPublic).1,
   (r.stateConsidersAllReasonableAlternatives institution hPublic).2.1⟩

theorem section29_2_state_must_consider_each_named_factor
    {Person Institution Language : Type}
    (r : Section29UniversalPublicEducationLanguageEntitlement Person Institution Language)
    (institution : Institution)
    (hPublic : r.isPublicEducationalInstitution institution) :
    (r.alternativesAssessment institution).equitableAccessConsidered ∧
    (r.alternativesAssessment institution).practicabilityConsidered ∧
    (r.alternativesAssessment institution).needToRedressPastRacialDiscriminationConsidered := by
  have h := r.stateConsidersAllReasonableAlternatives institution hPublic
  exact ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩

/-- Countermodel: the section 29(2) language-choice guarantee is not
triggered by a non-public institution, even when a person chooses an official
language and education in it would otherwise be practicable. -/
def section29_2_nonpublic_institution_countermodel :
    Section29UniversalPublicEducationLanguageEntitlement Unit Unit Unit where
  isOfficialLanguage := fun _ => True
  isPublicEducationalInstitution := fun _ => False
  choosesOfficialLanguage := fun _ _ => True
  languageEducationReasonablyPracticable := fun _ _ => True
  hasRightToReceiveEducationInChosenOfficialLanguage := fun _ _ _ => False
  alternativesAssessment := fun _ =>
    { allReasonableEducationalAlternativesConsidered := False
      singleMediumInstitutionsIncluded := False
      equitableAccessConsidered := False
      practicabilityConsidered := False
      needToRedressPastRacialDiscriminationConsidered := False }
  everyoneHasQualifiedLanguageRight := by
    intro person institution language hOfficial hPublic
    exact False.elim hPublic
  stateConsidersAllReasonableAlternatives := by
    intro institution hPublic
    exact False.elim hPublic

theorem section29_2_nonpublic_institution_does_not_trigger_language_right :
    ¬ (section29_2_nonpublic_institution_countermodel.hasRightToReceiveEducationInChosenOfficialLanguage () () ()) := by
  exact fun h => h

/-- Countermodel: reasonable practicability is a genuine condition on the
language-of-choice entitlement, not a dispensable recital. -/
def section29_2_not_reasonably_practicable_countermodel :
    Section29UniversalPublicEducationLanguageEntitlement Unit Unit Unit where
  isOfficialLanguage := fun _ => True
  isPublicEducationalInstitution := fun _ => True
  choosesOfficialLanguage := fun _ _ => True
  languageEducationReasonablyPracticable := fun _ _ => False
  hasRightToReceiveEducationInChosenOfficialLanguage := fun _ _ _ => False
  alternativesAssessment := fun _ =>
    { allReasonableEducationalAlternativesConsidered := True
      singleMediumInstitutionsIncluded := True
      equitableAccessConsidered := True
      practicabilityConsidered := True
      needToRedressPastRacialDiscriminationConsidered := True }
  everyoneHasQualifiedLanguageRight := by
    intro person institution language hOfficial hPublic hChoice hPracticable
    exact False.elim hPracticable
  stateConsidersAllReasonableAlternatives := by
    intro institution _
    exact ⟨trivial, trivial, trivial, trivial, trivial⟩

theorem section29_2_nonpracticable_language_does_not_entail_this_qualified_right :
    ¬ (section29_2_not_reasonably_practicable_countermodel.hasRightToReceiveEducationInChosenOfficialLanguage () () ()) := by
  exact fun h => h

theorem section29_2_missing_single_medium_inquiry_is_incomplete :
    let a : Section29ReasonableAlternativesAssessment :=
      { allReasonableEducationalAlternativesConsidered := True
        singleMediumInstitutionsIncluded := False
        equitableAccessConsidered := True
        practicabilityConsidered := True
        needToRedressPastRacialDiscriminationConsidered := True }
    ¬ a.constitutionallyComplete := by
  intro a h
  exact h.2.1

theorem section29_2_missing_redress_factor_is_incomplete :
    let a : Section29ReasonableAlternativesAssessment :=
      { allReasonableEducationalAlternativesConsidered := True
        singleMediumInstitutionsIncluded := True
        equitableAccessConsidered := True
        practicabilityConsidered := True
        needToRedressPastRacialDiscriminationConsidered := False }
    ¬ a.constitutionallyComplete := by
  intro a h
  exact h.2.2.2.2

theorem section29_2_does_not_impose_public_institution_language_duties_outside_scope
    (r : PublicEducationLanguageRight)
    (hNotPublicInstitution : ¬ r.publicEducationalInstitution) :
    r.guaranteed := by
  intro hPublicInstitution
  exact False.elim (hNotPublicInstitution hPublicInstitution)

/-- Section 29(3): the right-holder is universal. The entitlement to
establish and maintain an independent educational institution is kept
separate from the institution-specific conditions that qualify its exercise. -/
structure Section29UniversalIndependentEducationEntitlement (Person : Type) where
  hasRightToEstablishAndMaintainAtOwnExpense : Person → Prop
  universal :
    ∀ person : Person,
      hasRightToEstablishAndMaintainAtOwnExpense person

theorem section29_everyone_has_independent_education_establishment_right
    {Person : Type}
    (right : Section29UniversalIndependentEducationEntitlement Person) :
    ∀ person : Person,
      right.hasRightToEstablishAndMaintainAtOwnExpense person :=
  right.universal

/-- Section 29(3): an institution's exercise of the right is subject to
four cumulative predicates: establishment at own expense, racial
non-discrimination, State registration, and standards not inferior to those
at comparable public educational institutions. -/
structure IndependentEducationalInstitution where
  establishedAtOwnExpense : Prop
  maintainedAtOwnExpense : Prop
  doesNotDiscriminateOnRace : Prop
  registeredWithState : Prop
  standardsNotInferiorToComparablePublicInstitutions : Prop

def IndependentEducationalInstitution.permitted
    (i : IndependentEducationalInstitution) : Prop :=
  i.establishedAtOwnExpense ∧ i.maintainedAtOwnExpense ∧
  i.doesNotDiscriminateOnRace ∧ i.registeredWithState ∧
  i.standardsNotInferiorToComparablePublicInstitutions

theorem section29_three_permitted_requires_own_expense
    (i : IndependentEducationalInstitution)
    (h : i.permitted) :
    i.establishedAtOwnExpense ∧ i.maintainedAtOwnExpense :=
  ⟨h.1, h.2.1⟩

theorem section29_three_a_permitted_requires_racial_non_discrimination
    (i : IndependentEducationalInstitution)
    (h : i.permitted) : i.doesNotDiscriminateOnRace := h.2.2.1

theorem section29_three_b_permitted_requires_state_registration
    (i : IndependentEducationalInstitution)
    (h : i.permitted) : i.registeredWithState := h.2.2.2.1

theorem section29_three_c_permitted_requires_comparable_standards
    (i : IndependentEducationalInstitution)
    (h : i.permitted) :
    i.standardsNotInferiorToComparablePublicInstitutions := h.2.2.2.2

/-- Section 35(1)(d): an arrested person must be brought before court as
soon as reasonably possible, within 48 hours, or by the end of the first
ordinary court day after expiry if the 48 hours expire outside ordinary
court hours or on a non-court day. -/
structure ArrestFirstAppearanceTiming where
  broughtBeforeCourt : Prop
  asSoonAsReasonablyPossible : Prop
  hoursAfterArrest : Nat
  fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay : Prop
  broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry : Prop

def ArrestFirstAppearanceTiming.compliant
    (t : ArrestFirstAppearanceTiming) : Prop :=
  t.broughtBeforeCourt ∧ t.asSoonAsReasonablyPossible ∧
  ((¬ t.fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay →
      t.hoursAfterArrest ≤ 48) ∧
   (t.fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay →
      t.broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry))

theorem section35_1_d_brought_before_court_as_soon_as_reasonably_possible
    (t : ArrestFirstAppearanceTiming) (h : t.compliant) :
    t.asSoonAsReasonablyPossible :=
  h.2.1

theorem section35_1_d_ordinary_case_has_48_hour_outer_limit
    (t : ArrestFirstAppearanceTiming) (h : t.compliant)
    (hOrdinary :
      ¬ t.fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay) :
    t.hoursAfterArrest ≤ 48 :=
  h.2.2.1 hOrdinary

theorem section35_1_d_exceptional_case_reaches_first_ordinary_court_day
    (t : ArrestFirstAppearanceTiming) (h : t.compliant)
    (hExceptional :
      t.fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay) :
    t.broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry :=
  h.2.2.2 hExceptional

def section35_1_d_ordinary_49_hour_countermodel :
    ArrestFirstAppearanceTiming where
  broughtBeforeCourt := True
  asSoonAsReasonablyPossible := True
  hoursAfterArrest := 49
  fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay := False
  broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry := True

theorem section35_1_d_ordinary_49_hour_limit_is_noncompliant :
    ¬ section35_1_d_ordinary_49_hour_countermodel.compliant := by
  simp [ArrestFirstAppearanceTiming.compliant,
    section35_1_d_ordinary_49_hour_countermodel]

def section35_1_d_exceptional_late_appearance_countermodel :
    ArrestFirstAppearanceTiming where
  broughtBeforeCourt := True
  asSoonAsReasonablyPossible := True
  hoursAfterArrest := 49
  fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay := True
  broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry := False

theorem section35_1_d_exceptional_late_appearance_is_noncompliant :
    ¬ section35_1_d_exceptional_late_appearance_countermodel.compliant := by
  simp [ArrestFirstAppearanceTiming.compliant,
    section35_1_d_exceptional_late_appearance_countermodel]

def section35_1_d_delayed_without_reason_countermodel :
    ArrestFirstAppearanceTiming where
  broughtBeforeCourt := True
  asSoonAsReasonablyPossible := False
  hoursAfterArrest := 1
  fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay := False
  broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry := True

theorem section35_1_d_promptness_is_independently_required :
    ¬ section35_1_d_delayed_without_reason_countermodel.compliant := by
  simp [ArrestFirstAppearanceTiming.compliant,
    section35_1_d_delayed_without_reason_countermodel]

/-- Positive boundary witness for the ordinary section 35(1)(d)(i)
branch: an appearance at the 48-hour outer limit satisfies the numerical
limit, provided the independent promptness requirement is also met. -/
def section35_1_d_ordinary_48_hour_boundary_witness :
    ArrestFirstAppearanceTiming where
  broughtBeforeCourt := True
  asSoonAsReasonablyPossible := True
  hoursAfterArrest := 48
  fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay := False
  broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry := False

theorem section35_1_d_ordinary_48_hour_boundary_is_compliant :
    section35_1_d_ordinary_48_hour_boundary_witness.compliant := by
  simp [ArrestFirstAppearanceTiming.compliant,
    section35_1_d_ordinary_48_hour_boundary_witness]

/-- Positive boundary witness for section 35(1)(d)(ii): when the exceptional
calendar condition applies, appearance by the end of the first ordinary court
day after expiry satisfies that branch. The independent promptness predicate
remains explicit. -/
def section35_1_d_exceptional_endpoint_boundary_witness :
    ArrestFirstAppearanceTiming where
  broughtBeforeCourt := True
  asSoonAsReasonablyPossible := True
  hoursAfterArrest := 48
  fortyEightHoursExpiredOutsideOrdinaryCourtHoursOrNonCourtDay := True
  broughtBeforeCourtByEndOfFirstOrdinaryCourtDayAfterExpiry := True

theorem section35_1_d_exceptional_endpoint_boundary_is_compliant :
    section35_1_d_exceptional_endpoint_boundary_witness.compliant := by
  simp [ArrestFirstAppearanceTiming.compliant,
    section35_1_d_exceptional_endpoint_boundary_witness]

/-- Section 35(2)(e): minimum specified conditions of detention. -/
inductive DignifiedDetentionCondition where
  | opportunityForExercise
  | adequateAccommodationAtStateExpense
  | adequateNutritionAtStateExpense
  | readingMaterialAtStateExpense
  | medicalTreatmentAtStateExpense
  deriving DecidableEq, Repr

def section35DetentionConditions : List DignifiedDetentionCondition :=
  [ .opportunityForExercise, .adequateAccommodationAtStateExpense
  , .adequateNutritionAtStateExpense, .readingMaterialAtStateExpense
  , .medicalTreatmentAtStateExpense ]

/-- Section 35(2)(e): the overarching human-dignity standard and the five
minimum detention conditions are cumulative, not alternatives. -/
structure DignifiedDetentionConditions where
  conditionsConsistentWithHumanDignity : Prop
  opportunityForExercise : Prop
  adequateAccommodationAtStateExpense : Prop
  adequateNutritionAtStateExpense : Prop
  readingMaterialAtStateExpense : Prop
  medicalTreatmentAtStateExpense : Prop

def DignifiedDetentionConditions.compliant
    (c : DignifiedDetentionConditions) : Prop :=
  c.conditionsConsistentWithHumanDignity ∧
  c.opportunityForExercise ∧
  c.adequateAccommodationAtStateExpense ∧
  c.adequateNutritionAtStateExpense ∧
  c.readingMaterialAtStateExpense ∧
  c.medicalTreatmentAtStateExpense

/-- Section 35(1)(e): at the first court appearance the arrested person
must be charged, informed why detention is to continue, or released. The
alternatives are represented disjunctively without imposing exclusivity. -/
structure ArrestFirstAppearanceOutcome where
  firstCourtAppearanceOccurs : Prop
  charged : Prop
  reasonForContinuedDetentionGiven : Prop
  released : Prop

def ArrestFirstAppearanceOutcome.compliant
    (o : ArrestFirstAppearanceOutcome) : Prop :=
  o.firstCourtAppearanceOccurs →
    (o.charged ∨ o.reasonForContinuedDetentionGiven ∨ o.released)

/-- Section 35(1)(f): release follows where the interests of justice permit;
any conditions imposed on release must be reasonable. -/
structure PretrialReleaseEntitlement where
  interestsOfJusticePermitRelease : Prop
  released : Prop
  conditionsImposed : Prop
  conditionsAreReasonable : Prop

def PretrialReleaseEntitlement.compliant
    (r : PretrialReleaseEntitlement) : Prop :=
  (r.interestsOfJusticePermitRelease → r.released) ∧
  (r.conditionsImposed → r.conditionsAreReasonable)

/-- Section 35(1)(e): at each arrested person's first court
appearance, at least one of the three stated outcomes must occur. -/
structure Section35UniversalFirstAppearanceOutcome (Person : Type) where
  arrestedForAllegedOffence : Person → Prop
  firstCourtAppearanceOccurs : Person → Prop
  charged : Person → Prop
  reasonForContinuedDetentionGiven : Person → Prop
  released : Person → Prop

def Section35UniversalFirstAppearanceOutcome.compliant
    {Person : Type}
    (o : Section35UniversalFirstAppearanceOutcome Person) : Prop :=
  ∀ person, o.arrestedForAllegedOffence person →
    o.firstCourtAppearanceOccurs person →
      o.charged person ∨
      o.reasonForContinuedDetentionGiven person ∨
      o.released person

theorem section35_1_e_every_first_appearance_has_a_required_outcome
    {Person : Type}
    (o : Section35UniversalFirstAppearanceOutcome Person)
    (h : o.compliant) (person : Person)
    (hArrested : o.arrestedForAllegedOffence person)
    (hAppearance : o.firstCourtAppearanceOccurs person) :
    o.charged person ∨
      o.reasonForContinuedDetentionGiven person ∨
      o.released person :=
  h person hArrested hAppearance

def section35_1_e_no_first_appearance_outcome_countermodel :
    Section35UniversalFirstAppearanceOutcome Unit where
  arrestedForAllegedOffence := fun _ => True
  firstCourtAppearanceOccurs := fun _ => True
  charged := fun _ => False
  reasonForContinuedDetentionGiven := fun _ => False
  released := fun _ => False

theorem section35_1_e_one_of_three_outcomes_is_mandatory :
    ¬ section35_1_e_no_first_appearance_outcome_countermodel.compliant := by
  simp [Section35UniversalFirstAppearanceOutcome.compliant,
    section35_1_e_no_first_appearance_outcome_countermodel]

def section35_1_e_no_appearance_no_first_appearance_duty_countermodel :
    Section35UniversalFirstAppearanceOutcome Unit where
  arrestedForAllegedOffence := fun _ => True
  firstCourtAppearanceOccurs := fun _ => False
  charged := fun _ => False
  reasonForContinuedDetentionGiven := fun _ => False
  released := fun _ => False

theorem section35_1_e_outcome_duty_is_triggered_at_first_appearance :
    section35_1_e_no_appearance_no_first_appearance_duty_countermodel.compliant := by
  simp [Section35UniversalFirstAppearanceOutcome.compliant,
    section35_1_e_no_appearance_no_first_appearance_duty_countermodel]

/-- Section 35(1)(f): each arrested person must be released where the
interests of justice permit; any conditions imposed on that release must be
reasonable. -/
structure Section35UniversalPretrialRelease (Person : Type) where
  arrestedForAllegedOffence : Person → Prop
  interestsOfJusticePermitRelease : Person → Prop
  released : Person → Prop
  conditionsImposed : Person → Prop
  conditionsAreReasonable : Person → Prop

def Section35UniversalPretrialRelease.compliant
    {Person : Type} (r : Section35UniversalPretrialRelease Person) : Prop :=
  ∀ person, r.arrestedForAllegedOffence person →
    (r.interestsOfJusticePermitRelease person → r.released person) ∧
    (r.conditionsImposed person → r.conditionsAreReasonable person)

theorem section35_1_f_every_arrested_person_released_when_justice_permits
    {Person : Type} (r : Section35UniversalPretrialRelease Person)
    (h : r.compliant) (person : Person)
    (hArrested : r.arrestedForAllegedOffence person)
    (hJustice : r.interestsOfJusticePermitRelease person) :
    r.released person :=
  (h person hArrested).1 hJustice

theorem section35_1_f_every_imposed_release_condition_is_reasonable
    {Person : Type} (r : Section35UniversalPretrialRelease Person)
    (h : r.compliant) (person : Person)
    (hArrested : r.arrestedForAllegedOffence person)
    (hCondition : r.conditionsImposed person) :
    r.conditionsAreReasonable person :=
  (h person hArrested).2 hCondition

def section35_1_f_interests_permit_but_no_release_countermodel :
    Section35UniversalPretrialRelease Unit where
  arrestedForAllegedOffence := fun _ => True
  interestsOfJusticePermitRelease := fun _ => True
  released := fun _ => False
  conditionsImposed := fun _ => False
  conditionsAreReasonable := fun _ => True

theorem section35_1_f_release_is_required_when_justice_permits :
    ¬ section35_1_f_interests_permit_but_no_release_countermodel.compliant := by
  simp [Section35UniversalPretrialRelease.compliant,
    section35_1_f_interests_permit_but_no_release_countermodel]

def section35_1_f_unreasonable_conditions_countermodel :
    Section35UniversalPretrialRelease Unit where
  arrestedForAllegedOffence := fun _ => True
  interestsOfJusticePermitRelease := fun _ => False
  released := fun _ => False
  conditionsImposed := fun _ => True
  conditionsAreReasonable := fun _ => False

theorem section35_1_f_imposed_conditions_must_be_reasonable :
    ¬ section35_1_f_unreasonable_conditions_countermodel.compliant := by
  simp [Section35UniversalPretrialRelease.compliant,
    section35_1_f_unreasonable_conditions_countermodel]

/-- Section 35(2)(d): the detained person must be able personally to
challenge detention lawfulness before a court; unlawful detention requires
release. -/
structure DetentionLawfulnessChallenge where
  mayChallengePersonallyBeforeCourt : Prop
  detentionIsUnlawful : Prop
  releasedIfUnlawful : Prop

def DetentionLawfulnessChallenge.compliant
    (c : DetentionLawfulnessChallenge) : Prop :=
  c.mayChallengePersonallyBeforeCourt ∧
  (c.detentionIsUnlawful → c.releasedIfUnlawful)

/-- Section 35(3)(k): trial in an understood language is the primary
guarantee; interpretation is the alternative when that is not practicable. -/
structure AccusedTrialLanguage where
  trialConductedInLanguageAccusedUnderstands : Prop
  trialInUnderstoodLanguageIsPracticable : Prop
  proceedingsInterpretedInLanguageAccusedUnderstands : Prop

def AccusedTrialLanguage.compliant
    (l : AccusedTrialLanguage) : Prop :=
  l.trialConductedInLanguageAccusedUnderstands ∨
    (¬ l.trialInUnderstoodLanguageIsPracticable ∧
      l.proceedingsInterpretedInLanguageAccusedUnderstands)

theorem section35_trial_language_requires_interpretation_when_needed
    (l : AccusedTrialLanguage)
    (h : l.compliant)
    (hNotUnderstoodLanguage : ¬ l.trialConductedInLanguageAccusedUnderstands) :
    l.proceedingsInterpretedInLanguageAccusedUnderstands := by
  rcases h with hDirect | ⟨_, hInterpretation⟩
  · exact False.elim (hNotUnderstoodLanguage hDirect)
  · exact hInterpretation

/-- Section 35(2)(b)–(c): the detained person's choice/consultation
right and the conditional state-funded assignment right, including prompt
notice of both rights. -/
structure DetaineeLegalAssistance where
  mayChooseAndConsultLegalPractitioner : Prop
  informedPromptlyOfChoiceAndConsultationRight : Prop
  substantialInjusticeWouldOtherwiseResult : Prop
  stateAssignsPractitionerAtStateExpense : Prop
  informedPromptlyOfStateAssignmentRight : Prop

def DetaineeLegalAssistance.compliant (a : DetaineeLegalAssistance) : Prop :=
  a.mayChooseAndConsultLegalPractitioner ∧
  a.informedPromptlyOfChoiceAndConsultationRight ∧
  (a.substantialInjusticeWouldOtherwiseResult →
    a.stateAssignsPractitionerAtStateExpense ∧
    a.informedPromptlyOfStateAssignmentRight)

theorem detaineePromptNoticeOfStateAssignmentRight
    (a : DetaineeLegalAssistance)
    (h : a.compliant)
    (hSubstantial : a.substantialInjusticeWouldOtherwiseResult) :
    a.informedPromptlyOfStateAssignmentRight :=
  (h.2.2 hSubstantial).2

theorem detaineeStateAssignmentWhenSubstantialInjustice
    (a : DetaineeLegalAssistance)
    (h : a.compliant)
    (hSubstantial : a.substantialInjusticeWouldOtherwiseResult) :
    a.stateAssignsPractitionerAtStateExpense :=
  (h.2.2 hSubstantial).1

/-- Without the substantial-injustice trigger, section 35(2)(c) does not
make either state assignment or notice of that conditional entitlement a
precondition of compliance. -/
theorem detaineeAssignmentAndNoticeAreConditional :
    ∃ a : DetaineeLegalAssistance,
      a.compliant ∧
      ¬ a.substantialInjusticeWouldOtherwiseResult ∧
      ¬ a.stateAssignsPractitionerAtStateExpense ∧
      ¬ a.informedPromptlyOfStateAssignmentRight := by
  let a : DetaineeLegalAssistance :=
    { mayChooseAndConsultLegalPractitioner := True
      informedPromptlyOfChoiceAndConsultationRight := True
      substantialInjusticeWouldOtherwiseResult := False
      stateAssignsPractitionerAtStateExpense := False
      informedPromptlyOfStateAssignmentRight := False }
  refine ⟨a, ?_, ?_, ?_, ?_⟩
  · simp [DetaineeLegalAssistance.compliant, a]
  · simp [a]
  · simp [a]
  · simp [a]

/-- Section 35(2)(c): where substantial injustice would otherwise
result, the State must assign a practitioner, bear the expense, and give
prompt notice of this conditional entitlement. -/
structure Section35DetentionStateFundedAssistance (Person : Type) where
  detained : Person → Prop
  sentencedPrisoner : Person → Prop
  substantialInjusticeWouldOtherwiseResult : Person → Prop
  practitionerAssignedByState : Person → Prop
  assignmentAtStateExpense : Person → Prop
  informedPromptlyOfAssignmentRight : Person → Prop

def Section35DetentionStateFundedAssistance.compliant
    {Person : Type} (a : Section35DetentionStateFundedAssistance Person) : Prop :=
  ∀ person, (a.detained person ∨ a.sentencedPrisoner person) →
    a.substantialInjusticeWouldOtherwiseResult person →
      a.practitionerAssignedByState person ∧
      a.assignmentAtStateExpense person ∧
      a.informedPromptlyOfAssignmentRight person

theorem section35_2_c_every_qualifying_detainee_receives_state_funded_assistance
    {Person : Type} (a : Section35DetentionStateFundedAssistance Person)
    (h : a.compliant) (person : Person)
    (hCovered : a.detained person ∨ a.sentencedPrisoner person)
    (hSubstantial : a.substantialInjusticeWouldOtherwiseResult person) :
    a.practitionerAssignedByState person ∧
      a.assignmentAtStateExpense person ∧
      a.informedPromptlyOfAssignmentRight person :=
  h person hCovered hSubstantial

def section35_2_c_missing_state_assignment_countermodel :
    Section35DetentionStateFundedAssistance Unit where
  detained := fun _ => True
  sentencedPrisoner := fun _ => False
  substantialInjusticeWouldOtherwiseResult := fun _ => True
  practitionerAssignedByState := fun _ => False
  assignmentAtStateExpense := fun _ => True
  informedPromptlyOfAssignmentRight := fun _ => True

theorem section35_2_c_state_assignment_is_required :
    ¬ section35_2_c_missing_state_assignment_countermodel.compliant := by
  simp [Section35DetentionStateFundedAssistance.compliant,
    section35_2_c_missing_state_assignment_countermodel]

def section35_2_c_missing_state_expense_countermodel :
    Section35DetentionStateFundedAssistance Unit where
  detained := fun _ => False
  sentencedPrisoner := fun _ => True
  substantialInjusticeWouldOtherwiseResult := fun _ => True
  practitionerAssignedByState := fun _ => True
  assignmentAtStateExpense := fun _ => False
  informedPromptlyOfAssignmentRight := fun _ => True

theorem section35_2_c_assignment_must_be_at_state_expense :
    ¬ section35_2_c_missing_state_expense_countermodel.compliant := by
  simp [Section35DetentionStateFundedAssistance.compliant,
    section35_2_c_missing_state_expense_countermodel]

def section35_2_c_late_notice_countermodel :
    Section35DetentionStateFundedAssistance Unit where
  detained := fun _ => True
  sentencedPrisoner := fun _ => False
  substantialInjusticeWouldOtherwiseResult := fun _ => True
  practitionerAssignedByState := fun _ => True
  assignmentAtStateExpense := fun _ => True
  informedPromptlyOfAssignmentRight := fun _ => False

theorem section35_2_c_assignment_right_notice_must_be_prompt :
    ¬ section35_2_c_late_notice_countermodel.compliant := by
  simp [Section35DetentionStateFundedAssistance.compliant,
    section35_2_c_late_notice_countermodel]

theorem section35_2_c_assignment_is_conditional :
    ∃ a : Section35DetentionStateFundedAssistance Unit,
      a.compliant ∧
      ¬ a.substantialInjusticeWouldOtherwiseResult () ∧
      ¬ a.practitionerAssignedByState () ∧
      ¬ a.assignmentAtStateExpense () ∧
      ¬ a.informedPromptlyOfAssignmentRight () := by
  let a : Section35DetentionStateFundedAssistance Unit :=
    { detained := fun _ => True
      sentencedPrisoner := fun _ => False
      substantialInjusticeWouldOtherwiseResult := fun _ => False
      practitionerAssignedByState := fun _ => False
      assignmentAtStateExpense := fun _ => False
      informedPromptlyOfAssignmentRight := fun _ => False }
  refine ⟨a, ?_, ?_, ?_, ?_, ?_⟩
  · simp [Section35DetentionStateFundedAssistance.compliant, a]
  · simp [a]
  · simp [a]
  · simp [a]
  · simp [a]

/-- Section 35(2)(d): every detained person must be able personally to
challenge the lawfulness of detention before a court; unlawful detention
requires release. -/
structure Section35UniversalDetentionChallenge (Person : Type) where
  detained : Person → Prop
  mayChallengePersonallyBeforeCourt : Person → Prop
  detentionIsUnlawful : Person → Prop
  released : Person → Prop

def Section35UniversalDetentionChallenge.compliant
    {Person : Type} (c : Section35UniversalDetentionChallenge Person) : Prop :=
  ∀ person, c.detained person →
    c.mayChallengePersonallyBeforeCourt person ∧
    (c.detentionIsUnlawful person → c.released person)

theorem section35_2_d_every_detainee_may_challenge_personally_before_court
    {Person : Type} (c : Section35UniversalDetentionChallenge Person)
    (h : c.compliant) (person : Person)
    (hDetained : c.detained person) :
    c.mayChallengePersonallyBeforeCourt person :=
  (h person hDetained).1

theorem section35_2_d_unlawful_detention_requires_release
    {Person : Type} (c : Section35UniversalDetentionChallenge Person)
    (h : c.compliant) (person : Person)
    (hDetained : c.detained person)
    (hUnlawful : c.detentionIsUnlawful person) :
    c.released person :=
  (h person hDetained).2 hUnlawful

def section35_2_d_no_personal_challenge_countermodel :
    Section35UniversalDetentionChallenge Unit where
  detained := fun _ => True
  mayChallengePersonallyBeforeCourt := fun _ => False
  detentionIsUnlawful := fun _ => False
  released := fun _ => False

theorem section35_2_d_personal_challenge_is_required :
    ¬ section35_2_d_no_personal_challenge_countermodel.compliant := by
  simp [Section35UniversalDetentionChallenge.compliant,
    section35_2_d_no_personal_challenge_countermodel]

def section35_2_d_unlawful_detention_without_release_countermodel :
    Section35UniversalDetentionChallenge Unit where
  detained := fun _ => True
  mayChallengePersonallyBeforeCourt := fun _ => True
  detentionIsUnlawful := fun _ => True
  released := fun _ => False

theorem section35_2_d_unlawful_detention_must_end_in_release :
    ¬ section35_2_d_unlawful_detention_without_release_countermodel.compliant := by
  simp [Section35UniversalDetentionChallenge.compliant,
    section35_2_d_unlawful_detention_without_release_countermodel]

/-- Section 35(2)(e): for every detained person, including every
sentenced prisoner, detention conditions must be consistent with human
dignity and include the listed minimum provision at State expense. -/
structure Section35UniversalDignifiedDetentionConditions (Person : Type) where
  detained : Person → Prop
  sentencedPrisoner : Person → Prop
  conditions : Person → DignifiedDetentionConditions

def Section35UniversalDignifiedDetentionConditions.compliant
    {Person : Type}
    (c : Section35UniversalDignifiedDetentionConditions Person) : Prop :=
  ∀ person, (c.detained person ∨ c.sentencedPrisoner person) →
    (c.conditions person).compliant

theorem section35_2_e_every_detainee_has_dignified_minimum_conditions
    {Person : Type}
    (c : Section35UniversalDignifiedDetentionConditions Person)
    (h : c.compliant) (person : Person)
    (hCovered : c.detained person ∨ c.sentencedPrisoner person) :
    (c.conditions person).compliant :=
  h person hCovered

theorem section35_2_e_dignified_conditions_include_exercise
    {Person : Type}
    (c : Section35UniversalDignifiedDetentionConditions Person)
    (h : c.compliant) (person : Person)
    (hCovered : c.detained person ∨ c.sentencedPrisoner person) :
    (c.conditions person).opportunityForExercise :=
  (h person hCovered).2.1

theorem section35_2_e_dignified_conditions_include_accommodation
    {Person : Type}
    (c : Section35UniversalDignifiedDetentionConditions Person)
    (h : c.compliant) (person : Person)
    (hCovered : c.detained person ∨ c.sentencedPrisoner person) :
    (c.conditions person).adequateAccommodationAtStateExpense :=
  (h person hCovered).2.2.1

theorem section35_2_e_dignified_conditions_include_nutrition
    {Person : Type}
    (c : Section35UniversalDignifiedDetentionConditions Person)
    (h : c.compliant) (person : Person)
    (hCovered : c.detained person ∨ c.sentencedPrisoner person) :
    (c.conditions person).adequateNutritionAtStateExpense :=
  (h person hCovered).2.2.2.1

theorem section35_2_e_dignified_conditions_include_reading_material
    {Person : Type}
    (c : Section35UniversalDignifiedDetentionConditions Person)
    (h : c.compliant) (person : Person)
    (hCovered : c.detained person ∨ c.sentencedPrisoner person) :
    (c.conditions person).readingMaterialAtStateExpense :=
  (h person hCovered).2.2.2.2.1

theorem section35_2_e_dignified_conditions_include_medical_treatment
    {Person : Type}
    (c : Section35UniversalDignifiedDetentionConditions Person)
    (h : c.compliant) (person : Person)
    (hCovered : c.detained person ∨ c.sentencedPrisoner person) :
    (c.conditions person).medicalTreatmentAtStateExpense :=
  (h person hCovered).2.2.2.2.2

def section35_2_e_missing_minimum_conditions_countermodel :
    Section35UniversalDignifiedDetentionConditions Unit where
  detained := fun _ => False
  sentencedPrisoner := fun _ => True
  conditions := fun _ =>
    { conditionsConsistentWithHumanDignity := True
      opportunityForExercise := False
      adequateAccommodationAtStateExpense := False
      adequateNutritionAtStateExpense := False
      readingMaterialAtStateExpense := False
      medicalTreatmentAtStateExpense := False }

theorem section35_2_e_every_listed_minimum_is_required :
    ¬ section35_2_e_missing_minimum_conditions_countermodel.compliant := by
  simp [Section35UniversalDignifiedDetentionConditions.compliant,
    DignifiedDetentionConditions.compliant,
    section35_2_e_missing_minimum_conditions_countermodel]

/-- Section 35(2)(f) names four distinct protected visitor relationships.
For each such relationship that exists for a detained person, the person
must be able to communicate with and receive visits from that visitor. -/
inductive Section35DetaineeVisitorCategory where
  | spouseOrPartner
  | nextOfKin
  | chosenReligiousCounsellor
  | chosenMedicalPractitioner
  deriving DecidableEq, Repr

def section35DetaineeVisitorCategories : List Section35DetaineeVisitorCategory :=
  [ .spouseOrPartner, .nextOfKin, .chosenReligiousCounsellor,
    .chosenMedicalPractitioner ]

theorem section35_2_f_four_visitor_categories_are_distinct :
    section35DetaineeVisitorCategories.Nodup ∧
    section35DetaineeVisitorCategories.length = 4 := by
  decide

structure Section35UniversalDetaineeCommunicationAndVisits (Person : Type) where
  detained : Person → Prop
  hasProtectedVisitor : Person → Section35DetaineeVisitorCategory → Prop
  mayCommunicateWith : Person → Section35DetaineeVisitorCategory → Prop
  mayReceiveVisitFrom : Person → Section35DetaineeVisitorCategory → Prop

def Section35UniversalDetaineeCommunicationAndVisits.compliant
    {Person : Type}
    (v : Section35UniversalDetaineeCommunicationAndVisits Person) : Prop :=
  ∀ person category, v.detained person →
    v.hasProtectedVisitor person category →
      v.mayCommunicateWith person category ∧
      v.mayReceiveVisitFrom person category

theorem section35_2_f_every_detainee_may_communicate_and_receive_visits
    {Person : Type}
    (v : Section35UniversalDetaineeCommunicationAndVisits Person)
    (h : v.compliant) (person : Person)
    (category : Section35DetaineeVisitorCategory)
    (hDetained : v.detained person)
    (hVisitor : v.hasProtectedVisitor person category) :
    v.mayCommunicateWith person category ∧
      v.mayReceiveVisitFrom person category :=
  h person category hDetained hVisitor

/-- Section 35(2)(f)(i): the spouse-or-partner relationship receives both
communication and visitation access where that relationship exists. -/
theorem section35_2_f_i_spouse_or_partner_access_is_required
    {Person : Type}
    (v : Section35UniversalDetaineeCommunicationAndVisits Person)
    (h : v.compliant) (person : Person)
    (hDetained : v.detained person)
    (hVisitor : v.hasProtectedVisitor person .spouseOrPartner) :
    v.mayCommunicateWith person .spouseOrPartner ∧
      v.mayReceiveVisitFrom person .spouseOrPartner :=
  h person .spouseOrPartner hDetained hVisitor

/-- Section 35(2)(f)(ii): the next-of-kin relationship receives both
communication and visitation access where that relationship exists. -/
theorem section35_2_f_ii_next_of_kin_access_is_required
    {Person : Type}
    (v : Section35UniversalDetaineeCommunicationAndVisits Person)
    (h : v.compliant) (person : Person)
    (hDetained : v.detained person)
    (hVisitor : v.hasProtectedVisitor person .nextOfKin) :
    v.mayCommunicateWith person .nextOfKin ∧
      v.mayReceiveVisitFrom person .nextOfKin :=
  h person .nextOfKin hDetained hVisitor

/-- Section 35(2)(f)(iii): the chosen religious counsellor receives both
communication and visitation access where that choice/relationship exists. -/
theorem section35_2_f_iii_chosen_religious_counsellor_access_is_required
    {Person : Type}
    (v : Section35UniversalDetaineeCommunicationAndVisits Person)
    (h : v.compliant) (person : Person)
    (hDetained : v.detained person)
    (hVisitor : v.hasProtectedVisitor person .chosenReligiousCounsellor) :
    v.mayCommunicateWith person .chosenReligiousCounsellor ∧
      v.mayReceiveVisitFrom person .chosenReligiousCounsellor :=
  h person .chosenReligiousCounsellor hDetained hVisitor

/-- Section 35(2)(f)(iv): the chosen medical practitioner receives both
communication and visitation access where that choice/relationship exists. -/
theorem section35_2_f_iv_chosen_medical_practitioner_access_is_required
    {Person : Type}
    (v : Section35UniversalDetaineeCommunicationAndVisits Person)
    (h : v.compliant) (person : Person)
    (hDetained : v.detained person)
    (hVisitor : v.hasProtectedVisitor person .chosenMedicalPractitioner) :
    v.mayCommunicateWith person .chosenMedicalPractitioner ∧
      v.mayReceiveVisitFrom person .chosenMedicalPractitioner :=
  h person .chosenMedicalPractitioner hDetained hVisitor

def section35_2_f_missing_communication_countermodel :
    Section35UniversalDetaineeCommunicationAndVisits Unit where
  detained := fun _ => True
  hasProtectedVisitor := fun _ category => category = .spouseOrPartner
  mayCommunicateWith := fun _ _ => False
  mayReceiveVisitFrom := fun _ _ => True

theorem section35_2_f_communication_with_protected_visitors_is_required :
    ¬ section35_2_f_missing_communication_countermodel.compliant := by
  intro h
  have hAccess := h () .spouseOrPartner True.intro rfl
  exact hAccess.1

def section35_2_f_missing_visit_countermodel :
    Section35UniversalDetaineeCommunicationAndVisits Unit where
  detained := fun _ => True
  hasProtectedVisitor := fun _ category => category = .nextOfKin
  mayCommunicateWith := fun _ _ => True
  mayReceiveVisitFrom := fun _ _ => False

theorem section35_2_f_visits_from_protected_visitors_are_required :
    ¬ section35_2_f_missing_visit_countermodel.compliant := by
  intro h
  have hAccess := h () .nextOfKin True.intro rfl
  exact hAccess.2

def section35_2_f_no_visitor_no_visit_duty_countermodel :
    Section35UniversalDetaineeCommunicationAndVisits Unit where
  detained := fun _ => True
  hasProtectedVisitor := fun _ _ => False
  mayCommunicateWith := fun _ _ => False
  mayReceiveVisitFrom := fun _ _ => False

theorem section35_2_f_no_protected_visitor_does_not_create_one :
    section35_2_f_no_visitor_no_visit_duty_countermodel.compliant := by
  intro person category hDetained hVisitor
  exact False.elim hVisitor

/-- Parent-level section 35(2) projection: every detained person,
including a sentenced prisoner, has each of the six separately modelled
detention guarantees in the source catalogue. The substantive conditions
and fact-dependent triggers remain in their clause-specific predicates. -/
theorem section35_2_every_detained_person_has_all_six_enumerated_rights
    {Person : Type} (rights : Section35UniversalProceduralRights Person)
    (person : Person) (hDetained : rights.detained person) :
    rights.detainedPersonRight .detaineePromptlyInformedOfReasons person ∧
    rights.detainedPersonRight .detaineeMayConsultLegalPractitioner person ∧
    rights.detainedPersonRight
      .stateFundedPractitionerWhenSubstantialInjusticeOtherwise person ∧
    rights.detainedPersonRight
      .challengeLawfulnessOfDetentionAndReleaseIfUnlawful person ∧
    rights.detainedPersonRight .conditionsConsistentWithHumanDignity person ∧
    rights.detainedPersonRight .communicateWithAndReceiveVisits person := by
  constructor
  · exact section35_every_detained_person_has_each_detention_right
      rights person hDetained .detaineePromptlyInformedOfReasons (by decide)
  constructor
  · exact section35_every_detained_person_has_each_detention_right
      rights person hDetained .detaineeMayConsultLegalPractitioner (by decide)
  constructor
  · exact section35_every_detained_person_has_each_detention_right
      rights person hDetained
        .stateFundedPractitionerWhenSubstantialInjusticeOtherwise (by decide)
  constructor
  · exact section35_every_detained_person_has_each_detention_right
      rights person hDetained
        .challengeLawfulnessOfDetentionAndReleaseIfUnlawful (by decide)
  constructor
  · exact section35_every_detained_person_has_each_detention_right
      rights person hDetained .conditionsConsistentWithHumanDignity (by decide)
  · exact section35_every_detained_person_has_each_detention_right
      rights person hDetained .communicateWithAndReceiveVisits (by decide)

/-- Section 35(3)(g)–(h): equivalent legal representation and prompt-notice
guarantees for an accused person, with state assignment conditional on
substantial injustice otherwise resulting. -/
structure AccusedLegalAssistance where
  mayChooseAndBeRepresentedByLegalPractitioner : Prop
  informedPromptlyOfChoiceAndRepresentationRight : Prop
  substantialInjusticeWouldOtherwiseResult : Prop
  stateAssignsPractitionerAtStateExpense : Prop
  informedPromptlyOfStateAssignmentRight : Prop

def AccusedLegalAssistance.compliant (a : AccusedLegalAssistance) : Prop :=
  a.mayChooseAndBeRepresentedByLegalPractitioner ∧
  a.informedPromptlyOfChoiceAndRepresentationRight ∧
  (a.substantialInjusticeWouldOtherwiseResult →
    a.stateAssignsPractitionerAtStateExpense ∧
    a.informedPromptlyOfStateAssignmentRight)

theorem accusedPromptNoticeOfStateAssignmentRight
    (a : AccusedLegalAssistance)
    (h : a.compliant)
    (hSubstantial : a.substantialInjusticeWouldOtherwiseResult) :
    a.informedPromptlyOfStateAssignmentRight :=
  (h.2.2 hSubstantial).2

theorem accusedStateAssignmentWhenSubstantialInjustice
    (a : AccusedLegalAssistance)
    (h : a.compliant)
    (hSubstantial : a.substantialInjusticeWouldOtherwiseResult) :
    a.stateAssignsPractitionerAtStateExpense :=
  (h.2.2 hSubstantial).1

/-- Without the substantial-injustice trigger, section 35(3)(g) does not
make state assignment or notice of that conditional entitlement a
precondition of compliance. -/
theorem accusedAssignmentAndNoticeAreConditional :
    ∃ a : AccusedLegalAssistance,
      a.compliant ∧
      ¬ a.substantialInjusticeWouldOtherwiseResult ∧
      ¬ a.stateAssignsPractitionerAtStateExpense ∧
      ¬ a.informedPromptlyOfStateAssignmentRight := by
  let a : AccusedLegalAssistance :=
    { mayChooseAndBeRepresentedByLegalPractitioner := True
      informedPromptlyOfChoiceAndRepresentationRight := True
      substantialInjusticeWouldOtherwiseResult := False
      stateAssignsPractitionerAtStateExpense := False
      informedPromptlyOfStateAssignmentRight := False }
  refine ⟨a, ?_, ?_, ?_, ?_⟩
  · simp [AccusedLegalAssistance.compliant, a]
  · simp [a]
  · simp [a]
  · simp [a]

/-- Section 35(3)(g): State-funded legal assistance is conditional on
substantial injustice otherwise resulting. Assignment, payment by the
State, and prompt notice are separate obligations. -/
structure Section35AccusedStateFundedAssistance (Person : Type) where
  accused : Person → Prop
  substantialInjusticeWouldOtherwiseResult : Person → Prop
  stateAssignsLegalPractitioner : Person → Prop
  stateBearsAssignmentExpense : Person → Prop
  informedPromptlyOfConditionalRight : Person → Prop

def Section35AccusedStateFundedAssistance.compliant
    {Person : Type} (a : Section35AccusedStateFundedAssistance Person) : Prop :=
  ∀ person, a.accused person →
    a.substantialInjusticeWouldOtherwiseResult person →
      a.stateAssignsLegalPractitioner person ∧
      a.stateBearsAssignmentExpense person ∧
      a.informedPromptlyOfConditionalRight person

theorem section35_3_g_every_qualifying_accused_receives_state_funded_assistance
    {Person : Type} (a : Section35AccusedStateFundedAssistance Person)
    (h : a.compliant) (person : Person) (ha : a.accused person)
    (hs : a.substantialInjusticeWouldOtherwiseResult person) :
    a.stateAssignsLegalPractitioner person ∧
      a.stateBearsAssignmentExpense person ∧
      a.informedPromptlyOfConditionalRight person :=
  h person ha hs

theorem section35_3_g_assignment_is_required_when_triggered
    {Person : Type} (a : Section35AccusedStateFundedAssistance Person)
    (h : a.compliant) (person : Person) (ha : a.accused person)
    (hs : a.substantialInjusticeWouldOtherwiseResult person) :
    a.stateAssignsLegalPractitioner person :=
  (h person ha hs).1

theorem section35_3_g_expense_must_be_borne_by_state
    {Person : Type} (a : Section35AccusedStateFundedAssistance Person)
    (h : a.compliant) (person : Person) (ha : a.accused person)
    (hs : a.substantialInjusticeWouldOtherwiseResult person) :
    a.stateBearsAssignmentExpense person :=
  (h person ha hs).2.1

theorem section35_3_g_notice_must_be_prompt
    {Person : Type} (a : Section35AccusedStateFundedAssistance Person)
    (h : a.compliant) (person : Person) (ha : a.accused person)
    (hs : a.substantialInjusticeWouldOtherwiseResult person) :
    a.informedPromptlyOfConditionalRight person :=
  (h person ha hs).2.2

def section35_3_g_no_state_assignment_countermodel :
    Section35AccusedStateFundedAssistance Unit where
  accused := fun _ => True
  substantialInjusticeWouldOtherwiseResult := fun _ => True
  stateAssignsLegalPractitioner := fun _ => False
  stateBearsAssignmentExpense := fun _ => True
  informedPromptlyOfConditionalRight := fun _ => True

theorem section35_3_g_state_assignment_is_mandatory :
    ¬ section35_3_g_no_state_assignment_countermodel.compliant := by
  simp [Section35AccusedStateFundedAssistance.compliant,
    section35_3_g_no_state_assignment_countermodel]

def section35_3_g_unfunded_assignment_countermodel :
    Section35AccusedStateFundedAssistance Unit where
  accused := fun _ => True
  substantialInjusticeWouldOtherwiseResult := fun _ => True
  stateAssignsLegalPractitioner := fun _ => True
  stateBearsAssignmentExpense := fun _ => False
  informedPromptlyOfConditionalRight := fun _ => True

theorem section35_3_g_assignment_must_be_at_state_expense :
    ¬ section35_3_g_unfunded_assignment_countermodel.compliant := by
  simp [Section35AccusedStateFundedAssistance.compliant,
    section35_3_g_unfunded_assignment_countermodel]

def section35_3_g_late_notice_countermodel :
    Section35AccusedStateFundedAssistance Unit where
  accused := fun _ => True
  substantialInjusticeWouldOtherwiseResult := fun _ => True
  stateAssignsLegalPractitioner := fun _ => True
  stateBearsAssignmentExpense := fun _ => True
  informedPromptlyOfConditionalRight := fun _ => False

theorem section35_3_g_notice_must_be_prompt_when_triggered :
    ¬ section35_3_g_late_notice_countermodel.compliant := by
  simp [Section35AccusedStateFundedAssistance.compliant,
    section35_3_g_late_notice_countermodel]

def section35_3_g_no_trigger_no_assignment_countermodel :
    Section35AccusedStateFundedAssistance Unit where
  accused := fun _ => True
  substantialInjusticeWouldOtherwiseResult := fun _ => False
  stateAssignsLegalPractitioner := fun _ => False
  stateBearsAssignmentExpense := fun _ => False
  informedPromptlyOfConditionalRight := fun _ => False

theorem section35_3_g_state_assignment_is_conditional :
    section35_3_g_no_trigger_no_assignment_countermodel.compliant := by
  simp [Section35AccusedStateFundedAssistance.compliant,
    section35_3_g_no_trigger_no_assignment_countermodel]

/-- Section 35(3)(h): every accused person is presumed innocent,
may remain silent, and may not be compelled to testify during proceedings.
The three guarantees are modelled separately. -/
structure Section35AccusedPresumptionSilenceTestimony (Person : Type) where
  accused : Person → Prop
  presumedInnocent : Person → Prop
  mayRemainSilent : Person → Prop
  notRequiredToTestifyDuringProceedings : Person → Prop

def Section35AccusedPresumptionSilenceTestimony.compliant
    {Person : Type}
    (r : Section35AccusedPresumptionSilenceTestimony Person) : Prop :=
  ∀ person, r.accused person →
    r.presumedInnocent person ∧
    r.mayRemainSilent person ∧
    r.notRequiredToTestifyDuringProceedings person

theorem section35_3_h_every_accused_person_has_three_distinct_guarantees
    {Person : Type}
    (r : Section35AccusedPresumptionSilenceTestimony Person)
    (h : r.compliant) (person : Person) (ha : r.accused person) :
    r.presumedInnocent person ∧
    r.mayRemainSilent person ∧
    r.notRequiredToTestifyDuringProceedings person :=
  h person ha

def section35_3_h_missing_presumption_countermodel :
    Section35AccusedPresumptionSilenceTestimony Unit where
  accused := fun _ => True
  presumedInnocent := fun _ => False
  mayRemainSilent := fun _ => True
  notRequiredToTestifyDuringProceedings := fun _ => True

theorem section35_3_h_presumption_is_required :
    ¬ section35_3_h_missing_presumption_countermodel.compliant := by
  simp [Section35AccusedPresumptionSilenceTestimony.compliant,
    section35_3_h_missing_presumption_countermodel]

def section35_3_h_missing_silence_countermodel :
    Section35AccusedPresumptionSilenceTestimony Unit where
  accused := fun _ => True
  presumedInnocent := fun _ => True
  mayRemainSilent := fun _ => False
  notRequiredToTestifyDuringProceedings := fun _ => True

theorem section35_3_h_silence_is_required :
    ¬ section35_3_h_missing_silence_countermodel.compliant := by
  simp [Section35AccusedPresumptionSilenceTestimony.compliant,
    section35_3_h_missing_silence_countermodel]

def section35_3_h_compelled_testimony_countermodel :
    Section35AccusedPresumptionSilenceTestimony Unit where
  accused := fun _ => True
  presumedInnocent := fun _ => True
  mayRemainSilent := fun _ => True
  notRequiredToTestifyDuringProceedings := fun _ => False

theorem section35_3_h_no_compelled_testimony_is_required :
    ¬ section35_3_h_compelled_testimony_countermodel.compliant := by
  simp [Section35AccusedPresumptionSilenceTestimony.compliant,
    section35_3_h_compelled_testimony_countermodel]

/-- Section 35(3)(i): each accused person has both the right to
adduce evidence and the right to challenge evidence. -/
structure Section35AccusedEvidenceParticipation (Person : Type) where
  accused : Person → Prop
  mayAdduceEvidence : Person → Prop
  mayChallengeEvidence : Person → Prop

def Section35AccusedEvidenceParticipation.compliant
    {Person : Type} (e : Section35AccusedEvidenceParticipation Person) : Prop :=
  ∀ person, e.accused person →
    e.mayAdduceEvidence person ∧ e.mayChallengeEvidence person

theorem section35_3_i_every_accused_person_may_adduce_and_challenge_evidence
    {Person : Type} (e : Section35AccusedEvidenceParticipation Person)
    (h : e.compliant) (person : Person) (ha : e.accused person) :
    e.mayAdduceEvidence person ∧ e.mayChallengeEvidence person :=
  h person ha

def section35_3_i_denied_adducing_evidence_countermodel :
    Section35AccusedEvidenceParticipation Unit where
  accused := fun _ => True
  mayAdduceEvidence := fun _ => False
  mayChallengeEvidence := fun _ => True

theorem section35_3_i_adducing_evidence_is_required :
    ¬ section35_3_i_denied_adducing_evidence_countermodel.compliant := by
  simp [Section35AccusedEvidenceParticipation.compliant,
    section35_3_i_denied_adducing_evidence_countermodel]

def section35_3_i_denied_challenging_evidence_countermodel :
    Section35AccusedEvidenceParticipation Unit where
  accused := fun _ => True
  mayAdduceEvidence := fun _ => True
  mayChallengeEvidence := fun _ => False

theorem section35_3_i_challenging_evidence_is_required :
    ¬ section35_3_i_denied_challenging_evidence_countermodel.compliant := by
  simp [Section35AccusedEvidenceParticipation.compliant,
    section35_3_i_denied_challenging_evidence_countermodel]

/-- Section 35(3)(j): an accused person may not be compelled to give
self-incriminating evidence. -/
structure Section35AccusedSelfIncrimination (Person : Type) where
  accused : Person → Prop
  compelledToGiveSelfIncriminatingEvidence : Person → Prop

def Section35AccusedSelfIncrimination.compliant
    {Person : Type} (s : Section35AccusedSelfIncrimination Person) : Prop :=
  ∀ person, s.accused person →
    ¬ s.compelledToGiveSelfIncriminatingEvidence person

theorem section35_3_j_every_accused_person_is_protected_from_compelled_self_incrimination
    {Person : Type} (s : Section35AccusedSelfIncrimination Person)
    (h : s.compliant) (person : Person) (ha : s.accused person) :
    ¬ s.compelledToGiveSelfIncriminatingEvidence person :=
  h person ha

def section35_3_j_compelled_self_incrimination_countermodel :
    Section35AccusedSelfIncrimination Unit where
  accused := fun _ => True
  compelledToGiveSelfIncriminatingEvidence := fun _ => True

theorem section35_3_j_compelled_self_incrimination_is_prohibited :
    ¬ section35_3_j_compelled_self_incrimination_countermodel.compliant := by
  simp [Section35AccusedSelfIncrimination.compliant,
    section35_3_j_compelled_self_incrimination_countermodel]

/-- A person may be accused without being compelled to give
self-incriminating evidence. This boundary witness prevents the prohibition
from being misread as a prohibition on every accused person's testimony. -/
def section35_3_j_no_compulsion_boundary_witness :
    Section35AccusedSelfIncrimination Unit where
  accused := fun _ => True
  compelledToGiveSelfIncriminatingEvidence := fun _ => False

theorem section35_3_j_no_compulsion_boundary_witness_is_compliant :
    section35_3_j_no_compulsion_boundary_witness.compliant := by
  simp [Section35AccusedSelfIncrimination.compliant,
    section35_3_j_no_compulsion_boundary_witness]

/-- Section 35(3)(k): each accused person must be tried in a language
they understand, or, where that is not practicable, receive interpretation
of the proceedings in that language. -/
structure Section35AccusedTrialLanguage (Person : Type) where
  accused : Person → Prop
  trialConductedInLanguageAccusedUnderstands : Person → Prop
  trialInUnderstoodLanguageIsPracticable : Person → Prop
  proceedingsInterpretedInLanguageAccusedUnderstands : Person → Prop

def Section35AccusedTrialLanguage.compliant
    {Person : Type} (l : Section35AccusedTrialLanguage Person) : Prop :=
  ∀ person, l.accused person →
    (l.trialConductedInLanguageAccusedUnderstands person ∨
      (¬ l.trialInUnderstoodLanguageIsPracticable person ∧
        l.proceedingsInterpretedInLanguageAccusedUnderstands person))

theorem section35_3_k_every_accused_receives_understood_language_or_interpretation
    {Person : Type} (l : Section35AccusedTrialLanguage Person)
    (h : l.compliant) (person : Person) (ha : l.accused person) :
    l.trialConductedInLanguageAccusedUnderstands person ∨
      (¬ l.trialInUnderstoodLanguageIsPracticable person ∧
        l.proceedingsInterpretedInLanguageAccusedUnderstands person) :=
  h person ha

def section35_3_k_no_interpretation_when_needed_countermodel :
    Section35AccusedTrialLanguage Unit where
  accused := fun _ => True
  trialConductedInLanguageAccusedUnderstands := fun _ => False
  trialInUnderstoodLanguageIsPracticable := fun _ => False
  proceedingsInterpretedInLanguageAccusedUnderstands := fun _ => False

theorem section35_3_k_interpretation_is_required_when_not_practicable :
    ¬ section35_3_k_no_interpretation_when_needed_countermodel.compliant := by
  simp [Section35AccusedTrialLanguage.compliant,
    section35_3_k_no_interpretation_when_needed_countermodel]

/-- Where the accused is tried in a language they understand, and that
language is practicable, the constitutional alternative does not impose
a separate unconditional interpretation duty. -/
def section35_3_k_understood_language_boundary_witness :
    Section35AccusedTrialLanguage Unit where
  accused := fun _ => True
  trialConductedInLanguageAccusedUnderstands := fun _ => True
  trialInUnderstoodLanguageIsPracticable := fun _ => True
  proceedingsInterpretedInLanguageAccusedUnderstands := fun _ => False

theorem section35_3_k_understood_language_boundary_witness_is_compliant :
    section35_3_k_understood_language_boundary_witness.compliant := by
  simp [Section35AccusedTrialLanguage.compliant,
    section35_3_k_understood_language_boundary_witness]

/-- Section 35(3)(l): conviction is prohibited for conduct that was not
an offence under either national or international law when committed or
omitted. -/
structure Section35RetroactiveOffenceProtection (Person Conduct : Type) where
  accusedOf : Person → Conduct → Prop
  nationalOffenceAtTimeOfConduct : Conduct → Prop
  internationalOffenceAtTimeOfConduct : Conduct → Prop
  convictedOf : Person → Conduct → Prop

def Section35RetroactiveOffenceProtection.compliant
    {Person Conduct : Type}
    (r : Section35RetroactiveOffenceProtection Person Conduct) : Prop :=
  ∀ person conduct, r.accusedOf person conduct →
    (¬ r.nationalOffenceAtTimeOfConduct conduct ∧
      ¬ r.internationalOffenceAtTimeOfConduct conduct) →
        ¬ r.convictedOf person conduct

theorem section35_3_l_no_conviction_for_conduct_not_offence_at_time
    {Person Conduct : Type}
    (r : Section35RetroactiveOffenceProtection Person Conduct)
    (h : r.compliant) (person : Person) (conduct : Conduct)
    (ha : r.accusedOf person conduct)
    (hn : ¬ r.nationalOffenceAtTimeOfConduct conduct)
    (hi : ¬ r.internationalOffenceAtTimeOfConduct conduct) :
    ¬ r.convictedOf person conduct :=
  h person conduct ha ⟨hn, hi⟩

def section35_3_l_retroactive_conviction_countermodel :
    Section35RetroactiveOffenceProtection Unit Unit where
  accusedOf := fun _ _ => True
  nationalOffenceAtTimeOfConduct := fun _ => False
  internationalOffenceAtTimeOfConduct := fun _ => False
  convictedOf := fun _ _ => True

theorem section35_3_l_retroactive_conviction_is_prohibited :
    ¬ section35_3_l_retroactive_conviction_countermodel.compliant := by
  simp [Section35RetroactiveOffenceProtection.compliant,
    section35_3_l_retroactive_conviction_countermodel]


/-- A conviction is not barred by section 35(3)(l) merely because the
prohibition is engaged: this witness has an offence under national law
at the time of the conduct. -/
def section35_3_l_offence_at_time_boundary_witness :
    Section35RetroactiveOffenceProtection Unit Unit where
  accusedOf := fun _ _ => True
  nationalOffenceAtTimeOfConduct := fun _ => True
  internationalOffenceAtTimeOfConduct := fun _ => False
  convictedOf := fun _ _ => True

theorem section35_3_l_offence_at_time_boundary_witness_is_compliant :
    section35_3_l_offence_at_time_boundary_witness.compliant := by
  simp [Section35RetroactiveOffenceProtection.compliant,
    section35_3_l_offence_at_time_boundary_witness]

/-- Section 35(3)(m): a person may not be tried again for an offence
concerning an act or omission for which they were previously acquitted
or convicted. -/
structure Section35DoubleJeopardy (Person Conduct : Type) where
  previouslyAcquittedFor : Person → Conduct → Prop
  previouslyConvictedFor : Person → Conduct → Prop
  triedAgainForOffenceConcerning : Person → Conduct → Prop

def Section35DoubleJeopardy.compliant
    {Person Conduct : Type} (d : Section35DoubleJeopardy Person Conduct) : Prop :=
  ∀ person conduct,
    (d.previouslyAcquittedFor person conduct ∨
      d.previouslyConvictedFor person conduct) →
        ¬ d.triedAgainForOffenceConcerning person conduct

theorem section35_3_m_no_retrial_after_acquittal_or_conviction
    {Person Conduct : Type} (d : Section35DoubleJeopardy Person Conduct)
    (h : d.compliant) (person : Person) (conduct : Conduct)
    (hp : d.previouslyAcquittedFor person conduct ∨
      d.previouslyConvictedFor person conduct) :
    ¬ d.triedAgainForOffenceConcerning person conduct :=
  h person conduct hp

def section35_3_m_retrial_after_acquittal_countermodel :
    Section35DoubleJeopardy Unit Unit where
  previouslyAcquittedFor := fun _ _ => True
  previouslyConvictedFor := fun _ _ => False
  triedAgainForOffenceConcerning := fun _ _ => True

theorem section35_3_m_retrial_after_acquittal_is_prohibited :
    ¬ section35_3_m_retrial_after_acquittal_countermodel.compliant := by
  simp [Section35DoubleJeopardy.compliant,
    section35_3_m_retrial_after_acquittal_countermodel]

def section35_3_m_retrial_after_conviction_countermodel :
    Section35DoubleJeopardy Unit Unit where
  previouslyAcquittedFor := fun _ _ => False
  previouslyConvictedFor := fun _ _ => True
  triedAgainForOffenceConcerning := fun _ _ => True

theorem section35_3_m_retrial_after_conviction_is_prohibited :
    ¬ section35_3_m_retrial_after_conviction_countermodel.compliant := by
  simp [Section35DoubleJeopardy.compliant,
    section35_3_m_retrial_after_conviction_countermodel]


/-- Without a prior acquittal or conviction for the conduct, this
particular double-jeopardy prohibition is not triggered. -/
def section35_3_m_no_prior_adjudication_boundary_witness :
    Section35DoubleJeopardy Unit Unit where
  previouslyAcquittedFor := fun _ _ => False
  previouslyConvictedFor := fun _ _ => False
  triedAgainForOffenceConcerning := fun _ _ => True

theorem section35_3_m_no_prior_adjudication_boundary_witness_is_compliant :
    section35_3_m_no_prior_adjudication_boundary_witness.compliant := by
  simp [Section35DoubleJeopardy.compliant,
    section35_3_m_no_prior_adjudication_boundary_witness]

/-- Section 35(3)(n): where the prescribed punishment changes between
commission and sentencing, the punishment imposed must be the least severe
of those prescribed at the two times. The severity ordering is an explicit
legal input, not an assumed numeric scale. -/
structure Section35LeastSeverePunishment (Punishment : Type) where
  prescribedAtCommission : Punishment
  prescribedAtSentencing : Punishment
  punishmentChanged : Prop
  noMoreSevereThan : Punishment → Punishment → Prop
  imposedPunishment : Punishment

def Section35LeastSeverePunishment.compliant
    {Punishment : Type} (p : Section35LeastSeverePunishment Punishment) : Prop :=
  p.punishmentChanged →
    ((p.noMoreSevereThan p.prescribedAtCommission p.prescribedAtSentencing ∧
        p.imposedPunishment = p.prescribedAtCommission) ∨
      (p.noMoreSevereThan p.prescribedAtSentencing p.prescribedAtCommission ∧
        p.imposedPunishment = p.prescribedAtSentencing))

theorem section35_3_n_changed_punishment_uses_least_severe_prescription
    {Punishment : Type} (p : Section35LeastSeverePunishment Punishment)
    (h : p.compliant) (hc : p.punishmentChanged) :
    (p.noMoreSevereThan p.prescribedAtCommission p.prescribedAtSentencing ∧
        p.imposedPunishment = p.prescribedAtCommission) ∨
      (p.noMoreSevereThan p.prescribedAtSentencing p.prescribedAtCommission ∧
        p.imposedPunishment = p.prescribedAtSentencing) :=
  h hc

def section35_3_n_more_severe_punishment_countermodel :
    Section35LeastSeverePunishment Nat where
  prescribedAtCommission := 2
  prescribedAtSentencing := 5
  punishmentChanged := True
  noMoreSevereThan := fun a b => a ≤ b
  imposedPunishment := 5

theorem section35_3_n_more_severe_changed_punishment_is_noncompliant :
    ¬ section35_3_n_more_severe_punishment_countermodel.compliant := by
  simp [Section35LeastSeverePunishment.compliant,
    section35_3_n_more_severe_punishment_countermodel]


/-- If the prescribed punishment has not changed, subsection (3)(n)'s
least-severe-of-two-times condition is not triggered. -/
def section35_3_n_unchanged_punishment_boundary_witness :
    Section35LeastSeverePunishment Nat where
  prescribedAtCommission := 2
  prescribedAtSentencing := 2
  punishmentChanged := False
  noMoreSevereThan := fun a b => a ≤ b
  imposedPunishment := 2

theorem section35_3_n_unchanged_punishment_boundary_witness_is_compliant :
    section35_3_n_unchanged_punishment_boundary_witness.compliant := by
  simp [Section35LeastSeverePunishment.compliant,
    section35_3_n_unchanged_punishment_boundary_witness]

/-- Section 35(3)(o): every accused person has a right of appeal
to, or review by, a higher court. -/
structure Section35AccusedHigherCourtReview (Person : Type) where
  accused : Person → Prop
  mayAppealToHigherCourt : Person → Prop
  mayBeReviewedByHigherCourt : Person → Prop

def Section35AccusedHigherCourtReview.compliant
    {Person : Type} (r : Section35AccusedHigherCourtReview Person) : Prop :=
  ∀ person, r.accused person →
    (r.mayAppealToHigherCourt person ∨
      r.mayBeReviewedByHigherCourt person)

theorem section35_3_o_every_accused_has_higher_court_appeal_or_review
    {Person : Type} (r : Section35AccusedHigherCourtReview Person)
    (h : r.compliant) (person : Person) (ha : r.accused person) :
    r.mayAppealToHigherCourt person ∨
      r.mayBeReviewedByHigherCourt person :=
  h person ha

def section35_3_o_no_higher_court_route_countermodel :
    Section35AccusedHigherCourtReview Unit where
  accused := fun _ => True
  mayAppealToHigherCourt := fun _ => False
  mayBeReviewedByHigherCourt := fun _ => False

theorem section35_3_o_higher_court_route_is_required :
    ¬ section35_3_o_no_higher_court_route_countermodel.compliant := by
  simp [Section35AccusedHigherCourtReview.compliant,
    section35_3_o_no_higher_court_route_countermodel]


/-- The constitutional route is disjunctive: review by a higher court
suffices even where an appeal route is not available. -/
def section35_3_o_review_only_boundary_witness :
    Section35AccusedHigherCourtReview Unit where
  accused := fun _ => True
  mayAppealToHigherCourt := fun _ => False
  mayBeReviewedByHigherCourt := fun _ => True

theorem section35_3_o_review_only_boundary_witness_is_compliant :
    section35_3_o_review_only_boundary_witness.compliant := by
  simp [Section35AccusedHigherCourtReview.compliant,
    section35_3_o_review_only_boundary_witness]

/-- Section 35(2)(f): the four specified classes of visitors. -/
inductive DetaineeVisitor where
  | spouseOrPartner
  | nextOfKin
  | chosenReligiousCounsellor
  | chosenMedicalPractitioner
  deriving DecidableEq, Repr

def section35DetaineeVisitors : List DetaineeVisitor :=
  [ .spouseOrPartner, .nextOfKin, .chosenReligiousCounsellor
  , .chosenMedicalPractitioner ]

/-- A detainee has both communication and visitation rights in respect of
each of the four specified visitor classes. -/
structure DetaineeCommunicationAndVisits where
  mayCommunicateWith : List DetaineeVisitor
  mayReceiveVisitsFrom : List DetaineeVisitor

def DetaineeCommunicationAndVisits.compliant
    (v : DetaineeCommunicationAndVisits) : Prop :=
  (∀ visitor, visitor ∈ section35DetaineeVisitors →
    visitor ∈ v.mayCommunicateWith) ∧
  (∀ visitor, visitor ∈ section35DetaineeVisitors →
    visitor ∈ v.mayReceiveVisitsFrom)

theorem section35_detainee_visitors_have_both_access_modes
    (v : DetaineeCommunicationAndVisits)
    (h : v.compliant) :
    ∀ visitor, visitor ∈ section35DetaineeVisitors →
      visitor ∈ v.mayCommunicateWith ∧ visitor ∈ v.mayReceiveVisitsFrom := by
  intro visitor hVisitor
  exact ⟨h.1 visitor hVisitor, h.2 visitor hVisitor⟩


/-! ## Structural completeness checks for enumerated clauses -/

theorem section12_integrity_has_three_guarantees :
    section12IntegrityGuarantees.length = 3 := by rfl

theorem section13_has_three_prohibitions :
    section13Prohibitions.length = 3 := by rfl

theorem section23_has_ten_labour_right_categories :
    section23LabourRights.length = 10 := by rfl

theorem section25_has_five_compensation_circumstances :
    section25CompensationCircumstances.length = 5 := by rfl

theorem section28_has_thirteen_child_right_categories :
    section28ChildRights.length = 13 := by rfl

theorem section35_has_twelve_arrest_and_detention_categories :
    section35ArrestAndDetentionRights.length = 12 := by rfl

theorem section35_has_seventeen_fair_trial_categories :
    section35FairTrialRights.length = 17 := by rfl

end SouthAfricaConstitution.Rights.Detailed


/-! ## Targeted socio-economic-rights precedent propositions -/

/-- *Grootboom* (paras 42–44, 52 and order para 99): a housing programme
must be comprehensive and coordinated, reasonable in design and execution,
balanced across time horizons, responsive to crisis conditions, inclusive of
significant segments, and attentive to people in desperate need. This is a
bounded proposition record, not the whole of section 26 doctrine. -/
structure GrootboomHousingProgramme where
  withinAvailableResources : Prop
  comprehensiveAndCoordinated : Prop
  reasonableInConception : Prop
  reasonablyImplemented : Prop
  balancedAndFlexible : Prop
  coversShortMediumAndLongTermNeeds : Prop
  respondsToHousingCrises : Prop
  doesNotExcludeSignificantSegments : Prop
  continuouslyReviewed : Prop
  temporaryReliefForPeopleInDesperateNeed : Prop

def GrootboomHousingProgramme.compliant
    (p : GrootboomHousingProgramme) : Prop :=
  p.withinAvailableResources ∧
  p.comprehensiveAndCoordinated ∧
  p.reasonableInConception ∧
  p.reasonablyImplemented ∧
  p.balancedAndFlexible ∧
  p.coversShortMediumAndLongTermNeeds ∧
  p.respondsToHousingCrises ∧
  p.doesNotExcludeSignificantSegments ∧
  p.continuouslyReviewed ∧
  p.temporaryReliefForPeopleInDesperateNeed

theorem grootboom_reasonable_housing_programme_must_include_crisis_relief
    (p : GrootboomHousingProgramme) (h : p.compliant) :
    p.temporaryReliefForPeopleInDesperateNeed := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hCrisisRelief⟩
  exact hCrisisRelief

theorem grootboom_housing_programme_covers_all_time_horizons
    (p : GrootboomHousingProgramme) (h : p.compliant) :
    p.coversShortMediumAndLongTermNeeds := by
  rcases h with ⟨_, _, _, _, _, hTimeHorizons, _, _, _, _⟩
  exact hTimeHorizons

/-- *Treatment Action Campaign (No 2)* (order para 135): this record is
limited to the mother-to-child HIV transmission programme litigated in that
case. It captures the required counselling, testing, medically indicated
treatment, clinical judgment and counsellor training; it is not a general
clinical protocol or a complete section 27 model. -/
structure TACMotherToChildTransmissionProgramme where
  withinAvailableResources : Prop
  comprehensiveAndCoordinated : Prop
  progressivelyRealisesAccessToHealthServices : Prop
  counsellingAndTestingForPregnantWomen : Prop
  counsellingOnRiskReductionOptions : Prop
  appropriateTreatmentAvailableWhenMedicallyIndicated : Prop
  publicCliniciansMayExerciseCaseSpecificMedicalJudgment : Prop
  counsellorTrainingProvidedWhereNecessary : Prop

def TACMotherToChildTransmissionProgramme.compliant
    (p : TACMotherToChildTransmissionProgramme) : Prop :=
  p.withinAvailableResources ∧
  p.comprehensiveAndCoordinated ∧
  p.progressivelyRealisesAccessToHealthServices ∧
  p.counsellingAndTestingForPregnantWomen ∧
  p.counsellingOnRiskReductionOptions ∧
  p.appropriateTreatmentAvailableWhenMedicallyIndicated ∧
  p.publicCliniciansMayExerciseCaseSpecificMedicalJudgment ∧
  p.counsellorTrainingProvidedWhereNecessary

theorem tac_mother_to_child_programme_must_allow_medically_indicated_treatment
    (p : TACMotherToChildTransmissionProgramme) (h : p.compliant) :
    p.appropriateTreatmentAvailableWhenMedicallyIndicated ∧
      p.publicCliniciansMayExerciseCaseSpecificMedicalJudgment := by
  rcases h with ⟨_, _, _, _, _, hTreatment, hClinicalJudgment, _⟩
  exact ⟨hTreatment, hClinicalJudgment⟩

theorem tac_programme_includes_counselling_testing_and_training
    (p : TACMotherToChildTransmissionProgramme) (h : p.compliant) :
    p.counsellingAndTestingForPregnantWomen ∧
      p.counsellorTrainingProvidedWhereNecessary := by
  rcases h with ⟨_, _, _, hCounsellingAndTesting, _, _, _, hTraining⟩
  exact ⟨hCounsellingAndTesting, hTraining⟩


/-- *Mazibuko* (paras 50, 56–67 and 71): the section 27 water-policy
assessment concerns reasonable measures, progressive realisation, available
resources and the circumstances in which the policy operates. -/
structure MazibukoWaterPolicyAssessment where
  withinAvailableResources : Prop
  progressivelyRealisesAccessToWater : Prop
  reasonableMeasuresAdopted : Prop
  policyEvaluatedInItsContext : Prop

def MazibukoWaterPolicyAssessment.reasonable
    (p : MazibukoWaterPolicyAssessment) : Prop :=
  p.withinAvailableResources ∧
  p.progressivelyRealisesAccessToWater ∧
  p.reasonableMeasuresAdopted ∧
  p.policyEvaluatedInItsContext

theorem mazibuko_water_policy_requires_progressive_realisation
    (p : MazibukoWaterPolicyAssessment) (h : p.reasonable) :
    p.progressivelyRealisesAccessToWater := by
  exact h.2.1

theorem mazibuko_water_policy_requires_available_resources
    (p : MazibukoWaterPolicyAssessment) (h : p.reasonable) :
    p.withinAvailableResources := by
  exact h.1

/-- The judgment's account of the judicial role is kept separate from the
substantive reasonableness of the State's policy. It records the case-specific
refusal to prescribe a universal quantity and the restraint against replacing
the policy with the Court's preferred design. -/
structure MazibukoJudicialReviewApproach where
  courtDoesNotSubstitutePreferredPolicy : Prop
  noUniversalFixedQuantityPrescribed : Prop

def MazibukoJudicialReviewApproach.consistentWithJudgment
    (r : MazibukoJudicialReviewApproach) : Prop :=
  r.courtDoesNotSubstitutePreferredPolicy ∧
  r.noUniversalFixedQuantityPrescribed

theorem mazibuko_reasonableness_review_does_not_substitute_preferred_policy
    (r : MazibukoJudicialReviewApproach) (h : r.consistentWithJudgment) :
    r.courtDoesNotSubstitutePreferredPolicy :=
  h.1

theorem mazibuko_judgment_does_not_set_universal_fixed_water_quantity
    (r : MazibukoJudicialReviewApproach) (h : r.consistentWithJudgment) :
    r.noUniversalFixedQuantityPrescribed :=
  h.2


/-- *Glenister* (majority, paras 189–196): the anti-corruption
mechanism must have adequate structural and operational independence and
protection from undue political interference. Secure tenure, resources and
investigative capacity are recorded as relevant institutional features, not
as a rigid checklist that displaces the contextual adequacy inquiry. -/
structure GlenisterAntiCorruptionInstitution where
  structurallyIndependent : Prop
  operationallyIndependent : Prop
  protectedFromUnduePoliticalInterference : Prop
  secureTenureSafeguards : Prop
  adequateResources : Prop
  effectiveInvestigativeCapacity : Prop

def GlenisterAntiCorruptionInstitution.adequate
    (i : GlenisterAntiCorruptionInstitution) : Prop :=
  i.structurallyIndependent ∧
  i.operationallyIndependent ∧
  i.protectedFromUnduePoliticalInterference

theorem glenister_anti_corruption_body_requires_structural_and_operational_independence
    (i : GlenisterAntiCorruptionInstitution) (h : i.adequate) :
    i.structurallyIndependent ∧ i.operationallyIndependent := by
  exact ⟨h.1, h.2.1⟩

theorem glenister_anti_corruption_body_requires_protection_from_undue_interference
    (i : GlenisterAntiCorruptionInstitution) (h : i.adequate) :
    i.protectedFromUnduePoliticalInterference :=
  h.2.2

/-- The State's section 7(2) assessment is distinct from the institutional
features of the anti-corruption body itself. -/
structure GlenisterStateDutyAssessment where
  institution : GlenisterAntiCorruptionInstitution
  reasonableAndEffectiveMeasures : Prop
  internationalLawConsidered : Prop

def GlenisterStateDutyAssessment.compliant
    (a : GlenisterStateDutyAssessment) : Prop :=
  a.institution.adequate ∧
  a.reasonableAndEffectiveMeasures ∧
  a.internationalLawConsidered

theorem glenister_state_duty_requires_reasonable_effective_measures
    (a : GlenisterStateDutyAssessment) (h : a.compliant) :
    a.reasonableAndEffectiveMeasures :=
  h.2.1

theorem glenister_state_duty_considers_international_law
    (a : GlenisterStateDutyAssessment) (h : a.compliant) :
    a.internationalLawConsidered :=
  h.2.2

/-- The majority leaves the State a range of reasonable institutional
designs; that choice is a constraint on prescriptive judicial design, not
an attribute of the institution. -/
structure GlenisterJudicialDesignDeference where
  stateRetainsChoiceAmongReasonableDesigns : Prop

theorem glenister_state_retains_reasonable_institutional_design_choice
    (d : GlenisterJudicialDesignDeference)
    (h : d.stateRetainsChoiceAmongReasonableDesigns) :
    d.stateRetainsChoiceAmongReasonableDesigns :=
  h


/-- Section 14's universal privacy entitlement and its four express
included protections. These are rights held by every person, not categorical
rules that every search, seizure or interference is necessarily unlawful;
limitations and lawful justification require separate legal analysis. -/
structure Section14UniversalPrivacyGuarantees (Person : Type) where
  rightToPrivacy : Person → Prop
  rightNotToHavePersonOrHomeSearched : Person → Prop
  rightNotToHavePropertySearched : Person → Prop
  rightNotToHavePossessionsSeized : Person → Prop
  rightToPrivacyOfCommunicationsNotInfringed : Person → Prop
  everyoneHasRightToPrivacy : ∀ person, rightToPrivacy person
  everyoneHasRightNotToHavePersonOrHomeSearched :
    ∀ person, rightNotToHavePersonOrHomeSearched person
  everyoneHasRightNotToHavePropertySearched :
    ∀ person, rightNotToHavePropertySearched person
  everyoneHasRightNotToHavePossessionsSeized :
    ∀ person, rightNotToHavePossessionsSeized person
  everyoneHasRightToPrivacyOfCommunicationsNotInfringed :
    ∀ person, rightToPrivacyOfCommunicationsNotInfringed person

theorem section14_everyone_has_right_to_privacy
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person)
    (person : Person) : r.rightToPrivacy person :=
  r.everyoneHasRightToPrivacy person

theorem section14_everyone_has_person_and_home_search_privacy
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person)
    (person : Person) : r.rightNotToHavePersonOrHomeSearched person :=
  r.everyoneHasRightNotToHavePersonOrHomeSearched person

theorem section14_everyone_has_property_search_privacy
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person)
    (person : Person) : r.rightNotToHavePropertySearched person :=
  r.everyoneHasRightNotToHavePropertySearched person

theorem section14_everyone_has_possessions_seizure_privacy
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person)
    (person : Person) : r.rightNotToHavePossessionsSeized person :=
  r.everyoneHasRightNotToHavePossessionsSeized person

theorem section14_everyone_has_communications_privacy
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person)
    (person : Person) : r.rightToPrivacyOfCommunicationsNotInfringed person :=
  r.everyoneHasRightToPrivacyOfCommunicationsNotInfringed person

/-- The compact four-interest catalogue is a per-person view of the
universal privacy model, not a separate set of unlinked premises. -/
def Section14UniversalPrivacyGuarantees.atPerson
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person)
    (person : Person) : SouthAfricaConstitution.Rights.PrivacyGuarantees :=
  { personOrHomeNotSearched := r.rightNotToHavePersonOrHomeSearched person
    propertyNotSearched := r.rightNotToHavePropertySearched person
    possessionsNotSeized := r.rightNotToHavePossessionsSeized person
    communicationsPrivacyNotInfringed :=
      r.rightToPrivacyOfCommunicationsNotInfringed person }

/-- Resolve each section 14 catalogue constructor to its corresponding
universal person-level entitlement. -/
def Section14UniversalPrivacyGuarantees.includedProtection
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person) :
    SouthAfricaConstitution.Rights.PrivacyProtection → Person → Prop
  | .personOrHomeNotSearched => r.rightNotToHavePersonOrHomeSearched
  | .propertyNotSearched => r.rightNotToHavePropertySearched
  | .possessionsNotSeized => r.rightNotToHavePossessionsSeized
  | .communicationsPrivacyNotInfringed =>
      r.rightToPrivacyOfCommunicationsNotInfringed

theorem section14_every_included_protection_is_universally_held
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person) :
    ∀ protection person, r.includedProtection protection person := by
  intro protection person
  cases protection with
  | personOrHomeNotSearched =>
      exact r.everyoneHasRightNotToHavePersonOrHomeSearched person
  | propertyNotSearched =>
      exact r.everyoneHasRightNotToHavePropertySearched person
  | possessionsNotSeized =>
      exact r.everyoneHasRightNotToHavePossessionsSeized person
  | communicationsPrivacyNotInfringed =>
      exact r.everyoneHasRightToPrivacyOfCommunicationsNotInfringed person

theorem section14_universal_model_instantiates_compact_privacy_record
    {Person : Type} (r : Section14UniversalPrivacyGuarantees Person)
    (person : Person) :
    (r.atPerson person).complete := by
  exact ⟨r.everyoneHasRightNotToHavePersonOrHomeSearched person,
    r.everyoneHasRightNotToHavePropertySearched person,
    r.everyoneHasRightNotToHavePossessionsSeized person,
    r.everyoneHasRightToPrivacyOfCommunicationsNotInfringed person⟩

/-- Section 14 privacy interferences are assessed under the Constitution's
general limitation clause. A prima facie interference is not itself a
conclusion of invalidity: it must be justified under the typed section 36
assessment. Conversely, section 36 justification is not a substitute for
establishing that a privacy interference occurred. -/
structure Section14PrivacyLimitationAssessment where
  primaFaciePrivacyInterference : Prop
  section36Assessment : SouthAfricaConstitution.Rights.LimitationAssessment

def Section14PrivacyLimitationAssessment.constitutionallyPermitted
    (a : Section14PrivacyLimitationAssessment) : Prop :=
  ¬ a.primaFaciePrivacyInterference ∨
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment

theorem section14_privacy_interference_requires_section36_justification
    (a : Section14PrivacyLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hInterference : a.primaFaciePrivacyInterference) :
    SouthAfricaConstitution.Rights.LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoInterference | hJustified
  · exact False.elim (hNoInterference hInterference)
  · exact hJustified

theorem section14_no_privacy_interference_needs_no_section36_justification
    (a : Section14PrivacyLimitationAssessment)
    (hNoInterference : ¬ a.primaFaciePrivacyInterference) :
    a.constitutionallyPermitted :=
  Or.inl hNoInterference


/-! ## Section 12: private duty-bearers and section 8(2) applicability

This model deliberately does not reuse the section 9 *Daniels* equality
analysis as a universal section 8(2) test. It records the two private-actor
classes named in section 8(2), the nature of the section 12 right and duty,
and the contextual applicability assessment as distinct inputs. -/

inductive Section12PrivateDutyNature where
  | nonInfliction
  | positiveProtectionOrOtherAffirmativeDuty
  deriving DecidableEq, Repr

/-- A section 12 private-actor assessment. Natural and juristic persons are
both candidates under section 8(2), but classification alone does not decide
whether a particular Bill of Rights provision binds that actor. The listed
review dimensions are an evidence record, not an exhaustive judicial test. -/
structure Section12PrivateHorizontalApplication where
  dutyBearer : SouthAfricaConstitution.Rights.HorizontalEqualityDutyBearer
  dutyNature : Section12PrivateDutyNature
  natureOfSection12RightAssessed : Prop
  natureOfDutyAssessed : Prop
  practicalPositionAndCapacityOfActorAssessed : Prop
  applicableExtentEstablished : Prop

def Section12PrivateHorizontalApplication.contextualRecordComplete
    (a : Section12PrivateHorizontalApplication) : Prop :=
  a.natureOfSection12RightAssessed ∧
  a.natureOfDutyAssessed ∧
  a.practicalPositionAndCapacityOfActorAssessed

def Section12PrivateHorizontalApplication.bindsWithinExtent
    (a : Section12PrivateHorizontalApplication) : Prop :=
  a.contextualRecordComplete ∧ a.applicableExtentEstablished

/-- A natural-person classification is not, by itself, a finding that
section 12 binds that person under section 8(2). -/
theorem section12_natural_person_status_alone_does_not_establish_section8_two :
    ∃ a : Section12PrivateHorizontalApplication,
      a.dutyBearer = .naturalPerson ∧
      ¬ a.bindsWithinExtent := by
  refine ⟨{
    dutyBearer := .naturalPerson
    dutyNature := .nonInfliction
    natureOfSection12RightAssessed := False
    natureOfDutyAssessed := False
    practicalPositionAndCapacityOfActorAssessed := False
    applicableExtentEstablished := False
  }, rfl, ?_⟩
  simp [Section12PrivateHorizontalApplication.bindsWithinExtent,
    Section12PrivateHorizontalApplication.contextualRecordComplete]

/-- A juristic-person classification is not, by itself, a finding that
section 12 binds that person under section 8(2). -/
theorem section12_juristic_person_status_alone_does_not_establish_section8_two :
    ∃ a : Section12PrivateHorizontalApplication,
      a.dutyBearer = .juristicPerson ∧
      ¬ a.bindsWithinExtent := by
  refine ⟨{
    dutyBearer := .juristicPerson
    dutyNature := .nonInfliction
    natureOfSection12RightAssessed := False
    natureOfDutyAssessed := False
    practicalPositionAndCapacityOfActorAssessed := False
    applicableExtentEstablished := False
  }, rfl, ?_⟩
  simp [Section12PrivateHorizontalApplication.bindsWithinExtent,
    Section12PrivateHorizontalApplication.contextualRecordComplete]

/-- The model does not exclude an affirmative private duty merely because
it is positive: a contextual assessment may establish applicability, but
the result remains a separate input and must not be inferred from duty type. -/
theorem section12_positive_private_duty_is_not_categorically_excluded :
    ∃ a : Section12PrivateHorizontalApplication,
      a.dutyNature = .positiveProtectionOrOtherAffirmativeDuty ∧
      a.contextualRecordComplete ∧ a.bindsWithinExtent := by
  refine ⟨{
    dutyBearer := .naturalPerson
    dutyNature := .positiveProtectionOrOtherAffirmativeDuty
    natureOfSection12RightAssessed := True
    natureOfDutyAssessed := True
    practicalPositionAndCapacityOfActorAssessed := True
    applicableExtentEstablished := True
  }, rfl, ?_, ?_⟩
  · exact ⟨trivial, trivial, trivial⟩
  · exact ⟨⟨trivial, trivial, trivial⟩, trivial⟩

/-- Negative and affirmative private-duty assessments remain distinct
possible records; neither duty character alone supplies the section 8(2)
applicability conclusion. -/
theorem section12_private_duty_nature_is_not_an_applicability_shortcut :
    (∃ a : Section12PrivateHorizontalApplication,
      a.dutyNature = .nonInfliction ∧ ¬ a.bindsWithinExtent) ∧
    (∃ a : Section12PrivateHorizontalApplication,
      a.dutyNature = .positiveProtectionOrOtherAffirmativeDuty ∧
      ¬ a.bindsWithinExtent) := by
  constructor
  · refine ⟨{
      dutyBearer := .juristicPerson
      dutyNature := .nonInfliction
      natureOfSection12RightAssessed := False
      natureOfDutyAssessed := False
      practicalPositionAndCapacityOfActorAssessed := False
      applicableExtentEstablished := False
    }, rfl, ?_⟩
    simp [Section12PrivateHorizontalApplication.bindsWithinExtent,
      Section12PrivateHorizontalApplication.contextualRecordComplete]
  · refine ⟨{
      dutyBearer := .juristicPerson
      dutyNature := .positiveProtectionOrOtherAffirmativeDuty
      natureOfSection12RightAssessed := False
      natureOfDutyAssessed := False
      practicalPositionAndCapacityOfActorAssessed := False
      applicableExtentEstablished := False
    }, rfl, ?_⟩
    simp [Section12PrivateHorizontalApplication.bindsWithinExtent,
      Section12PrivateHorizontalApplication.contextualRecordComplete]


/-- Section 29(4): subsection (3) does not preclude State subsidies for
independent educational institutions. Non-preclusion is modelled separately
from a positive duty to subsidise; the clause itself supplies no such duty. -/
structure Section29FourSubsidyNonPreclusion (Institution : Type) where
  subsectionThreeDoesNotPrecludeStateSubsidy : Institution → Prop
  stateHasPositiveDutyToSubsidise : Institution → Prop

/-- Non-preclusion alone does not entail a positive subsidy duty. This
countermodel keeps the permission true while the duty predicate is false. -/
theorem section29_four_non_preclusion_does_not_entail_subsidy_duty :
    ∃ rule : Section29FourSubsidyNonPreclusion Unit,
      rule.subsectionThreeDoesNotPrecludeStateSubsidy () ∧
      ¬ rule.stateHasPositiveDutyToSubsidise () := by
  refine ⟨{
    subsectionThreeDoesNotPrecludeStateSubsidy := fun _ => True
    stateHasPositiveDutyToSubsidise := fun _ => False
  }, trivial, ?_⟩
  simp
