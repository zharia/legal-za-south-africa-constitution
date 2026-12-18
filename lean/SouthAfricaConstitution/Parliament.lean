import Lean

/-!
# Chapter 4: Parliament

The model separates the two Houses, their constitutional roles, the basic
membership constraints, legislative competence and the four principal Bill
routes. Clause-specific voting and participation rules are recorded without
reducing all legislative procedures to one generic passage rule.
-/

namespace SouthAfricaConstitution.Parliament

inductive House where
  | nationalAssembly
  | nationalCouncilOfProvinces
  deriving DecidableEq, Repr

def houses : List House := [ .nationalAssembly, .nationalCouncilOfProvinces ]

theorem parliament_has_two_houses : houses.length = 2 := by rfl

/-- Section 42(3)–(4): the Houses have distinct representational functions. -/
structure NationalAssemblyMandate where
  representsPeople : Prop
  choosesPresident : Prop
  providesNationalPublicForum : Prop
  passesLegislation : Prop
  scrutinisesAndOverseesExecutive : Prop

structure NCOPMandate where
  representsProvinces : Prop
  provincialInterestsTakenIntoAccountNationally : Prop
  participatesInNationalLegislativeProcess : Prop
  providesForumOnProvincialIssues : Prop

/-- Section 43: legislative authority is distributed across three spheres. -/
inductive LegislativeSphere where
  | national
  | provincial
  | local
  deriving DecidableEq, Repr

inductive LegislativeInstitution where
  | parliament
  | provincialLegislatures
  | municipalCouncils
  deriving DecidableEq, Repr

def legislativeAuthorityAllocation :
    List (LegislativeSphere × LegislativeInstitution) :=
  [ (.national, .parliament)
  , (.provincial, .provincialLegislatures)
  , (.local, .municipalCouncils) ]

theorem legislative_authority_has_three_spheres :
    legislativeAuthorityAllocation.length = 3 := by rfl

/-- Section 46(1): National Assembly membership bounds and electoral-system
requirements. -/
structure NationalAssemblyElection where
  numberOfMembers : Nat
  electoralSystemPrescribedByNationalLegislation : Prop
  basedOnNationalCommonVotersRoll : Prop
  minimumVotingAge : Nat
  generallyProportionalRepresentation : Prop
  statutoryMembershipFormulaProvided : Prop

def NationalAssemblyElection.valid (e : NationalAssemblyElection) : Prop :=
  350 ≤ e.numberOfMembers ∧ e.numberOfMembers ≤ 400 ∧
  e.electoralSystemPrescribedByNationalLegislation ∧
  e.basedOnNationalCommonVotersRoll ∧
  e.minimumVotingAge = 18 ∧
  e.generallyProportionalRepresentation ∧
  e.statutoryMembershipFormulaProvided

/-- Section 60: each province sends ten NCOP delegates, four special and six
permanent. -/
structure ProvincialDelegation where
  totalDelegates : Nat
  specialDelegates : Nat
  permanentDelegates : Nat
  premierOrDesignatedRepresentativeHeadsDelegation : Prop

def ProvincialDelegation.valid (d : ProvincialDelegation) : Prop :=
  d.totalDelegates = 10 ∧ d.specialDelegates = 4 ∧
  d.permanentDelegates = 6 ∧
  d.totalDelegates = d.specialDelegates + d.permanentDelegates ∧
  d.premierOrDesignatedRepresentativeHeadsDelegation

/-- The Constitution distinguishes four principal legislative routes. -/
inductive BillProcedure where
  | constitutionalAmendment
  | ordinaryBillNotAffectingProvinces
  | ordinaryBillAffectingProvinces
  | moneyBill
  deriving DecidableEq, Repr

def principalBillProcedures : List BillProcedure :=
  [ .constitutionalAmendment, .ordinaryBillNotAffectingProvinces
  , .ordinaryBillAffectingProvinces, .moneyBill ]

theorem parliament_has_four_principal_bill_routes :
    principalBillProcedures.length = 4 := by rfl

/-- Section 44: national legislative competence is constitutionally bounded;
the National Assembly and NCOP have different roles in the law-making route. -/
structure NationalLegislativeCompetence where
  parliamentBoundByConstitution : Prop
  assemblyMayAmendConstitution : Prop
  assemblyMayLegislateWithinConstitutionalCompetence : Prop
  councilParticipatesInConstitutionalAmendments : Prop
  councilParticipatesInProvincialFunctionalAreaLegislation : Prop
  councilConsidersOtherAssemblyLegislation : Prop
  schedule5InterventionProposed : Prop
  schedule5InterventionGroundsSatisfied : Prop
  schedule5InterventionNecessary : Prop
  schedule5InterventionUsesSection76Procedure : Prop

