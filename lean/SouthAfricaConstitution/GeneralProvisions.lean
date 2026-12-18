import Lean

/-!
# Chapter 14: General Provisions

This module records the constitutional treatment of international law,
self-determination, party funding, diligent performance, intergovernmental
agency/delegation, definitions and commencement.
-/

namespace SouthAfricaConstitution.GeneralProvisions

inductive InternationalAgreementKind where
  | ordinaryAgreement
  | technicalAdministrativeOrExecutive
  | noRatificationOrAccessionRequired
  deriving DecidableEq, Repr

structure InternationalAgreementStatus where
  kind : InternationalAgreementKind
  enteredByNationalExecutive : Prop
  approvedByNationalAssembly : Prop
  approvedByNCOP : Prop
  tabledInBothHousesWithinReasonableTime : Prop
  enactedIntoNationalLaw : Prop
  selfExecutingProvision : Prop
  approvedByParliament : Prop
  consistentWithConstitutionAndActs : Prop

def InternationalAgreementStatus.bindsRepublic
    (a : InternationalAgreementStatus) : Prop :=
  a.enteredByNationalExecutive ∧
  (match a.kind with
   | .ordinaryAgreement => a.approvedByNationalAssembly ∧ a.approvedByNCOP
   | .technicalAdministrativeOrExecutive =>
       a.tabledInBothHousesWithinReasonableTime
   | .noRatificationOrAccessionRequired =>
       a.tabledInBothHousesWithinReasonableTime)

def InternationalAgreementStatus.provisionIsDomesticLaw
    (a : InternationalAgreementStatus) : Prop :=
  a.enactedIntoNationalLaw ∨
  (a.selfExecutingProvision ∧ a.approvedByParliament ∧
    a.consistentWithConstitutionAndActs)

/-- Section 232: customary international law applies unless inconsistent
with the Constitution or an Act of Parliament. -/
structure CustomaryInternationalLawRule where
  isCustomaryInternationalLaw : Prop
  consistentWithConstitution : Prop
  consistentWithActOfParliament : Prop

def CustomaryInternationalLawRule.applies
    (r : CustomaryInternationalLawRule) : Prop :=
  r.isCustomaryInternationalLaw ∧
  r.consistentWithConstitution ∧ r.consistentWithActOfParliament

/-- Section 233: courts prefer a reasonable interpretation consistent with
international law over an inconsistent alternative. -/
structure InternationalLawInterpretation where
  reasonableConsistentInterpretationAvailable : Prop
  alternativeInterpretationInconsistentWithInternationalLaw : Prop
  courtPrefersConsistentInterpretation : Prop

def InternationalLawInterpretation.compliant
    (i : InternationalLawInterpretation) : Prop :=
  (i.reasonableConsistentInterpretationAvailable ∧
    i.alternativeInterpretationInconsistentWithInternationalLaw) →
    i.courtPrefersConsistentInterpretation

structure CommunitySelfDetermination where
  communitySharesCommonCulturalAndLanguageHeritage : Prop
  recognitionWithinFrameworkOfNationalSelfDetermination : Prop
  territorialOrOtherFormDeterminedByNationalLegislation : Prop

def CommunitySelfDetermination.recognisable
    (s : CommunitySelfDetermination) : Prop :=
  s.communitySharesCommonCulturalAndLanguageHeritage ∧
  s.recognitionWithinFrameworkOfNationalSelfDetermination ∧
  s.territorialOrOtherFormDeterminedByNationalLegislation

structure PoliticalPartyFunding where
  partiesParticipateInNationalOrProvincialLegislatures : Prop
  fundingProvidedByNationalLegislation : Prop
  equitableBasis : Prop
  proportionalBasis : Prop

def PoliticalPartyFunding.compliant (f : PoliticalPartyFunding) : Prop :=
  f.partiesParticipateInNationalOrProvincialLegislatures →
    f.fundingProvidedByNationalLegislation ∧
    f.equitableBasis ∧ f.proportionalBasis

structure ConstitutionalObligationPerformance where
  obligationExists : Prop
  performedDiligently : Prop
  performedWithoutDelay : Prop

def ConstitutionalObligationPerformance.compliant
    (p : ConstitutionalObligationPerformance) : Prop :=
  p.obligationExists → p.performedDiligently ∧ p.performedWithoutDelay

structure ExecutiveAgencyOrDelegation where
  executiveOrgansOfStateInvolved : Prop
  powerOrFunctionConferredByLegislation : Prop
  delegationConsistentWithEnablingLegislation : Prop
  exerciseOnBehalfOfAnotherExecutiveOrgan : Prop

def ExecutiveAgencyOrDelegation.authorised
    (a : ExecutiveAgencyOrDelegation) : Prop :=
  a.executiveOrgansOfStateInvolved ∧
  ((a.powerOrFunctionConferredByLegislation ∧
    a.delegationConsistentWithEnablingLegislation) ∨
   a.exerciseOnBehalfOfAnotherExecutiveOrgan)

/-- Section 239's organ-of-state definition excludes courts and judicial
officers from the residual public-power limb. -/
structure OrganOfStateClassification where
  isDepartmentOrAdministrationInAnySphere : Prop
  isOtherFunctionaryOrInstitution : Prop
  exercisesConstitutionalOrProvincialConstitutionalFunction : Prop
  exercisesPublicPowerOrFunctionUnderLegislation : Prop
  isCourtOrJudicialOfficer : Prop

def OrganOfStateClassification.isOrganOfState
    (o : OrganOfStateClassification) : Prop :=
  o.isDepartmentOrAdministrationInAnySphere ∨
  (o.isOtherFunctionaryOrInstitution ∧
    (o.exercisesConstitutionalOrProvincialConstitutionalFunction ∨
     o.exercisesPublicPowerOrFunctionUnderLegislation) ∧
    ¬ o.isCourtOrJudicialOfficer)

structure ConstitutionalTextConflict where
  differentTextsInconsistent : Prop
  EnglishTextPrevails : Prop

def ConstitutionalTextConflict.resolved
    (c : ConstitutionalTextConflict) : Prop :=
  c.differentTextsInconsistent → c.EnglishTextPrevails

structure TransitionalAndRepealProvisions where
  schedule6GovernsTransition : Prop
  schedule7LawsRepealedSubjectToSection243AndSchedule6 : Prop

def TransitionalAndRepealProvisions.compliant
    (t : TransitionalAndRepealProvisions) : Prop :=
  t.schedule6GovernsTransition ∧
  t.schedule7LawsRepealedSubjectToSection243AndSchedule6

structure ConstitutionalCommencement where
  presidentialProclamation : Prop
  commencementNoLaterThanFirstJuly1997 : Prop
  provisionSpecificCommencementDatesPermitted : Prop
  financialSectionsCommencedFirstJanuary1998 : Prop

def ConstitutionalCommencement.compliant
    (c : ConstitutionalCommencement) : Prop :=
  c.presidentialProclamation ∧
  c.commencementNoLaterThanFirstJuly1997 ∧
  c.provisionSpecificCommencementDatesPermitted ∧
  c.financialSectionsCommencedFirstJanuary1998

end SouthAfricaConstitution.GeneralProvisions
