import Lean

/-!
# Chapter 13: Finance

The finance model records revenue-fund controls, equitable allocation,
budgeting, treasury enforcement, procurement, guarantees, remuneration
oversight, the Financial and Fiscal Commission, Reserve Bank independence,
and provincial/municipal fiscal powers.
-/

namespace SouthAfricaConstitution.Finance

inductive Sphere where
  | national
  | provincial
  | local
  deriving DecidableEq, Repr

/-- Ontology: `ZA-CONST:LegalNorm` and `ZA-CONST:Procedure`. -/
structure RevenueFundWithdrawal where
  moneyReceivedPaidIntoFundUnlessStatutorilyExcluded : Prop
  withdrawalByAppropriation : Prop
  withdrawalByDirectCharge : Prop
  directChargeHasConstitutionalOrStatutoryAuthority : Prop

def RevenueFundWithdrawal.valid (w : RevenueFundWithdrawal) : Prop :=
  w.moneyReceivedPaidIntoFundUnlessStatutorilyExcluded ∧
  (w.withdrawalByAppropriation ∨ w.withdrawalByDirectCharge) ∧
  (w.withdrawalByDirectCharge →
    w.directChargeHasConstitutionalOrStatutoryAuthority)

/-- Ontology: `ZA-CONST:LegalStandard`. Section 214(2): objective considerations governing equitable allocation. -/
inductive EquitableAllocationFactor where
  | nationalInterest
  | nationalDebtAndOtherObligations
  | nationalGovernmentNeedsAndInterests
  | basicServicesAndAllocatedFunctions
  | fiscalCapacityAndEfficiency
  | developmentalAndOtherNeeds
  | economicDisparities
  | provincialAndMunicipalStatutoryObligations
  | stableAndPredictableAllocations
  | emergencyFlexibilityAndSimilarObjectiveFactors
  deriving DecidableEq, Repr

def section214Factors : List EquitableAllocationFactor :=
  [ .nationalInterest, .nationalDebtAndOtherObligations
  , .nationalGovernmentNeedsAndInterests, .basicServicesAndAllocatedFunctions
  , .fiscalCapacityAndEfficiency, .developmentalAndOtherNeeds
  , .economicDisparities, .provincialAndMunicipalStatutoryObligations
  , .stableAndPredictableAllocations, .emergencyFlexibilityAndSimilarObjectiveFactors ]

theorem section214_has_ten_allocation_factors :
    section214Factors.length = 10 := by rfl

/-- Ontology: `ZA-CONST:LegalNorm` and `ZA-CONST:Procedure`. -/
structure EquitableRevenueAllocation where
  divisionAmongThreeSpheresProvidedByAct : Prop
  provincialEquitableSharesDetermined : Prop
  otherConditionalOrUnconditionalAllocationsProvided : Prop
  allocationActActuallyEnacted : Prop
  provincialGovernmentsConsulted : Prop
  organisedLocalGovernmentConsulted : Prop
  financialAndFiscalCommissionConsulted : Prop
  commissionRecommendationsConsidered : Prop
  allListedFactorsTakenIntoAccount : Prop

/-- Section 214(1) specifies what the national allocation Act must provide
for. Subsection (2)'s consultation, consideration and factor requirements
are preconditions to enactment, not duties that arise when no such Act is
enacted. -/
def EquitableRevenueAllocation.valid
    (a : EquitableRevenueAllocation) : Prop :=
  a.divisionAmongThreeSpheresProvidedByAct ∧
  a.provincialEquitableSharesDetermined ∧
  a.otherConditionalOrUnconditionalAllocationsProvided ∧
  (a.allocationActActuallyEnacted →
    a.provincialGovernmentsConsulted ∧
    a.organisedLocalGovernmentConsulted ∧
    a.financialAndFiscalCommissionConsulted ∧
    a.commissionRecommendationsConsidered ∧
    a.allListedFactorsTakenIntoAccount)

/-- Ontology: `ZA-CONST:LegalNorm` and `ZA-CONST:Procedure`. -/
structure PublicBudget where
  transparencyAccountabilityAndEffectiveFinancialManagement : Prop
  revenueSourcesShown : Prop
  revenueAndExpenditureEstimatesShown : Prop
  expenditureAndComplianceShown : Prop
  capitalAndCurrentExpenditureDifferentiated : Prop
  anticipatedDeficitFinancingShown : Prop
  borrowingAndPublicLiabilityIntentionsShown : Prop

def PublicBudget.compliant (b : PublicBudget) : Prop :=
  b.transparencyAccountabilityAndEffectiveFinancialManagement ∧
  b.revenueSourcesShown ∧ b.revenueAndExpenditureEstimatesShown ∧
  b.expenditureAndComplianceShown ∧
  b.capitalAndCurrentExpenditureDifferentiated ∧
  b.anticipatedDeficitFinancingShown ∧
  b.borrowingAndPublicLiabilityIntentionsShown

/-- Section 215(3): each sphere's budget must show revenue and expenditure
estimates, distinguish capital from current expenditure, address anticipated
deficit financing, and disclose borrowing/public-liability intentions. -/
theorem section215_budget_contents
    (b : PublicBudget) (h : b.compliant) :
    b.revenueSourcesShown ∧
    b.revenueAndExpenditureEstimatesShown ∧
    b.expenditureAndComplianceShown ∧
    b.capitalAndCurrentExpenditureDifferentiated ∧
    b.anticipatedDeficitFinancingShown ∧
    b.borrowingAndPublicLiabilityIntentionsShown :=
  h.2

def section215_valid_public_budget : PublicBudget where
  transparencyAccountabilityAndEffectiveFinancialManagement := True
  revenueSourcesShown := True
  revenueAndExpenditureEstimatesShown := True
  expenditureAndComplianceShown := True
  capitalAndCurrentExpenditureDifferentiated := True
  anticipatedDeficitFinancingShown := True
  borrowingAndPublicLiabilityIntentionsShown := True

theorem section215_complete_budget_is_compliant :
    section215_valid_public_budget.compliant := by
  simp [PublicBudget.compliant, section215_valid_public_budget]

def section215_invalid_budget_without_deficit_financing : PublicBudget where
  transparencyAccountabilityAndEffectiveFinancialManagement := True
  revenueSourcesShown := True
  revenueAndExpenditureEstimatesShown := True
  expenditureAndComplianceShown := True
  capitalAndCurrentExpenditureDifferentiated := True
  anticipatedDeficitFinancingShown := False
  borrowingAndPublicLiabilityIntentionsShown := True

theorem section215_budget_must_disclose_deficit_financing :
    ¬ section215_invalid_budget_without_deficit_financing.compliant := by
  simp [PublicBudget.compliant,
    section215_invalid_budget_without_deficit_financing]

structure TreasuryFramework where
  nationalTreasuryEstablishedByAct : Prop
  generallyRecognisedAccountingPractice : Prop
  uniformExpenditureClassifications : Prop
  uniformTreasuryNormsAndStandards : Prop
  treasuryEnforcesComplianceWithMeasures : Prop
  mayStopTransfersForSeriousOrPersistentMaterialBreach : Prop

def TreasuryFramework.valid (t : TreasuryFramework) : Prop :=
  t.nationalTreasuryEstablishedByAct ∧
  t.generallyRecognisedAccountingPractice ∧
  t.uniformExpenditureClassifications ∧
  t.uniformTreasuryNormsAndStandards ∧
  t.treasuryEnforcesComplianceWithMeasures ∧
  t.mayStopTransfersForSeriousOrPersistentMaterialBreach

/-- Section 217(1): all five procurement principles apply together. -/

structure PublicProcurementSystem where
  fair : Prop
  equitable : Prop
  transparent : Prop
  competitive : Prop
  costEffective : Prop

def PublicProcurementSystem.compliant
    (p : PublicProcurementSystem) : Prop :=
  p.fair ∧ p.equitable ∧ p.transparent ∧ p.competitive ∧ p.costEffective

structure ProcurementPreferencePolicy where
  policyActuallyImplemented : Prop
  preferenceCategoriesProvided : Prop
  protectsOrAdvancesPersonsDisadvantagedByUnfairDiscrimination : Prop
  nationalFrameworkPrescribedByAct : Prop
  policyImplementedWithinNationalFramework : Prop

/-- Section 217(3) requires national legislation to prescribe the framework.
Section 217(2) does not compel an organ of state to adopt a preference policy;
if one is implemented, its specified content must remain within that framework. -/
def ProcurementPreferencePolicy.valid
    (p : ProcurementPreferencePolicy) : Prop :=
  p.nationalFrameworkPrescribedByAct ∧
  (p.policyActuallyImplemented →
    (p.preferenceCategoriesProvided ∧
      p.protectsOrAdvancesPersonsDisadvantagedByUnfairDiscrimination ∧
      p.policyImplementedWithinNationalFramework))

def section217_no_preference_policy :
    ProcurementPreferencePolicy where
  policyActuallyImplemented := False
  preferenceCategoriesProvided := False
  protectsOrAdvancesPersonsDisadvantagedByUnfairDiscrimination := False
  nationalFrameworkPrescribedByAct := True
  policyImplementedWithinNationalFramework := False

theorem section217_preference_policy_is_permissive :
    section217_no_preference_policy.valid ∧
    ¬ section217_no_preference_policy.policyActuallyImplemented := by
  simp [ProcurementPreferencePolicy.valid,
    section217_no_preference_policy]

def section217_invalid_policy_outside_national_framework :
    ProcurementPreferencePolicy where
  policyActuallyImplemented := True
  preferenceCategoriesProvided := True
  protectsOrAdvancesPersonsDisadvantagedByUnfairDiscrimination := True
  nationalFrameworkPrescribedByAct := True
  policyImplementedWithinNationalFramework := False

theorem section217_implemented_policy_requires_national_framework :
    ¬ section217_invalid_policy_outside_national_framework.valid := by
  simp [ProcurementPreferencePolicy.valid,
    section217_invalid_policy_outside_national_framework]

def section214_no_allocation_act_yet :
    EquitableRevenueAllocation where
  divisionAmongThreeSpheresProvidedByAct := True
  provincialEquitableSharesDetermined := True
  otherConditionalOrUnconditionalAllocationsProvided := True
  allocationActActuallyEnacted := False
  provincialGovernmentsConsulted := False
  organisedLocalGovernmentConsulted := False
  financialAndFiscalCommissionConsulted := False
  commissionRecommendationsConsidered := False
  allListedFactorsTakenIntoAccount := False

theorem section214_consultation_preconditions_are_enactment_triggered :
    section214_no_allocation_act_yet.valid ∧
    ¬ section214_no_allocation_act_yet.allocationActActuallyEnacted := by
  simp [EquitableRevenueAllocation.valid,
    section214_no_allocation_act_yet]

def section214_invalid_enactment_without_consultation :
    EquitableRevenueAllocation where
  divisionAmongThreeSpheresProvidedByAct := True
  provincialEquitableSharesDetermined := True
  otherConditionalOrUnconditionalAllocationsProvided := True
  allocationActActuallyEnacted := True
  provincialGovernmentsConsulted := False
  organisedLocalGovernmentConsulted := True
  financialAndFiscalCommissionConsulted := True
  commissionRecommendationsConsidered := True
  allListedFactorsTakenIntoAccount := True

theorem section214_enactment_requires_consultation :
    ¬ section214_invalid_enactment_without_consultation.valid := by
  simp [EquitableRevenueAllocation.valid,
    section214_invalid_enactment_without_consultation]

/-- Section 218 applies to each of the three specified government
categories. The annual-report duty is owed by every category, independently
of whether that government granted a guarantee during the reporting year. -/
structure GovernmentLoanGuarantee where
  nationalGuaranteeGranted : Prop
  nationalGuaranteeCompliesWithLegislationConditions : Prop
  provincialGuaranteeGranted : Prop
  provincialGuaranteeCompliesWithLegislationConditions : Prop
  municipalGuaranteeGranted : Prop
  municipalGuaranteeCompliesWithLegislationConditions : Prop
  nationalAnnualGuaranteeReportPublished : Prop
  provincialAnnualGuaranteeReportPublished : Prop
  municipalAnnualGuaranteeReportPublished : Prop
  nationalLegislationEnactedForGuaranteeConditions : Prop
  FFCRecommendationsConsideredBeforeNationalLegislation : Prop

def GovernmentLoanGuarantee.valid (g : GovernmentLoanGuarantee) : Prop :=
  (g.nationalGuaranteeGranted →
    g.nationalGuaranteeCompliesWithLegislationConditions) ∧
  (g.provincialGuaranteeGranted →
    g.provincialGuaranteeCompliesWithLegislationConditions) ∧
  (g.municipalGuaranteeGranted →
    g.municipalGuaranteeCompliesWithLegislationConditions) ∧
  g.nationalAnnualGuaranteeReportPublished ∧
  g.provincialAnnualGuaranteeReportPublished ∧
  g.municipalAnnualGuaranteeReportPublished ∧
  (g.nationalLegislationEnactedForGuaranteeConditions →
    g.FFCRecommendationsConsideredBeforeNationalLegislation)

def section218_annual_reports_when_no_guarantees :
    GovernmentLoanGuarantee where
  nationalGuaranteeGranted := False
  nationalGuaranteeCompliesWithLegislationConditions := False
  provincialGuaranteeGranted := False
  provincialGuaranteeCompliesWithLegislationConditions := False
  municipalGuaranteeGranted := False
  municipalGuaranteeCompliesWithLegislationConditions := False
  nationalAnnualGuaranteeReportPublished := True
  provincialAnnualGuaranteeReportPublished := True
  municipalAnnualGuaranteeReportPublished := True
  nationalLegislationEnactedForGuaranteeConditions := False
  FFCRecommendationsConsideredBeforeNationalLegislation := False

theorem section218_annual_reporting_is_not_conditional_on_a_grant :
    section218_annual_reports_when_no_guarantees.valid ∧
    ¬ section218_annual_reports_when_no_guarantees.nationalGuaranteeGranted ∧
    ¬ section218_annual_reports_when_no_guarantees.provincialGuaranteeGranted ∧
    ¬ section218_annual_reports_when_no_guarantees.municipalGuaranteeGranted := by
  simp [GovernmentLoanGuarantee.valid,
    section218_annual_reports_when_no_guarantees]

def section218_missing_annual_report :
    GovernmentLoanGuarantee where
  nationalGuaranteeGranted := False
  nationalGuaranteeCompliesWithLegislationConditions := True
  provincialGuaranteeGranted := False
  provincialGuaranteeCompliesWithLegislationConditions := True
  municipalGuaranteeGranted := False
  municipalGuaranteeCompliesWithLegislationConditions := True
  nationalAnnualGuaranteeReportPublished := False
  provincialAnnualGuaranteeReportPublished := True
  municipalAnnualGuaranteeReportPublished := True
  nationalLegislationEnactedForGuaranteeConditions := False
  FFCRecommendationsConsideredBeforeNationalLegislation := False

theorem section218_government_must_publish_annual_report :
    ¬ section218_missing_annual_report.valid := by
  simp [GovernmentLoanGuarantee.valid,
    section218_missing_annual_report]

def section218_invalid_national_guarantee :
    GovernmentLoanGuarantee where
  nationalGuaranteeGranted := True
  nationalGuaranteeCompliesWithLegislationConditions := False
  provincialGuaranteeGranted := False
  provincialGuaranteeCompliesWithLegislationConditions := True
  municipalGuaranteeGranted := False
  municipalGuaranteeCompliesWithLegislationConditions := True
  nationalAnnualGuaranteeReportPublished := True
  provincialAnnualGuaranteeReportPublished := True
  municipalAnnualGuaranteeReportPublished := True
  nationalLegislationEnactedForGuaranteeConditions := False
  FFCRecommendationsConsideredBeforeNationalLegislation := False

theorem section218_national_guarantee_must_meet_legislative_conditions :
    ¬ section218_invalid_national_guarantee.valid := by
  simp [GovernmentLoanGuarantee.valid,
    section218_invalid_national_guarantee]

def section218_invalid_provincial_guarantee :
    GovernmentLoanGuarantee where
  nationalGuaranteeGranted := False
  nationalGuaranteeCompliesWithLegislationConditions := True
  provincialGuaranteeGranted := True
  provincialGuaranteeCompliesWithLegislationConditions := False
  municipalGuaranteeGranted := False
  municipalGuaranteeCompliesWithLegislationConditions := True
  nationalAnnualGuaranteeReportPublished := True
  provincialAnnualGuaranteeReportPublished := True
  municipalAnnualGuaranteeReportPublished := True
  nationalLegislationEnactedForGuaranteeConditions := False
  FFCRecommendationsConsideredBeforeNationalLegislation := False

