import Lean

/-!
# Chapter 11: Security Services

This module formalises the governing principles and constitutional controls
for defence, policing and intelligence services.
-/

namespace SouthAfricaConstitution.SecurityServices

/-- Section 198(1)(b): a South African citizen may participate in
national or international armed conflict only where the Constitution or
national legislation provides for that participation. The two conflict
classes and the two alternative authorisation sources remain distinct. -/
structure CitizenArmedConflictParticipation where
  isSouthAfricanCitizen : Prop
  participatesInNationalArmedConflict : Prop
  participatesInInternationalArmedConflict : Prop
  constitutionProvidesForNationalParticipation : Prop
  nationalLegislationProvidesForNationalParticipation : Prop
  constitutionProvidesForInternationalParticipation : Prop
  nationalLegislationProvidesForInternationalParticipation : Prop

def CitizenArmedConflictParticipation.valid
    (r : CitizenArmedConflictParticipation) : Prop :=
  r.isSouthAfricanCitizen →
    ((¬ r.participatesInNationalArmedConflict ∨
        r.constitutionProvidesForNationalParticipation ∨
        r.nationalLegislationProvidesForNationalParticipation) ∧
      (¬ r.participatesInInternationalArmedConflict ∨
        r.constitutionProvidesForInternationalParticipation ∨
        r.nationalLegislationProvidesForInternationalParticipation))

/-- Ontology: `ZA-CONST:LegalNorm`, `ZA-CONST:Duty` and `ZA-CONST:Competence`.
Each purpose in paragraph (a), the citizen/conflict rule in paragraph (b),
compliance with law in paragraph (c), and the two oversight authorities in
paragraph (d) are represented independently. -/
structure NationalSecurityPrinciples where
  principlesGovernNationalSecurityInRepublic : Prop
  resolveOfSouthAfricansAsIndividuals : Prop
  resolveOfSouthAfricansAsNation : Prop
  resolveToLiveAsEquals : Prop
  resolveToLiveInPeaceAndHarmony : Prop
  resolveToBeFreeFromFearAndWant : Prop
  resolveToSeekBetterLife : Prop
  citizenArmedConflictParticipation : CitizenArmedConflictParticipation
  compliesWithLawIncludingInternationalLaw : Prop
  subjectToAuthorityOfParliament : Prop
  subjectToAuthorityOfNationalExecutive : Prop

def NationalSecurityPrinciples.compliant
    (p : NationalSecurityPrinciples) : Prop :=
  p.principlesGovernNationalSecurityInRepublic ∧
  p.resolveOfSouthAfricansAsIndividuals ∧
  p.resolveOfSouthAfricansAsNation ∧
  p.resolveToLiveAsEquals ∧
  p.resolveToLiveInPeaceAndHarmony ∧
  p.resolveToBeFreeFromFearAndWant ∧
  p.resolveToSeekBetterLife ∧
  p.citizenArmedConflictParticipation.valid ∧
  p.compliesWithLawIncludingInternationalLaw ∧
  p.subjectToAuthorityOfParliament ∧
  p.subjectToAuthorityOfNationalExecutive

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

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. -/
structure SecurityServiceConduct where
  structuredAndRegulatedByNationalLegislation : Prop
  actsInAccordanceWithConstitutionAndLawIncludingInternationalLaw : Prop
  compliesWithCustomaryInternationalLawAndBindingAgreements : Prop
  teachesAndRequiresMembersToActInAccordanceWithConstitutionAndLaw : Prop
  otherArmedOrganisationsEstablishedOnlyByNationalLegislation : Prop
  membersDoNotObeyManifestlyIllegalOrders : Prop
  doesNotPrejudiceLegitimatePartyInterests : Prop
  doesNotPartisanlyFurtherPartyInterests : Prop
  singleLawfulDefenceForce : Prop
  defenceForceCount : Nat
  policeServiceCount : Nat
  intelligenceServicesEstablishedInTermsOfConstitution : Prop
  multiPartyParliamentaryOversight : Prop
  oversightByMultiPartyParliamentaryCommittees : Prop
  oversightMannerDeterminedByNationalLegislationOrParliamentaryRules : Prop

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
  s.defenceForceCount = 1 ∧
  s.policeServiceCount = 1 ∧
  s.intelligenceServicesEstablishedInTermsOfConstitution ∧
  s.multiPartyParliamentaryOversight ∧
  s.oversightByMultiPartyParliamentaryCommittees ∧
  s.oversightMannerDeterminedByNationalLegislationOrParliamentaryRules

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
  parliamentInformedPromptlyAndInAppropriateDetail : Prop
  reasonsForDeclarationReported : Prop
  placesOfEmploymentReported : Prop
  numberOfPeopleInvolvedReported : Prop
  parliamentNotSittingAtDeclaration : Prop
  parliamentSummonedWithinSevenDaysIfNotSitting : Prop
  parliamentApprovalWithinSevenDays : Prop
  declarationHasLapsed : Prop

/-- Section 203(1)–(3): declaration and notification duties apply at the
declaration stage; Parliament must be summoned if it is not sitting, and
the declaration remains in force only if approved within seven days.
Non-approval is represented as lapse, not as an impossible "valid" state. -/
def NationalDefenceDeclaration.valid
    (d : NationalDefenceDeclaration) : Prop :=
  d.declaredByPresident ∧
  d.parliamentInformedPromptlyAndInAppropriateDetail ∧
  d.reasonsForDeclarationReported ∧ d.placesOfEmploymentReported ∧ d.numberOfPeopleInvolvedReported ∧
  (d.parliamentNotSittingAtDeclaration →
    d.parliamentSummonedWithinSevenDaysIfNotSitting) ∧
  (d.parliamentApprovalWithinSevenDays ∨ d.declarationHasLapsed) ∧
  (d.declarationHasLapsed ↔ ¬ d.parliamentApprovalWithinSevenDays)


structure DefenceForceMandate where
  disciplinedMilitaryForce : Prop
  defendsAndProtectsRepublicTerritorialIntegrityAndPeople : Prop
  conformsToConstitutionAndInternationalLawOnUseOfForce : Prop

/-- Section 204 is kept separate from the defence-force mandate in section 200. -/
structure DefenceCivilianSecretariat where
  establishedByNationalLegislation : Prop
  functionsUnderDirectionOfResponsibleCabinetMember : Prop

def DefenceCivilianSecretariat.compliant
    (s : DefenceCivilianSecretariat) : Prop :=
  s.establishedByNationalLegislation ∧
    s.functionsUnderDirectionOfResponsibleCabinetMember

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
  d.conformsToConstitutionAndInternationalLawOnUseOfForce

theorem section204_secretariat_functions_under_responsible_cabinet_member
    (s : DefenceCivilianSecretariat)
    (h : s.compliant) :
    s.functionsUnderDirectionOfResponsibleCabinetMember := h.2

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


theorem section205_police_objects_are_distinct :
    section205PoliceObjects.Nodup := by decide

theorem section205_police_object_catalogue_is_exact :
    section205PoliceObjects =
      [ .preventCombatAndInvestigateCrime, .maintainPublicOrder
      , .protectInhabitantsAndProperty, .upholdAndEnforceLaw ] := rfl

/-- Section 205(1): local-sphere functioning is conditional on its being
appropriate; national and provincial functioning remain required. -/
structure PoliceServiceSpheres where
  functionsInNationalSphere : Prop
  functionsInProvincialSphere : Prop
  localSphereAppropriate : Prop
  functionsInLocalSphere : Prop

def PoliceServiceSpheres.valid (s : PoliceServiceSpheres) : Prop :=
  s.functionsInNationalSphere ∧
  s.functionsInProvincialSphere ∧
  (s.localSphereAppropriate → s.functionsInLocalSphere)

/-- A national/provincial service with local functioning where appropriate. -/
def section205_valid_police_service_spheres : PoliceServiceSpheres where
  functionsInNationalSphere := True
  functionsInProvincialSphere := True
  localSphereAppropriate := True
  functionsInLocalSphere := True

/-- Section 205(1) does not make local-sphere operation unconditional. -/
def section205_local_sphere_not_appropriate : PoliceServiceSpheres where
  functionsInNationalSphere := True
  functionsInProvincialSphere := True
  localSphereAppropriate := False
  functionsInLocalSphere := False

theorem section11_clause_205_1_source_proof
    (s : PoliceServiceSpheres) (h : s.valid) :
    s.functionsInNationalSphere ∧
    s.functionsInProvincialSphere ∧
    (s.localSphereAppropriate → s.functionsInLocalSphere) := h

theorem section205_local_sphere_is_conditional :
    section205_local_sphere_not_appropriate.valid ∧
    ¬ section205_local_sphere_not_appropriate.functionsInLocalSphere := by
  simp [PoliceServiceSpheres.valid, section205_local_sphere_not_appropriate]

theorem section205_national_and_provincial_spheres_required :
    section205_valid_police_service_spheres.valid ∧
    section205_valid_police_service_spheres.functionsInNationalSphere ∧
    section205_valid_police_service_spheres.functionsInProvincialSphere := by
  simp [PoliceServiceSpheres.valid, section205_valid_police_service_spheres]

/-- Section 205(2): the three constitutional requirements imposed on the
national legislative framework are kept distinct. This records the
constitutional mandate, not the contents of an implementing Act. -/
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

theorem section11_clause_205_2_source_proof
    (p : PoliceServiceFramework) (h : p.valid) :
    p.powersAndFunctionsEstablishedByNationalLegislation ∧
    p.legislationEnablesEffectiveDischargeOfResponsibilities ∧
    p.provincialRequirementsTakenIntoAccount :=
  ⟨h.2.1, h.2.2.1, h.2.2.2⟩

def section205_valid_police_service_framework : PoliceServiceFramework where
  functionsInNationalProvincialAndWhereAppropriateLocalSpheres := True
  powersAndFunctionsEstablishedByNationalLegislation := True
  legislationEnablesEffectiveDischargeOfResponsibilities := True
  provincialRequirementsTakenIntoAccount := True

theorem section205_valid_framework_is_valid :
    section205_valid_police_service_framework.valid := by
  simp [PoliceServiceFramework.valid, section205_valid_police_service_framework]

def section205_framework_ignores_provincial_requirements : PoliceServiceFramework where
  functionsInNationalProvincialAndWhereAppropriateLocalSpheres := True
  powersAndFunctionsEstablishedByNationalLegislation := True
  legislationEnablesEffectiveDischargeOfResponsibilities := True
  provincialRequirementsTakenIntoAccount := False

theorem section205_framework_must_account_for_provincial_requirements :
    ¬ section205_framework_ignores_provincial_requirements.valid := by
  simp [PoliceServiceFramework.valid,
    section205_framework_ignores_provincial_requirements]

def section205_framework_without_legislative_powers_and_functions : PoliceServiceFramework where
  functionsInNationalProvincialAndWhereAppropriateLocalSpheres := True
  powersAndFunctionsEstablishedByNationalLegislation := False
  legislationEnablesEffectiveDischargeOfResponsibilities := True
  provincialRequirementsTakenIntoAccount := True

