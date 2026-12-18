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

structure MunicipalityStatus where
  establishedForWholeRepublic : Prop
  authorityVestedInMunicipalCouncil : Prop
  governsLocalAffairsOnOwnInitiative : Prop
  subjectToConstitutionAndNationalProvincialLaw : Prop
  higherSphereDoesNotCompromiseMunicipalPowers : Prop

def MunicipalityStatus.compliant (m : MunicipalityStatus) : Prop :=
  m.establishedForWholeRepublic ∧ m.authorityVestedInMunicipalCouncil ∧
  m.governsLocalAffairsOnOwnInitiative ∧
  m.subjectToConstitutionAndNationalProvincialLaw ∧
  m.higherSphereDoesNotCompromiseMunicipalPowers

/-- Section 152(1): the five objects of local government. -/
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

structure MunicipalDevelopmentDuty where
  prioritisesBasicCommunityNeedsInAdministrationBudgetingAndPlanning : Prop
  promotesSocialAndEconomicDevelopment : Prop
  participatesInNationalAndProvincialDevelopmentProgrammes : Prop
  actsWithinFinancialAndAdministrativeCapacity : Prop

def MunicipalDevelopmentDuty.compliant
    (d : MunicipalDevelopmentDuty) : Prop :=
  d.prioritisesBasicCommunityNeedsInAdministrationBudgetingAndPlanning ∧
  d.promotesSocialAndEconomicDevelopment ∧
  d.participatesInNationalAndProvincialDevelopmentProgrammes ∧
  d.actsWithinFinancialAndAdministrativeCapacity

/-- Section 155(1): the constitutional authority arrangement for each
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

/-- Section 154: support/capacity-building and prior public comment on draft
legislation affecting local government. -/
structure IntergovernmentalMunicipalSupport where
  nationalAndProvincialCapacitySupport : Prop
  draftLegislationPublishedBeforeIntroduction : Prop
  organisedLocalGovernmentCanMakeRepresentations : Prop
  municipalitiesAndInterestedPersonsCanMakeRepresentations : Prop

def IntergovernmentalMunicipalSupport.compliant
    (s : IntergovernmentalMunicipalSupport) : Prop :=
  s.nationalAndProvincialCapacitySupport ∧
  s.draftLegislationPublishedBeforeIntroduction ∧
  s.organisedLocalGovernmentCanMakeRepresentations ∧
  s.municipalitiesAndInterestedPersonsCanMakeRepresentations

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
  bylawTreatedAsValidWhileHigherLawInoperative : Prop

def MunicipalBylawConflict.validityRule
    (c : MunicipalBylawConflict) : Prop :=
  (c.conflictsWithHigherSphereLegislation ∧
    ¬ c.higherSphereLegislationInoperativeUnderSection149 →
      ¬ c.bylawTreatedAsValidWhileHigherLawInoperative) ∧
  (c.higherSphereLegislationInoperativeUnderSection149 →
    c.bylawTreatedAsValidWhileHigherLawInoperative)

/-- Section 156(4): assignment of Part A functional-area administration
requires local necessity, effectiveness, capacity and agreement. -/
structure MunicipalFunctionAssignment where
  relatesNecessarilyToLocalGovernment : Prop
  mostEffectivelyAdministeredLocally : Prop
  municipalityHasAdministrativeCapacity : Prop
  agreementAndConditionsProvided : Prop

def MunicipalFunctionAssignment.valid
    (a : MunicipalFunctionAssignment) : Prop :=
  a.relatesNecessarilyToLocalGovernment ∧
  a.mostEffectivelyAdministeredLocally ∧
  a.municipalityHasAdministrativeCapacity ∧
  a.agreementAndConditionsProvided

/-- Section 157: Municipal Councils may comprise elected members and, where
national legislation permits, members appointed by other Municipal Councils. -/
structure MunicipalCouncilComposition where
  electedMembers : Nat
  appointedMembers : Nat
  appointmentAuthorisedByNationalLegislation : Prop
  fairRepresentationOfAppointingCouncilPartiesAndInterests : Prop

def MunicipalCouncilComposition.valid
    (c : MunicipalCouncilComposition) : Prop :=
  c.electedMembers + c.appointedMembers > 0 ∧
  (c.appointedMembers > 0 →
    c.appointmentAuthorisedByNationalLegislation ∧
    c.fairRepresentationOfAppointingCouncilPartiesAndInterests)

