import Lean

/-!
# Chapter 9: State Institutions Supporting Constitutional Democracy

The model records the six section 181 institutions, their common
independence/accountability guarantees, the appointment/removal thresholds,
and selected institution-specific constitutional functions.
-/

namespace SouthAfricaConstitution.Chapter9

inductive Institution where
  | publicProtector
  | southAfricanHumanRightsCommission
  | culturalReligiousAndLinguisticRightsCommission
  | commissionForGenderEquality
  | auditorGeneral
  | electoralCommission
  deriving DecidableEq, Repr

def section181Institutions : List Institution :=
  [ .publicProtector, .southAfricanHumanRightsCommission
  , .culturalReligiousAndLinguisticRightsCommission
  , .commissionForGenderEquality, .auditorGeneral, .electoralCommission ]

theorem section181_establishes_six_institutions :
    section181Institutions.length = 6 := by rfl

structure InstitutionalIndependence where
  independent : Prop
  subjectOnlyToConstitutionAndLaw : Prop
  impartialAndActsWithoutFearFavourOrPrejudice : Prop
  stateAssistsAndProtectsInstitution : Prop
  noInterferenceWithFunctioning : Prop
  accountableToNationalAssembly : Prop
  reportsAtLeastAnnuallyToAssembly : Prop

def InstitutionalIndependence.compliant
    (i : InstitutionalIndependence) : Prop :=
  i.independent ∧ i.subjectOnlyToConstitutionAndLaw ∧
  i.impartialAndActsWithoutFearFavourOrPrejudice ∧
  i.stateAssistsAndProtectsInstitution ∧
  i.noInterferenceWithFunctioning ∧ i.accountableToNationalAssembly ∧
  i.reportsAtLeastAnnuallyToAssembly

/-- Section 193(1): baseline appointment qualifications. -/
structure Chapter9AppointmentQualifications where
  southAfricanCitizen : Prop
  fitAndProperForOffice : Prop
  meetsOtherStatutoryRequirements : Prop

def Chapter9AppointmentQualifications.valid
    (q : Chapter9AppointmentQualifications) : Prop :=
  q.southAfricanCitizen ∧ q.fitAndProperForOffice ∧
  q.meetsOtherStatutoryRequirements

inductive AppointmentCategory where
  | publicProtectorOrAuditorGeneral
  | commissionMember
  deriving DecidableEq, Repr

structure NationalAssemblyAppointmentRecommendation where
  category : AppointmentCategory
  votesFor : Nat
  totalAssemblyMembers : Nat
  nominatedByProportionallyComposedCommittee : Prop
  presidentAppointsOnAssemblyRecommendation : Prop

def NationalAssemblyAppointmentRecommendation.thresholdMet
    (a : NationalAssemblyAppointmentRecommendation) : Prop :=
  match a.category with
  | .publicProtectorOrAuditorGeneral =>
      a.votesFor * 100 ≥ a.totalAssemblyMembers * 60
  | .commissionMember =>
      a.votesFor * 2 > a.totalAssemblyMembers

def NationalAssemblyAppointmentRecommendation.valid
    (a : NationalAssemblyAppointmentRecommendation) : Prop :=
  a.thresholdMet ∧ a.nominatedByProportionallyComposedCommittee ∧
  a.presidentAppointsOnAssemblyRecommendation

inductive RemovalGround where
  | misconduct
  | incapacity
  | incompetence
  deriving DecidableEq, Repr

structure Chapter9Removal where
  ground : RemovalGround
  committeeFinding : Prop
  assemblyResolutionCallingForRemoval : Prop
  officeIsPublicProtectorOrAuditorGeneral : Prop
  votesFor : Nat
  totalAssemblyMembers : Nat
  presidentRemovesAfterResolution : Prop

def Chapter9Removal.valid (r : Chapter9Removal) : Prop :=
  r.committeeFinding ∧ r.assemblyResolutionCallingForRemoval ∧
  (r.officeIsPublicProtectorOrAuditorGeneral →
    r.votesFor * 3 ≥ r.totalAssemblyMembers * 2) ∧
  (¬ r.officeIsPublicProtectorOrAuditorGeneral →
    r.votesFor * 2 > r.totalAssemblyMembers) ∧
  r.presidentRemovesAfterResolution

/-- Section 183: the Public Protector has a seven-year non-renewable term. -/
structure PublicProtectorTenure where
  yearsInOffice : Nat
  nonRenewable : Prop

def PublicProtectorTenure.valid (t : PublicProtectorTenure) : Prop :=
  t.yearsInOffice = 7 ∧ t.nonRenewable

structure PublicProtectorFunctions where
  investigatesImproperStateOrPublicAdministrationConduct : Prop
  reportsOnInvestigations : Prop
  takesAppropriateRemedialAction : Prop
  doesNotInvestigateCourtDecisions : Prop
  accessibleToAllPersonsAndCommunities : Prop
  reportsOpenToPublicUnlessExceptionalStatutoryConfidentiality : Prop

def PublicProtectorFunctions.compliant
    (p : PublicProtectorFunctions) : Prop :=
  p.investigatesImproperStateOrPublicAdministrationConduct ∧
  p.reportsOnInvestigations ∧ p.takesAppropriateRemedialAction ∧
  p.doesNotInvestigateCourtDecisions ∧
  p.accessibleToAllPersonsAndCommunities ∧
  p.reportsOpenToPublicUnlessExceptionalStatutoryConfidentiality