theorem section205_framework_requires_national_legislation :
    ¬ section205_framework_without_legislative_powers_and_functions.valid := by
  simp [PoliceServiceFramework.valid,
    section205_framework_without_legislative_powers_and_functions]

def section205_framework_without_effective_discharge : PoliceServiceFramework where
  functionsInNationalProvincialAndWhereAppropriateLocalSpheres := True
  powersAndFunctionsEstablishedByNationalLegislation := True
  legislationEnablesEffectiveDischargeOfResponsibilities := False
  provincialRequirementsTakenIntoAccount := True

theorem section205_framework_requires_effective_discharge :
    ¬ section205_framework_without_effective_discharge.valid := by
  simp [PoliceServiceFramework.valid,
    section205_framework_without_effective_discharge]

/-- Section 205(3): the four objects are a closed enumeration of the
objects expressly listed in the constitutional text. -/
theorem section11_clause_205_3_source_proof :
    section205PoliceObjects =
      [ .preventCombatAndInvestigateCrime, .maintainPublicOrder
      , .protectInhabitantsAndProperty, .upholdAndEnforceLaw ] :=
  section205_police_object_catalogue_is_exact

/-- Section 206(1)–(2): national policing policy follows provincial
consultation and may differentiate among provinces. -/
structure NationalPolicingPolicy where
  cabinetMemberResponsibleForPolicing : Prop
  determinesNationalPolicingPolicy : Prop
  consultsProvincialGovernments : Prop
  considersProvincialNeedsAndPrioritiesDeterminedByExecutives : Prop
  mayProvideDifferentPoliciesForDifferentProvinces : Prop
  differentPoliciesActuallyProvided : Prop

def NationalPolicingPolicy.valid (p : NationalPolicingPolicy) : Prop :=
  p.cabinetMemberResponsibleForPolicing ∧
  p.determinesNationalPolicingPolicy ∧ p.consultsProvincialGovernments ∧
  p.considersProvincialNeedsAndPrioritiesDeterminedByExecutives ∧
  p.mayProvideDifferentPoliciesForDifferentProvinces ∧
  (p.differentPoliciesActuallyProvided →
    p.considersProvincialNeedsAndPrioritiesDeterminedByExecutives)

/-- Section 206(2): the national policy may differentiate between
provinces after considering their needs and priorities. A uniform policy
remains constitutionally representable; the power does not compel
differentiation. -/
def section206_uniform_national_policing_policy :
    NationalPolicingPolicy where
  cabinetMemberResponsibleForPolicing := True
  determinesNationalPolicingPolicy := True
  consultsProvincialGovernments := True
  considersProvincialNeedsAndPrioritiesDeterminedByExecutives := True
  mayProvideDifferentPoliciesForDifferentProvinces := True
  differentPoliciesActuallyProvided := False

theorem section206_differentiation_is_permitted_not_required :
    section206_uniform_national_policing_policy.valid ∧
    section206_uniform_national_policing_policy.mayProvideDifferentPoliciesForDifferentProvinces ∧
    ¬ section206_uniform_national_policing_policy.differentPoliciesActuallyProvided := by
  simp [NationalPolicingPolicy.valid,
    section206_uniform_national_policing_policy]


/-- A differentiated policy is represented only where the constitutional
permission is retained; the needs-and-priorities condition remains mandatory. -/
def section206_differentiated_national_policing_policy :
    NationalPolicingPolicy where
  cabinetMemberResponsibleForPolicing := True
  determinesNationalPolicingPolicy := True
  consultsProvincialGovernments := True
  considersProvincialNeedsAndPrioritiesDeterminedByExecutives := True
  mayProvideDifferentPoliciesForDifferentProvinces := True
  differentPoliciesActuallyProvided := True

theorem section206_differentiated_policy_requires_permission :
    section206_differentiated_national_policing_policy.valid ∧
    section206_differentiated_national_policing_policy.differentPoliciesActuallyProvided →
      section206_differentiated_national_policing_policy.mayProvideDifferentPoliciesForDifferentProvinces := by
  simp [NationalPolicingPolicy.valid,
    section206_differentiated_national_policing_policy]

def section206_differentiation_without_permission :
    NationalPolicingPolicy where
  cabinetMemberResponsibleForPolicing := True
  determinesNationalPolicingPolicy := True
  consultsProvincialGovernments := True
  considersProvincialNeedsAndPrioritiesDeterminedByExecutives := True
  mayProvideDifferentPoliciesForDifferentProvinces := False
  differentPoliciesActuallyProvided := True

theorem section206_differentiation_without_permission_is_invalid :
    ¬ section206_differentiation_without_permission.valid := by
  simp [NationalPolicingPolicy.valid,
    section206_differentiation_without_permission]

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
  provinceEntitledToMonitorPoliceConduct : Prop
  provinceEntitledToOverseeEffectivenessAndEfficiency : Prop
  provinceEntitledToPromotePoliceCommunityRelations : Prop
  provinceEntitledToAssessVisiblePolicing : Prop
  provinceEntitledToLiaiseOnProvincialCrimeAndPolicing : Prop
  mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown : Prop
  mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown : Prop
  investigationActuallyUsed : Prop
  commissionOfInquiryActuallyAppointed : Prop
  mustMakeRecommendationsToCabinetMember : Prop
  complaintLodgedByProvincialExecutive : Prop
  complaintConcernsAllegedPoliceMisconductOrOffence : Prop
  independentComplaintsBodyEstablishedByNationalLegislation : Prop
  independentComplaintsBodyInvestigatesProvincialComplaint : Prop
  nationalLawProvidesMunicipalPoliceServiceFramework : Prop
  intergovernmentalPoliceCoordinationCommitteeEstablished : Prop
  provincialLegislatureMayRequireCommissionerToAppear : Prop
  provincialLegislatureActuallyRequiresCommissionerToAppear : Prop

/-- Section 206(3) confers provincial oversight entitlements; subsection
(5)(a) makes investigation permissive while (5)(b) requires recommendations.
Under subsection (6), investigation by the independent complaints body is
conditional on a complaint lodged by the provincial executive. Subsections
(7)–(8) impose separate national-framework and coordination duties.
Subsection (9) confers a legislative power to require an appearance. -/
def ProvincialPoliceOversight.compliant
    (p : ProvincialPoliceOversight) : Prop :=
  p.provinceEntitledToMonitorPoliceConduct ∧
  p.provinceEntitledToOverseeEffectivenessAndEfficiency ∧
  p.provinceEntitledToPromotePoliceCommunityRelations ∧
  p.provinceEntitledToAssessVisiblePolicing ∧
  p.provinceEntitledToLiaiseOnProvincialCrimeAndPolicing ∧
  (p.mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown ∨
    p.mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown) ∧
  (p.investigationActuallyUsed →
    p.mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown) ∧
  (p.commissionOfInquiryActuallyAppointed →
    p.mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown) ∧
  p.mustMakeRecommendationsToCabinetMember ∧
  p.independentComplaintsBodyEstablishedByNationalLegislation ∧
  (p.complaintLodgedByProvincialExecutive →
    p.complaintConcernsAllegedPoliceMisconductOrOffence ∧
    p.independentComplaintsBodyInvestigatesProvincialComplaint) ∧
  p.nationalLawProvidesMunicipalPoliceServiceFramework ∧
  p.intergovernmentalPoliceCoordinationCommitteeEstablished ∧
  p.provincialLegislatureMayRequireCommissionerToAppear ∧
  (p.provincialLegislatureActuallyRequiresCommissionerToAppear →
    p.provincialLegislatureMayRequireCommissionerToAppear)

/-- Section 207(1) and (3) expressly describe each commissioner as
"a woman or a man". Keep the two constitutional descriptions distinct. -/
inductive WomanOrMan where
  | woman
  | man
  deriving DecidableEq, Repr

structure PoliceCommissionerAppointment where
  nationalCommissionerDescription : WomanOrMan
  provincialCommissionerDescription : WomanOrMan
  nationalCommissionerAppointedByPresident : Prop
  nationalCommissionerControlsAndManagesService : Prop
  controlConsistentWithNationalPolicyAndMinisterialDirections : Prop
  provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence : Prop
  nationalCommissionerAndProvinceInitiallyUnableToAgreeOnAppointment : Prop
  ministerMediatesIfNationalCommissionerAndProvinceCannotAgree : Prop
  provincialCommissionerResponsibleForProvincialPolicing : Prop
  provincialResponsibilitiesPrescribedByNationalLegislation : Prop
  provincialCommissionerSubjectToNationalCommissionerControl : Prop
  annualProvincialReportToLegislature : Prop
  reportCopySentToNationalCommissioner : Prop
  provincialExecutiveHasLostConfidence : Prop
  lossOfConfidenceProceedingsMayBeInstituted : Prop
  lossOfConfidenceProceedingsActuallyInstituted : Prop
  institutedProceedingsFollowNationalLegislation : Prop

def PoliceCommissionerAppointment.compliant
    (a : PoliceCommissionerAppointment) : Prop :=
  a.nationalCommissionerAppointedByPresident ∧
  a.nationalCommissionerControlsAndManagesService ∧
  a.controlConsistentWithNationalPolicyAndMinisterialDirections ∧
  a.provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence ∧
  (a.nationalCommissionerAndProvinceInitiallyUnableToAgreeOnAppointment →
    a.ministerMediatesIfNationalCommissionerAndProvinceCannotAgree) ∧
  a.provincialCommissionerResponsibleForProvincialPolicing ∧
  a.provincialResponsibilitiesPrescribedByNationalLegislation ∧
  a.provincialCommissionerSubjectToNationalCommissionerControl ∧
  a.annualProvincialReportToLegislature ∧
  a.reportCopySentToNationalCommissioner ∧
  (a.provincialExecutiveHasLostConfidence →
    a.lossOfConfidenceProceedingsMayBeInstituted) ∧
  (a.lossOfConfidenceProceedingsActuallyInstituted →
    a.provincialExecutiveHasLostConfidence ∧
    a.lossOfConfidenceProceedingsMayBeInstituted ∧
    a.institutedProceedingsFollowNationalLegislation)

/-- Loss of confidence makes the statutory proceedings route available,
but the provincial executive may refrain from instituting proceedings. -/
def section207_loss_of_confidence_without_proceedings :
    PoliceCommissionerAppointment where
  nationalCommissionerDescription := .woman
  provincialCommissionerDescription := .man
  nationalCommissionerAppointedByPresident := True
  nationalCommissionerControlsAndManagesService := True
  controlConsistentWithNationalPolicyAndMinisterialDirections := True
  provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence := True
  nationalCommissionerAndProvinceInitiallyUnableToAgreeOnAppointment := False
  ministerMediatesIfNationalCommissionerAndProvinceCannotAgree := False
  provincialCommissionerResponsibleForProvincialPolicing := True
  provincialResponsibilitiesPrescribedByNationalLegislation := True
  provincialCommissionerSubjectToNationalCommissionerControl := True
  annualProvincialReportToLegislature := True
  reportCopySentToNationalCommissioner := True
  provincialExecutiveHasLostConfidence := True
  lossOfConfidenceProceedingsMayBeInstituted := True
  lossOfConfidenceProceedingsActuallyInstituted := False
  institutedProceedingsFollowNationalLegislation := False

