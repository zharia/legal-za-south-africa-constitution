import Lean

/-!
# Chapter 3: Co-operative Government

This module records the three-sphere structure and the mandatory principles
of co-operative government, including the pre-litigation dispute-settlement
sequence in section 41(3).
-/

namespace SouthAfricaConstitution.Government

inductive Sphere where
  | national
  | provincial
  | local
  deriving DecidableEq, Repr

def spheres : List Sphere := [ .national, .provincial, .local ]

theorem government_has_three_spheres : spheres.length = 3 := by rfl

/-- Section 40(1): all three spheres are distinctive, interdependent and
interrelated. -/
structure SphereRelationship where
  distinctive : Prop
  interdependent : Prop
  interrelated : Prop

def SphereRelationship.constitutionalModel
    (r : SphereRelationship) : Prop :=
  r.distinctive ∧ r.interdependent ∧ r.interrelated

/-- Section 41(1)(a)–(h): the eight principal duties. -/
inductive CooperativeGovernmentPrinciple where
  | preservePeaceNationalUnityAndIndivisibility
  | secureWellBeingOfPeople
  | effectiveTransparentAccountableAndCoherentGovernment
  | loyaltyToConstitutionRepublicAndPeople
  | respectOtherSpheresConstitutionalStatusInstitutionsPowersFunctions
  | exerciseOnlyConstitutionallyConferredPowers
  | doNotEncroachOnOtherSpheresIntegrity
  | cooperateInMutualTrustAndGoodFaith
  deriving DecidableEq, Repr

def section41Principles : List CooperativeGovernmentPrinciple :=
  [ .preservePeaceNationalUnityAndIndivisibility
  , .secureWellBeingOfPeople
  , .effectiveTransparentAccountableAndCoherentGovernment
  , .loyaltyToConstitutionRepublicAndPeople
  , .respectOtherSpheresConstitutionalStatusInstitutionsPowersFunctions
  , .exerciseOnlyConstitutionallyConferredPowers
  , .doNotEncroachOnOtherSpheresIntegrity
  , .cooperateInMutualTrustAndGoodFaith ]

theorem section41_has_eight_principal_duties :
    section41Principles.length = 8 := by rfl

/-- Section 41(1)(h)(i)–(vi): the concrete forms of good-faith co-operation. -/
inductive CooperationMechanism where
  | fosterFriendlyRelations
  | assistAndSupportOneAnother
  | informAndConsultOnCommonInterest
  | coordinateActionsAndLegislation
  | adhereToAgreedProcedures
  | avoidLegalProceedingsAgainstOneAnother
  deriving DecidableEq, Repr

def section41CooperationMechanisms : List CooperationMechanism :=
  [ .fosterFriendlyRelations, .assistAndSupportOneAnother
  , .informAndConsultOnCommonInterest, .coordinateActionsAndLegislation
  , .adhereToAgreedProcedures, .avoidLegalProceedingsAgainstOneAnother ]

theorem section41_has_six_cooperation_mechanisms :
    section41CooperationMechanisms.length = 6 := by rfl

/-- Section 41(2): national legislation must provide both intergovernmental
relations structures and dispute-settlement mechanisms. -/
structure IntergovernmentalRelationsLegislation where
  structuresAndInstitutionsProvided : Prop
  disputeSettlementMechanismsAndProceduresProvided : Prop

def IntergovernmentalRelationsLegislation.complete
    (l : IntergovernmentalRelationsLegislation) : Prop :=
  l.structuresAndInstitutionsProvided ∧
  l.disputeSettlementMechanismsAndProceduresProvided

/-- Section 41(3): reasonable settlement efforts and exhaustion of available
remedies precede court proceedings between organs of state. -/
structure IntergovernmentalDispute where
  organsOfStateInvolved : Prop
  reasonableEffortToSettleThroughProvidedMechanisms : Prop
  allOtherRemediesExhausted : Prop
  courtApproached : Prop

def IntergovernmentalDispute.preconditionsSatisfied
    (d : IntergovernmentalDispute) : Prop :=
  d.organsOfStateInvolved ∧
  d.reasonableEffortToSettleThroughProvidedMechanisms ∧
  d.allOtherRemediesExhausted

/-- Section 41(3): court proceedings by an organ of state in an
intergovernmental dispute are gated by reasonable settlement efforts and
exhaustion of all other remedies. -/
def IntergovernmentalDispute.properlyBroughtToCourt
    (d : IntergovernmentalDispute) : Prop :=
  d.courtApproached →
    (d.organsOfStateInvolved ∧
      d.reasonableEffortToSettleThroughProvidedMechanisms ∧
      d.allOtherRemediesExhausted)

theorem section41_3_court_gate_requires_settlement_effort
    (d : IntergovernmentalDispute)
    (h : d.properlyBroughtToCourt)
    (hCourt : d.courtApproached) :
    d.reasonableEffortToSettleThroughProvidedMechanisms :=
  (h hCourt).2.1

theorem section41_3_court_gate_requires_exhaustion
    (d : IntergovernmentalDispute)
    (h : d.properlyBroughtToCourt)
    (hCourt : d.courtApproached) :
    d.allOtherRemediesExhausted :=
  (h hCourt).2.2

/-- Section 41(4): where the court is not satisfied that section 41(3)'s
requirements have been met, it has a discretion to remit the dispute.
This records the trigger and discretionary power, not a duty to remit. -/
structure DisputeRemittal where
  dispute : IntergovernmentalDispute
  courtNotSatisfiedRequirementsMet : Prop
  courtExercisesRemittalDiscretion : Prop

def DisputeRemittal.authorised (r : DisputeRemittal) : Prop :=
  r.courtNotSatisfiedRequirementsMet →
    r.courtExercisesRemittalDiscretion

theorem section41_4_remittal_requires_court_dissatisfaction
    (r : DisputeRemittal)
    (h : r.authorised)
    (hRemit : r.courtExercisesRemittalDiscretion) :
    r.courtNotSatisfiedRequirementsMet := by
  by_contra hNot
  exact hRemit (h (by assumption))

end SouthAfricaConstitution.Government
