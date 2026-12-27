import Lean

/-!
# Chapter 10: Public Administration

This module records the constitutional values governing public administration,
the Public Service Commission's oversight role, and the public-service
framework in national and provincial departments.
-/

namespace SouthAfricaConstitution.PublicAdministration

/-- Ontology: `ZA-CONST:LegalStandard`. -/
inductive PublicAdministrationValue where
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

/-- Ontology: `ZA-CONST:LegalStandard`, `ZA-CONST:Duty` and `ZA-CONST:Assessment`. -/
structure PublicServiceStandards where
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

/-- Section 197(1)–(2): the existence, statutory functioning and
structure, loyal execution of lawful government policy, regulated employment
conditions, and fair-pension entitlement are kept as distinct constitutional
requirements. -/
structure PublicServiceEmployment where
  publicServiceExistsWithinPublicAdministrationForRepublic : Prop
  publicServiceFunctionsInTermsOfNationalLegislation : Prop
  publicServiceStructuredInTermsOfNationalLegislation : Prop
  loyallyExecutesLawfulPoliciesOfGovernmentOfDay : Prop
  employmentConditionsRegulatedByNationalLegislation : Prop
  employeesEntitledToFairPension : Prop
  fairPensionRegulatedByNationalLegislation : Prop

def PublicServiceEmployment.compliant
    (e : PublicServiceEmployment) : Prop :=
  e.publicServiceExistsWithinPublicAdministrationForRepublic ∧
  e.publicServiceFunctionsInTermsOfNationalLegislation ∧
  e.publicServiceStructuredInTermsOfNationalLegislation ∧
  e.loyallyExecutesLawfulPoliciesOfGovernmentOfDay ∧
  e.employmentConditionsRegulatedByNationalLegislation ∧
  e.employeesEntitledToFairPension ∧
  e.fairPensionRegulatedByNationalLegislation


/-- Section 195(2)–(6): scope, legislative implementation and the
permissible differentiation of public-administration regimes. -/
structure PublicAdministrationLegislativeFramework where
  appliesToEverySphere : Prop
  appliesToOrgansOfState : Prop
  appliesToPublicEnterprises : Prop
  nationalLegislationEnsuresPromotionOfValues : Prop
  policyAppointmentsNotPrecluded : Prop
  policyAppointmentsActuallyMadeInPublicService : Prop
  policyAppointmentsInPublicServiceRegulatedByNationalLaw : Prop
  legislationMayDifferentiateBySectorAdministrationOrInstitution : Prop
  natureAndFunctionsTakenIntoAccountWhenRegulating : Prop

def PublicAdministrationLegislativeFramework.valid
    (f : PublicAdministrationLegislativeFramework) : Prop :=
  f.appliesToEverySphere ∧ f.appliesToOrgansOfState ∧
  f.appliesToPublicEnterprises ∧
  f.nationalLegislationEnsuresPromotionOfValues ∧
  f.policyAppointmentsNotPrecluded ∧
  (f.policyAppointmentsActuallyMadeInPublicService →
    f.policyAppointmentsInPublicServiceRegulatedByNationalLaw) ∧
  f.natureAndFunctionsTakenIntoAccountWhenRegulating

/-- Section 195(5): legislation regulating public administration may
differentiate between sectors, administrations or institutions. This is a
legislative permission, not a requirement that every regime differentiate. -/
def section195_uniform_regime_without_differentiation :
    PublicAdministrationLegislativeFramework where
  appliesToEverySphere := True
  appliesToOrgansOfState := True
  appliesToPublicEnterprises := True
  nationalLegislationEnsuresPromotionOfValues := True
  policyAppointmentsNotPrecluded := True
  policyAppointmentsActuallyMadeInPublicService := False
  policyAppointmentsInPublicServiceRegulatedByNationalLaw := False
  legislationMayDifferentiateBySectorAdministrationOrInstitution := False
  natureAndFunctionsTakenIntoAccountWhenRegulating := True

theorem section195_differentiation_is_permitted_not_required :
    section195_uniform_regime_without_differentiation.valid ∧
    ¬ section195_uniform_regime_without_differentiation.legislationMayDifferentiateBySectorAdministrationOrInstitution := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_uniform_regime_without_differentiation]

/-- Section 195(4): the Constitution does not require policy appointments
to be made. If they are made in the public service, national legislation
must regulate them. -/
def section195_no_policy_appointments :
    PublicAdministrationLegislativeFramework where
  appliesToEverySphere := True
  appliesToOrgansOfState := True
  appliesToPublicEnterprises := True
  nationalLegislationEnsuresPromotionOfValues := True
  policyAppointmentsNotPrecluded := True
  policyAppointmentsActuallyMadeInPublicService := False
  policyAppointmentsInPublicServiceRegulatedByNationalLaw := False
  legislationMayDifferentiateBySectorAdministrationOrInstitution := False
  natureAndFunctionsTakenIntoAccountWhenRegulating := True

theorem section195_policy_appointment_rule_is_conditional :
    section195_no_policy_appointments.valid ∧
    section195_no_policy_appointments.policyAppointmentsNotPrecluded ∧
    ¬ section195_no_policy_appointments.policyAppointmentsActuallyMadeInPublicService ∧
    ¬ section195_no_policy_appointments.policyAppointmentsInPublicServiceRegulatedByNationalLaw := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_no_policy_appointments]

def section195_policy_appointments_regulated_when_made :
    PublicAdministrationLegislativeFramework where
  appliesToEverySphere := True
  appliesToOrgansOfState := True
  appliesToPublicEnterprises := True
  nationalLegislationEnsuresPromotionOfValues := True
  policyAppointmentsNotPrecluded := True
  policyAppointmentsActuallyMadeInPublicService := True
  policyAppointmentsInPublicServiceRegulatedByNationalLaw := True
  legislationMayDifferentiateBySectorAdministrationOrInstitution := False
  natureAndFunctionsTakenIntoAccountWhenRegulating := True

theorem section195_actual_policy_appointments_require_regulation :
    section195_policy_appointments_regulated_when_made.valid := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_policy_appointments_regulated_when_made]

def section195_unregulated_policy_appointments_countermodel :
    PublicAdministrationLegislativeFramework where
  appliesToEverySphere := True
  appliesToOrgansOfState := True
  appliesToPublicEnterprises := True
  nationalLegislationEnsuresPromotionOfValues := True
  policyAppointmentsNotPrecluded := True
  policyAppointmentsActuallyMadeInPublicService := True
  policyAppointmentsInPublicServiceRegulatedByNationalLaw := False
  legislationMayDifferentiateBySectorAdministrationOrInstitution := False
  natureAndFunctionsTakenIntoAccountWhenRegulating := True

theorem section195_unregulated_policy_appointments_invalid :
    ¬ section195_unregulated_policy_appointments_countermodel.valid := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_unregulated_policy_appointments_countermodel]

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
  activitiesInProvince : Prop
  annualReportsToProvincialLegislatureForProvincialActivities : Prop

def PublicServiceCommissionSafeguards.valid
    (c : PublicServiceCommissionSafeguards) : Prop :=
  c.singleCommissionForRepublic ∧ c.independentAndImpartial ∧
  c.actsWithoutFearFavourOrPrejudice ∧
  c.servesEffectiveEfficientAdministrationAndProfessionalEthics ∧
  c.regulatedByNationalLegislation ∧ c.stateAssistsAndProtectsCommission ∧
  c.noInterferenceWithCommission ∧ c.accountableToNationalAssembly ∧
  c.reportsAtLeastAnnuallyToNationalAssembly ∧
  (c.activitiesInProvince →
    c.annualReportsToProvincialLegislatureForProvincialActivities)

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
  anActPrescribesAdditionalPowersOrFunctions : Prop
  additionalPowersOrFunctionsPrescribedByActAreExercised : Prop

/-- Section 196(4)(a)–(f) lists the Commission's standing functions.
Paragraph (g) adds only those powers or functions that an Act actually
prescribes; it does not require Parliament to prescribe extra functions. -/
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

