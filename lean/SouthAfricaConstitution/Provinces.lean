import Lean

/-!
# Chapter 6: Provinces

The provincial model records the nine provinces, provincial legislative and
executive institutions, the Premier and Executive Council, provincial
constitutions, and the central national/provincial legislative-conflict rules.
-/

namespace SouthAfricaConstitution.Provinces

inductive Province where
  | easternCape
  | freeState
  | gauteng
  | kwaZuluNatal
  | limpopo
  | mpumalanga
  | northernCape
  | northWest
  | westernCape
  deriving DecidableEq, Repr

def provinces : List Province :=
  [ .easternCape, .freeState, .gauteng, .kwaZuluNatal, .limpopo
  , .mpumalanga, .northernCape, .northWest, .westernCape ]

theorem republic_has_nine_provinces : provinces.length = 9 := by rfl

/-- Section 104: provincial legislative competence is limited to the
enumerated functional areas, express national assignments and matters for
which the Constitution envisages provincial legislation. -/
inductive ProvincialLegislativeBasis where
  | schedule4ConcurrentMatter
  | schedule5ExclusiveProvincialMatter
  | expresslyAssignedByNationalLegislation
  | constitutionRequiresProvincialLegislation
  deriving DecidableEq, Repr

structure ProvincialLegislativeAuthority where
  basis : ProvincialLegislativeBasis
  actsWithinConstitutionalLimits : Prop
  mayAssignPowerToMunicipalCouncil : Prop

/-- Section 105: a provincial legislature has 30–80 members, elected through
a nationally prescribed, proportional system based on the province's segment
of the common voters roll, with minimum voting age 18. -/
structure ProvincialLegislatureElection where
  numberOfMembers : Nat
  electoralSystemPrescribedByNationalLegislation : Prop
  basedOnProvincialSegmentOfCommonVotersRoll : Prop
  minimumVotingAge : Nat
  generallyProportionalRepresentation : Prop
  statutoryMembershipFormulaProvided : Prop

def ProvincialLegislatureElection.valid
    (e : ProvincialLegislatureElection) : Prop :=
  30 ≤ e.numberOfMembers ∧ e.numberOfMembers ≤ 80 ∧
  e.electoralSystemPrescribedByNationalLegislation ∧
  e.basedOnProvincialSegmentOfCommonVotersRoll ∧
  e.minimumVotingAge = 18 ∧
  e.generallyProportionalRepresentation ∧
  e.statutoryMembershipFormulaProvided

def provincialLegislatureTermYears : Nat := 5

theorem provincial_legislature_term_is_five_years :
    provincialLegislatureTermYears = 5 := by rfl

/-- Section 128: the provincial legislature elects the Premier from among its
members; a vacancy election is held within 30 days. -/
structure PremierElection where
  electedByProvincialLegislature : Prop
  electedFromAmongItsMembers : Prop
  firstSittingOrVacancy : Prop
  vacancyElectionWithinDays : Nat
  judgePresides : Prop

def PremierElection.valid (e : PremierElection) : Prop :=
  e.electedByProvincialLegislature ∧ e.electedFromAmongItsMembers ∧
  e.firstSittingOrVacancy ∧ e.vacancyElectionWithinDays ≤ 30 ∧
  e.judgePresides

structure PremierAssumptionOfOffice where
  daysAfterElection : Nat
  swearsOrAffirmsFaithfulnessAndObedience : Prop

def PremierAssumptionOfOffice.valid (a : PremierAssumptionOfOffice) : Prop :=
  a.daysAfterElection ≤ 5 ∧ a.swearsOrAffirmsFaithfulnessAndObedience

structure PremierTermAndRemoval where
  termsCounted : Nat
  electedToFillVacancy : Prop
  partialVacancyPeriodExcluded : Prop
  removalProposed : Prop
  votesForRemoval : Nat
  totalLegislatureMembers : Nat
  removalGroundIsConstitutional : Prop

def PremierTermAndRemoval.valid (p : PremierTermAndRemoval) : Prop :=
  p.termsCounted ≤ 2 ∧
  (p.electedToFillVacancy → p.partialVacancyPeriodExcluded) ∧
  (p.removalProposed →
    p.votesForRemoval * 3 ≥ p.totalLegislatureMembers * 2 ∧
    p.removalGroundIsConstitutional)

/-- Section 132: the Premier heads an Executive Council of five to ten
members appointed from the provincial legislature. -/
structure ProvincialExecutiveCouncil where
  membersExcludingPremier : Nat
  allMembersFromProvincialLegislature : Prop
  appointedByPremier : Prop
  powersAndFunctionsAssigned : Prop

def ProvincialExecutiveCouncil.valid
    (c : ProvincialExecutiveCouncil) : Prop :=
  5 ≤ c.membersExcludingPremier ∧ c.membersExcludingPremier ≤ 10 ∧
  c.allMembersFromProvincialLegislature ∧ c.appointedByPremier ∧
  c.powersAndFunctionsAssigned

/-- Section 125(2): executive functions exercised by the Premier with the
Executive Council. -/
inductive ProvincialExecutiveFunction where
  | implementProvincialLegislation
  | implementNationalLegislationInSchedule4Or5
  | administerNationalLegislationAssignedByAct
  | developAndImplementProvincialPolicy
  | coordinateProvincialAdministration
  | prepareAndInitiateProvincialLegislation
  | otherConstitutionalOrStatutoryFunction
  deriving DecidableEq, Repr

