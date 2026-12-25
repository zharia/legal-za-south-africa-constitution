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

/-- Section 40(1) universal sphere model. Each of the three constitutional
spheres is distinctive and has at least one other sphere with which it is
interdependent and interrelated. The relations are indexed by sphere pairs,
rather than being three unqualified global Booleans. -/
structure Section40SphereRelationshipFramework where
  distinctive : Sphere → Prop
  interdependentWith : Sphere → Sphere → Prop
  interrelatedWith : Sphere → Sphere → Prop
  everySphereIsDistinctive : ∀ sphere, distinctive sphere
  everySphereHasInterdependentCounterpart :
    ∀ sphere, ∃ other, other ≠ sphere ∧ interdependentWith sphere other
  everySphereHasInterrelatedCounterpart :
    ∀ sphere, ∃ other, other ≠ sphere ∧ interrelatedWith sphere other

theorem section40_every_sphere_is_distinctive
    (framework : Section40SphereRelationshipFramework)
    (sphere : Sphere) :
    framework.distinctive sphere :=
  framework.everySphereIsDistinctive sphere

theorem section40_every_sphere_has_interdependent_counterpart
    (framework : Section40SphereRelationshipFramework)
    (sphere : Sphere) :
    ∃ other, other ≠ sphere ∧ framework.interdependentWith sphere other :=
  framework.everySphereHasInterdependentCounterpart sphere

theorem section40_every_sphere_has_interrelated_counterpart
    (framework : Section40SphereRelationshipFramework)
    (sphere : Sphere) :
    ∃ other, other ≠ sphere ∧ framework.interrelatedWith sphere other :=
  framework.everySphereHasInterrelatedCounterpart sphere

theorem government_sphere_catalogue_is_duplicate_free :
    spheres.Nodup := by decide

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

/-- The express addressees in section 41(1): each sphere and each organ of
state within a sphere. The organ identifier is opaque; the model does not
presume an exhaustive real-world institutional catalogue. -/
inductive CooperativeGovernmentActor where
  | sphere (sphere : Sphere)
  | organOfStateWithinSphere (sphere : Sphere) (identifier : String)
  deriving DecidableEq, Repr

/-- Section 41(1) universal duty framework. Every sphere and every organ of
state within each sphere must observe all eight principal duties and
co-operate through the six enumerated mechanisms. -/
structure Section41UniversalCooperativeDuties where
  principalDuty : CooperativeGovernmentActor → CooperativeGovernmentPrinciple → Prop
  cooperationMechanism : CooperativeGovernmentActor → CooperationMechanism → Prop
  everyActorPerformsEachPrincipalDuty :
    ∀ actor principle, principle ∈ section41Principles →
      principalDuty actor principle
  everyActorUsesEachCooperationMechanism :
    ∀ actor mechanism, mechanism ∈ section41CooperationMechanisms →
      cooperationMechanism actor mechanism

theorem section41_every_sphere_and_organ_observes_each_principal_duty
    (framework : Section41UniversalCooperativeDuties)
    (actor : CooperativeGovernmentActor)
    (principle : CooperativeGovernmentPrinciple)
    (hListed : principle ∈ section41Principles) :
    framework.principalDuty actor principle :=
  framework.everyActorPerformsEachPrincipalDuty actor principle hListed

theorem section41_every_sphere_and_organ_uses_each_cooperation_mechanism
    (framework : Section41UniversalCooperativeDuties)
    (actor : CooperativeGovernmentActor)
    (mechanism : CooperationMechanism)
    (hListed : mechanism ∈ section41CooperationMechanisms) :
    framework.cooperationMechanism actor mechanism :=
  framework.everyActorUsesEachCooperationMechanism actor mechanism hListed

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

