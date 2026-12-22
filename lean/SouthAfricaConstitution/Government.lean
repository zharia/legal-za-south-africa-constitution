import Lean

/-!
# Chapter 3: Co-operative Government

This module records the three-sphere structure and the mandatory principles
of co-operative government, including the pre-litigation dispute-settlement
sequence in section 41(3).
-/

namespace SouthAfricaConstitution.Government

/-- Ontology: `ZA-CONST:Institution` and `ZA-CONST:Competence`; a constitutional sphere of government. -/
inductive Sphere where
  | national
  | provincial
  | local
  deriving DecidableEq, Repr

def spheres : List Sphere := [ .national, .provincial, .local ]

theorem government_has_three_spheres : spheres.length = 3 := by rfl

theorem government_every_constitutional_sphere_is_listed :
    ∀ sphere : Sphere, sphere ∈ spheres := by
  intro sphere
  cases sphere <;> simp [spheres]

/-- Ontology: `ZA-CONST:Institution` and `ZA-CONST:LegalNorm`. Section 40(1): all three spheres are distinctive, interdependent and
interrelated. -/
structure SphereRelationship where
  distinctive : Prop
  interdependent : Prop
  interrelated : Prop

def SphereRelationship.constitutionalModel
    (r : SphereRelationship) : Prop :=
  r.distinctive ∧ r.interdependent ∧ r.interrelated