def PublicServiceCommissionFunctions.additionalPowersRule
    (f : PublicServiceCommissionFunctions) : Prop :=
  f.anActPrescribesAdditionalPowersOrFunctions →
    f.additionalPowersOrFunctionsPrescribedByActAreExercised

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
  nationalCommissionerAppointment : Prop
  recommendedByProportionallyComposedAssemblyCommittee : Prop
  nationalAssemblyApprovalVotes : Nat
  totalNationalAssemblyMembers : Nat
  provincialNomineeAppointment : Prop
  provincialNomineeRecommendedByProportionallyComposedCommittee : Prop
  provincialLegislatureApprovalVotes : Nat
  totalProvincialLegislatureMembers : Nat
  appointmentProcedureRegulatedByNationalAct : Prop

/-- Section 196(8)–(10): where either appointment route is used, the
proportional committee recommendation and majority approval are mandatory.
Vote counts cannot exceed the actual membership denominator; zero-member
denominators cannot manufacture a majority. -/
def PublicServiceCommissionAppointment.valid
    (a : PublicServiceCommissionAppointment) : Prop :=
  (a.nationalCommissionerAppointment →
    a.recommendedByProportionallyComposedAssemblyCommittee ∧
    0 < a.totalNationalAssemblyMembers ∧
    a.nationalAssemblyApprovalVotes ≤ a.totalNationalAssemblyMembers ∧
    a.nationalAssemblyApprovalVotes * 2 > a.totalNationalAssemblyMembers) ∧
  (a.provincialNomineeAppointment →
    a.provincialNomineeRecommendedByProportionallyComposedCommittee ∧
    0 < a.totalProvincialLegislatureMembers ∧
    a.provincialLegislatureApprovalVotes ≤ a.totalProvincialLegislatureMembers ∧
    a.provincialLegislatureApprovalVotes * 2 > a.totalProvincialLegislatureMembers) ∧
  a.appointmentProcedureRegulatedByNationalAct

/-- Section 196(11)–(13): commissioner eligibility, renewable-once tenure,
removal and the President's duty to give effect to the resolution. -/
structure PublicServiceCommissionerTenure where
  womanOrMan : Prop
  southAfricanCitizen : Prop
  fitAndProper : Prop
  knowledgeOrExperienceInAdministrationManagementOrPublicServices : Prop
  termYears : Nat
  termsServed : Nat
  additionalTermOnlyOnce : Prop
  appointedByPresident : Prop
  nominatedByPremier : Prop
  removalProposed : Prop
  misconductFoundByCommittee : Prop
  incapacityFoundByCommittee : Prop
  incompetenceFoundByCommittee : Prop
  committeeBelongsToNationalOrRelevantProvincialLegislature : Prop
  removalResolutionAdopted : Prop
  removalResolutionVotes : Nat
  totalRelevantLegislatureMembers : Nat
  premierProvidesWrittenRemovalNotification : Prop
  presidentRemovesAfterResolutionOrPremierNotice : Prop

/-- Section 196(11)–(12): removal is a staged, conditional process.
A proposal/finding may exist before a legislature resolves to remove; once
the resolution is adopted, the President's removal duty follows the route
applicable to the commissioner's nominating authority. -/
def PublicServiceCommissionerTenure.valid
    (c : PublicServiceCommissionerTenure) : Prop :=
  c.womanOrMan ∧ c.southAfricanCitizen ∧ c.fitAndProper ∧
  c.knowledgeOrExperienceInAdministrationManagementOrPublicServices ∧
  c.termYears = 5 ∧ 1 ≤ c.termsServed ∧ c.termsServed ≤ 2 ∧
  c.additionalTermOnlyOnce ∧ c.appointedByPresident ∧
  (c.removalProposed →
    (c.misconductFoundByCommittee ∨ c.incapacityFoundByCommittee ∨
      c.incompetenceFoundByCommittee) ∧
    c.committeeBelongsToNationalOrRelevantProvincialLegislature) ∧
  (c.removalResolutionAdopted →
    c.removalProposed ∧
    0 < c.totalRelevantLegislatureMembers ∧
    c.removalResolutionVotes ≤ c.totalRelevantLegislatureMembers ∧
    c.removalResolutionVotes * 2 > c.totalRelevantLegislatureMembers) ∧
  (c.premierProvidesWrittenRemovalNotification →
    c.nominatedByPremier ∧ c.removalResolutionAdopted) ∧
  (c.presidentRemovesAfterResolutionOrPremierNotice ↔
    (c.removalResolutionAdopted ∧
      (¬ c.nominatedByPremier ∨ c.premierProvidesWrittenRemovalNotification)))

/-- A provincial commissioner may have reached the committee-finding
stage without the Premier yet having notified the President of a provincial
legislature's removal resolution. The President's removal duty is not
triggered merely by the committee stage. -/
def section196_provincial_commissioner_before_removal_resolution :
    PublicServiceCommissionerTenure where
  womanOrMan := True
  southAfricanCitizen := True
  fitAndProper := True
  knowledgeOrExperienceInAdministrationManagementOrPublicServices := True
  termYears := 5
  termsServed := 1
  additionalTermOnlyOnce := True
  appointedByPresident := True
  nominatedByPremier := True
  removalProposed := True
  misconductFoundByCommittee := True
  incapacityFoundByCommittee := False
  incompetenceFoundByCommittee := False
  committeeBelongsToNationalOrRelevantProvincialLegislature := True
  removalResolutionAdopted := False
  removalResolutionVotes := 0
  totalRelevantLegislatureMembers := 80
  premierProvidesWrittenRemovalNotification := False
  presidentRemovesAfterResolutionOrPremierNotice := False

theorem section196_committee_stage_does_not_itself_remove_commissioner :
    section196_provincial_commissioner_before_removal_resolution.valid ∧
    section196_provincial_commissioner_before_removal_resolution.removalProposed ∧
    ¬ section196_provincial_commissioner_before_removal_resolution.removalResolutionAdopted ∧
    ¬ section196_provincial_commissioner_before_removal_resolution.presidentRemovesAfterResolutionOrPremierNotice := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_provincial_commissioner_before_removal_resolution]

def section196_invalid_overcounted_removal_vote :
    PublicServiceCommissionerTenure where
  womanOrMan := True
  southAfricanCitizen := True
  fitAndProper := True
  knowledgeOrExperienceInAdministrationManagementOrPublicServices := True
  termYears := 5
  termsServed := 1
  additionalTermOnlyOnce := True
  appointedByPresident := True
  nominatedByPremier := False
  removalProposed := True
  misconductFoundByCommittee := True
  incapacityFoundByCommittee := False
  incompetenceFoundByCommittee := False
  committeeBelongsToNationalOrRelevantProvincialLegislature := True
  removalResolutionAdopted := True
  removalResolutionVotes := 81
  totalRelevantLegislatureMembers := 80
  premierProvidesWrittenRemovalNotification := False
  presidentRemovesAfterResolutionOrPremierNotice := True

theorem section196_removal_votes_cannot_exceed_legislature_membership :
    ¬ section196_invalid_overcounted_removal_vote.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_invalid_overcounted_removal_vote]


/-- Section 196(10): the constitutional description "a woman or a man"
is represented as an express eligibility condition, separately from
citizenship, fitness and relevant knowledge/experience. -/
def section196_commissioner_not_within_woman_or_man_description :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    womanOrMan := False }

theorem section196_commissioner_must_meet_woman_or_man_description :
    ¬ section196_commissioner_not_within_woman_or_man_description.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_commissioner_not_within_woman_or_man_description,
    section196_provincial_commissioner_before_removal_resolution]

/-- Each of the three removal grounds is independently sufficient to satisfy
the ground limb when the relevant committee has made the finding. -/
def section196_removal_for_incapacity :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    misconductFoundByCommittee := False
    incapacityFoundByCommittee := True
    incompetenceFoundByCommittee := False }

theorem section196_incapacity_is_an_independent_removal_ground :
    section196_removal_for_incapacity.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_removal_for_incapacity,
    section196_provincial_commissioner_before_removal_resolution]

def section196_removal_for_incompetence :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    misconductFoundByCommittee := False
    incapacityFoundByCommittee := False
    incompetenceFoundByCommittee := True }

theorem section196_incompetence_is_an_independent_removal_ground :
    section196_removal_for_incompetence.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_removal_for_incompetence,
    section196_provincial_commissioner_before_removal_resolution]

