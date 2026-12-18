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

structure RevenueFundWithdrawal where
  moneyReceivedPaidIntoFundUnlessStatutorilyExcluded : Prop
  withdrawalByAppropriationOrAuthorisedDirectCharge : Prop
  directChargeHasConstitutionalOrStatutoryAuthority : Prop

def RevenueFundWithdrawal.valid (w : RevenueFundWithdrawal) : Prop :=
  w.moneyReceivedPaidIntoFundUnlessStatutorilyExcluded ∧
  w.withdrawalByAppropriationOrAuthorisedDirectCharge ∧
  w.directChargeHasConstitutionalOrStatutoryAuthority

/-- Section 214(2): objective considerations governing equitable allocation. -/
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

structure EquitableRevenueAllocation where
  divisionAmongThreeSpheresProvidedByAct : Prop
  provincialEquitableSharesDetermined : Prop
  otherConditionalOrUnconditionalAllocationsProvided : Prop
  provincialGovernmentsConsulted : Prop
  organisedLocalGovernmentConsulted : Prop
  financialAndFiscalCommissionConsulted : Prop
  commissionRecommendationsConsidered : Prop
  allListedFactorsTakenIntoAccount : Prop

def EquitableRevenueAllocation.valid
    (a : EquitableRevenueAllocation) : Prop :=
  a.divisionAmongThreeSpheresProvidedByAct ∧
  a.provincialEquitableSharesDetermined ∧
  a.otherConditionalOrUnconditionalAllocationsProvided ∧
  a.provincialGovernmentsConsulted ∧
  a.organisedLocalGovernmentConsulted ∧
  a.financialAndFiscalCommissionConsulted ∧
  a.commissionRecommendationsConsidered ∧
  a.allListedFactorsTakenIntoAccount

structure PublicBudget where
  transparencyAccountabilityAndEffectiveFinancialManagement : Prop
  revenueSourcesShown : Prop
  expenditureAndComplianceShown : Prop
  capitalAndCurrentExpenditureDifferentiated : Prop
  anticipatedDeficitFinancingShown : Prop
  borrowingAndPublicLiabilityIntentionsShown : Prop

def PublicBudget.compliant (b : PublicBudget) : Prop :=
  b.transparencyAccountabilityAndEffectiveFinancialManagement ∧
  b.revenueSourcesShown ∧ b.expenditureAndComplianceShown ∧
  b.capitalAndCurrentExpenditureDifferentiated ∧
  b.anticipatedDeficitFinancingShown ∧
  b.borrowingAndPublicLiabilityIntentionsShown

structure TreasuryFramework where
  nationalTreasuryEstablishedByAct : Prop
  generallyRecognisedAccountingPractice : Prop
  uniformExpenditureClassifications : Prop
  uniformTreasuryNormsAndStandards : Prop
  seriousOrPersistentMaterialBreach : Prop

def TreasuryFramework.valid (t : TreasuryFramework) : Prop :=
  t.nationalTreasuryEstablishedByAct ∧
  t.generallyRecognisedAccountingPractice ∧
  t.uniformExpenditureClassifications ∧
  t.uniformTreasuryNormsAndStandards

structure ProvincialTransferStopping where
  seriousOrPersistentMaterialBreach : Prop
  daysStopped : Nat
  parliamentaryApprovalWithinDays : Nat
  auditorGeneralReported : Prop
  provinceHeardByCommittee : Prop
  parliamentApproved : Prop

def ProvincialTransferStopping.valid
    (s : ProvincialTransferStopping) : Prop :=
  s.seriousOrPersistentMaterialBreach ∧
  s.daysStopped ≤ 120 ∧
  s.parliamentaryApprovalWithinDays ≤ 30 ∧
  s.auditorGeneralReported ∧ s.provinceHeardByCommittee ∧
  s.parliamentApproved

/-- Section 217(1): all five procurement principles apply together. -/

structure ProvincialTransferRenewal where
  renewalRequested : Prop
  daysOfRenewal : Nat
  parliamentaryProcessSubstantiallyEquivalentToSection76 : Prop
  completedWithin30Days : Prop
  auditorGeneralReported : Prop
  provinceHeardByCommittee : Prop
  parliamentApprovedRenewal : Prop