/-- Section 40(2) universal model: every constitutional sphere must both
observe/adhere to Chapter 3's principles and conduct its activities within
the Chapter's parameters. -/
structure Section40UniversalSphereCompliance where
  observesChapter3Principles : Sphere → Prop
  activitiesWithinChapter3Parameters : Sphere → Prop
  everySphereObservesChapter3Principles :
    ∀ sphere, observesChapter3Principles sphere
  everySphereActsWithinChapter3Parameters :
    ∀ sphere, activitiesWithinChapter3Parameters sphere

def Section40UniversalSphereCompliance.atSphere
    (framework : Section40UniversalSphereCompliance)
    (sphere : Sphere) : SphereChapterCompliance :=
  { sphere := sphere
    observesChapter3Principles := framework.observesChapter3Principles sphere
    activitiesWithinChapter3Parameters :=
      framework.activitiesWithinChapter3Parameters sphere }

theorem section40_every_sphere_observes_chapter_principles
    (framework : Section40UniversalSphereCompliance)
    (sphere : Sphere) :
    (framework.atSphere sphere).observesChapter3Principles :=
  framework.everySphereObservesChapter3Principles sphere

theorem section40_every_sphere_acts_within_chapter_parameters
    (framework : Section40UniversalSphereCompliance)
    (sphere : Sphere) :
    (framework.atSphere sphere).activitiesWithinChapter3Parameters :=
  framework.everySphereActsWithinChapter3Parameters sphere

theorem section40_universal_model_instantiates_compliant_sphere
    (framework : Section40UniversalSphereCompliance)
    (sphere : Sphere) :
    (framework.atSphere sphere).compliant :=
  ⟨framework.everySphereObservesChapter3Principles sphere,
    framework.everySphereActsWithinChapter3Parameters sphere⟩

/-- Section 41(2): national legislation must provide both intergovernmental
relations structures and dispute-settlement mechanisms. -/
structure IntergovernmentalRelationsLegislation where
  enactedByActOfParliament : Prop
  structuresAndInstitutionsProvided : Prop
  disputeSettlementMechanismsAndProceduresProvided : Prop

/-- Section 41(2): the legislative duty is discharged only where an Act of
Parliament provides both intergovernmental-relations structures/institutions
and appropriate dispute-settlement mechanisms/procedures. -/
def IntergovernmentalRelationsLegislation.complete
    (l : IntergovernmentalRelationsLegislation) : Prop :=
  l.enactedByActOfParliament ∧
  l.structuresAndInstitutionsProvided ∧
  l.disputeSettlementMechanismsAndProceduresProvided

theorem section41_2_requires_an_act_of_parliament
    (l : IntergovernmentalRelationsLegislation)
    (h : l.complete) : l.enactedByActOfParliament := h.1

theorem section41_2_requires_structures_and_institutions
    (l : IntergovernmentalRelationsLegislation)
    (h : l.complete) : l.structuresAndInstitutionsProvided := h.2.1

theorem section41_2_requires_dispute_settlement_mechanisms
    (l : IntergovernmentalRelationsLegislation)
    (h : l.complete) :
    l.disputeSettlementMechanismsAndProceduresProvided := h.2.2

/-- Countermodel: structures and procedures supplied outside an Act of
Parliament do not discharge the section 41(2) legislative duty. -/
def section41_2_omits_act_of_parliament : IntergovernmentalRelationsLegislation where
  enactedByActOfParliament := False
  structuresAndInstitutionsProvided := True
  disputeSettlementMechanismsAndProceduresProvided := True

theorem section41_2_act_of_parliament_cannot_be_omitted :
    ¬ section41_2_omits_act_of_parliament.complete := by
  intro h
  exact h.1

/-- Countermodel: an Act that provides dispute procedures but no
intergovernmental-relations structures/institutions is incomplete. -/
def section41_2_omits_structures : IntergovernmentalRelationsLegislation where
  enactedByActOfParliament := True
  structuresAndInstitutionsProvided := False
  disputeSettlementMechanismsAndProceduresProvided := True