def section196_removal_without_any_constitutional_ground :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    misconductFoundByCommittee := False
    incapacityFoundByCommittee := False
    incompetenceFoundByCommittee := False }

theorem section196_removal_requires_one_of_three_findings :
    ¬ section196_removal_without_any_constitutional_ground.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_removal_without_any_constitutional_ground,
    section196_provincial_commissioner_before_removal_resolution]

/-- A national-commissioner removal resolution adopted by a strict majority
requires the President to remove the commissioner. -/
def section196_national_commissioner_after_removal_resolution :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    nominatedByPremier := False
    removalResolutionAdopted := True
    removalResolutionVotes := 41
    totalRelevantLegislatureMembers := 80
    premierProvidesWrittenRemovalNotification := False
    presidentRemovesAfterResolutionOrPremierNotice := True }

theorem section196_national_removal_resolution_triggers_presidential_duty :
    section196_national_commissioner_after_removal_resolution.valid ∧
    section196_national_commissioner_after_removal_resolution.presidentRemovesAfterResolutionOrPremierNotice := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_national_commissioner_after_removal_resolution,
    section196_provincial_commissioner_before_removal_resolution]

/-- A provincial commissioner's removal resolution triggers the President's
duty only on the Premier's written notification. -/
def section196_provincial_commissioner_after_premier_notification :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    removalResolutionAdopted := True
    removalResolutionVotes := 41
    totalRelevantLegislatureMembers := 80
    premierProvidesWrittenRemovalNotification := True
    presidentRemovesAfterResolutionOrPremierNotice := True }

theorem section196_provincial_removal_notification_triggers_presidential_duty :
    section196_provincial_commissioner_after_premier_notification.valid ∧
    section196_provincial_commissioner_after_premier_notification.presidentRemovesAfterResolutionOrPremierNotice := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_provincial_commissioner_after_premier_notification,
    section196_provincial_commissioner_before_removal_resolution]

def section196_provincial_removal_without_premier_notification :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    removalResolutionAdopted := True
    removalResolutionVotes := 41
    totalRelevantLegislatureMembers := 80
    premierProvidesWrittenRemovalNotification := False
    presidentRemovesAfterResolutionOrPremierNotice := False }

theorem section196_provincial_removal_duty_requires_written_notification :
    section196_provincial_removal_without_premier_notification.valid ∧
    ¬ section196_provincial_removal_without_premier_notification.presidentRemovesAfterResolutionOrPremierNotice := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_provincial_removal_without_premier_notification,
    section196_provincial_commissioner_before_removal_resolution]


def section196_removal_without_relevant_committee_finding :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    committeeBelongsToNationalOrRelevantProvincialLegislature := False }

theorem section196_removal_requires_relevant_legislative_committee_finding :
    ¬ section196_removal_without_relevant_committee_finding.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_removal_without_relevant_committee_finding,
    section196_provincial_commissioner_before_removal_resolution]

def section196_removal_resolution_without_majority :
    PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    nominatedByPremier := False
    removalResolutionAdopted := True
    removalResolutionVotes := 40
    totalRelevantLegislatureMembers := 80
    premierProvidesWrittenRemovalNotification := False
    presidentRemovesAfterResolutionOrPremierNotice := False }

theorem section196_removal_resolution_requires_majority :
    ¬ section196_removal_resolution_without_majority.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_removal_resolution_without_majority,
    section196_provincial_commissioner_before_removal_resolution]

/-- Section 196(13): provincial commissioners nominated under
subsection (7)(b) may exercise Commission powers/functions in their
provinces to the extent prescribed by national legislation. The authority
is conditional on both provincial nomination and the statutory prescription;
its existence does not compel exercise in every matter. -/
structure PublicServiceCommissionProvincialExercise where
  nominatedByProvincialPremier : Prop
  nationalLegislationPrescribesProvincialExercise : Prop
  authorisedToExerciseInProvince : Prop
  actuallyExercisesInRepresentedMatter : Prop

def PublicServiceCommissionProvincialExercise.valid
    (p : PublicServiceCommissionProvincialExercise) : Prop :=
  (p.authorisedToExerciseInProvince ↔
    (p.nominatedByProvincialPremier ∧
      p.nationalLegislationPrescribesProvincialExercise)) ∧
  (p.actuallyExercisesInRepresentedMatter →
    p.authorisedToExerciseInProvince)

/-- A provincial nominee has no section 196(13) authority in the absence of
the required national-legislation prescription. -/
def section196_13_without_statutory_prescription :
    PublicServiceCommissionProvincialExercise where
  nominatedByProvincialPremier := True
  nationalLegislationPrescribesProvincialExercise := False
  authorisedToExerciseInProvince := False
  actuallyExercisesInRepresentedMatter := False

theorem section196_13_requires_national_legislation :
    section196_13_without_statutory_prescription.valid ∧
    ¬ section196_13_without_statutory_prescription.authorisedToExerciseInProvince := by
  simp [PublicServiceCommissionProvincialExercise.valid,
    section196_13_without_statutory_prescription]

/-- Even where section 196(13) authority exists, exercising it in a
particular matter remains distinct from possessing the authority. -/
def section196_13_authorised_but_not_exercised :
    PublicServiceCommissionProvincialExercise where
  nominatedByProvincialPremier := True
  nationalLegislationPrescribesProvincialExercise := True
  authorisedToExerciseInProvince := True
  actuallyExercisesInRepresentedMatter := False

theorem section196_13_authority_does_not_compel_exercise :
    section196_13_authorised_but_not_exercised.valid ∧
    section196_13_authorised_but_not_exercised.authorisedToExerciseInProvince ∧
    ¬ section196_13_authorised_but_not_exercised.actuallyExercisesInRepresentedMatter := by
  simp [PublicServiceCommissionProvincialExercise.valid,
    section196_13_authorised_but_not_exercised]

/-- Section 197(3)–(4): political viewpoint is not a lawful basis for
favour or prejudice; provinces manage their administrations' personnel
within uniform public-service norms and standards. -/
/-- Section 197(3)–(4): political favour and prejudice are separate
prohibitions. Provincial responsibility is decomposed across the five
listed personnel actions and confined to members of the province's own
administration within uniform public-service norms and standards. -/
structure PublicServicePoliticalNeutralityAndProvincialControl where
  noEmployeeFavouredSolelyForPoliticalPartyOrCauseSupport : Prop
  noEmployeePrejudicedSolelyForPoliticalPartyOrCauseSupport : Prop
  provincialGovernmentResponsibleForRecruitment : Prop
  provincialGovernmentResponsibleForAppointment : Prop
  provincialGovernmentResponsibleForPromotion : Prop
  provincialGovernmentResponsibleForTransfer : Prop
  provincialGovernmentResponsibleForDismissal : Prop
  responsibilityConfinedToMembersInProvincialAdministration : Prop
  provincialResponsibilityWithinUniformPublicServiceNormsAndStandards : Prop

def PublicServicePoliticalNeutralityAndProvincialControl.valid
    (p : PublicServicePoliticalNeutralityAndProvincialControl) : Prop :=
  p.noEmployeeFavouredSolelyForPoliticalPartyOrCauseSupport ∧
  p.noEmployeePrejudicedSolelyForPoliticalPartyOrCauseSupport ∧
  p.provincialGovernmentResponsibleForRecruitment ∧
  p.provincialGovernmentResponsibleForAppointment ∧
  p.provincialGovernmentResponsibleForPromotion ∧
  p.provincialGovernmentResponsibleForTransfer ∧
  p.provincialGovernmentResponsibleForDismissal ∧
  p.responsibilityConfinedToMembersInProvincialAdministration ∧
  p.provincialResponsibilityWithinUniformPublicServiceNormsAndStandards


/-! ## Clause-level proof anchors: Sections 195–197 -/

/-- Section 195(1): the nine enumerated constitutional values are represented
as a finite list without collapsing their distinct content. -/
theorem section195_nine_enumerated_values :
    section195Values.length = 9 := by
  exact section195_has_nine_values

/-- Section 195(1): all twelve explicit service-standard limbs represented
by the model are cumulative requirements. -/
theorem section195_public_service_standards
    (s : PublicServiceStandards) (h : s.compliant) :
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
    s.pastImbalancesRedressed := h

