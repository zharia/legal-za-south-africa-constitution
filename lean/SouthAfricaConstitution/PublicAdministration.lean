import Lean

/-!
# Chapter 10: Public Administration

This module records the constitutional values governing public administration,
the Public Service Commission's oversight role, and the public-service
framework in national and provincial departments.
-/

namespace SouthAfricaConstitution.PublicAdministration

/-- Ontology: `ZA-CONST:LegalStandard`. -/\ninductive PublicAdministrationValue where
  | highStandardOfProfessionalEthics
  | efficientEconomicAndEffectiveResourceUse
  | developmentOrientedAdministration
  | impartialFairEquitableAndUnbiased
  | responsiveToPeoplesNeeds
  | accountableAdministration
  | transparentAdministration
  | goodHumanResourceManagement
  | broadRepresentationAndEmploymentPractices
  deriving DecidableEq, Repr

def section195Values : List PublicAdministrationValue :=
  [ .highStandardOfProfessionalEthics
  , .efficientEconomicAndEffectiveResourceUse
  , .developmentOrientedAdministration
  , .impartialFairEquitableAndUnbiased
  , .responsiveToPeoplesNeeds
  , .accountableAdministration
  , .transparentAdministration
  , .goodHumanResourceManagement
  , .broadRepresentationAndEmploymentPractices ]

theorem section195_has_nine_values :
    section195Values.length = 9 := by rfl

/-- Ontology: `ZA-CONST:LegalStandard`, `ZA-CONST:Duty` and `ZA-CONST:Assessment`. -/\nstructure PublicServiceStandards where
  highStandardOfProfessionalEthicsPromotedAndMaintained : Prop
  efficientEconomicAndEffectiveResourceUsePromoted : Prop
  developmentOrientedAdministration : Prop
  servicesImpartialFairEquitableAndUnbiased : Prop
  respondsToPeoplesNeeds : Prop
  publicEncouragedToParticipateInPolicyMaking : Prop
  accountableAdministration : Prop
  timelyAccessibleAndAccurateInformationProvided : Prop
  goodHRManagementAndCareerDevelopment : Prop
  broadRepresentation : Prop
  employmentBasedOnAbilityObjectivityAndFairness : Prop
  pastImbalancesRedressed : Prop

def PublicServiceStandards.compliant
    (s : PublicServiceStandards) : Prop :=
  s.highStandardOfProfessionalEthicsPromotedAndMaintained ∧
  s.efficientEconomicAndEffectiveResourceUsePromoted ∧
  s.developmentOrientedAdministration ∧
  s.servicesImpartialFairEquitableAndUnbiased ∧
  s.respondsToPeoplesNeeds ∧
  s.publicEncouragedToParticipateInPolicyMaking ∧
  s.accountableAdministration ∧
  s.timelyAccessibleAndAccurateInformationProvided ∧
  s.goodHRManagementAndCareerDevelopment ∧
  s.broadRepresentation ∧
  s.employmentBasedOnAbilityObjectivityAndFairness ∧
  s.pastImbalancesRedressed

/-- Section 196: independent Public Service Commission oversight. -/
structure PublicServiceCommission where
  establishedByNationalLegislation : Prop
  independentAndImpartial : Prop
  regulatesAndEvaluatesPublicAdministration : Prop
  investigatesPersonnelPracticesAndComplaints : Prop
  promotesValuesInSection195 : Prop
  jurisdictionAcrossAllSpheresAndOrgansOfState : Prop
  reportsToNationalAssemblyAndProvincialLegislatures : Prop

def PublicServiceCommission.compliant
    (c : PublicServiceCommission) : Prop :=
  c.establishedByNationalLegislation ∧ c.independentAndImpartial ∧
  c.regulatesAndEvaluatesPublicAdministration ∧
  c.investigatesPersonnelPracticesAndComplaints ∧
  c.promotesValuesInSection195 ∧
  c.jurisdictionAcrossAllSpheresAndOrgansOfState ∧
  c.reportsToNationalAssemblyAndProvincialLegislatures

/-- Section 197: the public service functions within national and provincial
departments, with employment governed by national legislation. -/
structure PublicServiceEmployment where
  nationalAndProvincialDepartments : Prop
  publicServiceStructuredByNationalLegislation : Prop
  loyallyExecutesLawfulPoliciesOfGovernmentOfDay : Prop
  employmentConditionsRegulatedByNationalLegislation : Prop
  fairPensionEntitlementProvidedByNationalLegislation : Prop
  appointmentsAndPromotionsBasedOnAbilityObjectivityAndFairness : Prop
  personnelPracticesDoNotUnfairlyDiscriminate : Prop