def NationalLegislativeCompetence.withinConstitution
    (c : NationalLegislativeCompetence) : Prop :=
  c.parliamentBoundByConstitution ∧
  c.assemblyMayAmendConstitution ∧
  c.assemblyMayLegislateWithinConstitutionalCompetence ∧
  c.councilParticipatesInConstitutionalAmendments ∧
  c.councilParticipatesInProvincialFunctionalAreaLegislation ∧
  c.councilConsidersOtherAssemblyLegislation ∧
  (c.schedule5InterventionProposed →
    c.schedule5InterventionGroundsSatisfied ∧
    c.schedule5InterventionNecessary ∧
    c.schedule5InterventionUsesSection76Procedure)

/-- Section 44(2) allows national intervention in Schedule 5 matters only
when at least one enumerated national-interest ground is established. -/
inductive Schedule5InterventionGround where
  | nationalSecurity
  | economicUnity
  | essentialNationalStandards
  | minimumServiceStandards
  | preventUnreasonableProvincialPrejudice
  deriving DecidableEq, Repr

/-- Section 53(1): default National Assembly quorum and voting rule. -/
structure AssemblyVote where
  billOrBillAmendment : Bool
  membersPresent : Nat
  totalMembers : Nat
  votesFor : Nat
  votesAgainst : Nat

def AssemblyVote.quorumSatisfied (v : AssemblyVote) : Prop :=
  if v.billOrBillAmendment then
    v.membersPresent * 2 > v.totalMembers
  else
    v.membersPresent * 3 ≥ v.totalMembers

def AssemblyVote.passedByMajorityOfVotesCast (v : AssemblyVote) : Prop :=
  v.votesFor > v.votesAgainst

/-- Section 59: the National Assembly must facilitate public involvement and
conduct business openly, subject to the constitutional qualification for
reasonable access controls and justified exclusion. -/
structure AssemblyPublicParticipation where
  publicInvolvementFacilitated : Prop
  businessConductedOpenly : Prop
  sittingsPublic : Prop
  committeeSittingsPublic : Prop
  accessControlsReasonable : Prop
  publicExcludedFromCommittee : Prop
  exclusionOfPublicFromCommitteeReasonableAndJustifiable : Prop

def AssemblyPublicParticipation.compliant
    (p : AssemblyPublicParticipation) : Prop :=
  p.publicInvolvementFacilitated ∧ p.businessConductedOpenly ∧
  p.sittingsPublic ∧ p.committeeSittingsPublic ∧ p.accessControlsReasonable ∧
  (p.publicExcludedFromCommittee →
    p.exclusionOfPublicFromCommitteeReasonableAndJustifiable)

/-- Section 65(1): the ordinary NCOP voting rule gives each province
one vote, and a question is agreed only with at least five provinces in favour. -/
structure NCOPProvincialVote where
  oneVotePerProvince : Prop
  provincesVotingFor : Nat
  totalProvinces : Nat

def NCOPProvincialVote.passed (v : NCOPProvincialVote) : Prop :=
  v.oneVotePerProvince ∧ v.provincesVotingFor ≥ 5 ∧
  v.provincesVotingFor ≤ v.totalProvinces

/-- Section 75(2) displaces section 65 for ordinary Bills not affecting
provinces: each delegate has one vote, one third must be present, and a
majority of votes cast decides, with a casting vote on a tie. -/
structure Section75CouncilVote where
  oneVotePerDelegate : Prop
  delegatesPresent : Nat
  totalDelegates : Nat
  votesFor : Nat
  votesAgainst : Nat
  tieResolvedInFavour : Prop
  tieResolvedByPresidingDelegate : Prop

def Section75CouncilVote.quorumSatisfied (v : Section75CouncilVote) : Prop :=
  v.oneVotePerDelegate ∧ v.delegatesPresent * 3 ≥ v.totalDelegates

def Section75CouncilVote.passed (v : Section75CouncilVote) : Prop :=
  v.votesFor > v.votesAgainst ∨
  (v.votesFor = v.votesAgainst ∧ v.tieResolvedInFavour ∧
    v.tieResolvedByPresidingDelegate)


/-! ## Section 74: constitutional amendment entrenchment -/

inductive AmendmentCategory where
  | section1OrSection74Subsection1
  | billOfRightsChapter2
  | otherConstitutionalProvision
  deriving DecidableEq, Repr

structure ConstitutionalAmendmentVote where
  category : AmendmentCategory
  assemblyVotesFor : Nat
  assemblyTotalMembers : Nat
  provincesVotingFor : Nat
  councilRequiredForThisAmendment : Prop
  affectedProvinceApprovalRequired : Prop
  affectedProvinceApprovalObtained : Prop

