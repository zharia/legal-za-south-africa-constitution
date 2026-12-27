import Lean

/-!
# Chapter 9: State Institutions Supporting Constitutional Democracy

The model records the six section 181 institutions, their common
independence/accountability guarantees, the appointment/removal thresholds,
and selected institution-specific constitutional functions.
-/

namespace SouthAfricaConstitution.Chapter9

/-- Ontology: `ZA-CONST:Institution`. -/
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

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:LegalStandard` and `ZA-CONST:Duty`. -/
structure InstitutionalIndependence where
  independent : Prop
  subjectOnlyToConstitutionAndLaw : Prop
  impartial : Prop
  exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice : Prop
  otherOrgansUseLegislativeMeasuresToAssistAndProtect : Prop
  otherOrgansUseOtherMeasuresToAssistAndProtect : Prop
  measuresEnsureIndependence : Prop
  measuresEnsureImpartiality : Prop
  measuresEnsureDignity : Prop
  measuresEnsureEffectiveness : Prop
  noPersonMayInterfereWithFunctioning : Prop
  noOrganOfStateMayInterfereWithFunctioning : Prop
  accountableToNationalAssembly : Prop
  reportsAtLeastAnnuallyToAssembly : Prop

def InstitutionalIndependence.compliant
    (i : InstitutionalIndependence) : Prop :=
  i.independent ∧
  i.subjectOnlyToConstitutionAndLaw ∧
  i.impartial ∧
  i.exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice ∧
  i.otherOrgansUseLegislativeMeasuresToAssistAndProtect ∧
  i.otherOrgansUseOtherMeasuresToAssistAndProtect ∧
  i.measuresEnsureIndependence ∧
  i.measuresEnsureImpartiality ∧
  i.measuresEnsureDignity ∧
  i.measuresEnsureEffectiveness ∧
  i.noPersonMayInterfereWithFunctioning ∧
  i.noOrganOfStateMayInterfereWithFunctioning ∧
  i.accountableToNationalAssembly ∧
  i.reportsAtLeastAnnuallyToAssembly

/-- Section 181(2)–(5) applies the common independence, assistance,
non-interference and accountability guarantees to every one of the six
institutions, rather than to an unspecified single institution. -/
structure AllInstitutionalIndependence where
  guarantees : Institution → InstitutionalIndependence

def AllInstitutionalIndependence.compliant
    (a : AllInstitutionalIndependence) : Prop :=
  ∀ institution, (a.guarantees institution).compliant

theorem section181_common_guarantees_apply_to_each_institution
    (a : AllInstitutionalIndependence) (h : a.compliant)
    (institution : Institution) :
    (a.guarantees institution).compliant :=
  h institution

def section181_example_common_guarantees : InstitutionalIndependence where
  independent := True
  subjectOnlyToConstitutionAndLaw := True
  impartial := True
  exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice := True
  otherOrgansUseLegislativeMeasuresToAssistAndProtect := True
  otherOrgansUseOtherMeasuresToAssistAndProtect := True
  measuresEnsureIndependence := True
  measuresEnsureImpartiality := True
  measuresEnsureDignity := True
  measuresEnsureEffectiveness := True
  noPersonMayInterfereWithFunctioning := True
  noOrganOfStateMayInterfereWithFunctioning := True
  accountableToNationalAssembly := True
  reportsAtLeastAnnuallyToAssembly := True

def section181_example_all_six_institutions :
    AllInstitutionalIndependence where
  guarantees := fun _ => section181_example_common_guarantees

theorem section181_all_six_guarantees_have_a_consistent_witness :
    section181_example_all_six_institutions.compliant := by
  intro institution
  simp [AllInstitutionalIndependence.compliant,
    section181_example_all_six_institutions,
    InstitutionalIndependence.compliant,
    section181_example_common_guarantees]

/-- Ontology: `ZA-CONST:LegalStandard` and `ZA-CONST:Procedure`. Section 193(1): baseline appointment qualifications. -/
structure Chapter9AppointmentQualifications where
  southAfricanCitizen : Prop
  fitAndProperForOffice : Prop
  otherStatutoryRequirementsPrescribed : Prop
  compliesWithOtherStatutoryRequirements : Prop

/-- Section 193(1): citizenship and fitness are unconditional baseline
requirements; additional national-law qualifications apply only when
national legislation actually prescribes them. -/
def Chapter9AppointmentQualifications.valid
    (q : Chapter9AppointmentQualifications) : Prop :=
  q.southAfricanCitizen ∧ q.fitAndProperForOffice ∧
  (q.otherStatutoryRequirementsPrescribed →
    q.compliesWithOtherStatutoryRequirements)

inductive AppointmentCategory where
  | publicProtectorOrAuditorGeneral
  | humanRightsGenderOrElectoralCommissionMember
  | otherCommissionMemberUnderNationalLaw
  deriving DecidableEq, Repr

structure NationalAssemblyAppointmentRecommendation where
  category : AppointmentCategory
  votesFor : Nat
  totalAssemblyMembers : Nat
  nominatedByProportionallyComposedCommittee : Prop
  presidentAppointsOnAssemblyRecommendation : Prop
  otherCommissionAppointmentProcedureUnderNationalLaw : Prop
  civilSocietyInvolvementMayBeProvided : Prop

def NationalAssemblyAppointmentRecommendation.thresholdMet
    (a : NationalAssemblyAppointmentRecommendation) : Prop :=
  match a.category with
  | .publicProtectorOrAuditorGeneral =>
      0 < a.totalAssemblyMembers ∧
      a.votesFor ≤ a.totalAssemblyMembers ∧
      a.votesFor * 100 ≥ a.totalAssemblyMembers * 60
  | .humanRightsGenderOrElectoralCommissionMember =>
      0 < a.totalAssemblyMembers ∧
      a.votesFor ≤ a.totalAssemblyMembers ∧
      a.votesFor * 2 > a.totalAssemblyMembers
  | .otherCommissionMemberUnderNationalLaw =>
      a.otherCommissionAppointmentProcedureUnderNationalLaw

def NationalAssemblyAppointmentRecommendation.valid
    (a : NationalAssemblyAppointmentRecommendation) : Prop :=
  a.thresholdMet ∧
  (a.category = .publicProtectorOrAuditorGeneral ∨
    a.category = .humanRightsGenderOrElectoralCommissionMember →
    a.nominatedByProportionallyComposedCommittee ∧
    a.presidentAppointsOnAssemblyRecommendation)

inductive RemovalGround where
  | misconduct
  | incapacity
  | incompetence
  deriving DecidableEq, Repr

structure Chapter9Removal where
  ground : RemovalGround
  committeeFindingGround : RemovalGround
  committeeFinding : Prop
  committeeFindingOnSpecifiedGround : Prop
  assemblyResolutionCallingForRemoval : Prop
  officeIsPublicProtectorOrAuditorGeneral : Prop
  votesFor : Nat
  totalAssemblyMembers : Nat
  presidentRemovesAfterResolution : Prop
  removalProceedingsStarted : Prop
  presidentSuspendsDuringProceedings : Prop

/-- Section 194 distinguishes the committee stage, the later Assembly
resolution, the President's mandatory removal on that resolution, and the
President's earlier discretionary suspension power. -/
def Chapter9Removal.valid (r : Chapter9Removal) : Prop :=
  (r.committeeFinding →
    r.committeeFindingOnSpecifiedGround ∧
    r.committeeFindingGround = r.ground) ∧
  (r.assemblyResolutionCallingForRemoval →
    r.committeeFinding ∧
    (r.officeIsPublicProtectorOrAuditorGeneral →
      0 < r.totalAssemblyMembers ∧
      r.votesFor ≤ r.totalAssemblyMembers ∧
      r.votesFor * 3 ≥ r.totalAssemblyMembers * 2) ∧
    (¬ r.officeIsPublicProtectorOrAuditorGeneral →
      0 < r.totalAssemblyMembers ∧
      r.votesFor ≤ r.totalAssemblyMembers ∧
      r.votesFor * 2 > r.totalAssemblyMembers)) ∧
  (r.presidentRemovesAfterResolution ↔
    r.assemblyResolutionCallingForRemoval) ∧
  (r.presidentSuspendsDuringProceedings →
    r.removalProceedingsStarted)

/-- Section 183: the Public Protector has a seven-year non-renewable term. -/
structure PublicProtectorTenure where
  yearsInOffice : Nat
  nonRenewable : Prop

def PublicProtectorTenure.valid (t : PublicProtectorTenure) : Prop :=
  t.yearsInOffice = 7 ∧ t.nonRenewable

structure PublicProtectorFunctions where
  powerToInvestigateImproperStateOrPublicAdministrationConduct : Prop
  powerToReportOnThatConduct : Prop
  powerToTakeAppropriateRemedialAction : Prop
  powersRegulatedByNationalLegislation : Prop
  investigationActuallyOccurs : Prop
  reportActuallyIssued : Prop
  remedialActionActuallyTaken : Prop
  doesNotInvestigateCourtDecisions : Prop
  accessibleToAllPersonsAndCommunities : Prop
  reportsOpenToPublicUnlessExceptionalStatutoryConfidentiality : Prop
  nationalLegislationPrescribesAdditionalPowers : Prop
  hasAdditionalPowersPrescribedByNationalLegislation : Prop

/-- Section 182(1) vests powers in the Public Protector; it does not require
every listed power to be exercised in every case. Accessibility and the
public-report rule are separate continuing constraints. -/
def PublicProtectorFunctions.compliant
    (p : PublicProtectorFunctions) : Prop :=
  p.powerToInvestigateImproperStateOrPublicAdministrationConduct ∧
  p.powerToReportOnThatConduct ∧ p.powerToTakeAppropriateRemedialAction ∧
  p.powersRegulatedByNationalLegislation ∧
  p.doesNotInvestigateCourtDecisions ∧
  p.accessibleToAllPersonsAndCommunities ∧
  p.reportsOpenToPublicUnlessExceptionalStatutoryConfidentiality

/-- Section 182(1)(a) and (3): a particular investigation must concern
conduct in state affairs or public administration in any sphere; the conduct
must be alleged or suspected to be improper or to result in impropriety or
prejudice; court decisions are outside the investigative power. -/
structure PublicProtectorInvestigationScope where
  conductInStateAffairs : Prop
  publicAdministrationInAnySphereOfGovernment : Prop
  conductAllegedOrSuspected : Prop
  conductImproperOrResultsInImproprietyOrPrejudice : Prop
  conductIsCourtDecision : Prop
  mayInvestigateThisConduct : Prop
  investigationActuallyOccurs : Prop

def PublicProtectorInvestigationScope.withinPower
    (s : PublicProtectorInvestigationScope) : Prop :=
  (s.mayInvestigateThisConduct →
    (s.conductInStateAffairs ∨
      s.publicAdministrationInAnySphereOfGovernment) ∧
    s.conductAllegedOrSuspected ∧
    s.conductImproperOrResultsInImproprietyOrPrejudice ∧
    ¬ s.conductIsCourtDecision) ∧
  (s.investigationActuallyOccurs → s.mayInvestigateThisConduct)

theorem section182_investigation_scope_is_limited
    (s : PublicProtectorInvestigationScope) (h : s.withinPower) :
    (s.mayInvestigateThisConduct →
      (s.conductInStateAffairs ∨
        s.publicAdministrationInAnySphereOfGovernment) ∧
      s.conductAllegedOrSuspected ∧
      s.conductImproperOrResultsInImproprietyOrPrejudice ∧
      ¬ s.conductIsCourtDecision) ∧
    (s.investigationActuallyOccurs → s.mayInvestigateThisConduct) := h

def section182_investigation_of_provincial_administration :
    PublicProtectorInvestigationScope where
  conductInStateAffairs := False
  publicAdministrationInAnySphereOfGovernment := True
  conductAllegedOrSuspected := True
  conductImproperOrResultsInImproprietyOrPrejudice := True
  conductIsCourtDecision := False
  mayInvestigateThisConduct := True
  investigationActuallyOccurs := True

theorem section182_provincial_public_administration_is_within_scope :
    section182_investigation_of_provincial_administration.withinPower := by
  simp [PublicProtectorInvestigationScope.withinPower,
    section182_investigation_of_provincial_administration]

def section182_court_decision_investigation_attempt :
    PublicProtectorInvestigationScope where
  conductInStateAffairs := True
  publicAdministrationInAnySphereOfGovernment := False
  conductAllegedOrSuspected := True
  conductImproperOrResultsInImproprietyOrPrejudice := True
  conductIsCourtDecision := True
  mayInvestigateThisConduct := True
  investigationActuallyOccurs := False

theorem section182_court_decisions_are_excluded_from_investigative_power :
    ¬ section182_court_decision_investigation_attempt.withinPower := by
  simp [PublicProtectorInvestigationScope.withinPower,
    section182_court_decision_investigation_attempt]

def section182_unalleged_conduct_investigation_attempt :
    PublicProtectorInvestigationScope where
  conductInStateAffairs := True
  publicAdministrationInAnySphereOfGovernment := False
  conductAllegedOrSuspected := False
  conductImproperOrResultsInImproprietyOrPrejudice := True
  conductIsCourtDecision := False
  mayInvestigateThisConduct := True
  investigationActuallyOccurs := False

theorem section182_alleged_or_suspected_condition_is_required :
    ¬ section182_unalleged_conduct_investigation_attempt.withinPower := by
  simp [PublicProtectorInvestigationScope.withinPower,
    section182_unalleged_conduct_investigation_attempt]

/-- Section 182(2): additional powers prescribed by national legislation
attach when such legislation prescribes them; the Constitution does not
require Parliament to prescribe additional powers in every instance. -/
def PublicProtectorFunctions.additionalPowersRule
    (p : PublicProtectorFunctions) : Prop :=
  p.nationalLegislationPrescribesAdditionalPowers →
    p.hasAdditionalPowersPrescribedByNationalLegislation

theorem section182_additional_statutory_powers
    (p : PublicProtectorFunctions)
    (h : p.additionalPowersRule)
    (hPrescribed : p.nationalLegislationPrescribesAdditionalPowers) :
    p.hasAdditionalPowersPrescribedByNationalLegislation :=
  h hPrescribed

/-- The Public Protector may possess all three section 182(1) powers
without investigating, reporting or taking remedial action in a particular
represented case. -/
def section182_powers_without_current_exercise : PublicProtectorFunctions where
  powerToInvestigateImproperStateOrPublicAdministrationConduct := True
  powerToReportOnThatConduct := True
  powerToTakeAppropriateRemedialAction := True
  powersRegulatedByNationalLegislation := True
  investigationActuallyOccurs := False
  reportActuallyIssued := False
  remedialActionActuallyTaken := False
  doesNotInvestigateCourtDecisions := True
  accessibleToAllPersonsAndCommunities := True
  reportsOpenToPublicUnlessExceptionalStatutoryConfidentiality := True
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section182_power_does_not_compel_exercise :
    section182_powers_without_current_exercise.compliant ∧
    ¬ section182_powers_without_current_exercise.investigationActuallyOccurs ∧
    ¬ section182_powers_without_current_exercise.reportActuallyIssued ∧
    ¬ section182_powers_without_current_exercise.remedialActionActuallyTaken := by
  simp [PublicProtectorFunctions.compliant,
    section182_powers_without_current_exercise]

def section182_powers_without_statutory_regulation :=
  { section182_powers_without_current_exercise with
    powersRegulatedByNationalLegislation := False }

theorem section182_primary_powers_require_national_legislative_regulation :
    ¬ section182_powers_without_statutory_regulation.compliant := by
  simp [PublicProtectorFunctions.compliant,
    section182_powers_without_statutory_regulation,
    section182_powers_without_current_exercise]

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

/-- Section 184(3): at least once each year, the Commission must require
relevant organs of state to report measures taken towards realising the
seven enumerated socio-economic rights. Additional categories may also be
requested; the seven constitutional categories may not be omitted. -/
structure Section184AnnualInformationRequest where
  requestMadeAtLeastOnceEachYear : Prop
  directedToRelevantOrgansOfState : Prop
  concernsMeasuresTakenTowardsRealisation : Prop
  requestedCategories : List AnnualHumanRightsInformation

def Section184AnnualInformationRequest.valid
    (r : Section184AnnualInformationRequest) : Prop :=
  r.requestMadeAtLeastOnceEachYear ∧
  r.directedToRelevantOrgansOfState ∧
  r.concernsMeasuresTakenTowardsRealisation ∧
  (∀ category, category ∈ section184AnnualInformation →
    category ∈ r.requestedCategories)

def section184_complete_annual_information_request :
    Section184AnnualInformationRequest where
  requestMadeAtLeastOnceEachYear := True
  directedToRelevantOrgansOfState := True
  concernsMeasuresTakenTowardsRealisation := True
  requestedCategories := section184AnnualInformation

theorem section184_annual_request_covers_all_seven_rights
    (r : Section184AnnualInformationRequest) (h : r.valid) :
    ∀ category, category ∈ section184AnnualInformation →
      category ∈ r.requestedCategories := h.2.2.2

def section184_annual_request_omitting_environment :
    Section184AnnualInformationRequest where
  requestMadeAtLeastOnceEachYear := True
  directedToRelevantOrgansOfState := True
  concernsMeasuresTakenTowardsRealisation := True
  requestedCategories :=
    [ .housing, .healthCare, .food, .water, .socialSecurity, .education ]

theorem section184_annual_request_must_include_environment :
    ¬ section184_annual_request_omitting_environment.valid := by
  simp [Section184AnnualInformationRequest.valid,
    section184_annual_request_omitting_environment,
    section184AnnualInformation]

structure SouthAfricanHumanRightsCommissionFunctions where
  promotesRespectAndCultureOfHumanRights : Prop
  promotesProtectionDevelopmentAndAttainment : Prop
  monitorsAndAssessesObservance : Prop
  annualInformationRequest : Section184AnnualInformationRequest
  powerToInvestigateAndReportOnHumanRightsObservance : Prop
  powerToTakeStepsToSecureAppropriateRedress : Prop
  powerToResearchAndEducate : Prop
  powersRegulatedByNationalLegislation : Prop
  powersNecessaryToPerformFunctions : Prop
  investigationAndReportingActuallyOccurs : Prop
  redressStepsActuallyTaken : Prop
  researchOrEducationActuallyOccurs : Prop
  nationalLegislationPrescribesAdditionalPowers : Prop
  hasAdditionalPowersPrescribedByNationalLegislation : Prop

/-- Section 184(1) and (3) impose institutional duties. Subsection (2)
vests powers to investigate/report, secure redress, research and educate;
those powers need not all be exercised in every represented case. -/
def SouthAfricanHumanRightsCommissionFunctions.compliant
    (h : SouthAfricanHumanRightsCommissionFunctions) : Prop :=
  h.promotesRespectAndCultureOfHumanRights ∧
  h.promotesProtectionDevelopmentAndAttainment ∧
  h.monitorsAndAssessesObservance ∧
  h.annualInformationRequest.valid ∧
  h.powerToInvestigateAndReportOnHumanRightsObservance ∧
  h.powerToTakeStepsToSecureAppropriateRedress ∧
  h.powerToResearchAndEducate ∧
  h.powersRegulatedByNationalLegislation ∧
  h.powersNecessaryToPerformFunctions

/-- Section 184(4): statutory additions attach if national legislation
prescribes them; the Constitution does not require an additional statutory
power to be created in every case. -/
def SouthAfricanHumanRightsCommissionFunctions.additionalPowersRule
    (h : SouthAfricanHumanRightsCommissionFunctions) : Prop :=
  h.nationalLegislationPrescribesAdditionalPowers →
    h.hasAdditionalPowersPrescribedByNationalLegislation

theorem section184_additional_statutory_powers
    (h : SouthAfricanHumanRightsCommissionFunctions)
    (proof : h.additionalPowersRule)
    (hPrescribed : h.nationalLegislationPrescribesAdditionalPowers) :
    h.hasAdditionalPowersPrescribedByNationalLegislation :=
  proof hPrescribed

/-- The Commission can hold its subsection (2) powers without exercising
investigation/report, redress or research/education powers in every case. -/
def section184_powers_without_current_exercise :
    SouthAfricanHumanRightsCommissionFunctions where
  promotesRespectAndCultureOfHumanRights := True
  promotesProtectionDevelopmentAndAttainment := True
  monitorsAndAssessesObservance := True
  annualInformationRequest := section184_complete_annual_information_request
  powerToInvestigateAndReportOnHumanRightsObservance := True
  powerToTakeStepsToSecureAppropriateRedress := True
  powerToResearchAndEducate := True
  powersRegulatedByNationalLegislation := True
  powersNecessaryToPerformFunctions := True
  investigationAndReportingActuallyOccurs := False
  redressStepsActuallyTaken := False
  researchOrEducationActuallyOccurs := False
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section184_power_does_not_compel_exercise :
    section184_powers_without_current_exercise.compliant ∧
    ¬ section184_powers_without_current_exercise.investigationAndReportingActuallyOccurs ∧
    ¬ section184_powers_without_current_exercise.redressStepsActuallyTaken ∧
    ¬ section184_powers_without_current_exercise.researchOrEducationActuallyOccurs := by
  simp [SouthAfricanHumanRightsCommissionFunctions.compliant,
    Section184AnnualInformationRequest.valid,
    section184_complete_annual_information_request,
    section184AnnualInformation,
    section184_powers_without_current_exercise]

theorem section184_powers_require_regulation_and_functional_necessity
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.powersRegulatedByNationalLegislation ∧
      h.powersNecessaryToPerformFunctions := by
  rcases proof with ⟨_, _, _, _, _, _, _, hRegulated, hNecessary⟩
  exact ⟨hRegulated, hNecessary⟩

def section184_powers_without_statutory_regulation :=
  { section184_powers_without_current_exercise with
    powersRegulatedByNationalLegislation := False }

theorem section184_powers_require_national_legislative_regulation :
    ¬ section184_powers_without_statutory_regulation.compliant := by
  simp [SouthAfricanHumanRightsCommissionFunctions.compliant,
    Section184AnnualInformationRequest.valid,
    section184_complete_annual_information_request,
    section184AnnualInformation,
    section184_powers_without_statutory_regulation,
    section184_powers_without_current_exercise]

def section184_powers_not_necessary_for_functions :=
  { section184_powers_without_current_exercise with
    powersNecessaryToPerformFunctions := False }

theorem section184_powers_must_be_necessary_to_perform_functions :
    ¬ section184_powers_not_necessary_for_functions.compliant := by
  simp [SouthAfricanHumanRightsCommissionFunctions.compliant,
    Section184AnnualInformationRequest.valid,
    section184_complete_annual_information_request,
    section184AnnualInformation,
    section184_powers_not_necessary_for_functions,
    section184_powers_without_current_exercise]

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
  reportsOnNationalAndProvincialDepartments : Prop
  reportsOnMunicipalities : Prop
  reportsOnOtherStatutorilyRequiredEntities : Prop
  reportsToInterestedLegislatures : Prop
  reportsMadePublic : Prop
  nationalLegislationPrescribesAdditionalPowers : Prop
  hasAdditionalPowersPrescribedByNationalLegislation : Prop

/-- Section 188(1) imposes the mandatory audit remit and subsection (3)
requires reporting. The additional powers in subsection (4) depend on what
national legislation prescribes and are not a prerequisite to compliance. -/
def AuditorGeneralFunctions.compliant
    (a : AuditorGeneralFunctions) : Prop :=
  a.auditsNationalAndProvincialDepartments ∧ a.auditsMunicipalities ∧
  a.auditsOtherStatutorilyRequiredEntities ∧
  a.reportsOnNationalAndProvincialDepartments ∧
  a.reportsOnMunicipalities ∧
  a.reportsOnOtherStatutorilyRequiredEntities ∧
  a.reportsToInterestedLegislatures ∧ a.reportsMadePublic

def AuditorGeneralFunctions.additionalPowersRule
    (a : AuditorGeneralFunctions) : Prop :=
  a.nationalLegislationPrescribesAdditionalPowers →
    a.hasAdditionalPowersPrescribedByNationalLegislation

structure ElectoralCommissionFunctions where
  managesNationalProvincialAndMunicipalElections : Prop
  ensuresFreeAndFairElections : Prop
  declaresResultsWithinStatutoryPeriod : Prop
  nationalLegislationPrescribesAdditionalPowers : Prop
  hasAdditionalPowersPrescribedByNationalLegislation : Prop

/-- Section 190(1) duties stand independently of subsection (2)'s
legislatively prescribed additional powers. -/
def ElectoralCommissionFunctions.compliant
    (e : ElectoralCommissionFunctions) : Prop :=
  e.managesNationalProvincialAndMunicipalElections ∧
  e.ensuresFreeAndFairElections ∧ e.declaresResultsWithinStatutoryPeriod

def ElectoralCommissionFunctions.additionalPowersRule
    (e : ElectoralCommissionFunctions) : Prop :=
  e.nationalLegislationPrescribesAdditionalPowers →
    e.hasAdditionalPowersPrescribedByNationalLegislation


structure CulturalReligiousLinguisticCommissionFunctions where
  promotesRespectForCommunityRights : Prop
  promotesPeace : Prop
  promotesFriendship : Prop
  promotesHumanity : Prop
  promotesTolerance : Prop
  promotesNationalUnity : Prop
  primaryObjectsBasedOnEquality : Prop
  primaryObjectsBasedOnNonDiscrimination : Prop
  primaryObjectsBasedOnFreeAssociation : Prop
  recommendsCouncilsInAccordanceWithNationalLegislation : Prop
  powersRegulatedByNationalLegislation : Prop
  powersNecessaryToAchievePrimaryObjects : Prop
  mayMonitor : Prop
  mayInvestigate : Prop
  mayResearch : Prop
  mayEducate : Prop
  mayLobby : Prop
  mayAdvise : Prop
  mayReportOnCommunityRightsIssues : Prop
  thosePowersActuallyExercised : Prop
  nationalLegislationPrescribesAdditionalPowers : Prop
  hasAdditionalPowersPrescribedByNationalLegislation : Prop

/-- Section 185(1) separates the three primary objects and their listed
foundational values. Subsection (2) vests seven distinct powers, regulated
by national legislation and necessary to achieve those objects; it does not
require every power to be exercised in every represented matter. -/
def CulturalReligiousLinguisticCommissionFunctions.compliant
    (c : CulturalReligiousLinguisticCommissionFunctions) : Prop :=
  c.promotesRespectForCommunityRights ∧
  c.promotesPeace ∧
  c.promotesFriendship ∧
  c.promotesHumanity ∧
  c.promotesTolerance ∧
  c.promotesNationalUnity ∧
  c.primaryObjectsBasedOnEquality ∧
  c.primaryObjectsBasedOnNonDiscrimination ∧
  c.primaryObjectsBasedOnFreeAssociation ∧
  c.recommendsCouncilsInAccordanceWithNationalLegislation ∧
  c.powersRegulatedByNationalLegislation ∧
  c.powersNecessaryToAchievePrimaryObjects ∧
  c.mayMonitor ∧
  c.mayInvestigate ∧
  c.mayResearch ∧
  c.mayEducate ∧
  c.mayLobby ∧
  c.mayAdvise ∧
  c.mayReportOnCommunityRightsIssues

def CulturalReligiousLinguisticCommissionFunctions.additionalPowersRule
    (c : CulturalReligiousLinguisticCommissionFunctions) : Prop :=
  c.nationalLegislationPrescribesAdditionalPowers →
    c.hasAdditionalPowersPrescribedByNationalLegislation

theorem section185_additional_statutory_powers
    (c : CulturalReligiousLinguisticCommissionFunctions)
    (h : c.additionalPowersRule)
    (hPrescribed : c.nationalLegislationPrescribesAdditionalPowers) :
    c.hasAdditionalPowersPrescribedByNationalLegislation :=
  h hPrescribed

theorem section185_powers_need_not_be_exercised_in_every_matter
    (c : CulturalReligiousLinguisticCommissionFunctions)
    (h : c.compliant) :
    c.powersRegulatedByNationalLegislation ∧
    c.powersNecessaryToAchievePrimaryObjects ∧
    c.mayMonitor ∧
    c.mayInvestigate ∧
    c.mayResearch ∧
    c.mayEducate ∧
    c.mayLobby ∧
    c.mayAdvise ∧
    c.mayReportOnCommunityRightsIssues := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hRegulated,
    hNecessary, hMonitor, hInvestigate, hResearch, hEducate,
    hLobby, hAdvise, hReport⟩
  exact ⟨hRegulated, hNecessary, hMonitor, hInvestigate, hResearch,
    hEducate, hLobby, hAdvise, hReport⟩

/-- The Commission's section 185(2) powers can exist without every listed
power being exercised in a particular matter. -/
def section185_powers_without_current_exercise :
    CulturalReligiousLinguisticCommissionFunctions where
  promotesRespectForCommunityRights := True
  promotesPeace := True
  promotesFriendship := True
  promotesHumanity := True
  promotesTolerance := True
  promotesNationalUnity := True
  primaryObjectsBasedOnEquality := True
  primaryObjectsBasedOnNonDiscrimination := True
  primaryObjectsBasedOnFreeAssociation := True
  recommendsCouncilsInAccordanceWithNationalLegislation := True
  powersRegulatedByNationalLegislation := True
  powersNecessaryToAchievePrimaryObjects := True
  mayMonitor := True
  mayInvestigate := True
  mayResearch := True
  mayEducate := True
  mayLobby := True
  mayAdvise := True
  mayReportOnCommunityRightsIssues := True
  thosePowersActuallyExercised := False
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section185_power_does_not_compel_exercise :
    section185_powers_without_current_exercise.compliant ∧
    ¬ section185_powers_without_current_exercise.thosePowersActuallyExercised := by
  simp [CulturalReligiousLinguisticCommissionFunctions.compliant,
    section185_powers_without_current_exercise]

def section185_powers_without_statutory_regulation :=
  { section185_powers_without_current_exercise with
    powersRegulatedByNationalLegislation := False }

theorem section185_powers_require_national_legislative_regulation :
    ¬ section185_powers_without_statutory_regulation.compliant := by
  simp [CulturalReligiousLinguisticCommissionFunctions.compliant,
    section185_powers_without_statutory_regulation,
    section185_powers_without_current_exercise]

def section185_powers_without_functional_necessity :=
  { section185_powers_without_current_exercise with
    powersNecessaryToAchievePrimaryObjects := False }

theorem section185_powers_must_be_necessary_for_primary_objects :
    ¬ section185_powers_without_functional_necessity.compliant := by
  simp [CulturalReligiousLinguisticCommissionFunctions.compliant,
    section185_powers_without_functional_necessity,
    section185_powers_without_current_exercise]

def section185_missing_free_association :
    CulturalReligiousLinguisticCommissionFunctions where
  promotesRespectForCommunityRights := True
  promotesPeace := True
  promotesFriendship := True
  promotesHumanity := True
  promotesTolerance := True
  promotesNationalUnity := True
  primaryObjectsBasedOnEquality := True
  primaryObjectsBasedOnNonDiscrimination := True
  primaryObjectsBasedOnFreeAssociation := False
  recommendsCouncilsInAccordanceWithNationalLegislation := True
  powersRegulatedByNationalLegislation := True
  powersNecessaryToAchievePrimaryObjects := True
  mayMonitor := True
  mayInvestigate := True
  mayResearch := True
  mayEducate := True
  mayLobby := True
  mayAdvise := True
  mayReportOnCommunityRightsIssues := True
  thosePowersActuallyExercised := False
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section185_free_association_is_a_distinct_primary_basis :
    ¬ section185_missing_free_association.compliant := by
  simp [CulturalReligiousLinguisticCommissionFunctions.compliant,
    section185_missing_free_association]

structure GenderEqualityCommissionFunctions where
  promotesRespectForGenderEquality : Prop
  promotesProtectionDevelopmentAndAttainmentOfGenderEquality : Prop
  powersRegulatedByNationalLegislation : Prop
  powersNecessaryToAchievePrimaryObjects : Prop
  mayMonitor : Prop
  mayInvestigate : Prop
  mayResearch : Prop
  mayEducate : Prop
  mayLobby : Prop
  mayAdvise : Prop
  mayReportOnGenderEqualityIssues : Prop
  thosePowersActuallyExercised : Prop
  nationalLegislationPrescribesAdditionalPowers : Prop
  hasAdditionalPowersPrescribedByNationalLegislation : Prop

/-- Section 187(1) states mandatory equality-promotion functions; subsection
(2) vests seven distinct powers, regulated by national legislation and
necessary to achieve those primary objects. Possession does not require
exercise of every power in every matter. -/
def GenderEqualityCommissionFunctions.compliant
    (g : GenderEqualityCommissionFunctions) : Prop :=
  g.promotesRespectForGenderEquality ∧
  g.promotesProtectionDevelopmentAndAttainmentOfGenderEquality ∧
  g.powersRegulatedByNationalLegislation ∧
  g.powersNecessaryToAchievePrimaryObjects ∧
  g.mayMonitor ∧
  g.mayInvestigate ∧
  g.mayResearch ∧
  g.mayEducate ∧
  g.mayLobby ∧
  g.mayAdvise ∧
  g.mayReportOnGenderEqualityIssues

def GenderEqualityCommissionFunctions.additionalPowersRule
    (g : GenderEqualityCommissionFunctions) : Prop :=
  g.nationalLegislationPrescribesAdditionalPowers →
    g.hasAdditionalPowersPrescribedByNationalLegislation

theorem section187_additional_statutory_powers
    (g : GenderEqualityCommissionFunctions)
    (h : g.additionalPowersRule)
    (hPrescribed : g.nationalLegislationPrescribesAdditionalPowers) :
    g.hasAdditionalPowersPrescribedByNationalLegislation :=
  h hPrescribed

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


/-! ## Remaining Chapter 9 appointment and institution-specific safeguards -/

/-- Section 185(2)–(3): the Cultural, Religious and Linguistic Communities
Commission may report matters to the SAHRC and has further statutory powers. -/
structure CulturalCommunityCommissionAdditionalPowers where
  mayReportMatterToSouthAfricanHumanRightsCommissionForInvestigation : Prop
  matterFallsWithinCommissionPowersAndFunctions : Prop
  reportActuallyMade : Prop
  nationalLegislationPrescribesAdditionalPowers : Prop
  hasAdditionalPowersPrescribedByNationalLegislation : Prop

/-- Section 185(3) confers a reporting power, not a duty to refer every
matter. If a report is made under this power, the matter must fall within
the Commission's powers and functions. -/
def CulturalCommunityCommissionAdditionalPowers.valid
    (p : CulturalCommunityCommissionAdditionalPowers) : Prop :=
  p.mayReportMatterToSouthAfricanHumanRightsCommissionForInvestigation ∧
  (p.reportActuallyMade →
    p.matterFallsWithinCommissionPowersAndFunctions)

def CulturalCommunityCommissionAdditionalPowers.additionalPowersRule
    (p : CulturalCommunityCommissionAdditionalPowers) : Prop :=
  p.nationalLegislationPrescribesAdditionalPowers →
    p.hasAdditionalPowersPrescribedByNationalLegislation

theorem section185_report_to_human_rights_commission_is_conditional
    (p : CulturalCommunityCommissionAdditionalPowers) (h : p.valid) :
    p.mayReportMatterToSouthAfricanHumanRightsCommissionForInvestigation ∧
      (p.reportActuallyMade →
        p.matterFallsWithinCommissionPowersAndFunctions) := h

def section185_no_report_to_human_rights_commission :
    CulturalCommunityCommissionAdditionalPowers where
  mayReportMatterToSouthAfricanHumanRightsCommissionForInvestigation := True
  matterFallsWithinCommissionPowersAndFunctions := False
  reportActuallyMade := False
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section185_reporting_power_need_not_be_exercised :
    section185_no_report_to_human_rights_commission.valid ∧
      ¬ section185_no_report_to_human_rights_commission.reportActuallyMade := by
  simp [CulturalCommunityCommissionAdditionalPowers.valid,
    section185_no_report_to_human_rights_commission]

def section185_report_outside_commission_powers :
    CulturalCommunityCommissionAdditionalPowers :=
  { section185_no_report_to_human_rights_commission with
    reportActuallyMade := True }

theorem section185_report_outside_commission_powers_is_invalid :
    ¬ section185_report_outside_commission_powers.valid := by
  simp [CulturalCommunityCommissionAdditionalPowers.valid,
    section185_report_outside_commission_powers,
    section185_no_report_to_human_rights_commission]

/-- Section 186: CRL Commission membership, appointment and tenure are
prescribed by national legislation; its composition has representative
community and gender requirements. -/
structure CulturalCommissionComposition where
  numberAppointmentAndTermsPrescribedByNationalLaw : Prop
  broadlyRepresentsMainCulturalReligiousLinguisticCommunities : Prop
  broadlyReflectsNationalGenderComposition : Prop

def CulturalCommissionComposition.valid
    (c : CulturalCommissionComposition) : Prop :=
  c.numberAppointmentAndTermsPrescribedByNationalLaw ∧
  c.broadlyRepresentsMainCulturalReligiousLinguisticCommunities ∧
  c.broadlyReflectsNationalGenderComposition

def section186_composition_satisfying_both_representation_requirements :
    CulturalCommissionComposition where
  numberAppointmentAndTermsPrescribedByNationalLaw := True
  broadlyRepresentsMainCulturalReligiousLinguisticCommunities := True
  broadlyReflectsNationalGenderComposition := True

theorem section186_composition_must_satisfy_both_broad_representation_requirements :
    section186_composition_satisfying_both_representation_requirements.valid := by
  simp [CulturalCommissionComposition.valid,
    section186_composition_satisfying_both_representation_requirements]

def section186_composition_missing_community_representation :
    CulturalCommissionComposition where
  numberAppointmentAndTermsPrescribedByNationalLaw := True
  broadlyRepresentsMainCulturalReligiousLinguisticCommunities := False
  broadlyReflectsNationalGenderComposition := True

theorem section186_community_representation_is_mandatory :
    ¬ section186_composition_missing_community_representation.valid := by
  simp [CulturalCommissionComposition.valid,
    section186_composition_missing_community_representation]

def section186_composition_missing_gender_representation :
    CulturalCommissionComposition where
  numberAppointmentAndTermsPrescribedByNationalLaw := True
  broadlyRepresentsMainCulturalReligiousLinguisticCommunities := True
  broadlyReflectsNationalGenderComposition := False

theorem section186_gender_representation_is_mandatory :
    ¬ section186_composition_missing_gender_representation.valid := by
  simp [CulturalCommissionComposition.valid,
    section186_composition_missing_gender_representation]

/-- Section 188(2): discretionary audits extend to publicly funded and
public-purpose money-receiving institutions. -/
structure AuditorGeneralDiscretionaryAudit where
  subjectToAnyLegislation : Prop
  institutionFundedByNationalOrProvincialRevenueFundOrMunicipality : Prop
  institutionAuthorisedByLawToReceivePublicPurposeMoney : Prop
  auditAndReportOnAccountsAndFinancialManagement : Prop

def AuditorGeneralDiscretionaryAudit.withinPower
    (a : AuditorGeneralDiscretionaryAudit) : Prop :=
  a.subjectToAnyLegislation ∧
  (a.institutionFundedByNationalOrProvincialRevenueFundOrMunicipality ∨
    a.institutionAuthorisedByLawToReceivePublicPurposeMoney) ∧
  a.auditAndReportOnAccountsAndFinancialManagement

/-- Section 188(3): reports go to legislatures with a direct interest and
other prescribed authorities, and are public. -/
structure AuditorGeneralReporting where
  submittedToLegislatureWithDirectInterest : Prop
  otherAuthorityPrescribedByNationalLegislation : Prop
  submittedToOtherAuthorityPrescribedByNationalLaw : Prop
  reportMadePublic : Prop

/-- Section 188(3) requires submission to an interested legislature and to
any additional authority prescribed by national legislation. The latter
submission is conditional on such an authority being prescribed. -/
def AuditorGeneralReporting.valid (r : AuditorGeneralReporting) : Prop :=
  r.submittedToLegislatureWithDirectInterest ∧
  (r.otherAuthorityPrescribedByNationalLegislation →
    r.submittedToOtherAuthorityPrescribedByNationalLaw) ∧
  r.reportMadePublic

def section188_no_other_prescribed_authority : AuditorGeneralReporting where
  submittedToLegislatureWithDirectInterest := True
  otherAuthorityPrescribedByNationalLegislation := False
  submittedToOtherAuthorityPrescribedByNationalLaw := False
  reportMadePublic := True

theorem section188_other_authority_submission_is_conditional :
    section188_no_other_prescribed_authority.valid ∧
    ¬ section188_no_other_prescribed_authority.otherAuthorityPrescribedByNationalLegislation ∧
    ¬ section188_no_other_prescribed_authority.submittedToOtherAuthorityPrescribedByNationalLaw := by
  simp [AuditorGeneralReporting.valid, section188_no_other_prescribed_authority]

/-- Section 190: election-result declaration is prescribed by national law
and must be as short as reasonably possible. -/
structure ElectoralCommissionResultDeadline where
  periodPrescribedByNationalLegislation : Prop
  periodAsShortAsReasonablyPossible : Prop
  declaresResultsWithinPrescribedPeriod : Prop

def ElectoralCommissionResultDeadline.valid
    (e : ElectoralCommissionResultDeadline) : Prop :=
  e.periodPrescribedByNationalLegislation ∧
  e.periodAsShortAsReasonablyPossible ∧
  e.declaresResultsWithinPrescribedPeriod

/-- Section 190(1)(c): the Electoral Commission's general election-result
duty and the legally prescribed deadline are one compliance obligation.
The statutory period must be as short as reasonably possible, and the
Commission must declare results within that very period. -/
def ElectoralCommissionFunctions.fullCompliance
    (e : ElectoralCommissionFunctions)
    (deadline : ElectoralCommissionResultDeadline) : Prop :=
  e.compliant ∧
  deadline.valid ∧
  (deadline.declaresResultsWithinPrescribedPeriod ↔
    e.declaresResultsWithinStatutoryPeriod)

theorem section190_result_deadline_is_integrated_with_election_duty
    (e : ElectoralCommissionFunctions)
    (deadline : ElectoralCommissionResultDeadline)
    (h : e.fullCompliance deadline) :
    e.managesNationalProvincialAndMunicipalElections ∧
    e.ensuresFreeAndFairElections ∧
    deadline.periodPrescribedByNationalLegislation ∧
    deadline.periodAsShortAsReasonablyPossible ∧
    deadline.declaresResultsWithinPrescribedPeriod ∧
    e.declaresResultsWithinStatutoryPeriod := by
  rcases h with ⟨hElection, hDeadline, hLinked⟩
  exact ⟨hElection.1, hElection.2.1, hDeadline.1,
    hDeadline.2.1, hDeadline.2.2, hLinked.mp hDeadline.2.2⟩

def section190_election_deadline_compliant_functions :
    ElectoralCommissionFunctions where
  managesNationalProvincialAndMunicipalElections := True
  ensuresFreeAndFairElections := True
  declaresResultsWithinStatutoryPeriod := True
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

def section190_election_deadline_compliant_period :
    ElectoralCommissionResultDeadline where
  periodPrescribedByNationalLegislation := True
  periodAsShortAsReasonablyPossible := True
  declaresResultsWithinPrescribedPeriod := True

theorem section190_complete_election_deadline_witness :
    section190_election_deadline_compliant_functions.fullCompliance
      section190_election_deadline_compliant_period := by
  simp [ElectoralCommissionFunctions.fullCompliance,
    ElectoralCommissionFunctions.compliant,
    ElectoralCommissionResultDeadline.valid,
    section190_election_deadline_compliant_functions,
    section190_election_deadline_compliant_period]

def section190_election_deadline_not_reasonably_short :
    ElectoralCommissionResultDeadline where
  periodPrescribedByNationalLegislation := True
  periodAsShortAsReasonablyPossible := False
  declaresResultsWithinPrescribedPeriod := True

theorem section190_election_duty_alone_does_not_validate_unreasonable_period :
    ¬ section190_election_deadline_compliant_functions.fullCompliance
      section190_election_deadline_not_reasonably_short := by
  simp [ElectoralCommissionFunctions.fullCompliance,
    ElectoralCommissionFunctions.compliant,
    ElectoralCommissionResultDeadline.valid,
    section190_election_deadline_compliant_functions,
    section190_election_deadline_not_reasonably_short]

def section190_elections_not_managed :
    ElectoralCommissionFunctions :=
  { section190_election_deadline_compliant_functions with
    managesNationalProvincialAndMunicipalElections := False }

theorem section190_election_management_is_mandatory :
    ¬ section190_elections_not_managed.compliant := by
  simp [ElectoralCommissionFunctions.compliant,
    section190_elections_not_managed,
    section190_election_deadline_compliant_functions]

def section190_elections_not_free_and_fair :
    ElectoralCommissionFunctions :=
  { section190_election_deadline_compliant_functions with
    ensuresFreeAndFairElections := False }

theorem section190_free_and_fair_quality_is_mandatory :
    ¬ section190_elections_not_free_and_fair.compliant := by
  simp [ElectoralCommissionFunctions.compliant,
    section190_elections_not_free_and_fair,
    section190_election_deadline_compliant_functions]

def section190_results_not_declared :
    ElectoralCommissionFunctions :=
  { section190_election_deadline_compliant_functions with
    declaresResultsWithinStatutoryPeriod := False }

theorem section190_results_must_be_declared_within_period :
    ¬ section190_results_not_declared.compliant := by
  simp [ElectoralCommissionFunctions.compliant,
    section190_results_not_declared,
    section190_election_deadline_compliant_functions]

def section190_period_not_prescribed : ElectoralCommissionResultDeadline :=
  { section190_election_deadline_compliant_period with
    periodPrescribedByNationalLegislation := False }

theorem section190_result_period_must_be_prescribed :
    ¬ section190_election_deadline_compliant_functions.fullCompliance
      section190_period_not_prescribed := by
  simp [ElectoralCommissionFunctions.fullCompliance,
    ElectoralCommissionFunctions.compliant,
    ElectoralCommissionResultDeadline.valid,
    section190_election_deadline_compliant_functions,
    section190_period_not_prescribed]

def section190_results_outside_prescribed_period : ElectoralCommissionResultDeadline :=
  { section190_election_deadline_compliant_period with
    declaresResultsWithinPrescribedPeriod := False }

theorem section190_results_must_meet_prescribed_period :
    ¬ section190_election_deadline_compliant_functions.fullCompliance
      section190_results_outside_prescribed_period := by
  simp [ElectoralCommissionFunctions.fullCompliance,
    ElectoralCommissionFunctions.compliant,
    ElectoralCommissionResultDeadline.valid,
    section190_election_deadline_compliant_functions,
    section190_results_outside_prescribed_period]

def section190_prescribed_additional_power_omitted : ElectoralCommissionFunctions :=
  { section190_election_deadline_compliant_functions with
    nationalLegislationPrescribesAdditionalPowers := True
    hasAdditionalPowersPrescribedByNationalLegislation := False }

theorem section190_prescribed_additional_powers_must_be_given_effect :
    ¬ section190_prescribed_additional_power_omitted.additionalPowersRule := by
  intro h
  have hPrescribed : section190_prescribed_additional_power_omitted.nationalLegislationPrescribesAdditionalPowers := True.intro
  exact h hPrescribed

/-- Section 191: Electoral Commission has at least three members, with
number and terms prescribed by national legislation. -/
structure ElectoralCommissionComposition where
  members : Nat
  numberPrescribedByNationalLegislation : Prop
  termsPrescribedByNationalLegislation : Prop

def ElectoralCommissionComposition.valid
    (e : ElectoralCommissionComposition) : Prop :=
  e.members ≥ 3 ∧ e.numberPrescribedByNationalLegislation ∧
  e.termsPrescribedByNationalLegislation

/-- Section 193(3): Auditor-General selection gives due regard to specialised
auditing, state-finance and public-administration knowledge or experience. -/
structure AuditorGeneralAppointmentQualifications where
  southAfricanCitizen : Prop
  fitAndProper : Prop
  dueRegardToSpecialisedKnowledgeOrExperienceInAuditingStateFinanceAndPublicAdministration : Prop

def AuditorGeneralAppointmentQualifications.valid
    (a : AuditorGeneralAppointmentQualifications) : Prop :=
  a.southAfricanCitizen ∧ a.fitAndProper ∧
  a.dueRegardToSpecialisedKnowledgeOrExperienceInAuditingStateFinanceAndPublicAdministration

/-- Section 193(2): Commission appointments must consider broad racial and
gender representation; this is a consideration duty, not a rigid quota. -/
structure CommissionAppointmentRepresentation where
  commissionMemberAppointment : Prop
  broadRaceCompositionConsidered : Prop
  broadGenderCompositionConsidered : Prop

def CommissionAppointmentRepresentation.valid
    (a : CommissionAppointmentRepresentation) : Prop :=
  a.commissionMemberAppointment →
    a.broadRaceCompositionConsidered ∧ a.broadGenderCompositionConsidered

/-! ## Clause-level proof anchors: Sections 181–187 -/

/-- Section 181(1): the six named institutions are distinct entries. -/
theorem section181_six_institutions_are_distinct :
    section181Institutions.Nodup := by decide

theorem section181_public_protector_is_named_institution :
    Institution.publicProtector ∈ section181Institutions := by decide

theorem section181_human_rights_commission_is_named_institution :
    Institution.southAfricanHumanRightsCommission ∈ section181Institutions := by decide

theorem section181_cultural_religious_linguistic_commission_is_named_institution :
    Institution.culturalReligiousAndLinguisticRightsCommission ∈ section181Institutions := by decide

theorem section181_gender_equality_commission_is_named_institution :
    Institution.commissionForGenderEquality ∈ section181Institutions := by decide

theorem section181_auditor_general_is_named_institution :
    Institution.auditorGeneral ∈ section181Institutions := by decide

theorem section181_electoral_commission_is_named_institution :
    Institution.electoralCommission ∈ section181Institutions := by decide

theorem section181_independence_and_impartiality_guarantees
    (i : InstitutionalIndependence) (h : i.compliant) :
    i.independent ∧ i.subjectOnlyToConstitutionAndLaw ∧ i.impartial ∧
      i.exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice := by
  rcases h with ⟨h1, h2, h3, h4, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨h1, h2, h3, h4⟩

theorem section181_assistance_and_protection_measures
    (i : InstitutionalIndependence) (h : i.compliant) :
    i.otherOrgansUseLegislativeMeasuresToAssistAndProtect ∧
      i.otherOrgansUseOtherMeasuresToAssistAndProtect ∧
      i.measuresEnsureIndependence ∧ i.measuresEnsureImpartiality ∧
      i.measuresEnsureDignity ∧ i.measuresEnsureEffectiveness := by
  rcases h with ⟨_, _, _, _, h5, h6, h7, h8, h9, h10, _, _, _, _⟩
  exact ⟨h5, h6, h7, h8, h9, h10⟩

theorem section181_noninterference_prohibitions
    (i : InstitutionalIndependence) (h : i.compliant) :
    i.noPersonMayInterfereWithFunctioning ∧
      i.noOrganOfStateMayInterfereWithFunctioning := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, h11, h12, _, _⟩
  exact ⟨h11, h12⟩

theorem section181_accountability_and_annual_reporting
    (i : InstitutionalIndependence) (h : i.compliant) :
    i.accountableToNationalAssembly ∧ i.reportsAtLeastAnnuallyToAssembly := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, h13, h14⟩
  exact ⟨h13, h14⟩

theorem section181_common_institutional_guarantees
    (i : InstitutionalIndependence) (h : i.compliant) :
    i.independent ∧
    i.subjectOnlyToConstitutionAndLaw ∧
    i.impartial ∧
    i.exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice ∧
    i.otherOrgansUseLegislativeMeasuresToAssistAndProtect ∧
    i.otherOrgansUseOtherMeasuresToAssistAndProtect ∧
    i.measuresEnsureIndependence ∧
    i.measuresEnsureImpartiality ∧
    i.measuresEnsureDignity ∧
    i.measuresEnsureEffectiveness ∧
    i.noPersonMayInterfereWithFunctioning ∧
    i.noOrganOfStateMayInterfereWithFunctioning ∧
    i.accountableToNationalAssembly ∧
    i.reportsAtLeastAnnuallyToAssembly := h

def section181_missing_effectiveness_protection :
    InstitutionalIndependence where
  independent := True
  subjectOnlyToConstitutionAndLaw := True
  impartial := True
  exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice := True
  otherOrgansUseLegislativeMeasuresToAssistAndProtect := True
  otherOrgansUseOtherMeasuresToAssistAndProtect := True
  measuresEnsureIndependence := True
  measuresEnsureImpartiality := True
  measuresEnsureDignity := True
  measuresEnsureEffectiveness := False
  noPersonMayInterfereWithFunctioning := True
  noOrganOfStateMayInterfereWithFunctioning := True
  accountableToNationalAssembly := True
  reportsAtLeastAnnuallyToAssembly := True

theorem section181_effectiveness_is_a_distinct_protection_end :
    ¬ section181_missing_effectiveness_protection.compliant := by
  simp [InstitutionalIndependence.compliant,
    section181_missing_effectiveness_protection]

def section181_person_interference_countermodel :
    InstitutionalIndependence where
  independent := True
  subjectOnlyToConstitutionAndLaw := True
  impartial := True
  exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice := True
  otherOrgansUseLegislativeMeasuresToAssistAndProtect := True
  otherOrgansUseOtherMeasuresToAssistAndProtect := True
  measuresEnsureIndependence := True
  measuresEnsureImpartiality := True
  measuresEnsureDignity := True
  measuresEnsureEffectiveness := True
  noPersonMayInterfereWithFunctioning := False
  noOrganOfStateMayInterfereWithFunctioning := True
  accountableToNationalAssembly := True
  reportsAtLeastAnnuallyToAssembly := True

theorem section181_person_interference_is_separately_prohibited :
    ¬ section181_person_interference_countermodel.compliant := by
  simp [InstitutionalIndependence.compliant,
    section181_person_interference_countermodel]

def section181_organ_interference_countermodel :
    InstitutionalIndependence where
  independent := True
  subjectOnlyToConstitutionAndLaw := True
  impartial := True
  exercisesPowersAndFunctionsWithoutFearFavourOrPrejudice := True
  otherOrgansUseLegislativeMeasuresToAssistAndProtect := True
  otherOrgansUseOtherMeasuresToAssistAndProtect := True
  measuresEnsureIndependence := True
  measuresEnsureImpartiality := True
  measuresEnsureDignity := True
  measuresEnsureEffectiveness := True
  noPersonMayInterfereWithFunctioning := True
  noOrganOfStateMayInterfereWithFunctioning := False
  accountableToNationalAssembly := True
  reportsAtLeastAnnuallyToAssembly := True

theorem section181_organ_interference_is_separately_prohibited :
    ¬ section181_organ_interference_countermodel.compliant := by
  simp [InstitutionalIndependence.compliant,
    section181_organ_interference_countermodel]

theorem section182_three_core_functions
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.powerToInvestigateImproperStateOrPublicAdministrationConduct ∧
    p.powerToReportOnThatConduct ∧
    p.powerToTakeAppropriateRemedialAction ∧
    p.powersRegulatedByNationalLegislation := by
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

theorem section182_judicial_decisions_excluded
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.doesNotInvestigateCourtDecisions := by
  exact h.2.2.2.2.1

theorem section182_accessibility_and_public_reports
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.accessibleToAllPersonsAndCommunities ∧
    p.reportsOpenToPublicUnlessExceptionalStatutoryConfidentiality := by
  exact ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩

theorem section182_investigation_power_is_regulated
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.powerToInvestigateImproperStateOrPublicAdministrationConduct ∧
      p.powersRegulatedByNationalLegislation :=
  ⟨h.1, h.2.2.2.1⟩

theorem section182_reporting_power_is_regulated
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.powerToReportOnThatConduct ∧ p.powersRegulatedByNationalLegislation :=
  ⟨h.2.1, h.2.2.2.1⟩

theorem section182_remedial_action_power_is_regulated
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.powerToTakeAppropriateRemedialAction ∧
      p.powersRegulatedByNationalLegislation :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem section182_accessibility_is_mandatory
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.accessibleToAllPersonsAndCommunities := h.2.2.2.2.2.1

theorem section182_reports_are_public_unless_exceptional_confidentiality
    (p : PublicProtectorFunctions) (h : p.compliant) :
    p.reportsOpenToPublicUnlessExceptionalStatutoryConfidentiality :=
  h.2.2.2.2.2.2

def section182_investigation_outside_constitutional_subject_matter :
    PublicProtectorInvestigationScope where
  conductInStateAffairs := False
  publicAdministrationInAnySphereOfGovernment := False
  conductAllegedOrSuspected := True
  conductImproperOrResultsInImproprietyOrPrejudice := True
  conductIsCourtDecision := False
  mayInvestigateThisConduct := True
  investigationActuallyOccurs := False

theorem section182_investigation_requires_state_affairs_or_public_administration :
    ¬ section182_investigation_outside_constitutional_subject_matter.withinPower := by
  simp [PublicProtectorInvestigationScope.withinPower,
    section182_investigation_outside_constitutional_subject_matter]

def section182_non_improper_conduct_investigation_attempt :
    PublicProtectorInvestigationScope where
  conductInStateAffairs := True
  publicAdministrationInAnySphereOfGovernment := False
  conductAllegedOrSuspected := True
  conductImproperOrResultsInImproprietyOrPrejudice := False
  conductIsCourtDecision := False
  mayInvestigateThisConduct := True
  investigationActuallyOccurs := False

theorem section182_investigation_requires_impropriety_or_prejudice :
    ¬ section182_non_improper_conduct_investigation_attempt.withinPower := by
  simp [PublicProtectorInvestigationScope.withinPower,
    section182_non_improper_conduct_investigation_attempt]



theorem section183_seven_year_nonrenewable
    (t : PublicProtectorTenure) (h : t.valid) :
    t.yearsInOffice = 7 ∧ t.nonRenewable := h

theorem section184_mandatory_functions
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.promotesRespectAndCultureOfHumanRights ∧
    h.promotesProtectionDevelopmentAndAttainment ∧
    h.monitorsAndAssessesObservance := by
  exact ⟨proof.1, proof.2.1, proof.2.2.1⟩

theorem section184_annual_state_information_request_is_mandatory
    (h : SouthAfricanHumanRightsCommissionFunctions)
    (proof : h.compliant) :
    h.annualInformationRequest.valid :=
  proof.2.2.2.1

theorem section184_commission_must_request_all_seven_rights_categories
    (h : SouthAfricanHumanRightsCommissionFunctions)
    (proof : h.compliant) :
    ∀ category, category ∈ section184AnnualInformation →
      category ∈ h.annualInformationRequest.requestedCategories :=
  section184_annual_request_covers_all_seven_rights
    h.annualInformationRequest (section184_annual_state_information_request_is_mandatory h proof)

theorem section184_seven_rights_information_categories :
    section184AnnualInformation.length = 7 := by rfl

theorem section184_respect_and_culture_promotion_is_mandatory
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.promotesRespectAndCultureOfHumanRights := proof.1

theorem section184_protection_development_and_attainment_is_mandatory
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.promotesProtectionDevelopmentAndAttainment := proof.2.1

theorem section184_monitoring_and_assessment_is_mandatory
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.monitorsAndAssessesObservance := proof.2.2.1

theorem section184_investigation_and_reporting_power
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.powerToInvestigateAndReportOnHumanRightsObservance := by
  rcases proof with ⟨_, _, _, _, hPower, _, _, _, _⟩
  exact hPower

theorem section184_appropriate_redress_power
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.powerToTakeStepsToSecureAppropriateRedress := by
  rcases proof with ⟨_, _, _, _, _, hRedress, _, _, _⟩
  exact hRedress

theorem section184_research_and_education_power
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.powerToResearchAndEducate := by
  rcases proof with ⟨_, _, _, _, _, _, hResearch, _, _⟩
  exact hResearch

theorem section184_each_subsection_two_power_is_legislatively_regulated
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.powersRegulatedByNationalLegislation := by
  rcases proof with ⟨_, _, _, _, _, _, _, hRegulated, _⟩
  exact hRegulated

theorem section184_each_subsection_two_power_is_functionally_necessary
    (h : SouthAfricanHumanRightsCommissionFunctions) (proof : h.compliant) :
    h.powersNecessaryToPerformFunctions := by
  rcases proof with ⟨_, _, _, _, _, _, _, _, hNecessary⟩
  exact hNecessary



theorem section185_three_primary_objects
    (c : CulturalReligiousLinguisticCommissionFunctions)
    (h : c.compliant) :
    c.promotesRespectForCommunityRights ∧
    c.promotesPeace ∧
    c.promotesFriendship ∧
    c.promotesHumanity ∧
    c.promotesTolerance ∧
    c.promotesNationalUnity ∧
    c.primaryObjectsBasedOnEquality ∧
    c.primaryObjectsBasedOnNonDiscrimination ∧
    c.primaryObjectsBasedOnFreeAssociation ∧
    c.recommendsCouncilsInAccordanceWithNationalLegislation := by
  rcases h with ⟨hRespect, hPeace, hFriendship, hHumanity, hTolerance,
    hUnity, hEquality, hNonDiscrimination, hFreeAssociation, hCouncils,
    _, _, _, _, _, _, _, _, _⟩
  exact ⟨hRespect, hPeace, hFriendship, hHumanity, hTolerance, hUnity,
    hEquality, hNonDiscrimination, hFreeAssociation, hCouncils⟩

theorem section185_council_recommendation_is_legislation_bounded
    (c : CulturalReligiousLinguisticCommissionFunctions)
    (h : c.compliant) :
    c.recommendsCouncilsInAccordanceWithNationalLegislation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hCouncils, _, _, _, _, _, _, _, _, _⟩
  exact hCouncils

theorem section185_respect_for_community_rights_is_primary_object
    (c : CulturalReligiousLinguisticCommissionFunctions) (h : c.compliant) :
    c.promotesRespectForCommunityRights := h.1

theorem section185_community_harmony_object_and_its_three_bases
    (c : CulturalReligiousLinguisticCommissionFunctions) (h : c.compliant) :
    c.promotesPeace ∧ c.promotesFriendship ∧ c.promotesHumanity ∧
      c.promotesTolerance ∧ c.promotesNationalUnity ∧
      c.primaryObjectsBasedOnEquality ∧
      c.primaryObjectsBasedOnNonDiscrimination ∧
      c.primaryObjectsBasedOnFreeAssociation := by
  rcases h with ⟨_, hPeace, hFriendship, hHumanity, hTolerance, hUnity,
    hEquality, hNonDiscrimination, hFreeAssociation, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hPeace, hFriendship, hHumanity, hTolerance, hUnity,
    hEquality, hNonDiscrimination, hFreeAssociation⟩



theorem section186_composition_requirements
    (c : CulturalCommissionComposition) (h : c.valid) :
    c.numberAppointmentAndTermsPrescribedByNationalLaw ∧
    c.broadlyRepresentsMainCulturalReligiousLinguisticCommunities ∧
    c.broadlyReflectsNationalGenderComposition := h

theorem section186_membership_appointment_and_tenure_require_national_law
    (c : CulturalCommissionComposition) (h : c.valid) :
    c.numberAppointmentAndTermsPrescribedByNationalLaw := h.1

def section186_composition_without_national_law :
    CulturalCommissionComposition :=
  { section186_composition_satisfying_both_representation_requirements with
    numberAppointmentAndTermsPrescribedByNationalLaw := False }

theorem section186_membership_appointment_and_tenure_without_law_is_invalid :
    ¬ section186_composition_without_national_law.valid := by
  simp [CulturalCommissionComposition.valid,
    section186_composition_without_national_law,
    section186_composition_satisfying_both_representation_requirements]

theorem section187_gender_equality_mandate
    (g : GenderEqualityCommissionFunctions) (h : g.compliant) :
    g.promotesRespectForGenderEquality ∧
    g.promotesProtectionDevelopmentAndAttainmentOfGenderEquality := by
  exact ⟨h.1, h.2.1⟩

/-- Section 187(2) vests seven separately represented powers in the
Commission, subject to national legislation and necessity for its objects. -/
theorem section187_powers_are_vested_not_compulsorily_exercised
    (g : GenderEqualityCommissionFunctions) (h : g.compliant) :
    g.powersRegulatedByNationalLegislation ∧
    g.powersNecessaryToAchievePrimaryObjects ∧
    g.mayMonitor ∧ g.mayInvestigate ∧ g.mayResearch ∧
    g.mayEducate ∧ g.mayLobby ∧ g.mayAdvise ∧
    g.mayReportOnGenderEqualityIssues := by
  rcases h with ⟨_, _, hRegulated, hNecessary, hMonitor, hInvestigate,
    hResearch, hEducate, hLobby, hAdvise, hReport⟩
  exact ⟨hRegulated, hNecessary, hMonitor, hInvestigate, hResearch,
    hEducate, hLobby, hAdvise, hReport⟩

def section187_powers_without_current_exercise :
    GenderEqualityCommissionFunctions where
  promotesRespectForGenderEquality := True
  promotesProtectionDevelopmentAndAttainmentOfGenderEquality := True
  powersRegulatedByNationalLegislation := True
  powersNecessaryToAchievePrimaryObjects := True
  mayMonitor := True
  mayInvestigate := True
  mayResearch := True
  mayEducate := True
  mayLobby := True
  mayAdvise := True
  mayReportOnGenderEqualityIssues := True
  thosePowersActuallyExercised := False
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section187_power_does_not_compel_exercise :
    section187_powers_without_current_exercise.compliant ∧
    ¬ section187_powers_without_current_exercise.thosePowersActuallyExercised := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_powers_without_current_exercise]

def section187_powers_without_statutory_regulation :=
  { section187_powers_without_current_exercise with
    powersRegulatedByNationalLegislation := False }

theorem section187_powers_require_national_legislative_regulation :
    ¬ section187_powers_without_statutory_regulation.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_powers_without_statutory_regulation,
    section187_powers_without_current_exercise]

def section187_powers_without_functional_necessity :=
  { section187_powers_without_current_exercise with
    powersNecessaryToAchievePrimaryObjects := False }

theorem section187_powers_must_be_necessary_for_primary_objects :
    ¬ section187_powers_without_functional_necessity.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_powers_without_functional_necessity,
    section187_powers_without_current_exercise]

def section187_missing_monitoring_power :
    GenderEqualityCommissionFunctions where
  promotesRespectForGenderEquality := True
  promotesProtectionDevelopmentAndAttainmentOfGenderEquality := True
  powersRegulatedByNationalLegislation := True
  powersNecessaryToAchievePrimaryObjects := True
  mayMonitor := False
  mayInvestigate := True
  mayResearch := True
  mayEducate := True
  mayLobby := True
  mayAdvise := True
  mayReportOnGenderEqualityIssues := True
  thosePowersActuallyExercised := False
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section187_each_listed_power_is_separately_required :
    ¬ section187_missing_monitoring_power.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_monitoring_power]

/-- Complete positive witness for the two mandatory objects and all
seven powers in section 187(1)–(2). -/
def section187_complete_witness : GenderEqualityCommissionFunctions where
  promotesRespectForGenderEquality := True
  promotesProtectionDevelopmentAndAttainmentOfGenderEquality := True
  powersRegulatedByNationalLegislation := True
  powersNecessaryToAchievePrimaryObjects := True
  mayMonitor := True
  mayInvestigate := True
  mayResearch := True
  mayEducate := True
  mayLobby := True
  mayAdvise := True
  mayReportOnGenderEqualityIssues := True
  thosePowersActuallyExercised := False
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section187_complete_witness_is_compliant :
    section187_complete_witness.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant, section187_complete_witness]

def section187_missing_respect_mandate : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with promotesRespectForGenderEquality := False }

theorem section187_respect_mandate_is_mandatory :
    ¬ section187_missing_respect_mandate.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_respect_mandate, section187_complete_witness]

def section187_missing_protection_development_attainment :
    GenderEqualityCommissionFunctions :=
  { section187_complete_witness with
    promotesProtectionDevelopmentAndAttainmentOfGenderEquality := False }

theorem section187_protection_development_attainment_is_mandatory :
    ¬ section187_missing_protection_development_attainment.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_protection_development_attainment,
    section187_complete_witness]

def section187_missing_investigation_power : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with mayInvestigate := False }

theorem section187_investigation_power_is_distinct_and_required :
    ¬ section187_missing_investigation_power.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_investigation_power, section187_complete_witness]

def section187_missing_research_power : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with mayResearch := False }

theorem section187_research_power_is_distinct_and_required :
    ¬ section187_missing_research_power.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_research_power, section187_complete_witness]

def section187_missing_education_power : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with mayEducate := False }

theorem section187_education_power_is_distinct_and_required :
    ¬ section187_missing_education_power.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_education_power, section187_complete_witness]

def section187_missing_lobbying_power : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with mayLobby := False }

theorem section187_lobbying_power_is_distinct_and_required :
    ¬ section187_missing_lobbying_power.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_lobbying_power, section187_complete_witness]

def section187_missing_advisory_power : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with mayAdvise := False }

theorem section187_advisory_power_is_distinct_and_required :
    ¬ section187_missing_advisory_power.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_advisory_power, section187_complete_witness]

def section187_missing_reporting_power : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with mayReportOnGenderEqualityIssues := False }

theorem section187_reporting_power_is_distinct_and_required :
    ¬ section187_missing_reporting_power.compliant := by
  simp [GenderEqualityCommissionFunctions.compliant,
    section187_missing_reporting_power, section187_complete_witness]

def section187_additional_power_prescribed : GenderEqualityCommissionFunctions :=
  { section187_complete_witness with
    nationalLegislationPrescribesAdditionalPowers := True
    hasAdditionalPowersPrescribedByNationalLegislation := True }

theorem section187_prescribed_additional_powers_are_recognised :
    section187_additional_power_prescribed.additionalPowersRule := by
  intro hPrescribed
  exact True.intro

def section187_prescribed_additional_power_omitted : GenderEqualityCommissionFunctions :=
  { section187_additional_power_prescribed with
    hasAdditionalPowersPrescribedByNationalLegislation := False }

theorem section187_prescribed_additional_power_must_be_given_effect :
    ¬ section187_prescribed_additional_power_omitted.additionalPowersRule := by
  intro h
  have hPrescribed : section187_prescribed_additional_power_omitted.nationalLegislationPrescribesAdditionalPowers := True.intro
  have hResult := h hPrescribed
  exact hResult




/-! ## Clause-level proof anchors: Sections 188–194 -/

/-- Section 188(1): the mandatory audit remit covers all three textual classes. -/
theorem section188_mandatory_audit_scope
    (a : AuditorGeneralFunctions) (h : a.compliant) :
    a.auditsNationalAndProvincialDepartments ∧
    a.auditsMunicipalities ∧
    a.auditsOtherStatutorilyRequiredEntities ∧
    a.reportsOnNationalAndProvincialDepartments ∧
    a.reportsOnMunicipalities ∧
    a.reportsOnOtherStatutorilyRequiredEntities := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
  exact ⟨h1, h2, h3, h4, h5, h6⟩

def section188_ag_omits_municipal_audit_report :
    AuditorGeneralFunctions where
  auditsNationalAndProvincialDepartments := True
  auditsMunicipalities := True
  auditsOtherStatutorilyRequiredEntities := True
  reportsOnNationalAndProvincialDepartments := True
  reportsOnMunicipalities := False
  reportsOnOtherStatutorilyRequiredEntities := True
  reportsToInterestedLegislatures := True
  reportsMadePublic := True
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section188_mandatory_audit_remit_includes_reports_for_each_class :
    ¬ section188_ag_omits_municipal_audit_report.compliant := by
  simp [AuditorGeneralFunctions.compliant,
    section188_ag_omits_municipal_audit_report]

/-- Section 188(2): the two alternative public-funding/public-purpose gateways
remain alternatives, and the audit is discretionary. -/
theorem section188_discretionary_audit_scope
    (a : AuditorGeneralDiscretionaryAudit) (h : a.withinPower) :
    a.subjectToAnyLegislation ∧
    (a.institutionFundedByNationalOrProvincialRevenueFundOrMunicipality ∨
      a.institutionAuthorisedByLawToReceivePublicPurposeMoney) ∧
    a.auditAndReportOnAccountsAndFinancialManagement := h

def section188_discretionary_audit_without_legislative_compliance :
    AuditorGeneralDiscretionaryAudit where
  subjectToAnyLegislation := False
  institutionFundedByNationalOrProvincialRevenueFundOrMunicipality := True
  institutionAuthorisedByLawToReceivePublicPurposeMoney := False
  auditAndReportOnAccountsAndFinancialManagement := True

theorem section188_discretionary_audit_is_subject_to_legislation :
    ¬ section188_discretionary_audit_without_legislative_compliance.withinPower := by
  simp [AuditorGeneralDiscretionaryAudit.withinPower,
    section188_discretionary_audit_without_legislative_compliance]

/-- Section 188(3): reports are directed to legislatures with a direct interest,
other nationally prescribed authorities, and the public. -/
theorem section188_public_reporting
    (r : AuditorGeneralReporting) (h : r.valid) :
    r.submittedToLegislatureWithDirectInterest ∧
    (r.otherAuthorityPrescribedByNationalLegislation →
      r.submittedToOtherAuthorityPrescribedByNationalLaw) ∧
    r.reportMadePublic := h

/-- Section 188(4): additional powers and functions are supplied by national
legislation; this is not an invented catalogue of those powers. -/
theorem section188_additional_statutory_powers
    (a : AuditorGeneralFunctions) (h : a.additionalPowersRule)
    (hPrescribed : a.nationalLegislationPrescribesAdditionalPowers) :
    a.hasAdditionalPowersPrescribedByNationalLegislation :=
  h hPrescribed

/-- Complete positive witness for the three mandatory audit classes,
the corresponding reports, interested-legislature submission and public
reporting in section 188(1) and (3). -/
def section188_complete_mandatory_witness : AuditorGeneralFunctions where
  auditsNationalAndProvincialDepartments := True
  auditsMunicipalities := True
  auditsOtherStatutorilyRequiredEntities := True
  reportsOnNationalAndProvincialDepartments := True
  reportsOnMunicipalities := True
  reportsOnOtherStatutorilyRequiredEntities := True
  reportsToInterestedLegislatures := True
  reportsMadePublic := True
  nationalLegislationPrescribesAdditionalPowers := False
  hasAdditionalPowersPrescribedByNationalLegislation := False

theorem section188_complete_mandatory_witness_is_compliant :
    section188_complete_mandatory_witness.compliant := by
  simp [AuditorGeneralFunctions.compliant, section188_complete_mandatory_witness]

def section188_omits_national_provincial_audit : AuditorGeneralFunctions :=
  { section188_complete_mandatory_witness with
    auditsNationalAndProvincialDepartments := False }

theorem section188_national_provincial_audit_is_mandatory :
    ¬ section188_omits_national_provincial_audit.compliant := by
  simp [AuditorGeneralFunctions.compliant,
    section188_omits_national_provincial_audit,
    section188_complete_mandatory_witness]

def section188_omits_municipal_audit : AuditorGeneralFunctions :=
  { section188_complete_mandatory_witness with auditsMunicipalities := False }

theorem section188_municipal_audit_is_mandatory :
    ¬ section188_omits_municipal_audit.compliant := by
  simp [AuditorGeneralFunctions.compliant,
    section188_omits_municipal_audit, section188_complete_mandatory_witness]

def section188_omits_other_required_entity_audit : AuditorGeneralFunctions :=
  { section188_complete_mandatory_witness with
    auditsOtherStatutorilyRequiredEntities := False }

theorem section188_other_required_entity_audit_is_mandatory :
    ¬ section188_omits_other_required_entity_audit.compliant := by
  simp [AuditorGeneralFunctions.compliant,
    section188_omits_other_required_entity_audit,
    section188_complete_mandatory_witness]

def section188_omits_national_provincial_report : AuditorGeneralFunctions :=
  { section188_complete_mandatory_witness with
    reportsOnNationalAndProvincialDepartments := False }

theorem section188_national_provincial_report_is_mandatory :
    ¬ section188_omits_national_provincial_report.compliant := by
  simp [AuditorGeneralFunctions.compliant,
    section188_omits_national_provincial_report,
    section188_complete_mandatory_witness]

def section188_omits_other_required_entity_report : AuditorGeneralFunctions :=
  { section188_complete_mandatory_witness with
    reportsOnOtherStatutorilyRequiredEntities := False }

theorem section188_other_required_entity_report_is_mandatory :
    ¬ section188_omits_other_required_entity_report.compliant := by
  simp [AuditorGeneralFunctions.compliant,
    section188_omits_other_required_entity_report,
    section188_complete_mandatory_witness]

def section188_discretionary_funded_institution : AuditorGeneralDiscretionaryAudit where
  subjectToAnyLegislation := True
  institutionFundedByNationalOrProvincialRevenueFundOrMunicipality := True
  institutionAuthorisedByLawToReceivePublicPurposeMoney := False
  auditAndReportOnAccountsAndFinancialManagement := True

theorem section188_funding_route_is_within_discretionary_power :
    section188_discretionary_funded_institution.withinPower := by
  simp [AuditorGeneralDiscretionaryAudit.withinPower,
    section188_discretionary_funded_institution]

def section188_discretionary_public_purpose_institution : AuditorGeneralDiscretionaryAudit where
  subjectToAnyLegislation := True
  institutionFundedByNationalOrProvincialRevenueFundOrMunicipality := False
  institutionAuthorisedByLawToReceivePublicPurposeMoney := True
  auditAndReportOnAccountsAndFinancialManagement := True

theorem section188_public_purpose_route_is_within_discretionary_power :
    section188_discretionary_public_purpose_institution.withinPower := by
  simp [AuditorGeneralDiscretionaryAudit.withinPower,
    section188_discretionary_public_purpose_institution]

def section188_discretionary_institution_without_either_gateway :
    AuditorGeneralDiscretionaryAudit where
  subjectToAnyLegislation := True
  institutionFundedByNationalOrProvincialRevenueFundOrMunicipality := False
  institutionAuthorisedByLawToReceivePublicPurposeMoney := False
  auditAndReportOnAccountsAndFinancialManagement := True

theorem section188_discretionary_power_requires_one_textual_gateway :
    ¬ section188_discretionary_institution_without_either_gateway.withinPower := by
  simp [AuditorGeneralDiscretionaryAudit.withinPower,
    section188_discretionary_institution_without_either_gateway]

def section188_discretionary_audit_without_audit_and_report :
    AuditorGeneralDiscretionaryAudit :=
  { section188_discretionary_funded_institution with
    auditAndReportOnAccountsAndFinancialManagement := False }

theorem section188_discretionary_power_includes_audit_and_report :
    ¬ section188_discretionary_audit_without_audit_and_report.withinPower := by
  simp [AuditorGeneralDiscretionaryAudit.withinPower,
    section188_discretionary_audit_without_audit_and_report,
    section188_discretionary_funded_institution]

def section188_reporting_with_prescribed_authority : AuditorGeneralReporting where
  submittedToLegislatureWithDirectInterest := True
  otherAuthorityPrescribedByNationalLegislation := True
  submittedToOtherAuthorityPrescribedByNationalLaw := True
  reportMadePublic := True

theorem section188_prescribed_authority_must_receive_report :
    section188_reporting_with_prescribed_authority.valid := by
  simp [AuditorGeneralReporting.valid, section188_reporting_with_prescribed_authority]

def section188_reporting_omits_publication : AuditorGeneralReporting :=
  { section188_no_other_prescribed_authority with reportMadePublic := False }

theorem section188_all_reports_must_be_public :
    ¬ section188_reporting_omits_publication.valid := by
  simp [AuditorGeneralReporting.valid, section188_reporting_omits_publication,
    section188_no_other_prescribed_authority]

/-- Section 189: the Auditor-General's term is bounded inclusively by five
and ten years and is non-renewable. -/
theorem section189_term_bounds_and_nonrenewal
    (t : AuditorGeneralTenure) (h : t.valid) :
    5 ≤ t.yearsInOffice ∧ t.yearsInOffice ≤ 10 ∧ t.nonRenewable := h

def section189_minimum_term_witness : AuditorGeneralTenure where
  yearsInOffice := 5
  nonRenewable := True

def section189_maximum_term_witness : AuditorGeneralTenure where
  yearsInOffice := 10
  nonRenewable := True

theorem section189_both_inclusive_boundaries_are_valid :
    section189_minimum_term_witness.valid ∧
    section189_maximum_term_witness.valid := by
  simp [AuditorGeneralTenure.valid,
    section189_minimum_term_witness,
    section189_maximum_term_witness]

def section189_too_short_term_countermodel : AuditorGeneralTenure where
  yearsInOffice := 4
  nonRenewable := True

def section189_too_long_term_countermodel : AuditorGeneralTenure where
  yearsInOffice := 11
  nonRenewable := True

def section189_renewable_term_countermodel : AuditorGeneralTenure where
  yearsInOffice := 7
  nonRenewable := False

theorem section189_rejects_out_of_range_or_renewable_terms :
    ¬ section189_too_short_term_countermodel.valid ∧
    ¬ section189_too_long_term_countermodel.valid ∧
    ¬ section189_renewable_term_countermodel.valid := by
  simp [AuditorGeneralTenure.valid,
    section189_too_short_term_countermodel,
    section189_too_long_term_countermodel,
    section189_renewable_term_countermodel]

/-- Section 190(1): election management, fairness and the result-declaration
deadline are distinct mandatory elements. -/
theorem section190_election_management_and_fairness
    (e : ElectoralCommissionFunctions) (h : e.compliant) :
    e.managesNationalProvincialAndMunicipalElections ∧
    e.ensuresFreeAndFairElections ∧ e.declaresResultsWithinStatutoryPeriod := by
  exact ⟨h.1, h.2.1, h.2.2⟩

/-- Section 190(1): the statutory period must be as short as reasonably
possible, in addition to being prescribed and observed. -/
theorem section190_result_deadline
    (e : ElectoralCommissionResultDeadline) (h : e.valid) :
    e.periodPrescribedByNationalLegislation ∧
    e.periodAsShortAsReasonablyPossible ∧
    e.declaresResultsWithinPrescribedPeriod := h

/-- Section 190(2): additional powers and functions are supplied by national
legislation. -/
theorem section190_additional_statutory_powers
    (e : ElectoralCommissionFunctions) (h : e.additionalPowersRule)
    (hPrescribed : e.nationalLegislationPrescribesAdditionalPowers) :
    e.hasAdditionalPowersPrescribedByNationalLegislation :=
  h hPrescribed

/-- Section 191: at least three members are required; number and terms are
prescribed by national legislation. -/
theorem section191_minimum_composition_and_statutory_terms
    (e : ElectoralCommissionComposition) (h : e.valid) :
    e.members ≥ 3 ∧ e.numberPrescribedByNationalLegislation ∧
    e.termsPrescribedByNationalLegislation := h

def section191_minimum_membership_witness : ElectoralCommissionComposition where
  members := 3
  numberPrescribedByNationalLegislation := True
  termsPrescribedByNationalLegislation := True

def section191_too_few_members_countermodel : ElectoralCommissionComposition where
  members := 2
  numberPrescribedByNationalLegislation := True
  termsPrescribedByNationalLegislation := True

def section191_missing_number_regulation_countermodel : ElectoralCommissionComposition where
  members := 3
  numberPrescribedByNationalLegislation := False
  termsPrescribedByNationalLegislation := True

def section191_missing_term_regulation_countermodel : ElectoralCommissionComposition where
  members := 3
  numberPrescribedByNationalLegislation := True
  termsPrescribedByNationalLegislation := False

theorem section191_composition_and_statutory_terms_boundaries :
    section191_minimum_membership_witness.valid ∧
    ¬ section191_too_few_members_countermodel.valid ∧
    ¬ section191_missing_number_regulation_countermodel.valid ∧
    ¬ section191_missing_term_regulation_countermodel.valid := by
  simp [ElectoralCommissionComposition.valid,
    section191_minimum_membership_witness,
    section191_too_few_members_countermodel,
    section191_missing_number_regulation_countermodel,
    section191_missing_term_regulation_countermodel]

/-- Section 192: the independent broadcasting authority must be established
by national legislation and serve the public interest, fairness and
diversity of views broadly representing South African society. -/
def section192_complete_authority_witness : BroadcastingAuthority where
  establishedByNationalLegislation := True
  independent := True
  regulatesBroadcastingInPublicInterest := True
  ensuresFairness := True
  ensuresDiversityOfViewsBroadlyRepresentingSociety := True

def section192_missing_statutory_establishment : BroadcastingAuthority where
  establishedByNationalLegislation := False
  independent := True
  regulatesBroadcastingInPublicInterest := True
  ensuresFairness := True
  ensuresDiversityOfViewsBroadlyRepresentingSociety := True

def section192_not_independent : BroadcastingAuthority where
  establishedByNationalLegislation := True
  independent := False
  regulatesBroadcastingInPublicInterest := True
  ensuresFairness := True
  ensuresDiversityOfViewsBroadlyRepresentingSociety := True

def section192_not_public_interest : BroadcastingAuthority where
  establishedByNationalLegislation := True
  independent := True
  regulatesBroadcastingInPublicInterest := False
  ensuresFairness := True
  ensuresDiversityOfViewsBroadlyRepresentingSociety := True

def section192_no_fairness : BroadcastingAuthority where
  establishedByNationalLegislation := True
  independent := True
  regulatesBroadcastingInPublicInterest := True
  ensuresFairness := False
  ensuresDiversityOfViewsBroadlyRepresentingSociety := True

def section192_no_viewpoint_diversity : BroadcastingAuthority where
  establishedByNationalLegislation := True
  independent := True
  regulatesBroadcastingInPublicInterest := True
  ensuresFairness := True
  ensuresDiversityOfViewsBroadlyRepresentingSociety := False

theorem section192_authority_conditions_are_cumulative :
    section192_complete_authority_witness.compliant ∧
    ¬ section192_missing_statutory_establishment.compliant ∧
    ¬ section192_not_independent.compliant ∧
    ¬ section192_not_public_interest.compliant ∧
    ¬ section192_no_fairness.compliant ∧
    ¬ section192_no_viewpoint_diversity.compliant := by
  simp [BroadcastingAuthority.compliant,
    section192_complete_authority_witness,
    section192_missing_statutory_establishment,
    section192_not_independent,
    section192_not_public_interest,
    section192_no_fairness,
    section192_no_viewpoint_diversity]

/-- Section 193(1): baseline citizenship, fitness and statutory qualifications
are cumulative requirements for the covered offices. -/
theorem section193_baseline_qualifications
    (q : Chapter9AppointmentQualifications) (h : q.valid) :
    q.southAfricanCitizen ∧ q.fitAndProperForOffice ∧
    (q.otherStatutoryRequirementsPrescribed →
      q.compliesWithOtherStatutoryRequirements) := h

def section193_no_additional_statutory_qualification_required :
    Chapter9AppointmentQualifications where
  southAfricanCitizen := True
  fitAndProperForOffice := True
  otherStatutoryRequirementsPrescribed := False
  compliesWithOtherStatutoryRequirements := False

theorem section193_additional_qualification_is_conditional :
    section193_no_additional_statutory_qualification_required.valid ∧
    ¬ section193_no_additional_statutory_qualification_required.otherStatutoryRequirementsPrescribed := by
  simp [Chapter9AppointmentQualifications.valid,
    section193_no_additional_statutory_qualification_required]

def section193_prescribed_qualification_not_met :
    Chapter9AppointmentQualifications where
  southAfricanCitizen := True
  fitAndProperForOffice := True
  otherStatutoryRequirementsPrescribed := True
  compliesWithOtherStatutoryRequirements := False

theorem section193_prescribed_qualification_must_be_met :
    ¬ section193_prescribed_qualification_not_met.valid := by
  simp [Chapter9AppointmentQualifications.valid,
    section193_prescribed_qualification_not_met]

def section193_recommendation_without_civil_society_requirement :
    NationalAssemblyAppointmentRecommendation where
  category := .publicProtectorOrAuditorGeneral
  votesFor := 240
  totalAssemblyMembers := 400
  nominatedByProportionallyComposedCommittee := True
  presidentAppointsOnAssemblyRecommendation := True
  otherCommissionAppointmentProcedureUnderNationalLaw := False
  civilSocietyInvolvementMayBeProvided := False

def section193_recommendation_with_civil_society_option :
    NationalAssemblyAppointmentRecommendation where
  category := .publicProtectorOrAuditorGeneral
  votesFor := 240
  totalAssemblyMembers := 400
  nominatedByProportionallyComposedCommittee := True
  presidentAppointsOnAssemblyRecommendation := True
  otherCommissionAppointmentProcedureUnderNationalLaw := False
  civilSocietyInvolvementMayBeProvided := True

theorem section193_civil_society_involvement_is_permissive :
    section193_recommendation_without_civil_society_requirement.valid ∧
    section193_recommendation_with_civil_society_option.valid := by
  simp [NationalAssemblyAppointmentRecommendation.valid,
    NationalAssemblyAppointmentRecommendation.thresholdMet,
    section193_recommendation_without_civil_society_requirement,
    section193_recommendation_with_civil_society_option]

/-- Section 193(2): broad racial and gender composition are considerations,
not mechanically imposed quotas. -/
theorem section193_commission_representation_consideration
    (a : CommissionAppointmentRepresentation) (h : a.valid) :
    a.commissionMemberAppointment →
      a.broadRaceCompositionConsidered ∧ a.broadGenderCompositionConsidered := h

/-- Section 193(3): the Auditor-General's specialised knowledge or experience
must receive due regard in the appointment. -/
theorem section193_ag_specialist_due_regard
    (a : AuditorGeneralAppointmentQualifications) (h : a.valid) :
    a.southAfricanCitizen ∧ a.fitAndProper ∧
    a.dueRegardToSpecialisedKnowledgeOrExperienceInAuditingStateFinanceAndPublicAdministration := h

/-- Section 193(5): the applicable Assembly threshold is category-specific. -/
theorem section193_appointment_thresholds
    (a : NationalAssemblyAppointmentRecommendation) (h : a.valid) :
    a.thresholdMet := h.1

/-- Section 193(5) thresholds are calculated against an actual Assembly
membership and cannot be satisfied by counting more affirmative votes than
there are members. -/
def section193_impossible_overcount :
    NationalAssemblyAppointmentRecommendation where
  category := .publicProtectorOrAuditorGeneral
  votesFor := 100
  totalAssemblyMembers := 10
  nominatedByProportionallyComposedCommittee := True
  presidentAppointsOnAssemblyRecommendation := True
  otherCommissionAppointmentProcedureUnderNationalLaw := False
  civilSocietyInvolvementMayBeProvided := False

theorem section193_overcount_does_not_meet_threshold :
    ¬ section193_impossible_overcount.thresholdMet := by
  simp [NationalAssemblyAppointmentRecommendation.thresholdMet,
    section193_impossible_overcount]

/-- A zero-member Assembly cannot supply a valid percentage denominator. -/
def section193_zero_member_assembly :
    NationalAssemblyAppointmentRecommendation where
  category := .publicProtectorOrAuditorGeneral
  votesFor := 0
  totalAssemblyMembers := 0
  nominatedByProportionallyComposedCommittee := True
  presidentAppointsOnAssemblyRecommendation := True
  otherCommissionAppointmentProcedureUnderNationalLaw := False
  civilSocietyInvolvementMayBeProvided := False

theorem section193_zero_member_assembly_does_not_meet_threshold :
    ¬ section193_zero_member_assembly.thresholdMet := by
  simp [NationalAssemblyAppointmentRecommendation.thresholdMet,
    section193_zero_member_assembly]

/-- Section 193(5): for the two appointment categories governed by this route,
the recommendation is committee-nominated and the President appoints on it. -/
theorem section193_proportional_nomination_and_presidential_appointment
    (a : NationalAssemblyAppointmentRecommendation) (h : a.valid)
    (category : a.category = .publicProtectorOrAuditorGeneral ∨
      a.category = .humanRightsGenderOrElectoralCommissionMember) :
    a.nominatedByProportionallyComposedCommittee ∧
    a.presidentAppointsOnAssemblyRecommendation := h.2 category

def section193_missing_citizenship : Chapter9AppointmentQualifications :=
  { section193_no_additional_statutory_qualification_required with
    southAfricanCitizen := False }

theorem section193_citizenship_is_mandatory :
    ¬ section193_missing_citizenship.valid := by
  simp [Chapter9AppointmentQualifications.valid, section193_missing_citizenship,
    section193_no_additional_statutory_qualification_required]

def section193_missing_fit_and_proper_status : Chapter9AppointmentQualifications :=
  { section193_no_additional_statutory_qualification_required with
    fitAndProperForOffice := False }

theorem section193_fit_and_proper_status_is_mandatory :
    ¬ section193_missing_fit_and_proper_status.valid := by
  simp [Chapter9AppointmentQualifications.valid,
    section193_missing_fit_and_proper_status,
    section193_no_additional_statutory_qualification_required]

def section193_commission_appointment_consideration : CommissionAppointmentRepresentation where
  commissionMemberAppointment := True
  broadRaceCompositionConsidered := True
  broadGenderCompositionConsidered := True

theorem section193_both_representation_factors_must_be_considered :
    section193_commission_appointment_consideration.valid := by
  simp [CommissionAppointmentRepresentation.valid,
    section193_commission_appointment_consideration]

def section193_commission_appointment_omits_race_consideration :
    CommissionAppointmentRepresentation :=
  { section193_commission_appointment_consideration with
    broadRaceCompositionConsidered := False }

theorem section193_race_composition_must_be_considered :
    ¬ section193_commission_appointment_omits_race_consideration.valid := by
  simp [CommissionAppointmentRepresentation.valid,
    section193_commission_appointment_omits_race_consideration]

def section193_commission_appointment_omits_gender_consideration :
    CommissionAppointmentRepresentation :=
  { section193_commission_appointment_consideration with
    broadGenderCompositionConsidered := False }

theorem section193_gender_composition_must_be_considered :
    ¬ section193_commission_appointment_omits_gender_consideration.valid := by
  simp [CommissionAppointmentRepresentation.valid,
    section193_commission_appointment_omits_gender_consideration]

def section193_valid_ag_specialist_appointment : AuditorGeneralAppointmentQualifications where
  southAfricanCitizen := True
  fitAndProper := True
  dueRegardToSpecialisedKnowledgeOrExperienceInAuditingStateFinanceAndPublicAdministration := True

theorem section193_ag_specialist_appointment_is_valid :
    section193_valid_ag_specialist_appointment.valid := by
  simp [AuditorGeneralAppointmentQualifications.valid,
    section193_valid_ag_specialist_appointment]

def section193_ag_appointment_omits_specialist_due_regard :
    AuditorGeneralAppointmentQualifications :=
  { section193_valid_ag_specialist_appointment with
    dueRegardToSpecialisedKnowledgeOrExperienceInAuditingStateFinanceAndPublicAdministration := False }

theorem section193_ag_specialist_due_regard_is_required :
    ¬ section193_ag_appointment_omits_specialist_due_regard.valid := by
  simp [AuditorGeneralAppointmentQualifications.valid,
    section193_ag_appointment_omits_specialist_due_regard]

def section193_commission_member_majority_witness :
    NationalAssemblyAppointmentRecommendation where
  category := .humanRightsGenderOrElectoralCommissionMember
  votesFor := 201
  totalAssemblyMembers := 400
  nominatedByProportionallyComposedCommittee := True
  presidentAppointsOnAssemblyRecommendation := True
  otherCommissionAppointmentProcedureUnderNationalLaw := False
  civilSocietyInvolvementMayBeProvided := False

theorem section193_commission_member_majority_threshold_is_sufficient :
    section193_commission_member_majority_witness.valid := by
  norm_num [NationalAssemblyAppointmentRecommendation.valid,
    NationalAssemblyAppointmentRecommendation.thresholdMet,
    section193_commission_member_majority_witness]

def section193_commission_member_exact_half :
    NationalAssemblyAppointmentRecommendation :=
  { section193_commission_member_majority_witness with votesFor := 200 }

theorem section193_commission_member_exact_half_is_insufficient :
    ¬ section193_commission_member_exact_half.thresholdMet := by
  norm_num [NationalAssemblyAppointmentRecommendation.thresholdMet,
    section193_commission_member_exact_half,
    section193_commission_member_majority_witness]

def section193_missing_proportional_committee_nomination :
    NationalAssemblyAppointmentRecommendation :=
  { section193_recommendation_without_civil_society_requirement with
    nominatedByProportionallyComposedCommittee := False }

theorem section193_proportional_committee_nomination_is_required :
    ¬ section193_missing_proportional_committee_nomination.valid := by
  simp [NationalAssemblyAppointmentRecommendation.valid,
    NationalAssemblyAppointmentRecommendation.thresholdMet,
    section193_missing_proportional_committee_nomination,
    section193_recommendation_without_civil_society_requirement]

def section193_missing_presidential_appointment :
    NationalAssemblyAppointmentRecommendation :=
  { section193_recommendation_without_civil_society_requirement with
    presidentAppointsOnAssemblyRecommendation := False }

theorem section193_presidential_appointment_on_recommendation_is_required :
    ¬ section193_missing_presidential_appointment.valid := by
  simp [NationalAssemblyAppointmentRecommendation.valid,
    NationalAssemblyAppointmentRecommendation.thresholdMet,
    section193_missing_presidential_appointment,
    section193_recommendation_without_civil_society_requirement]

inductive Section193PresidentialAppointee where
  | publicProtector
  | auditorGeneral
  | humanRightsCommissionMember
  | genderEqualityCommissionMember
  | electoralCommissionMember
  deriving DecidableEq, Repr

def section193_presidential_appointment_targets : List Section193PresidentialAppointee :=
  [.publicProtector, .auditorGeneral, .humanRightsCommissionMember,
    .genderEqualityCommissionMember, .electoralCommissionMember]

theorem section193_five_presidential_appointment_targets_are_distinct :
    section193_presidential_appointment_targets.Nodup := by decide

theorem section193_public_protector_is_presidential_appointment_target :
    Section193PresidentialAppointee.publicProtector ∈ section193_presidential_appointment_targets := by decide

theorem section193_auditor_general_is_presidential_appointment_target :
    Section193PresidentialAppointee.auditorGeneral ∈ section193_presidential_appointment_targets := by decide

theorem section193_human_rights_commission_is_presidential_appointment_target :
    Section193PresidentialAppointee.humanRightsCommissionMember ∈ section193_presidential_appointment_targets := by decide

theorem section193_gender_equality_commission_is_presidential_appointment_target :
    Section193PresidentialAppointee.genderEqualityCommissionMember ∈ section193_presidential_appointment_targets := by decide

theorem section193_electoral_commission_is_presidential_appointment_target :
    Section193PresidentialAppointee.electoralCommissionMember ∈ section193_presidential_appointment_targets := by decide

structure Section193PresidentialAppointments where
  publicProtectorOnAssemblyRecommendation : Prop
  auditorGeneralOnAssemblyRecommendation : Prop
  humanRightsCommissionOnAssemblyRecommendation : Prop
  genderEqualityCommissionOnAssemblyRecommendation : Prop
  electoralCommissionOnAssemblyRecommendation : Prop

def Section193PresidentialAppointments.valid
    (a : Section193PresidentialAppointments) : Prop :=
  a.publicProtectorOnAssemblyRecommendation ∧
  a.auditorGeneralOnAssemblyRecommendation ∧
  a.humanRightsCommissionOnAssemblyRecommendation ∧
  a.genderEqualityCommissionOnAssemblyRecommendation ∧
  a.electoralCommissionOnAssemblyRecommendation

def section193_all_five_presidential_appointments : Section193PresidentialAppointments where
  publicProtectorOnAssemblyRecommendation := True
  auditorGeneralOnAssemblyRecommendation := True
  humanRightsCommissionOnAssemblyRecommendation := True
  genderEqualityCommissionOnAssemblyRecommendation := True
  electoralCommissionOnAssemblyRecommendation := True

theorem section193_all_five_named_appointments_follow_assembly_recommendation :
    section193_all_five_presidential_appointments.valid := by
  simp [Section193PresidentialAppointments.valid,
    section193_all_five_presidential_appointments]

/-- Section 194(1): removal requires a specified ground, a committee finding
on that ground, and an Assembly resolution calling for removal. -/
theorem section194_removal_grounds_and_finding
    (r : Chapter9Removal) (h : r.valid)
    (hResolution : r.assemblyResolutionCallingForRemoval) :
    r.committeeFinding ∧ r.committeeFindingOnSpecifiedGround ∧
    r.committeeFindingGround = r.ground := by
  have hAssembly := h.2.1 hResolution
  have hFinding := h.1 hAssembly.1
  exact ⟨hAssembly.1, hFinding.1, hFinding.2⟩

/-- Section 194(2): the Assembly vote threshold differs between the Public
Protector/Auditor-General and a Commission member. -/
theorem section194_removal_vote_thresholds
    (r : Chapter9Removal) (h : r.valid)
    (hResolution : r.assemblyResolutionCallingForRemoval) :
    (r.officeIsPublicProtectorOrAuditorGeneral →
      0 < r.totalAssemblyMembers ∧
      r.votesFor ≤ r.totalAssemblyMembers ∧
      r.votesFor * 3 ≥ r.totalAssemblyMembers * 2) ∧
    (¬ r.officeIsPublicProtectorOrAuditorGeneral →
      0 < r.totalAssemblyMembers ∧
      r.votesFor ≤ r.totalAssemblyMembers ∧
      r.votesFor * 2 > r.totalAssemblyMembers) := by
  have hAssembly := h.2.1 hResolution
  exact ⟨hAssembly.2.1, hAssembly.2.2⟩

/-- A President may suspend a judge or office-holder after removal
committee proceedings have begun, before the Assembly has adopted a removal
resolution. Suspension does not itself constitute removal. -/
def section194_pre_resolution_suspension : Chapter9Removal where
  ground := .misconduct
  committeeFindingGround := .misconduct
  committeeFinding := False
  committeeFindingOnSpecifiedGround := False
  assemblyResolutionCallingForRemoval := False
  officeIsPublicProtectorOrAuditorGeneral := True
  votesFor := 0
  totalAssemblyMembers := 400
  presidentRemovesAfterResolution := False
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := True

theorem section194_suspension_can_precede_assembly_resolution :
    section194_pre_resolution_suspension.valid ∧
    section194_pre_resolution_suspension.presidentSuspendsDuringProceedings ∧
    ¬ section194_pre_resolution_suspension.assemblyResolutionCallingForRemoval ∧
    ¬ section194_pre_resolution_suspension.presidentRemovesAfterResolution := by
  simp [Chapter9Removal.valid, section194_pre_resolution_suspension]

/-- Suspension remains discretionary even after committee proceedings have
started; the President is not required to suspend in every such proceeding. -/
def section194_proceedings_without_suspension : Chapter9Removal where
  ground := .misconduct
  committeeFindingGround := .misconduct
  committeeFinding := False
  committeeFindingOnSpecifiedGround := False
  assemblyResolutionCallingForRemoval := False
  officeIsPublicProtectorOrAuditorGeneral := True
  votesFor := 0
  totalAssemblyMembers := 400
  presidentRemovesAfterResolution := False
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := False

theorem section194_suspension_is_not_compulsory :
    section194_proceedings_without_suspension.valid ∧
    section194_proceedings_without_suspension.removalProceedingsStarted ∧
    ¬ section194_proceedings_without_suspension.presidentSuspendsDuringProceedings := by
  simp [Chapter9Removal.valid, section194_proceedings_without_suspension]

/-- A purported removal vote cannot exceed the actual membership of
the National Assembly, even where the numerical supermajority threshold
would otherwise be exceeded. -/
def section194_impossible_overcount : Chapter9Removal where
  ground := .misconduct
  committeeFindingGround := .misconduct
  committeeFinding := True
  committeeFindingOnSpecifiedGround := True
  assemblyResolutionCallingForRemoval := True
  officeIsPublicProtectorOrAuditorGeneral := True
  votesFor := 100
  totalAssemblyMembers := 10
  presidentRemovesAfterResolution := True
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := False

theorem section194_overcount_removal_is_invalid :
    ¬ section194_impossible_overcount.valid := by
  simp [Chapter9Removal.valid, section194_impossible_overcount]

/-- A zero-member Assembly cannot provide a valid denominator for a
section 194 removal resolution. -/
def section194_zero_member_assembly : Chapter9Removal where
  ground := .misconduct
  committeeFindingGround := .misconduct
  committeeFinding := True
  committeeFindingOnSpecifiedGround := True
  assemblyResolutionCallingForRemoval := True
  officeIsPublicProtectorOrAuditorGeneral := True
  votesFor := 0
  totalAssemblyMembers := 0
  presidentRemovesAfterResolution := True
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := False

theorem section194_zero_member_removal_is_invalid :
    ¬ section194_zero_member_assembly.valid := by
  simp [Chapter9Removal.valid, section194_zero_member_assembly]

def section194_public_protector_two_thirds_witness : Chapter9Removal where
  ground := .misconduct
  committeeFindingGround := .misconduct
  committeeFinding := True
  committeeFindingOnSpecifiedGround := True
  assemblyResolutionCallingForRemoval := True
  officeIsPublicProtectorOrAuditorGeneral := True
  votesFor := 267
  totalAssemblyMembers := 400
  presidentRemovesAfterResolution := True
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := False

def section194_commission_member_majority_witness : Chapter9Removal where
  ground := .incapacity
  committeeFindingGround := .incapacity
  committeeFinding := True
  committeeFindingOnSpecifiedGround := True
  assemblyResolutionCallingForRemoval := True
  officeIsPublicProtectorOrAuditorGeneral := False
  votesFor := 201
  totalAssemblyMembers := 400
  presidentRemovesAfterResolution := True
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := False

def section194_public_protector_below_two_thirds : Chapter9Removal where
  ground := .incompetence
  committeeFindingGround := .incompetence
  committeeFinding := True
  committeeFindingOnSpecifiedGround := True
  assemblyResolutionCallingForRemoval := True
  officeIsPublicProtectorOrAuditorGeneral := True
  votesFor := 266
  totalAssemblyMembers := 400
  presidentRemovesAfterResolution := True
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := False

def section194_commission_member_not_majority : Chapter9Removal where
  ground := .misconduct
  committeeFindingGround := .misconduct
  committeeFinding := True
  committeeFindingOnSpecifiedGround := True
  assemblyResolutionCallingForRemoval := True
  officeIsPublicProtectorOrAuditorGeneral := False
  votesFor := 200
  totalAssemblyMembers := 400
  presidentRemovesAfterResolution := True
  removalProceedingsStarted := True
  presidentSuspendsDuringProceedings := False

theorem section194_office_specific_vote_boundaries :
    section194_public_protector_two_thirds_witness.valid ∧
    section194_commission_member_majority_witness.valid ∧
    ¬ section194_public_protector_below_two_thirds.valid ∧
    ¬ section194_commission_member_not_majority.valid := by
  simp [Chapter9Removal.valid,
    section194_public_protector_two_thirds_witness,
    section194_commission_member_majority_witness,
    section194_public_protector_below_two_thirds,
    section194_commission_member_not_majority]

/-- Section 194(3): suspension is permissive after proceedings commence;
removal by the President is mandatory upon the Assembly resolution. -/
def section194_incapacity_ground_witness : Chapter9Removal :=
  { section194_public_protector_two_thirds_witness with
    ground := .incapacity
    committeeFindingGround := .incapacity }

def section194_incompetence_ground_witness : Chapter9Removal :=
  { section194_public_protector_two_thirds_witness with
    ground := .incompetence
    committeeFindingGround := .incompetence }

theorem section194_all_three_textual_grounds_are_representable :
    section194_public_protector_two_thirds_witness.valid ∧
    section194_incapacity_ground_witness.valid ∧
    section194_incompetence_ground_witness.valid := by
  simp [Chapter9Removal.valid, section194_public_protector_two_thirds_witness,
    section194_incapacity_ground_witness, section194_incompetence_ground_witness]

def section194_resolution_without_committee_finding : Chapter9Removal :=
  { section194_public_protector_two_thirds_witness with
    committeeFinding := False }

theorem section194_resolution_requires_committee_finding :
    ¬ section194_resolution_without_committee_finding.valid := by
  simp [Chapter9Removal.valid, section194_resolution_without_committee_finding,
    section194_public_protector_two_thirds_witness]

def section194_committee_finding_on_wrong_ground : Chapter9Removal :=
  { section194_public_protector_two_thirds_witness with
    committeeFindingGround := .incapacity }

theorem section194_committee_finding_must_match_ground :
    ¬ section194_committee_finding_on_wrong_ground.valid := by
  simp [Chapter9Removal.valid, section194_committee_finding_on_wrong_ground,
    section194_public_protector_two_thirds_witness]

def section194_resolution_without_specified_ground_finding : Chapter9Removal :=
  { section194_public_protector_two_thirds_witness with
    committeeFindingOnSpecifiedGround := False }

theorem section194_committee_finding_must_be_on_specified_ground :
    ¬ section194_resolution_without_specified_ground_finding.valid := by
  simp [Chapter9Removal.valid,
    section194_resolution_without_specified_ground_finding,
    section194_public_protector_two_thirds_witness]

def section194_president_fails_to_remove_after_resolution : Chapter9Removal :=
  { section194_public_protector_two_thirds_witness with
    presidentRemovesAfterResolution := False }

theorem section194_presidential_removal_is_mandatory_after_resolution :
    ¬ section194_president_fails_to_remove_after_resolution.valid := by
  simp [Chapter9Removal.valid,
    section194_president_fails_to_remove_after_resolution,
    section194_public_protector_two_thirds_witness]

def section194_president_removes_without_resolution : Chapter9Removal :=
  { section194_public_protector_two_thirds_witness with
    assemblyResolutionCallingForRemoval := False }

theorem section194_president_cannot_remove_without_resolution :
    ¬ section194_president_removes_without_resolution.valid := by
  simp [Chapter9Removal.valid,
    section194_president_removes_without_resolution,
    section194_public_protector_two_thirds_witness]

def section194_suspension_before_proceedings : Chapter9Removal :=
  { section194_pre_resolution_suspension with
    removalProceedingsStarted := False }

theorem section194_suspension_requires_started_proceedings :
    ¬ section194_suspension_before_proceedings.valid := by
  simp [Chapter9Removal.valid, section194_suspension_before_proceedings,
    section194_pre_resolution_suspension]

theorem section194_presidential_suspension_and_removal
    (r : Chapter9Removal) (h : r.valid) :
    (r.assemblyResolutionCallingForRemoval →
      r.presidentRemovesAfterResolution) ∧
    (r.presidentRemovesAfterResolution →
      r.assemblyResolutionCallingForRemoval) ∧
    (r.presidentSuspendsDuringProceedings →
      r.removalProceedingsStarted) := by
  exact ⟨h.2.2.1.2, h.2.2.1.1, h.2.2.2⟩


end SouthAfricaConstitution.Chapter9