/-- Section 195(2)–(6): scope, statutory implementation, the conditional
regulation of policy appointments, and relevant institutional differentiation. -/
theorem section195_legislative_framework
    (f : PublicAdministrationLegislativeFramework)
    (h : f.valid) :
    f.appliesToEverySphere ∧ f.appliesToOrgansOfState ∧
    f.appliesToPublicEnterprises ∧
    f.nationalLegislationEnsuresPromotionOfValues ∧
    f.policyAppointmentsNotPrecluded ∧
    (f.policyAppointmentsActuallyMadeInPublicService →
      f.policyAppointmentsInPublicServiceRegulatedByNationalLaw) ∧
    f.natureAndFunctionsTakenIntoAccountWhenRegulating := h

/-- Complete positive witness for every separate section 195(1)
standard. The twelve predicates preserve the text's distinct limbs rather
than compressing them into a single undifferentiated quality. -/
def section195_complete_public_service_standards : PublicServiceStandards where
  highStandardOfProfessionalEthicsPromotedAndMaintained := True
  efficientEconomicAndEffectiveResourceUsePromoted := True
  developmentOrientedAdministration := True
  servicesImpartialFairEquitableAndUnbiased := True
  respondsToPeoplesNeeds := True
  publicEncouragedToParticipateInPolicyMaking := True
  accountableAdministration := True
  timelyAccessibleAndAccurateInformationProvided := True
  goodHRManagementAndCareerDevelopment := True
  broadRepresentation := True
  employmentBasedOnAbilityObjectivityAndFairness := True
  pastImbalancesRedressed := True

theorem section195_complete_public_service_standards_are_compliant :
    section195_complete_public_service_standards.compliant := by
  simp [PublicServiceStandards.compliant,
    section195_complete_public_service_standards]

def section195_omits_professional_ethics : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    highStandardOfProfessionalEthicsPromotedAndMaintained := False }

theorem section195_professional_ethics_is_required :
    ¬ section195_omits_professional_ethics.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_professional_ethics,
    section195_complete_public_service_standards]

def section195_omits_efficient_resource_use : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    efficientEconomicAndEffectiveResourceUsePromoted := False }

theorem section195_efficient_economic_effective_resource_use_is_required :
    ¬ section195_omits_efficient_resource_use.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_efficient_resource_use,
    section195_complete_public_service_standards]

def section195_omits_development_orientation : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    developmentOrientedAdministration := False }

theorem section195_development_orientation_is_required :
    ¬ section195_omits_development_orientation.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_development_orientation,
    section195_complete_public_service_standards]

def section195_omits_fair_service_delivery : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    servicesImpartialFairEquitableAndUnbiased := False }

theorem section195_impartial_fair_equitable_service_is_required :
    ¬ section195_omits_fair_service_delivery.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_fair_service_delivery,
    section195_complete_public_service_standards]

def section195_omits_responsiveness : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    respondsToPeoplesNeeds := False }

theorem section195_responsiveness_to_peoples_needs_is_required :
    ¬ section195_omits_responsiveness.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_responsiveness,
    section195_complete_public_service_standards]

def section195_omits_public_policy_participation : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    publicEncouragedToParticipateInPolicyMaking := False }

theorem section195_public_policy_participation_is_required :
    ¬ section195_omits_public_policy_participation.compliant := by
  simp [PublicServiceStandards.compliant,
    section195_omits_public_policy_participation,
    section195_complete_public_service_standards]

def section195_omits_accountability : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    accountableAdministration := False }

theorem section195_accountability_is_required :
    ¬ section195_omits_accountability.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_accountability,
    section195_complete_public_service_standards]

def section195_omits_transparent_information : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    timelyAccessibleAndAccurateInformationProvided := False }

theorem section195_timely_accessible_accurate_information_is_required :
    ¬ section195_omits_transparent_information.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_transparent_information,
    section195_complete_public_service_standards]

def section195_omits_human_resource_development : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    goodHRManagementAndCareerDevelopment := False }

theorem section195_human_resource_and_career_development_is_required :
    ¬ section195_omits_human_resource_development.compliant := by
  simp [PublicServiceStandards.compliant,
    section195_omits_human_resource_development,
    section195_complete_public_service_standards]

def section195_omits_broad_representation : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    broadRepresentation := False }

theorem section195_broad_representation_is_required :
    ¬ section195_omits_broad_representation.compliant := by
  simp [PublicServiceStandards.compliant, section195_omits_broad_representation,
    section195_complete_public_service_standards]

def section195_omits_ability_objectivity_fairness : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    employmentBasedOnAbilityObjectivityAndFairness := False }

theorem section195_ability_objectivity_and_fairness_are_required :
    ¬ section195_omits_ability_objectivity_fairness.compliant := by
  simp [PublicServiceStandards.compliant,
    section195_omits_ability_objectivity_fairness,
    section195_complete_public_service_standards]

def section195_omits_redress_of_past_imbalances : PublicServiceStandards :=
  { section195_complete_public_service_standards with
    pastImbalancesRedressed := False }

theorem section195_redress_of_past_imbalances_is_required :
    ¬ section195_omits_redress_of_past_imbalances.compliant := by
  simp [PublicServiceStandards.compliant,
    section195_omits_redress_of_past_imbalances,
    section195_complete_public_service_standards]

def section195_scope_missing_sphere : PublicAdministrationLegislativeFramework :=
  { section195_no_policy_appointments with appliesToEverySphere := False }

theorem section195_principles_apply_in_every_sphere :
    ¬ section195_scope_missing_sphere.valid := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_scope_missing_sphere, section195_no_policy_appointments]

def section195_scope_missing_organs_of_state : PublicAdministrationLegislativeFramework :=
  { section195_no_policy_appointments with appliesToOrgansOfState := False }

theorem section195_principles_apply_to_organs_of_state :
    ¬ section195_scope_missing_organs_of_state.valid := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_scope_missing_organs_of_state, section195_no_policy_appointments]

def section195_scope_missing_public_enterprises : PublicAdministrationLegislativeFramework :=
  { section195_no_policy_appointments with appliesToPublicEnterprises := False }

theorem section195_principles_apply_to_public_enterprises :
    ¬ section195_scope_missing_public_enterprises.valid := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_scope_missing_public_enterprises, section195_no_policy_appointments]

def section195_missing_national_legislation : PublicAdministrationLegislativeFramework :=
  { section195_no_policy_appointments with
    nationalLegislationEnsuresPromotionOfValues := False }

theorem section195_national_legislation_must_ensure_promotion :
    ¬ section195_missing_national_legislation.valid := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_missing_national_legislation, section195_no_policy_appointments]

def section195_omits_nature_and_functions_factor : PublicAdministrationLegislativeFramework :=
  { section195_no_policy_appointments with
    natureAndFunctionsTakenIntoAccountWhenRegulating := False }

theorem section195_nature_and_functions_are_relevant_legislative_factors :
    ¬ section195_omits_nature_and_functions_factor.valid := by
  simp [PublicAdministrationLegislativeFramework.valid,
    section195_omits_nature_and_functions_factor,
    section195_no_policy_appointments]

/-- Section 196(1)–(5): singular national commission, independence,
non-interference, state protection, accountability and annual reporting. -/
theorem section196_commission_safeguards
    (c : PublicServiceCommissionSafeguards) (h : c.valid) :
    c.singleCommissionForRepublic ∧ c.independentAndImpartial ∧
    c.actsWithoutFearFavourOrPrejudice ∧
    c.servesEffectiveEfficientAdministrationAndProfessionalEthics ∧
    c.regulatedByNationalLegislation ∧ c.stateAssistsAndProtectsCommission ∧
    c.noInterferenceWithCommission ∧ c.accountableToNationalAssembly ∧
    c.reportsAtLeastAnnuallyToNationalAssembly ∧
    (c.activitiesInProvince →
      c.annualReportsToProvincialLegislatureForProvincialActivities) := h