def ProvincialTransferRenewal.valid
    (r : ProvincialTransferRenewal) : Prop :=
  r.renewalRequested →
    r.daysOfRenewal ≤ 120 ∧
    r.parliamentaryProcessSubstantiallyEquivalentToSection76 ∧
    r.completedWithin30Days ∧ r.auditorGeneralReported ∧
    r.provinceHeardByCommittee ∧ r.parliamentApprovedRenewal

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
  preferenceCategoriesProvided : Prop
  protectsOrAdvancesPersonsDisadvantagedByUnfairDiscrimination : Prop
  implementedWithinNationalLegislativeFramework : Prop

def ProcurementPreferencePolicy.valid
    (p : ProcurementPreferencePolicy) : Prop :=
  p.preferenceCategoriesProvided ∧
  p.protectsOrAdvancesPersonsDisadvantagedByUnfairDiscrimination ∧
  p.implementedWithinNationalLegislativeFramework

structure GovernmentLoanGuarantee where
  guaranteeGranted : Prop
  compliesWithNationalLegislationConditions : Prop
  financialAndFiscalCommissionRecommendationsConsidered : Prop
  annualGuaranteeReportPublished : Prop

def GovernmentLoanGuarantee.valid (g : GovernmentLoanGuarantee) : Prop :=
  g.guaranteeGranted →
    g.compliesWithNationalLegislationConditions ∧
    g.financialAndFiscalCommissionRecommendationsConsidered ∧
    g.annualGuaranteeReportPublished

structure PublicOfficeRemunerationFramework where
  frameworkEstablishedByAct : Prop
  independentRecommendationsCommissionEstablished : Prop
  recommendationsConsideredBeforeLegislation : Prop
  recommendationsConsideredBeforeImplementation : Prop

def PublicOfficeRemunerationFramework.valid
    (r : PublicOfficeRemunerationFramework) : Prop :=
  r.frameworkEstablishedByAct ∧
  r.independentRecommendationsCommissionEstablished ∧
  r.recommendationsConsideredBeforeLegislation ∧
  r.recommendationsConsideredBeforeImplementation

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

structure ReserveBankMandate where
  centralBankEstablishedByAct : Prop
  protectsCurrencyValue : Prop
  interestOfBalancedAndSustainableEconomicGrowth : Prop
  performsFunctionsIndependentlyWithoutFearFavourOrPrejudice : Prop
  regularConsultationWithResponsibleCabinetMember : Prop

def ReserveBankMandate.compliant (r : ReserveBankMandate) : Prop :=
  r.centralBankEstablishedByAct ∧ r.protectsCurrencyValue ∧
  r.interestOfBalancedAndSustainableEconomicGrowth ∧
  r.performsFunctionsIndependentlyWithoutFearFavourOrPrejudice ∧
  r.regularConsultationWithResponsibleCabinetMember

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

structure MunicipalFiscalPower where
  propertyRatesOrServiceFeeSurcharge : Prop
  otherTaxAuthorisedByNationalLegislation : Prop
  prohibitedTax : Option MunicipalProhibitedTax
  doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility : Prop
  FFCAndOrganisedLocalGovernmentConsultedWhereRequired : Prop

def MunicipalFiscalPower.valid (m : MunicipalFiscalPower) : Prop :=
  (m.propertyRatesOrServiceFeeSurcharge ∨ m.otherTaxAuthorisedByNationalLegislation) ∧
  m.prohibitedTax = none ∧
  m.doesNotMateriallyAndUnreasonablyPrejudiceNationalEconomicPolicyOrCrossBoundaryMobility ∧
  m.FFCAndOrganisedLocalGovernmentConsultedWhereRequired

structure ProvincialOrMunicipalLoan where
  loanForCapitalOrCurrentExpenditure : Prop
  isCurrentExpenditureLoan : Prop
  currentExpenditureLoanOnlyForFiscalYearBridging : Prop
  compliesWithNationalLegislation : Prop
  FFCRecommendationsConsideredBeforeEnablingLegislation : Prop

def ProvincialOrMunicipalLoan.valid
    (l : ProvincialOrMunicipalLoan) : Prop :=
  l.loanForCapitalOrCurrentExpenditure ∧
  (l.isCurrentExpenditureLoan →
    l.currentExpenditureLoanOnlyForFiscalYearBridging) ∧
  l.compliesWithNationalLegislation ∧
  l.FFCRecommendationsConsideredBeforeEnablingLegislation

end SouthAfricaConstitution.Finance
