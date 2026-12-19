import Lean

/-!
# Chapter 14: General Provisions

This module records the constitutional treatment of international law,
self-determination, party funding, diligent performance, intergovernmental
agency/delegation, definitions and commencement.
-/

namespace SouthAfricaConstitution.GeneralProvisions

/-- Ontology: `ZA-CONST:LegalInstrument`. -/\ninductive InternationalAgreementKind where
  | ordinaryAgreement
  | technicalAdministrativeOrExecutive
  | noRatificationOrAccessionRequired
  deriving DecidableEq, Repr

/-- Ontology: `ZA-CONST:LegalInstrument`, `ZA-CONST:TemporalState`, `ZA-CONST:LegalNorm` and `ZA-CONST:Procedure`. -/\nstructure InternationalAgreementStatus where
  kind : InternationalAgreementKind
  negotiatingAndSigningIsNationalExecutiveResponsibility : Prop
  enteredByNationalExecutive : Prop
  approvedByNationalAssembly : Prop
  approvedByNCOP : Prop
  tabledInBothHousesWithinReasonableTime : Prop
  enactedIntoNationalLaw : Prop
  selfExecutingProvision : Prop
  approvedByParliament : Prop
  consistentWithConstitutionAndActs : Prop
  bindingWhenConstitutionTookEffect : Prop

/-- Section 231(1): negotiating and signing every international agreement
is the responsibility of the national executive. This is distinct from the
separate rule governing when an agreement binds the Republic. -/
def InternationalAgreementStatus.negotiationAndSigningResponsibility
    (a : InternationalAgreementStatus) : Prop :=
  a.negotiatingAndSigningIsNationalExecutiveResponsibility

theorem section231_negotiation_and_signing_are_national_executive_responsibility
    (a : InternationalAgreementStatus)
    (h : a.negotiatingAndSigningIsNationalExecutiveResponsibility) :
    a.negotiationAndSigningResponsibility := h

/-- Section 231(2)–(3): ordinary agreements require approval by both
Houses to bind the Republic. The specified technical, administrative or
executive agreements, and agreements not requiring ratification or accession,
bind when entered into by the national executive without that approval.
Tabling within a reasonable time is a separate duty, not a condition of
binding. -/
def InternationalAgreementStatus.bindsRepublic
    (a : InternationalAgreementStatus) : Prop :=
  a.bindingWhenConstitutionTookEffect ∨
  (a.enteredByNationalExecutive ∧
    (match a.kind with
     | .ordinaryAgreement => a.approvedByNationalAssembly ∧ a.approvedByNCOP
     | .technicalAdministrativeOrExecutive => True
     | .noRatificationOrAccessionRequired => True))

/-- Section 231(3)'s tabling duty applies to agreements in either exceptional
class. It is deliberately separate from the binding rule above. -/
def InternationalAgreementStatus.mustBeTabledInBothHousesWithinReasonableTime
    (a : InternationalAgreementStatus) : Prop :=
  a.enteredByNationalExecutive ∧
    (match a.kind with
     | .ordinaryAgreement => False
     | .technicalAdministrativeOrExecutive => True
     | .noRatificationOrAccessionRequired => True)

def InternationalAgreementStatus.compliesWithTablingDuty
    (a : InternationalAgreementStatus) : Prop :=
  a.mustBeTabledInBothHousesWithinReasonableTime →
    a.tabledInBothHousesWithinReasonableTime

theorem technical_agreement_binds_without_prior_tabling
    (a : InternationalAgreementStatus)
    (hEntered : a.enteredByNationalExecutive)
    (hKind : a.kind = .technicalAdministrativeOrExecutive) :
    a.bindsRepublic := by
  simp [InternationalAgreementStatus.bindsRepublic, hEntered, hKind]