def section196_no_provincial_activities_no_local_report :
    PublicServiceCommissionSafeguards where
  singleCommissionForRepublic := True
  independentAndImpartial := True
  actsWithoutFearFavourOrPrejudice := True
  servesEffectiveEfficientAdministrationAndProfessionalEthics := True
  regulatedByNationalLegislation := True
  stateAssistsAndProtectsCommission := True
  noInterferenceWithCommission := True
  accountableToNationalAssembly := True
  reportsAtLeastAnnuallyToNationalAssembly := True
  activitiesInProvince := False
  annualReportsToProvincialLegislatureForProvincialActivities := False

theorem section196_provincial_reporting_is_triggered_by_activities :
    section196_no_provincial_activities_no_local_report.valid ∧
    ¬ section196_no_provincial_activities_no_local_report.activitiesInProvince := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_no_provincial_activities_no_local_report]

def section196_provincial_activities_without_report :
    PublicServiceCommissionSafeguards where
  singleCommissionForRepublic := True
  independentAndImpartial := True
  actsWithoutFearFavourOrPrejudice := True
  servesEffectiveEfficientAdministrationAndProfessionalEthics := True
  regulatedByNationalLegislation := True
  stateAssistsAndProtectsCommission := True
  noInterferenceWithCommission := True
  accountableToNationalAssembly := True
  reportsAtLeastAnnuallyToNationalAssembly := True
  activitiesInProvince := True
  annualReportsToProvincialLegislatureForProvincialActivities := False

theorem section196_provincial_activity_requires_annual_report :
    ¬ section196_provincial_activities_without_report.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_provincial_activities_without_report]

/-- Section 196(4): the listed oversight, investigation, direction, reporting,
grievance and advisory functions remain separately represented. -/
theorem section196_commission_functions
    (f : PublicServiceCommissionFunctions) (h : f.valid) :
    f.promotesSection195ValuesThroughoutPublicService ∧
    f.investigatesMonitorsAndEvaluatesOrganisationAdministrationAndPersonnel ∧
    f.proposesMeasuresForEffectiveAndEfficientPerformance ∧
    f.directsPersonnelProceduresToComplyWithSection195 ∧
    f.reportsFindingsDirectionsAdviceAndComplianceEvaluation ∧
    f.investigatesAndEvaluatesPersonnelPracticesOnOwnAccordOrComplaint ∧
    f.reportsToRelevantExecutiveAuthorityAndLegislature ∧
    f.investigatesEmployeeGrievancesAndRecommendsRemedies ∧
    f.monitorsAdherenceToApplicablePublicServiceProcedures ∧
    f.advisesNationalAndProvincialOrgansOnPersonnelPractices := h

/-- Section 196(4)(g): the Commission's additional statutory powers/functions
are an express part of its constitutional function set, without inventing
the contents of any particular empowering Act. -/
theorem section196_additional_statutory_powers_require_act_route
    (f : PublicServiceCommissionFunctions) (h : f.additionalPowersRule)
    (hAct : f.anActPrescribesAdditionalPowersOrFunctions) :
    f.additionalPowersOrFunctionsPrescribedByActAreExercised :=
  h hAct

/-- The core Commission functions remain valid where no Act has prescribed
additional functions. This is a countermodel to treating paragraph (g) as a
duty to enact an additional statutory function set. -/
def section196_commission_without_additional_act :
    PublicServiceCommissionFunctions where
  promotesSection195ValuesThroughoutPublicService := True
  investigatesMonitorsAndEvaluatesOrganisationAdministrationAndPersonnel := True
  proposesMeasuresForEffectiveAndEfficientPerformance := True
  directsPersonnelProceduresToComplyWithSection195 := True
  reportsFindingsDirectionsAdviceAndComplianceEvaluation := True
  investigatesAndEvaluatesPersonnelPracticesOnOwnAccordOrComplaint := True
  reportsToRelevantExecutiveAuthorityAndLegislature := True
  investigatesEmployeeGrievancesAndRecommendsRemedies := True
  monitorsAdherenceToApplicablePublicServiceProcedures := True
  advisesNationalAndProvincialOrgansOnPersonnelPractices := True
  anActPrescribesAdditionalPowersOrFunctions := False
  additionalPowersOrFunctionsPrescribedByActAreExercised := False

theorem section196_additional_functions_are_conditional :
    section196_commission_without_additional_act.valid ∧
    ¬ section196_commission_without_additional_act.anActPrescribesAdditionalPowersOrFunctions := by
  simp [PublicServiceCommissionFunctions.valid,
    section196_commission_without_additional_act]

/-- Section 196(7): five national and nine provincial commissioners make
the constitutionally specified fourteen-member Commission. -/
theorem section196_fourteen_member_composition
    (c : PublicServiceCommissionComposition) (h : c.valid) :
    c.nationalCommissioners = 5 ∧ c.provincialCommissioners = 9 ∧
    c.totalCommissioners = 14 ∧
    c.totalCommissioners = c.nationalCommissioners + c.provincialCommissioners ∧
    c.nationalAssemblyApprovesFive ∧ c.eachProvincialPremierNominatesOne ∧
    c.allCommissionersAppointedByPresident := h

/-- Section 196(8)–(10): proportional committee recommendation, majority
approval in the relevant legislature and statutory procedure. -/
theorem section196_appointment_routes
    (a : PublicServiceCommissionAppointment) (h : a.valid) :
    (a.nationalCommissionerAppointment →
      a.recommendedByProportionallyComposedAssemblyCommittee ∧
      0 < a.totalNationalAssemblyMembers ∧
      a.nationalAssemblyApprovalVotes ≤ a.totalNationalAssemblyMembers ∧
      a.nationalAssemblyApprovalVotes * 2 > a.totalNationalAssemblyMembers) ∧
    (a.provincialNomineeAppointment →
      a.provincialNomineeRecommendedByProportionallyComposedCommittee ∧
      0 < a.totalProvincialLegislatureMembers ∧
      a.provincialLegislatureApprovalVotes ≤ a.totalProvincialLegislatureMembers ∧
      a.provincialLegislatureApprovalVotes * 2 > a.totalProvincialLegislatureMembers) ∧
    a.appointmentProcedureRegulatedByNationalAct := h

def section196_valid_commissioner_appointments :
    PublicServiceCommissionAppointment where
  nationalCommissionerAppointment := True
  recommendedByProportionallyComposedAssemblyCommittee := True
  nationalAssemblyApprovalVotes := 201
  totalNationalAssemblyMembers := 400
  provincialNomineeAppointment := True
  provincialNomineeRecommendedByProportionallyComposedCommittee := True
  provincialLegislatureApprovalVotes := 41
  totalProvincialLegislatureMembers := 80
  appointmentProcedureRegulatedByNationalAct := True

theorem section196_appointment_witness_meets_both_majority_routes :
    section196_valid_commissioner_appointments.valid := by
  simp [PublicServiceCommissionAppointment.valid,
    section196_valid_commissioner_appointments]

def section196_invalid_overcounted_assembly_appointment :
    PublicServiceCommissionAppointment where
  nationalCommissionerAppointment := True
  recommendedByProportionallyComposedAssemblyCommittee := True
  nationalAssemblyApprovalVotes := 401
  totalNationalAssemblyMembers := 400
  provincialNomineeAppointment := False
  provincialNomineeRecommendedByProportionallyComposedCommittee := False
  provincialLegislatureApprovalVotes := 0
  totalProvincialLegislatureMembers := 0
  appointmentProcedureRegulatedByNationalAct := True

theorem section196_assembly_votes_cannot_exceed_membership :
    ¬ section196_invalid_overcounted_assembly_appointment.valid := by
  simp [PublicServiceCommissionAppointment.valid,
    section196_invalid_overcounted_assembly_appointment]

def section196_invalid_unrecommended_appointment :
    PublicServiceCommissionAppointment where
  nationalCommissionerAppointment := True
  recommendedByProportionallyComposedAssemblyCommittee := False
  nationalAssemblyApprovalVotes := 0
  totalNationalAssemblyMembers := 400
  provincialNomineeAppointment := False
  provincialNomineeRecommendedByProportionallyComposedCommittee := False
  provincialLegislatureApprovalVotes := 0
  totalProvincialLegislatureMembers := 0
  appointmentProcedureRegulatedByNationalAct := True

theorem section196_national_appointment_requires_committee_recommendation :
    ¬ section196_invalid_unrecommended_appointment.valid := by
  simp [PublicServiceCommissionAppointment.valid,
    section196_invalid_unrecommended_appointment]