theorem section207_loss_of_confidence_does_not_compel_proceedings :
    section207_loss_of_confidence_without_proceedings.compliant ∧
    section207_loss_of_confidence_without_proceedings.provincialExecutiveHasLostConfidence ∧
    section207_loss_of_confidence_without_proceedings.lossOfConfidenceProceedingsMayBeInstituted ∧
    ¬ section207_loss_of_confidence_without_proceedings.lossOfConfidenceProceedingsActuallyInstituted := by
  simp [PoliceCommissionerAppointment.compliant,
    section207_loss_of_confidence_without_proceedings]

/-- The appointment model distinguishes an initial failure to agree from
the eventual concurrence required for appointment: the Cabinet member must
mediate after the initial disagreement. -/
def section207_mediated_provincial_appointment :
    PoliceCommissionerAppointment where
  nationalCommissionerDescription := .man
  provincialCommissionerDescription := .woman
  nationalCommissionerAppointedByPresident := True
  nationalCommissionerControlsAndManagesService := True
  controlConsistentWithNationalPolicyAndMinisterialDirections := True
  provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence := True
  nationalCommissionerAndProvinceInitiallyUnableToAgreeOnAppointment := True
  ministerMediatesIfNationalCommissionerAndProvinceCannotAgree := True
  provincialCommissionerResponsibleForProvincialPolicing := True
  provincialResponsibilitiesPrescribedByNationalLegislation := True
  provincialCommissionerSubjectToNationalCommissionerControl := True
  annualProvincialReportToLegislature := True
  reportCopySentToNationalCommissioner := True
  provincialExecutiveHasLostConfidence := False
  lossOfConfidenceProceedingsMayBeInstituted := False
  lossOfConfidenceProceedingsActuallyInstituted := False
  institutedProceedingsFollowNationalLegislation := False

theorem section207_initial_disagreement_requires_mediation :
    section207_mediated_provincial_appointment.compliant ∧
    section207_mediated_provincial_appointment.nationalCommissionerAndProvinceInitiallyUnableToAgreeOnAppointment ∧
    section207_mediated_provincial_appointment.ministerMediatesIfNationalCommissionerAndProvinceCannotAgree := by
  simp [PoliceCommissionerAppointment.compliant,
    section207_mediated_provincial_appointment]

/-- Section 209: intelligence services outside defence/police intelligence
divisions require presidential establishment under national legislation. -/
structure IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision : Prop
  establishedByPresident : Prop
  establishedInTermsOfNationalLegislation : Prop
  headAppointedByPresident : Prop
  presidentAssumesPoliticalResponsibilityForControlAndDirection : Prop
  cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection : Prop

/-- Sections 209(1)–(2): the establishment, presidential appointment of a
head, and political-responsibility route in subsection (1)–(2) apply to
intelligence services outside the defence-force and police-service
intelligence divisions. -/
def IntelligenceServiceEstablishment.valid
    (i : IntelligenceServiceEstablishment) : Prop :=
  i.notDefenceOrPoliceIntelligenceDivision →
    i.establishedByPresident ∧
    i.establishedInTermsOfNationalLegislation ∧
    i.headAppointedByPresident ∧
    ((i.presidentAssumesPoliticalResponsibilityForControlAndDirection ∧
      ¬ i.cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection) ∨
     (i.cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection ∧
      ¬ i.presidentAssumesPoliticalResponsibilityForControlAndDirection))

/-- The section 209(1) standalone-service establishment restrictions
do not apply to an intelligence division of the defence force or police
service; that division is not a separate service established under this
route. -/
def section209_existing_intelligence_division :
    IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision := False
  establishedByPresident := False
  establishedInTermsOfNationalLegislation := False
  headAppointedByPresident := False
  presidentAssumesPoliticalResponsibilityForControlAndDirection := False
  cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection := False

theorem section209_division_excluded_from_standalone_service_route :
    section209_existing_intelligence_division.valid := by
  simp [IntelligenceServiceEstablishment.valid,
    section209_existing_intelligence_division]

/-- For a standalone intelligence service, political responsibility is
assigned through exactly one of the two constitutional routes. -/
def section209_presidential_responsibility_route :
    IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision := True
  establishedByPresident := True
  establishedInTermsOfNationalLegislation := True
  headAppointedByPresident := True
  presidentAssumesPoliticalResponsibilityForControlAndDirection := True
  cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection := False

theorem section209_president_may_retain_political_responsibility :
    section209_presidential_responsibility_route.valid := by
  simp [IntelligenceServiceEstablishment.valid,
    section209_presidential_responsibility_route]

def section209_cabinet_designation_route :
    IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision := True
  establishedByPresident := True
  establishedInTermsOfNationalLegislation := True
  headAppointedByPresident := True
  presidentAssumesPoliticalResponsibilityForControlAndDirection := False
  cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection := True

theorem section209_president_may_designate_cabinet_member :
    section209_cabinet_designation_route.valid := by
  simp [IntelligenceServiceEstablishment.valid,
    section209_cabinet_designation_route]

def section209_invalid_both_responsibility_routes :
    IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision := True
  establishedByPresident := True
  establishedInTermsOfNationalLegislation := True
  headAppointedByPresident := True
  presidentAssumesPoliticalResponsibilityForControlAndDirection := True
  cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection := True

theorem section209_political_responsibility_routes_are_exclusive :
    ¬ section209_invalid_both_responsibility_routes.valid := by
  simp [IntelligenceServiceEstablishment.valid,
    section209_invalid_both_responsibility_routes]

def section209_invalid_no_responsibility_route :
    IntelligenceServiceEstablishment where
  notDefenceOrPoliceIntelligenceDivision := True
  establishedByPresident := True
  establishedInTermsOfNationalLegislation := True
  headAppointedByPresident := True
  presidentAssumesPoliticalResponsibilityForControlAndDirection := False
  cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection := False

theorem section209_political_responsibility_route_is_required :
    ¬ section209_invalid_no_responsibility_route.valid := by
  simp [IntelligenceServiceEstablishment.valid,
    section209_invalid_no_responsibility_route]

structure IntelligenceOversight where
  nationalLegislationRegulatesObjectsPowersAndFunctions : Prop
  nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions : Prop
  nationalLegislationProvidesForCoordinationOfAllIntelligenceServices : Prop
  nationalLegislationProvidesForCivilianMonitoring : Prop
  servicesCoordinated : Prop
  civilianInspectorAppointedByPresident : Prop
  inspectorApprovedByNationalAssemblyResolution : Prop
  inspectorVotesFor : Nat
  totalAssemblyMembers : Nat

def IntelligenceOversight.compliant
    (i : IntelligenceOversight) : Prop :=
  i.nationalLegislationRegulatesObjectsPowersAndFunctions ∧
  i.nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions ∧
  i.nationalLegislationProvidesForCoordinationOfAllIntelligenceServices ∧
  i.nationalLegislationProvidesForCivilianMonitoring ∧
  i.servicesCoordinated ∧ i.civilianInspectorAppointedByPresident ∧
  i.inspectorApprovedByNationalAssemblyResolution ∧
  0 < i.totalAssemblyMembers ∧
  i.inspectorVotesFor ≤ i.totalAssemblyMembers ∧
  i.inspectorVotesFor * 3 ≥ i.totalAssemblyMembers * 2


/-! ## Clause-level proof anchors: Sections 198–210 -/

/-- Section 198(1): all four governing principles and the paragraph
(a) purposes are cumulative; paragraph (b)'s citizen participation rule,
paragraph (c)'s legal-compliance rule and paragraph (d)'s two authorities
are projected separately. -/
theorem section198_governing_principles
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.principlesGovernNationalSecurityInRepublic ∧
    p.resolveOfSouthAfricansAsIndividuals ∧
    p.resolveOfSouthAfricansAsNation ∧
    p.resolveToLiveAsEquals ∧
    p.resolveToLiveInPeaceAndHarmony ∧
    p.resolveToBeFreeFromFearAndWant ∧
    p.resolveToSeekBetterLife ∧
    p.citizenArmedConflictParticipation.valid ∧
    p.compliesWithLawIncludingInternationalLaw ∧
    p.subjectToAuthorityOfParliament ∧
    p.subjectToAuthorityOfNationalExecutive := h

/-- Positive witness for the full Section 198 principle set. The citizen
does not participate in either conflict class; no exception is invented. -/
def section198_complete_national_security_principles :
    NationalSecurityPrinciples where
  principlesGovernNationalSecurityInRepublic := True
  resolveOfSouthAfricansAsIndividuals := True
  resolveOfSouthAfricansAsNation := True
  resolveToLiveAsEquals := True
  resolveToLiveInPeaceAndHarmony := True
  resolveToBeFreeFromFearAndWant := True
  resolveToSeekBetterLife := True
  citizenArmedConflictParticipation :=
    { isSouthAfricanCitizen := True
      participatesInNationalArmedConflict := False
      participatesInInternationalArmedConflict := False
      constitutionProvidesForNationalParticipation := False
      nationalLegislationProvidesForNationalParticipation := False
      constitutionProvidesForInternationalParticipation := False
      nationalLegislationProvidesForInternationalParticipation := False }
  compliesWithLawIncludingInternationalLaw := True
  subjectToAuthorityOfParliament := True
  subjectToAuthorityOfNationalExecutive := True

theorem section198_complete_national_security_principles_is_compliant :
    section198_complete_national_security_principles.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    CitizenArmedConflictParticipation.valid,
    section198_complete_national_security_principles]

/-- Section 198(1)(b): an unauthorised national armed-conflict participation
by a South African citizen violates the constitutional rule. -/
def section198_citizen_unauthorised_national_conflict :
    CitizenArmedConflictParticipation where
  isSouthAfricanCitizen := True
  participatesInNationalArmedConflict := True
  participatesInInternationalArmedConflict := False
  constitutionProvidesForNationalParticipation := False
  nationalLegislationProvidesForNationalParticipation := False
  constitutionProvidesForInternationalParticipation := False
  nationalLegislationProvidesForInternationalParticipation := False

theorem section198_citizen_national_conflict_requires_constitutional_or_legislative_provision :
    ¬ section198_citizen_unauthorised_national_conflict.valid := by
  simp [CitizenArmedConflictParticipation.valid,
    section198_citizen_unauthorised_national_conflict]

def section198_citizen_unauthorised_international_conflict :
    CitizenArmedConflictParticipation where
  isSouthAfricanCitizen := True
  participatesInNationalArmedConflict := False
  participatesInInternationalArmedConflict := True
  constitutionProvidesForNationalParticipation := False
  nationalLegislationProvidesForNationalParticipation := False
  constitutionProvidesForInternationalParticipation := False
  nationalLegislationProvidesForInternationalParticipation := False

