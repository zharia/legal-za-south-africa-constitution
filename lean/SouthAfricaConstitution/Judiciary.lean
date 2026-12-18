import Lean

/-!
# Chapter 8: Courts and Administration of Justice

This module captures judicial independence, the court hierarchy, principal
jurisdictional boundaries, constitutional remedies, judicial appointments and
the prosecuting authority.
-/

namespace SouthAfricaConstitution.Judiciary

/-- Section 165: judicial authority, independence and binding force of orders. -/
structure JudicialAuthority where
  vestedInCourts : Prop
  courtsIndependent : Prop
  subjectOnlyToConstitutionAndLaw : Prop
  appliesLawImpartiallyWithoutFearFavourOrPrejudice : Prop
  noInterferenceWithCourtFunctioning : Prop
  stateAssistsAndProtectsJudicialIndependence : Prop
  courtOrdersBindPersonsAndOrgansToWhichTheyApply : Prop
  chiefJusticeHeadsJudiciaryAndMonitorsNorms : Prop

def JudicialAuthority.compliant (j : JudicialAuthority) : Prop :=
  j.vestedInCourts ∧ j.courtsIndependent ∧
  j.subjectOnlyToConstitutionAndLaw ∧
  j.appliesLawImpartiallyWithoutFearFavourOrPrejudice ∧
  j.noInterferenceWithCourtFunctioning ∧
  j.stateAssistsAndProtectsJudicialIndependence ∧
  j.courtOrdersBindPersonsAndOrgansToWhichTheyApply ∧
  j.chiefJusticeHeadsJudiciaryAndMonitorsNorms

inductive Court where
  | constitutionalCourt
  | supremeCourtOfAppeal
  | highCourtOfSouthAfrica
  | magistratesCourt
  | otherStatutoryOrRecognisedCourt
  deriving DecidableEq, Repr

def constitutionallyRecognisedCourtTypes : List Court :=
  [ .constitutionalCourt, .supremeCourtOfAppeal, .highCourtOfSouthAfrica
  , .magistratesCourt, .otherStatutoryOrRecognisedCourt ]

theorem section166_has_five_court_classes :
    constitutionallyRecognisedCourtTypes.length = 5 := by rfl

/-- Section 167: the Constitutional Court has eleven judges and a minimum
hearing panel of eight. -/
structure ConstitutionalCourtComposition where
  chiefJusticeCount : Nat
  deputyChiefJusticeCount : Nat
  otherJudgesCount : Nat
  judgesHearingMatter : Nat

def ConstitutionalCourtComposition.valid
    (c : ConstitutionalCourtComposition) : Prop :=
  c.chiefJusticeCount = 1 ∧ c.deputyChiefJusticeCount = 1 ∧
  c.otherJudgesCount = 9 ∧
  c.judgesHearingMatter ≥ 8 ∧
  c.judgesHearingMatter ≤
    c.chiefJusticeCount + c.deputyChiefJusticeCount + c.otherJudgesCount

/-- The Constitutional Court is the highest court; it decides constitutional
matters and other matters meeting the constitutional leave threshold. -/
structure ConstitutionalCourtJurisdiction where
  highestCourt : Prop
  constitutionalMatter : Prop
  nonConstitutionalMatter : Prop
  leaveToAppealGranted : Prop
  arguablePointOfLawOfGeneralPublicImportance : Prop
  finalDecisionOnOwnJurisdiction : Prop

def ConstitutionalCourtJurisdiction.withinPower
    (j : ConstitutionalCourtJurisdiction) : Prop :=
  j.highestCourt ∧ j.finalDecisionOnOwnJurisdiction ∧
  (j.constitutionalMatter ∨
    (j.nonConstitutionalMatter ∧ j.leaveToAppealGranted ∧
      j.arguablePointOfLawOfGeneralPublicImportance))

/-- Section 168: the Supreme Court of Appeal's ordinary jurisdiction is
appellate, subject to statutory exceptions and referrals. -/
structure SupremeCourtOfAppealJurisdiction where
  matterArisesFromHighCourtOrSimilarStatusCourt : Prop
  labourOrCompetitionExceptionApplies : Prop
  appealOrConnectedIssueOrStatutoryReferral : Prop

def SupremeCourtOfAppealJurisdiction.withinPower
    (j : SupremeCourtOfAppealJurisdiction) : Prop :=
  j.matterArisesFromHighCourtOrSimilarStatusCourt ∧
  ¬ j.labourOrCompetitionExceptionApplies ∧
  j.appealOrConnectedIssueOrStatutoryReferral

/-- Section 169: High Court jurisdiction, subject to Constitutional Court
direct jurisdiction and statutory allocation to a similar-status court. -/
structure HighCourtJurisdiction where
  constitutionalMatter : Prop
  constitutionalCourtHasAgreedToHearDirectly : Prop
  assignedToSimilarStatusCourtByAct : Prop
  otherMatterNotAssignedElsewhere : Prop

def HighCourtJurisdiction.withinPower
    (j : HighCourtJurisdiction) : Prop :=
  (j.constitutionalMatter →
    ¬ j.constitutionalCourtHasAgreedToHearDirectly ∧
    ¬ j.assignedToSimilarStatusCourtByAct) ∧
  (¬ j.constitutionalMatter → j.otherMatterNotAssignedElsewhere)

