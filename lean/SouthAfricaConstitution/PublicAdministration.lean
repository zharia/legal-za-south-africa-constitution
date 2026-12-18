import Lean

/-!
# Chapter 10: Public Administration

This module records the constitutional values governing public administration,
the Public Service Commission's oversight role, and the public-service
framework in national and provincial departments.
-/

namespace SouthAfricaConstitution.PublicAdministration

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

structure PublicServiceStandards where
  basicValuesAndPrinciplesApplyAcrossAllSpheres : Prop
  serviceStandardsSet : Prop
  publicNeedsRespondedTo : Prop
  publicEncouragedToParticipateInPolicyMaking : Prop
  publicInformedOfServicesAndEntitlements : Prop
  publicProvidedTimelyAccessibleAndAccurateInformation : Prop
  humanPotentialMaximisedThroughGoodHRManagement : Prop
  pastImbalancesAddressedToAchieveBroadRepresentation : Prop

def PublicServiceStandards.compliant
    (s : PublicServiceStandards) : Prop :=
  s.basicValuesAndPrinciplesApplyAcrossAllSpheres ∧
  s.serviceStandardsSet ∧ s.publicNeedsRespondedTo ∧
  s.publicEncouragedToParticipateInPolicyMaking ∧
  s.publicInformedOfServicesAndEntitlements ∧
  s.publicProvidedTimelyAccessibleAndAccurateInformation ∧
  s.humanPotentialMaximisedThroughGoodHRManagement ∧
  s.pastImbalancesAddressedToAchieveBroadRepresentation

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

end SouthAfricaConstitution.PublicAdministration