theorem section218_provincial_guarantee_must_meet_legislative_conditions :
    ¬ section218_invalid_provincial_guarantee.valid := by
  simp [GovernmentLoanGuarantee.valid,
    section218_invalid_provincial_guarantee]

def section218_invalid_municipal_guarantee :
    GovernmentLoanGuarantee where
  nationalGuaranteeGranted := False
  nationalGuaranteeCompliesWithLegislationConditions := True
  provincialGuaranteeGranted := False
  provincialGuaranteeCompliesWithLegislationConditions := True
  municipalGuaranteeGranted := True
  municipalGuaranteeCompliesWithLegislationConditions := False
  nationalAnnualGuaranteeReportPublished := True
  provincialAnnualGuaranteeReportPublished := True
  municipalAnnualGuaranteeReportPublished := True
  nationalLegislationEnactedForGuaranteeConditions := False
  FFCRecommendationsConsideredBeforeNationalLegislation := False

theorem section218_municipal_guarantee_must_meet_legislative_conditions :
    ¬ section218_invalid_municipal_guarantee.valid := by
  simp [GovernmentLoanGuarantee.valid,
    section218_invalid_municipal_guarantee]

def section218_invalid_legislation_without_FFC_consideration :
    GovernmentLoanGuarantee where
  nationalGuaranteeGranted := False
  nationalGuaranteeCompliesWithLegislationConditions := True
  provincialGuaranteeGranted := False
  provincialGuaranteeCompliesWithLegislationConditions := True
  municipalGuaranteeGranted := False
  municipalGuaranteeCompliesWithLegislationConditions := True
  nationalAnnualGuaranteeReportPublished := True
  provincialAnnualGuaranteeReportPublished := True
  municipalAnnualGuaranteeReportPublished := True
  nationalLegislationEnactedForGuaranteeConditions := True
  FFCRecommendationsConsideredBeforeNationalLegislation := False

theorem section218_FFC_recommendations_precede_guarantee_legislation :
    ¬ section218_invalid_legislation_without_FFC_consideration.valid := by
  simp [GovernmentLoanGuarantee.valid,
    section218_invalid_legislation_without_FFC_consideration]

def section218_valid_legislation_with_FFC_consideration :
    GovernmentLoanGuarantee where
  nationalGuaranteeGranted := False
  nationalGuaranteeCompliesWithLegislationConditions := True
  provincialGuaranteeGranted := False
  provincialGuaranteeCompliesWithLegislationConditions := True
  municipalGuaranteeGranted := False
  municipalGuaranteeCompliesWithLegislationConditions := True
  nationalAnnualGuaranteeReportPublished := True
  provincialAnnualGuaranteeReportPublished := True
  municipalAnnualGuaranteeReportPublished := True
  nationalLegislationEnactedForGuaranteeConditions := True
  FFCRecommendationsConsideredBeforeNationalLegislation := True

theorem section218_FFC_compliant_legislation_is_permitted :
    section218_valid_legislation_with_FFC_consideration.valid := by
  simp [GovernmentLoanGuarantee.valid,
    section218_valid_legislation_with_FFC_consideration]

/-- Section 219(1)–(5): an Act establishes the remuneration framework;
national legislation establishes an independent recommendations commission;
and recommendation consideration constrains the distinct legislative and
implementation actors. -/
structure PublicOfficeRemunerationFramework where
  frameworkEstablishedByActOfParliament : Prop
  commissionEstablishedByNationalLegislation : Prop
  independentRecommendationsCommissionEstablished : Prop
  commissionRecommendationsCoverSubsection1Remuneration : Prop
  legislationActuallyPassed : Prop
  recommendationsConsideredBeforeLegislation : Prop
  nationalExecutiveImplementsLegislation : Prop
  nationalExecutiveConsideredRecommendations : Prop
  provincialExecutiveImplementsLegislation : Prop
  provincialExecutiveConsideredRecommendations : Prop
  municipalityImplementsLegislation : Prop
  municipalityConsideredRecommendations : Prop
  otherRelevantAuthorityImplementsLegislation : Prop
  otherRelevantAuthorityConsideredRecommendations : Prop
  subsection5FrameworksEstablishedByNationalLegislation : Prop

def PublicOfficeRemunerationFramework.valid
    (r : PublicOfficeRemunerationFramework) : Prop :=
  r.frameworkEstablishedByActOfParliament ∧
  r.commissionEstablishedByNationalLegislation ∧
  r.independentRecommendationsCommissionEstablished ∧
  r.commissionRecommendationsCoverSubsection1Remuneration ∧
  (r.legislationActuallyPassed →
    r.recommendationsConsideredBeforeLegislation) ∧
  ((r.nationalExecutiveImplementsLegislation →
      r.nationalExecutiveConsideredRecommendations) ∧
    (r.provincialExecutiveImplementsLegislation →
      r.provincialExecutiveConsideredRecommendations) ∧
    (r.municipalityImplementsLegislation →
      r.municipalityConsideredRecommendations) ∧
    (r.otherRelevantAuthorityImplementsLegislation →
      r.otherRelevantAuthorityConsideredRecommendations)) ∧
  r.subsection5FrameworksEstablishedByNationalLegislation

/-- No legislation or implementation event means no recommendation
precondition is triggered; the framework and commission duties remain. -/
def section219_no_legislation_or_implementation :
    PublicOfficeRemunerationFramework where
  frameworkEstablishedByActOfParliament := True
  commissionEstablishedByNationalLegislation := True
  independentRecommendationsCommissionEstablished := True
  commissionRecommendationsCoverSubsection1Remuneration := True
  legislationActuallyPassed := False
  recommendationsConsideredBeforeLegislation := False
  nationalExecutiveImplementsLegislation := False
  nationalExecutiveConsideredRecommendations := False
  provincialExecutiveImplementsLegislation := False
  provincialExecutiveConsideredRecommendations := False
  municipalityImplementsLegislation := False
  municipalityConsideredRecommendations := False
  otherRelevantAuthorityImplementsLegislation := False
  otherRelevantAuthorityConsideredRecommendations := False
  subsection5FrameworksEstablishedByNationalLegislation := True

theorem section219_recommendation_preconditions_are_conditional :
    section219_no_legislation_or_implementation.valid ∧
    ¬ section219_no_legislation_or_implementation.legislationActuallyPassed ∧
    ¬ section219_no_legislation_or_implementation.nationalExecutiveImplementsLegislation ∧
    ¬ section219_no_legislation_or_implementation.provincialExecutiveImplementsLegislation ∧
    ¬ section219_no_legislation_or_implementation.municipalityImplementsLegislation ∧
    ¬ section219_no_legislation_or_implementation.otherRelevantAuthorityImplementsLegislation := by
  simp [PublicOfficeRemunerationFramework.valid,
    section219_no_legislation_or_implementation]

def section219_legislation_without_commission_consideration :
    PublicOfficeRemunerationFramework where
  frameworkEstablishedByActOfParliament := True
  commissionEstablishedByNationalLegislation := True
  independentRecommendationsCommissionEstablished := True
  commissionRecommendationsCoverSubsection1Remuneration := True
  legislationActuallyPassed := True
  recommendationsConsideredBeforeLegislation := False
  nationalExecutiveImplementsLegislation := False
  nationalExecutiveConsideredRecommendations := False
  provincialExecutiveImplementsLegislation := False
  provincialExecutiveConsideredRecommendations := False
  municipalityImplementsLegislation := False
  municipalityConsideredRecommendations := False
  otherRelevantAuthorityImplementsLegislation := False
  otherRelevantAuthorityConsideredRecommendations := False
  subsection5FrameworksEstablishedByNationalLegislation := True

theorem section219_legislation_requires_prior_recommendation_consideration :
    ¬ section219_legislation_without_commission_consideration.valid := by
  simp [PublicOfficeRemunerationFramework.valid,
    section219_legislation_without_commission_consideration]

def section219_implementation_without_recommendation_consideration :
    PublicOfficeRemunerationFramework where
  frameworkEstablishedByActOfParliament := True
  commissionEstablishedByNationalLegislation := True
  independentRecommendationsCommissionEstablished := True
  commissionRecommendationsCoverSubsection1Remuneration := True
  legislationActuallyPassed := False
  recommendationsConsideredBeforeLegislation := False
  nationalExecutiveImplementsLegislation := True
  nationalExecutiveConsideredRecommendations := False
  provincialExecutiveImplementsLegislation := True
  provincialExecutiveConsideredRecommendations := False
  municipalityImplementsLegislation := True
  municipalityConsideredRecommendations := False
  otherRelevantAuthorityImplementsLegislation := True
  otherRelevantAuthorityConsideredRecommendations := False
  subsection5FrameworksEstablishedByNationalLegislation := True

theorem section219_implementation_requires_prior_recommendation_consideration :
    ¬ section219_implementation_without_recommendation_consideration.valid := by
  simp [PublicOfficeRemunerationFramework.valid,
    section219_implementation_without_recommendation_consideration]

theorem section219_national_executive_implementation_requires_prior_consideration
    (r : PublicOfficeRemunerationFramework) (h : r.valid)
    (hImplemented : r.nationalExecutiveImplementsLegislation) :
    r.nationalExecutiveConsideredRecommendations := by
  rcases h with ⟨_, _, _, _, _, hRules, _⟩
  rcases hRules with ⟨hNational, _, _, _⟩
  exact hNational hImplemented

theorem section219_provincial_executive_implementation_requires_prior_consideration
    (r : PublicOfficeRemunerationFramework) (h : r.valid)
    (hImplemented : r.provincialExecutiveImplementsLegislation) :
    r.provincialExecutiveConsideredRecommendations := by
  rcases h with ⟨_, _, _, _, _, hRules, _⟩
  rcases hRules with ⟨_, hProvincial, _, _⟩
  exact hProvincial hImplemented

theorem section219_municipal_implementation_requires_prior_consideration
    (r : PublicOfficeRemunerationFramework) (h : r.valid)
    (hImplemented : r.municipalityImplementsLegislation) :
    r.municipalityConsideredRecommendations := by
  rcases h with ⟨_, _, _, _, _, hRules, _⟩
  rcases hRules with ⟨_, _, hMunicipal, _⟩
  exact hMunicipal hImplemented

theorem section219_other_authority_implementation_requires_prior_consideration
    (r : PublicOfficeRemunerationFramework) (h : r.valid)
    (hImplemented : r.otherRelevantAuthorityImplementsLegislation) :
    r.otherRelevantAuthorityConsideredRecommendations := by
  rcases h with ⟨_, _, _, _, _, hRules, _⟩
  rcases hRules with ⟨_, _, _, hOther⟩
  exact hOther hImplemented

structure FinancialAndFiscalCommission where
  independentAndImpartial : Prop
  recommendsToParliamentAndProvincialLegislatures : Prop
  considersAllRelevantSection214Factors : Prop
  reportsRegularlyToParliamentAndProvinces : Prop

def FinancialAndFiscalCommission.compliant
    (c : FinancialAndFiscalCommission) : Prop :=
  c.independentAndImpartial ∧
  c.recommendsToParliamentAndProvincialLegislatures ∧
  c.considersAllRelevantSection214Factors ∧
  c.reportsRegularlyToParliamentAndProvinces

/-- Section 223: the South African Reserve Bank is the Republic's
central bank and its regulation is provided by an Act of Parliament. -/
structure ReserveBankEstablishment where
  institutionIsSouthAfricanReserveBank : Prop
  isCentralBankOfRepublic : Prop
  regulatedByActOfParliament : Prop

def ReserveBankEstablishment.valid
    (r : ReserveBankEstablishment) : Prop :=
  r.institutionIsSouthAfricanReserveBank ∧
  r.isCentralBankOfRepublic ∧
  r.regulatedByActOfParliament

def section223_valid_establishment : ReserveBankEstablishment where
  institutionIsSouthAfricanReserveBank := True
  isCentralBankOfRepublic := True
  regulatedByActOfParliament := True

theorem section223_establishment_has_all_three_constitutional_features :
    section223_valid_establishment.valid →
      section223_valid_establishment.institutionIsSouthAfricanReserveBank ∧
      section223_valid_establishment.isCentralBankOfRepublic ∧
      section223_valid_establishment.regulatedByActOfParliament := by
  intro h
  exact h

def section223_invalid_wrong_institution : ReserveBankEstablishment where
  institutionIsSouthAfricanReserveBank := False
  isCentralBankOfRepublic := True
  regulatedByActOfParliament := True

theorem section223_identity_is_constitutionally_fixed :
    ¬ section223_invalid_wrong_institution.valid := by
  simp [ReserveBankEstablishment.valid, section223_invalid_wrong_institution]

def section223_invalid_not_central_bank_of_republic : ReserveBankEstablishment where
  institutionIsSouthAfricanReserveBank := True
  isCentralBankOfRepublic := False
  regulatedByActOfParliament := True

theorem section223_central_bank_status_is_required :
    ¬ section223_invalid_not_central_bank_of_republic.valid := by
  simp [ReserveBankEstablishment.valid,
    section223_invalid_not_central_bank_of_republic]

def section223_invalid_no_parliamentary_act : ReserveBankEstablishment where
  institutionIsSouthAfricanReserveBank := True
  isCentralBankOfRepublic := True
  regulatedByActOfParliament := False

theorem section223_parliamentary_act_regulation_is_required :
    ¬ section223_invalid_no_parliamentary_act.valid := by
  simp [ReserveBankEstablishment.valid,
    section223_invalid_no_parliamentary_act]

structure ReserveBankMandate where
  centralBankEstablishedByAct : Prop
  protectsCurrencyValue : Prop
  interestOfBalancedAndSustainableEconomicGrowth : Prop
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice : Prop
  independenceIsInPursuitOfPrimaryObject : Prop
  regularConsultationWithResponsibleCabinetMember : Prop

def ReserveBankMandate.compliant (r : ReserveBankMandate) : Prop :=
  r.centralBankEstablishedByAct ∧ r.protectsCurrencyValue ∧
  r.interestOfBalancedAndSustainableEconomicGrowth ∧
  r.performsFunctionsIndependentlyWithoutFearFavourOrPrejudice ∧
  r.independenceIsInPursuitOfPrimaryObject ∧
  r.regularConsultationWithResponsibleCabinetMember

def section224_valid_mandate : ReserveBankMandate where
  centralBankEstablishedByAct := True
  protectsCurrencyValue := True
  interestOfBalancedAndSustainableEconomicGrowth := True
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice := True
  independenceIsInPursuitOfPrimaryObject := True
  regularConsultationWithResponsibleCabinetMember := True

theorem section224_mandate_preserves_object_independence_and_consultation :
    section224_valid_mandate.compliant →
      section224_valid_mandate.protectsCurrencyValue ∧
      section224_valid_mandate.interestOfBalancedAndSustainableEconomicGrowth ∧
      section224_valid_mandate.performsFunctionsIndependentlyWithoutFearFavourOrPrejudice ∧
      section224_valid_mandate.independenceIsInPursuitOfPrimaryObject ∧
      section224_valid_mandate.regularConsultationWithResponsibleCabinetMember := by
  intro h
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

def section224_invalid_currency_protection_omitted : ReserveBankMandate where
  centralBankEstablishedByAct := True
  protectsCurrencyValue := False
  interestOfBalancedAndSustainableEconomicGrowth := True
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice := True
  independenceIsInPursuitOfPrimaryObject := True
  regularConsultationWithResponsibleCabinetMember := True

theorem section224_currency_protection_is_primary_object :
    ¬ section224_invalid_currency_protection_omitted.compliant := by
  simp [ReserveBankMandate.compliant,
    section224_invalid_currency_protection_omitted]

def section224_invalid_growth_interest_omitted : ReserveBankMandate where
  centralBankEstablishedByAct := True
  protectsCurrencyValue := True
  interestOfBalancedAndSustainableEconomicGrowth := False
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice := True
  independenceIsInPursuitOfPrimaryObject := True
  regularConsultationWithResponsibleCabinetMember := True

theorem section224_growth_interest_is_part_of_primary_object :
    ¬ section224_invalid_growth_interest_omitted.compliant := by
  simp [ReserveBankMandate.compliant,
    section224_invalid_growth_interest_omitted]

def section224_invalid_independence_omitted : ReserveBankMandate where
  centralBankEstablishedByAct := True
  protectsCurrencyValue := True
  interestOfBalancedAndSustainableEconomicGrowth := True
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice := False
  independenceIsInPursuitOfPrimaryObject := True
  regularConsultationWithResponsibleCabinetMember := True