theorem section198_citizen_international_conflict_requires_constitutional_or_legislative_provision :
    ¬ section198_citizen_unauthorised_international_conflict.valid := by
  simp [CitizenArmedConflictParticipation.valid,
    section198_citizen_unauthorised_international_conflict]

def section198_citizen_national_conflict_with_constitutional_provision :
    CitizenArmedConflictParticipation where
  isSouthAfricanCitizen := True
  participatesInNationalArmedConflict := True
  participatesInInternationalArmedConflict := False
  constitutionProvidesForNationalParticipation := True
  nationalLegislationProvidesForNationalParticipation := False
  constitutionProvidesForInternationalParticipation := False
  nationalLegislationProvidesForInternationalParticipation := False

theorem section198_constitutional_provision_is_a_permitted_national_route :
    section198_citizen_national_conflict_with_constitutional_provision.valid := by
  simp [CitizenArmedConflictParticipation.valid,
    section198_citizen_national_conflict_with_constitutional_provision]

def section198_citizen_international_conflict_with_national_law :
    CitizenArmedConflictParticipation where
  isSouthAfricanCitizen := True
  participatesInNationalArmedConflict := False
  participatesInInternationalArmedConflict := True
  constitutionProvidesForNationalParticipation := False
  nationalLegislationProvidesForNationalParticipation := False
  constitutionProvidesForInternationalParticipation := False
  nationalLegislationProvidesForInternationalParticipation := True

theorem section198_national_legislation_is_a_permitted_international_route :
    section198_citizen_international_conflict_with_national_law.valid := by
  simp [CitizenArmedConflictParticipation.valid,
    section198_citizen_international_conflict_with_national_law]

def section198_non_citizen_armed_conflict_boundary :
    CitizenArmedConflictParticipation where
  isSouthAfricanCitizen := False
  participatesInNationalArmedConflict := True
  participatesInInternationalArmedConflict := True
  constitutionProvidesForNationalParticipation := False
  nationalLegislationProvidesForNationalParticipation := False
  constitutionProvidesForInternationalParticipation := False
  nationalLegislationProvidesForInternationalParticipation := False

theorem section198_citizen_specific_preclusion_does_not_apply_to_non_citizen :
    section198_non_citizen_armed_conflict_boundary.valid := by
  simp [CitizenArmedConflictParticipation.valid,
    section198_non_citizen_armed_conflict_boundary]

def section198_omits_individual_resolve :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    resolveOfSouthAfricansAsIndividuals := False }

theorem section198_requires_individual_resolve :
    ¬ section198_omits_individual_resolve.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_individual_resolve,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_national_resolve :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    resolveOfSouthAfricansAsNation := False }

theorem section198_requires_national_resolve :
    ¬ section198_omits_national_resolve.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_national_resolve,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_equality :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    resolveToLiveAsEquals := False }

theorem section198_requires_equality :
    ¬ section198_omits_equality.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_equality,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_peace_and_harmony :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    resolveToLiveInPeaceAndHarmony := False }

theorem section198_requires_peace_and_harmony :
    ¬ section198_omits_peace_and_harmony.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_peace_and_harmony,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_freedom_from_fear_and_want :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    resolveToBeFreeFromFearAndWant := False }

theorem section198_requires_freedom_from_fear_and_want :
    ¬ section198_omits_freedom_from_fear_and_want.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_freedom_from_fear_and_want,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_better_life :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    resolveToSeekBetterLife := False }

theorem section198_requires_better_life :
    ¬ section198_omits_better_life.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_better_life,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_international_law :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    compliesWithLawIncludingInternationalLaw := False }

theorem section198_requires_compliance_with_international_law :
    ¬ section198_omits_international_law.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_international_law,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_parliamentary_authority :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    subjectToAuthorityOfParliament := False }

theorem section198_requires_parliamentary_authority :
    ¬ section198_omits_parliamentary_authority.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_parliamentary_authority,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_national_executive_authority :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    subjectToAuthorityOfNationalExecutive := False }

theorem section198_requires_national_executive_authority :
    ¬ section198_omits_national_executive_authority.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_national_executive_authority,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

def section198_omits_national_security_scope :
    NationalSecurityPrinciples :=
  { section198_complete_national_security_principles with
    principlesGovernNationalSecurityInRepublic := False }

theorem section198_principles_govern_national_security_in_republic :
    ¬ section198_omits_national_security_scope.compliant := by
  simp [NationalSecurityPrinciples.compliant,
    section198_omits_national_security_scope,
    section198_complete_national_security_principles,
    CitizenArmedConflictParticipation.valid]

/-- Paragraphs (a)–(d) remain separate from external instruments. The
exception in paragraph (b) is represented only as the Constitution or
national-legislation route printed in the constitutional text. -/
theorem section198_b_citizen_armed_conflict_rule
    (r : CitizenArmedConflictParticipation) (h : r.valid) :
    r.isSouthAfricanCitizen →
      ((¬ r.participatesInNationalArmedConflict ∨
          r.constitutionProvidesForNationalParticipation ∨
          r.nationalLegislationProvidesForNationalParticipation) ∧
        (¬ r.participatesInInternationalArmedConflict ∨
          r.constitutionProvidesForInternationalParticipation ∨
          r.nationalLegislationProvidesForInternationalParticipation)) := h

theorem section198_c_international_law_compliance
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.compliesWithLawIncludingInternationalLaw := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hLaw, _, _⟩
  exact hLaw

theorem section198_d_authority_of_parliament_and_national_executive
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.subjectToAuthorityOfParliament ∧
      p.subjectToAuthorityOfNationalExecutive := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hParliament, hExecutive⟩
  exact ⟨hParliament, hExecutive⟩


/-- Section 199(1): the security services comprise the three constitutional
service classes represented by the model. -/
theorem section199_three_service_classes :
    section199ServiceClasses.length = 3 := by
  exact section199_has_three_security_service_classes


/-- Section 200(1): the defence force must be structured and managed as a
disciplined military force. -/
theorem section11_clause_200_1_source_proof
    (d : DefenceForceMandate) (h : d.compliant) :
    d.disciplinedMilitaryForce := h.1

/-- Section 200(2): the primary object is defence and protection of the
Republic, its territorial integrity and people, in accordance with the
Constitution and international-law principles governing use of force. -/
theorem section11_clause_200_2_source_proof
    (d : DefenceForceMandate) (h : d.compliant) :
    d.defendsAndProtectsRepublicTerritorialIntegrityAndPeople ∧
    d.conformsToConstitutionAndInternationalLawOnUseOfForce :=
  ⟨h.2.1, h.2.2⟩

/-- Section 201(1): a Cabinet member must be responsible for defence. -/
theorem section11_clause_201_1_source_proof
    (r : DefencePoliticalResponsibility)
    (h : r.cabinetMemberResponsibleForDefence) :
    r.cabinetMemberResponsibleForDefence := h

/-- A valid section 201 employment has presidential authorisation and one
of the three constitutionally enumerated purposes. -/
theorem section11_clause_201_2_source_proof
    (d : DefenceDeployment) (h : d.valid) :
    d.authorisedByPresident ∧
      (d.purpose = .cooperationWithPolice ∨
       d.purpose = .defenceOfRepublic ∨
       d.purpose = .fulfilInternationalObligation) := by
  constructor
  · exact h.1
  · cases d.purpose <;> simp

/-- Section 201(2)(a): cooperation with the police service is an enumerated
purpose for which the President may authorise employment. -/
def section201_cooperation_with_police_witness : DefenceDeployment where
  authorisedByPresident := True
  purpose := .cooperationWithPolice
  parliamentInformedPromptlyAndInAppropriateDetail := True
  reasonsForDeploymentReported := True
  placesOfDeploymentReported := True
  numberOfPeopleInvolvedReported := True
  expectedDeploymentPeriodReported := True
  parliamentNotSittingFirstSevenDays := False
  oversightCommitteeInformedIfParliamentNotSitting := False

theorem section11_clause_201_2_1_source_proof :
    section201_cooperation_with_police_witness.valid := by
  simp [DefenceDeployment.valid, section201_cooperation_with_police_witness]

/-- Section 201(2)(b): defence of the Republic is an enumerated purpose. -/
def section201_defence_of_republic_witness : DefenceDeployment where
  authorisedByPresident := True
  purpose := .defenceOfRepublic
  parliamentInformedPromptlyAndInAppropriateDetail := True
  reasonsForDeploymentReported := True
  placesOfDeploymentReported := True
  numberOfPeopleInvolvedReported := True
  expectedDeploymentPeriodReported := True
  parliamentNotSittingFirstSevenDays := False
  oversightCommitteeInformedIfParliamentNotSitting := False

theorem section11_clause_201_2_2_source_proof :
    section201_defence_of_republic_witness.valid := by
  simp [DefenceDeployment.valid, section201_defence_of_republic_witness]

/-- Section 201(2)(c): fulfilment of an international obligation is the third
enumerated purpose. -/
def section201_international_obligation_witness : DefenceDeployment where
  authorisedByPresident := True
  purpose := .fulfilInternationalObligation
  parliamentInformedPromptlyAndInAppropriateDetail := True
  reasonsForDeploymentReported := True
  placesOfDeploymentReported := True
  numberOfPeopleInvolvedReported := True
  expectedDeploymentPeriodReported := True
  parliamentNotSittingFirstSevenDays := False
  oversightCommitteeInformedIfParliamentNotSitting := False

theorem section11_clause_201_2_3_source_proof :
    section201_international_obligation_witness.valid := by
  simp [DefenceDeployment.valid, section201_international_obligation_witness]

/-- Section 201(3): the President must promptly inform Parliament in
appropriate detail and provide all four listed particulars. -/
theorem section11_clause_201_3_source_proof
    (d : DefenceDeployment) (h : d.valid) :
    d.parliamentInformedPromptlyAndInAppropriateDetail ∧
    d.reasonsForDeploymentReported ∧ d.placesOfDeploymentReported ∧
    d.numberOfPeopleInvolvedReported ∧ d.expectedDeploymentPeriodReported := by
  rcases h with ⟨_, hInfo, hReasons, hPlaces, hPeople, hPeriod, _⟩
  exact ⟨hInfo, hReasons, hPlaces, hPeople, hPeriod⟩

theorem section11_clause_201_3_1_source_proof
    (d : DefenceDeployment) (h : d.valid) :
    d.reasonsForDeploymentReported := h.2.2.1

theorem section11_clause_201_3_2_source_proof
    (d : DefenceDeployment) (h : d.valid) :
    d.placesOfDeploymentReported := h.2.2.2.1

theorem section11_clause_201_3_3_source_proof
    (d : DefenceDeployment) (h : d.valid) :
    d.numberOfPeopleInvolvedReported := h.2.2.2.2.1

theorem section11_clause_201_3_4_source_proof
    (d : DefenceDeployment) (h : d.valid) :
    d.expectedDeploymentPeriodReported := h.2.2.2.2.2.1