def provincialExecutiveFunctions : List ProvincialExecutiveFunction :=
  [ .implementProvincialLegislation
  , .implementNationalLegislationInSchedule4Or5
  , .administerNationalLegislationAssignedByAct
  , .developAndImplementProvincialPolicy
  , .coordinateProvincialAdministration
  , .prepareAndInitiateProvincialLegislation
  , .otherConstitutionalOrStatutoryFunction ]

structure ProvincialExecutiveCapacity where
  administrativeCapacityForFunction : Prop
  nationalGovernmentAssistsCapacityDevelopment : Prop
  capacityDisputeExists : Prop
  disputesReferredToNCOPWithinDays : Nat

def ProvincialExecutiveCapacity.valid
    (c : ProvincialExecutiveCapacity) : Prop :=
  c.administrativeCapacityForFunction ∧
  c.nationalGovernmentAssistsCapacityDevelopment ∧
  (c.capacityDisputeExists → c.disputesReferredToNCOPWithinDays ≤ 30)

structure ProvincialExecutiveAccountability where
  collectivelyAccountableToLegislature : Prop
  individuallyAccountableToLegislature : Prop
  actsInAccordanceWithConstitution : Prop
  fullAndRegularReports : Prop

def ProvincialExecutiveAccountability.compliant
    (a : ProvincialExecutiveAccountability) : Prop :=
  a.collectivelyAccountableToLegislature ∧
  a.individuallyAccountableToLegislature ∧
  a.actsInAccordanceWithConstitution ∧ a.fullAndRegularReports

/-- Section 142–145: provincial constitutions require a two-thirds vote,
Constitutional Court certification, assent and publication. -/
structure ProvincialConstitutionAdoption where
  votesFor : Nat
  totalLegislatureMembers : Nat
  consistentWithNationalConstitution : Prop
  respectsSection1ValuesAndChapter3 : Prop
  withinProvincialCompetence : Prop
  certifiedByConstitutionalCourt : Prop
  assentedAndSignedByPremier : Prop
  publishedInGovernmentGazette : Prop

def ProvincialConstitutionAdoption.valid
    (c : ProvincialConstitutionAdoption) : Prop :=
  c.votesFor * 3 ≥ c.totalLegislatureMembers * 2 ∧
  c.consistentWithNationalConstitution ∧
  c.respectsSection1ValuesAndChapter3 ∧
  c.withinProvincialCompetence ∧
  c.certifiedByConstitutionalCourt ∧
  c.assentedAndSignedByPremier ∧ c.publishedInGovernmentGazette

/-- Section 146(2)–(3): national legislation prevails over Schedule 4
provincial legislation only on the listed national-interest/coordination
grounds. -/
inductive NationalLegislationPrecedenceGround where
  | provincialIndividualRegulationIneffective
  | nationalUniformityAndNormsFrameworksOrPoliciesRequired
  | nationalSecurity
  | economicUnity
  | commonMarketMobility
  | crossBoundaryEconomicActivity
  | equalOpportunityOrAccessToGovernmentServices
  | environmentalProtection
  | unreasonableProvincialPrejudiceToOtherProvinceOrCountry
  | impedesNationalEconomicPolicy
  deriving DecidableEq, Repr

structure LegislativeConflict where
  nationalLegislationAppliesUniformly : Prop
  ground : NationalLegislationPrecedenceGround
  groundApplies : Prop
  ncopDecisionReached : Prop
  ncopApprovalObtained : Prop
  daysSinceFirstNCOPSitting : Nat
  ncopReasonsIfRejectedForwardedWithinDays : Nat

def LegislativeConflict.ncopApprovalCondition
    (c : LegislativeConflict) : Prop :=
  c.ncopApprovalObtained ∨
  (¬ c.ncopDecisionReached ∧ c.daysSinceFirstNCOPSitting ≥ 30)

def LegislativeConflict.nationalLawPrevails
    (c : LegislativeConflict) : Prop :=
  c.nationalLegislationAppliesUniformly ∧ c.groundApplies ∧
  c.ncopApprovalCondition

def LegislativeConflict.rejectionReasonsTimely
    (c : LegislativeConflict) : Prop :=
  ¬ c.ncopApprovalObtained →
    c.ncopReasonsIfRejectedForwardedWithinDays ≤ 30

def LegislativeConflict.provincialLawPrevailsIfNoGround
    (groundApplies : Prop) : Prop := ¬ groundApplies

/-- Sections 148–150: residual conflict priority, temporary inoperability
rather than invalidity, and the preference for conflict-avoiding readings. -/
structure ConflictResolutionPrinciples where
  unresolvedConflictNationalLawPrevails : Prop
  nonPrevailingLawNotInvalidated : Prop
  nonPrevailingLawInoperativeOnlyWhileConflictRemains : Prop
  courtPrefersReasonableConflictAvoidingInterpretation : Prop

def ConflictResolutionPrinciples.compliant
    (p : ConflictResolutionPrinciples) : Prop :=
  p.unresolvedConflictNationalLawPrevails ∧
  p.nonPrevailingLawNotInvalidated ∧
  p.nonPrevailingLawInoperativeOnlyWhileConflictRemains ∧
  p.courtPrefersReasonableConflictAvoidingInterpretation

end SouthAfricaConstitution.Provinces