theorem section224_independence_is_required :
    ¬ section224_invalid_independence_omitted.compliant := by
  simp [ReserveBankMandate.compliant,
    section224_invalid_independence_omitted]

def section224_invalid_independence_detached_from_object : ReserveBankMandate where
  centralBankEstablishedByAct := True
  protectsCurrencyValue := True
  interestOfBalancedAndSustainableEconomicGrowth := True
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice := True
  independenceIsInPursuitOfPrimaryObject := False
  regularConsultationWithResponsibleCabinetMember := True

theorem section224_independence_is_object_directed :
    ¬ section224_invalid_independence_detached_from_object.compliant := by
  simp [ReserveBankMandate.compliant,
    section224_invalid_independence_detached_from_object]

def section224_invalid_regular_consultation_omitted : ReserveBankMandate where
  centralBankEstablishedByAct := True
  protectsCurrencyValue := True
  interestOfBalancedAndSustainableEconomicGrowth := True
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice := True
  independenceIsInPursuitOfPrimaryObject := True
  regularConsultationWithResponsibleCabinetMember := False

theorem section224_regular_consultation_is_required :
    ¬ section224_invalid_regular_consultation_omitted.compliant := by
  simp [ReserveBankMandate.compliant,
    section224_invalid_regular_consultation_omitted]

/-- Section 225: the Reserve Bank's customary central-bank powers and
functions are determined by an Act and exercised subject to its conditions. -/
structure ReserveBankStatutoryPowers where
  powersAndFunctionsDeterminedByNationalAct : Prop
  powersAndFunctionsCustomarilyExercisedByCentralBanks : Prop
  exercisesOrPerformsPowersAndFunctionsSubjectToStatutoryConditions : Prop

def ReserveBankStatutoryPowers.valid
    (p : ReserveBankStatutoryPowers) : Prop :=
  p.powersAndFunctionsDeterminedByNationalAct ∧
  p.powersAndFunctionsCustomarilyExercisedByCentralBanks ∧
  p.exercisesOrPerformsPowersAndFunctionsSubjectToStatutoryConditions

def section225_valid_statutory_powers : ReserveBankStatutoryPowers where
  powersAndFunctionsDeterminedByNationalAct := True
  powersAndFunctionsCustomarilyExercisedByCentralBanks := True
  exercisesOrPerformsPowersAndFunctionsSubjectToStatutoryConditions := True

theorem section225_all_three_statutory_power_conditions :
    section225_valid_statutory_powers.valid →
      section225_valid_statutory_powers.powersAndFunctionsDeterminedByNationalAct ∧
      section225_valid_statutory_powers.powersAndFunctionsCustomarilyExercisedByCentralBanks ∧
      section225_valid_statutory_powers.exercisesOrPerformsPowersAndFunctionsSubjectToStatutoryConditions := by
  intro h
  exact h

def section225_invalid_powers_not_determined_by_act : ReserveBankStatutoryPowers where
  powersAndFunctionsDeterminedByNationalAct := False
  powersAndFunctionsCustomarilyExercisedByCentralBanks := True
  exercisesOrPerformsPowersAndFunctionsSubjectToStatutoryConditions := True

theorem section225_powers_must_be_determined_by_act :
    ¬ section225_invalid_powers_not_determined_by_act.valid := by
  simp [ReserveBankStatutoryPowers.valid,
    section225_invalid_powers_not_determined_by_act]

def section225_invalid_non_customary_powers : ReserveBankStatutoryPowers where
  powersAndFunctionsDeterminedByNationalAct := True
  powersAndFunctionsCustomarilyExercisedByCentralBanks := False
  exercisesOrPerformsPowersAndFunctionsSubjectToStatutoryConditions := True

theorem section225_customary_central_bank_scope_is_required :
    ¬ section225_invalid_non_customary_powers.valid := by
  simp [ReserveBankStatutoryPowers.valid,
    section225_invalid_non_customary_powers]

def section225_invalid_unconditioned_exercise_or_performance : ReserveBankStatutoryPowers where
  powersAndFunctionsDeterminedByNationalAct := True
  powersAndFunctionsCustomarilyExercisedByCentralBanks := True
  exercisesOrPerformsPowersAndFunctionsSubjectToStatutoryConditions := False

theorem section225_statutory_conditions_govern_exercise_and_performance :
    ¬ section225_invalid_unconditioned_exercise_or_performance.valid := by
  simp [ReserveBankStatutoryPowers.valid,
    section225_invalid_unconditioned_exercise_or_performance]

/-- Provincial and municipal fiscal powers are constitutionally bounded. -/
inductive ProvincialProhibitedTax where
  | personalOrCorporateIncomeTax
  | valueAddedTax
  | generalSalesTax
  | ratesOnProperty
  | customsDuty
  deriving DecidableEq, Repr

inductive MunicipalProhibitedTax where
  | personalOrCorporateIncomeTax
  | valueAddedTax
  | generalSalesTax
  | customsDuty
  deriving DecidableEq, Repr

structure ProvincialTaxPower where
  prohibitedTax : Option ProvincialProhibitedTax
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility : Prop
  regulatedByNationalActAfterFFCRecommendationsConsidered : Prop

def ProvincialTaxPower.valid (t : ProvincialTaxPower) : Prop :=
  t.prohibitedTax = none ∧
  t.doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility ∧
  t.regulatedByNationalActAfterFFCRecommendationsConsidered

/-- Section 229(1)–(2): the constitutional permission to impose a
municipal fiscal charge is not a duty to impose one. The ordinary property-rate
and municipal-service-fee-surcharge route is distinct from the residual-tax
route, which requires both national legislative authorisation and suitability
for local government or the municipality's category. The four prohibited
taxes are excluded from every route. The prejudice restriction applies to an
actual exercise; national legislation's power to regulate is permissive. -/
structure MunicipalFiscalPower where
  taxActuallyImposed : Prop
  propertyRatesImposed : Prop
  surchargeOnMunicipalServiceFeeImposed : Prop
  otherTaxImposed : Prop
  otherTaxAuthorisedByNationalLegislation : Prop
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory : Prop
  prohibitedTax : Option MunicipalProhibitedTax
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility : Prop
  nationalLegislationMayRegulateMunicipalFiscalPower : Prop

def MunicipalFiscalPower.valid (m : MunicipalFiscalPower) : Prop :=
  (m.taxActuallyImposed →
    ((m.propertyRatesImposed ∨ m.surchargeOnMunicipalServiceFeeImposed) ∨
      (m.otherTaxImposed ∧
        m.otherTaxAuthorisedByNationalLegislation ∧
        m.otherTaxAppropriateToLocalGovernmentOrMunicipalCategory)) ∧
    m.prohibitedTax = none ∧
    m.doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility)

/-- A municipality need not impose any tax merely because the
Constitution confers the power. -/
def section229_no_tax_imposed : MunicipalFiscalPower where
  taxActuallyImposed := False
  propertyRatesImposed := False
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := False
  otherTaxAuthorisedByNationalLegislation := False
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := False
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := True
  nationalLegislationMayRegulateMunicipalFiscalPower := True

theorem section229_taxing_power_is_permissive_not_mandatory :
    section229_no_tax_imposed.valid ∧
    ¬ section229_no_tax_imposed.taxActuallyImposed := by
  simp [MunicipalFiscalPower.valid, section229_no_tax_imposed]

/-- Ordinary property rates are a distinct constitutional route and do
not depend on the residual-tax authorisation condition. -/
def section229_valid_property_rate : MunicipalFiscalPower where
  taxActuallyImposed := True
  propertyRatesImposed := True
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := False
  otherTaxAuthorisedByNationalLegislation := False
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := False
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := True
  nationalLegislationMayRegulateMunicipalFiscalPower := True

theorem section229_property_rates_are_a_permitted_category :
    section229_valid_property_rate.valid := by
  simp [MunicipalFiscalPower.valid, section229_valid_property_rate]

def section229_valid_service_fee_surcharge : MunicipalFiscalPower where
  taxActuallyImposed := True
  propertyRatesImposed := False
  surchargeOnMunicipalServiceFeeImposed := True
  otherTaxImposed := False
  otherTaxAuthorisedByNationalLegislation := False
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := False
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := True
  nationalLegislationMayRegulateMunicipalFiscalPower := False

theorem section229_service_fee_surcharge_is_a_permitted_category :
    section229_valid_service_fee_surcharge.valid := by
  simp [MunicipalFiscalPower.valid, section229_valid_service_fee_surcharge]

def section229_valid_authorised_appropriate_other_tax :
    MunicipalFiscalPower where
  taxActuallyImposed := True
  propertyRatesImposed := False
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := True
  otherTaxAuthorisedByNationalLegislation := True
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := True
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := True
  nationalLegislationMayRegulateMunicipalFiscalPower := False

theorem section229_authorised_appropriate_other_tax_is_permitted :
    section229_valid_authorised_appropriate_other_tax.valid := by
  simp [MunicipalFiscalPower.valid,
    section229_valid_authorised_appropriate_other_tax]

/-- The residual-tax route requires both national legislative
authorisation and appropriateness to local government or the municipality's
category. -/
def section229_invalid_unauthorised_residual_tax : MunicipalFiscalPower where
  taxActuallyImposed := True
  propertyRatesImposed := False
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := True
  otherTaxAuthorisedByNationalLegislation := False
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := True
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := True
  nationalLegislationMayRegulateMunicipalFiscalPower := True

theorem section229_residual_tax_requires_national_authorisation :
    ¬ section229_invalid_unauthorised_residual_tax.valid := by
  simp [MunicipalFiscalPower.valid, section229_invalid_unauthorised_residual_tax]

def section229_invalid_inappropriate_residual_tax : MunicipalFiscalPower where
  taxActuallyImposed := True
  propertyRatesImposed := False
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := True
  otherTaxAuthorisedByNationalLegislation := True
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := False
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := True
  nationalLegislationMayRegulateMunicipalFiscalPower := True

theorem section229_residual_tax_must_be_appropriate :
    ¬ section229_invalid_inappropriate_residual_tax.valid := by
  simp [MunicipalFiscalPower.valid, section229_invalid_inappropriate_residual_tax]

def section229_invalid_prohibited_income_tax : MunicipalFiscalPower where
  taxActuallyImposed := True
  propertyRatesImposed := False
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := True
  otherTaxAuthorisedByNationalLegislation := True
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := True
  prohibitedTax := some MunicipalProhibitedTax.personalOrCorporateIncomeTax
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := True
  nationalLegislationMayRegulateMunicipalFiscalPower := True

theorem section229_prohibited_income_tax_is_never_permitted :
    ¬ section229_invalid_prohibited_income_tax.valid := by
  simp [MunicipalFiscalPower.valid, section229_invalid_prohibited_income_tax]

def section229_invalid_prejudicial_tax_exercise : MunicipalFiscalPower where
  taxActuallyImposed := True
  propertyRatesImposed := True
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := False
  otherTaxAuthorisedByNationalLegislation := False
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := False
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := False
  nationalLegislationMayRegulateMunicipalFiscalPower := True

theorem section229_actual_exercise_must_respect_prejudice_limit :
    ¬ section229_invalid_prejudicial_tax_exercise.valid := by
  simp [MunicipalFiscalPower.valid, section229_invalid_prejudicial_tax_exercise]

/-- The prejudice restriction is triggered by an actual exercise;
a municipality that imposes no tax does not violate it merely because the
economic-prejudice predicate is not established. -/
def section229_no_exercise_no_prejudice_finding : MunicipalFiscalPower where
  taxActuallyImposed := False
  propertyRatesImposed := False
  surchargeOnMunicipalServiceFeeImposed := False
  otherTaxImposed := False
  otherTaxAuthorisedByNationalLegislation := False
  otherTaxAppropriateToLocalGovernmentOrMunicipalCategory := False
  prohibitedTax := none
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility := False
  nationalLegislationMayRegulateMunicipalFiscalPower := True

theorem section229_prejudice_limit_applies_to_actual_exercise :
    section229_no_exercise_no_prejudice_finding.valid := by
  simp [MunicipalFiscalPower.valid, section229_no_exercise_no_prejudice_finding]

theorem section229_any_prohibited_tax_is_excluded
    (m : MunicipalFiscalPower) (h : m.valid)
    (hImposed : m.taxActuallyImposed) (tax : MunicipalProhibitedTax)
    (hTax : m.prohibitedTax = some tax) : False := by
  have hValid := h hImposed
  rcases hValid with ⟨_, hProhibited, _⟩
  rw [hTax] at hProhibited
  cases hProhibited

/-- Section 230: a province may raise capital or current-expenditure
loans under national legislation. Current-expenditure loans are restricted to
fiscal-year bridging, and the enabling national legislation follows
consideration of Financial and Fiscal Commission recommendations. -/
structure ProvincialLoan where
  loanActuallyRaised : Prop
  loanForCapitalOrCurrentExpenditure : Prop
  isCurrentExpenditureLoan : Prop
  currentExpenditureLoanNecessaryForBridging : Prop
  bridgingPurposeOccursDuringFiscalYear : Prop
  compliesWithNationalLegislation : Prop
  nationalLegislationEnacted : Prop
  FFCRecommendationsMade : Prop
  FFCRecommendationsConsideredBeforeEnablingLegislation : Prop

/-- Section 230(1) constrains an actual provincial loan; subsection (2)
constrains enactment of the enabling national legislation, and only requires
consideration where FFC recommendations have been made. Neither provision
requires a province to borrow or Parliament to enact legislation. -/
def ProvincialLoan.valid (l : ProvincialLoan) : Prop :=
  (l.loanActuallyRaised →
    l.loanForCapitalOrCurrentExpenditure ∧
    (l.isCurrentExpenditureLoan →
      l.currentExpenditureLoanNecessaryForBridging ∧
      l.bridgingPurposeOccursDuringFiscalYear) ∧
    l.compliesWithNationalLegislation) ∧
  (l.nationalLegislationEnacted →
    (l.FFCRecommendationsMade →
      l.FFCRecommendationsConsideredBeforeEnablingLegislation))

/-- Section 230A: municipal borrowing permissions and their exercise
conditions. The model distinguishes the existence of a permission from an
actual loan, current-expenditure borrowing, a future-Council commitment and
enactment of enabling national legislation. -/
structure MunicipalLoan where
  loanForCapitalOrCurrentExpenditure : Prop
  loanActuallyRaised : Prop
  isCurrentExpenditureLoan : Prop
  currentExpenditureLoanNecessaryForBridging : Prop
  bridgingPurposeOccursDuringFiscalYear : Prop
  compliesWithNationalLegislation : Prop
  loanForMunicipality : Prop
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments : Prop
  futureCouncilActuallyBound : Prop
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority : Prop
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments : Prop
  futureCouncilCommitmentCompliesWithNationalLegislation : Prop
  nationalLegislationEnacted : Prop
  FFCRecommendationsMade : Prop
  FFCRecommendationsConsideredBeforeEnablingLegislation : Prop

def MunicipalLoan.valid (l : MunicipalLoan) : Prop :=
  (l.loanActuallyRaised →
    l.loanForMunicipality ∧
    l.loanForCapitalOrCurrentExpenditure ∧
    l.compliesWithNationalLegislation) ∧
  (l.loanActuallyRaised ∧ l.isCurrentExpenditureLoan →
    l.currentExpenditureLoanNecessaryForBridging ∧
      l.bridgingPurposeOccursDuringFiscalYear) ∧
  (l.futureCouncilActuallyBound →
    l.mayBindItselfAndFutureCouncilToSecureLoansOrInvestments ∧
    l.futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority ∧
    l.futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments ∧
    l.futureCouncilCommitmentCompliesWithNationalLegislation) ∧
  (l.nationalLegislationEnacted →
    (l.FFCRecommendationsMade →
      l.FFCRecommendationsConsideredBeforeEnablingLegislation))

theorem provincial_current_expenditure_loan_is_bridging_only
    (l : ProvincialLoan) (h : l.valid)
    (hRaised : l.loanActuallyRaised)
    (hCurrent : l.isCurrentExpenditureLoan) :
    l.currentExpenditureLoanNecessaryForBridging ∧
      l.bridgingPurposeOccursDuringFiscalYear :=
  (h.1 hRaised).2.1 hCurrent