/-- Section 201(4): when Parliament does not sit during the first seven days
after employment, the President must provide the subsection (3)
information to the appropriate oversight committee. -/
theorem section11_clause_201_4_source_proof
    (d : DefenceDeployment) (h : d.valid) :
    d.parliamentNotSittingFirstSevenDays →
      d.oversightCommitteeInformedIfParliamentNotSitting := h.2.2.2.2.2.2



/-! ## Clause-level source proofs: Sections 198–199

These projections are deliberately conditional: they establish exactly what
follows from a compliant constitutional model, without asserting that any
real-world institution or person has in fact complied.
-/

/-- Section 198(1): the listed principles govern national security in the Republic. -/
theorem section11_clause_198_1_source_proof
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.principlesGovernNationalSecurityInRepublic := h.1

/-- Section 198(1)(a): both individual and national resolve, equality, peace
and harmony, freedom from fear and want, and the pursuit of a better life. -/
theorem section11_clause_198_1_1_source_proof
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.resolveOfSouthAfricansAsIndividuals ∧
    p.resolveOfSouthAfricansAsNation ∧
    p.resolveToLiveAsEquals ∧
    p.resolveToLiveInPeaceAndHarmony ∧
    p.resolveToBeFreeFromFearAndWant ∧
    p.resolveToSeekBetterLife := by
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1,
    h.2.2.2.2.2.1, h.2.2.2.2.2.2.1⟩

/-- Section 198(1)(b): citizen participation in either national or
international armed conflict requires a constitutional or national-law route. -/
theorem section11_clause_198_1_2_source_proof
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.citizenArmedConflictParticipation.valid := h.2.2.2.2.2.2.2.1

/-- Section 198(1)(c): national security remains subject to law, including
international law. -/
theorem section11_clause_198_1_3_source_proof
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.compliesWithLawIncludingInternationalLaw := h.2.2.2.2.2.2.2.2.1

/-- Section 198(1)(d): national security is subject to Parliament and the
national executive. -/
theorem section11_clause_198_1_4_source_proof
    (p : NationalSecurityPrinciples) (h : p.compliant) :
    p.subjectToAuthorityOfParliament ∧ p.subjectToAuthorityOfNationalExecutive :=
  ⟨h.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2⟩

/-- Section 199(1): one defence force, one police service and intelligence
services established in terms of the Constitution. -/
theorem section11_clause_199_1_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.defenceForceCount = 1 ∧ s.policeServiceCount = 1 ∧
    s.intelligenceServicesEstablishedInTermsOfConstitution := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hDefence, hPolice, hIntelligence, _, _, _⟩
  exact ⟨hDefence, hPolice, hIntelligence⟩

/-- Section 199(2): the defence force is the only lawful military force. -/
theorem section11_clause_199_2_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.singleLawfulDefenceForce := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hSingle, _, _, _, _, _, _⟩
  exact hSingle

/-- Section 199(3): other armed organisations or services may be established
only in terms of national legislation. -/
theorem section11_clause_199_3_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.otherArmedOrganisationsEstablishedOnlyByNationalLegislation := by
  rcases h with ⟨_, _, _, _, hOther, _, _, _, _, _, _, _, _, _, _⟩
  exact hOther

/-- Section 199(4): the security services must be structured and regulated
by national legislation. -/
theorem section11_clause_199_4_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.structuredAndRegulatedByNationalLegislation := h.1

/-- Section 199(5): security services must act, teach and require lawful
conduct, including compliance with customary international law and binding
international agreements. -/
theorem section11_clause_199_5_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.actsInAccordanceWithConstitutionAndLawIncludingInternationalLaw ∧
    s.compliesWithCustomaryInternationalLawAndBindingAgreements ∧
    s.teachesAndRequiresMembersToActInAccordanceWithConstitutionAndLaw := by
  rcases h with ⟨_, hAct, hCustomary, hTeach, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hAct, hCustomary, hTeach⟩

/-- Section 199(6): no member of a security service may obey a manifestly
illegal order. -/
theorem section11_clause_199_6_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.membersDoNotObeyManifestlyIllegalOrders := by
  rcases h with ⟨_, _, _, _, _, hIllegal, _, _, _, _, _, _, _, _, _⟩
  exact hIllegal

/-- Section 199(7)(a): security services and their members may not prejudice
a constitutionally legitimate political-party interest. -/
theorem section11_clause_199_7_1_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.doesNotPrejudiceLegitimatePartyInterests := by
  rcases h with ⟨_, _, _, _, _, _, hPrejudice, _, _, _, _, _, _, _, _⟩
  exact hPrejudice

/-- Section 199(7)(b): security services and their members may not further
a political-party interest in a partisan manner. -/
theorem section11_clause_199_7_2_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.doesNotPartisanlyFurtherPartyInterests := by
  rcases h with ⟨_, _, _, _, _, _, _, hPartisan, _, _, _, _, _, _, _⟩
  exact hPartisan


/-- Section 199(7): both political-partisanship prohibitions apply to the
security services and their members in the performance of their functions. -/
theorem section11_clause_199_7_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.doesNotPrejudiceLegitimatePartyInterests ∧
    s.doesNotPartisanlyFurtherPartyInterests :=
  ⟨section11_clause_199_7_1_source_proof s h,
    section11_clause_199_7_2_source_proof s h⟩

/-- Section 199(8): multi-party parliamentary committees oversee all security
services, with the manner fixed by legislation or Parliament's rules/orders. -/
theorem section11_clause_199_8_source_proof
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.multiPartyParliamentaryOversight ∧
    s.oversightByMultiPartyParliamentaryCommittees ∧
    s.oversightMannerDeterminedByNationalLegislationOrParliamentaryRules := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hOversight, hCommittees, hManner⟩
  exact ⟨hOversight, hCommittees, hManner⟩


/-- Section 199(2)–(8): lawful structure, constitutional conduct, the
prohibition on manifestly illegal orders, political neutrality and oversight. -/
theorem section199_security_service_conduct
    (s : SecurityServiceConduct) (h : s.compliant) :
    s.structuredAndRegulatedByNationalLegislation ∧
    s.actsInAccordanceWithConstitutionAndLawIncludingInternationalLaw ∧
    s.compliesWithCustomaryInternationalLawAndBindingAgreements ∧
    s.teachesAndRequiresMembersToActInAccordanceWithConstitutionAndLaw ∧
    s.otherArmedOrganisationsEstablishedOnlyByNationalLegislation ∧
    s.membersDoNotObeyManifestlyIllegalOrders ∧
    s.doesNotPrejudiceLegitimatePartyInterests ∧
    s.doesNotPartisanlyFurtherPartyInterests ∧
    s.singleLawfulDefenceForce ∧
    s.defenceForceCount = 1 ∧
    s.policeServiceCount = 1 ∧
    s.intelligenceServicesEstablishedInTermsOfConstitution ∧
    s.multiPartyParliamentaryOversight ∧
    s.oversightByMultiPartyParliamentaryCommittees ∧
    s.oversightMannerDeterminedByNationalLegislationOrParliamentaryRules := h

/-- Section 200: the disciplined-force requirement and the primary
defence/protection object, bounded by the Constitution and international
law principles governing the use of force. -/
theorem section200_defence_mandate
    (d : DefenceForceMandate) (h : d.compliant) :
    d.disciplinedMilitaryForce ∧
    d.defendsAndProtectsRepublicTerritorialIntegrityAndPeople ∧
    d.conformsToConstitutionAndInternationalLawOnUseOfForce := h

/-- Section 204: a civilian defence secretariat is established by national
legislation and functions under the responsible Cabinet member. -/
theorem section204_defence_civilian_secretariat
    (s : DefenceCivilianSecretariat) (h : s.compliant) :
    s.establishedByNationalLegislation ∧
    s.functionsUnderDirectionOfResponsibleCabinetMember := h

/-- Section 201(1): Cabinet-level political responsibility for defence. -/
theorem section201_cabinet_responsibility
    (r : DefencePoliticalResponsibility)
    (h : r.cabinetMemberResponsibleForDefence) :
    r.cabinetMemberResponsibleForDefence := h

/-- Section 201(2)–(4): presidential authority is confined to the three
enumerated deployment purposes; Parliament must always be informed, and the
oversight committee is additionally informed when Parliament does not sit
during the first seven days. -/
theorem section201_deployment_authority_and_reporting
    (d : DefenceDeployment) (h : d.valid) :
    d.authorisedByPresident ∧
    d.parliamentInformedPromptlyAndInAppropriateDetail ∧
    d.reasonsForDeploymentReported ∧ d.placesOfDeploymentReported ∧
    d.numberOfPeopleInvolvedReported ∧ d.expectedDeploymentPeriodReported ∧
    (d.parliamentNotSittingFirstSevenDays →
      d.oversightCommitteeInformedIfParliamentNotSitting) := h

/-- Section 202: presidential command and appointment of Military Command,
with operational command subject to the responsible Cabinet member's
directions under presidential authority. -/
theorem section202_defence_command
    (c : DefenceCommand) (h : c.valid) :
    c.presidentIsCommanderInChief ∧ c.presidentAppointsMilitaryCommand ∧
    c.commandExercisedUnderDefenceCabinetMemberDirections ∧
    c.commandUnderAuthorityOfPresident := h


/-! ## Clause-level source proofs: Sections 202–203 -/

/-- Section 202(1): the President is Commander-in-Chief and appoints the
Military Command of the defence force. -/
theorem section11_clause_202_1_source_proof
    (c : DefenceCommand) (h : c.valid) :
    c.presidentIsCommanderInChief ∧ c.presidentAppointsMilitaryCommand :=
  ⟨h.1, h.2.1⟩

/-- Section 202(2): command is exercised in accordance with the responsible
Cabinet member's directions and under presidential authority. -/
theorem section11_clause_202_2_source_proof
    (c : DefenceCommand) (h : c.valid) :
    c.commandExercisedUnderDefenceCabinetMemberDirections ∧
    c.commandUnderAuthorityOfPresident :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- Section 203(1): the President may declare a state of national defence
and must promptly inform Parliament in appropriate detail of the reasons,
places of employment and number of people involved. -/
theorem section11_clause_203_1_source_proof
    (d : NationalDefenceDeclaration) (h : d.valid) :
    d.declaredByPresident ∧
    d.parliamentInformedPromptlyAndInAppropriateDetail ∧
    d.reasonsForDeclarationReported ∧ d.placesOfEmploymentReported ∧
    d.numberOfPeopleInvolvedReported :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩

theorem section11_clause_203_1_1_source_proof
    (d : NationalDefenceDeclaration) (h : d.valid) :
    d.reasonsForDeclarationReported := h.2.2.1

theorem section11_clause_203_1_2_source_proof
    (d : NationalDefenceDeclaration) (h : d.valid) :
    d.placesOfEmploymentReported := h.2.2.2.1

theorem section11_clause_203_1_3_source_proof
    (d : NationalDefenceDeclaration) (h : d.valid) :
    d.numberOfPeopleInvolvedReported := h.2.2.2.2.1