def ConstitutionalAmendmentVote.assemblyThresholdMet
    (v : ConstitutionalAmendmentVote) : Prop :=
  match v.category with
  | .section1OrSection74Subsection1 =>
      v.assemblyVotesFor * 100 ≥ v.assemblyTotalMembers * 75
  | .billOfRightsChapter2 | .otherConstitutionalProvision =>
      v.assemblyVotesFor * 3 ≥ v.assemblyTotalMembers * 2

def ConstitutionalAmendmentVote.provinceThresholdMet
    (v : ConstitutionalAmendmentVote) : Prop :=
  v.provincesVotingFor ≥ 6

def ConstitutionalAmendmentVote.provinceApprovalRequired
    (v : ConstitutionalAmendmentVote) : Prop :=
  match v.category with
  | .section1OrSection74Subsection1 | .billOfRightsChapter2 => True
  | .otherConstitutionalProvision => v.councilRequiredForThisAmendment

def ConstitutionalAmendmentVote.valid (v : ConstitutionalAmendmentVote) : Prop :=
  v.assemblyThresholdMet ∧
  (v.provinceApprovalRequired → v.provinceThresholdMet) ∧
  (v.affectedProvinceApprovalRequired → v.affectedProvinceApprovalObtained)

/-- Section 74(3)(b): NCOP approval is required for specified amendments
affecting the Council or provincial boundaries, powers, functions,
institutions or provincial matters. -/
structure AmendmentPublicProcess where
  particularsPublishedAtLeast30DaysBeforeIntroduction : Prop
  submittedToProvincialLegislaturesForViews : Prop
  councilPublicDebateWhereCouncilApprovalNotRequired : Prop
  notPutToAssemblyVoteWithin30DaysOfIntroductionOrTabling : Prop
  publicAndProvincialCommentsSubmittedForTabling : Prop

/-- Section 75(2) ordinary Bill route and section 76(1) provincial Bill route
remain distinct in the principal procedure type above. -/
inductive MoneyBillSubject where
  | appropriation
  | imposeNationalTaxLevyDutyOrSurcharge
  | abolishReduceOrExemptNationalTaxLevyDutyOrSurcharge
  | directChargeAgainstNationalRevenueFund
  deriving DecidableEq, Repr

def section77MoneyBillSubjects : List MoneyBillSubject :=
  [ .appropriation, .imposeNationalTaxLevyDutyOrSurcharge
  , .abolishReduceOrExemptNationalTaxLevyDutyOrSurcharge
  , .directChargeAgainstNationalRevenueFund ]

structure MoneyBillClassification where
  subject : MoneyBillSubject
  onlyPermittedIncidentalOrTaxAndDirectChargeMatters : Prop
  directChargeIsNotSection214Exception : Prop

def MoneyBillClassification.valid (b : MoneyBillClassification) : Prop :=
  b.onlyPermittedIncidentalOrTaxAndDirectChargeMatters ∧
  (match b.subject with
   | .directChargeAgainstNationalRevenueFund =>
       b.directChargeIsNotSection214Exception
   | _ => True)

/-- Section 78: the Mediation Committee has nine National Assembly members
and one NCOP delegate from each province. A version or question is agreed
only with support from at least five members of each group. -/
structure MediationCommitteeComposition where
  assemblyRepresentatives : Nat
  ncopProvincialDelegates : Nat
  assemblyMembersElectedUnderProportionalPartyRepresentation : Prop
  oneDelegateDesignatedByEachProvince : Prop

def MediationCommitteeComposition.valid
    (m : MediationCommitteeComposition) : Prop :=
  m.assemblyRepresentatives = 9 ∧
  m.ncopProvincialDelegates = 9 ∧
  m.assemblyMembersElectedUnderProportionalPartyRepresentation ∧
  m.oneDelegateDesignatedByEachProvince

structure MediationCommitteeDecision where
  assemblyRepresentativesSupporting : Nat
  ncopRepresentativesSupporting : Nat

def MediationCommitteeDecision.agreed
    (d : MediationCommitteeDecision) : Prop :=
  d.assemblyRepresentativesSupporting ≥ 5 ∧
  d.ncopRepresentativesSupporting ≥ 5

theorem section78_agreement_requires_five_from_each_group
    (d : MediationCommitteeDecision)
    (h : d.agreed) :
    d.assemblyRepresentativesSupporting ≥ 5 ∧
    d.ncopRepresentativesSupporting ≥ 5 := h

/-- Section 79: the NCOP participates in reconsideration when the
President's reservations concern an NCOP procedural matter or the original
Bill followed one of the constitutionally specified routes. -/
structure PresidentialBillDecision where
  billPassedByParliament : Prop
  presidentAssentsAndSigns : Prop
  constitutionalReservationsExist : Prop
  billReferredBackForReconsideration : Prop
  reservationsConcernNCOPProceduralMatter : Prop
  originalBillUsedSection74_1_2_or_3b_orSection76 : Prop
  ncopParticipatesInReconsideration : Prop
  reservationsFullyAccommodatedAfterReconsideration : Prop
  referredToConstitutionalCourt : Prop
  constitutionalCourtDecidesBillConstitutional : Prop