theorem municipal_current_expenditure_loan_is_bridging_only
    (l : MunicipalLoan) (h : l.valid)
    (hRaised : l.loanActuallyRaised)
    (hCurrent : l.isCurrentExpenditureLoan) :
    l.currentExpenditureLoanNecessaryForBridging ∧
      l.bridgingPurposeOccursDuringFiscalYear := by
  rcases h with ⟨_, hCurrentRule, _, _⟩
  exact hCurrentRule ⟨hRaised, hCurrent⟩

theorem municipal_actual_loan_is_for_the_municipality
    (l : MunicipalLoan) (h : l.valid)
    (hRaised : l.loanActuallyRaised) :
    l.loanForMunicipality :=
  (h.1 hRaised).1

theorem municipal_future_council_commitment_uses_both_authority_capacities
    (l : MunicipalLoan) (h : l.valid)
    (hBound : l.futureCouncilActuallyBound) :
    l.futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := by
  rcases h with ⟨_, _, hBinding, _⟩
  exact (hBinding hBound).2.1

/-- A purported municipal borrowing for another entity is not within
Section 230A(1)(a), even if every other borrowing condition is satisfied. -/
def section230A_invalid_loan_not_for_municipality : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := True
  loanForMunicipality := False
  loanActuallyRaised := True
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := True
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := False
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := False
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := False
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_loan_must_be_for_the_municipality :
    ¬ section230A_invalid_loan_not_for_municipality.valid := by
  simp [MunicipalLoan.valid, section230A_invalid_loan_not_for_municipality]

/-- A future-Council commitment must be made in the exercise of both
legislative and executive authority, and must remain purpose- and
legislation-constrained. -/
def section230A_invalid_future_commitment_without_both_authority_capacities :
    MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := False
  loanForMunicipality := False
  loanActuallyRaised := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := True
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := False
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := True
  futureCouncilCommitmentCompliesWithNationalLegislation := True
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_future_commitment_requires_both_authority_capacities :
    ¬ section230A_invalid_future_commitment_without_both_authority_capacities.valid := by
  simp [MunicipalLoan.valid,
    section230A_invalid_future_commitment_without_both_authority_capacities]

def section230_valid_no_loan_or_enabling_act : ProvincialLoan where
  loanActuallyRaised := False
  loanForCapitalOrCurrentExpenditure := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  nationalLegislationEnacted := False
  FFCRecommendationsMade := True
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230_provincial_borrowing_is_permissive :
    section230_valid_no_loan_or_enabling_act.valid ∧
    ¬ section230_valid_no_loan_or_enabling_act.loanActuallyRaised := by
  simp [ProvincialLoan.valid, section230_valid_no_loan_or_enabling_act]

def section230_valid_capital_loan : ProvincialLoan where
  loanActuallyRaised := True
  loanForCapitalOrCurrentExpenditure := True
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := True
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230_capital_loan_is_not_subject_to_current_bridging_rule :
    section230_valid_capital_loan.valid := by
  simp [ProvincialLoan.valid, section230_valid_capital_loan]

def section230_valid_enabling_act_without_ffc_recommendations : ProvincialLoan where
  loanActuallyRaised := False
  loanForCapitalOrCurrentExpenditure := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  nationalLegislationEnacted := True
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230_no_recommendations_no_consideration_trigger :
    section230_valid_enabling_act_without_ffc_recommendations.valid := by
  simp [ProvincialLoan.valid,
    section230_valid_enabling_act_without_ffc_recommendations]

def section230_invalid_current_loan_outside_fiscal_year : ProvincialLoan where
  loanActuallyRaised := True
  loanForCapitalOrCurrentExpenditure := True
  isCurrentExpenditureLoan := True
  currentExpenditureLoanNecessaryForBridging := True
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := True
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230_bridging_purpose_must_be_within_fiscal_year :
    ¬ section230_invalid_current_loan_outside_fiscal_year.valid := by
  simp [ProvincialLoan.valid, section230_invalid_current_loan_outside_fiscal_year]

def section230_invalid_current_loan_without_bridging_need : ProvincialLoan where
  loanActuallyRaised := True
  loanForCapitalOrCurrentExpenditure := True
  isCurrentExpenditureLoan := True
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := True
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230_current_expenditure_requires_bridging :
    ¬ section230_invalid_current_loan_without_bridging_need.valid := by
  simp [ProvincialLoan.valid, section230_invalid_current_loan_without_bridging_need]

def section230_invalid_unconsidered_ffc_recommendation : ProvincialLoan where
  loanActuallyRaised := False
  loanForCapitalOrCurrentExpenditure := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  nationalLegislationEnacted := True
  FFCRecommendationsMade := True
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230_enabling_act_requires_consideration_of_made_recommendations :
    ¬ section230_invalid_unconsidered_ffc_recommendation.valid := by
  simp [ProvincialLoan.valid, section230_invalid_unconsidered_ffc_recommendation]

/-- Section 230A: where FFC recommendations exist, they must be considered
before the enabling national legislation is enacted. -/
theorem section230A_consideration_is_triggered_by_recommendations
    (l : MunicipalLoan) (h : l.valid)
    (hEnacted : l.nationalLegislationEnacted)
    (hRecommendations : l.FFCRecommendationsMade) :
    l.FFCRecommendationsConsideredBeforeEnablingLegislation := by
  rcases h with ⟨_, _, _, hFFC⟩
  exact hFFC hEnacted hRecommendations

theorem municipal_future_council_commitment_is_limited_to_loan_security
    (l : MunicipalLoan) (h : l.valid)
    (hBinds : l.futureCouncilActuallyBound) :
    l.mayBindItselfAndFutureCouncilToSecureLoansOrInvestments ∧
      l.futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority ∧
      l.futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments ∧
      l.futureCouncilCommitmentCompliesWithNationalLegislation := by
  rcases h with ⟨_, _, hBinding, _⟩
  exact hBinding hBinds


/-! ## Detailed revenue-fund, budget, treasury and fiscal safeguards -/

/- Sections 213 and 226: national and provincial receipts enter the
respective Revenue Fund, subject only to reasonable statutory exclusions;
withdrawals require appropriation or an authorised direct charge. -/
/-- A compliant Section 230A arrangement exercises both borrowing
permissions and enacts enabling legislation after considering FFC advice. -/
def section230A_valid_municipal_loan : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := True
  loanForMunicipality := True
  loanActuallyRaised := True
  isCurrentExpenditureLoan := True
  currentExpenditureLoanNecessaryForBridging := True
  bridgingPurposeOccursDuringFiscalYear := True
  compliesWithNationalLegislation := True
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := True
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := True
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := True
  futureCouncilCommitmentCompliesWithNationalLegislation := True
  nationalLegislationEnacted := True
  FFCRecommendationsMade := True
  FFCRecommendationsConsideredBeforeEnablingLegislation := True

theorem section230A_compliant_municipal_loan :
    section230A_valid_municipal_loan.valid := by
  simp [MunicipalLoan.valid, section230A_valid_municipal_loan]

/-- The constitutional permission does not require a Council to borrow. -/
def section230A_no_loan_taken : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := True
  loanForMunicipality := False
  loanActuallyRaised := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := False
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := False
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := False
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_borrowing_permission_is_not_a_duty :
    section230A_no_loan_taken.valid ∧
    ¬ section230A_no_loan_taken.loanActuallyRaised := by
  simp [MunicipalLoan.valid, section230A_no_loan_taken]

def section230A_invalid_current_loan_without_bridging_need : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := True
  loanForMunicipality := True
  loanActuallyRaised := True
  isCurrentExpenditureLoan := True
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := True
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := False
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := False
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := False
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_current_expenditure_requires_fiscal_year_bridging :
    ¬ section230A_invalid_current_loan_without_bridging_need.valid := by
  simp [MunicipalLoan.valid,
    section230A_invalid_current_loan_without_bridging_need]

def section230A_invalid_current_loan_outside_fiscal_year : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := True
  loanForMunicipality := True
  loanActuallyRaised := True
  isCurrentExpenditureLoan := True
  currentExpenditureLoanNecessaryForBridging := True
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := True
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := False
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := False
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := False
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_bridging_purpose_must_be_within_fiscal_year :
    ¬ section230A_invalid_current_loan_outside_fiscal_year.valid := by
  simp [MunicipalLoan.valid,
    section230A_invalid_current_loan_outside_fiscal_year]

def section230A_valid_enabling_act_without_ffc_recommendations : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := False
  loanForMunicipality := False
  loanActuallyRaised := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := False
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := False
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := False
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := True
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_no_recommendations_no_consideration_trigger :
    section230A_valid_enabling_act_without_ffc_recommendations.valid := by
  simp [MunicipalLoan.valid,
    section230A_valid_enabling_act_without_ffc_recommendations]

def section230A_invalid_future_council_commitment_without_national_law :
    MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := False
  loanForMunicipality := False
  loanActuallyRaised := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := True
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := True
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := True
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_future_council_commitment_requires_national_law :
    ¬ section230A_invalid_future_council_commitment_without_national_law.valid := by
  simp [MunicipalLoan.valid,
    section230A_invalid_future_council_commitment_without_national_law]

def section230A_invalid_future_council_binding : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := True
  loanForMunicipality := False
  loanActuallyRaised := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := True
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := True
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := False
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := False
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_future_council_binding_is_purpose_limited :
    ¬ section230A_invalid_future_council_binding.valid := by
  simp [MunicipalLoan.valid,
    section230A_invalid_future_council_binding]

def section230A_invalid_legislation_without_FFC_consideration : MunicipalLoan where
  loanForCapitalOrCurrentExpenditure := True
  loanForMunicipality := False
  loanActuallyRaised := False
  isCurrentExpenditureLoan := False
  currentExpenditureLoanNecessaryForBridging := False
  bridgingPurposeOccursDuringFiscalYear := False
  compliesWithNationalLegislation := False
  mayBindItselfAndFutureCouncilToSecureLoansOrInvestments := True
  futureCouncilActuallyBound := False
  futureCouncilCommitmentInExerciseOfLegislativeAndExecutiveAuthority := False
  futureCouncilCommitmentLimitedToSecuringMunicipalLoansOrInvestments := False
  futureCouncilCommitmentCompliesWithNationalLegislation := False
  nationalLegislationEnacted := True
  FFCRecommendationsMade := True
  FFCRecommendationsConsideredBeforeEnablingLegislation := False

theorem section230A_enabling_legislation_requires_prior_FFC_consideration :
    ¬ section230A_invalid_legislation_without_FFC_consideration.valid := by
  simp [MunicipalLoan.valid,
    section230A_invalid_legislation_without_FFC_consideration]

structure NationalRevenueFundControl where
  allNationalGovernmentMoneyPaidIntoFund : Prop
  moneyExcludedByActOfParliament : Prop
  exclusionIsReasonable : Prop
  actualWithdrawalOccurs : Prop
  withdrawalsByParliamentaryAppropriation : Prop
  withdrawalsByConstitutionalOrStatutoryDirectCharge : Prop
  provincialEquitableShareIsDirectCharge : Prop

/-- Section 213(1)–(3): all national-government receipts enter the Fund
unless reasonably excluded by Act; each actual withdrawal must use one of
the two constitutional routes. The provincial equitable share is itself a
direct charge. No withdrawal is constitutionally required to occur. -/
def NationalRevenueFundControl.valid
    (f : NationalRevenueFundControl) : Prop :=
  f.allNationalGovernmentMoneyPaidIntoFund ∧
  (f.moneyExcludedByActOfParliament → f.exclusionIsReasonable) ∧
  (f.actualWithdrawalOccurs →
    (f.withdrawalsByParliamentaryAppropriation ∨
      f.withdrawalsByConstitutionalOrStatutoryDirectCharge)) ∧
  f.provincialEquitableShareIsDirectCharge

structure ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund : Prop
  moneyExcludedByActOfParliament : Prop
  exclusionIsReasonable : Prop
  actualWithdrawalOccurs : Prop
  withdrawalsByProvincialAppropriation : Prop
  withdrawalsByConstitutionalOrProvincialActDirectCharge : Prop
  localGovernmentAllocationIsDirectCharge : Prop
  nationalLegislationMayDetermineFramework : Prop
  frameworkActuallyEnacted : Prop
  frameworkProvidesForProvincialDirectChargeAuthorisation : Prop
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities : Prop

/-- Section 226(1)–(4): the Fund receipt/exclusion and direct-charge
framework is distinct from the rule governing each actual withdrawal.
The optional national framework is conditional on enactment. -/
def ProvincialRevenueFundControl.valid
    (f : ProvincialRevenueFundControl) : Prop :=
  f.allProvincialGovernmentMoneyPaidIntoFund ∧
  (f.moneyExcludedByActOfParliament → f.exclusionIsReasonable) ∧
  (f.actualWithdrawalOccurs →
    (f.withdrawalsByProvincialAppropriation ∨
      f.withdrawalsByConstitutionalOrProvincialActDirectCharge)) ∧
  f.localGovernmentAllocationIsDirectCharge ∧
  f.nationalLegislationMayDetermineFramework ∧
  (f.frameworkActuallyEnacted →
    f.frameworkProvidesForProvincialDirectChargeAuthorisation ∧
    f.frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities)

/-- Section 226(4): Parliament may enact a framework for the two specified
provincial-fund/local-government mechanisms, but the Constitution does not
require that optional framework to have been enacted. -/
def section226_no_optional_framework_enacted :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_optional_framework_need_not_be_enacted :
    section226_no_optional_framework_enacted.valid ∧
    ¬ section226_no_optional_framework_enacted.frameworkActuallyEnacted := by
  simp [ProvincialRevenueFundControl.valid,
    section226_no_optional_framework_enacted]

/-- Section 215(2): national legislation specifies budget form, tabling
deadlines and revenue/expenditure compliance disclosures. -/
structure BudgetLegislativeFramework where
  budgetFormPrescribedForAllSpheres : Prop
  nationalAndProvincialTablingDatesPrescribed : Prop
  revenueSourcesShown : Prop
  proposedExpenditureComplianceWithNationalLawShown : Prop

def BudgetLegislativeFramework.valid
    (b : BudgetLegislativeFramework) : Prop :=
  b.budgetFormPrescribedForAllSpheres ∧
  b.nationalAndProvincialTablingDatesPrescribed ∧
  b.revenueSourcesShown ∧
  b.proposedExpenditureComplianceWithNationalLawShown

/-- Section 216(2)–(5): a stop decision is discretionary, may be
enforced immediately, is capped at 120 days, and lapses retrospectively
unless Parliament approves it through the required process completed within
30 days. The Auditor-General report and provincial hearing are prerequisites
to parliamentary approval or renewal, not duties triggered by a stop that
Parliament never considers. -/
def section215_valid_budget_legislative_framework :
    BudgetLegislativeFramework where
  budgetFormPrescribedForAllSpheres := True
  nationalAndProvincialTablingDatesPrescribed := True
  revenueSourcesShown := True
  proposedExpenditureComplianceWithNationalLawShown := True

theorem section215_national_legislation_must_prescribe_budget_framework :
    section215_valid_budget_legislative_framework.valid := by
  simp [BudgetLegislativeFramework.valid,
    section215_valid_budget_legislative_framework]

def section215_invalid_framework_without_tabling_dates :
    BudgetLegislativeFramework where
  budgetFormPrescribedForAllSpheres := True
  nationalAndProvincialTablingDatesPrescribed := False
  revenueSourcesShown := True
  proposedExpenditureComplianceWithNationalLawShown := True

theorem section215_framework_must_prescribe_tabling_dates :
    ¬ section215_invalid_framework_without_tabling_dates.valid := by
  simp [BudgetLegislativeFramework.valid,
    section215_invalid_framework_without_tabling_dates]

structure TreasuryTransferStopProcedure where
  seriousOrPersistentMaterialBreach : Prop
  treasuryHasPowerToStopTransfer : Prop
  stopDecisionMade : Prop
  immediateEnforcementPermitted : Prop
  stopActuallyEnforcedImmediately : Prop
  daysTransferStopped : Nat
  parliamentaryApprovalProcessSubstantiallyLikeSection76 : Prop
  processCompletedWithin30Days : Prop
  parliamentApprovesStop : Prop
  stopLapsesRetrospectivelyUnlessApproved : Prop
  renewalDays : Nat
  renewalFollowsSubsection3Process : Prop
  renewalProcessCompletedWithin30Days : Prop
  parliamentApprovesRenewal : Prop
  auditorGeneralReportsBeforeApprovalOrRenewal : Prop
  provinceGivenOpportunityToAnswerBeforeCommittee : Prop