/-- Section 203(2): if Parliament is not sitting at declaration, it must be
summoned to an extraordinary sitting within seven days. -/
theorem section11_clause_203_2_source_proof
    (d : NationalDefenceDeclaration) (h : d.valid) :
    d.parliamentNotSittingAtDeclaration →
      d.parliamentSummonedWithinSevenDaysIfNotSitting := h.2.2.2.2.2.1

/-- Section 203(3): approval within seven days prevents lapse; absent that
approval, the declaration lapses. -/
theorem section11_clause_203_3_source_proof
    (d : NationalDefenceDeclaration) (h : d.valid) :
    (d.parliamentApprovalWithinSevenDays ∨ d.declarationHasLapsed) ∧
    (d.declarationHasLapsed ↔ ¬ d.parliamentApprovalWithinSevenDays) :=
  ⟨h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

/-- Section 203: a national-defence declaration requires prompt and detailed
Parliamentary notification, conditional extraordinary sitting, and approval
within seven days to avoid lapse. -/
theorem section203_national_defence_declaration
    (d : NationalDefenceDeclaration) (h : d.valid) :
    d.declaredByPresident ∧
    d.parliamentInformedPromptlyAndInAppropriateDetail ∧
    d.reasonsForDeclarationReported ∧ d.placesOfEmploymentReported ∧
    d.numberOfPeopleInvolvedReported ∧
    (d.parliamentNotSittingAtDeclaration →
      d.parliamentSummonedWithinSevenDaysIfNotSitting) ∧
    (d.parliamentApprovalWithinSevenDays ∨ d.declarationHasLapsed) ∧
    (d.declarationHasLapsed ↔ ¬ d.parliamentApprovalWithinSevenDays) := h

/-- A state of national defence that is not approved by Parliament
within seven days lapses; the model allows that completed lifecycle state. -/
def section203_unapproved_declaration_lapses : NationalDefenceDeclaration where
  declaredByPresident := True
  parliamentInformedPromptlyAndInAppropriateDetail := True
  reasonsForDeclarationReported := True
  placesOfEmploymentReported := True
  numberOfPeopleInvolvedReported := True
  parliamentNotSittingAtDeclaration := True
  parliamentSummonedWithinSevenDaysIfNotSitting := True
  parliamentApprovalWithinSevenDays := False
  declarationHasLapsed := True

theorem section203_nonapproval_causes_lapse :
    section203_unapproved_declaration_lapses.valid ∧
    ¬ section203_unapproved_declaration_lapses.parliamentApprovalWithinSevenDays ∧
    section203_unapproved_declaration_lapses.declarationHasLapsed := by
  simp [NationalDefenceDeclaration.valid,
    section203_unapproved_declaration_lapses]

/-- Section 205: the four police-service objects are separately enumerated. -/
theorem section205_four_police_objects :
    section205PoliceObjects.length = 4 := by
  exact section205_has_four_police_objects

/-- Section 205: the police-service structure, statutory powers and
provincial requirements are represented as cumulative framework elements. -/
theorem section205_police_framework
    (p : PoliceServiceFramework) (h : p.valid) :
    p.functionsInNationalProvincialAndWhereAppropriateLocalSpheres ∧
    p.powersAndFunctionsEstablishedByNationalLegislation ∧
    p.legislationEnablesEffectiveDischargeOfResponsibilities ∧
    p.provincialRequirementsTakenIntoAccount := h

/-- Section 206(1)–(2): national policy is made by the responsible Cabinet
member after provincial consultation and consideration of provincial needs. -/
theorem section206_national_policing_policy
    (p : NationalPolicingPolicy) (h : p.valid) :
    p.cabinetMemberResponsibleForPolicing ∧
    p.determinesNationalPolicingPolicy ∧ p.consultsProvincialGovernments ∧
    p.considersProvincialNeedsAndPrioritiesDeterminedByExecutives := by
  rcases h with ⟨hCabinet, hPolicy, hConsultation, hNeeds, _, _⟩
  exact ⟨hCabinet, hPolicy, hConsultation, hNeeds⟩

/-- Section 206(3)–(9): provincial oversight, complaints, municipal-police
framework, coordination and legislative accountability. -/
theorem section206_provincial_police_oversight
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provinceEntitledToMonitorPoliceConduct ∧
    p.provinceEntitledToOverseeEffectivenessAndEfficiency ∧
    p.provinceEntitledToPromotePoliceCommunityRelations ∧
    p.provinceEntitledToAssessVisiblePolicing ∧
    p.provinceEntitledToLiaiseOnProvincialCrimeAndPolicing ∧
    (p.mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown ∨
      p.mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown) ∧
    (p.investigationActuallyUsed →
      p.mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown) ∧
    (p.commissionOfInquiryActuallyAppointed →
      p.mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown) ∧
    p.mustMakeRecommendationsToCabinetMember ∧
    p.independentComplaintsBodyEstablishedByNationalLegislation ∧
    (p.complaintLodgedByProvincialExecutive →
      p.complaintConcernsAllegedPoliceMisconductOrOffence ∧
      p.independentComplaintsBodyInvestigatesProvincialComplaint) ∧
    p.nationalLawProvidesMunicipalPoliceServiceFramework ∧
    p.intergovernmentalPoliceCoordinationCommitteeEstablished ∧
    p.provincialLegislatureMayRequireCommissionerToAppear ∧
    (p.provincialLegislatureActuallyRequiresCommissionerToAppear →
      p.provincialLegislatureMayRequireCommissionerToAppear) := h

/-- Provincial oversight entitlements and discretionary powers do not
require the province to exercise every available oversight function. -/
def section206_entitlements_without_exercise : ProvincialPoliceOversight where
  provinceEntitledToMonitorPoliceConduct := True
  provinceEntitledToOverseeEffectivenessAndEfficiency := True
  provinceEntitledToPromotePoliceCommunityRelations := True
  provinceEntitledToAssessVisiblePolicing := True
  provinceEntitledToLiaiseOnProvincialCrimeAndPolicing := True
  mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown := True
  mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown := True
  investigationActuallyUsed := False
  commissionOfInquiryActuallyAppointed := False
  mustMakeRecommendationsToCabinetMember := True
  complaintLodgedByProvincialExecutive := False
  complaintConcernsAllegedPoliceMisconductOrOffence := False
  independentComplaintsBodyEstablishedByNationalLegislation := True
  independentComplaintsBodyInvestigatesProvincialComplaint := False
  nationalLawProvidesMunicipalPoliceServiceFramework := True
  intergovernmentalPoliceCoordinationCommitteeEstablished := True
  provincialLegislatureMayRequireCommissionerToAppear := True
  provincialLegislatureActuallyRequiresCommissionerToAppear := False

theorem section206_oversight_powers_are_not_compulsory_exercises :
    section206_entitlements_without_exercise.compliant ∧
    ¬ section206_entitlements_without_exercise.investigationActuallyUsed ∧
    ¬ section206_entitlements_without_exercise.commissionOfInquiryActuallyAppointed ∧
    ¬ section206_entitlements_without_exercise.provincialLegislatureActuallyRequiresCommissionerToAppear ∧
    ¬ section206_entitlements_without_exercise.complaintLodgedByProvincialExecutive ∧
    ¬ section206_entitlements_without_exercise.independentComplaintsBodyInvestigatesProvincialComplaint := by
  simp [ProvincialPoliceOversight.compliant,
    section206_entitlements_without_exercise]

/-- Section 206(5)(a) permits either investigation or a commission of
inquiry. A province need not possess or exercise both routes in order to
satisfy this alternative authorisation. -/
def section206_investigation_route_without_commission :
    ProvincialPoliceOversight where
  provinceEntitledToMonitorPoliceConduct := True
  provinceEntitledToOverseeEffectivenessAndEfficiency := True
  provinceEntitledToPromotePoliceCommunityRelations := True
  provinceEntitledToAssessVisiblePolicing := True
  provinceEntitledToLiaiseOnProvincialCrimeAndPolicing := True
  mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown := True
  mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown := False
  investigationActuallyUsed := False
  commissionOfInquiryActuallyAppointed := False
  mustMakeRecommendationsToCabinetMember := True
  complaintLodgedByProvincialExecutive := False
  complaintConcernsAllegedPoliceMisconductOrOffence := False
  independentComplaintsBodyEstablishedByNationalLegislation := True
  independentComplaintsBodyInvestigatesProvincialComplaint := False
  nationalLawProvidesMunicipalPoliceServiceFramework := True
  intergovernmentalPoliceCoordinationCommitteeEstablished := True
  provincialLegislatureMayRequireCommissionerToAppear := True
  provincialLegislatureActuallyRequiresCommissionerToAppear := False

theorem section206_either_investigation_route_is_sufficient :
    section206_investigation_route_without_commission.compliant ∧
    ¬ section206_investigation_route_without_commission.mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown := by
  simp [ProvincialPoliceOversight.compliant,
    section206_investigation_route_without_commission]


/-- A complaint outside the subsection (6) subject matter cannot trigger
the constitutionally specified independent-body duty. -/
def section206_invalid_complaint_outside_subject_matter :
    ProvincialPoliceOversight where
  provinceEntitledToMonitorPoliceConduct := True
  provinceEntitledToOverseeEffectivenessAndEfficiency := True
  provinceEntitledToPromotePoliceCommunityRelations := True
  provinceEntitledToAssessVisiblePolicing := True
  provinceEntitledToLiaiseOnProvincialCrimeAndPolicing := True
  mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown := True
  mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown := False
  investigationActuallyUsed := False
  commissionOfInquiryActuallyAppointed := False
  mustMakeRecommendationsToCabinetMember := True
  complaintLodgedByProvincialExecutive := True
  complaintConcernsAllegedPoliceMisconductOrOffence := False
  independentComplaintsBodyEstablishedByNationalLegislation := True
  independentComplaintsBodyInvestigatesProvincialComplaint := True
  nationalLawProvidesMunicipalPoliceServiceFramework := True
  intergovernmentalPoliceCoordinationCommitteeEstablished := True
  provincialLegislatureMayRequireCommissionerToAppear := True
  provincialLegislatureActuallyRequiresCommissionerToAppear := False

theorem section206_complaint_must_concern_misconduct_or_offence :
    ¬ section206_invalid_complaint_outside_subject_matter.compliant := by
  simp [ProvincialPoliceOversight.compliant,
    section206_invalid_complaint_outside_subject_matter]

def section206_invalid_unauthorised_legislative_appearance :
    ProvincialPoliceOversight where
  provinceEntitledToMonitorPoliceConduct := True
  provinceEntitledToOverseeEffectivenessAndEfficiency := True
  provinceEntitledToPromotePoliceCommunityRelations := True
  provinceEntitledToAssessVisiblePolicing := True
  provinceEntitledToLiaiseOnProvincialCrimeAndPolicing := True
  mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown := True
  mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown := False
  investigationActuallyUsed := False
  commissionOfInquiryActuallyAppointed := False
  mustMakeRecommendationsToCabinetMember := True
  complaintLodgedByProvincialExecutive := False
  complaintConcernsAllegedPoliceMisconductOrOffence := False
  independentComplaintsBodyEstablishedByNationalLegislation := True
  independentComplaintsBodyInvestigatesProvincialComplaint := False
  nationalLawProvidesMunicipalPoliceServiceFramework := True
  intergovernmentalPoliceCoordinationCommitteeEstablished := True
  provincialLegislatureMayRequireCommissionerToAppear := False
  provincialLegislatureActuallyRequiresCommissionerToAppear := True