def PresidentialBillDecision.ncopParticipationRequired
    (d : PresidentialBillDecision) : Prop :=
  d.reservationsConcernNCOPProceduralMatter ∨
  d.originalBillUsedSection74_1_2_or_3b_orSection76

def PresidentialBillDecision.compliant
    (d : PresidentialBillDecision) : Prop :=
  (d.billPassedByParliament →
    (d.presidentAssentsAndSigns ∨
      (d.constitutionalReservationsExist ∧
       d.billReferredBackForReconsideration))) ∧
  (d.billReferredBackForReconsideration →
    (d.ncopParticipationRequired →
      d.ncopParticipatesInReconsideration) ∧
    (d.reservationsFullyAccommodatedAfterReconsideration →
      d.presidentAssentsAndSigns) ∧
    (¬ d.reservationsFullyAccommodatedAfterReconsideration →
      (d.presidentAssentsAndSigns ∨ d.referredToConstitutionalCourt))) ∧
  (d.referredToConstitutionalCourt ∧
    d.constitutionalCourtDecidesBillConstitutional →
      d.presidentAssentsAndSigns)

theorem section79_required_ncop_participation
    (d : PresidentialBillDecision)
    (h : d.compliant)
    (hReferred : d.billReferredBackForReconsideration)
    (hRequired : d.ncopParticipationRequired) :
    d.ncopParticipatesInReconsideration :=
  (h.2.1 hReferred).1 hRequired

theorem section79_accommodated_reservations_require_assent
    (d : PresidentialBillDecision)
    (h : d.compliant)
    (hReferred : d.billReferredBackForReconsideration)
    (hAccommodated : d.reservationsFullyAccommodatedAfterReconsideration) :
    d.presidentAssentsAndSigns :=
  (h.2.1 hReferred).2.1 hAccommodated

/-- Section 80: one third of National Assembly members may apply within
30 days after assent for constitutional review of an Act. -/
structure ParliamentaryConstitutionalChallenge where
  membersSupporting : Nat
  totalAssemblyMembers : Nat
  daysAfterAssent : Nat
  seeksDeclarationOfUnconstitutionality : Prop
  interestsOfJusticeRequireInterimSuspension : Prop
  applicationHasReasonableProspectOfSuccess : Prop
  courtOrdersInterimSuspension : Prop
  applicationUnsuccessful : Prop
  applicationLackedReasonableProspectOfSuccess : Prop
  courtOrdersApplicantsToPayCosts : Prop

def ParliamentaryConstitutionalChallenge.eligible
    (a : ParliamentaryConstitutionalChallenge) : Prop :=
  a.membersSupporting * 3 ≥ a.totalAssemblyMembers ∧
  a.daysAfterAssent ≤ 30 ∧ a.seeksDeclarationOfUnconstitutionality

def ParliamentaryConstitutionalChallenge.interimSuspensionAuthorised
    (a : ParliamentaryConstitutionalChallenge) : Prop :=
  a.interestsOfJusticeRequireInterimSuspension ∧
  a.applicationHasReasonableProspectOfSuccess

def ParliamentaryConstitutionalChallenge.compliant
    (a : ParliamentaryConstitutionalChallenge) : Prop :=
  (a.courtOrdersInterimSuspension →
    a.interimSuspensionAuthorised) ∧
  (a.courtOrdersApplicantsToPayCosts →
    a.applicationUnsuccessful ∧
    a.applicationLackedReasonableProspectOfSuccess)

theorem section80_interim_suspension_requires_both_conditions
    (a : ParliamentaryConstitutionalChallenge)
    (h : a.compliant)
    (hOrder : a.courtOrdersInterimSuspension) :
    a.interestsOfJusticeRequireInterimSuspension ∧
    a.applicationHasReasonableProspectOfSuccess :=
  h.1 hOrder

theorem section80_costs_require_unsuccessful_weak_application
    (a : ParliamentaryConstitutionalChallenge)
    (h : a.compliant)
    (hCosts : a.courtOrdersApplicantsToPayCosts) :
    a.applicationUnsuccessful ∧
    a.applicationLackedReasonableProspectOfSuccess :=
  h.2 hCosts

/-- Section 81: an assented Act takes effect on publication or a date
determined by the Act. -/
structure ActCommencement where
  assentedAndSigned : Prop
  published : Prop
  takesEffectOnPublication : Prop
  commencementDateDeterminedByAct : Prop

def ActCommencement.effective (a : ActCommencement) : Prop :=
  a.assentedAndSigned ∧ a.published ∧
  (a.takesEffectOnPublication ∨ a.commencementDateDeterminedByAct)

end SouthAfricaConstitution.Parliament