theorem section41_2_structures_cannot_be_omitted :
    ¬ section41_2_omits_structures.complete := by
  intro h
  exact h.2.1

/-- Countermodel: an Act that provides structures but no appropriate
dispute-settlement mechanisms/procedures is incomplete. -/
def section41_2_omits_dispute_settlement : IntergovernmentalRelationsLegislation where
  enactedByActOfParliament := True
  structuresAndInstitutionsProvided := True
  disputeSettlementMechanismsAndProceduresProvided := False

theorem section41_2_dispute_settlement_cannot_be_omitted :
    ¬ section41_2_omits_dispute_settlement.complete := by
  intro h
  exact h.2.2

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

/-- Countermodel: approaching a court without first making every reasonable
settlement effort through the provided mechanisms fails section 41(3). -/
def section41_3_omits_settlement_effort : IntergovernmentalDispute where
  organsOfStateInvolved := True
  reasonableEffortToSettleThroughProvidedMechanisms := False
  allOtherRemediesExhausted := True
  courtApproached := True

theorem section41_3_settlement_effort_cannot_be_omitted :
    ¬ section41_3_omits_settlement_effort.properlyBroughtToCourt := by
  intro h
  have gate := h True.intro
  exact gate.2.1

/-- Countermodel: approaching a court without exhausting all other remedies
fails section 41(3), even where reasonable settlement efforts were made. -/
def section41_3_omits_remedy_exhaustion : IntergovernmentalDispute where
  organsOfStateInvolved := True
  reasonableEffortToSettleThroughProvidedMechanisms := True
  allOtherRemediesExhausted := False
  courtApproached := True

theorem section41_3_remedy_exhaustion_cannot_be_omitted :
    ¬ section41_3_omits_remedy_exhaustion.properlyBroughtToCourt := by
  intro h
  have gate := h True.intro
  exact gate.2.2

/-- Section 41(4): where the court is not satisfied that section 41(3)'s
requirements have been met, it has a discretion to remit the dispute.
The model records legal permission, not an obligation to remit. -/
structure DisputeRemittal where
  dispute : IntergovernmentalDispute
  courtNotSatisfiedRequirementsMet : Prop
  remittalLegallyPermitted : Prop
  remittalReturnedToOrgansOfStateInvolved : Prop

def DisputeRemittal.authorised (r : DisputeRemittal) : Prop :=
  r.courtNotSatisfiedRequirementsMet →
    (r.remittalLegallyPermitted ∧
      r.remittalReturnedToOrgansOfStateInvolved)

theorem section41_4_trigger_permits_remittal
    (r : DisputeRemittal)
    (h : r.authorised)
    (hTrigger : r.courtNotSatisfiedRequirementsMet) :
    r.remittalLegallyPermitted :=
  (h hTrigger).1

theorem section41_4_remittal_returns_to_organs_involved
    (r : DisputeRemittal)
    (h : r.authorised)
    (hTrigger : r.courtNotSatisfiedRequirementsMet) :
    r.remittalReturnedToOrgansOfStateInvolved :=
  (h hTrigger).2

/-- Countermodel: remittal to an unrelated recipient does not satisfy
section 41(4), even where the court's dissatisfaction and permission to remit
are established. -/
def section41_4_wrong_recipient_countermodel : DisputeRemittal where
  dispute :=
    { organsOfStateInvolved := True
      reasonableEffortToSettleThroughProvidedMechanisms := False
      allOtherRemediesExhausted := False
      courtApproached := True }
  courtNotSatisfiedRequirementsMet := True
  remittalLegallyPermitted := True
  remittalReturnedToOrgansOfStateInvolved := False

theorem section41_4_wrong_recipient_is_not_authorised :
    ¬ section41_4_wrong_recipient_countermodel.authorised := by
  intro h
  have hRoute := h True.intro
  exact hRoute.2

end SouthAfricaConstitution.Government