/-- Section 184(3): the annual human-rights information request covers seven
specified socioeconomic and environmental rights. -/
inductive AnnualHumanRightsInformation where
  | housing
  | healthCare
  | food
  | water
  | socialSecurity
  | education
  | environment
  deriving DecidableEq, Repr

def section184AnnualInformation : List AnnualHumanRightsInformation :=
  [ .housing, .healthCare, .food, .water, .socialSecurity, .education, .environment ]

theorem section184_has_seven_annual_information_categories :
    section184AnnualInformation.length = 7 := by rfl

structure HumanRightsCommissionFunctions where
  promotesRespectAndCultureOfHumanRights : Prop
  promotesProtectionDevelopmentAndAttainment : Prop
  monitorsAndAssessesObservance : Prop
  investigatesAndReports : Prop
  securesAppropriateRedress : Prop
  researchesAndEducates : Prop
  requestsAnnualStateInformationOnSection184Rights : Prop

def HumanRightsCommissionFunctions.compliant
    (h : HumanRightsCommissionFunctions) : Prop :=
  h.promotesRespectAndCultureOfHumanRights ∧
  h.promotesProtectionDevelopmentAndAttainment ∧
  h.monitorsAndAssessesObservance ∧ h.investigatesAndReports ∧
  h.securesAppropriateRedress ∧ h.researchesAndEducates ∧
  h.requestsAnnualStateInformationOnSection184Rights

/-- Section 189: the Auditor-General's term is fixed and non-renewable,
between five and ten years. -/
structure AuditorGeneralTenure where
  yearsInOffice : Nat
  nonRenewable : Prop

def AuditorGeneralTenure.valid (t : AuditorGeneralTenure) : Prop :=
  5 ≤ t.yearsInOffice ∧ t.yearsInOffice ≤ 10 ∧ t.nonRenewable

structure AuditorGeneralFunctions where
  auditsNationalAndProvincialDepartments : Prop
  auditsMunicipalities : Prop
  auditsOtherStatutorilyRequiredEntities : Prop
  mayAuditPubliclyFundedOrPublicPurposeEntities : Prop
  reportsToInterestedLegislatures : Prop
  reportsMadePublic : Prop

def AuditorGeneralFunctions.compliant
    (a : AuditorGeneralFunctions) : Prop :=
  a.auditsNationalAndProvincialDepartments ∧ a.auditsMunicipalities ∧
  a.auditsOtherStatutorilyRequiredEntities ∧
  a.reportsToInterestedLegislatures ∧ a.reportsMadePublic

structure ElectoralCommissionFunctions where
  managesNationalProvincialAndMunicipalElections : Prop
  ensuresFreeAndFairElections : Prop
  declaresResultsWithinStatutoryPeriod : Prop

def ElectoralCommissionFunctions.compliant
    (e : ElectoralCommissionFunctions) : Prop :=
  e.managesNationalProvincialAndMunicipalElections ∧
  e.ensuresFreeAndFairElections ∧ e.declaresResultsWithinStatutoryPeriod


structure CulturalReligiousLinguisticCommissionFunctions where
  promotesRespectForCommunityRights : Prop
  promotesPeaceFriendshipHumanityToleranceAndUnity : Prop
  basedOnEqualityNonDiscriminationAndFreeAssociation : Prop
  mayRecommendCommunityCouncils : Prop
  monitorsInvestigatesResearchesEducatesLobbiesAdvisesAndReports : Prop

def CulturalReligiousLinguisticCommissionFunctions.compliant
    (c : CulturalReligiousLinguisticCommissionFunctions) : Prop :=
  c.promotesRespectForCommunityRights ∧
  c.promotesPeaceFriendshipHumanityToleranceAndUnity ∧
  c.basedOnEqualityNonDiscriminationAndFreeAssociation ∧
  c.monitorsInvestigatesResearchesEducatesLobbiesAdvisesAndReports

structure GenderEqualityCommissionFunctions where
  promotesRespectForGenderEquality : Prop
  promotesProtectionDevelopmentAndAttainmentOfGenderEquality : Prop
  monitorsInvestigatesResearchesEducatesLobbiesAdvisesAndReports : Prop

def GenderEqualityCommissionFunctions.compliant
    (g : GenderEqualityCommissionFunctions) : Prop :=
  g.promotesRespectForGenderEquality ∧
  g.promotesProtectionDevelopmentAndAttainmentOfGenderEquality ∧
  g.monitorsInvestigatesResearchesEducatesLobbiesAdvisesAndReports

structure BroadcastingAuthority where
  establishedByNationalLegislation : Prop
  independent : Prop
  regulatesBroadcastingInPublicInterest : Prop
  ensuresFairness : Prop
  ensuresDiversityOfViewsBroadlyRepresentingSociety : Prop

def BroadcastingAuthority.compliant (b : BroadcastingAuthority) : Prop :=
  b.establishedByNationalLegislation ∧ b.independent ∧
  b.regulatesBroadcastingInPublicInterest ∧ b.ensuresFairness ∧
  b.ensuresDiversityOfViewsBroadlyRepresentingSociety

end SouthAfricaConstitution.Chapter9
