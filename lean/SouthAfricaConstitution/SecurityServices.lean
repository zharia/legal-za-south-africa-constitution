import Lean

/-!
# Chapter 11: Security Services

This module formalises the governing principles and constitutional controls
for defence, policing and intelligence services.
-/

namespace SouthAfricaConstitution.SecurityServices

/-- Ontology: `ZA-CONST:LegalNorm`, `ZA-CONST:Duty` and `ZA-CONST:Competence`. -/\nstructure NationalSecurityPrinciples where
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

/-- Ontology: `ZA-CONST:Institution`. Section 199: one defence force, one police service and constitutionally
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

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. -/\nstructure SecurityServiceConduct where
  structuredAndRegulatedByNationalLegislation : Prop
  actsInAccordanceWithConstitutionAndLawIncludingInternationalLaw : Prop
  compliesWithCustomaryInternationalLawAndBindingAgreements : Prop
  teachesAndRequiresMembersToActInAccordanceWithConstitutionAndLaw : Prop
  otherArmedOrganisationsEstablishedOnlyByNationalLegislation : Prop
  membersDoNotObeyManifestlyIllegalOrders : Prop
  doesNotPrejudiceLegitimatePartyInterests : Prop
  doesNotPartisanlyFurtherPartyInterests : Prop
  singleLawfulDefenceForce : Prop
  multiPartyParliamentaryOversight : Prop

def SecurityServiceConduct.compliant
    (s : SecurityServiceConduct) : Prop :=
  s.structuredAndRegulatedByNationalLegislation ∧
  s.actsInAccordanceWithConstitutionAndLawIncludingInternationalLaw ∧
  s.compliesWithCustomaryInternationalLawAndBindingAgreements ∧
  s.teachesAndRequiresMembersToActInAccordanceWithConstitutionAndLaw ∧
  s.otherArmedOrganisationsEstablishedOnlyByNationalLegislation ∧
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
  (¬ d.parliamentNotSittingFirstSevenDays →
    d.parliamentInformedPromptlyAndInAppropriateDetail) ∧
  d.reasonsForDeploymentReported ∧ d.placesOfDeploymentReported ∧
  d.numberOfPeopleInvolvedReported ∧ d.expectedDeploymentPeriodReported ∧
  (d.parliamentNotSittingFirstSevenDays →
    d.oversightCommitteeInformedIfParliamentNotSitting)

structure NationalDefenceDeclaration where
  declaredByPresident : Prop
  reasonsForDeclarationReported : Prop
  placesOfEmploymentReported : Prop
  numberOfPeopleInvolvedReported : Prop
  parliamentNotSittingAtDeclaration : Prop
  parliamentSummonedWithinSevenDaysIfNotSitting : Prop
  parliamentApprovalWithinSevenDays : Prop

def NationalDefenceDeclaration.valid
    (d : NationalDefenceDeclaration) : Prop :=
  d.declaredByPresident ∧ d.reasonsForDeclarationReported ∧
  d.placesOfEmploymentReported ∧ d.numberOfPeopleInvolvedReported ∧
  (d.parliamentNotSittingAtDeclaration →
    d.parliamentSummonedWithinSevenDaysIfNotSitting) ∧
  d.parliamentApprovalWithinSevenDays


structure DefenceForceMandate where
  disciplinedMilitaryForce : Prop
  defendsAndProtectsRepublicTerritorialIntegrityAndPeople : Prop
  conformsToConstitutionAndInternationalLawOnUseOfForce : Prop
  civilianDefenceSecretariatEstablishedByNationalLegislation : Prop
  civilianDefenceSecretariatUnderDirectionOfResponsibleCabinetMember : Prop

/-- Section 201(1): Cabinet-level political responsibility for defence. -/
structure DefencePoliticalResponsibility where
  cabinetMemberResponsibleForDefence : Prop

/-- Section 202: presidential command and Cabinet-member direction. -/
structure DefenceCommand where
  presidentIsCommanderInChief : Prop
  presidentAppointsMilitaryCommand : Prop
  commandExercisedUnderDefenceCabinetMemberDirections : Prop
  commandUnderAuthorityOfPresident : Prop

def DefenceCommand.valid (c : DefenceCommand) : Prop :=
  c.presidentIsCommanderInChief ∧ c.presidentAppointsMilitaryCommand ∧
  c.commandExercisedUnderDefenceCabinetMemberDirections ∧
  c.commandUnderAuthorityOfPresident

def DefenceForceMandate.compliant (d : DefenceForceMandate) : Prop :=
  d.disciplinedMilitaryForce ∧
  d.defendsAndProtectsRepublicTerritorialIntegrityAndPeople ∧
  d.conformsToConstitutionAndInternationalLawOnUseOfForce ∧
  d.civilianDefenceSecretariatEstablishedByNationalLegislation ∧
  d.civilianDefenceSecretariatUnderDirectionOfResponsibleCabinetMember