def TreasuryTransferStopProcedure.valid
    (s : TreasuryTransferStopProcedure) : Prop :=
  s.treasuryHasPowerToStopTransfer ∧
  (s.stopActuallyEnforcedImmediately → s.stopDecisionMade) ∧
  (s.parliamentApprovesStop → s.stopDecisionMade) ∧
  (s.parliamentApprovesRenewal →
    s.stopDecisionMade ∧
    s.renewalDays ≤ 120 ∧
    s.renewalFollowsSubsection3Process ∧
    s.renewalProcessCompletedWithin30Days ∧
    s.auditorGeneralReportsBeforeApprovalOrRenewal ∧
    s.provinceGivenOpportunityToAnswerBeforeCommittee) ∧
  (s.stopDecisionMade →
    s.seriousOrPersistentMaterialBreach ∧
    s.immediateEnforcementPermitted ∧
    s.daysTransferStopped ≤ 120 ∧
    (s.stopActuallyEnforcedImmediately → s.immediateEnforcementPermitted) ∧
    (s.parliamentApprovesStop →
      s.parliamentaryApprovalProcessSubstantiallyLikeSection76 ∧
      s.processCompletedWithin30Days ∧
      s.auditorGeneralReportsBeforeApprovalOrRenewal ∧
      s.provinceGivenOpportunityToAnswerBeforeCommittee) ∧
    (¬ s.parliamentApprovesStop →
      s.stopLapsesRetrospectivelyUnlessApproved))

/-- A stop decision need not be enforced immediately. If Parliament does
not approve it through the required process, it lapses retrospectively. -/
def section216_stop_not_immediately_enforced_and_lapsed :
    TreasuryTransferStopProcedure where
  seriousOrPersistentMaterialBreach := True
  treasuryHasPowerToStopTransfer := True
  stopDecisionMade := True
  immediateEnforcementPermitted := True
  stopActuallyEnforcedImmediately := False
  daysTransferStopped := 20
  parliamentaryApprovalProcessSubstantiallyLikeSection76 := False
  processCompletedWithin30Days := False
  parliamentApprovesStop := False
  stopLapsesRetrospectivelyUnlessApproved := True
  renewalDays := 0
  renewalFollowsSubsection3Process := False
  renewalProcessCompletedWithin30Days := False
  parliamentApprovesRenewal := False
  auditorGeneralReportsBeforeApprovalOrRenewal := False
  provinceGivenOpportunityToAnswerBeforeCommittee := False

theorem section216_nonapproval_requires_retrospective_lapse :
    section216_stop_not_immediately_enforced_and_lapsed.valid ∧
    ¬ section216_stop_not_immediately_enforced_and_lapsed.stopActuallyEnforcedImmediately ∧
    section216_stop_not_immediately_enforced_and_lapsed.stopLapsesRetrospectivelyUnlessApproved := by
  simp [TreasuryTransferStopProcedure.valid,
    section216_stop_not_immediately_enforced_and_lapsed]

def section216_stop_at_120_day_limit :
    TreasuryTransferStopProcedure where
  seriousOrPersistentMaterialBreach := True
  treasuryHasPowerToStopTransfer := True
  stopDecisionMade := True
  immediateEnforcementPermitted := True
  stopActuallyEnforcedImmediately := False
  daysTransferStopped := 120
  parliamentaryApprovalProcessSubstantiallyLikeSection76 := False
  processCompletedWithin30Days := False
  parliamentApprovesStop := False
  stopLapsesRetrospectivelyUnlessApproved := True
  renewalDays := 0
  renewalFollowsSubsection3Process := False
  renewalProcessCompletedWithin30Days := False
  parliamentApprovesRenewal := False
  auditorGeneralReportsBeforeApprovalOrRenewal := False
  provinceGivenOpportunityToAnswerBeforeCommittee := False

theorem section216_120_day_initial_limit_is_inclusive :
    section216_stop_at_120_day_limit.valid := by
  simp [TreasuryTransferStopProcedure.valid,
    section216_stop_at_120_day_limit]

def section216_invalid_stop_over_120_days :
    TreasuryTransferStopProcedure where
  seriousOrPersistentMaterialBreach := True
  treasuryHasPowerToStopTransfer := True
  stopDecisionMade := True
  immediateEnforcementPermitted := True
  stopActuallyEnforcedImmediately := False
  daysTransferStopped := 121
  parliamentaryApprovalProcessSubstantiallyLikeSection76 := False
  processCompletedWithin30Days := False
  parliamentApprovesStop := False
  stopLapsesRetrospectivelyUnlessApproved := True
  renewalDays := 0
  renewalFollowsSubsection3Process := False
  renewalProcessCompletedWithin30Days := False
  parliamentApprovesRenewal := False
  auditorGeneralReportsBeforeApprovalOrRenewal := False
  provinceGivenOpportunityToAnswerBeforeCommittee := False

theorem section216_initial_stop_cannot_exceed_120_days :
    ¬ section216_invalid_stop_over_120_days.valid := by
  simp [TreasuryTransferStopProcedure.valid,
    section216_invalid_stop_over_120_days]

/-- Parliament is not obliged to renew an approved transfer stop. If it
chooses to renew, the constitutional process and 120-day limit constrain that
renewal. -/
def section216_initial_stop_not_renewed :
    TreasuryTransferStopProcedure where
  seriousOrPersistentMaterialBreach := True
  treasuryHasPowerToStopTransfer := True
  stopDecisionMade := True
  immediateEnforcementPermitted := True
  stopActuallyEnforcedImmediately := True
  daysTransferStopped := 30
  parliamentaryApprovalProcessSubstantiallyLikeSection76 := True
  processCompletedWithin30Days := True
  parliamentApprovesStop := True
  stopLapsesRetrospectivelyUnlessApproved := False
  renewalDays := 0
  renewalFollowsSubsection3Process := False
  renewalProcessCompletedWithin30Days := False
  parliamentApprovesRenewal := False
  auditorGeneralReportsBeforeApprovalOrRenewal := True
  provinceGivenOpportunityToAnswerBeforeCommittee := True

theorem section216_renewal_is_discretionary :
    section216_initial_stop_not_renewed.valid ∧
    ¬ section216_initial_stop_not_renewed.parliamentApprovesRenewal := by
  simp [TreasuryTransferStopProcedure.valid,
    section216_initial_stop_not_renewed]

/-- If Parliament does renew a stop, the renewed period is limited to 120
days and the subsection (3) process, Auditor-General report and provincial
hearing requirements apply. -/
theorem section216_renewal_requires_subsection3_process
    (s : TreasuryTransferStopProcedure) (h : s.valid)
    (hRenewed : s.parliamentApprovesRenewal) :
    s.stopDecisionMade ∧ s.renewalDays ≤ 120 ∧
      s.renewalFollowsSubsection3Process ∧
      s.renewalProcessCompletedWithin30Days ∧
      s.auditorGeneralReportsBeforeApprovalOrRenewal ∧
      s.provinceGivenOpportunityToAnswerBeforeCommittee :=
  by
    rcases h with ⟨_, _, _, hRenewal, _⟩
    exact hRenewal hRenewed

/-- Parliament may approve the initial stop only after the section 76-like
process, completed within 30 days, the Auditor-General's report and the
province's opportunity to answer. -/
theorem section216_approval_requires_process_and_hearing
    (s : TreasuryTransferStopProcedure) (h : s.valid)
    (hDecision : s.stopDecisionMade) (hApproved : s.parliamentApprovesStop) :
    s.parliamentaryApprovalProcessSubstantiallyLikeSection76 ∧
    s.processCompletedWithin30Days ∧
    s.auditorGeneralReportsBeforeApprovalOrRenewal ∧
    s.provinceGivenOpportunityToAnswerBeforeCommittee := by
  rcases h with ⟨_, _, _, _, hStop⟩
  rcases hStop hDecision with ⟨_, _, _, _, hApproval, _⟩
  exact hApproval hApproved

/- Section 219: public-office remuneration frameworks cover political and
traditional offices, upper limits for subnational elected offices, and
separate frameworks for constitutional office-holders and judges. -/
/-- Section 219(1) and (5): each constitutional office-holder category
is represented separately, rather than hidden inside one grouped flag. -/
structure RemunerationFrameworkScope where
  frameworkForNationalAssemblyMembers : Prop
  frameworkForPermanentNCOPDelegates : Prop
  frameworkForCabinetMembers : Prop
  frameworkForDeputyMinisters : Prop
  frameworkForTraditionalLeaders : Prop
  frameworkForTraditionalLeadershipCouncilMembers : Prop
  upperLimitsForProvincialLegislatureMembers : Prop
  upperLimitsForExecutiveCouncilMembers : Prop
  upperLimitsForMunicipalCouncilMembers : Prop
  frameworkForJudges : Prop
  frameworkForPublicProtector : Prop
  frameworkForAuditorGeneral : Prop
  frameworkForConstitutionalCommissionMembers : Prop
  includesBroadcastingAuthorityMembers : Prop

def RemunerationFrameworkScope.valid
    (r : RemunerationFrameworkScope) : Prop :=
  r.frameworkForNationalAssemblyMembers ∧
  r.frameworkForPermanentNCOPDelegates ∧
  r.frameworkForCabinetMembers ∧
  r.frameworkForDeputyMinisters ∧
  r.frameworkForTraditionalLeaders ∧
  r.frameworkForTraditionalLeadershipCouncilMembers ∧
  r.upperLimitsForProvincialLegislatureMembers ∧
  r.upperLimitsForExecutiveCouncilMembers ∧
  r.upperLimitsForMunicipalCouncilMembers ∧
  r.frameworkForJudges ∧
  r.frameworkForPublicProtector ∧
  r.frameworkForAuditorGeneral ∧
  r.frameworkForConstitutionalCommissionMembers ∧
  r.includesBroadcastingAuthorityMembers

def section219_complete_remuneration_scope :
    RemunerationFrameworkScope where
  frameworkForNationalAssemblyMembers := True
  frameworkForPermanentNCOPDelegates := True
  frameworkForCabinetMembers := True
  frameworkForDeputyMinisters := True
  frameworkForTraditionalLeaders := True
  frameworkForTraditionalLeadershipCouncilMembers := True
  upperLimitsForProvincialLegislatureMembers := True
  upperLimitsForExecutiveCouncilMembers := True
  upperLimitsForMunicipalCouncilMembers := True
  frameworkForJudges := True
  frameworkForPublicProtector := True
  frameworkForAuditorGeneral := True
  frameworkForConstitutionalCommissionMembers := True
  includesBroadcastingAuthorityMembers := True

theorem section219_framework_scope_covers_each_constitutional_group :
    section219_complete_remuneration_scope.valid := by
  simp [RemunerationFrameworkScope.valid,
    section219_complete_remuneration_scope]

def section219_invalid_scope_omits_broadcasting_authority :
    RemunerationFrameworkScope where
  frameworkForNationalAssemblyMembers := True
  frameworkForPermanentNCOPDelegates := True
  frameworkForCabinetMembers := True
  frameworkForDeputyMinisters := True
  frameworkForTraditionalLeaders := True
  frameworkForTraditionalLeadershipCouncilMembers := True
  upperLimitsForProvincialLegislatureMembers := True
  upperLimitsForExecutiveCouncilMembers := True
  upperLimitsForMunicipalCouncilMembers := True
  frameworkForJudges := True
  frameworkForPublicProtector := True
  frameworkForAuditorGeneral := True
  frameworkForConstitutionalCommissionMembers := True
  includesBroadcastingAuthorityMembers := False

theorem section219_framework_must_include_broadcasting_authority :
    ¬ section219_invalid_scope_omits_broadcasting_authority.valid := by
  simp [RemunerationFrameworkScope.valid,
    section219_invalid_scope_omits_broadcasting_authority]

theorem section219_scope_requires_all_constitutional_groups
    (r : RemunerationFrameworkScope) (h : r.valid) :
    r.frameworkForNationalAssemblyMembers ∧
    r.frameworkForPermanentNCOPDelegates ∧
    r.frameworkForCabinetMembers ∧
    r.frameworkForDeputyMinisters ∧
    r.frameworkForTraditionalLeaders ∧
    r.frameworkForTraditionalLeadershipCouncilMembers ∧
    r.upperLimitsForProvincialLegislatureMembers ∧
    r.upperLimitsForExecutiveCouncilMembers ∧
    r.upperLimitsForMunicipalCouncilMembers ∧
    r.frameworkForJudges ∧
    r.frameworkForPublicProtector ∧
    r.frameworkForAuditorGeneral ∧
    r.frameworkForConstitutionalCommissionMembers ∧
    r.includesBroadcastingAuthorityMembers := h

def section219_scope_missing_broadcasting_authority :
    RemunerationFrameworkScope where
  frameworkForNationalAssemblyMembers := True
  frameworkForPermanentNCOPDelegates := True
  frameworkForCabinetMembers := True
  frameworkForDeputyMinisters := True
  frameworkForTraditionalLeaders := True
  frameworkForTraditionalLeadershipCouncilMembers := True
  upperLimitsForProvincialLegislatureMembers := True
  upperLimitsForExecutiveCouncilMembers := True
  upperLimitsForMunicipalCouncilMembers := True
  frameworkForJudges := True
  frameworkForPublicProtector := True
  frameworkForAuditorGeneral := True
  frameworkForConstitutionalCommissionMembers := True
  includesBroadcastingAuthorityMembers := False

theorem section219_broadcasting_authority_requires_framework :
    ¬ section219_scope_missing_broadcasting_authority.valid := by
  simp [RemunerationFrameworkScope.valid,
    section219_scope_missing_broadcasting_authority]

/-- Section 220(1)–(3): the Commission's recommendation remit covers
this Chapter and national legislation; recipients include Parliament,
provincial legislatures and any further authorities designated by national
legislation. The Commission is independent, impartial, functions under an
Act of Parliament and considers all relevant factors, including s 214(2). -/
structure FinancialAndFiscalCommissionFramework where
  establishedForRepublic : Prop
  recommendationFunctionsProvidedInChapterOrNationalLegislation : Prop
  makesRecommendationsToParliament : Prop
  makesRecommendationsToProvincialLegislatures : Prop
  otherAuthoritiesDeterminedByNationalLegislation : Prop
  makesRecommendationsToAllDesignatedOtherAuthorities : Prop
  independentAndSubjectOnlyToConstitutionAndLaw : Prop
  impartial : Prop
  functionsUnderActOfParliament : Prop
  considersAllRelevantFactorsIncludingSection214_2 : Prop

def FinancialAndFiscalCommissionFramework.valid
    (f : FinancialAndFiscalCommissionFramework) : Prop :=
  f.establishedForRepublic ∧
  f.recommendationFunctionsProvidedInChapterOrNationalLegislation ∧
  f.makesRecommendationsToParliament ∧
  f.makesRecommendationsToProvincialLegislatures ∧
  (f.otherAuthoritiesDeterminedByNationalLegislation →
    f.makesRecommendationsToAllDesignatedOtherAuthorities) ∧
  f.independentAndSubjectOnlyToConstitutionAndLaw ∧
  f.impartial ∧
  f.functionsUnderActOfParliament ∧
  f.considersAllRelevantFactorsIncludingSection214_2

def section220_valid_FFC_framework : FinancialAndFiscalCommissionFramework where
  establishedForRepublic := True
  recommendationFunctionsProvidedInChapterOrNationalLegislation := True
  makesRecommendationsToParliament := True
  makesRecommendationsToProvincialLegislatures := True
  otherAuthoritiesDeterminedByNationalLegislation := True
  makesRecommendationsToAllDesignatedOtherAuthorities := True
  independentAndSubjectOnlyToConstitutionAndLaw := True
  impartial := True
  functionsUnderActOfParliament := True
  considersAllRelevantFactorsIncludingSection214_2 := True

theorem section220_FFC_framework_complies_with_constitution :
    section220_valid_FFC_framework.valid := by
  simp [FinancialAndFiscalCommissionFramework.valid,
    section220_valid_FFC_framework]

def section220_invalid_FFC_not_independent :
    FinancialAndFiscalCommissionFramework where
  establishedForRepublic := True
  recommendationFunctionsProvidedInChapterOrNationalLegislation := True
  makesRecommendationsToParliament := True
  makesRecommendationsToProvincialLegislatures := True
  otherAuthoritiesDeterminedByNationalLegislation := False
  makesRecommendationsToAllDesignatedOtherAuthorities := False
  independentAndSubjectOnlyToConstitutionAndLaw := False
  impartial := True
  functionsUnderActOfParliament := True
  considersAllRelevantFactorsIncludingSection214_2 := True