theorem technical_agreement_has_separate_tabling_duty
    (a : InternationalAgreementStatus)
    (hEntered : a.enteredByNationalExecutive)
    (hKind : a.kind = .technicalAdministrativeOrExecutive) :
    a.mustBeTabledInBothHousesWithinReasonableTime := by
  simp [InternationalAgreementStatus.mustBeTabledInBothHousesWithinReasonableTime,
    hEntered, hKind]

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
  interpretingLegislation : Prop
  reasonableConsistentInterpretationAvailable : Prop
  alternativeInterpretationInconsistentWithInternationalLaw : Prop
  courtPrefersConsistentInterpretation : Prop

def InternationalLawInterpretation.compliant
    (i : InternationalLawInterpretation) : Prop :=
  (i.interpretingLegislation ∧
    i.reasonableConsistentInterpretationAvailable ∧
    i.alternativeInterpretationInconsistentWithInternationalLaw) →
    i.courtPrefersConsistentInterpretation

/-- Section 233 does not impose its interpretive preference duty outside
interpretation of legislation. -/
theorem section233_no_preference_duty_outside_legislation_interpretation
    (i : InternationalLawInterpretation)
    (hNotInterpreting : ¬ i.interpretingLegislation) :
    i.compliant := by
  intro hTrigger
  exact False.elim (hNotInterpreting hTrigger.1)

/-! ## Law Society: constitutional limits on section 231(1) signature power -/

/--
The majority in Law Society of South Africa v President (2018) ZACC 51,
paras 72–85, held that the executive's power to negotiate and sign under
section 231(1) must be exercised consistently with the Constitution. It
cannot be used to sign away a pre-existing access-to-justice right secured
by the Constitution and a binding international agreement while those
instruments remain in force.
-/
structure Section231SignatureAssessment where
  executiveSection231PowerExercised : Prop
  preExistingAccessToJusticeRight : Prop
  constitutionAndBindingTreatyRemainInForce : Prop
  signatureUnderminesThatRight : Prop
  constitutionalAndInternationalObligationsConsidered : Prop

def Section231SignatureAssessment.constitutionallyPermissible
    (a : Section231SignatureAssessment) : Prop :=
  a.executiveSection231PowerExercised ∧
  a.constitutionalAndInternationalObligationsConsidered ∧
  ¬ (a.preExistingAccessToJusticeRight ∧
    a.constitutionAndBindingTreatyRemainInForce ∧
    a.signatureUnderminesThatRight)

/-- Section 231(1) does not authorise a signature that undermines an
existing access-to-justice right while the constitutional and treaty
protections securing it remain in force. -/
theorem section231_no_signature_undermining_existing_access_right
    (a : Section231SignatureAssessment)
    (hRight : a.preExistingAccessToJusticeRight)
    (hFramework : a.constitutionAndBindingTreatyRemainInForce)
    (hUndermines : a.signatureUnderminesThatRight) :
    ¬ a.constitutionallyPermissible := by
  intro hPermissible
  exact hPermissible.2.2 ⟨hRight, hFramework, hUndermines⟩

/-- Executive authority to negotiate and sign does not displace the
requirement to consider the Constitution and relevant international
obligations when exercising that authority. -/
theorem section231_signature_requires_constitutional_and_international_consideration
    (a : Section231SignatureAssessment)
    (hNotConsidered : ¬ a.constitutionalAndInternationalObligationsConsidered) :
    ¬ a.constitutionallyPermissible := by
  intro hPermissible
  exact hNotConsidered hPermissible.2.1


/-- Section 235: recognition of community self-determination is not an
automatic territorial-autonomy entitlement. Any recognised form must remain
within the national self-determination framework and be determined by
national legislation. The Justice amendments page records the Twenty-Fifth
Amendment Bill (B37-2026), proposing repeal of section 235, as a Bill
introduced on 2 December 2026, not as an enacted amendment. -/
structure CommunitySelfDetermination where
  wholePeopleSelfDeterminationAsManifestedInConstitution : Prop
  recognitionOfCommunitySelfDeterminationAsNotionOfRight : Prop
  communitySharesCommonCulturalAndLanguageHeritage : Prop
  recognitionWithinFrameworkOfNationalSelfDetermination : Prop
  territorialOrOtherFormDeterminedByNationalLegislation : Prop