def PublicServiceEmployment.compliant
    (e : PublicServiceEmployment) : Prop :=
  e.nationalAndProvincialDepartments ∧
  e.publicServiceStructuredByNationalLegislation ∧
  e.loyallyExecutesLawfulPoliciesOfGovernmentOfDay ∧
  e.employmentConditionsRegulatedByNationalLegislation ∧
  e.fairPensionEntitlementProvidedByNationalLegislation ∧
  e.appointmentsAndPromotionsBasedOnAbilityObjectivityAndFairness ∧
  e.personnelPracticesDoNotUnfairlyDiscriminate


/-- Section 195(2)–(6): scope, legislative implementation and the
permissible differentiation of public-administration regimes. -/
structure PublicAdministrationLegislativeFramework where
  appliesToEverySphere : Prop
  appliesToOrgansOfState : Prop
  appliesToPublicEnterprises : Prop
  nationalLegislationEnsuresPromotionOfValues : Prop
  policyAppointmentsNotPrecluded : Prop
  policyAppointmentsInPublicServiceRegulatedByNationalLaw : Prop
  legislationMayDifferentiateBySectorAdministrationOrInstitution : Prop
  natureAndFunctionsTakenIntoAccountWhenRegulating : Prop

def PublicAdministrationLegislativeFramework.valid
    (f : PublicAdministrationLegislativeFramework) : Prop :=
  f.appliesToEverySphere ∧ f.appliesToOrgansOfState ∧
  f.appliesToPublicEnterprises ∧
  f.nationalLegislationEnsuresPromotionOfValues ∧
  (f.policyAppointmentsNotPrecluded →
    f.policyAppointmentsInPublicServiceRegulatedByNationalLaw) ∧
  f.natureAndFunctionsTakenIntoAccountWhenRegulating

/-- Section 196(1)–(5): one independent national Public Service Commission,
with statutory functions, protection from interference and accountability. -/
structure PublicServiceCommissionSafeguards where
  singleCommissionForRepublic : Prop
  independentAndImpartial : Prop
  actsWithoutFearFavourOrPrejudice : Prop
  servesEffectiveEfficientAdministrationAndProfessionalEthics : Prop
  regulatedByNationalLegislation : Prop
  stateAssistsAndProtectsCommission : Prop
  noInterferenceWithCommission : Prop
  accountableToNationalAssembly : Prop
  reportsAtLeastAnnuallyToNationalAssembly : Prop
  annualReportsToProvincialLegislatureForProvincialActivities : Prop

def PublicServiceCommissionSafeguards.valid
    (c : PublicServiceCommissionSafeguards) : Prop :=
  c.singleCommissionForRepublic ∧ c.independentAndImpartial ∧
  c.actsWithoutFearFavourOrPrejudice ∧
  c.servesEffectiveEfficientAdministrationAndProfessionalEthics ∧
  c.regulatedByNationalLegislation ∧ c.stateAssistsAndProtectsCommission ∧
  c.noInterferenceWithCommission ∧ c.accountableToNationalAssembly ∧
  c.reportsAtLeastAnnuallyToNationalAssembly ∧
  c.annualReportsToProvincialLegislatureForProvincialActivities

/-- Section 196(4): the Commission's constitutional functions, including
directions, reports, grievance remedies and personnel-practice advice. -/
structure PublicServiceCommissionFunctions where
  promotesSection195ValuesThroughoutPublicService : Prop
  investigatesMonitorsAndEvaluatesOrganisationAdministrationAndPersonnel : Prop
  proposesMeasuresForEffectiveAndEfficientPerformance : Prop
  directsPersonnelProceduresToComplyWithSection195 : Prop
  reportsFindingsDirectionsAdviceAndComplianceEvaluation : Prop
  investigatesAndEvaluatesPersonnelPracticesOnOwnAccordOrComplaint : Prop
  reportsToRelevantExecutiveAuthorityAndLegislature : Prop
  investigatesEmployeeGrievancesAndRecommendsRemedies : Prop
  monitorsAdherenceToApplicablePublicServiceProcedures : Prop
  advisesNationalAndProvincialOrgansOnPersonnelPractices : Prop
  additionalPowersMayBeAssignedByAct : Prop

def PublicServiceCommissionFunctions.valid
    (f : PublicServiceCommissionFunctions) : Prop :=
  f.promotesSection195ValuesThroughoutPublicService ∧
  f.investigatesMonitorsAndEvaluatesOrganisationAdministrationAndPersonnel ∧
  f.proposesMeasuresForEffectiveAndEfficientPerformance ∧
  f.directsPersonnelProceduresToComplyWithSection195 ∧
  f.reportsFindingsDirectionsAdviceAndComplianceEvaluation ∧
  f.investigatesAndEvaluatesPersonnelPracticesOnOwnAccordOrComplaint ∧
  f.reportsToRelevantExecutiveAuthorityAndLegislature ∧
  f.investigatesEmployeeGrievancesAndRecommendsRemedies ∧
  f.monitorsAdherenceToApplicablePublicServiceProcedures ∧
  f.advisesNationalAndProvincialOrgansOnPersonnelPractices

