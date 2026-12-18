import Lean

/-!
# Chapter 11: Security Services

This module formalises the governing principles and constitutional controls
for defence, policing and intelligence services.
-/

namespace SouthAfricaConstitution.SecurityServices

structure NationalSecurityPrinciples where
  equalityPeaceHarmonyFreedomFromFearAndWant : Prop
  armedConflictParticipationOnlyAsConstitutionOrLawPermits : Prop
  compliesWithLawIncludingInternationalLaw : Prop
  subjectToParliamentAndNationalExecutive : Prop

def NationalSecurityPrinciples.compliant
    (p : NationalSecurityPrinciples) : Prop :=
  p.equalityPeaceHarmonyFreedomFromFearAndWant ∧
  p.armedConflictParticipationOnlyAsConstitutionOrLawPermits ∧
  p.compliesWithLawIncludingInternationalLaw ∧
  p.subjectToParliamentAndNationalExecutive

/-- Section 199: one defence force, one police service and constitutionally
established intelligence services. -/
inductive SecurityService where
  | defenceForce
  | policeService
  | intelligenceService
  deriving DecidableEq, Repr

def section199ServiceClasses : List SecurityService :=
  [ .defenceForce, .policeService, .intelligenceService ]

theorem section199_has_three_security_service_classes :
    section199ServiceClasses.length = 3 := by rfl

structure SecurityServiceConduct where
  structuredAndRegulatedByNationalLegislation : Prop
  actsInAccordanceWithConstitutionAndLawIncludingInternationalLaw : Prop
  membersDoNotObeyManifestlyIllegalOrders : Prop
  doesNotPrejudiceLegitimatePartyInterests : Prop
  doesNotPartisanlyFurtherPartyInterests : Prop
  singleLawfulDefenceForce : Prop
  multiPartyParliamentaryOversight : Prop

def SecurityServiceConduct.compliant
    (s : SecurityServiceConduct) : Prop :=
  s.structuredAndRegulatedByNationalLegislation ∧
  s.actsInAccordanceWithConstitutionAndLawIncludingInternationalLaw ∧
  s.membersDoNotObeyManifestlyIllegalOrders ∧
  s.doesNotPrejudiceLegitimatePartyInterests ∧
  s.doesNotPartisanlyFurtherPartyInterests ∧
  s.singleLawfulDefenceForce ∧
  s.multiPartyParliamentaryOversight

/-- Sections 200–203: defence force status, lawful deployment purposes and
parliamentary control of a state of national defence. -/
inductive DefenceDeploymentPurpose where
  | cooperationWithPolice
  | defenceOfRepublic
  | fulfilInternationalObligation
  deriving DecidableEq, Repr

structure DefenceDeployment where
  authorisedByPresident : Prop
  purpose : DefenceDeploymentPurpose
  parliamentInformedPromptlyAndInAppropriateDetail : Prop
  reasonsForDeploymentReported : Prop
  placesOfDeploymentReported : Prop
  numberOfPeopleInvolvedReported : Prop
  expectedDeploymentPeriodReported : Prop
  parliamentNotSittingFirstSevenDays : Prop
  oversightCommitteeInformedIfParliamentNotSitting : Prop

def DefenceDeployment.valid (d : DefenceDeployment) : Prop :=
  d.authorisedByPresident ∧
  d.parliamentInformedPromptlyAndInAppropriateDetail ∧
  d.reasonsForDeploymentReported ∧ d.placesOfDeploymentReported ∧
  d.numberOfPeopleInvolvedReported ∧ d.expectedDeploymentPeriodReported ∧
  (d.parliamentNotSittingFirstSevenDays →
    d.oversightCommitteeInformedIfParliamentNotSitting)

structure NationalDefenceDeclaration where
  declaredByPresident : Prop
  parliamentInformed : Prop
  parliamentSummonedWithinSevenDaysIfNotSitting : Prop
  parliamentApprovalWithinSevenDays : Prop

def NationalDefenceDeclaration.valid
    (d : NationalDefenceDeclaration) : Prop :=
  d.declaredByPresident ∧ d.parliamentInformed ∧
  d.parliamentSummonedWithinSevenDaysIfNotSitting ∧
  d.parliamentApprovalWithinSevenDays


structure DefenceForceMandate where
  disciplinedMilitaryForce : Prop
  defendsAndProtectsRepublicTerritorialIntegrityAndPeople : Prop
  conformsToConstitutionAndInternationalLawOnUseOfForce : Prop
  civilianDefenceSecretariatEstablishedByNationalLegislation : Prop