def CommunitySelfDetermination.recognisable
    (s : CommunitySelfDetermination) : Prop :=
  s.wholePeopleSelfDeterminationAsManifestedInConstitution ∧
  s.recognitionOfCommunitySelfDeterminationAsNotionOfRight ∧
  s.communitySharesCommonCulturalAndLanguageHeritage ∧
  s.recognitionWithinFrameworkOfNationalSelfDetermination ∧
  s.territorialOrOtherFormDeterminedByNationalLegislation

theorem section235_recognition_retains_whole_people_framework_and_legislative_determination
    (s : CommunitySelfDetermination)
    (h : s.recognisable) :
    s.wholePeopleSelfDeterminationAsManifestedInConstitution ∧
    s.recognitionOfCommunitySelfDeterminationAsNotionOfRight ∧
    s.communitySharesCommonCulturalAndLanguageHeritage ∧
    s.recognitionWithinFrameworkOfNationalSelfDetermination ∧
    s.territorialOrOtherFormDeterminedByNationalLegislation := h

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
  executiveOrganOfStateInAnySphere : Prop
  powerOrFunctionConferredByLegislation : Prop
  delegationConsistentWithEnablingLegislation : Prop
  exerciseOnBehalfOfAnotherExecutiveOrgan : Prop

def ExecutiveAgencyOrDelegation.authorised
    (a : ExecutiveAgencyOrDelegation) : Prop :=
  a.executiveOrganOfStateInAnySphere ∧
  ((a.powerOrFunctionConferredByLegislation ∧
    a.delegationConsistentWithEnablingLegislation) ∨
   a.exerciseOnBehalfOfAnotherExecutiveOrgan)

theorem section238_authorised_route_requires_executive_organ_in_a_sphere
    (a : ExecutiveAgencyOrDelegation)
    (h : a.authorised) :
    a.executiveOrganOfStateInAnySphere := h.1

/-- Section 239's organ-of-state definition excludes courts and judicial
officers from the residual public-power limb. -/
structure OrganOfStateClassification where
  contextIndicatesOtherwise : Prop
  isDepartmentOrAdministrationInAnySphere : Prop
  isOtherFunctionaryOrInstitution : Prop
  exercisesConstitutionalOrProvincialConstitutionalFunction : Prop
  exercisesPublicPowerOrFunctionUnderLegislation : Prop
  isCourtOrJudicialOfficer : Prop

def OrganOfStateClassification.isOrganOfState
    (o : OrganOfStateClassification) : Prop :=
  ¬ o.contextIndicatesOtherwise ∧
  (o.isDepartmentOrAdministrationInAnySphere ∨
  (o.isOtherFunctionaryOrInstitution ∧
    (o.exercisesConstitutionalOrProvincialConstitutionalFunction ∨
     o.exercisesPublicPowerOrFunctionUnderLegislation) ∧
    ¬ o.isCourtOrJudicialOfficer))

theorem section239_context_exception_excludes_organ_definition
    (o : OrganOfStateClassification)
    (hContext : o.contextIndicatesOtherwise) :
    ¬ o.isOrganOfState := by
  intro hOrgan
  exact False.elim (hOrgan.1 hContext)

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

inductive FinancialCommencementSection where
  | section213
  | section214
  | section215
  | section216
  | section218
  | section226
  | section227
  | section228
  | section229
  | section230
  deriving DecidableEq, Repr

def financialCommencementSections : List FinancialCommencementSection :=
  [ .section213, .section214, .section215, .section216, .section218
  , .section226, .section227, .section228, .section229, .section230 ]

theorem section243_five_commencement_covers_ten_financial_sections :
    financialCommencementSections.length = 10 := by rfl

structure ConstitutionalCommencement where
  presidentialProclamation : Prop
  commencementAsSoonAsPossible : Prop
  contextIndicatesOtherwise : Prop
  commencementNoLaterThanFirstJuly1997 : Prop
  presidentMaySetDifferentEarlierDatesForDifferentProvisions : Prop
  provisionSpecificCommencementDatesPermitted : Prop
  provisionReferencesUseThatProvisionCommencementDate : Prop
  corresponding1993ProvisionRepealedOnSameDate : Prop
  financialSectionsCommencedFirstJanuary1998 : Prop
  financialLegislationMayBeEnactedBeforeCommencement : Prop
  corresponding1993ProvisionsRemainUntilFinancialCommencement : Prop