theorem section220_FFC_must_be_independent :
    ¬ section220_invalid_FFC_not_independent.valid := by
  simp [FinancialAndFiscalCommissionFramework.valid,
    section220_invalid_FFC_not_independent]

def section220_invalid_FFC_omits_statutorily_designated_authorities :
    FinancialAndFiscalCommissionFramework where
  establishedForRepublic := True
  recommendationFunctionsProvidedInChapterOrNationalLegislation := True
  makesRecommendationsToParliament := True
  makesRecommendationsToProvincialLegislatures := True
  otherAuthoritiesDeterminedByNationalLegislation := True
  makesRecommendationsToAllDesignatedOtherAuthorities := False
  independentAndSubjectOnlyToConstitutionAndLaw := True
  impartial := True
  functionsUnderActOfParliament := True
  considersAllRelevantFactorsIncludingSection214_2 := True

theorem section220_FFC_must_address_designated_other_authorities :
    ¬ section220_invalid_FFC_omits_statutorily_designated_authorities.valid := by
  simp [FinancialAndFiscalCommissionFramework.valid,
    section220_invalid_FFC_omits_statutorily_designated_authorities]

def section220_invalid_FFC_omits_section214_factors :
    FinancialAndFiscalCommissionFramework where
  establishedForRepublic := True
  recommendationFunctionsProvidedInChapterOrNationalLegislation := True
  makesRecommendationsToParliament := True
  makesRecommendationsToProvincialLegislatures := True
  otherAuthoritiesDeterminedByNationalLegislation := False
  makesRecommendationsToAllDesignatedOtherAuthorities := False
  independentAndSubjectOnlyToConstitutionAndLaw := True
  impartial := True
  functionsUnderActOfParliament := True
  considersAllRelevantFactorsIncludingSection214_2 := False

theorem section220_FFC_must_consider_all_relevant_factors :
    ¬ section220_invalid_FFC_omits_section214_factors.valid := by
  simp [FinancialAndFiscalCommissionFramework.valid,
    section220_invalid_FFC_omits_section214_factors]

/-- Section 221: FFC membership is nine, appointed by the President through
consultative list routes; members require expertise and statutory tenure. -/
structure FinancialAndFiscalCommissionComposition where
  chairpersonAndDeputyChairperson : Nat
  premierConsultationAppointments : Nat
  organisedLocalGovernmentConsultationAppointments : Nat
  otherAppointments : Nat
  allAppointedByPresident : Prop
  listsCompiledUnderNationalLaw : Prop
  nationalLawProvidesForPremiersParticipationInListCompilation : Prop
  nationalLawProvidesForOrganisedLocalGovernmentParticipationInListCompilation : Prop
  premiersConsultedOnTheirThreeNominees : Prop
  organisedLocalGovernmentConsultedOnItsTwoNominees : Prop
  appropriateExpertise : Prop
  termsEstablishedByNationalLegislation : Prop
  presidentMayRemoveForMisconductIncapacityOrIncompetence : Prop
  memberActuallyRemoved : Prop
  removalGroundIsMisconductIncapacityOrIncompetence : Prop

def FinancialAndFiscalCommissionComposition.valid
    (f : FinancialAndFiscalCommissionComposition) : Prop :=
  f.chairpersonAndDeputyChairperson = 2 ∧
  f.premierConsultationAppointments = 3 ∧
  f.organisedLocalGovernmentConsultationAppointments = 2 ∧
  f.otherAppointments = 2 ∧
  f.chairpersonAndDeputyChairperson +
    f.premierConsultationAppointments +
    f.organisedLocalGovernmentConsultationAppointments +
    f.otherAppointments = 9 ∧
  f.allAppointedByPresident ∧ f.listsCompiledUnderNationalLaw ∧
  f.nationalLawProvidesForPremiersParticipationInListCompilation ∧
  f.nationalLawProvidesForOrganisedLocalGovernmentParticipationInListCompilation ∧
  f.premiersConsultedOnTheirThreeNominees ∧
  f.organisedLocalGovernmentConsultedOnItsTwoNominees ∧
  f.appropriateExpertise ∧ f.termsEstablishedByNationalLegislation ∧
  f.presidentMayRemoveForMisconductIncapacityOrIncompetence ∧
  (f.memberActuallyRemoved →
    f.removalGroundIsMisconductIncapacityOrIncompetence)

theorem section221_oneA_requires_both_list_compilation_participation_routes
    (f : FinancialAndFiscalCommissionComposition)
    (h : f.valid) :
    f.nationalLawProvidesForPremiersParticipationInListCompilation ∧
    f.nationalLawProvidesForOrganisedLocalGovernmentParticipationInListCompilation := by
  rcases h with ⟨_, _, _, _, _, _, _, hPremiers, hOrganisedLocalGovernment, _⟩
  exact ⟨hPremiers, hOrganisedLocalGovernment⟩

theorem section221_actual_removal_requires_constitutional_ground
    (f : FinancialAndFiscalCommissionComposition) (h : f.valid)
    (hRemoved : f.memberActuallyRemoved) :
    f.presidentMayRemoveForMisconductIncapacityOrIncompetence ∧
    f.removalGroundIsMisconductIncapacityOrIncompetence := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hPower, hGround⟩
  exact ⟨hPower, hGround hRemoved⟩

def section221_valid_commission_composition :
    FinancialAndFiscalCommissionComposition where
  chairpersonAndDeputyChairperson := 2
  premierConsultationAppointments := 3
  organisedLocalGovernmentConsultationAppointments := 2
  otherAppointments := 2
  allAppointedByPresident := True
  listsCompiledUnderNationalLaw := True
  nationalLawProvidesForPremiersParticipationInListCompilation := True
  nationalLawProvidesForOrganisedLocalGovernmentParticipationInListCompilation := True
  premiersConsultedOnTheirThreeNominees := True
  organisedLocalGovernmentConsultedOnItsTwoNominees := True
  appropriateExpertise := True
  termsEstablishedByNationalLegislation := True
  presidentMayRemoveForMisconductIncapacityOrIncompetence := True
  memberActuallyRemoved := False
  removalGroundIsMisconductIncapacityOrIncompetence := False

theorem section221_valid_composition_has_nine_members :
    section221_valid_commission_composition.valid ∧
    section221_valid_commission_composition.chairpersonAndDeputyChairperson +
      section221_valid_commission_composition.premierConsultationAppointments +
      section221_valid_commission_composition.organisedLocalGovernmentConsultationAppointments +
      section221_valid_commission_composition.otherAppointments = 9 := by
  simp [FinancialAndFiscalCommissionComposition.valid,
    section221_valid_commission_composition]

def section221_invalid_commission_composition_overcounts_premier_nominees :
    FinancialAndFiscalCommissionComposition where
  chairpersonAndDeputyChairperson := 2
  premierConsultationAppointments := 4
  organisedLocalGovernmentConsultationAppointments := 2
  otherAppointments := 2
  allAppointedByPresident := True
  listsCompiledUnderNationalLaw := True
  nationalLawProvidesForPremiersParticipationInListCompilation := True
  nationalLawProvidesForOrganisedLocalGovernmentParticipationInListCompilation := True
  premiersConsultedOnTheirThreeNominees := True
  organisedLocalGovernmentConsultedOnItsTwoNominees := True
  appropriateExpertise := True
  termsEstablishedByNationalLegislation := True
  presidentMayRemoveForMisconductIncapacityOrIncompetence := True
  memberActuallyRemoved := False
  removalGroundIsMisconductIncapacityOrIncompetence := False

theorem section221_commission_composition_must_match_nine_member_allocation :
    ¬ section221_invalid_commission_composition_overcounts_premier_nominees.valid := by
  simp [FinancialAndFiscalCommissionComposition.valid,
    section221_invalid_commission_composition_overcounts_premier_nominees]

def section221_invalid_removal_without_constitutional_ground :
    FinancialAndFiscalCommissionComposition where
  chairpersonAndDeputyChairperson := 2
  premierConsultationAppointments := 3
  organisedLocalGovernmentConsultationAppointments := 2
  otherAppointments := 2
  allAppointedByPresident := True
  listsCompiledUnderNationalLaw := True
  nationalLawProvidesForPremiersParticipationInListCompilation := True
  nationalLawProvidesForOrganisedLocalGovernmentParticipationInListCompilation := True
  premiersConsultedOnTheirThreeNominees := True
  organisedLocalGovernmentConsultedOnItsTwoNominees := True
  appropriateExpertise := True
  termsEstablishedByNationalLegislation := True
  presidentMayRemoveForMisconductIncapacityOrIncompetence := True
  memberActuallyRemoved := True
  removalGroundIsMisconductIncapacityOrIncompetence := False

theorem section221_actual_removal_requires_one_of_three_grounds :
    ¬ section221_invalid_removal_without_constitutional_ground.valid := by
  simp [FinancialAndFiscalCommissionComposition.valid,
    section221_invalid_removal_without_constitutional_ground]

/-- Section 222: regular FFC reports to Parliament and provincial
legislatures. -/
structure FinancialAndFiscalCommissionReporting where
  reportsRegularlyToParliament : Prop
  reportsRegularlyToProvincialLegislatures : Prop

def FinancialAndFiscalCommissionReporting.valid
    (r : FinancialAndFiscalCommissionReporting) : Prop :=
  r.reportsRegularlyToParliament ∧
  r.reportsRegularlyToProvincialLegislatures

def section222_valid_reporting :
    FinancialAndFiscalCommissionReporting where
  reportsRegularlyToParliament := True
  reportsRegularlyToProvincialLegislatures := True

theorem section222_both_reporting_duties_are_required :
    section222_valid_reporting.valid →
      section222_valid_reporting.reportsRegularlyToParliament ∧
      section222_valid_reporting.reportsRegularlyToProvincialLegislatures := by
  intro h
  exact h

def section222_invalid_omission_of_parliamentary_reporting :
    FinancialAndFiscalCommissionReporting where
  reportsRegularlyToParliament := False
  reportsRegularlyToProvincialLegislatures := True

theorem section222_parliamentary_reporting_cannot_be_omitted :
    ¬ section222_invalid_omission_of_parliamentary_reporting.valid := by
  simp [FinancialAndFiscalCommissionReporting.valid,
    section222_invalid_omission_of_parliamentary_reporting]

def section222_invalid_omission_of_provincial_reporting :
    FinancialAndFiscalCommissionReporting where
  reportsRegularlyToParliament := True
  reportsRegularlyToProvincialLegislatures := False

theorem section222_provincial_reporting_cannot_be_omitted :
    ¬ section222_invalid_omission_of_provincial_reporting.valid := by
  simp [FinancialAndFiscalCommissionReporting.valid,
    section222_invalid_omission_of_provincial_reporting]

/-- Section 227: separate provincial and local-government entitlements,
optional other allocations, own-revenue non-deduction, no undercollection
compensation duty, provincial transfer safeguards and the conditional
self-funding duty for additional provincial-constitution resources. -/
structure ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement : Prop
  localGovernmentHasEquitableShareEntitlement : Prop
  provincialShareEnablesBasicServicesAndAllocatedFunctions : Prop
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions : Prop
  eachProvinceMayReceiveConditionalOtherAllocations : Prop
  eachProvinceMayReceiveUnconditionalOtherAllocations : Prop
  localGovernmentMayReceiveConditionalOtherAllocations : Prop
  localGovernmentMayReceiveUnconditionalOtherAllocations : Prop
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations : Prop
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations : Prop
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase : Prop
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase : Prop
  provincialEquitableShareTransferredPromptly : Prop
  provincialEquitableShareTransferredWithoutDeduction : Prop
  transferStoppedInTermsOfSection216 : Prop
  additionalResourcesRequiredUnderProvincialConstitution : Prop
  provinceProvidesForItselfThoseAdditionalResources : Prop

def ProvincialAndLocalGovernmentFunding.valid
    (f : ProvincialAndLocalGovernmentFunding) : Prop :=
  f.eachProvinceHasEquitableShareEntitlement ∧
  f.localGovernmentHasEquitableShareEntitlement ∧
  f.provincialShareEnablesBasicServicesAndAllocatedFunctions ∧
  f.localGovernmentShareEnablesBasicServicesAndAllocatedFunctions ∧
  f.eachProvinceMayReceiveConditionalOtherAllocations ∧
  f.eachProvinceMayReceiveUnconditionalOtherAllocations ∧
  f.localGovernmentMayReceiveConditionalOtherAllocations ∧
  f.localGovernmentMayReceiveUnconditionalOtherAllocations ∧
  f.provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations ∧
  f.municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations ∧
  f.noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase ∧
  f.noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase ∧
  (¬ f.transferStoppedInTermsOfSection216 →
    f.provincialEquitableShareTransferredPromptly ∧
    f.provincialEquitableShareTransferredWithoutDeduction) ∧
  (f.additionalResourcesRequiredUnderProvincialConstitution →
    f.provinceProvidesForItselfThoseAdditionalResources)

def section227_valid_funding_framework :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := True
  localGovernmentHasEquitableShareEntitlement := True
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := True
  provincialEquitableShareTransferredWithoutDeduction := True
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := True
  provinceProvidesForItselfThoseAdditionalResources := True

theorem section227_all_funding_rules_are_preserved :
    section227_valid_funding_framework.valid →
      section227_valid_funding_framework.eachProvinceHasEquitableShareEntitlement ∧
      section227_valid_funding_framework.localGovernmentHasEquitableShareEntitlement ∧
      section227_valid_funding_framework.provincialShareEnablesBasicServicesAndAllocatedFunctions ∧
      section227_valid_funding_framework.localGovernmentShareEnablesBasicServicesAndAllocatedFunctions ∧
      section227_valid_funding_framework.eachProvinceMayReceiveConditionalOtherAllocations ∧
      section227_valid_funding_framework.eachProvinceMayReceiveUnconditionalOtherAllocations ∧
      section227_valid_funding_framework.localGovernmentMayReceiveConditionalOtherAllocations ∧
      section227_valid_funding_framework.localGovernmentMayReceiveUnconditionalOtherAllocations ∧
      section227_valid_funding_framework.provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations ∧
      section227_valid_funding_framework.municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations ∧
      section227_valid_funding_framework.noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase ∧
      section227_valid_funding_framework.noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase ∧
      (¬ section227_valid_funding_framework.transferStoppedInTermsOfSection216 →
        section227_valid_funding_framework.provincialEquitableShareTransferredPromptly ∧
        section227_valid_funding_framework.provincialEquitableShareTransferredWithoutDeduction) ∧
      (section227_valid_funding_framework.additionalResourcesRequiredUnderProvincialConstitution →
        section227_valid_funding_framework.provinceProvidesForItselfThoseAdditionalResources) := by
  intro h
  exact h

def section227_invalid_omitted_provincial_entitlement :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := False
  localGovernmentHasEquitableShareEntitlement := True
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := True
  provincialEquitableShareTransferredWithoutDeduction := True
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := False
  provinceProvidesForItselfThoseAdditionalResources := False

theorem section227_each_province_is_entitled_to_equitable_share :
    ¬ section227_invalid_omitted_provincial_entitlement.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_omitted_provincial_entitlement]

def section227_invalid_omitted_local_government_entitlement :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := True
  localGovernmentHasEquitableShareEntitlement := False
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := True
  provincialEquitableShareTransferredWithoutDeduction := True
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := False
  provinceProvidesForItselfThoseAdditionalResources := False

theorem section227_local_government_is_entitled_to_equitable_share :
    ¬ section227_invalid_omitted_local_government_entitlement.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_omitted_local_government_entitlement]

def section227_invalid_provincial_own_revenue_deduction :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := True
  localGovernmentHasEquitableShareEntitlement := True
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := False
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := True
  provincialEquitableShareTransferredWithoutDeduction := True
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := False
  provinceProvidesForItselfThoseAdditionalResources := False

theorem section227_provincial_own_revenue_cannot_be_deducted :
    ¬ section227_invalid_provincial_own_revenue_deduction.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_provincial_own_revenue_deduction]

def section227_invalid_municipal_own_revenue_deduction :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := True
  localGovernmentHasEquitableShareEntitlement := True
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := False
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := True
  provincialEquitableShareTransferredWithoutDeduction := True
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := False
  provinceProvidesForItselfThoseAdditionalResources := False