/-- Ontology: `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. Section 41(1)(a)–(h): the eight principal duties. -/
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

theorem section41_every_principal_duty_is_listed :
    ∀ principle : CooperativeGovernmentPrinciple,
      principle ∈ section41Principles := by
  intro principle
  cases principle <;> simp [section41Principles]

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

theorem section41_every_cooperation_mechanism_is_listed :
    ∀ mechanism : CooperationMechanism,
      mechanism ∈ section41CooperationMechanisms := by
  intro mechanism
  cases mechanism <;> simp [section41CooperationMechanisms]

/-- Section 41(1)(h)(iii) contains two distinct actions: informing and consulting. -/
inductive CooperationInformationAction where
  | informOtherSpheresOfCommonInterest
  | consultOtherSpheresOnCommonInterest
  deriving DecidableEq, Repr

def section41InformationActions : List CooperationInformationAction :=
  [ .informOtherSpheresOfCommonInterest
  , .consultOtherSpheresOnCommonInterest ]

theorem section41_h_iii_has_two_information_actions :
    section41InformationActions.length = 2 := by rfl

theorem section41_every_information_action_is_listed :
    ∀ action : CooperationInformationAction,
      action ∈ section41InformationActions := by
  intro action
  cases action <;> simp [section41InformationActions]

/-- Section 41(1)(g) expressly identifies three dimensions of another sphere's integrity. -/
inductive SphereIntegrityDimension where
  | geographical
  | functional
  | institutional
  deriving DecidableEq, Repr

def section41IntegrityDimensions : List SphereIntegrityDimension :=
  [ .geographical, .functional, .institutional ]

theorem section41_g_has_three_integrity_dimensions :
    section41IntegrityDimensions.length = 3 := by rfl

theorem section41_every_integrity_dimension_is_listed :
    ∀ dimension : SphereIntegrityDimension,
      dimension ∈ section41IntegrityDimensions := by
  intro dimension
  cases dimension <;> simp [section41IntegrityDimensions]

/-- The three non-encroachment dimensions are retained separately. -/
structure SphereIntegrity where
  geographical : Prop
  functional : Prop
  institutional : Prop

def SphereIntegrity.noEncroachment (i : SphereIntegrity) : Prop :=
  i.geographical ∧ i.functional ∧ i.institutional

theorem section41_g_requires_geographical_integrity
    (i : SphereIntegrity) (h : i.noEncroachment) : i.geographical := h.1

theorem section41_g_requires_functional_integrity
    (i : SphereIntegrity) (h : i.noEncroachment) : i.functional := h.2.1

theorem section41_g_requires_institutional_integrity
    (i : SphereIntegrity) (h : i.noEncroachment) : i.institutional := h.2.2

/-- Ontology: `ZA-CONST:Actor`, `ZA-CONST:Institution` and `ZA-CONST:Duty`. Section 40(2) and 41(1): every sphere and every organ within each sphere
is bound by the co-operative government principles. -/
structure CooperativeGovernmentConduct where
  actorsAreAllSpheresAndOrgans : Prop
  preservesPeaceUnityAndIndivisibility : Prop
  securesWellBeingOfPeople : Prop
  providesEffectiveTransparentAccountableCoherentGovernment : Prop
  loyalToConstitutionRepublicAndPeople : Prop
  respectsOtherSpheresStatusInstitutionsPowersAndFunctions : Prop
  exercisesOnlyConferredPowersAndFunctions : Prop
  avoidsGeographicalEncroachmentOnOtherSpheres : Prop
  avoidsFunctionalEncroachmentOnOtherSpheres : Prop
  avoidsInstitutionalEncroachmentOnOtherSpheres : Prop
  fostersFriendlyRelations : Prop
  assistsAndSupportsOtherSpheres : Prop
  informsOtherSpheresOfCommonInterest : Prop
  consultsOtherSpheresOnCommonInterest : Prop
  coordinatesActionsAndLegislation : Prop
  adheresToAgreedProcedures : Prop
  avoidsLegalProceedingsAgainstOtherSpheres : Prop

def CooperativeGovernmentConduct.compliant
    (c : CooperativeGovernmentConduct) : Prop :=
  c.actorsAreAllSpheresAndOrgans ∧
  c.preservesPeaceUnityAndIndivisibility ∧
  c.securesWellBeingOfPeople ∧
  c.providesEffectiveTransparentAccountableCoherentGovernment ∧
  c.loyalToConstitutionRepublicAndPeople ∧
  c.respectsOtherSpheresStatusInstitutionsPowersAndFunctions ∧
  c.exercisesOnlyConferredPowersAndFunctions ∧
  c.avoidsGeographicalEncroachmentOnOtherSpheres ∧
  c.avoidsFunctionalEncroachmentOnOtherSpheres ∧
  c.avoidsInstitutionalEncroachmentOnOtherSpheres ∧
  c.fostersFriendlyRelations ∧ c.assistsAndSupportsOtherSpheres ∧
  c.informsOtherSpheresOfCommonInterest ∧
  c.consultsOtherSpheresOnCommonInterest ∧
  c.coordinatesActionsAndLegislation ∧
  c.adheresToAgreedProcedures ∧
  c.avoidsLegalProceedingsAgainstOtherSpheres

/-- Section 40(2): the three spheres must conduct their activities within
the Chapter 3 parameters, not merely recognise their distinctive status. -/
structure SphereChapterCompliance where
  sphere : Sphere
  observesChapter3Principles : Prop
  activitiesWithinChapter3Parameters : Prop

def SphereChapterCompliance.compliant
    (s : SphereChapterCompliance) : Prop :=
  s.observesChapter3Principles ∧ s.activitiesWithinChapter3Parameters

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
The model records legal permission, not an obligation to remit. -/
structure DisputeRemittal where
  dispute : IntergovernmentalDispute
  courtNotSatisfiedRequirementsMet : Prop
  remittalLegallyPermitted : Prop

def DisputeRemittal.authorised (r : DisputeRemittal) : Prop :=
  r.courtNotSatisfiedRequirementsMet → r.remittalLegallyPermitted

theorem section41_4_trigger_permits_remittal
    (r : DisputeRemittal)
    (h : r.authorised)
    (hTrigger : r.courtNotSatisfiedRequirementsMet) :
    r.remittalLegallyPermitted :=
  h hTrigger

end SouthAfricaConstitution.Government