theorem section206_actual_appearance_requires_constitutional_power :
    ¬ section206_invalid_unauthorised_legislative_appearance.compliant := by
  simp [ProvincialPoliceOversight.compliant,
    section206_invalid_unauthorised_legislative_appearance]


/-- Once a provincial executive lodges the complaint contemplated by
section 206(6), the independent body must investigate it. -/
theorem section206_complaint_triggers_investigation
    (p : ProvincialPoliceOversight) (h : p.compliant)
    (hComplaint : p.complaintLodgedByProvincialExecutive) :
    p.independentComplaintsBodyEstablishedByNationalLegislation ∧
    p.complaintConcernsAllegedPoliceMisconductOrOffence ∧
    p.independentComplaintsBodyInvestigatesProvincialComplaint :=
  by
    rcases h with ⟨_, _, _, _, _, _, _, _, _, hEstablished, hComplaintRule, _, _, _, _⟩
    exact ⟨hEstablished, (hComplaintRule hComplaint).1,
      (hComplaintRule hComplaint).2⟩


/-! ## Clause-level source proofs: Sections 205–206 -/

/-- Section 205(1): the national police service must function in the national,
provincial and, where appropriate, local spheres. -/
theorem section11_clause_205_1_source_proof
    (p : PoliceServiceFramework) (h : p.valid) :
    p.functionsInNationalProvincialAndWhereAppropriateLocalSpheres := h.1

/-- Section 205(2): national legislation must establish police powers and
functions, enable effective discharge of responsibilities and take
provincial requirements into account. -/
theorem section11_clause_205_2_source_proof
    (p : PoliceServiceFramework) (h : p.valid) :
    p.powersAndFunctionsEstablishedByNationalLegislation ∧
    p.legislationEnablesEffectiveDischargeOfResponsibilities ∧
    p.provincialRequirementsTakenIntoAccount :=
  ⟨h.2.1, h.2.2.1, h.2.2.2⟩

/-- The exact four police-service objects listed in section 205(3). -/
theorem section205_police_objects_exact :
    section205PoliceObjects =
      [.preventCombatAndInvestigateCrime, .maintainPublicOrder,
       .protectInhabitantsAndProperty, .upholdAndEnforceLaw] := rfl

theorem section11_clause_205_3_source_proof :
    section205PoliceObjects =
      [.preventCombatAndInvestigateCrime, .maintainPublicOrder,
       .protectInhabitantsAndProperty, .upholdAndEnforceLaw] :=
  section205_police_objects_exact

/-- Section 206(1): the responsible Cabinet member determines national
policing policy after provincial consultation and consideration of the
needs and priorities determined by provincial executives. -/
theorem section11_clause_206_1_source_proof
    (p : NationalPolicingPolicy) (h : p.valid) :
    p.cabinetMemberResponsibleForPolicing ∧
    p.determinesNationalPolicingPolicy ∧ p.consultsProvincialGovernments ∧
    p.considersProvincialNeedsAndPrioritiesDeterminedByExecutives :=
  section206_national_policing_policy p h

/-- Section 206(2): differentiation is permitted, not compulsory; where
different policies are actually provided, the model requires the permission
and the needs-and-priorities consideration. -/
theorem section11_clause_206_2_source_proof
    (p : NationalPolicingPolicy) (h : p.valid) :
    p.mayProvideDifferentPoliciesForDifferentProvinces ∧
    (p.differentPoliciesActuallyProvided →
      p.considersProvincialNeedsAndPrioritiesDeterminedByExecutives) := by
  rcases h with ⟨_, _, _, hNeeds, hPermission, hDifferentiation⟩
  exact ⟨hPermission, hDifferentiation⟩

/-- Section 206(3): provinces have all five enumerated oversight entitlements. -/
theorem section11_clause_206_3_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provinceEntitledToMonitorPoliceConduct ∧
    p.provinceEntitledToOverseeEffectivenessAndEfficiency ∧
    p.provinceEntitledToPromotePoliceCommunityRelations ∧
    p.provinceEntitledToAssessVisiblePolicing ∧
    p.provinceEntitledToLiaiseOnProvincialCrimeAndPolicing := by
  rcases h with ⟨h1, h2, h3, h4, h5, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨h1, h2, h3, h4, h5⟩

theorem section11_clause_206_3_1_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provinceEntitledToMonitorPoliceConduct := h.1

theorem section11_clause_206_3_2_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provinceEntitledToOverseeEffectivenessAndEfficiency := h.2.1

theorem section11_clause_206_3_3_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provinceEntitledToPromotePoliceCommunityRelations := h.2.2.1

theorem section11_clause_206_3_4_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provinceEntitledToAssessVisiblePolicing := h.2.2.2.1

theorem section11_clause_206_3_5_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provinceEntitledToLiaiseOnProvincialCrimeAndPolicing := h.2.2.2.2.1

/-- Section 206(4): provincial executive responsibility is limited to
functions vested by this Chapter, assigned by national legislation or
allocated in national policing policy. -/
theorem section11_clause_206_4_source_proof
    (p : ProvincialExecutivePolicingFunctions)
    (h : p.valid) :
    p.functionsVestedByChapter11 ∨
    p.functionsAssignedByNationalLegislation ∨
    p.functionsAllocatedByNationalPolicingPolicy := h

def section206_vested_function_witness : ProvincialExecutivePolicingFunctions where
  functionsVestedByChapter11 := True
  functionsAssignedByNationalLegislation := False
  functionsAllocatedByNationalPolicingPolicy := False

theorem section11_clause_206_4_1_source_proof :
    section206_vested_function_witness.valid := Or.inl True.intro

def section206_legislatively_assigned_function_witness : ProvincialExecutivePolicingFunctions where
  functionsVestedByChapter11 := False
  functionsAssignedByNationalLegislation := True
  functionsAllocatedByNationalPolicingPolicy := False

theorem section11_clause_206_4_2_source_proof :
    section206_legislatively_assigned_function_witness.valid := Or.inr (Or.inl True.intro)

def section206_policy_allocated_function_witness : ProvincialExecutivePolicingFunctions where
  functionsVestedByChapter11 := False
  functionsAssignedByNationalLegislation := False
  functionsAllocatedByNationalPolicingPolicy := True

theorem section11_clause_206_4_3_source_proof :
    section206_policy_allocated_function_witness.valid := Or.inr (Or.inr True.intro)

/-- Section 206(5): the province may use either specified investigation
route and must make recommendations to the responsible Cabinet member. -/
theorem section11_clause_206_5_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    (p.mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown ∨
      p.mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown) ∧
    p.mustMakeRecommendationsToCabinetMember := by
  rcases h with ⟨_, _, _, _, _, hRoutes, _, _, hRecommendations, _, _, _, _, _, _⟩
  exact ⟨hRoutes, hRecommendations⟩

theorem section11_clause_206_5_1_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.mayInvestigatePoliceInefficiencyOrCommunityRelationsBreakdown ∨
    p.mayAppointCommissionOfInquiryIntoPoliceInefficiencyOrCommunityRelationsBreakdown := by
  rcases h with ⟨_, _, _, _, _, hRoutes, _, _, _, _, _, _, _, _, _⟩
  exact hRoutes

theorem section11_clause_206_5_2_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.mustMakeRecommendationsToCabinetMember := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hRecommendations, _, _, _, _, _, _⟩
  exact hRecommendations

/-- Section 206(6): a provincial-executive complaint about alleged
misconduct or an offence triggers investigation by the independent body. -/
theorem section11_clause_206_6_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant)
    (hComplaint : p.complaintLodgedByProvincialExecutive) :
    p.independentComplaintsBodyEstablishedByNationalLegislation ∧
    p.complaintConcernsAllegedPoliceMisconductOrOffence ∧
    p.independentComplaintsBodyInvestigatesProvincialComplaint :=
  section206_complaint_triggers_investigation p h hComplaint

theorem section11_clause_206_7_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.nationalLawProvidesMunicipalPoliceServiceFramework := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hFramework, _, _, _⟩
  exact hFramework

theorem section11_clause_206_8_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.intergovernmentalPoliceCoordinationCommitteeEstablished := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hCommittee, _, _⟩
  exact hCommittee

theorem section11_clause_206_9_source_proof
    (p : ProvincialPoliceOversight) (h : p.compliant) :
    p.provincialLegislatureMayRequireCommissionerToAppear := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hMayAppear, _⟩
  exact hMayAppear

/-- Section 207: national and provincial commissioner appointment, command,
mediation, reporting and the provincial executive's loss-of-confidence route. -/
theorem section207_police_commissioner_control
    (a : PoliceCommissionerAppointment) (h : a.compliant) :
    a.nationalCommissionerAppointedByPresident ∧
    a.nationalCommissionerControlsAndManagesService ∧
    a.controlConsistentWithNationalPolicyAndMinisterialDirections ∧
    a.provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence ∧
    (a.nationalCommissionerAndProvinceInitiallyUnableToAgreeOnAppointment →
      a.ministerMediatesIfNationalCommissionerAndProvinceCannotAgree) ∧
    a.provincialCommissionerResponsibleForProvincialPolicing ∧
    a.provincialResponsibilitiesPrescribedByNationalLegislation ∧
    a.provincialCommissionerSubjectToNationalCommissionerControl ∧
    a.annualProvincialReportToLegislature ∧
    a.reportCopySentToNationalCommissioner ∧
    (a.provincialExecutiveHasLostConfidence →
      a.lossOfConfidenceProceedingsMayBeInstituted) ∧
    (a.lossOfConfidenceProceedingsActuallyInstituted →
      a.provincialExecutiveHasLostConfidence ∧
      a.lossOfConfidenceProceedingsMayBeInstituted ∧
      a.institutedProceedingsFollowNationalLegislation) := h

/-- Section 208: a statutory civilian police secretariat functions under
the direction of the Cabinet member responsible for policing. -/
theorem section208_police_secretariat
    (p : PoliceSecretariat) (h : p.compliant) :
    p.civilianSecretariatEstablishedByNationalLegislation ∧
    p.functionsUnderCabinetMemberResponsibleForPolicing := h

/-- Section 209: intelligence services outside defence/police divisions
require presidential establishment and appointment under national law. -/
theorem section209_intelligence_establishment
    (i : IntelligenceServiceEstablishment) (h : i.valid) :
    i.notDefenceOrPoliceIntelligenceDivision →
      i.establishedByPresident ∧
      i.establishedInTermsOfNationalLegislation ∧
      i.headAppointedByPresident ∧
      ((i.presidentAssumesPoliticalResponsibilityForControlAndDirection ∧
        ¬ i.cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection) ∨
       (i.cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection ∧
        ¬ i.presidentAssumesPoliticalResponsibilityForControlAndDirection)) := h