def ConstitutionalCommencement.compliant
    (c : ConstitutionalCommencement) : Prop :=
  c.presidentialProclamation ∧
  c.commencementAsSoonAsPossible ∧
  c.commencementNoLaterThanFirstJuly1997 ∧
  c.presidentMaySetDifferentEarlierDatesForDifferentProvisions ∧
  c.provisionSpecificCommencementDatesPermitted ∧
  (¬ c.contextIndicatesOtherwise →
    c.provisionReferencesUseThatProvisionCommencementDate) ∧
  c.corresponding1993ProvisionRepealedOnSameDate ∧
  c.financialSectionsCommencedFirstJanuary1998 ∧
  c.financialLegislationMayBeEnactedBeforeCommencement ∧
  c.corresponding1993ProvisionsRemainUntilFinancialCommencement

theorem section243_context_exception_suspends_default_commencement_reference
    (c : ConstitutionalCommencement)
    (hContext : c.contextIndicatesOtherwise) :
    (¬ c.contextIndicatesOtherwise →
      c.provisionReferencesUseThatProvisionCommencementDate) := by
  intro hNotContext
  exact False.elim (hNotContext hContext)

/-- Section 234: Parliament may enact Charters of Rights consistent with
the Constitution to amplify the culture of democracy and human rights. -/
structure CharterOfRights where
  enactedByParliament : Prop
  consistentWithConstitution : Prop
  amplifiesCultureOfDemocracyAndHumanRights : Prop

/-- Section 234 authorises Parliament to adopt Charters of Rights
consistent with the Constitution. Deepening the culture of democracy is the
stated constitutional purpose, not an additional factual validity test. -/
def CharterOfRights.valid (c : CharterOfRights) : Prop :=
  c.enactedByParliament ∧ c.consistentWithConstitution

theorem charter_validity_requires_enactment_and_consistency_only
    (c : CharterOfRights)
    (hEnacted : c.enactedByParliament)
    (hConsistent : c.consistentWithConstitution) :
    c.valid := by
  exact ⟨hEnacted, hConsistent⟩

/-- Section 239: national and provincial legislation each include their
respective subordinate legislation and qualifying pre-commencement law. -/
structure LegislationClassification where
  contextIndicatesOtherwise : Prop
  subordinateLegislationMadeUnderParliamentaryAct : Prop
  preCommencementLawAdministeredByNationalGovernment : Prop
  subordinateLegislationMadeUnderProvincialAct : Prop
  preCommencementLawAdministeredByProvincialGovernment : Prop

def LegislationClassification.nationalLegislation
    (l : LegislationClassification) : Prop :=
  ¬ l.contextIndicatesOtherwise ∧
    (l.subordinateLegislationMadeUnderParliamentaryAct ∨
     l.preCommencementLawAdministeredByNationalGovernment)

def LegislationClassification.provincialLegislation
    (l : LegislationClassification) : Prop :=
  ¬ l.contextIndicatesOtherwise ∧
    (l.subordinateLegislationMadeUnderProvincialAct ∨
     l.preCommencementLawAdministeredByProvincialGovernment)

theorem section239_context_exception_excludes_national_legislation_definition
    (l : LegislationClassification)
    (hContext : l.contextIndicatesOtherwise) :
    ¬ l.nationalLegislation := by
  intro hNational
  exact False.elim (hNational.1 hContext)

theorem section239_context_exception_excludes_provincial_legislation_definition
    (l : LegislationClassification)
    (hContext : l.contextIndicatesOtherwise) :
    ¬ l.provincialLegislation := by
  intro hProvincial
  exact False.elim (hProvincial.1 hContext)

end SouthAfricaConstitution.GeneralProvisions