def DefenceForceMandate.compliant (d : DefenceForceMandate) : Prop :=
  d.disciplinedMilitaryForce ∧
  d.defendsAndProtectsRepublicTerritorialIntegrityAndPeople ∧
  d.conformsToConstitutionAndInternationalLawOnUseOfForce ∧
  d.civilianDefenceSecretariatEstablishedByNationalLegislation

structure PoliceSecretariat where
  civilianSecretariatEstablishedByNationalLegislation : Prop
  functionsUnderCabinetMemberResponsibleForPolicing : Prop

def PoliceSecretariat.compliant (p : PoliceSecretariat) : Prop :=
  p.civilianSecretariatEstablishedByNationalLegislation ∧
  p.functionsUnderCabinetMemberResponsibleForPolicing

/-- Section 205: national police service objects. -/
inductive PoliceServiceObject where
  | preventCombatAndInvestigateCrime
  | maintainPublicOrder
  | protectInhabitantsAndProperty
  | upholdAndEnforceLaw
  deriving DecidableEq, Repr

def section205PoliceObjects : List PoliceServiceObject :=
  [ .preventCombatAndInvestigateCrime, .maintainPublicOrder
  , .protectInhabitantsAndProperty, .upholdAndEnforceLaw ]

theorem section205_has_four_police_objects :
    section205PoliceObjects.length = 4 := by rfl

structure ProvincialPoliceOversight where
  monitorsPoliceConduct : Prop
  overseesEffectivenessAndEfficiency : Prop
  promotesPoliceCommunityRelations : Prop
  assessesVisiblePolicing : Prop
  liaisesOnProvincialCrimeAndPolicing : Prop
  mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown : Prop
  makesRecommendationsToCabinetMember : Prop
  independentComplaintsBodyInvestigatesProvincialComplaints : Prop
  nationalLawProvidesMunicipalPoliceServiceFramework : Prop
  intergovernmentalPoliceCoordinationCommitteeEstablished : Prop
  provincialLegislatureMayRequireCommissionerToAppear : Prop

def ProvincialPoliceOversight.compliant
    (p : ProvincialPoliceOversight) : Prop :=
  p.monitorsPoliceConduct ∧ p.overseesEffectivenessAndEfficiency ∧
  p.promotesPoliceCommunityRelations ∧ p.assessesVisiblePolicing ∧
  p.liaisesOnProvincialCrimeAndPolicing ∧
  p.mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown ∧
  p.makesRecommendationsToCabinetMember ∧
  p.independentComplaintsBodyInvestigatesProvincialComplaints ∧
  p.nationalLawProvidesMunicipalPoliceServiceFramework ∧
  p.intergovernmentalPoliceCoordinationCommitteeEstablished ∧
  p.provincialLegislatureMayRequireCommissionerToAppear

structure PoliceCommissionerAppointment where
  nationalCommissionerAppointedByPresident : Prop
  provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence : Prop
  ministerMediatesIfNationalCommissionerAndProvinceCannotAgree : Prop
  annualProvincialReportToLegislature : Prop

def PoliceCommissionerAppointment.compliant
    (a : PoliceCommissionerAppointment) : Prop :=
  a.nationalCommissionerAppointedByPresident ∧
  a.provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence ∧
  a.ministerMediatesIfNationalCommissionerAndProvinceCannotAgree ∧
  a.annualProvincialReportToLegislature

/-- Section 209: intelligence services outside defence/police intelligence
divisions require presidential establishment under national legislation. -/
structure IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision : Prop
  establishedByPresident : Prop
  establishedInTermsOfNationalLegislation : Prop
  headAppointedByPresident : Prop
  politicalResponsibilityAssigned : Prop

def IntelligenceServiceEstablishment.valid
    (i : IntelligenceServiceEstablishment) : Prop :=
  i.notDefenceOrPoliceIntelligenceDivision →
    i.establishedByPresident ∧
    i.establishedInTermsOfNationalLegislation ∧
    i.headAppointedByPresident ∧ i.politicalResponsibilityAssigned

structure IntelligenceOversight where
  nationalLegislationRegulatesObjectsPowersAndFunctions : Prop
  servicesCoordinated : Prop
  civilianInspectorAppointedByPresident : Prop
  inspectorVotesFor : Nat
  totalAssemblyMembers : Nat

def IntelligenceOversight.compliant
    (i : IntelligenceOversight) : Prop :=
  i.nationalLegislationRegulatesObjectsPowersAndFunctions ∧
  i.servicesCoordinated ∧ i.civilianInspectorAppointedByPresident ∧
  i.inspectorVotesFor * 3 ≥ i.totalAssemblyMembers * 2

end SouthAfricaConstitution.SecurityServices