theorem section227_municipal_own_revenue_cannot_be_deducted :
    ¬ section227_invalid_municipal_own_revenue_deduction.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_municipal_own_revenue_deduction]

def section227_invalid_late_provincial_transfer :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := True
  localGovernmentHasEquitableShareEntitlement := True
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := False
  provincialEquitableShareTransferredWithoutDeduction := True
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := False
  provinceProvidesForItselfThoseAdditionalResources := False

theorem section227_provincial_transfer_must_be_prompt :
    ¬ section227_invalid_late_provincial_transfer.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_late_provincial_transfer]

def section227_invalid_unjustified_transfer_deduction :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := True
  localGovernmentHasEquitableShareEntitlement := True
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := True
  provincialEquitableShareTransferredWithoutDeduction := False
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := False
  provinceProvidesForItselfThoseAdditionalResources := False

theorem section227_provincial_transfer_has_no_unjustified_deduction :
    ¬ section227_invalid_unjustified_transfer_deduction.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_unjustified_transfer_deduction]

def section227_valid_transfer_stopped_under_section216 :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    transferStoppedInTermsOfSection216 := True
    provincialEquitableShareTransferredPromptly := False
    provincialEquitableShareTransferredWithoutDeduction := False }

theorem section227_section216_stop_preserves_transfer_exception :
    section227_valid_transfer_stopped_under_section216.valid ∧
    section227_valid_transfer_stopped_under_section216.transferStoppedInTermsOfSection216 := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_valid_transfer_stopped_under_section216,
    section227_valid_funding_framework]

def section227_invalid_failure_to_self_fund_additional_resources :
    ProvincialAndLocalGovernmentFunding where
  eachProvinceHasEquitableShareEntitlement := True
  localGovernmentHasEquitableShareEntitlement := True
  provincialShareEnablesBasicServicesAndAllocatedFunctions := True
  localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := True
  eachProvinceMayReceiveConditionalOtherAllocations := True
  eachProvinceMayReceiveUnconditionalOtherAllocations := True
  localGovernmentMayReceiveConditionalOtherAllocations := True
  localGovernmentMayReceiveUnconditionalOtherAllocations := True
  provincialOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  municipalOwnRevenueNotDeductedFromNationalShareOrOtherAllocations := True
  noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := True
  noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := True
  provincialEquitableShareTransferredPromptly := True
  provincialEquitableShareTransferredWithoutDeduction := True
  transferStoppedInTermsOfSection216 := False
  additionalResourcesRequiredUnderProvincialConstitution := True
  provinceProvidesForItselfThoseAdditionalResources := False

theorem section227_province_must_self_fund_additional_constitutional_resources :
    ¬ section227_invalid_failure_to_self_fund_additional_resources.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_failure_to_self_fund_additional_resources]

def section227_no_additional_provincial_resources_required :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    additionalResourcesRequiredUnderProvincialConstitution := False
    provinceProvidesForItselfThoseAdditionalResources := False }

theorem section227_self_funding_duty_has_a_constitutional_trigger :
    section227_no_additional_provincial_resources_required.valid ∧
    ¬ section227_no_additional_provincial_resources_required.additionalResourcesRequiredUnderProvincialConstitution := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_no_additional_provincial_resources_required,
    section227_valid_funding_framework]

def section227_invalid_missing_provincial_conditional_allocations :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    eachProvinceMayReceiveConditionalOtherAllocations := False }

theorem section227_provinces_may_receive_conditional_allocations :
    ¬ section227_invalid_missing_provincial_conditional_allocations.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_missing_provincial_conditional_allocations,
    section227_valid_funding_framework]

def section227_invalid_missing_provincial_unconditional_allocations :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    eachProvinceMayReceiveUnconditionalOtherAllocations := False }

theorem section227_provinces_may_receive_unconditional_allocations :
    ¬ section227_invalid_missing_provincial_unconditional_allocations.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_missing_provincial_unconditional_allocations,
    section227_valid_funding_framework]

def section227_invalid_missing_local_conditional_allocations :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    localGovernmentMayReceiveConditionalOtherAllocations := False }

theorem section227_local_government_may_receive_conditional_allocations :
    ¬ section227_invalid_missing_local_conditional_allocations.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_missing_local_conditional_allocations,
    section227_valid_funding_framework]

def section227_invalid_missing_local_unconditional_allocations :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    localGovernmentMayReceiveUnconditionalOtherAllocations := False }

theorem section227_local_government_may_receive_unconditional_allocations :
    ¬ section227_invalid_missing_local_unconditional_allocations.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_missing_local_unconditional_allocations,
    section227_valid_funding_framework]

def section227_invalid_provincial_share_purpose :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    provincialShareEnablesBasicServicesAndAllocatedFunctions := False }

theorem section227_provincial_share_serves_basic_services_and_allocated_functions :
    ¬ section227_invalid_provincial_share_purpose.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_provincial_share_purpose,
    section227_valid_funding_framework]

def section227_invalid_local_government_share_purpose :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    localGovernmentShareEnablesBasicServicesAndAllocatedFunctions := False }

theorem section227_local_government_share_serves_basic_services_and_allocated_functions :
    ¬ section227_invalid_local_government_share_purpose.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_local_government_share_purpose,
    section227_valid_funding_framework]

def section227_invalid_compensation_duty_for_undercollecting_province :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    noNationalDutyToCompensateUndercollectingProvinceAgainstFiscalCapacityAndTaxBase := False }

theorem section227_no_provincial_undercollection_compensation_duty :
    ¬ section227_invalid_compensation_duty_for_undercollecting_province.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_compensation_duty_for_undercollecting_province,
    section227_valid_funding_framework]

def section227_invalid_compensation_duty_for_undercollecting_municipality :
    ProvincialAndLocalGovernmentFunding :=
  { section227_valid_funding_framework with
    noNationalDutyToCompensateUndercollectingMunicipalityAgainstFiscalCapacityAndTaxBase := False }

theorem section227_no_municipal_undercollection_compensation_duty :
    ¬ section227_invalid_compensation_duty_for_undercollecting_municipality.valid := by
  simp [ProvincialAndLocalGovernmentFunding.valid,
    section227_invalid_compensation_duty_for_undercollecting_municipality,
    section227_valid_funding_framework]

/-- Section 228(1)(a): categories excluded from provincial own taxation. -/
inductive ProvincialOwnTaxCategory where
  | incomeTax
  | valueAddedTax
  | generalSalesTax
  | ratesOnProperty
  | customsDuty
  | other
  deriving DecidableEq, Repr

/-- Section 228(1)(b): categories excluded from a provincial flat-rate
surcharge on a tax, levy or duty imposed by national legislation. -/
inductive ProvincialSurchargeBase where
  | corporateIncomeTax
  | valueAddedTax
  | ratesOnProperty
  | customsDuty
  | other
  deriving DecidableEq, Repr

/-- Section 228: an optional exercise of either tax power is distinct from
the mandatory statutory framework. Own-tax and surcharge exclusions differ:
own taxes exclude income tax, VAT, general sales tax, property rates and
customs duties; surcharges exclude corporate income tax, VAT, property rates
and customs duties. The prejudice restriction applies when either power is
exercised. Any FFC recommendations must be considered before the regulating
Act is enacted. -/
structure ProvincialTaxAndSurchargePower where
  ownTaxActuallyImposed : Option ProvincialOwnTaxCategory
  flatRateSurchargeActuallyImposed : Option ProvincialSurchargeBase
  surchargeBaseImposedByNationalLegislation : Prop
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicy : Prop
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceEconomicActivitiesAcrossProvincialBoundaries : Prop
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalMobilityOfGoodsServicesCapitalOrLabour : Prop
  nationalActEnacted : Prop
  nationalActRegulatesProvincialTaxPowers : Prop
  FFCRecommendationsMade : Prop
  FFCRecommendationsConsideredBeforeNationalAct : Prop

def ProvincialTaxAndSurchargePower.valid
    (p : ProvincialTaxAndSurchargePower) : Prop :=
  (p.ownTaxActuallyImposed = none ∨
    p.ownTaxActuallyImposed = some ProvincialOwnTaxCategory.other) ∧
  (p.flatRateSurchargeActuallyImposed = none ∨
    p.flatRateSurchargeActuallyImposed = some ProvincialSurchargeBase.other) ∧
  (p.flatRateSurchargeActuallyImposed.isSome →
    p.surchargeBaseImposedByNationalLegislation) ∧
  ((p.ownTaxActuallyImposed.isSome ∨
    p.flatRateSurchargeActuallyImposed.isSome) →
    p.exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicy ∧
    p.exerciseDoesNotMateriallyAndUnreasonablyPrejudiceEconomicActivitiesAcrossProvincialBoundaries ∧
    p.exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalMobilityOfGoodsServicesCapitalOrLabour) ∧
  p.nationalActEnacted ∧
  p.nationalActRegulatesProvincialTaxPowers ∧
  (p.FFCRecommendationsMade →
    p.FFCRecommendationsConsideredBeforeNationalAct)

def section228_valid_power : ProvincialTaxAndSurchargePower where
  ownTaxActuallyImposed := some ProvincialOwnTaxCategory.other
  flatRateSurchargeActuallyImposed := some ProvincialSurchargeBase.other
  surchargeBaseImposedByNationalLegislation := True
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicy := True
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceEconomicActivitiesAcrossProvincialBoundaries := True
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalMobilityOfGoodsServicesCapitalOrLabour := True
  nationalActEnacted := True
  nationalActRegulatesProvincialTaxPowers := True
  FFCRecommendationsMade := True
  FFCRecommendationsConsideredBeforeNationalAct := True

theorem section228_permitted_tax_and_surcharge_categories_are_valid :
    section228_valid_power.valid := by
  simp [ProvincialTaxAndSurchargePower.valid, section228_valid_power]

def section228_no_tax_power_exercised : ProvincialTaxAndSurchargePower where
  ownTaxActuallyImposed := none
  flatRateSurchargeActuallyImposed := none
  surchargeBaseImposedByNationalLegislation := False
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicy := False
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceEconomicActivitiesAcrossProvincialBoundaries := False
  exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalMobilityOfGoodsServicesCapitalOrLabour := False
  nationalActEnacted := True
  nationalActRegulatesProvincialTaxPowers := True
  FFCRecommendationsMade := False
  FFCRecommendationsConsideredBeforeNationalAct := False

theorem section228_non_prejudice_conditions_are_triggered_by_exercise :
    section228_no_tax_power_exercised.valid ∧
    ¬ section228_no_tax_power_exercised.exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicy ∧
    ¬ section228_no_tax_power_exercised.exerciseDoesNotMateriallyAndUnreasonablyPrejudiceEconomicActivitiesAcrossProvincialBoundaries ∧
    ¬ section228_no_tax_power_exercised.exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalMobilityOfGoodsServicesCapitalOrLabour := by
  simp [ProvincialTaxAndSurchargePower.valid, section228_no_tax_power_exercised]

def section228_invalid_prohibited_own_tax : ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    ownTaxActuallyImposed := some ProvincialOwnTaxCategory.incomeTax }

theorem section228_prohibited_own_tax_is_rejected :
    ¬ section228_invalid_prohibited_own_tax.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_prohibited_own_tax, section228_valid_power]

def section228_invalid_prohibited_surcharge : ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    flatRateSurchargeActuallyImposed := some ProvincialSurchargeBase.corporateIncomeTax }

theorem section228_prohibited_surcharge_base_is_rejected :
    ¬ section228_invalid_prohibited_surcharge.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_prohibited_surcharge, section228_valid_power]

def section228_invalid_surcharge_base_not_nationally_imposed :
    ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    surchargeBaseImposedByNationalLegislation := False }

theorem section228_surcharge_base_must_be_nationally_imposed :
    ¬ section228_invalid_surcharge_base_not_nationally_imposed.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_surcharge_base_not_nationally_imposed,
    section228_valid_power]

def section228_invalid_prejudicial_exercise : ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicy := False }

theorem section228_actual_exercise_must_observe_non_prejudice_limit :
    ¬ section228_invalid_prejudicial_exercise.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_prejudicial_exercise, section228_valid_power]

def section228_invalid_cross_boundary_activity_prejudice : ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    exerciseDoesNotMateriallyAndUnreasonablyPrejudiceEconomicActivitiesAcrossProvincialBoundaries := False }

theorem section228_actual_exercise_must_preserve_cross_boundary_economic_activity :
    ¬ section228_invalid_cross_boundary_activity_prejudice.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_cross_boundary_activity_prejudice, section228_valid_power]

def section228_invalid_national_mobility_prejudice : ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    exerciseDoesNotMateriallyAndUnreasonablyPrejudiceNationalMobilityOfGoodsServicesCapitalOrLabour := False }

theorem section228_actual_exercise_must_preserve_national_mobility :
    ¬ section228_invalid_national_mobility_prejudice.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_national_mobility_prejudice, section228_valid_power]

theorem section228_prohibited_own_tax_categories_are_rejected
    (category : ProvincialOwnTaxCategory) (h : category ≠ .other) :
    ¬ ({ section228_valid_power with
      ownTaxActuallyImposed := some category } : ProvincialTaxAndSurchargePower).valid := by
  simp [ProvincialTaxAndSurchargePower.valid, section228_valid_power, h]

theorem section228_prohibited_surcharge_bases_are_rejected
    (category : ProvincialSurchargeBase) (h : category ≠ .other) :
    ¬ ({ section228_valid_power with
      flatRateSurchargeActuallyImposed := some category } : ProvincialTaxAndSurchargePower).valid := by
  simp [ProvincialTaxAndSurchargePower.valid, section228_valid_power, h]

def section228_invalid_omitted_FFC_consideration : ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    FFCRecommendationsConsideredBeforeNationalAct := False }

theorem section228_FFC_recommendations_must_precede_regulating_Act :
    ¬ section228_invalid_omitted_FFC_consideration.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_omitted_FFC_consideration, section228_valid_power]

def section228_invalid_missing_national_Act : ProvincialTaxAndSurchargePower :=
  { section228_valid_power with
    nationalActEnacted := False
    nationalActRegulatesProvincialTaxPowers := False }

theorem section228_tax_powers_require_national_Act_regulation :
    ¬ section228_invalid_missing_national_Act.valid := by
  simp [ProvincialTaxAndSurchargePower.valid,
    section228_invalid_missing_national_Act, section228_valid_power]

/-- Section 229(3)–(5): overlapping municipal fiscal powers require an
equitable statutory division based on five constitutional criteria; revenue
sharing is permitted and the framework follows consultation. -/
structure MunicipalFiscalPowerDivision where
  twoMunicipalitiesHaveSameFiscalPowerInSameArea : Prop
  nationalLegislationEnacted : Prop
  divisionProvidedByNationalLegislation : Prop
  soundTaxationPrinciplesConsidered : Prop
  powersAndFunctionsOfEachMunicipalityConsidered : Prop
  fiscalCapacityOfEachMunicipalityConsidered : Prop
  effectivenessAndEfficiencyOfRevenueRaisingConsidered : Prop
  equityConsidered : Prop
  municipalitiesMayShareRevenue : Prop
  municipalitiesActuallyShareRevenue : Prop
  organisedLocalGovernmentConsulted : Prop
  FFCConsulted : Prop
  FFCRecommendationsMade : Prop
  FFCRecommendationsConsidered : Prop
  nationalLegislationDoesNotPrecludeMunicipalRevenueSharing : Prop

def MunicipalFiscalPowerDivision.valid
    (d : MunicipalFiscalPowerDivision) : Prop :=
  (d.twoMunicipalitiesHaveSameFiscalPowerInSameArea →
    d.divisionProvidedByNationalLegislation ∧
    d.soundTaxationPrinciplesConsidered ∧
    d.powersAndFunctionsOfEachMunicipalityConsidered ∧
    d.fiscalCapacityOfEachMunicipalityConsidered ∧
    d.effectivenessAndEfficiencyOfRevenueRaisingConsidered ∧
    d.equityConsidered) ∧
  (d.nationalLegislationEnacted →
    d.organisedLocalGovernmentConsulted ∧
    d.FFCConsulted ∧
    (d.FFCRecommendationsMade → d.FFCRecommendationsConsidered)) ∧
  d.nationalLegislationDoesNotPrecludeMunicipalRevenueSharing ∧
  d.municipalitiesMayShareRevenue

