import Lean

/-!
# Interpretation and evidence register

This module provides a traceable data model for open-textured constitutional
standards. It deliberately does not decide legal questions from strings or
pretend that evidential and evaluative judgments are mechanically decidable.
Each assessment records its authority, evidence, assumptions, scope and review
state so that conclusions can be audited and replaced.
-/

namespace SouthAfricaConstitution.Interpretation

inductive InterpretiveStandard where
  | reasonable
  | justifiable
  | necessary
  | fair
  | practicable
  | appropriate
  | effective
  | adequate
  | proportional
  | inPublicInterest
  | interestsOfJustice
  | rational
  | goodFaith
  | sufficient
  | withinAvailableResources
  deriving DecidableEq, Repr

inductive AuthorityKind where
  | constitutionalText
  | constitutionalAmendment
  | statute
  | constitutionalCourtJudgment
  | supremeCourtOfAppealJudgment
  | otherCourtJudgment
  | internationalAgreement
  | customaryInternationalLaw
  | officialRecord
  | factualEvidence
  | expertEvidence
  | modellingAssumption
  deriving DecidableEq, Repr

inductive AuthorityWeight where
  | bindingPrimaryLaw
  | bindingPrecedent
  | persuasiveAuthority
  | evidentialMaterial
  | explicitAssumption
  deriving DecidableEq, Repr

structure InterpretiveAuthority where
  kind : AuthorityKind
  weight : AuthorityWeight
  citation : String
  pinpoint : String
  propositionReliedOn : String
  deriving Repr

structure EvidenceReference where
  identifier : String
  description : String
  sourceLocation : String
  deriving Repr

inductive AssessmentOutcome where
  | satisfied
  | notSatisfied
  | unresolved
  | notApplicable
  deriving DecidableEq, Repr

inductive ReviewState where
  | unreviewed
  | internallyReviewed
  | independentlyLegallyReviewed
  | determinedByCourt
  deriving DecidableEq, Repr

/-- A recorded evaluation, not an executable legal test. -/
structure StandardAssessment where
  sectionNumber : Nat
  subsection : Option Nat
  paragraph : Option String
  standard : InterpretiveStandard
  issue : String
  factualContext : String
  authorities : List InterpretiveAuthority
  evidence : List EvidenceReference
  assumptions : List String
  reasoning : String
  outcome : AssessmentOutcome
  reviewState : ReviewState
  assessedOn : String
  deriving Repr

/-- A recorded assessment is traceable only when it identifies its legal
authority, evidential basis, reasoning and temporal context. -/
def StandardAssessment.traceable (a : StandardAssessment) : Prop :=
  a.sectionNumber > 0 ∧
  a.issue ≠ "" ∧
  a.factualContext ≠ "" ∧
  a.authorities ≠ [] ∧
  a.evidence ≠ [] ∧
  a.reasoning ≠ "" ∧
  a.assessedOn ≠ ""

/-- A modelling assumption must not be misrepresented as binding law. -/
def AuthorityWeight.isLegalAuthority : AuthorityWeight → Bool
  | .bindingPrimaryLaw => true
  | .bindingPrecedent => true
  | .persuasiveAuthority => true
  | .evidentialMaterial => false
  | .explicitAssumption => false

def InterpretiveAuthority.isLegalAuthority
    (a : InterpretiveAuthority) : Bool :=
  a.weight.isLegalAuthority

def StandardAssessment.hasLegalAuthority
    (a : StandardAssessment) : Bool :=
  a.authorities.any InterpretiveAuthority.isLegalAuthority

def StandardAssessment.hasExplicitAssumptions
    (a : StandardAssessment) : Bool :=
  !a.assumptions.isEmpty

/-- The outcome remains data; this predicate only prevents an unresolved
assessment from being presented as a settled conclusion. -/
def StandardAssessment.isSettled
    (a : StandardAssessment) : Bool :=
  match a.outcome, a.reviewState with
  | .unresolved, _ => false
  | _, .unreviewed => false
  | _, _ => true

end SouthAfricaConstitution.Interpretation