/-- Section 159: a Municipal Council's term may not exceed five years;
elections follow dissolution or expiry within 90 days. -/
structure MunicipalCouncilTerm where
  termYears : Nat
  electionWithinDaysAfterDissolutionOrExpiry : Nat

def MunicipalCouncilTerm.valid (t : MunicipalCouncilTerm) : Prop :=
  t.termYears ≤ 5 ∧ t.electionWithinDaysAfterDissolutionOrExpiry ≤ 90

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

structure MunicipalCouncilVote where
  membersPresent : Nat
  totalMembers : Nat
  votesFor : Nat
  votesAgainst : Nat
  concernsNonDelegableFunction : Prop
  allMembersGivenReasonableBylawNotice : Prop
  proposedBylawPublishedForPublicComment : Prop

def MunicipalCouncilVote.quorumSatisfied (v : MunicipalCouncilVote) : Prop :=
  v.membersPresent * 2 > v.totalMembers

def MunicipalCouncilVote.passed (v : MunicipalCouncilVote) : Prop :=
  (v.concernsNonDelegableFunction →
    v.votesFor * 2 > v.totalMembers) ∧
  (¬ v.concernsNonDelegableFunction →
    v.votesFor > v.votesAgainst)

def MunicipalCouncilVote.bylawProcedureSatisfied
    (v : MunicipalCouncilVote) : Prop :=
  v.allMembersGivenReasonableBylawNotice ∧
  v.proposedBylawPublishedForPublicComment

structure MunicipalCouncilOpenProceedings where
  businessConductedOpenly : Prop
  sittingClosed : Prop
  anyClosureReasonableInLightOfNatureOfBusiness : Prop
  partiesAndInterestsFairlyRepresented : Prop
  participationConsistentWithDemocracy : Prop

def MunicipalCouncilOpenProceedings.compliant
    (p : MunicipalCouncilOpenProceedings) : Prop :=
  p.businessConductedOpenly ∧
  (p.sittingClosed → p.anyClosureReasonableInLightOfNatureOfBusiness) ∧
  p.partiesAndInterestsFairlyRepresented ∧
  p.participationConsistentWithDemocracy

/-- Section 162: a by-law is enforceable only after publication in the
relevant provincial official gazette and must be publicly accessible. -/
structure MunicipalBylawPublication where
  publishedInRelevantProvincialGazette : Prop
  publiclyAccessible : Prop

def MunicipalBylawPublication.enforceable
    (p : MunicipalBylawPublication) : Prop :=
  p.publishedInRelevantProvincialGazette ∧ p.publiclyAccessible

/-! ## Section 139: provincial intervention in municipalities -/

structure ProvincialMunicipalIntervention where
  municipalityFailsOrIsUnableToFulfilExecutiveObligation : Prop
  appropriateStepsTakenToEnsureFulfilment : Prop
  directiveIssuedToMunicipality : Prop
  directiveDescribesFailureAndRequiredSteps : Prop
  provincialExecutiveAssumesResponsibility : Prop
  municipalityFailedToComplyWithDirective : Prop
  budgetOrRevenueMeasuresFailure : Prop
  appropriateStepsToEnsureBudgetAdoption : Prop
  seriousFinancialCrisis : Prop
  financialRecoveryPlanImposed : Prop
  administratorAppointed : Prop
  municipalCouncilDissolved : Prop
  electionWithinDaysAfterDissolution : Nat

def ProvincialMunicipalIntervention.valid
    (i : ProvincialMunicipalIntervention) : Prop :=
  (i.municipalityFailsOrIsUnableToFulfilExecutiveObligation →
    i.appropriateStepsTakenToEnsureFulfilment) ∧
  (i.directiveIssuedToMunicipality →
    i.directiveDescribesFailureAndRequiredSteps) ∧
  (i.provincialExecutiveAssumesResponsibility →
    i.directiveIssuedToMunicipality ∧
    i.municipalityFailedToComplyWithDirective) ∧
  (i.budgetOrRevenueMeasuresFailure →
    i.appropriateStepsToEnsureBudgetAdoption) ∧
  (i.seriousFinancialCrisis →
    i.financialRecoveryPlanImposed ∧ i.administratorAppointed) ∧
  (i.municipalCouncilDissolved →
    i.administratorAppointed ∧ i.electionWithinDaysAfterDissolution ≤ 90)


end SouthAfricaConstitution.LocalGovernment