/-- Sections 230 and 230A: provincial and municipal current-expenditure
borrowing is confined to fiscal-year bridging; municipalities may bind
future Councils to secure loans/investments. -/
structure ProvincialLoanFramework where
  loanForCapitalOrCurrentExpenditure : Prop
  currentExpenditureLoan : Prop
  currentLoanOnlyForFiscalYearBridging : Prop
  nationalLegislationRegulatesLoans : Prop
  FFCRecommendationsConsideredBeforeEnablingLegislation : Prop

def ProvincialLoanFramework.valid
    (l : ProvincialLoanFramework) : Prop :=
  l.loanForCapitalOrCurrentExpenditure ∧
  (l.currentExpenditureLoan →
    l.currentLoanOnlyForFiscalYearBridging) ∧
  l.nationalLegislationRegulatesLoans ∧
  l.FFCRecommendationsConsideredBeforeEnablingLegislation

structure MunicipalLoanFramework where
  loanForCapitalOrCurrentExpenditure : Prop
  currentExpenditureLoan : Prop
  currentLoanOnlyForFiscalYearBridging : Prop
  mayBindFutureCouncilToSecureLoansOrInvestments : Prop
  nationalLegislationRegulatesLoans : Prop
  FFCRecommendationsConsideredBeforeEnablingLegislation : Prop

def MunicipalLoanFramework.valid
    (l : MunicipalLoanFramework) : Prop :=
  l.loanForCapitalOrCurrentExpenditure ∧
  (l.currentExpenditureLoan →
    l.currentLoanOnlyForFiscalYearBridging) ∧
  l.mayBindFutureCouncilToSecureLoansOrInvestments ∧
  l.nationalLegislationRegulatesLoans ∧
  l.FFCRecommendationsConsideredBeforeEnablingLegislation


/-! ## Clause-level proof anchors: Sections 213, 226 and 229 -/

/-- Section 213(2): National Revenue Fund withdrawals use either the
appropriation route or an authorised direct-charge route, not both
cumulatively for each withdrawal. -/
theorem section213_national_revenue_withdrawal_alternatives
    (f : NationalRevenueFundControl) (h : f.valid) :
    f.actualWithdrawalOccurs →
      (f.withdrawalsByParliamentaryAppropriation ∨
        f.withdrawalsByConstitutionalOrStatutoryDirectCharge) := h.2.2.1

def section213_fund_with_no_withdrawal :
    NationalRevenueFundControl where
  allNationalGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByParliamentaryAppropriation := False
  withdrawalsByConstitutionalOrStatutoryDirectCharge := False
  provincialEquitableShareIsDirectCharge := True

theorem section213_withdrawal_routes_are_not_mandatory_exercises :
    section213_fund_with_no_withdrawal.valid ∧
    ¬ section213_fund_with_no_withdrawal.actualWithdrawalOccurs := by
  simp [NationalRevenueFundControl.valid,
    section213_fund_with_no_withdrawal]

def section213_invalid_unauthorised_withdrawal :
    NationalRevenueFundControl where
  allNationalGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := True
  withdrawalsByParliamentaryAppropriation := False
  withdrawalsByConstitutionalOrStatutoryDirectCharge := False
  provincialEquitableShareIsDirectCharge := True

theorem section213_actual_withdrawal_requires_a_constitutional_route :
    ¬ section213_invalid_unauthorised_withdrawal.valid := by
  simp [NationalRevenueFundControl.valid,
    section213_invalid_unauthorised_withdrawal]

def section213_valid_appropriation_withdrawal :
    NationalRevenueFundControl where
  allNationalGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := True
  withdrawalsByParliamentaryAppropriation := True
  withdrawalsByConstitutionalOrStatutoryDirectCharge := False
  provincialEquitableShareIsDirectCharge := True

theorem section213_appropriation_is_a_valid_withdrawal_route :
    section213_valid_appropriation_withdrawal.valid := by
  simp [NationalRevenueFundControl.valid,
    section213_valid_appropriation_withdrawal]

def section213_valid_direct_charge_withdrawal :
    NationalRevenueFundControl where
  allNationalGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := True
  withdrawalsByParliamentaryAppropriation := False
  withdrawalsByConstitutionalOrStatutoryDirectCharge := True
  provincialEquitableShareIsDirectCharge := True

theorem section213_direct_charge_is_an_alternative_withdrawal_route :
    section213_valid_direct_charge_withdrawal.valid := by
  simp [NationalRevenueFundControl.valid,
    section213_valid_direct_charge_withdrawal]

def section213_invalid_unreasonable_statutory_exclusion :
    NationalRevenueFundControl where
  allNationalGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := True
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByParliamentaryAppropriation := False
  withdrawalsByConstitutionalOrStatutoryDirectCharge := False
  provincialEquitableShareIsDirectCharge := True

theorem section213_exclusion_must_be_reasonable :
    ¬ section213_invalid_unreasonable_statutory_exclusion.valid := by
  simp [NationalRevenueFundControl.valid,
    section213_invalid_unreasonable_statutory_exclusion]

/-- Section 226(2): Provincial Revenue Fund withdrawals likewise use
appropriation or a constitutionally/statutorily authorised direct charge. -/
theorem section226_provincial_revenue_withdrawal_alternatives
    (f : ProvincialRevenueFundControl) (h : f.valid) :
    f.actualWithdrawalOccurs →
      (f.withdrawalsByProvincialAppropriation ∨
        f.withdrawalsByConstitutionalOrProvincialActDirectCharge) := h.2.2.1

def section226_invalid_unauthorised_withdrawal :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := True
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_actual_withdrawal_requires_a_constitutional_route :
    ¬ section226_invalid_unauthorised_withdrawal.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_invalid_unauthorised_withdrawal]

def section226_valid_fund_receipt_and_no_withdrawal :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_receipt_and_optional_framework_boundary :
    section226_valid_fund_receipt_and_no_withdrawal.valid ∧
    ¬ section226_valid_fund_receipt_and_no_withdrawal.frameworkActuallyEnacted ∧
    ¬ section226_valid_fund_receipt_and_no_withdrawal.actualWithdrawalOccurs := by
  simp [ProvincialRevenueFundControl.valid,
    section226_valid_fund_receipt_and_no_withdrawal]

def section226_valid_appropriation_withdrawal :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := True
  withdrawalsByProvincialAppropriation := True
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_appropriation_is_a_valid_withdrawal_route :
    section226_valid_appropriation_withdrawal.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_valid_appropriation_withdrawal]

def section226_valid_direct_charge_withdrawal :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := True
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := True
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_direct_charge_is_a_valid_withdrawal_route :
    section226_valid_direct_charge_withdrawal.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_valid_direct_charge_withdrawal]

def section226_invalid_receipt_omitted :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := False
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_provincial_receipts_must_enter_fund :
    ¬ section226_invalid_receipt_omitted.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_invalid_receipt_omitted]

def section226_invalid_unreasonable_statutory_exclusion :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := True
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_excluded_money_requires_reasonable_exclusion :
    ¬ section226_invalid_unreasonable_statutory_exclusion.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_invalid_unreasonable_statutory_exclusion]

def section226_invalid_local_government_allocation_not_direct_charge :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := False
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := False
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_allocated_local_revenue_is_direct_charge :
    ¬ section226_invalid_local_government_allocation_not_direct_charge.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_invalid_local_government_allocation_not_direct_charge]

def section226_valid_enacted_framework :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := True
  frameworkProvidesForProvincialDirectChargeAuthorisation := True
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := True

theorem section226_enacted_framework_satisfies_both_components :
    section226_valid_enacted_framework.valid ∧
    section226_valid_enacted_framework.frameworkProvidesForProvincialDirectChargeAuthorisation ∧
    section226_valid_enacted_framework.frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := by
  simp [ProvincialRevenueFundControl.valid,
    section226_valid_enacted_framework]

def section226_invalid_framework_omits_provincial_authorisation :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := True
  frameworkProvidesForProvincialDirectChargeAuthorisation := False
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := True

theorem section226_enacted_framework_must_preserve_provincial_authorisation_route :
    ¬ section226_invalid_framework_omits_provincial_authorisation.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_invalid_framework_omits_provincial_authorisation]

def section226_invalid_framework_omits_municipal_payment :
    ProvincialRevenueFundControl where
  allProvincialGovernmentMoneyPaidIntoFund := True
  moneyExcludedByActOfParliament := False
  exclusionIsReasonable := False
  actualWithdrawalOccurs := False
  withdrawalsByProvincialAppropriation := False
  withdrawalsByConstitutionalOrProvincialActDirectCharge := False
  localGovernmentAllocationIsDirectCharge := True
  nationalLegislationMayDetermineFramework := True
  frameworkActuallyEnacted := True
  frameworkProvidesForProvincialDirectChargeAuthorisation := True
  frameworkRequiresPaymentOfAllocatedRevenueToMunicipalities := False

theorem section226_enacted_framework_must_require_municipal_payment :
    ¬ section226_invalid_framework_omits_municipal_payment.valid := by
  simp [ProvincialRevenueFundControl.valid,
    section226_invalid_framework_omits_municipal_payment]

/-- Section 229(3): where two municipalities have the same fiscal powers
and functions in the same area, national legislation must divide them after
considering each of the five specified criteria. -/
theorem section229_overlapping_municipal_power_division
    (d : MunicipalFiscalPowerDivision) (h : d.valid)
    (hOverlap : d.twoMunicipalitiesHaveSameFiscalPowerInSameArea) :
    d.divisionProvidedByNationalLegislation ∧
    d.soundTaxationPrinciplesConsidered ∧
    d.powersAndFunctionsOfEachMunicipalityConsidered ∧
    d.fiscalCapacityOfEachMunicipalityConsidered ∧
    d.effectivenessAndEfficiencyOfRevenueRaisingConsidered ∧
    d.equityConsidered := h.1 hOverlap

def section229_valid_overlapping_municipal_division :
    MunicipalFiscalPowerDivision where
  twoMunicipalitiesHaveSameFiscalPowerInSameArea := True
  nationalLegislationEnacted := True
  divisionProvidedByNationalLegislation := True
  soundTaxationPrinciplesConsidered := True
  powersAndFunctionsOfEachMunicipalityConsidered := True
  fiscalCapacityOfEachMunicipalityConsidered := True
  effectivenessAndEfficiencyOfRevenueRaisingConsidered := True
  equityConsidered := True
  municipalitiesMayShareRevenue := True
  municipalitiesActuallyShareRevenue := False
  organisedLocalGovernmentConsulted := True
  FFCConsulted := True
  FFCRecommendationsMade := True
  FFCRecommendationsConsidered := True
  nationalLegislationDoesNotPrecludeMunicipalRevenueSharing := True

theorem section229_overlapping_division_has_all_five_criteria :
    section229_valid_overlapping_municipal_division.valid ∧
    section229_valid_overlapping_municipal_division.equityConsidered := by
  simp [MunicipalFiscalPowerDivision.valid,
    section229_valid_overlapping_municipal_division]

def section229_invalid_overlap_without_equity_consideration :
    MunicipalFiscalPowerDivision where
  twoMunicipalitiesHaveSameFiscalPowerInSameArea := True
  nationalLegislationEnacted := True
  divisionProvidedByNationalLegislation := True
  soundTaxationPrinciplesConsidered := True
  powersAndFunctionsOfEachMunicipalityConsidered := True
  fiscalCapacityOfEachMunicipalityConsidered := True
  effectivenessAndEfficiencyOfRevenueRaisingConsidered := True
  equityConsidered := False
  municipalitiesMayShareRevenue := True
  municipalitiesActuallyShareRevenue := False
  organisedLocalGovernmentConsulted := True
  FFCConsulted := True
  FFCRecommendationsMade := False
  FFCRecommendationsConsidered := False
  nationalLegislationDoesNotPrecludeMunicipalRevenueSharing := True

theorem section229_overlapping_division_must_consider_equity :
    ¬ section229_invalid_overlap_without_equity_consideration.valid := by
  simp [MunicipalFiscalPowerDivision.valid,
    section229_invalid_overlap_without_equity_consideration]

def section229_valid_no_overlap_no_national_legislation :
    MunicipalFiscalPowerDivision where
  twoMunicipalitiesHaveSameFiscalPowerInSameArea := False
  nationalLegislationEnacted := False
  divisionProvidedByNationalLegislation := False
  soundTaxationPrinciplesConsidered := False
  powersAndFunctionsOfEachMunicipalityConsidered := False
  fiscalCapacityOfEachMunicipalityConsidered := False
  effectivenessAndEfficiencyOfRevenueRaisingConsidered := False
  equityConsidered := False
  municipalitiesMayShareRevenue := True
  municipalitiesActuallyShareRevenue := False
  organisedLocalGovernmentConsulted := False
  FFCConsulted := False
  FFCRecommendationsMade := True
  FFCRecommendationsConsidered := False
  nationalLegislationDoesNotPrecludeMunicipalRevenueSharing := True

theorem section229_division_and_consultation_are_conditioned :
    section229_valid_no_overlap_no_national_legislation.valid := by
  simp [MunicipalFiscalPowerDivision.valid,
    section229_valid_no_overlap_no_national_legislation]

/-- Sharing is constitutionally permitted but not compulsory. -/
theorem section229_revenue_sharing_is_not_mandatory :
    section229_valid_overlapping_municipal_division.valid ∧
    ¬ section229_valid_overlapping_municipal_division.municipalitiesActuallyShareRevenue := by
  simp [MunicipalFiscalPowerDivision.valid,
    section229_valid_overlapping_municipal_division]

/-- Section 229(5): consultation with organised local government and the
Financial and Fiscal Commission, including consideration of Commission
recommendations, is a condition on enactment of national legislation under
the section; it is not a free-standing condition when no such legislation
is enacted. -/
theorem section229_national_legislation_consultation
    (d : MunicipalFiscalPowerDivision) (h : d.valid)
    (hEnacted : d.nationalLegislationEnacted) :
    d.organisedLocalGovernmentConsulted ∧
    d.FFCConsulted ∧
    (d.FFCRecommendationsMade → d.FFCRecommendationsConsidered) := h.2.1 hEnacted

theorem section229_overlap_division_requires_sound_taxation_principles
    (d : MunicipalFiscalPowerDivision) (h : d.valid)
    (hOverlap : d.twoMunicipalitiesHaveSameFiscalPowerInSameArea) :
    d.soundTaxationPrinciplesConsidered := (h.1 hOverlap).2.1

theorem section229_overlap_division_requires_each_municipality_functions
    (d : MunicipalFiscalPowerDivision) (h : d.valid)
    (hOverlap : d.twoMunicipalitiesHaveSameFiscalPowerInSameArea) :
    d.powersAndFunctionsOfEachMunicipalityConsidered := (h.1 hOverlap).2.2.1

theorem section229_overlap_division_requires_fiscal_capacity
    (d : MunicipalFiscalPowerDivision) (h : d.valid)
    (hOverlap : d.twoMunicipalitiesHaveSameFiscalPowerInSameArea) :
    d.fiscalCapacityOfEachMunicipalityConsidered := (h.1 hOverlap).2.2.2.1

theorem section229_overlap_division_requires_effective_efficient_collection
    (d : MunicipalFiscalPowerDivision) (h : d.valid)
    (hOverlap : d.twoMunicipalitiesHaveSameFiscalPowerInSameArea) :
    d.effectivenessAndEfficiencyOfRevenueRaisingConsidered := (h.1 hOverlap).2.2.2.2.1

theorem section229_overlap_division_requires_equity
    (d : MunicipalFiscalPowerDivision) (h : d.valid)
    (hOverlap : d.twoMunicipalitiesHaveSameFiscalPowerInSameArea) :
    d.equityConsidered := (h.1 hOverlap).2.2.2.2.2

/-- Section 229(4): the constitutional scheme does not preclude sharing
revenue raised by municipalities with fiscal powers in the same area. -/
theorem section229_municipal_revenue_sharing_is_not_precluded
    (d : MunicipalFiscalPowerDivision) (h : d.valid) :
    d.nationalLegislationDoesNotPrecludeMunicipalRevenueSharing :=
  h.2.2.1

theorem section229_municipalities_may_share_revenue
    (d : MunicipalFiscalPowerDivision) (h : d.valid) :
    d.municipalitiesMayShareRevenue :=
  h.2.2.2

/-- Section 217(1): procurement systems observe all five constitutional
principles cumulatively. -/
theorem section217_five_procurement_principles
    (p : PublicProcurementSystem) (h : p.compliant) :
    p.fair ∧ p.equitable ∧ p.transparent ∧ p.competitive ∧ p.costEffective := h


end SouthAfricaConstitution.Finance