theorem section204_secretariat_functions_under_responsible_cabinet_member
    (d : DefenceForceMandate)
    (h : d.compliant) :
    d.civilianDefenceSecretariatUnderDirectionOfResponsibleCabinetMember := h.2.2.2.2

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

/-- Section 205: the police service's multi-sphere structure and statutory
powers must account for provincial requirements. -/
structure PoliceServiceFramework where
  functionsInNationalProvincialAndWhereAppropriateLocalSpheres : Prop
  powersAndFunctionsEstablishedByNationalLegislation : Prop
  legislationEnablesEffectiveDischargeOfResponsibilities : Prop
  provincialRequirementsTakenIntoAccount : Prop

def PoliceServiceFramework.valid
    (p : PoliceServiceFramework) : Prop :=
  p.functionsInNationalProvincialAndWhereAppropriateLocalSpheres ∧
  p.powersAndFunctionsEstablishedByNationalLegislation ∧
  p.legislationEnablesEffectiveDischargeOfResponsibilities ∧
  p.provincialRequirementsTakenIntoAccount

/-- Section 206(1)–(2): national policing policy follows provincial
consultation and may differentiate among provinces. -/
structure NationalPolicingPolicy where
  cabinetMemberResponsibleForPolicing : Prop
  determinesNationalPolicingPolicy : Prop
  consultsProvincialGovernments : Prop
  considersProvincialNeedsAndPrioritiesDeterminedByExecutives : Prop
  mayProvideDifferentPoliciesForDifferentProvinces : Prop

def NationalPolicingPolicy.valid (p : NationalPolicingPolicy) : Prop :=
  p.cabinetMemberResponsibleForPolicing ∧
  p.determinesNationalPolicingPolicy ∧ p.consultsProvincialGovernments ∧
  p.considersProvincialNeedsAndPrioritiesDeterminedByExecutives

/-- Section 206(4): provincial executive responsibility is confined to
functions vested by the Constitution, assigned by national law or allocated
by national policing policy. -/
structure ProvincialExecutivePolicingFunctions where
  functionsVestedByChapter11 : Prop
  functionsAssignedByNationalLegislation : Prop
  functionsAllocatedByNationalPolicingPolicy : Prop

def ProvincialExecutivePolicingFunctions.valid
    (p : ProvincialExecutivePolicingFunctions) : Prop :=
  p.functionsVestedByChapter11 ∨
  p.functionsAssignedByNationalLegislation ∨
  p.functionsAllocatedByNationalPolicingPolicy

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
  nationalCommissionerControlsAndManagesService : Prop
  controlConsistentWithNationalPolicyAndMinisterialDirections : Prop
  provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence : Prop
  ministerMediatesIfNationalCommissionerAndProvinceCannotAgree : Prop
  provincialCommissionerResponsibleForProvincialPolicing : Prop
  provincialCommissionerSubjectToNationalCommissionerControl : Prop
  annualProvincialReportToLegislature : Prop
  reportCopySentToNationalCommissioner : Prop
  provincialExecutiveMayInitiateRemovalTransferOrDisciplineOnLossOfConfidence : Prop

def PoliceCommissionerAppointment.compliant
    (a : PoliceCommissionerAppointment) : Prop :=
  a.nationalCommissionerAppointedByPresident ∧
  a.nationalCommissionerControlsAndManagesService ∧
  a.controlConsistentWithNationalPolicyAndMinisterialDirections ∧
  a.provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence ∧
  a.ministerMediatesIfNationalCommissionerAndProvinceCannotAgree ∧
  a.provincialCommissionerResponsibleForProvincialPolicing ∧
  a.provincialCommissionerSubjectToNationalCommissionerControl ∧
  a.annualProvincialReportToLegislature ∧
  a.reportCopySentToNationalCommissioner

/-- Section 209: intelligence services outside defence/police intelligence
divisions require presidential establishment under national legislation. -/
structure IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision : Prop
  establishedByPresident : Prop
  establishedInTermsOfNationalLegislation : Prop
  headAppointedByPresident : Prop
  politicalResponsibilityAssumedByPresidentOrDesignatedToCabinetMember : Prop

def IntelligenceServiceEstablishment.valid
    (i : IntelligenceServiceEstablishment) : Prop :=
  i.notDefenceOrPoliceIntelligenceDivision →
    i.establishedByPresident ∧
    i.establishedInTermsOfNationalLegislation ∧
    i.headAppointedByPresident ∧
    i.politicalResponsibilityAssumedByPresidentOrDesignatedToCabinetMember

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