/-- Section 170: lower-status courts cannot determine the constitutional
validity of legislation or conduct of the President. -/
structure LowerCourtJurisdiction where
  courtBelowHighCourtStatus : Prop
  matterAssignedByAct : Prop
  enquiresIntoConstitutionalityOfLegislation : Prop
  rulesOnConstitutionalityOfPresidentialConduct : Prop

def LowerCourtJurisdiction.withinPower
    (j : LowerCourtJurisdiction) : Prop :=
  j.matterAssignedByAct ∧
  (¬ j.courtBelowHighCourtStatus ∨
    (j.courtBelowHighCourtStatus ∧
      ¬ j.enquiresIntoConstitutionalityOfLegislation ∧
      ¬ j.rulesOnConstitutionalityOfPresidentialConduct))

/-- Section 172: constitutional invalidity is mandatory to the extent of
inconsistency; just-and-equitable remedial orders are discretionary. -/
structure ConstitutionalMatterRemedy where
  lawOrConductInconsistentWithConstitution : Prop
  declaredInvalidToExtentOfInconsistency : Prop
  justAndEquitableOrderMade : Prop
  retrospectiveEffectLimited : Prop
  declarationSuspendedOnConditionsAndForPeriod : Prop

def ConstitutionalMatterRemedy.compliant
    (r : ConstitutionalMatterRemedy) : Prop :=
  (r.lawOrConductInconsistentWithConstitution →
    r.declaredInvalidToExtentOfInconsistency)

/-- Certain constitutional invalidity orders require Constitutional Court
confirmation before they have force. -/
structure ConstitutionalInvalidityConfirmation where
  orderBySupremeCourtOfAppealOrHighCourtOrSimilarStatus : Prop
  orderDeclaresNationalOrProvincialActOrPresidentialConductInvalid : Prop
  confirmedByConstitutionalCourt : Prop

def ConstitutionalInvalidityConfirmation.hasForce
    (c : ConstitutionalInvalidityConfirmation) : Prop :=
  (c.orderBySupremeCourtOfAppealOrHighCourtOrSimilarStatus ∧
    c.orderDeclaresNationalOrProvincialActOrPresidentialConductInvalid) →
    c.confirmedByConstitutionalCourt

/-- Section 174: judicial appointments require appropriately qualified and
fit persons and the constitutionally specified Judicial Service Commission
advice/consultation route. -/
structure JudicialAppointment where
  candidateFitAndProper : Prop
  appropriatelyQualified : Prop
  appointmentByPresident : Prop
  adviceOrConsultationOfJudicialServiceCommissionSatisfied : Prop

def JudicialAppointment.valid (a : JudicialAppointment) : Prop :=
  a.candidateFitAndProper ∧ a.appropriatelyQualified ∧
  a.appointmentByPresident ∧
  a.adviceOrConsultationOfJudicialServiceCommissionSatisfied

/-- Section 176: Constitutional Court judicial tenure and protection against
reduction of judicial remuneration. -/
structure ConstitutionalJudgeTerm where
  yearsInOffice : Nat
  ageAtEnd : Nat
  nonRenewableTerm : Prop
  termExtensionAuthorisedByAct : Prop
  judicialRemunerationNotReduced : Prop

def ConstitutionalJudgeTerm.valid (t : ConstitutionalJudgeTerm) : Prop :=
  ((t.yearsInOffice ≤ 12 ∧ t.ageAtEnd ≤ 70) ∨
    t.termExtensionAuthorisedByAct) ∧
  t.nonRenewableTerm ∧ t.judicialRemunerationNotReduced

/-- Section 179: a single national prosecuting authority, with statutory
structure and constitutionally required prosecutorial independence. -/
structure NationalProsecutingAuthority where
  singleNationalAuthority : Prop
  establishedByNationalLegislation : Prop
  nationalDirectorHeadsAuthority : Prop
  nationalDirectorAppointedByPresident : Prop
  directorsAndProsecutorsProvidedByAct : Prop
  mayInstituteCriminalProceedingsForState : Prop
  actsWithoutFearFavourOrPrejudice : Prop
  justiceMinisterHasFinalResponsibility : Prop

def NationalProsecutingAuthority.compliant
    (p : NationalProsecutingAuthority) : Prop :=
  p.singleNationalAuthority ∧ p.establishedByNationalLegislation ∧
  p.nationalDirectorHeadsAuthority ∧ p.nationalDirectorAppointedByPresident ∧
  p.directorsAndProsecutorsProvidedByAct ∧
  p.mayInstituteCriminalProceedingsForState ∧
  p.actsWithoutFearFavourOrPrejudice ∧ p.justiceMinisterHasFinalResponsibility

/-- Section 179(5): prosecution policy, directives and review powers of the
National Director are separately recorded. -/
structure NationalDirectorProsecutionPowers where
  policyDeterminedWithJusticeMinisterConcurrence : Prop
  directorsConsultedOnPolicy : Prop
  policyDirectivesIssued : Prop
  mayInterveneWhenDirectivesNotCompliedWith : Prop
  mayReviewDecisionAfterConsultationAndRepresentations : Prop

def NationalDirectorProsecutionPowers.valid
    (p : NationalDirectorProsecutionPowers) : Prop :=
  p.policyDeterminedWithJusticeMinisterConcurrence ∧
  p.directorsConsultedOnPolicy ∧ p.policyDirectivesIssued

end SouthAfricaConstitution.Judiciary