/-- Section 196(11)–(13): citizenship, fitness, relevant expertise,
five-year renewable-once tenure and the conditional removal route. -/
theorem section196_commissioner_eligibility_tenure_and_removal
    (c : PublicServiceCommissionerTenure) (h : c.valid) :
    c.womanOrMan ∧ c.southAfricanCitizen ∧ c.fitAndProper ∧
    c.knowledgeOrExperienceInAdministrationManagementOrPublicServices ∧
    c.termYears = 5 ∧ 1 ≤ c.termsServed ∧ c.termsServed ≤ 2 ∧
    c.additionalTermOnlyOnce ∧ c.appointedByPresident ∧
    (c.removalProposed →
      (c.misconductFoundByCommittee ∨ c.incapacityFoundByCommittee ∨
        c.incompetenceFoundByCommittee) ∧
      c.committeeBelongsToNationalOrRelevantProvincialLegislature) ∧
    (c.removalResolutionAdopted →
      c.removalProposed ∧
      0 < c.totalRelevantLegislatureMembers ∧
      c.removalResolutionVotes ≤ c.totalRelevantLegislatureMembers ∧
      c.removalResolutionVotes * 2 > c.totalRelevantLegislatureMembers) ∧
    (c.premierProvidesWrittenRemovalNotification →
      c.nominatedByPremier ∧ c.removalResolutionAdopted) ∧
    (c.presidentRemovesAfterResolutionOrPremierNotice ↔
      (c.removalResolutionAdopted ∧
        (¬ c.nominatedByPremier ∨ c.premierProvidesWrittenRemovalNotification))) := h

def section196_complete_safeguards : PublicServiceCommissionSafeguards where
  singleCommissionForRepublic := True
  independentAndImpartial := True
  actsWithoutFearFavourOrPrejudice := True
  servesEffectiveEfficientAdministrationAndProfessionalEthics := True
  regulatedByNationalLegislation := True
  stateAssistsAndProtectsCommission := True
  noInterferenceWithCommission := True
  accountableToNationalAssembly := True
  reportsAtLeastAnnuallyToNationalAssembly := True
  activitiesInProvince := True
  annualReportsToProvincialLegislatureForProvincialActivities := True

theorem section196_complete_safeguards_are_valid :
    section196_complete_safeguards.valid := by
  simp [PublicServiceCommissionSafeguards.valid, section196_complete_safeguards]

def section196_multiple_commissions_countermodel : PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with singleCommissionForRepublic := False }

theorem section196_requires_single_national_commission :
    ¬ section196_multiple_commissions_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_multiple_commissions_countermodel, section196_complete_safeguards]

def section196_commission_not_independent_countermodel : PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with independentAndImpartial := False }

theorem section196_commission_independence_and_impartiality_are_required :
    ¬ section196_commission_not_independent_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_commission_not_independent_countermodel, section196_complete_safeguards]

def section196_commission_not_fearless_countermodel : PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with actsWithoutFearFavourOrPrejudice := False }

theorem section196_commission_must_act_without_fear_favour_or_prejudice :
    ¬ section196_commission_not_fearless_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_commission_not_fearless_countermodel, section196_complete_safeguards]

def section196_commission_not_statutorily_regulated_countermodel :
    PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with regulatedByNationalLegislation := False }

theorem section196_commission_must_be_regulated_by_national_legislation :
    ¬ section196_commission_not_statutorily_regulated_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_commission_not_statutorily_regulated_countermodel,
    section196_complete_safeguards]

def section196_state_does_not_protect_commission_countermodel :
    PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with stateAssistsAndProtectsCommission := False }

theorem section196_state_must_assist_and_protect_commission :
    ¬ section196_state_does_not_protect_commission_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_state_does_not_protect_commission_countermodel,
    section196_complete_safeguards]

def section196_interference_not_prohibited_countermodel :
    PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with noInterferenceWithCommission := False }

theorem section196_interference_with_commission_is_prohibited :
    ¬ section196_interference_not_prohibited_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_interference_not_prohibited_countermodel,
    section196_complete_safeguards]

def section196_commission_not_accountable_countermodel :
    PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with accountableToNationalAssembly := False }

theorem section196_commission_is_accountable_to_assembly :
    ¬ section196_commission_not_accountable_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_commission_not_accountable_countermodel,
    section196_complete_safeguards]

def section196_commission_no_annual_national_report_countermodel :
    PublicServiceCommissionSafeguards :=
  { section196_complete_safeguards with reportsAtLeastAnnuallyToNationalAssembly := False }

theorem section196_commission_must_report_annually_to_assembly :
    ¬ section196_commission_no_annual_national_report_countermodel.valid := by
  simp [PublicServiceCommissionSafeguards.valid,
    section196_commission_no_annual_national_report_countermodel,
    section196_complete_safeguards]

def section196_complete_core_functions : PublicServiceCommissionFunctions where
  promotesSection195ValuesThroughoutPublicService := True
  investigatesMonitorsAndEvaluatesOrganisationAdministrationAndPersonnel := True
  proposesMeasuresForEffectiveAndEfficientPerformance := True
  directsPersonnelProceduresToComplyWithSection195 := True
  reportsFindingsDirectionsAdviceAndComplianceEvaluation := True
  investigatesAndEvaluatesPersonnelPracticesOnOwnAccordOrComplaint := True
  reportsToRelevantExecutiveAuthorityAndLegislature := True
  investigatesEmployeeGrievancesAndRecommendsRemedies := True
  monitorsAdherenceToApplicablePublicServiceProcedures := True
  advisesNationalAndProvincialOrgansOnPersonnelPractices := True
  anActPrescribesAdditionalPowersOrFunctions := False
  additionalPowersOrFunctionsPrescribedByActAreExercised := False

theorem section196_complete_core_functions_are_valid :
    section196_complete_core_functions.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_complete_core_functions]

def section196_omits_promotion_function : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    promotesSection195ValuesThroughoutPublicService := False }

theorem section196_commission_must_promote_section195_values :
    ¬ section196_omits_promotion_function.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_omits_promotion_function,
    section196_complete_core_functions]

def section196_omits_investigation_monitoring_evaluation :
    PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    investigatesMonitorsAndEvaluatesOrganisationAdministrationAndPersonnel := False }

theorem section196_commission_must_investigate_monitor_and_evaluate :
    ¬ section196_omits_investigation_monitoring_evaluation.valid := by
  simp [PublicServiceCommissionFunctions.valid,
    section196_omits_investigation_monitoring_evaluation,
    section196_complete_core_functions]

def section196_omits_performance_measures : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    proposesMeasuresForEffectiveAndEfficientPerformance := False }

theorem section196_commission_must_propose_performance_measures :
    ¬ section196_omits_performance_measures.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_omits_performance_measures,
    section196_complete_core_functions]

def section196_omits_personnel_directions : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    directsPersonnelProceduresToComplyWithSection195 := False }

theorem section196_commission_must_give_personnel_directions :
    ¬ section196_omits_personnel_directions.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_omits_personnel_directions,
    section196_complete_core_functions]

def section196_omits_activity_reporting : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    reportsFindingsDirectionsAdviceAndComplianceEvaluation := False }

theorem section196_commission_must_report_findings_and_compliance :
    ¬ section196_omits_activity_reporting.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_omits_activity_reporting,
    section196_complete_core_functions]

def section196_omits_practice_investigation : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    investigatesAndEvaluatesPersonnelPracticesOnOwnAccordOrComplaint := False }

theorem section196_commission_must_investigate_personnel_practices :
    ¬ section196_omits_practice_investigation.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_omits_practice_investigation,
    section196_complete_core_functions]

def section196_omits_executive_and_legislature_reporting :
    PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with reportsToRelevantExecutiveAuthorityAndLegislature := False }

theorem section196_commission_must_report_to_relevant_executive_and_legislature :
    ¬ section196_omits_executive_and_legislature_reporting.valid := by
  simp [PublicServiceCommissionFunctions.valid,
    section196_omits_executive_and_legislature_reporting,
    section196_complete_core_functions]

def section196_omits_employee_grievance_remedies : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    investigatesEmployeeGrievancesAndRecommendsRemedies := False }