/-- Section 210: statutory regulation, coordination and civilian monitoring;
the inspector's Assembly approval threshold is at least two thirds. -/
theorem section210_intelligence_oversight
    (i : IntelligenceOversight) (h : i.compliant) :
    i.nationalLegislationRegulatesObjectsPowersAndFunctions ∧
    i.nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions ∧
    i.nationalLegislationProvidesForCoordinationOfAllIntelligenceServices ∧
    i.nationalLegislationProvidesForCivilianMonitoring ∧
    i.servicesCoordinated ∧ i.civilianInspectorAppointedByPresident ∧
    i.inspectorApprovedByNationalAssemblyResolution ∧
    0 < i.totalAssemblyMembers ∧
    i.inspectorVotesFor ≤ i.totalAssemblyMembers ∧
    i.inspectorVotesFor * 3 ≥ i.totalAssemblyMembers * 2 := h


/-! ## Clause-level source proofs: Sections 207–210 -/

/-- Section 207(1): the National Commissioner is appointed by the President,
is a woman or a man, and controls and manages the police service. -/
theorem section11_clause_207_1_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    (p.nationalCommissionerDescription = .woman ∨
      p.nationalCommissionerDescription = .man) ∧
    p.nationalCommissionerAppointedByPresident ∧
    p.nationalCommissionerControlsAndManagesService := by
  constructor
  · cases p.nationalCommissionerDescription <;> simp
  · exact ⟨h.1, h.2.1⟩

/-- Section 207(2): the National Commissioner's control and management must
be consistent with national policing policy and the responsible Cabinet
member's directions. -/
theorem section11_clause_207_2_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    p.controlConsistentWithNationalPolicyAndMinisterialDirections := h.2.2.1

/-- Section 207(3): provincial appointment requires provincial-executive
concurrence; if the National Commissioner and province cannot agree, the
responsible Cabinet member mediates. -/
theorem section11_clause_207_3_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    (p.provincialCommissionerDescription = .woman ∨
      p.provincialCommissionerDescription = .man) ∧
    p.provincialCommissionerAppointedByNationalCommissionerWithProvincialExecutiveConcurrence ∧
    (p.nationalCommissionerAndProvinceInitiallyUnableToAgreeOnAppointment →
      p.ministerMediatesIfNationalCommissionerAndProvinceCannotAgree) := by
  constructor
  · cases p.provincialCommissionerDescription <;> simp
  · exact ⟨h.2.2.2.1, h.2.2.2.2.1⟩

/-- Section 207(4): the provincial commissioner is responsible for policing
in the province, with responsibilities prescribed by national legislation
and subject to the National Commissioner's control. -/
theorem section11_clause_207_4_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    p.provincialCommissionerResponsibleForProvincialPolicing ∧
    p.provincialResponsibilitiesPrescribedByNationalLegislation ∧
    p.provincialCommissionerSubjectToNationalCommissionerControl := by
  rcases h with ⟨_, _, _, _, _, hResponsible, hPrescribed, hControl, _, _, _, _⟩
  exact ⟨hResponsible, hPrescribed, hControl⟩

theorem section11_clause_207_4_1_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    p.provincialResponsibilitiesPrescribedByNationalLegislation := by
  rcases h with ⟨_, _, _, _, _, _, hPrescribed, _, _, _, _, _⟩
  exact hPrescribed

theorem section11_clause_207_4_2_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    p.provincialCommissionerSubjectToNationalCommissionerControl := by
  rcases h with ⟨_, _, _, _, _, _, _, hControl, _, _, _, _⟩
  exact hControl

/-- Section 207(5): each provincial commissioner must report annually to the
provincial legislature and send a copy to the National Commissioner. -/
theorem section11_clause_207_5_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    p.annualProvincialReportToLegislature ∧
    p.reportCopySentToNationalCommissioner := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hReport, hCopy, _, _⟩
  exact ⟨hReport, hCopy⟩

/-- Section 207(6): loss of confidence permits appropriate proceedings;
where proceedings are instituted, they must follow national legislation. -/
theorem section11_clause_207_6_source_proof
    (p : PoliceCommissionerAppointment) (h : p.compliant) :
    (p.provincialExecutiveHasLostConfidence →
      p.lossOfConfidenceProceedingsMayBeInstituted) ∧
    (p.lossOfConfidenceProceedingsActuallyInstituted →
      p.provincialExecutiveHasLostConfidence ∧
      p.lossOfConfidenceProceedingsMayBeInstituted ∧
      p.institutedProceedingsFollowNationalLegislation) := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hMay, hInstituted⟩
  exact ⟨hMay, hInstituted⟩

/-- Section 208: the civilian police secretariat is established by national
legislation and functions under the responsible Cabinet member. -/
theorem section11_clause_208_1_source_proof
    (p : PoliceSecretariat) (h : p.compliant) :
    p.civilianSecretariatEstablishedByNationalLegislation ∧
    p.functionsUnderCabinetMemberResponsibleForPolicing := h

/-- Section 209(1): only a standalone intelligence service outside the
defence-force and police-service intelligence divisions follows the
presidential establishment route under national legislation. -/
theorem section11_clause_209_1_source_proof
    (i : IntelligenceServiceEstablishment) (h : i.valid) :
    i.notDefenceOrPoliceIntelligenceDivision →
      i.establishedByPresident ∧
      i.establishedInTermsOfNationalLegislation := by
  intro hStandalone
  have hAll := section209_intelligence_establishment i h hStandalone
  exact ⟨hAll.1, hAll.2.1⟩

/-- Section 209(2): the President appoints the head; political responsibility
for control and direction rests either with the President or with a
designated Cabinet member, but not both. -/
theorem section11_clause_209_2_source_proof
    (i : IntelligenceServiceEstablishment) (h : i.valid) :
    i.notDefenceOrPoliceIntelligenceDivision →
      i.headAppointedByPresident ∧
      ((i.presidentAssumesPoliticalResponsibilityForControlAndDirection ∧
        ¬ i.cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection) ∨
       (i.cabinetMemberDesignatedPoliticalResponsibilityForControlAndDirection ∧
        ¬ i.presidentAssumesPoliticalResponsibilityForControlAndDirection)) := by
  intro hStandalone
  have hAll := section209_intelligence_establishment i h hStandalone
  exact ⟨hAll.2.2.1, hAll.2.2.2⟩

/-- Section 210(1): national legislation regulates intelligence-service
objects, powers and functions, includes defence/police intelligence
divisions, provides for coordination and civilian monitoring. -/
theorem section11_clause_210_1_source_proof
    (i : IntelligenceOversight) (h : i.compliant) :
    i.nationalLegislationRegulatesObjectsPowersAndFunctions ∧
    i.nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions ∧
    i.nationalLegislationProvidesForCoordinationOfAllIntelligenceServices ∧
    i.nationalLegislationProvidesForCivilianMonitoring :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Section 210(1)(a): national legislation must provide for coordination
of all intelligence services. -/
theorem section11_clause_210_1_1_source_proof
    (i : IntelligenceOversight) (h : i.compliant) :
    i.nationalLegislationProvidesForCoordinationOfAllIntelligenceServices ∧
    i.servicesCoordinated :=
  ⟨h.2.2.1, h.2.2.2.2.1⟩

/-- Section 210(1)(b): civilian monitoring is carried out by an inspector
appointed by the President and approved by a two-thirds National Assembly
resolution. -/
theorem section11_clause_210_1_2_source_proof
    (i : IntelligenceOversight) (h : i.compliant) :
    i.nationalLegislationProvidesForCivilianMonitoring ∧
    i.civilianInspectorAppointedByPresident ∧
    i.inspectorApprovedByNationalAssemblyResolution ∧
    0 < i.totalAssemblyMembers ∧
    i.inspectorVotesFor ≤ i.totalAssemblyMembers ∧
    i.inspectorVotesFor * 3 ≥ i.totalAssemblyMembers * 2 :=
  ⟨h.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2⟩

def section210_valid_inspector_approval :
    IntelligenceOversight where
  nationalLegislationRegulatesObjectsPowersAndFunctions := True
  nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions := True
  nationalLegislationProvidesForCoordinationOfAllIntelligenceServices := True
  nationalLegislationProvidesForCivilianMonitoring := True
  servicesCoordinated := True
  civilianInspectorAppointedByPresident := True
  inspectorApprovedByNationalAssemblyResolution := True
  inspectorVotesFor := 267
  totalAssemblyMembers := 400

theorem section210_inspector_approval_requires_two_thirds_resolution :
    section210_valid_inspector_approval.compliant := by
  simp [IntelligenceOversight.compliant,
    section210_valid_inspector_approval]

def section210_inspector_without_assembly_resolution :
    IntelligenceOversight where
  nationalLegislationRegulatesObjectsPowersAndFunctions := True
  nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions := True
  nationalLegislationProvidesForCoordinationOfAllIntelligenceServices := True
  nationalLegislationProvidesForCivilianMonitoring := True
  servicesCoordinated := True
  civilianInspectorAppointedByPresident := True
  inspectorApprovedByNationalAssemblyResolution := False
  inspectorVotesFor := 267
  totalAssemblyMembers := 400

theorem section210_inspector_appointment_alone_is_insufficient :
    ¬ section210_inspector_without_assembly_resolution.compliant := by
  simp [IntelligenceOversight.compliant,
    section210_inspector_without_assembly_resolution]

def section210_inspector_below_two_thirds :
    IntelligenceOversight where
  nationalLegislationRegulatesObjectsPowersAndFunctions := True
  nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions := True
  nationalLegislationProvidesForCoordinationOfAllIntelligenceServices := True
  nationalLegislationProvidesForCivilianMonitoring := True
  servicesCoordinated := True
  civilianInspectorAppointedByPresident := True
  inspectorApprovedByNationalAssemblyResolution := True
  inspectorVotesFor := 266
  totalAssemblyMembers := 400

theorem section210_inspector_requires_two_thirds_support :
    ¬ section210_inspector_below_two_thirds.compliant := by
  simp [IntelligenceOversight.compliant,
    section210_inspector_below_two_thirds]

def section210_inspector_overcounted_votes :
    IntelligenceOversight where
  nationalLegislationRegulatesObjectsPowersAndFunctions := True
  nationalLegislationIncludesDefenceAndPoliceIntelligenceDivisions := True
  nationalLegislationProvidesForCoordinationOfAllIntelligenceServices := True
  nationalLegislationProvidesForCivilianMonitoring := True
  servicesCoordinated := True
  civilianInspectorAppointedByPresident := True
  inspectorApprovedByNationalAssemblyResolution := True
  inspectorVotesFor := 401
  totalAssemblyMembers := 400

theorem section210_inspector_votes_cannot_exceed_assembly_membership :
    ¬ section210_inspector_overcounted_votes.compliant := by
  simp [IntelligenceOversight.compliant,
    section210_inspector_overcounted_votes]

end SouthAfricaConstitution.SecurityServices