/-- Section 196(7): fourteen commissioners comprise five national
appointees and one nominee from each of the nine provinces. -/
structure PublicServiceCommissionComposition where
  nationalCommissioners : Nat
  provincialCommissioners : Nat
  totalCommissioners : Nat
  nationalAssemblyApprovesFive : Prop
  eachProvincialPremierNominatesOne : Prop
  allCommissionersAppointedByPresident : Prop

def PublicServiceCommissionComposition.valid
    (c : PublicServiceCommissionComposition) : Prop :=
  c.nationalCommissioners = 5 ∧ c.provincialCommissioners = 9 ∧
  c.totalCommissioners = 14 ∧
  c.totalCommissioners = c.nationalCommissioners + c.provincialCommissioners ∧
  c.nationalAssemblyApprovesFive ∧ c.eachProvincialPremierNominatesOne ∧
  c.allCommissionersAppointedByPresident

/-- Section 196(8)–(10): proportional committee recommendation, majority
approval and statutory appointment procedure. -/
structure PublicServiceCommissionAppointment where
  recommendedByProportionallyComposedAssemblyCommittee : Prop
  nationalAssemblyApprovalVotes : Nat
  totalNationalAssemblyMembers : Nat
  provincialNomineeRecommendedByProportionallyComposedCommittee : Prop
  provincialLegislatureApprovalVotes : Nat
  totalProvincialLegislatureMembers : Nat
  appointmentProcedureRegulatedByNationalAct : Prop

def PublicServiceCommissionAppointment.valid
    (a : PublicServiceCommissionAppointment) : Prop :=
  (a.recommendedByProportionallyComposedAssemblyCommittee →
    a.nationalAssemblyApprovalVotes * 2 >
      a.totalNationalAssemblyMembers) ∧
  (a.provincialNomineeRecommendedByProportionallyComposedCommittee →
    a.provincialLegislatureApprovalVotes * 2 >
      a.totalProvincialLegislatureMembers) ∧
  a.appointmentProcedureRegulatedByNationalAct

/-- Section 196(11)–(13): commissioner eligibility, renewable-once tenure,
removal and the President's duty to give effect to the resolution. -/
structure PublicServiceCommissionerTenure where
  southAfricanCitizen : Prop
  fitAndProper : Prop
  knowledgeOrExperienceInAdministrationManagementOrPublicServices : Prop
  termYears : Nat
  termsServed : Nat
  additionalTermOnlyOnce : Prop
  appointedByPresident : Prop
  nominatedByPremier : Prop
  removalProposed : Prop
  misconductIncapacityOrIncompetenceFoundByCommittee : Prop
  committeeBelongsToNationalOrRelevantProvincialLegislature : Prop
  removalResolutionAdopted : Prop
  removalResolutionVotes : Nat
  totalRelevantLegislatureMembers : Nat
  premierProvidesWrittenRemovalNotification : Prop
  presidentRemovesAfterResolutionOrPremierNotice : Prop
  mayExerciseCommissionPowersInProvince : Prop

def PublicServiceCommissionerTenure.valid
    (c : PublicServiceCommissionerTenure) : Prop :=
  c.southAfricanCitizen ∧ c.fitAndProper ∧
  c.knowledgeOrExperienceInAdministrationManagementOrPublicServices ∧
  c.termYears = 5 ∧ 1 ≤ c.termsServed ∧ c.termsServed ≤ 2 ∧
  c.additionalTermOnlyOnce ∧ c.appointedByPresident ∧
  (c.removalProposed →
    c.misconductIncapacityOrIncompetenceFoundByCommittee ∧
    c.committeeBelongsToNationalOrRelevantProvincialLegislature ∧
    c.removalResolutionAdopted ∧
    c.removalResolutionVotes * 2 > c.totalRelevantLegislatureMembers ∧
    (¬ c.nominatedByPremier ∨ c.premierProvidesWrittenRemovalNotification) ∧
    c.presidentRemovesAfterResolutionOrPremierNotice)

/-- Section 197(3)–(4): political viewpoint is not a lawful basis for
favour or prejudice; provinces manage their administrations' personnel
within uniform public-service norms and standards. -/
structure PublicServicePoliticalNeutralityAndProvincialControl where
  noFavourOrPrejudiceSolelyForPoliticalSupport : Prop
  provincialGovernmentControlsRecruitmentAppointmentPromotionTransferAndDismissal : Prop
  provincialPersonnelDecisionsWithinUniformNationalNormsAndStandards : Prop

def PublicServicePoliticalNeutralityAndProvincialControl.valid
    (p : PublicServicePoliticalNeutralityAndProvincialControl) : Prop :=
  p.noFavourOrPrejudiceSolelyForPoliticalSupport ∧
  p.provincialGovernmentControlsRecruitmentAppointmentPromotionTransferAndDismissal ∧
  p.provincialPersonnelDecisionsWithinUniformNationalNormsAndStandards

end SouthAfricaConstitution.PublicAdministration