theorem section196_commission_must_investigate_grievances_and_recommend_remedies :
    ¬ section196_omits_employee_grievance_remedies.valid := by
  simp [PublicServiceCommissionFunctions.valid,
    section196_omits_employee_grievance_remedies,
    section196_complete_core_functions]

def section196_omits_procedure_monitoring : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    monitorsAdherenceToApplicablePublicServiceProcedures := False }

theorem section196_commission_must_monitor_procedure_adherence :
    ¬ section196_omits_procedure_monitoring.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_omits_procedure_monitoring,
    section196_complete_core_functions]

def section196_omits_personnel_advice : PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    advisesNationalAndProvincialOrgansOnPersonnelPractices := False }

theorem section196_commission_must_advise_national_and_provincial_organs :
    ¬ section196_omits_personnel_advice.valid := by
  simp [PublicServiceCommissionFunctions.valid, section196_omits_personnel_advice,
    section196_complete_core_functions]

def section196_commission_additional_act_prescribed :
    PublicServiceCommissionFunctions :=
  { section196_complete_core_functions with
    anActPrescribesAdditionalPowersOrFunctions := True
    additionalPowersOrFunctionsPrescribedByActAreExercised := True }

theorem section196_additional_act_powers_are_recognised :
    section196_commission_additional_act_prescribed.additionalPowersRule := by
  intro _
  exact True.intro

def section196_commission_additional_act_power_omitted :
    PublicServiceCommissionFunctions :=
  { section196_commission_additional_act_prescribed with
    additionalPowersOrFunctionsPrescribedByActAreExercised := False }

theorem section196_prescribed_additional_act_powers_must_be_exercised :
    ¬ section196_commission_additional_act_power_omitted.additionalPowersRule := by
  intro h
  have hAct : section196_commission_additional_act_power_omitted.anActPrescribesAdditionalPowersOrFunctions := True.intro
  exact h hAct

def section196_complete_composition : PublicServiceCommissionComposition where
  nationalCommissioners := 5
  provincialCommissioners := 9
  totalCommissioners := 14
  nationalAssemblyApprovesFive := True
  eachProvincialPremierNominatesOne := True
  allCommissionersAppointedByPresident := True

theorem section196_complete_composition_is_valid :
    section196_complete_composition.valid := by
  simp [PublicServiceCommissionComposition.valid, section196_complete_composition]

def section196_wrong_national_commissioner_count : PublicServiceCommissionComposition :=
  { section196_complete_composition with nationalCommissioners := 4 }

theorem section196_five_national_commissioners_are_required :
    ¬ section196_wrong_national_commissioner_count.valid := by
  simp [PublicServiceCommissionComposition.valid,
    section196_wrong_national_commissioner_count, section196_complete_composition]

def section196_wrong_provincial_commissioner_count : PublicServiceCommissionComposition :=
  { section196_complete_composition with provincialCommissioners := 8 }

theorem section196_nine_provincial_commissioners_are_required :
    ¬ section196_wrong_provincial_commissioner_count.valid := by
  simp [PublicServiceCommissionComposition.valid,
    section196_wrong_provincial_commissioner_count, section196_complete_composition]

def section196_wrong_total_commissioner_count : PublicServiceCommissionComposition :=
  { section196_complete_composition with totalCommissioners := 13 }

theorem section196_fourteen_total_commissioners_are_required :
    ¬ section196_wrong_total_commissioner_count.valid := by
  simp [PublicServiceCommissionComposition.valid,
    section196_wrong_total_commissioner_count, section196_complete_composition]

def section196_five_not_approved_by_assembly : PublicServiceCommissionComposition :=
  { section196_complete_composition with nationalAssemblyApprovesFive := False }

theorem section196_five_national_commissioners_require_assembly_approval :
    ¬ section196_five_not_approved_by_assembly.valid := by
  simp [PublicServiceCommissionComposition.valid,
    section196_five_not_approved_by_assembly, section196_complete_composition]

def section196_not_each_premier_nominates_one : PublicServiceCommissionComposition :=
  { section196_complete_composition with eachProvincialPremierNominatesOne := False }

theorem section196_each_provincial_premier_nominates_one :
    ¬ section196_not_each_premier_nominates_one.valid := by
  simp [PublicServiceCommissionComposition.valid,
    section196_not_each_premier_nominates_one, section196_complete_composition]

def section196_not_all_president_appointed : PublicServiceCommissionComposition :=
  { section196_complete_composition with allCommissionersAppointedByPresident := False }

theorem section196_all_commissioners_are_presidentially_appointed :
    ¬ section196_not_all_president_appointed.valid := by
  simp [PublicServiceCommissionComposition.valid,
    section196_not_all_president_appointed, section196_complete_composition]

def section196_tenure_without_citizenship : PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    southAfricanCitizen := False }

theorem section196_commissioner_must_be_citizen :
    ¬ section196_tenure_without_citizenship.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_tenure_without_citizenship,
    section196_provincial_commissioner_before_removal_resolution]

def section196_tenure_without_fit_and_proper : PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    fitAndProper := False }

theorem section196_commissioner_must_be_fit_and_proper :
    ¬ section196_tenure_without_fit_and_proper.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_tenure_without_fit_and_proper,
    section196_provincial_commissioner_before_removal_resolution]

def section196_tenure_without_relevant_knowledge : PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    knowledgeOrExperienceInAdministrationManagementOrPublicServices := False }

theorem section196_commissioner_must_have_relevant_knowledge_or_experience :
    ¬ section196_tenure_without_relevant_knowledge.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_tenure_without_relevant_knowledge,
    section196_provincial_commissioner_before_removal_resolution]

def section196_three_terms_served : PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    termsServed := 3 }

theorem section196_commissioner_cannot_serve_three_terms :
    ¬ section196_three_terms_served.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_three_terms_served,
    section196_provincial_commissioner_before_removal_resolution]

def section196_wrong_five_year_term : PublicServiceCommissionerTenure :=
  { section196_provincial_commissioner_before_removal_resolution with
    termYears := 6 }

theorem section196_commissioner_term_is_five_years :
    ¬ section196_wrong_five_year_term.valid := by
  simp [PublicServiceCommissionerTenure.valid,
    section196_wrong_five_year_term,
    section196_provincial_commissioner_before_removal_resolution]

/-- Section 197(1)–(2): each constitutional feature of the public
service, its statutory functioning/structure, lawful-policy execution,
employment regulation and fair-pension entitlement is projected separately. -/
theorem section197_public_service_employment
    (e : PublicServiceEmployment) (h : e.compliant) :
    e.publicServiceExistsWithinPublicAdministrationForRepublic ∧
    e.publicServiceFunctionsInTermsOfNationalLegislation ∧
    e.publicServiceStructuredInTermsOfNationalLegislation ∧
    e.loyallyExecutesLawfulPoliciesOfGovernmentOfDay ∧
    e.employmentConditionsRegulatedByNationalLegislation ∧
    e.employeesEntitledToFairPension ∧
    e.fairPensionRegulatedByNationalLegislation := h

/-- Section 197(3)–(4): political neutrality and each provincial personnel
responsibility remain distinct constitutional propositions. -/
theorem section197_political_neutrality_and_provincial_control
    (p : PublicServicePoliticalNeutralityAndProvincialControl)
    (h : p.valid) :
    p.noEmployeeFavouredSolelyForPoliticalPartyOrCauseSupport ∧
    p.noEmployeePrejudicedSolelyForPoliticalPartyOrCauseSupport ∧
    p.provincialGovernmentResponsibleForRecruitment ∧
    p.provincialGovernmentResponsibleForAppointment ∧
    p.provincialGovernmentResponsibleForPromotion ∧
    p.provincialGovernmentResponsibleForTransfer ∧
    p.provincialGovernmentResponsibleForDismissal ∧
    p.responsibilityConfinedToMembersInProvincialAdministration ∧
    p.provincialResponsibilityWithinUniformPublicServiceNormsAndStandards := h

/-- Positive Section 197(1)–(2) witness containing only propositions stated
in the constitutional text. -/
def section197_complete_public_service_employment : PublicServiceEmployment where
  publicServiceExistsWithinPublicAdministrationForRepublic := True
  publicServiceFunctionsInTermsOfNationalLegislation := True
  publicServiceStructuredInTermsOfNationalLegislation := True
  loyallyExecutesLawfulPoliciesOfGovernmentOfDay := True
  employmentConditionsRegulatedByNationalLegislation := True
  employeesEntitledToFairPension := True
  fairPensionRegulatedByNationalLegislation := True

theorem section197_complete_public_service_employment_is_compliant :
    section197_complete_public_service_employment.compliant := by
  simp [PublicServiceEmployment.compliant, section197_complete_public_service_employment]

/-- Each Section 197(1)–(2) requirement has an independent omission
countermodel; no extra service-employment criteria are imported. -/
def section197_public_service_missing_constitutional_existence :
    PublicServiceEmployment :=
  { section197_complete_public_service_employment with
    publicServiceExistsWithinPublicAdministrationForRepublic := False }

theorem section197_public_service_must_exist_for_republic :
    ¬ section197_public_service_missing_constitutional_existence.compliant := by
  simp [PublicServiceEmployment.compliant,
    section197_public_service_missing_constitutional_existence,
    section197_complete_public_service_employment]

def section197_public_service_function_not_legislatively_governed :
    PublicServiceEmployment :=
  { section197_complete_public_service_employment with
    publicServiceFunctionsInTermsOfNationalLegislation := False }

theorem section197_public_service_function_must_follow_national_legislation :
    ¬ section197_public_service_function_not_legislatively_governed.compliant := by
  simp [PublicServiceEmployment.compliant,
    section197_public_service_function_not_legislatively_governed,
    section197_complete_public_service_employment]

def section197_public_service_structure_not_legislatively_governed :
    PublicServiceEmployment :=
  { section197_complete_public_service_employment with
    publicServiceStructuredInTermsOfNationalLegislation := False }

theorem section197_public_service_structure_must_follow_national_legislation :
    ¬ section197_public_service_structure_not_legislatively_governed.compliant := by
  simp [PublicServiceEmployment.compliant,
    section197_public_service_structure_not_legislatively_governed,
    section197_complete_public_service_employment]

def section197_public_service_disloyal_to_lawful_policy :
    PublicServiceEmployment :=
  { section197_complete_public_service_employment with
    loyallyExecutesLawfulPoliciesOfGovernmentOfDay := False }

theorem section197_public_service_must_execute_lawful_policy :
    ¬ section197_public_service_disloyal_to_lawful_policy.compliant := by
  simp [PublicServiceEmployment.compliant,
    section197_public_service_disloyal_to_lawful_policy,
    section197_complete_public_service_employment]

def section197_employment_conditions_not_legislatively_regulated :
    PublicServiceEmployment :=
  { section197_complete_public_service_employment with
    employmentConditionsRegulatedByNationalLegislation := False }

theorem section197_employment_conditions_require_national_legislation :
    ¬ section197_employment_conditions_not_legislatively_regulated.compliant := by
  simp [PublicServiceEmployment.compliant,
    section197_employment_conditions_not_legislatively_regulated,
    section197_complete_public_service_employment]

def section197_employees_without_fair_pension_entitlement :
    PublicServiceEmployment :=
  { section197_complete_public_service_employment with
    employeesEntitledToFairPension := False }

theorem section197_employees_are_entitled_to_fair_pension :
    ¬ section197_employees_without_fair_pension_entitlement.compliant := by
  simp [PublicServiceEmployment.compliant,
    section197_employees_without_fair_pension_entitlement,
    section197_complete_public_service_employment]

def section197_fair_pension_not_legislatively_regulated :
    PublicServiceEmployment :=
  { section197_complete_public_service_employment with
    fairPensionRegulatedByNationalLegislation := False }

theorem section197_fair_pension_must_be_legislatively_regulated :
    ¬ section197_fair_pension_not_legislatively_regulated.compliant := by
  simp [PublicServiceEmployment.compliant,
    section197_fair_pension_not_legislatively_regulated,
    section197_complete_public_service_employment]

/-- Positive witness for the two political-neutrality prohibitions and all
five provincial personnel responsibilities in Section 197(3)–(4). -/
def section197_complete_political_neutrality_and_provincial_control :
    PublicServicePoliticalNeutralityAndProvincialControl where
  noEmployeeFavouredSolelyForPoliticalPartyOrCauseSupport := True
  noEmployeePrejudicedSolelyForPoliticalPartyOrCauseSupport := True
  provincialGovernmentResponsibleForRecruitment := True
  provincialGovernmentResponsibleForAppointment := True
  provincialGovernmentResponsibleForPromotion := True
  provincialGovernmentResponsibleForTransfer := True
  provincialGovernmentResponsibleForDismissal := True
  responsibilityConfinedToMembersInProvincialAdministration := True
  provincialResponsibilityWithinUniformPublicServiceNormsAndStandards := True

theorem section197_complete_political_neutrality_and_provincial_control_is_valid :
    section197_complete_political_neutrality_and_provincial_control.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_complete_political_neutrality_and_provincial_control]

def section197_employee_favoured_for_political_support :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    noEmployeeFavouredSolelyForPoliticalPartyOrCauseSupport := False }

theorem section197_no_employee_favoured_for_political_support :
    ¬ section197_employee_favoured_for_political_support.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_employee_favoured_for_political_support,
    section197_complete_political_neutrality_and_provincial_control]

def section197_employee_prejudiced_for_political_support :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    noEmployeePrejudicedSolelyForPoliticalPartyOrCauseSupport := False }

theorem section197_no_employee_prejudiced_for_political_support :
    ¬ section197_employee_prejudiced_for_political_support.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_employee_prejudiced_for_political_support,
    section197_complete_political_neutrality_and_provincial_control]

def section197_provincial_recruitment_not_assigned :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    provincialGovernmentResponsibleForRecruitment := False }

theorem section197_provincial_government_responsible_for_recruitment :
    ¬ section197_provincial_recruitment_not_assigned.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_provincial_recruitment_not_assigned,
    section197_complete_political_neutrality_and_provincial_control]

def section197_provincial_appointment_not_assigned :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    provincialGovernmentResponsibleForAppointment := False }

theorem section197_provincial_government_responsible_for_appointment :
    ¬ section197_provincial_appointment_not_assigned.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_provincial_appointment_not_assigned,
    section197_complete_political_neutrality_and_provincial_control]

def section197_provincial_promotion_not_assigned :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    provincialGovernmentResponsibleForPromotion := False }

theorem section197_provincial_government_responsible_for_promotion :
    ¬ section197_provincial_promotion_not_assigned.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_provincial_promotion_not_assigned,
    section197_complete_political_neutrality_and_provincial_control]

def section197_provincial_transfer_not_assigned :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    provincialGovernmentResponsibleForTransfer := False }

theorem section197_provincial_government_responsible_for_transfer :
    ¬ section197_provincial_transfer_not_assigned.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_provincial_transfer_not_assigned,
    section197_complete_political_neutrality_and_provincial_control]

def section197_provincial_dismissal_not_assigned :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    provincialGovernmentResponsibleForDismissal := False }

theorem section197_provincial_government_responsible_for_dismissal :
    ¬ section197_provincial_dismissal_not_assigned.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_provincial_dismissal_not_assigned,
    section197_complete_political_neutrality_and_provincial_control]

def section197_provincial_responsibility_without_own_administration_scope :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    responsibilityConfinedToMembersInProvincialAdministration := False }

theorem section197_provincial_responsibility_is_confined_to_its_administration :
    ¬ section197_provincial_responsibility_without_own_administration_scope.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_provincial_responsibility_without_own_administration_scope,
    section197_complete_political_neutrality_and_provincial_control]

def section197_provincial_responsibility_without_uniform_norms :
    PublicServicePoliticalNeutralityAndProvincialControl :=
  { section197_complete_political_neutrality_and_provincial_control with
    provincialResponsibilityWithinUniformPublicServiceNormsAndStandards := False }

theorem section197_provincial_responsibility_requires_uniform_norms :
    ¬ section197_provincial_responsibility_without_uniform_norms.valid := by
  simp [PublicServicePoliticalNeutralityAndProvincialControl.valid,
    section197_provincial_responsibility_without_uniform_norms,
    section197_complete_political_neutrality_and_provincial_control]


end SouthAfricaConstitution.PublicAdministration
