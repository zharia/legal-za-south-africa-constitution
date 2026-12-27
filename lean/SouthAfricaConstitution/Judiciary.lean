import Lean
import SouthAfricaConstitution.Schedules

/-!
# Chapter 8: Courts and Administration of Justice

This module captures judicial independence, the court hierarchy, principal
jurisdictional boundaries, constitutional remedies, judicial appointments and
the prosecuting authority.
-/

namespace SouthAfricaConstitution.Judiciary

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Competence`, `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. Section 165: judicial authority, independence and binding force of orders. -/
structure JudicialAuthority where
  vestedInCourts : Prop
  courtsIndependent : Prop
  subjectOnlyToConstitutionAndLaw : Prop
  appliesLawImpartiallyWithoutFearFavourOrPrejudice : Prop
  noPersonMayInterfereWithCourtFunctioning : Prop
  noOrganOfStateMayInterfereWithCourtFunctioning : Prop
  organsOfStateUseLegislativeMeasuresToAssistAndProtectCourts : Prop
  organsOfStateUseOtherMeasuresToAssistAndProtectCourts : Prop
  measuresEnsureJudicialIndependence : Prop
  measuresEnsureJudicialImpartiality : Prop
  measuresEnsureJudicialDignity : Prop
  measuresEnsureJudicialAccessibility : Prop
  measuresEnsureJudicialEffectiveness : Prop
  courtOrdersBindAllPersonsToWhomTheyApply : Prop
  courtOrdersBindAllOrgansOfStateToWhichTheyApply : Prop
  chiefJusticeIsHeadOfJudiciary : Prop
  chiefJusticeResponsibleForEstablishmentOfNormsAndStandards : Prop
  chiefJusticeResponsibleForMonitoringNormsAndStandards : Prop
  normsAndStandardsCoverJudicialFunctionsOfAllCourts : Prop

def JudicialAuthority.compliant (j : JudicialAuthority) : Prop :=
  j.vestedInCourts ∧
  j.courtsIndependent ∧
  j.subjectOnlyToConstitutionAndLaw ∧
  j.appliesLawImpartiallyWithoutFearFavourOrPrejudice ∧
  j.noPersonMayInterfereWithCourtFunctioning ∧
  j.noOrganOfStateMayInterfereWithCourtFunctioning ∧
  j.organsOfStateUseLegislativeMeasuresToAssistAndProtectCourts ∧
  j.organsOfStateUseOtherMeasuresToAssistAndProtectCourts ∧
  j.measuresEnsureJudicialIndependence ∧
  j.measuresEnsureJudicialImpartiality ∧
  j.measuresEnsureJudicialDignity ∧
  j.measuresEnsureJudicialAccessibility ∧
  j.measuresEnsureJudicialEffectiveness ∧
  j.courtOrdersBindAllPersonsToWhomTheyApply ∧
  j.courtOrdersBindAllOrgansOfStateToWhichTheyApply ∧
  j.chiefJusticeIsHeadOfJudiciary ∧
  j.chiefJusticeResponsibleForEstablishmentOfNormsAndStandards ∧
  j.chiefJusticeResponsibleForMonitoringNormsAndStandards ∧
  j.normsAndStandardsCoverJudicialFunctionsOfAllCourts

/-- Ontology: `ZA-CONST:Institution`. -/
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

/-- Each separately named court in section 166(1)(a)–(e) is represented
as a member of the constitutional court-category list. -/
theorem section166_constitutional_court_is_enumerated :
    Court.constitutionalCourt ∈ constitutionallyRecognisedCourtTypes := by
  simp [constitutionallyRecognisedCourtTypes]

theorem section166_supreme_court_of_appeal_is_enumerated :
    Court.supremeCourtOfAppeal ∈ constitutionallyRecognisedCourtTypes := by
  simp [constitutionallyRecognisedCourtTypes]

theorem section166_high_court_of_south_africa_is_enumerated :
    Court.highCourtOfSouthAfrica ∈ constitutionallyRecognisedCourtTypes := by
  simp [constitutionallyRecognisedCourtTypes]

theorem section166_magistrates_courts_are_enumerated :
    Court.magistratesCourt ∈ constitutionallyRecognisedCourtTypes := by
  simp [constitutionallyRecognisedCourtTypes]

theorem section166_other_statutory_or_recognised_courts_are_enumerated :
    Court.otherStatutoryOrRecognisedCourt ∈ constitutionallyRecognisedCourtTypes := by
  simp [constitutionallyRecognisedCourtTypes]

/-- The list contains no court category beyond the five named in
section 166(1)(a)–(e). -/
theorem section166_court_category_list_is_exact (c : Court) :
    c ∈ constitutionallyRecognisedCourtTypes ↔
      c = .constitutionalCourt ∨
      c = .supremeCourtOfAppeal ∨
      c = .highCourtOfSouthAfrica ∨
      c = .magistratesCourt ∨
      c = .otherStatutoryOrRecognisedCourt := by
  cases c <;> simp [constitutionallyRecognisedCourtTypes]

/-- Section 166(1)(c): a high court of appeal is a distinct statutory
possibility within the third enumerated court category. It must be
established by an Act of Parliament and hear appeals from a court of status
similar to the High Court of South Africa. -/
structure Section166HighCourtOfAppeal where
  establishedByActOfParliament : Prop
  hearsAppealsFromCourtOfSimilarStatusToHighCourt : Prop

def Section166HighCourtOfAppeal.withinConstitutionalCategory
    (c : Section166HighCourtOfAppeal) : Prop :=
  c.establishedByActOfParliament ∧
  c.hearsAppealsFromCourtOfSimilarStatusToHighCourt

theorem section166_high_court_of_appeal_requires_act_and_qualifying_appeals
    (c : Section166HighCourtOfAppeal)
    (h : c.withinConstitutionalCategory) :
    c.establishedByActOfParliament ∧
      c.hearsAppealsFromCourtOfSimilarStatusToHighCourt := h

def section166_valid_high_court_of_appeal : Section166HighCourtOfAppeal where
  establishedByActOfParliament := True
  hearsAppealsFromCourtOfSimilarStatusToHighCourt := True

theorem section166_valid_high_court_of_appeal_satisfies_category :
    section166_valid_high_court_of_appeal.withinConstitutionalCategory := by
  simp [Section166HighCourtOfAppeal.withinConstitutionalCategory,
    section166_valid_high_court_of_appeal]

def section166_high_court_of_appeal_without_qualifying_source :
    Section166HighCourtOfAppeal where
  establishedByActOfParliament := True
  hearsAppealsFromCourtOfSimilarStatusToHighCourt := False

theorem section166_high_court_of_appeal_without_qualifying_source_is_invalid :
    ¬ section166_high_court_of_appeal_without_qualifying_source.withinConstitutionalCategory := by
  simp [Section166HighCourtOfAppeal.withinConstitutionalCategory,
    section166_high_court_of_appeal_without_qualifying_source]

/-- A high court of appeal without establishment by an Act of Parliament
is outside section 166(1)(c), even if its appellate subject is otherwise
qualifying. -/
def section166_high_court_of_appeal_without_act : Section166HighCourtOfAppeal where
  establishedByActOfParliament := False
  hearsAppealsFromCourtOfSimilarStatusToHighCourt := True

theorem section166_high_court_of_appeal_without_act_is_invalid :
    ¬ section166_high_court_of_appeal_without_act.withinConstitutionalCategory := by
  simp [Section166HighCourtOfAppeal.withinConstitutionalCategory,
    section166_high_court_of_appeal_without_act]

/-- Section 166(1)(e): any other court must be established or recognised
under an Act of Parliament. Similar-status courts are expressly included,
but similarity to a High Court or Magistrates' Court is not imposed as a
condition on every other statutory court. -/
structure Section166OtherCourt where
  establishedByActOfParliament : Prop
  recognisedByActOfParliament : Prop
  hasStatusSimilarToHighCourt : Prop
  hasStatusSimilarToMagistratesCourt : Prop

def Section166OtherCourt.withinConstitutionalCategory
    (c : Section166OtherCourt) : Prop :=
  c.establishedByActOfParliament ∨ c.recognisedByActOfParliament

theorem section166_other_court_requires_act_establishment_or_recognition
    (c : Section166OtherCourt)
    (h : c.withinConstitutionalCategory) :
    c.establishedByActOfParliament ∨ c.recognisedByActOfParliament := h

/-- Establishment under an Act is independently sufficient for the
residual category; similar status is not an additional condition. -/
def section166_other_similar_status_court_is_included :
    Section166OtherCourt where
  establishedByActOfParliament := False
  recognisedByActOfParliament := True
  hasStatusSimilarToHighCourt := True
  hasStatusSimilarToMagistratesCourt := False

theorem section166_similar_status_other_court_is_permitted :
    section166_other_similar_status_court_is_included.withinConstitutionalCategory := by
  simp [Section166OtherCourt.withinConstitutionalCategory,
    section166_other_similar_status_court_is_included]

/-- A statutory residual court need not have similar status to either
named court category. -/
def section166_other_statutory_court_need_not_have_similar_status :
    Section166OtherCourt where
  establishedByActOfParliament := True
  recognisedByActOfParliament := False
  hasStatusSimilarToHighCourt := False
  hasStatusSimilarToMagistratesCourt := False

theorem section166_other_court_similarity_is_not_a_universal_condition :
    section166_other_statutory_court_need_not_have_similar_status.withinConstitutionalCategory ∧
      ¬ section166_other_statutory_court_need_not_have_similar_status.hasStatusSimilarToHighCourt ∧
      ¬ section166_other_statutory_court_need_not_have_similar_status.hasStatusSimilarToMagistratesCourt := by
  simp [Section166OtherCourt.withinConstitutionalCategory,
    section166_other_statutory_court_need_not_have_similar_status]

/-- Establishment by Act is a sufficient route even without recognition. -/
def section166_other_court_established_by_act_only : Section166OtherCourt where
  establishedByActOfParliament := True
  recognisedByActOfParliament := False
  hasStatusSimilarToHighCourt := False
  hasStatusSimilarToMagistratesCourt := False

theorem section166_other_court_establishment_route_is_sufficient :
    section166_other_court_established_by_act_only.withinConstitutionalCategory := by
  simp [Section166OtherCourt.withinConstitutionalCategory,
    section166_other_court_established_by_act_only]

/-- Recognition under Act is independently sufficient without a separate
establishment predicate. -/
def section166_other_court_recognised_by_act_only : Section166OtherCourt where
  establishedByActOfParliament := False
  recognisedByActOfParliament := True
  hasStatusSimilarToHighCourt := False
  hasStatusSimilarToMagistratesCourt := False

theorem section166_other_court_recognition_route_is_sufficient :
    section166_other_court_recognised_by_act_only.withinConstitutionalCategory := by
  simp [Section166OtherCourt.withinConstitutionalCategory,
    section166_other_court_recognised_by_act_only]

/-- The residual category excludes a body that is neither established nor
recognised under an Act of Parliament. -/
def section166_other_court_without_act_basis : Section166OtherCourt where
  establishedByActOfParliament := False
  recognisedByActOfParliament := False
  hasStatusSimilarToHighCourt := True
  hasStatusSimilarToMagistratesCourt := True

theorem section166_other_court_without_act_basis_is_invalid :
    ¬ section166_other_court_without_act_basis.withinConstitutionalCategory := by
  simp [Section166OtherCourt.withinConstitutionalCategory,
    section166_other_court_without_act_basis]

/-- The express similar-status inclusion covers a court similar to the
Magistrates' Courts as well as one similar to the High Court. -/
def section166_other_magistrates_similar_court_is_included :
    Section166OtherCourt where
  establishedByActOfParliament := False
  recognisedByActOfParliament := True
  hasStatusSimilarToHighCourt := False
  hasStatusSimilarToMagistratesCourt := True

theorem section166_similar_to_magistrates_court_is_included :
    section166_other_magistrates_similar_court_is_included.withinConstitutionalCategory ∧
      section166_other_magistrates_similar_court_is_included.hasStatusSimilarToMagistratesCourt := by
  simp [Section166OtherCourt.withinConstitutionalCategory,
    section166_other_magistrates_similar_court_is_included]

/-- The express similar-status inclusion separately covers a court
similar to the High Court of South Africa. -/
def section166_other_high_court_similar_court_is_included :
    Section166OtherCourt where
  establishedByActOfParliament := False
  recognisedByActOfParliament := True
  hasStatusSimilarToHighCourt := True
  hasStatusSimilarToMagistratesCourt := False

theorem section166_similar_to_high_court_is_included :
    section166_other_high_court_similar_court_is_included.withinConstitutionalCategory ∧
      section166_other_high_court_similar_court_is_included.hasStatusSimilarToHighCourt := by
  simp [Section166OtherCourt.withinConstitutionalCategory,
    section166_other_high_court_similar_court_is_included]

/-- Ontology: `ZA-CONST:Institution`. Section 167: the Constitutional Court has eleven judges and a minimum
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

/-- Section 167(1)–(2) do not contain the separate four-prior-judges
qualification. That requirement is modelled under section 174(5). -/
def section167_valid_eight_judge_panel : ConstitutionalCourtComposition where
  chiefJusticeCount := 1
  deputyChiefJusticeCount := 1
  otherJudgesCount := 9
  judgesHearingMatter := 8

theorem section167_eight_judge_panel_is_valid :
    section167_valid_eight_judge_panel.valid := by
  simp [ConstitutionalCourtComposition.valid, section167_valid_eight_judge_panel]

def section167_seven_judge_panel : ConstitutionalCourtComposition where
  chiefJusticeCount := 1
  deputyChiefJusticeCount := 1
  otherJudgesCount := 9
  judgesHearingMatter := 7

theorem section167_seven_judge_panel_is_invalid :
    ¬ section167_seven_judge_panel.valid := by
  simp [ConstitutionalCourtComposition.valid, section167_seven_judge_panel]

/-- Ontology: `ZA-CONST:Competence` and `ZA-CONST:Power`. The Constitutional Court is the highest court; it decides constitutional
matters and other matters meeting the constitutional leave threshold. -/
structure ConstitutionalCourtJurisdiction where
  highestCourt : Prop
  constitutionalMatter : Prop
  nonConstitutionalMatter : Prop
  leaveGrantedByConstitutionalCourt : Prop
  arguablePointOfLawOfGeneralPublicImportance : Prop
  oughtToBeConsideredByConstitutionalCourt : Prop
  finalDecisionOnOwnJurisdiction : Prop

def ConstitutionalCourtJurisdiction.withinPower
    (j : ConstitutionalCourtJurisdiction) : Prop :=
  j.highestCourt ∧ j.finalDecisionOnOwnJurisdiction ∧
  (j.constitutionalMatter ∨
    (j.nonConstitutionalMatter ∧ ¬ j.constitutionalMatter ∧
      j.leaveGrantedByConstitutionalCourt ∧
      j.arguablePointOfLawOfGeneralPublicImportance ∧
      j.oughtToBeConsideredByConstitutionalCourt))

/-- Section 167(4)–(6): exclusive jurisdiction, final decisions on the
specified constitutional questions, and mandatory direct-access/direct-appeal
routes with case-specific interests-of-justice and leave conditions. -/
structure ConstitutionalCourtExclusiveJurisdiction where
  onlyConstitutionalCourtMayExerciseListedPowers : Prop
  decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes : Prop
  decidesBillsOnlyUnderSections79Or121 : Prop
  decidesApplicationsUnderSections80Or122 : Prop
  decidesConstitutionalAmendmentValidity : Prop
  decidesParliamentOrPresidentConstitutionalFailure : Prop
  certifiesProvincialConstitutionsUnderSection144 : Prop
  finalDecisionOnActsOfParliamentConstitutionality : Prop
  finalDecisionOnProvincialActsConstitutionality : Prop
  finalDecisionOnPresidentialConductConstitutionality : Prop
  nationalLegislationOrCourtRulesAllowDirectAccess : Prop
  nationalLegislationOrCourtRulesAllowDirectAppeal : Prop
  directAccessOccurs : Prop
  directAppealOccurs : Prop
  directAccessIsInInterestsOfJustice : Prop
  directAppealIsInInterestsOfJustice : Prop
  leaveGrantedByConstitutionalCourt : Prop

def ConstitutionalCourtExclusiveJurisdiction.valid
    (j : ConstitutionalCourtExclusiveJurisdiction) : Prop :=
  j.onlyConstitutionalCourtMayExerciseListedPowers ∧
  j.decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes ∧
  j.decidesBillsOnlyUnderSections79Or121 ∧
  j.decidesApplicationsUnderSections80Or122 ∧
  j.decidesConstitutionalAmendmentValidity ∧
  j.decidesParliamentOrPresidentConstitutionalFailure ∧
  j.certifiesProvincialConstitutionsUnderSection144 ∧
  j.finalDecisionOnActsOfParliamentConstitutionality ∧
  j.finalDecisionOnProvincialActsConstitutionality ∧
  j.finalDecisionOnPresidentialConductConstitutionality ∧
  j.nationalLegislationOrCourtRulesAllowDirectAccess ∧
  j.nationalLegislationOrCourtRulesAllowDirectAppeal ∧
  (j.directAccessOccurs →
    j.directAccessIsInInterestsOfJustice ∧
      j.leaveGrantedByConstitutionalCourt) ∧
  (j.directAppealOccurs →
    j.directAppealIsInInterestsOfJustice ∧
      j.leaveGrantedByConstitutionalCourt)

/-- Section 167(7): "includes" creates a minimum inclusive definition,
not an exhaustive biconditional. -/
structure ConstitutionalMatterDefinition where
  issueInvolvesInterpretation : Prop
  issueInvolvesProtection : Prop
  issueInvolvesEnforcement : Prop
  isConstitutionalMatter : Prop

def ConstitutionalMatterDefinition.includes
    (m : ConstitutionalMatterDefinition) : Prop :=
  (m.issueInvolvesInterpretation ∨
    m.issueInvolvesProtection ∨
    m.issueInvolvesEnforcement) → m.isConstitutionalMatter

/-- Section 167(5): confirmation by the Constitutional Court is required
before any invalidity order from one of the three specified superior-court
sources has force. -/
structure ConstitutionalInvalidityConfirmation where
  orderBySupremeCourtOfAppeal : Prop
  orderByHighCourtOfSouthAfrica : Prop
  orderByCourtOfSimilarStatus : Prop
  confirmedByConstitutionalCourt : Prop

def ConstitutionalInvalidityConfirmation.hasForce
    (c : ConstitutionalInvalidityConfirmation) : Prop :=
  (c.orderBySupremeCourtOfAppeal ∨
    c.orderByHighCourtOfSouthAfrica ∨
    c.orderByCourtOfSimilarStatus) →
    c.confirmedByConstitutionalCourt

/-- Section 168(3): the SCA's appellate route is tied to appeals from
the High Court or a similar-status court. Labour/competition matters are
excluded only to the extent determined by an Act. Connected issues remain
tied to an appeal; the separate referred-matter route depends on statutory
circumstances and need not originate in a High Court appeal. -/
structure SupremeCourtOfAppealJurisdiction where
  matterIsAppeal : Prop
  appealArisesFromHighCourtOrSimilarStatusCourt : Prop
  matterIsLabourOrCompetition : Prop
  ActExcludesLabourOrCompetitionMatter : Prop
  matterIsIssueConnectedWithAppeal : Prop
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt : Prop
  connectedAppealExcludedByAct : Prop
  matterIsOtherMatterReferredByAct : Prop
  referralCircumstancesDefinedByAct : Prop

def SupremeCourtOfAppealJurisdiction.withinPower
    (j : SupremeCourtOfAppealJurisdiction) : Prop :=
  (j.matterIsAppeal →
    j.appealArisesFromHighCourtOrSimilarStatusCourt ∧
    ¬ (j.matterIsLabourOrCompetition ∧
      j.ActExcludesLabourOrCompetitionMatter)) ∧
  (j.matterIsIssueConnectedWithAppeal →
    j.connectedAppealArisesFromHighCourtOrSimilarStatusCourt ∧
    ¬ (j.matterIsLabourOrCompetition ∧
      j.connectedAppealExcludedByAct)) ∧
  (j.matterIsOtherMatterReferredByAct →
    j.referralCircumstancesDefinedByAct) ∧
  (j.matterIsAppeal ∨ j.matterIsIssueConnectedWithAppeal ∨
    j.matterIsOtherMatterReferredByAct)

/-- Section 168(1)–(2): the SCA has a President and Deputy President; the
number of appeal judges and the number hearing each matter are determined
by Acts of Parliament. -/
structure SupremeCourtOfAppealComposition where
  hasPresident : Prop
  hasDeputyPresident : Prop
  numberOfAppealJudgesDeterminedByNationalAct : Prop
  numberOfJudgesForEachMatterDeterminedByNationalAct : Prop

def SupremeCourtOfAppealComposition.valid
    (c : SupremeCourtOfAppealComposition) : Prop :=
  c.hasPresident ∧ c.hasDeputyPresident ∧
  c.numberOfAppealJudgesDeterminedByNationalAct ∧
  c.numberOfJudgesForEachMatterDeterminedByNationalAct

def section168_ordinary_high_court_appeal : SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := True
  appealArisesFromHighCourtOrSimilarStatusCourt := True
  matterIsLabourOrCompetition := False
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := False
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := False
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := False
  referralCircumstancesDefinedByAct := False

theorem section168_ordinary_high_court_appeal_is_within_power :
    section168_ordinary_high_court_appeal.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_ordinary_high_court_appeal]

def section168_labour_appeal_not_excluded_by_act :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := True
  appealArisesFromHighCourtOrSimilarStatusCourt := True
  matterIsLabourOrCompetition := True
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := False
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := False
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := False
  referralCircumstancesDefinedByAct := False

theorem section168_labour_or_competition_is_not_a_blanket_exclusion :
    section168_labour_appeal_not_excluded_by_act.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_labour_appeal_not_excluded_by_act]

def section168_labour_appeal_excluded_by_act :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := True
  appealArisesFromHighCourtOrSimilarStatusCourt := True
  matterIsLabourOrCompetition := True
  ActExcludesLabourOrCompetitionMatter := True
  matterIsIssueConnectedWithAppeal := False
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := False
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := False
  referralCircumstancesDefinedByAct := False

theorem section168_labour_or_competition_is_excluded_to_act_defined_extent :
    ¬ section168_labour_appeal_excluded_by_act.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_labour_appeal_excluded_by_act]

def section168_statutory_referral_need_not_arise_from_high_court :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := False
  appealArisesFromHighCourtOrSimilarStatusCourt := False
  matterIsLabourOrCompetition := False
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := False
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := False
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := True
  referralCircumstancesDefinedByAct := True

theorem section168_statutory_referral_is_a_separate_route :
    section168_statutory_referral_need_not_arise_from_high_court.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_statutory_referral_need_not_arise_from_high_court]

def section168_unreferred_other_matter :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := False
  appealArisesFromHighCourtOrSimilarStatusCourt := False
  matterIsLabourOrCompetition := False
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := False
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := False
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := True
  referralCircumstancesDefinedByAct := False

theorem section168_unreferred_other_matter_is_outside_power :
    ¬ section168_unreferred_other_matter.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_unreferred_other_matter]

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

/-- Section 169(2)–(3): national legislation determines High Court Divisions
and their jurisdiction; each Division has one or more seats and a Judge
President, may have Deputy Judges President, and has the statutorily
determined number of other judges. -/
structure HighCourtDivisionStructure where
  divisionsDeterminedByNationalAct : Prop
  eachDivisionHasOneOrMoreSeats : Prop
  jurisdictionAssignedToDivisionOrSeatWithinDivisionByAct : Prop
  eachDivisionHasJudgePresident : Prop
  mayHaveOneOrMoreDeputyJudgesPresident : Prop
  deputyJudgesPresidentActuallyAppointed : Prop
  numberOfOtherJudgesDeterminedByNationalLaw : Prop

def HighCourtDivisionStructure.valid
    (h : HighCourtDivisionStructure) : Prop :=
  h.divisionsDeterminedByNationalAct ∧
  h.eachDivisionHasOneOrMoreSeats ∧
  h.jurisdictionAssignedToDivisionOrSeatWithinDivisionByAct ∧
  h.eachDivisionHasJudgePresident ∧
  h.mayHaveOneOrMoreDeputyJudgesPresident ∧
  h.numberOfOtherJudgesDeterminedByNationalLaw

/-- Section 169(3)(b) is permissive: the Constitution allows a Division to
have one or more Deputy Judges President but does not require an appointment
in every Division. -/
def section169_division_without_deputy_judge_president :
    HighCourtDivisionStructure where
  divisionsDeterminedByNationalAct := True
  eachDivisionHasOneOrMoreSeats := True
  jurisdictionAssignedToDivisionOrSeatWithinDivisionByAct := True
  eachDivisionHasJudgePresident := True
  mayHaveOneOrMoreDeputyJudgesPresident := True
  deputyJudgesPresidentActuallyAppointed := False
  numberOfOtherJudgesDeterminedByNationalLaw := True

theorem section169_deputy_judges_president_is_permissive_not_mandatory :
    section169_division_without_deputy_judge_president.valid ∧
      ¬ section169_division_without_deputy_judge_president.deputyJudgesPresidentActuallyAppointed := by
  simp [HighCourtDivisionStructure.valid,
    section169_division_without_deputy_judge_president]

/-! ## Section 169 concrete jurisdiction and Division witnesses -/

/-- A constitutional matter remains within the High Court's jurisdiction
where neither express constitutional exception applies. -/
def section169_constitutional_matter_within_high_court_power :
    HighCourtJurisdiction where
  constitutionalMatter := True
  constitutionalCourtHasAgreedToHearDirectly := False
  assignedToSimilarStatusCourtByAct := False
  otherMatterNotAssignedElsewhere := False

theorem section169_constitutional_matter_within_high_court_power_is_valid :
    section169_constitutional_matter_within_high_court_power.withinPower := by
  simp [HighCourtJurisdiction.withinPower,
    section169_constitutional_matter_within_high_court_power]

def section169_constitutional_matter_agreed_for_direct_access :
    HighCourtJurisdiction where
  constitutionalMatter := True
  constitutionalCourtHasAgreedToHearDirectly := True
  assignedToSimilarStatusCourtByAct := False
  otherMatterNotAssignedElsewhere := False

theorem section169_constitutional_matter_agreed_for_direct_access_is_excluded :
    ¬ section169_constitutional_matter_agreed_for_direct_access.withinPower := by
  simp [HighCourtJurisdiction.withinPower,
    section169_constitutional_matter_agreed_for_direct_access]

def section169_constitutional_matter_assigned_to_similar_status_court :
    HighCourtJurisdiction where
  constitutionalMatter := True
  constitutionalCourtHasAgreedToHearDirectly := False
  assignedToSimilarStatusCourtByAct := True
  otherMatterNotAssignedElsewhere := False

theorem section169_constitutional_matter_assigned_to_similar_status_court_is_excluded :
    ¬ section169_constitutional_matter_assigned_to_similar_status_court.withinPower := by
  simp [HighCourtJurisdiction.withinPower,
    section169_constitutional_matter_assigned_to_similar_status_court]

/-- A non-constitutional matter is within High Court jurisdiction only
when an Act of Parliament has not assigned it to another court. -/
def section169_other_matter_not_assigned_elsewhere :
    HighCourtJurisdiction where
  constitutionalMatter := False
  constitutionalCourtHasAgreedToHearDirectly := False
  assignedToSimilarStatusCourtByAct := False
  otherMatterNotAssignedElsewhere := True

theorem section169_other_matter_not_assigned_elsewhere_is_valid :
    section169_other_matter_not_assigned_elsewhere.withinPower := by
  simp [HighCourtJurisdiction.withinPower,
    section169_other_matter_not_assigned_elsewhere]

def section169_other_matter_assigned_elsewhere :
    HighCourtJurisdiction where
  constitutionalMatter := False
  constitutionalCourtHasAgreedToHearDirectly := False
  assignedToSimilarStatusCourtByAct := False
  otherMatterNotAssignedElsewhere := False

theorem section169_other_matter_assigned_elsewhere_is_excluded :
    ¬ section169_other_matter_assigned_elsewhere.withinPower := by
  simp [HighCourtJurisdiction.withinPower,
    section169_other_matter_assigned_elsewhere]

/-- Complete Division witness: statutory Division and seat structure,
statutory jurisdiction allocation, Judge President, permissive deputy
appointment and a statutorily determined complement of other judges. -/
def section169_valid_high_court_division : HighCourtDivisionStructure where
  divisionsDeterminedByNationalAct := True
  eachDivisionHasOneOrMoreSeats := True
  jurisdictionAssignedToDivisionOrSeatWithinDivisionByAct := True
  eachDivisionHasJudgePresident := True
  mayHaveOneOrMoreDeputyJudgesPresident := True
  deputyJudgesPresidentActuallyAppointed := False
  numberOfOtherJudgesDeterminedByNationalLaw := True

theorem section169_valid_high_court_division_is_valid :
    section169_valid_high_court_division.valid := by
  simp [HighCourtDivisionStructure.valid,
    section169_valid_high_court_division]

def section169_high_court_division_with_deputy_judge_president :
    HighCourtDivisionStructure where
  divisionsDeterminedByNationalAct := True
  eachDivisionHasOneOrMoreSeats := True
  jurisdictionAssignedToDivisionOrSeatWithinDivisionByAct := True
  eachDivisionHasJudgePresident := True
  mayHaveOneOrMoreDeputyJudgesPresident := True
  deputyJudgesPresidentActuallyAppointed := True
  numberOfOtherJudgesDeterminedByNationalLaw := True

theorem section169_deputy_judge_president_appointment_is_permitted :
    section169_high_court_division_with_deputy_judge_president.valid ∧
      section169_high_court_division_with_deputy_judge_president.deputyJudgesPresidentActuallyAppointed := by
  simp [HighCourtDivisionStructure.valid,
    section169_high_court_division_with_deputy_judge_president]

theorem section169_division_requires_statutory_establishment :
    ¬ { section169_valid_high_court_division with
        divisionsDeterminedByNationalAct := False }.valid := by
  simp [HighCourtDivisionStructure.valid,
    section169_valid_high_court_division]

theorem section169_division_requires_at_least_one_seat :
    ¬ { section169_valid_high_court_division with
        eachDivisionHasOneOrMoreSeats := False }.valid := by
  simp [HighCourtDivisionStructure.valid,
    section169_valid_high_court_division]

theorem section169_division_jurisdiction_allocation_requires_act :
    ¬ { section169_valid_high_court_division with
        jurisdictionAssignedToDivisionOrSeatWithinDivisionByAct := False }.valid := by
  simp [HighCourtDivisionStructure.valid,
    section169_valid_high_court_division]

theorem section169_division_requires_judge_president :
    ¬ { section169_valid_high_court_division with
        eachDivisionHasJudgePresident := False }.valid := by
  simp [HighCourtDivisionStructure.valid,
    section169_valid_high_court_division]

theorem section169_division_must_preserve_deputy_appointment_permission :
    ¬ { section169_valid_high_court_division with
        mayHaveOneOrMoreDeputyJudgesPresident := False }.valid := by
  simp [HighCourtDivisionStructure.valid,
    section169_valid_high_court_division]

theorem section169_other_judges_complement_requires_national_law :
    ¬ { section169_valid_high_court_division with
        numberOfOtherJudgesDeterminedByNationalLaw := False }.valid := by
  simp [HighCourtDivisionStructure.valid,
    section169_valid_high_court_division]

/-- Section 170: courts outside sections 167–169 may decide matters
determined by an Act of Parliament. A court below High Court status is
prohibited from enquiring into or ruling on the constitutionality of
legislation or conduct of the President. -/
structure OtherCourtJurisdiction where
  courtOutsideSections167To169 : Prop
  matterDeterminedByActOfParliament : Prop
  courtBelowHighCourtStatus : Prop
  enquiresIntoConstitutionalityOfLegislation : Prop
  rulesOnConstitutionalityOfPresidentialConduct : Prop

def OtherCourtJurisdiction.withinPower
    (j : OtherCourtJurisdiction) : Prop :=
  j.courtOutsideSections167To169 ∧
  j.matterDeterminedByActOfParliament ∧
  (j.courtBelowHighCourtStatus →
    ¬ j.enquiresIntoConstitutionalityOfLegislation ∧
    ¬ j.rulesOnConstitutionalityOfPresidentialConduct)

theorem section170_other_courts_may_decide_act_determined_matters
    (j : OtherCourtJurisdiction) (h : j.withinPower) :
    j.courtOutsideSections167To169 ∧
      j.matterDeterminedByActOfParliament :=
  ⟨h.1, h.2.1⟩

theorem section170_lower_status_courts_are_barred_from_constitutionality_questions
    (j : OtherCourtJurisdiction) (h : j.withinPower)
    (hLower : j.courtBelowHighCourtStatus) :
    ¬ j.enquiresIntoConstitutionalityOfLegislation ∧
      ¬ j.rulesOnConstitutionalityOfPresidentialConduct :=
  h.2.2 hLower

def section170_lower_court_assigned_ordinary_matter :
    OtherCourtJurisdiction where
  courtOutsideSections167To169 := True
  matterDeterminedByActOfParliament := True
  courtBelowHighCourtStatus := True
  enquiresIntoConstitutionalityOfLegislation := False
  rulesOnConstitutionalityOfPresidentialConduct := False

theorem section170_lower_court_can_decide_assigned_ordinary_matter :
    section170_lower_court_assigned_ordinary_matter.withinPower := by
  simp [OtherCourtJurisdiction.withinPower,
    section170_lower_court_assigned_ordinary_matter]

def section170_lower_court_attempts_legislation_constitutionality :
    OtherCourtJurisdiction where
  courtOutsideSections167To169 := True
  matterDeterminedByActOfParliament := True
  courtBelowHighCourtStatus := True
  enquiresIntoConstitutionalityOfLegislation := True
  rulesOnConstitutionalityOfPresidentialConduct := False

theorem section170_lower_court_cannot_enquire_into_legislation_constitutionality :
    ¬ section170_lower_court_attempts_legislation_constitutionality.withinPower := by
  simp [OtherCourtJurisdiction.withinPower,
    section170_lower_court_attempts_legislation_constitutionality]

def section170_lower_court_attempts_presidential_conduct_constitutionality :
    OtherCourtJurisdiction where
  courtOutsideSections167To169 := True
  matterDeterminedByActOfParliament := True
  courtBelowHighCourtStatus := True
  enquiresIntoConstitutionalityOfLegislation := False
  rulesOnConstitutionalityOfPresidentialConduct := True

theorem section170_lower_court_cannot_rule_on_presidential_conduct_constitutionality :
    ¬ section170_lower_court_attempts_presidential_conduct_constitutionality.withinPower := by
  simp [OtherCourtJurisdiction.withinPower,
    section170_lower_court_attempts_presidential_conduct_constitutionality]

/-- A court outside sections 167–169 cannot derive this residual
jurisdiction merely from the subject-matter label: an Act of Parliament
must determine the matter. -/
def section170_other_court_without_act_determined_matter :
    OtherCourtJurisdiction where
  courtOutsideSections167To169 := True
  matterDeterminedByActOfParliament := False
  courtBelowHighCourtStatus := False
  enquiresIntoConstitutionalityOfLegislation := False
  rulesOnConstitutionalityOfPresidentialConduct := False

theorem section170_other_court_without_act_determined_matter_is_invalid :
    ¬ section170_other_court_without_act_determined_matter.withinPower := by
  simp [OtherCourtJurisdiction.withinPower,
    section170_other_court_without_act_determined_matter]

/-- The residual section 170 route does not duplicate the jurisdiction
assigned by sections 167–169. -/
def section170_court_within_sections167_to169 :
    OtherCourtJurisdiction where
  courtOutsideSections167To169 := False
  matterDeterminedByActOfParliament := True
  courtBelowHighCourtStatus := False
  enquiresIntoConstitutionalityOfLegislation := False
  rulesOnConstitutionalityOfPresidentialConduct := False

theorem section170_court_within_sections167_to169_is_outside_residual_route :
    ¬ section170_court_within_sections167_to169.withinPower := by
  simp [OtherCourtJurisdiction.withinPower,
    section170_court_within_sections167_to169]

/-- The constitutional prohibition is specifically attached to courts
below High Court status, not every court using the residual Act-defined
jurisdiction route. -/
def section170_non_lower_status_court_act_determined_matter :
    OtherCourtJurisdiction where
  courtOutsideSections167To169 := True
  matterDeterminedByActOfParliament := True
  courtBelowHighCourtStatus := False
  enquiresIntoConstitutionalityOfLegislation := True
  rulesOnConstitutionalityOfPresidentialConduct := True

theorem section170_lower_status_prohibition_is_not_universal :
    section170_non_lower_status_court_act_determined_matter.withinPower := by
  simp [OtherCourtJurisdiction.withinPower,
    section170_non_lower_status_court_act_determined_matter]

/-- Both prohibited constitutional subjects remain independently barred
when raised together before a lower-status court. -/
def section170_lower_court_attempts_both_constitutionality_questions :
    OtherCourtJurisdiction where
  courtOutsideSections167To169 := True
  matterDeterminedByActOfParliament := True
  courtBelowHighCourtStatus := True
  enquiresIntoConstitutionalityOfLegislation := True
  rulesOnConstitutionalityOfPresidentialConduct := True

theorem section170_lower_court_cannot_decide_both_constitutionality_questions :
    ¬ section170_lower_court_attempts_both_constitutionality_questions.withinPower := by
  simp [OtherCourtJurisdiction.withinPower,
    section170_lower_court_attempts_both_constitutionality_questions]

/-- Section 172: constitutional invalidity is mandatory to the extent of
inconsistency; just-and-equitable remedial orders are discretionary. -/
structure ConstitutionalMatterRemedy where
  lawOrConductInconsistentWithConstitution : Prop
  declaredInvalidToExtentOfInconsistency : Prop
  justAndEquitableOrderMade : Prop
  retrospectiveEffectLimited : Prop
  declarationSuspended : Prop
  suspensionPeriodSpecified : Prop
  suspensionConditionsSpecified : Prop

def ConstitutionalMatterRemedy.compliant
    (r : ConstitutionalMatterRemedy) : Prop :=
  (r.lawOrConductInconsistentWithConstitution →
    r.declaredInvalidToExtentOfInconsistency) ∧
  (r.retrospectiveEffectLimited → r.justAndEquitableOrderMade) ∧
  (r.declarationSuspended →
    r.justAndEquitableOrderMade ∧ r.suspensionPeriodSpecified ∧
    r.suspensionConditionsSpecified)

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

def ConstitutionalJudgeTerm.valid (t : ConstitutionalJudgeTerm) : Prop :=
  (((t.yearsInOffice = 12 ∧ t.ageAtEnd ≤ 70) ∨
      (t.ageAtEnd = 70 ∧ t.yearsInOffice ≤ 12)) ∨
    t.termExtensionAuthorisedByAct) ∧
  t.nonRenewableTerm

def section176_twelve_year_term_before_age_seventy : ConstitutionalJudgeTerm where
  yearsInOffice := 12
  ageAtEnd := 65
  nonRenewableTerm := True
  termExtensionAuthorisedByAct := False

theorem section176_twelve_year_limit_can_occur_first :
    section176_twelve_year_term_before_age_seventy.valid := by
  simp [ConstitutionalJudgeTerm.valid,
    section176_twelve_year_term_before_age_seventy]

def section176_age_seventy_before_twelve_years : ConstitutionalJudgeTerm where
  yearsInOffice := 8
  ageAtEnd := 70
  nonRenewableTerm := True
  termExtensionAuthorisedByAct := False

theorem section176_age_limit_can_occur_first :
    section176_age_seventy_before_twelve_years.valid := by
  simp [ConstitutionalJudgeTerm.valid,
    section176_age_seventy_before_twelve_years]

def section176_early_end_without_act_extension : ConstitutionalJudgeTerm where
  yearsInOffice := 11
  ageAtEnd := 69
  nonRenewableTerm := True
  termExtensionAuthorisedByAct := False

theorem section176_ordinary_term_cannot_end_before_either_limit :
    ¬ section176_early_end_without_act_extension.valid := by
  simp [ConstitutionalJudgeTerm.valid,
    section176_early_end_without_act_extension]

def section176_term_extended_by_act : ConstitutionalJudgeTerm where
  yearsInOffice := 13
  ageAtEnd := 71
  nonRenewableTerm := True
  termExtensionAuthorisedByAct := True

theorem section176_statutory_extension_is_exception :
    section176_term_extended_by_act.valid := by
  simp [ConstitutionalJudgeTerm.valid,
    section176_term_extended_by_act]

/-- The Constitutional Court term is expressly non-renewable, independently
of the earlier-of-12-years-or-age-70 end condition. -/
theorem section176_constitutional_court_term_is_nonrenewable
    (t : ConstitutionalJudgeTerm) (h : t.valid) :
    t.nonRenewableTerm := h.2

/-- A term extending beyond both ordinary constitutional limits requires
the express statutory-extension exception. -/
theorem section176_term_beyond_ordinary_limit_requires_act_extension
    (t : ConstitutionalJudgeTerm) (h : t.valid)
    (hYears : 12 < t.yearsInOffice) (hAge : 70 < t.ageAtEnd) :
    t.termExtensionAuthorisedByAct := by
  rcases h.1 with (⟨hTwelve, hAgeLimit⟩ | ⟨hAgeLimit, hYearsLimit⟩) | hExtended
  · omega
  · omega
  · exact hExtended

def section176_term_beyond_both_limits_without_act :
    ConstitutionalJudgeTerm where
  yearsInOffice := 13
  ageAtEnd := 71
  nonRenewableTerm := True
  termExtensionAuthorisedByAct := False

theorem section176_term_beyond_both_limits_without_act_is_invalid :
    ¬ section176_term_beyond_both_limits_without_act.valid := by
  simp [ConstitutionalJudgeTerm.valid,
    section176_term_beyond_both_limits_without_act]

/-- Section 179: a single national prosecuting authority, with statutory
structure and constitutionally required prosecutorial independence. -/
structure NationalProsecutingAuthority where
  singleNationalAuthority : Prop
  establishedByNationalLegislation : Prop
  nationalDirectorHeadsAuthority : Prop
  nationalDirectorAppointedByPresidentAsHeadOfNationalExecutive : Prop
  directorsAndProsecutorsProvidedByAct : Prop
  directorsAppropriatelyQualified : Prop
  directorsResponsibleForSpecificJurisdictionsSubjectToSubsection5 : Prop
  mayInstituteCriminalProceedingsForState : Prop
  incidentalFunctionsNecessaryToProceedings : Prop
  actsWithoutFearFavourOrPrejudice : Prop
  justiceMinisterHasFinalResponsibility : Prop
  otherMattersDeterminedByNationalLegislation : Prop

def NationalProsecutingAuthority.compliant
    (p : NationalProsecutingAuthority) : Prop :=
  p.singleNationalAuthority ∧ p.establishedByNationalLegislation ∧
  p.nationalDirectorHeadsAuthority ∧ p.nationalDirectorAppointedByPresidentAsHeadOfNationalExecutive ∧
  p.directorsAndProsecutorsProvidedByAct ∧
  p.directorsAppropriatelyQualified ∧
  p.directorsResponsibleForSpecificJurisdictionsSubjectToSubsection5 ∧
  p.mayInstituteCriminalProceedingsForState ∧
  p.incidentalFunctionsNecessaryToProceedings ∧
  p.actsWithoutFearFavourOrPrejudice ∧
  p.justiceMinisterHasFinalResponsibility ∧
  p.otherMattersDeterminedByNationalLegislation


/-! ## Judicial process, appointments, discipline and prosecuting authority
(sections 171–180) -/

/-- Section 171: court procedures and rules are governed by national
legislation. -/
structure CourtProcedureFramework where
  allCourtsFunctionUnderNationalLegislation : Prop
  rulesAndProceduresProvidedByNationalLegislation : Prop

def CourtProcedureFramework.valid
    (p : CourtProcedureFramework) : Prop :=
  p.allCourtsFunctionUnderNationalLegislation ∧
  p.rulesAndProceduresProvidedByNationalLegislation

/-- Section 172(2)(a): the Supreme Court of Appeal, High Court of
South Africa or a court of similar status has permission to make orders
concerning the constitutional validity of Acts of Parliament, provincial
Acts or conduct of the President. -/
structure ConstitutionalValidityOrderAuthority where
  issuingCourtIsSupremeCourtOfAppealHighCourtOrSimilarStatus : Prop
  orderConcernsActOfParliament : Prop
  orderConcernsProvincialAct : Prop
  orderConcernsPresidentialConduct : Prop
  mayMakeOrderConcerningConstitutionalValidity : Prop

def ConstitutionalValidityOrderAuthority.permitted
    (a : ConstitutionalValidityOrderAuthority) : Prop :=
  ((a.orderConcernsActOfParliament ∨ a.orderConcernsProvincialAct ∨
      a.orderConcernsPresidentialConduct) ∧
    a.issuingCourtIsSupremeCourtOfAppealHighCourtOrSimilarStatus) →
    a.mayMakeOrderConcerningConstitutionalValidity

theorem section172_specified_superior_courts_may_make_validity_orders
    (a : ConstitutionalValidityOrderAuthority) (h : a.permitted)
    (hCourt : a.issuingCourtIsSupremeCourtOfAppealHighCourtOrSimilarStatus)
    (hSubject : a.orderConcernsActOfParliament ∨
      a.orderConcernsProvincialAct ∨ a.orderConcernsPresidentialConduct) :
    a.mayMakeOrderConcerningConstitutionalValidity :=
  h ⟨hSubject, hCourt⟩

/-- Section 172(2)(b)–(d): national law must provide referral of invalidity
orders to the Constitutional Court; interim relief/adjournment is optional;
and a person or organ of state with sufficient interest may appeal or apply
directly to confirm or vary an order made under subsection (2). -/
structure ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt : Prop
  orderIsConstitutionallyInvalid : Prop
  nationalLawProvidesReferralToConstitutionalCourt : Prop
  orderReferredToConstitutionalCourt : Prop
  temporaryInterdictOrOtherReliefGrantedToParty : Prop
  proceedingsAdjournedPendingConstitutionalCourtDecision : Prop
  directAppealOccurs : Prop
  directApplicationOccurs : Prop
  applicantHasSufficientInterest : Prop
  directAppealSeeksConfirmationOrVariation : Prop
  directApplicationSeeksConfirmationOrVariation : Prop

def ConstitutionalInvalidityReferral.valid
    (r : ConstitutionalInvalidityReferral) : Prop :=
  r.nationalLawProvidesReferralToConstitutionalCourt ∧
  ((r.orderMadeBySpecifiedSuperiorCourt ∧
      r.orderIsConstitutionallyInvalid) →
    r.orderReferredToConstitutionalCourt) ∧
  (r.temporaryInterdictOrOtherReliefGrantedToParty →
    r.orderIsConstitutionallyInvalid) ∧
  (r.proceedingsAdjournedPendingConstitutionalCourtDecision →
    r.orderIsConstitutionallyInvalid) ∧
  (r.directAppealOccurs →
    r.orderMadeBySpecifiedSuperiorCourt ∧
      r.orderIsConstitutionallyInvalid ∧
      r.applicantHasSufficientInterest ∧
      r.directAppealSeeksConfirmationOrVariation) ∧
  (r.directApplicationOccurs →
    r.orderMadeBySpecifiedSuperiorCourt ∧
      r.orderIsConstitutionallyInvalid ∧
      r.applicantHasSufficientInterest ∧
      r.directApplicationSeeksConfirmationOrVariation)

def section172_valid_referral_case : ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := True
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := False
  directApplicationOccurs := False
  applicantHasSufficientInterest := False
  directAppealSeeksConfirmationOrVariation := False
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_valid_referral_case_satisfies_framework :
    section172_valid_referral_case.valid := by
  simp [ConstitutionalInvalidityReferral.valid, section172_valid_referral_case]

def section172_referral_without_national_law :
    ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := False
  orderIsConstitutionallyInvalid := False
  nationalLawProvidesReferralToConstitutionalCourt := False
  orderReferredToConstitutionalCourt := False
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := False
  directApplicationOccurs := False
  applicantHasSufficientInterest := False
  directAppealSeeksConfirmationOrVariation := False
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_national_referral_duty_is_mandatory :
    ¬ section172_referral_without_national_law.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_referral_without_national_law]

def section172_order_not_referred :
    ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := False
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := False
  directApplicationOccurs := False
  applicantHasSufficientInterest := False
  directAppealSeeksConfirmationOrVariation := False
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_invalidity_order_without_referral_is_invalid :
    ¬ section172_order_not_referred.valid := by
  simp [ConstitutionalInvalidityReferral.valid, section172_order_not_referred]

def section172_direct_appeal_without_interest :
    ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := True
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := True
  directApplicationOccurs := False
  applicantHasSufficientInterest := False
  directAppealSeeksConfirmationOrVariation := True
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_direct_appeal_requires_sufficient_interest :
    ¬ section172_direct_appeal_without_interest.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_direct_appeal_without_interest]

def section172_direct_application_without_confirm_or_vary :
    ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := True
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := False
  directApplicationOccurs := True
  applicantHasSufficientInterest := True
  directAppealSeeksConfirmationOrVariation := False
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_direct_application_must_seek_confirmation_or_variation :
    ¬ section172_direct_application_without_confirm_or_vary.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_direct_application_without_confirm_or_vary]

/-! ## Section 172 concrete remedial and referral witnesses -/

/-- No declaration of invalidity or just-and-equitable order is required
where the supplied matter contains no constitutional inconsistency. -/
def section172_no_inconsistency_no_remedy_required : ConstitutionalMatterRemedy where
  lawOrConductInconsistentWithConstitution := False
  declaredInvalidToExtentOfInconsistency := False
  justAndEquitableOrderMade := False
  retrospectiveEffectLimited := False
  declarationSuspended := False
  suspensionPeriodSpecified := False
  suspensionConditionsSpecified := False

theorem section172_no_inconsistency_no_remedy_required_is_compliant :
    section172_no_inconsistency_no_remedy_required.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_no_inconsistency_no_remedy_required]

/-- An inconsistent law or conduct requires an invalidity declaration
limited to the extent of the inconsistency. -/
def section172_valid_mandatory_invalidity_declaration : ConstitutionalMatterRemedy where
  lawOrConductInconsistentWithConstitution := True
  declaredInvalidToExtentOfInconsistency := True
  justAndEquitableOrderMade := False
  retrospectiveEffectLimited := False
  declarationSuspended := False
  suspensionPeriodSpecified := False
  suspensionConditionsSpecified := False

theorem section172_mandatory_invalidity_declaration_is_compliant :
    section172_valid_mandatory_invalidity_declaration.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_mandatory_invalidity_declaration]

theorem section172_inconsistency_without_invalidity_declaration_is_invalid :
    ¬ { section172_valid_mandatory_invalidity_declaration with
        declaredInvalidToExtentOfInconsistency := False }.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_mandatory_invalidity_declaration]

/-- A court may make a just-and-equitable order; the model does not
require such an order where the court does not exercise that discretion. -/
def section172_just_and_equitable_discretion_exercised : ConstitutionalMatterRemedy where
  lawOrConductInconsistentWithConstitution := False
  declaredInvalidToExtentOfInconsistency := False
  justAndEquitableOrderMade := True
  retrospectiveEffectLimited := False
  declarationSuspended := False
  suspensionPeriodSpecified := False
  suspensionConditionsSpecified := False

theorem section172_just_and_equitable_order_is_permitted :
    section172_just_and_equitable_discretion_exercised.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_just_and_equitable_discretion_exercised]

/-- Retrospective limitation is permitted only as part of a just-and-
equitable order. -/
def section172_valid_retrospective_limitation : ConstitutionalMatterRemedy where
  lawOrConductInconsistentWithConstitution := True
  declaredInvalidToExtentOfInconsistency := True
  justAndEquitableOrderMade := True
  retrospectiveEffectLimited := True
  declarationSuspended := False
  suspensionPeriodSpecified := False
  suspensionConditionsSpecified := False

theorem section172_retrospective_limitation_is_compliant :
    section172_valid_retrospective_limitation.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_retrospective_limitation]

theorem section172_retrospective_limitation_requires_just_and_equitable_order :
    ¬ { section172_valid_retrospective_limitation with
        justAndEquitableOrderMade := False }.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_retrospective_limitation]

/-- Suspension is permitted with a just-and-equitable order, a specified
period and specified conditions; the model does not invent their values. -/
def section172_valid_suspension_order : ConstitutionalMatterRemedy where
  lawOrConductInconsistentWithConstitution := True
  declaredInvalidToExtentOfInconsistency := True
  justAndEquitableOrderMade := True
  retrospectiveEffectLimited := False
  declarationSuspended := True
  suspensionPeriodSpecified := True
  suspensionConditionsSpecified := True

theorem section172_suspension_order_is_compliant :
    section172_valid_suspension_order.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_suspension_order]

theorem section172_suspension_requires_specified_period :
    ¬ { section172_valid_suspension_order with
        suspensionPeriodSpecified := False }.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_suspension_order]

theorem section172_suspension_requires_specified_conditions :
    ¬ { section172_valid_suspension_order with
        suspensionConditionsSpecified := False }.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_suspension_order]

theorem section172_suspension_requires_just_and_equitable_order :
    ¬ { section172_valid_suspension_order with
        justAndEquitableOrderMade := False }.compliant := by
  simp [ConstitutionalMatterRemedy.compliant,
    section172_valid_suspension_order]

/-- A listed superior court may make a constitutional-validity order on
each of the three objects identified in section 172(2)(a). -/
def section172_valid_superior_court_validity_order : ConstitutionalValidityOrderAuthority where
  issuingCourtIsSupremeCourtOfAppealHighCourtOrSimilarStatus := True
  orderConcernsActOfParliament := True
  orderConcernsProvincialAct := True
  orderConcernsPresidentialConduct := True
  mayMakeOrderConcerningConstitutionalValidity := True

theorem section172_superior_court_validity_order_is_permitted :
    section172_valid_superior_court_validity_order.permitted := by
  simp [ConstitutionalValidityOrderAuthority.permitted,
    section172_valid_superior_court_validity_order]

theorem section172_act_of_parliament_validity_is_a_permitted_subject :
    { section172_valid_superior_court_validity_order with
        orderConcernsProvincialAct := False,
        orderConcernsPresidentialConduct := False }.permitted := by
  simp [ConstitutionalValidityOrderAuthority.permitted,
    section172_valid_superior_court_validity_order]

theorem section172_provincial_act_validity_is_a_permitted_subject :
    { section172_valid_superior_court_validity_order with
        orderConcernsActOfParliament := False,
        orderConcernsPresidentialConduct := False }.permitted := by
  simp [ConstitutionalValidityOrderAuthority.permitted,
    section172_valid_superior_court_validity_order]

theorem section172_presidential_conduct_validity_is_a_permitted_subject :
    { section172_valid_superior_court_validity_order with
        orderConcernsActOfParliament := False,
        orderConcernsProvincialAct := False }.permitted := by
  simp [ConstitutionalValidityOrderAuthority.permitted,
    section172_valid_superior_court_validity_order]

/-- An order of constitutional invalidity by a specified superior court
has no force before Constitutional Court confirmation. -/
def section172_unconfirmed_invalidity_order : ConstitutionalInvalidityConfirmation where
  orderBySupremeCourtOfAppeal := True
  orderByHighCourtOfSouthAfrica := False
  orderByCourtOfSimilarStatus := False
  confirmedByConstitutionalCourt := False

theorem section172_unconfirmed_invalidity_order_has_no_force :
    ¬ section172_unconfirmed_invalidity_order.hasForce := by
  simp [ConstitutionalInvalidityConfirmation.hasForce,
    section172_unconfirmed_invalidity_order]

def section172_confirmed_invalidity_order : ConstitutionalInvalidityConfirmation where
  orderBySupremeCourtOfAppeal := True
  orderByHighCourtOfSouthAfrica := True
  orderByCourtOfSimilarStatus := True
  confirmedByConstitutionalCourt := True

theorem section172_confirmed_invalidity_order_has_force :
    section172_confirmed_invalidity_order.hasForce := by
  simp [ConstitutionalInvalidityConfirmation.hasForce,
    section172_confirmed_invalidity_order]

/-- Temporary relief and adjournment are optional powers, but if either is
exercised under the model, there must be an invalidity order. -/
def section172_valid_temporary_relief_case : ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := True
  temporaryInterdictOrOtherReliefGrantedToParty := True
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := False
  directApplicationOccurs := False
  applicantHasSufficientInterest := False
  directAppealSeeksConfirmationOrVariation := False
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_temporary_relief_is_permitted_pending_confirmation :
    section172_valid_temporary_relief_case.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_temporary_relief_case]

def section172_valid_adjournment_case : ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := True
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := True
  directAppealOccurs := False
  directApplicationOccurs := False
  applicantHasSufficientInterest := False
  directAppealSeeksConfirmationOrVariation := False
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_adjournment_is_permitted_pending_confirmation :
    section172_valid_adjournment_case.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_adjournment_case]

theorem section172_temporary_relief_without_invalidity_order_is_invalid :
    ¬ { section172_valid_temporary_relief_case with
        orderIsConstitutionallyInvalid := False }.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_temporary_relief_case]

theorem section172_adjournment_without_invalidity_order_is_invalid :
    ¬ { section172_valid_adjournment_case with
        orderIsConstitutionallyInvalid := False }.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_adjournment_case]

/-- Positive direct appeal and direct application witnesses keep the two
routes separate while satisfying the common sufficient-interest and
confirmation/variation requirements. -/
def section172_valid_direct_appeal : ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := True
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := True
  directApplicationOccurs := False
  applicantHasSufficientInterest := True
  directAppealSeeksConfirmationOrVariation := True
  directApplicationSeeksConfirmationOrVariation := False

theorem section172_valid_direct_appeal_is_permitted :
    section172_valid_direct_appeal.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_direct_appeal]

def section172_valid_direct_application : ConstitutionalInvalidityReferral where
  orderMadeBySpecifiedSuperiorCourt := True
  orderIsConstitutionallyInvalid := True
  nationalLawProvidesReferralToConstitutionalCourt := True
  orderReferredToConstitutionalCourt := True
  temporaryInterdictOrOtherReliefGrantedToParty := False
  proceedingsAdjournedPendingConstitutionalCourtDecision := False
  directAppealOccurs := False
  directApplicationOccurs := True
  applicantHasSufficientInterest := True
  directAppealSeeksConfirmationOrVariation := False
  directApplicationSeeksConfirmationOrVariation := True

theorem section172_valid_direct_application_is_permitted :
    section172_valid_direct_application.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_direct_application]

theorem section172_direct_appeal_without_confirmation_or_variation_is_invalid :
    ¬ { section172_valid_direct_appeal with
        directAppealSeeksConfirmationOrVariation := False }.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_direct_appeal]

theorem section172_direct_application_without_sufficient_interest_is_invalid :
    ¬ { section172_valid_direct_application with
        applicantHasSufficientInterest := False }.valid := by
  simp [ConstitutionalInvalidityReferral.valid,
    section172_valid_direct_application]

/-- Section 173: the Constitutional Court, SCA and High Court retain
inherent process-regulation and common-law development powers, guided by
the interests of justice. -/
structure InherentJudicialPower where
  courtIsConstitutionalCourt : Prop
  courtIsSupremeCourtOfAppeal : Prop
  courtIsHighCourtOfSouthAfrica : Prop
  protectsAndRegulatesOwnProcess : Prop
  developsCommonLaw : Prop
  takesInterestsOfJusticeIntoAccount : Prop

/-- Section 173 vests inherent power in exactly the three court classes
named by the provision; the model does not collapse them into one
undifferentiated 'superior court' flag. -/
def InherentJudicialPower.valid (p : InherentJudicialPower) : Prop :=
  p.courtIsConstitutionalCourt ∨
  p.courtIsSupremeCourtOfAppeal ∨
  p.courtIsHighCourtOfSouthAfrica

/-- When a listed court exercises either inherent power, it must take the
interests of justice into account. -/
def InherentJudicialPower.exerciseCompliant
    (p : InherentJudicialPower) : Prop :=
  (p.protectsAndRegulatesOwnProcess ∨ p.developsCommonLaw) →
    p.takesInterestsOfJusticeIntoAccount

theorem section173_inherent_power_vested_in_listed_superior_courts
    (p : InherentJudicialPower) (h : p.valid) :
    p.courtIsConstitutionalCourt ∨
      p.courtIsSupremeCourtOfAppeal ∨
      p.courtIsHighCourtOfSouthAfrica := h

theorem section173_exercise_must_take_interests_of_justice_into_account
    (p : InherentJudicialPower) (h : p.exerciseCompliant)
    (hExercise : p.protectsAndRegulatesOwnProcess ∨ p.developsCommonLaw) :
    p.takesInterestsOfJusticeIntoAccount := h hExercise

/-- Each of the three named court classes is independently represented. -/
def section173_constitutional_court_inherent_power : InherentJudicialPower where
  courtIsConstitutionalCourt := True
  courtIsSupremeCourtOfAppeal := False
  courtIsHighCourtOfSouthAfrica := False
  protectsAndRegulatesOwnProcess := True
  developsCommonLaw := True
  takesInterestsOfJusticeIntoAccount := True

def section173_supreme_court_of_appeal_inherent_power : InherentJudicialPower where
  courtIsConstitutionalCourt := False
  courtIsSupremeCourtOfAppeal := True
  courtIsHighCourtOfSouthAfrica := False
  protectsAndRegulatesOwnProcess := True
  developsCommonLaw := True
  takesInterestsOfJusticeIntoAccount := True

def section173_high_court_of_south_africa_inherent_power : InherentJudicialPower where
  courtIsConstitutionalCourt := False
  courtIsSupremeCourtOfAppeal := False
  courtIsHighCourtOfSouthAfrica := True
  protectsAndRegulatesOwnProcess := True
  developsCommonLaw := True
  takesInterestsOfJusticeIntoAccount := True

theorem section173_constitutional_court_has_both_inherent_powers :
    section173_constitutional_court_inherent_power.valid ∧
      section173_constitutional_court_inherent_power.exerciseCompliant := by
  simp [InherentJudicialPower.valid, InherentJudicialPower.exerciseCompliant,
    section173_constitutional_court_inherent_power]

theorem section173_supreme_court_of_appeal_has_both_inherent_powers :
    section173_supreme_court_of_appeal_inherent_power.valid ∧
      section173_supreme_court_of_appeal_inherent_power.exerciseCompliant := by
  simp [InherentJudicialPower.valid, InherentJudicialPower.exerciseCompliant,
    section173_supreme_court_of_appeal_inherent_power]

theorem section173_high_court_has_both_inherent_powers :
    section173_high_court_of_south_africa_inherent_power.valid ∧
      section173_high_court_of_south_africa_inherent_power.exerciseCompliant := by
  simp [InherentJudicialPower.valid, InherentJudicialPower.exerciseCompliant,
    section173_high_court_of_south_africa_inherent_power]

/-- A court outside the three named categories is not vested with this
section 173 inherent-power grant. -/
def section173_unlisted_court_has_no_section173_inherent_power : InherentJudicialPower where
  courtIsConstitutionalCourt := False
  courtIsSupremeCourtOfAppeal := False
  courtIsHighCourtOfSouthAfrica := False
  protectsAndRegulatesOwnProcess := False
  developsCommonLaw := False
  takesInterestsOfJusticeIntoAccount := False

theorem section173_unlisted_court_is_not_a_holder_of_this_inherent_power :
    ¬ section173_unlisted_court_has_no_section173_inherent_power.valid := by
  simp [InherentJudicialPower.valid,
    section173_unlisted_court_has_no_section173_inherent_power]

/-- The interests-of-justice qualification applies independently to
process regulation and common-law development. -/
theorem section173_process_regulation_without_interests_of_justice_is_invalid :
    ¬ { section173_constitutional_court_inherent_power with
        developsCommonLaw := False,
        takesInterestsOfJusticeIntoAccount := False }.exerciseCompliant := by
  simp [InherentJudicialPower.exerciseCompliant,
    section173_constitutional_court_inherent_power]

theorem section173_common_law_development_without_interests_of_justice_is_invalid :
    ¬ { section173_constitutional_court_inherent_power with
        protectsAndRegulatesOwnProcess := False,
        takesInterestsOfJusticeIntoAccount := False }.exerciseCompliant := by
  simp [InherentJudicialPower.exerciseCompliant,
    section173_constitutional_court_inherent_power]

/-- Possession of the inherent power does not oblige a court to exercise
either aspect in every represented matter. -/
def section173_power_without_current_exercise : InherentJudicialPower where
  courtIsConstitutionalCourt := True
  courtIsSupremeCourtOfAppeal := False
  courtIsHighCourtOfSouthAfrica := False
  protectsAndRegulatesOwnProcess := False
  developsCommonLaw := False
  takesInterestsOfJusticeIntoAccount := False

theorem section173_power_without_current_exercise_is_valid :
    section173_power_without_current_exercise.valid ∧
      section173_power_without_current_exercise.exerciseCompliant := by
  simp [InherentJudicialPower.valid,
    InherentJudicialPower.exerciseCompliant,
    section173_power_without_current_exercise]


/-- The amended section 173 names exactly these three courts. The finite
type prevents the inherent power from being attributed to an unlisted court. -/
inductive Section173Court where
  | constitutionalCourt
  | supremeCourtOfAppeal
  | highCourt
  deriving DecidableEq, Repr

/-- One court's section 173 authority and its two distinct powers. The
interests-of-justice condition applies when either power is exercised. -/
structure Section173Authority where
  court : Section173Court
  protectsAndRegulatesOwnProcess : Prop
  developsCommonLaw : Prop
  interestsOfJusticeConsidered : Prop

def Section173Authority.valid (a : Section173Authority) : Prop :=
  a.court = .constitutionalCourt ∨
  a.court = .supremeCourtOfAppeal ∨
  a.court = .highCourt

def Section173Authority.exerciseCompliant (a : Section173Authority) : Prop :=
  (a.protectsAndRegulatesOwnProcess ∨ a.developsCommonLaw) →
    a.interestsOfJusticeConsidered

theorem section173_authority_is_limited_to_three_named_courts
    (a : Section173Authority) (h : a.valid) :
    a.court = .constitutionalCourt ∨
    a.court = .supremeCourtOfAppeal ∨
    a.court = .highCourt := h

theorem section173_process_regulation_requires_interests_of_justice
    (a : Section173Authority) (h : a.exerciseCompliant)
    (hExercises : a.protectsAndRegulatesOwnProcess) :
    a.interestsOfJusticeConsidered :=
  h (Or.inl hExercises)

theorem section173_common_law_development_requires_interests_of_justice
    (a : Section173Authority) (h : a.exerciseCompliant)
    (hDevelops : a.developsCommonLaw) :
    a.interestsOfJusticeConsidered :=
  h (Or.inr hDevelops)

theorem section173_either_inherent_power_requires_interests_of_justice
    (a : Section173Authority) (h : a.exerciseCompliant)
    (hExercises : a.protectsAndRegulatesOwnProcess ∨ a.developsCommonLaw) :
    a.interestsOfJusticeConsidered := h hExercises

/-- The Constitutional Court, SCA and High Court each receive a separate
positive authority witness. Possession does not require current exercise. -/
def section173_constitutional_court_authority : Section173Authority where
  court := .constitutionalCourt
  protectsAndRegulatesOwnProcess := False
  developsCommonLaw := False
  interestsOfJusticeConsidered := False

def section173_supreme_court_of_appeal_authority : Section173Authority where
  court := .supremeCourtOfAppeal
  protectsAndRegulatesOwnProcess := False
  developsCommonLaw := False
  interestsOfJusticeConsidered := False

def section173_high_court_authority : Section173Authority where
  court := .highCourt
  protectsAndRegulatesOwnProcess := False
  developsCommonLaw := False
  interestsOfJusticeConsidered := False

theorem section173_constitutional_court_has_inherent_authority :
    section173_constitutional_court_authority.valid := by
  simp [Section173Authority.valid, section173_constitutional_court_authority]

theorem section173_supreme_court_of_appeal_has_inherent_authority :
    section173_supreme_court_of_appeal_authority.valid := by
  simp [Section173Authority.valid, section173_supreme_court_of_appeal_authority]

theorem section173_high_court_has_inherent_authority :
    section173_high_court_authority.valid := by
  simp [Section173Authority.valid, section173_high_court_authority]

/-- A court may exercise the process-regulation power when the interests
of justice are considered. -/
def section173_process_regulation_with_justice : Section173Authority where
  court := .constitutionalCourt
  protectsAndRegulatesOwnProcess := True
  developsCommonLaw := False
  interestsOfJusticeConsidered := True

theorem section173_process_regulation_with_justice_is_compliant :
    section173_process_regulation_with_justice.valid ∧
      section173_process_regulation_with_justice.exerciseCompliant := by
  simp [Section173Authority.valid, Section173Authority.exerciseCompliant,
    section173_process_regulation_with_justice]

/-- A court may exercise the common-law-development power when the
interests of justice are considered. -/
def section173_common_law_development_with_justice : Section173Authority where
  court := .supremeCourtOfAppeal
  protectsAndRegulatesOwnProcess := False
  developsCommonLaw := True
  interestsOfJusticeConsidered := True

theorem section173_common_law_development_with_justice_is_compliant :
    section173_common_law_development_with_justice.valid ∧
      section173_common_law_development_with_justice.exerciseCompliant := by
  simp [Section173Authority.valid, Section173Authority.exerciseCompliant,
    section173_common_law_development_with_justice]

/-- The interests-of-justice condition is not optional when a listed court
exercises the process-regulation power. -/
def section173_process_regulation_without_justice : Section173Authority where
  court := .highCourt
  protectsAndRegulatesOwnProcess := True
  developsCommonLaw := False
  interestsOfJusticeConsidered := False

theorem section173_process_regulation_without_justice_is_invalid :
    ¬ section173_process_regulation_without_justice.exerciseCompliant := by
  simp [Section173Authority.exerciseCompliant,
    section173_process_regulation_without_justice]

/-- The interests-of-justice condition is not optional when a listed court
exercises the common-law-development power. -/
def section173_common_law_development_without_justice : Section173Authority where
  court := .highCourt
  protectsAndRegulatesOwnProcess := False
  developsCommonLaw := True
  interestsOfJusticeConsidered := False

theorem section173_common_law_development_without_justice_is_invalid :
    ¬ section173_common_law_development_without_justice.exerciseCompliant := by
  simp [Section173Authority.exerciseCompliant,
    section173_common_law_development_without_justice]

/-- Section 174(4)(a): the Judicial Service Commission's initial list
contains exactly three more names than the number of Constitutional Court
appointments to be made. This is an arithmetic constraint, not merely the
presence of a list. -/
structure ConstitutionalCourtNomineeList where
  appointmentsToBeMade : Nat
  initialNomineeCount : Nat

def ConstitutionalCourtNomineeList.compliant
    (l : ConstitutionalCourtNomineeList) : Prop :=
  l.initialNomineeCount = l.appointmentsToBeMade + 3

theorem section174_initial_nominee_list_has_exactly_three_extra_names
    (l : ConstitutionalCourtNomineeList)
    (h : l.compliant) :
    l.initialNomineeCount = l.appointmentsToBeMade + 3 := h

def section174_nominee_list_for_any_appointment_count
    (n : Nat) : ConstitutionalCourtNomineeList where
  appointmentsToBeMade := n
  initialNomineeCount := n + 3

theorem section174_three_extra_names_suffice_for_every_count
    (n : Nat) :
    (section174_nominee_list_for_any_appointment_count n).compliant := by
  simp [ConstitutionalCourtNomineeList.compliant,
    section174_nominee_list_for_any_appointment_count]

def section174_nominee_list_one_short :
    ConstitutionalCourtNomineeList where
  appointmentsToBeMade := 4
  initialNomineeCount := 6

theorem section174_two_extra_names_are_insufficient :
    ¬ section174_nominee_list_one_short.compliant := by
  simp [ConstitutionalCourtNomineeList.compliant,
    section174_nominee_list_one_short]

def section174_nominee_list_one_excess :
    ConstitutionalCourtNomineeList where
  appointmentsToBeMade := 4
  initialNomineeCount := 8

theorem section174_four_extra_names_do_not_meet_exact_list_rule :
    ¬ section174_nominee_list_one_excess.compliant := by
  simp [ConstitutionalCourtNomineeList.compliant,
    section174_nominee_list_one_excess]

/-- Section 174(3): the President acts as head of the national executive.
The consultation routes are deliberately distinct: party leaders in the
National Assembly are consulted for the Chief Justice and Deputy Chief
Justice, but not specified as a consultation condition for the SCA President
and Deputy President. -/
structure SeniorJudicialAppointmentConsultation where
  presidentActsAsHeadOfNationalExecutive : Prop
  appointmentIsChiefJusticeOrDeputyChiefJustice : Prop
  appointmentIsSCAPresidentOrDeputyPresident : Prop
  presidentAppoints : Prop
  JudicialServiceCommissionConsulted : Prop
  NationalAssemblyPartyLeadersConsulted : Prop

def SeniorJudicialAppointmentConsultation.compliant
    (a : SeniorJudicialAppointmentConsultation) : Prop :=
  a.presidentActsAsHeadOfNationalExecutive ∧
  ((a.appointmentIsChiefJusticeOrDeputyChiefJustice →
      a.presidentAppoints ∧ a.JudicialServiceCommissionConsulted ∧
        a.NationalAssemblyPartyLeadersConsulted) ∧
    (a.appointmentIsSCAPresidentOrDeputyPresident →
      a.presidentAppoints ∧ a.JudicialServiceCommissionConsulted))

theorem section174_senior_appointment_consultation_routes
    (a : SeniorJudicialAppointmentConsultation)
    (h : a.compliant) :
    a.presidentActsAsHeadOfNationalExecutive ∧
    (a.appointmentIsChiefJusticeOrDeputyChiefJustice →
      a.presidentAppoints ∧ a.JudicialServiceCommissionConsulted ∧
        a.NationalAssemblyPartyLeadersConsulted) ∧
    (a.appointmentIsSCAPresidentOrDeputyPresident →
      a.presidentAppoints ∧ a.JudicialServiceCommissionConsulted) :=
  h

def section174_sca_route_without_party_leader_consultation :
    SeniorJudicialAppointmentConsultation where
  presidentActsAsHeadOfNationalExecutive := True
  appointmentIsChiefJusticeOrDeputyChiefJustice := False
  appointmentIsSCAPresidentOrDeputyPresident := True
  presidentAppoints := True
  JudicialServiceCommissionConsulted := True
  NationalAssemblyPartyLeadersConsulted := False

theorem section174_sca_route_does_not_require_party_leader_consultation :
    section174_sca_route_without_party_leader_consultation.compliant := by
  simp [SeniorJudicialAppointmentConsultation.compliant,
    section174_sca_route_without_party_leader_consultation]

def section174_chief_justice_route_without_party_leader_consultation :
    SeniorJudicialAppointmentConsultation where
  presidentActsAsHeadOfNationalExecutive := True
  appointmentIsChiefJusticeOrDeputyChiefJustice := True
  appointmentIsSCAPresidentOrDeputyPresident := False
  presidentAppoints := True
  JudicialServiceCommissionConsulted := True
  NationalAssemblyPartyLeadersConsulted := False

theorem section174_chief_justice_route_requires_party_leader_consultation :
    ¬ section174_chief_justice_route_without_party_leader_consultation.compliant := by
  simp [SeniorJudicialAppointmentConsultation.compliant,
    section174_chief_justice_route_without_party_leader_consultation]

/-- Section 174: appointment routes for the senior judiciary, other
Constitutional Court judges, other judges and judicial officers. -/
inductive JudicialAppointmentRoute where
  | chiefJusticeOrDeputyChiefJustice
  | supremeCourtOfAppealPresidentOrDeputyPresident
  | otherConstitutionalCourtJudge
  | judgeOfAnotherCourt
  | otherJudicialOfficer
  deriving DecidableEq, Repr

structure DetailedJudicialAppointment where
  route : JudicialAppointmentRoute
  appropriatelyQualifiedAndFitAndProper : Prop
  constitutionalCourtAppointeeIsSouthAfricanCitizen : Prop
  broadRacialAndGenderCompositionConsidered : Prop
  presidentAppoints : Prop
  consultsJSC : Prop
  consultsNationalAssemblyPartyLeaders : Prop
  consultsChiefJustice : Prop
  JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade : Prop
  presidentMayAppointFromInitialList : Prop
  anyNomineeUnacceptableAndAppointmentRemains : Prop
  presidentGivesReasonsForUnacceptableNominees : Prop
  JSCProvidesSupplementaryNominees : Prop
  remainingAppointmentsFromSupplementedList : Prop
  appointmentOnJSCAdvice : Prop
  otherOfficerPersonnelActionsGovernedByNationalAct : Prop
  otherOfficerAppointmentsWithoutFavourOrPrejudice : Prop
  otherOfficerPromotionsWithoutFavourOrPrejudice : Prop
  otherOfficerTransfersWithoutFavourOrPrejudice : Prop
  otherOfficerDismissalsWithoutFavourOrPrejudice : Prop
  otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice : Prop
  oathTakenUnderSchedule2BeforeFunctions : Prop

def DetailedJudicialAppointment.valid
    (a : DetailedJudicialAppointment) : Prop :=
  a.appropriatelyQualifiedAndFitAndProper ∧
  ((a.route = .chiefJusticeOrDeputyChiefJustice ∨
      a.route = .otherConstitutionalCourtJudge) →
    a.constitutionalCourtAppointeeIsSouthAfricanCitizen) ∧
  a.broadRacialAndGenderCompositionConsidered ∧
  (a.route = .chiefJusticeOrDeputyChiefJustice →
    a.presidentAppoints ∧ a.consultsJSC ∧
      a.consultsNationalAssemblyPartyLeaders) ∧
  (a.route = .supremeCourtOfAppealPresidentOrDeputyPresident →
    a.presidentAppoints ∧ a.consultsJSC) ∧
  (a.route = .otherConstitutionalCourtJudge →
    a.presidentAppoints ∧ a.consultsChiefJustice ∧
      a.consultsNationalAssemblyPartyLeaders ∧
      a.JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade ∧
      a.presidentMayAppointFromInitialList ∧
      (a.anyNomineeUnacceptableAndAppointmentRemains →
        a.presidentGivesReasonsForUnacceptableNominees ∧
        a.JSCProvidesSupplementaryNominees ∧
        a.remainingAppointmentsFromSupplementedList)) ∧
  (a.route = .judgeOfAnotherCourt →
    a.presidentAppoints ∧ a.appointmentOnJSCAdvice) ∧
  (a.route = .otherJudicialOfficer →
    a.otherOfficerPersonnelActionsGovernedByNationalAct ∧
      a.otherOfficerAppointmentsWithoutFavourOrPrejudice ∧
      a.otherOfficerPromotionsWithoutFavourOrPrejudice ∧
      a.otherOfficerTransfersWithoutFavourOrPrejudice ∧
      a.otherOfficerDismissalsWithoutFavourOrPrejudice ∧
      a.otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice) ∧
  a.oathTakenUnderSchedule2BeforeFunctions

def section174_cc_leadership_appointment_case
    (isCitizen : Prop) : DetailedJudicialAppointment where
  route := .chiefJusticeOrDeputyChiefJustice
  appropriatelyQualifiedAndFitAndProper := True
  constitutionalCourtAppointeeIsSouthAfricanCitizen := isCitizen
  broadRacialAndGenderCompositionConsidered := True
  presidentAppoints := True
  consultsJSC := True
  consultsNationalAssemblyPartyLeaders := True
  consultsChiefJustice := False
  JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade := False
  presidentMayAppointFromInitialList := False
  anyNomineeUnacceptableAndAppointmentRemains := False
  presidentGivesReasonsForUnacceptableNominees := False
  JSCProvidesSupplementaryNominees := False
  remainingAppointmentsFromSupplementedList := False
  appointmentOnJSCAdvice := False
  otherOfficerPersonnelActionsGovernedByNationalAct := False
  otherOfficerAppointmentsWithoutFavourOrPrejudice := False
  otherOfficerPromotionsWithoutFavourOrPrejudice := False
  otherOfficerTransfersWithoutFavourOrPrejudice := False
  otherOfficerDismissalsWithoutFavourOrPrejudice := False
  otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice := False
  oathTakenUnderSchedule2BeforeFunctions := True

theorem section174_constitutional_court_leadership_requires_citizenship :
    ¬ (section174_cc_leadership_appointment_case False).valid := by
  simp [DetailedJudicialAppointment.valid,
    section174_cc_leadership_appointment_case]

theorem section174_citizen_constitutional_court_leadership_is_eligible :
    (section174_cc_leadership_appointment_case True).valid := by
  simp [DetailedJudicialAppointment.valid,
    section174_cc_leadership_appointment_case]

def section174_cc_other_judge_without_rejection :
    DetailedJudicialAppointment where
  route := .otherConstitutionalCourtJudge
  appropriatelyQualifiedAndFitAndProper := True
  constitutionalCourtAppointeeIsSouthAfricanCitizen := True
  broadRacialAndGenderCompositionConsidered := True
  presidentAppoints := True
  consultsJSC := False
  consultsNationalAssemblyPartyLeaders := True
  consultsChiefJustice := True
  JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade := True
  presidentMayAppointFromInitialList := True
  anyNomineeUnacceptableAndAppointmentRemains := False
  presidentGivesReasonsForUnacceptableNominees := False
  JSCProvidesSupplementaryNominees := False
  remainingAppointmentsFromSupplementedList := False
  appointmentOnJSCAdvice := False
  otherOfficerPersonnelActionsGovernedByNationalAct := False
  otherOfficerAppointmentsWithoutFavourOrPrejudice := False
  otherOfficerPromotionsWithoutFavourOrPrejudice := False
  otherOfficerTransfersWithoutFavourOrPrejudice := False
  otherOfficerDismissalsWithoutFavourOrPrejudice := False
  otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice := False
  oathTakenUnderSchedule2BeforeFunctions := True

theorem section174_supplementary_list_is_conditional :
    section174_cc_other_judge_without_rejection.valid := by
  simp [DetailedJudicialAppointment.valid,
    section174_cc_other_judge_without_rejection]

def section174_cc_other_judge_rejection_without_supplement :
    DetailedJudicialAppointment where
  route := .otherConstitutionalCourtJudge
  appropriatelyQualifiedAndFitAndProper := True
  constitutionalCourtAppointeeIsSouthAfricanCitizen := True
  broadRacialAndGenderCompositionConsidered := True
  presidentAppoints := True
  consultsJSC := False
  consultsNationalAssemblyPartyLeaders := True
  consultsChiefJustice := True
  JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade := True
  presidentMayAppointFromInitialList := True
  anyNomineeUnacceptableAndAppointmentRemains := True
  presidentGivesReasonsForUnacceptableNominees := True
  JSCProvidesSupplementaryNominees := False
  remainingAppointmentsFromSupplementedList := False
  appointmentOnJSCAdvice := False
  otherOfficerPersonnelActionsGovernedByNationalAct := False
  otherOfficerAppointmentsWithoutFavourOrPrejudice := False
  otherOfficerPromotionsWithoutFavourOrPrejudice := False
  otherOfficerTransfersWithoutFavourOrPrejudice := False
  otherOfficerDismissalsWithoutFavourOrPrejudice := False
  otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice := False
  oathTakenUnderSchedule2BeforeFunctions := True

theorem section174_rejection_with_remaining_appointment_requires_supplement :
    ¬ section174_cc_other_judge_rejection_without_supplement.valid := by
  simp [DetailedJudicialAppointment.valid,
    section174_cc_other_judge_rejection_without_supplement]

/-- Section 175: the President has a permissive power to appoint an acting
Deputy Chief Justice or Constitutional Court judge when the relevant office
is vacant or its holder is absent. Exercise of that power requires a
recommendation by the justice Cabinet member acting with the Chief Justice's
concurrence. The separate other-court route is a ministerial appointment
after consultation with the court's senior judge. -/
structure ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice : Prop
  appointmentToActingConstitutionalCourtJudge : Prop
  presidentHasAuthorityToAppointActingJudicialOfficer : Prop
  vacancyOrAbsenceInOffice : Prop
  recommendedByJusticeCabinetMember : Prop
  chiefJusticeConcurs : Prop
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 : Prop
  appointmentToOtherCourt : Prop
  ministerHasAuthorityToAppointActingJudge : Prop
  seniorJudgeConsulted : Prop
  otherCourtAppointmentNeedExists : Prop

def ActingJudicialAppointment.valid
    (a : ActingJudicialAppointment) : Prop :=
  (a.presidentHasAuthorityToAppointActingJudicialOfficer →
    a.vacancyOrAbsenceInOffice ∧
    a.recommendedByJusticeCabinetMember ∧ a.chiefJusticeConcurs) ∧
  ((a.appointmentToActingDeputyChiefJustice ∨
      a.appointmentToActingConstitutionalCourtJudge) →
    a.presidentHasAuthorityToAppointActingJudicialOfficer) ∧
  (a.appointmentToActingDeputyChiefJustice →
    a.actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4) ∧
  (a.appointmentToOtherCourt →
    a.ministerHasAuthorityToAppointActingJudge ∧ a.seniorJudgeConsulted) ∧
  (a.otherCourtAppointmentNeedExists →
    a.appointmentToOtherCourt ∧ a.ministerHasAuthorityToAppointActingJudge ∧
      a.seniorJudgeConsulted)

def section175_acting_constitutional_court_judge_without_s1744_status :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := True
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := True
  recommendedByJusticeCabinetMember := True
  chiefJusticeConcurs := True
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_acting_constitutional_court_judge_has_no_s1744_rank_condition :
    section175_acting_constitutional_court_judge_without_s1744_status.valid ∧
      ¬ section175_acting_constitutional_court_judge_without_s1744_status.actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := by
  simp [ActingJudicialAppointment.valid,
    section175_acting_constitutional_court_judge_without_s1744_status]

def section175_acting_deputy_without_s1744_status :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := True
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := True
  recommendedByJusticeCabinetMember := True
  chiefJusticeConcurs := True
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_acting_deputy_without_s1744_status_is_invalid :
    ¬ section175_acting_deputy_without_s1744_status.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_acting_deputy_without_s1744_status]

def section175_acting_deputy_with_s1744_status :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := True
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := True
  recommendedByJusticeCabinetMember := True
  chiefJusticeConcurs := True
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := True
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_acting_deputy_with_s1744_status_is_valid :
    section175_acting_deputy_with_s1744_status.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_acting_deputy_with_s1744_status]

def section175_presidential_authority_without_appointment :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := True
  recommendedByJusticeCabinetMember := True
  chiefJusticeConcurs := True
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_presidential_appointment_power_is_not_a_duty :
    section175_presidential_authority_without_appointment.valid ∧
      section175_presidential_authority_without_appointment.presidentHasAuthorityToAppointActingJudicialOfficer ∧
      ¬ section175_presidential_authority_without_appointment.appointmentToActingDeputyChiefJustice ∧
      ¬ section175_presidential_authority_without_appointment.appointmentToActingConstitutionalCourtJudge := by
  simp [ActingJudicialAppointment.valid,
    section175_presidential_authority_without_appointment]

/-- The President's discretion is not converted into a duty: even
where the vacancy/absence conditions could exist, the model permits the
President not to make an acting senior-court appointment. -/
def section175_president_does_not_exercise_discretion :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := True
  recommendedByJusticeCabinetMember := True
  chiefJusticeConcurs := True
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_presidential_power_is_not_a_duty :
    section175_president_does_not_exercise_discretion.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_president_does_not_exercise_discretion]

def section175_acting_senior_appointment_without_vacancy :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := True
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := False
  recommendedByJusticeCabinetMember := True
  chiefJusticeConcurs := True
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := True
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_senior_appointment_without_vacancy_or_absence_is_invalid :
    ¬ section175_acting_senior_appointment_without_vacancy.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_acting_senior_appointment_without_vacancy]

def section175_other_court_acting_judge :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := False
  vacancyOrAbsenceInOffice := False
  recommendedByJusticeCabinetMember := False
  chiefJusticeConcurs := False
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := True
  ministerHasAuthorityToAppointActingJudge := True
  seniorJudgeConsulted := True
  otherCourtAppointmentNeedExists := True

theorem section175_other_court_acting_judge_is_valid :
    section175_other_court_acting_judge.valid := by
  simp [ActingJudicialAppointment.valid, section175_other_court_acting_judge]

def section175_other_court_authority_without_appointment :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := False
  vacancyOrAbsenceInOffice := False
  recommendedByJusticeCabinetMember := False
  chiefJusticeConcurs := False
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := True
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_no_other_court_appointment_need_is_valid :
    section175_other_court_authority_without_appointment.valid ∧
      section175_other_court_authority_without_appointment.ministerHasAuthorityToAppointActingJudge ∧
      ¬ section175_other_court_authority_without_appointment.appointmentToOtherCourt := by
  simp [ActingJudicialAppointment.valid,
    section175_other_court_authority_without_appointment]


/-- The Seventeenth Amendment's section 175(1) route is conditional on
all three predicates: vacancy/absence, justice-Cabinet-member recommendation
and Chief Justice concurrence. -/
def section175_senior_appointment_without_recommendation :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := True
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := True
  recommendedByJusticeCabinetMember := False
  chiefJusticeConcurs := True
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_senior_appointment_without_recommendation_is_invalid :
    ¬ section175_senior_appointment_without_recommendation.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_senior_appointment_without_recommendation]

def section175_senior_appointment_without_chief_justice_concurrence :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := True
  presidentHasAuthorityToAppointActingJudicialOfficer := True
  vacancyOrAbsenceInOffice := True
  recommendedByJusticeCabinetMember := True
  chiefJusticeConcurs := False
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := False
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := False

theorem section175_senior_appointment_without_chief_justice_concurrence_is_invalid :
    ¬ section175_senior_appointment_without_chief_justice_concurrence.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_senior_appointment_without_chief_justice_concurrence]

def section175_other_court_appointment_without_senior_judge_consultation :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := False
  vacancyOrAbsenceInOffice := False
  recommendedByJusticeCabinetMember := False
  chiefJusticeConcurs := False
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := True
  ministerHasAuthorityToAppointActingJudge := True
  seniorJudgeConsulted := False
  otherCourtAppointmentNeedExists := True

theorem section175_other_court_appointment_without_senior_judge_consultation_is_invalid :
    ¬ section175_other_court_appointment_without_senior_judge_consultation.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_other_court_appointment_without_senior_judge_consultation]

def section175_other_court_appointment_without_ministerial_authority :
    ActingJudicialAppointment where
  appointmentToActingDeputyChiefJustice := False
  appointmentToActingConstitutionalCourtJudge := False
  presidentHasAuthorityToAppointActingJudicialOfficer := False
  vacancyOrAbsenceInOffice := False
  recommendedByJusticeCabinetMember := False
  chiefJusticeConcurs := False
  actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 := False
  appointmentToOtherCourt := True
  ministerHasAuthorityToAppointActingJudge := False
  seniorJudgeConsulted := True
  otherCourtAppointmentNeedExists := True

theorem section175_other_court_appointment_without_ministerial_authority_is_invalid :
    ¬ section175_other_court_appointment_without_ministerial_authority.valid := by
  simp [ActingJudicialAppointment.valid,
    section175_other_court_appointment_without_ministerial_authority]

/-- Section 176: other judges remain in office until statutory discharge
from active service; judicial remuneration is constitutionally protected. -/
structure JudicialTenureAndRemuneration where
  constitutionalCourtYearsInOffice : Nat
  constitutionalCourtAgeAtEnd : Nat
  constitutionalCourtTermNonRenewable : Prop
  termExtendedByAct : Prop
  otherJudgeStillInOffice : Prop
  otherJudgeDischargedUnderNationalAct : Prop
  judicialSalariesAllowancesBenefitsNotReduced : Prop

def JudicialTenureAndRemuneration.valid
    (t : JudicialTenureAndRemuneration) : Prop :=
  (((t.constitutionalCourtYearsInOffice = 12 ∧
      t.constitutionalCourtAgeAtEnd ≤ 70) ∨
    (t.constitutionalCourtAgeAtEnd = 70 ∧
      t.constitutionalCourtYearsInOffice ≤ 12)) ∨ t.termExtendedByAct) ∧
  t.constitutionalCourtTermNonRenewable ∧
  (t.otherJudgeStillInOffice ↔
    ¬ t.otherJudgeDischargedUnderNationalAct) ∧
  t.judicialSalariesAllowancesBenefitsNotReduced

theorem section176_other_judges_hold_office_until_statutory_discharge
    (t : JudicialTenureAndRemuneration) (h : t.valid) :
    t.otherJudgeStillInOffice ↔
      ¬ t.otherJudgeDischargedUnderNationalAct :=
  h.2.2.1

/-- A non-Constitutional Court judge who has not been discharged under an
Act of Parliament remains in office. Section 176(2) does not require every
other judge to undergo a discharge event. -/
def section176_other_judge_not_yet_discharged :
    JudicialTenureAndRemuneration where
  constitutionalCourtYearsInOffice := 12
  constitutionalCourtAgeAtEnd := 70
  constitutionalCourtTermNonRenewable := True
  termExtendedByAct := False
  otherJudgeStillInOffice := True
  otherJudgeDischargedUnderNationalAct := False
  judicialSalariesAllowancesBenefitsNotReduced := True

theorem section176_other_judge_not_yet_discharged_is_valid :
    section176_other_judge_not_yet_discharged.valid := by
  simp [JudicialTenureAndRemuneration.valid,
    section176_other_judge_not_yet_discharged]

def section176_other_judge_discharged_under_act :
    JudicialTenureAndRemuneration where
  constitutionalCourtYearsInOffice := 12
  constitutionalCourtAgeAtEnd := 70
  constitutionalCourtTermNonRenewable := True
  termExtendedByAct := False
  otherJudgeStillInOffice := False
  otherJudgeDischargedUnderNationalAct := True
  judicialSalariesAllowancesBenefitsNotReduced := True

theorem section176_other_judge_discharged_under_act_is_valid :
    section176_other_judge_discharged_under_act.valid := by
  simp [JudicialTenureAndRemuneration.valid,
    section176_other_judge_discharged_under_act]

/-- Section 177: removal requires both a JSC finding on a specified ground
and a two-thirds National Assembly resolution; suspension is separate. -/
structure JudicialRemoval where
  JSCFindsIncapacity : Prop
  JSCFindsGrossIncompetence : Prop
  JSCFindsGrossMisconduct : Prop
  nationalAssemblyVotesForRemoval : Nat
  totalNationalAssemblyMembers : Nat
  removalResolutionAdopted : Prop
  presidentRemovesJudge : Prop
  JSCProcedurePending : Prop
  JSCAdvisesSuspension : Prop
  presidentSuspendsJudge : Prop

def JudicialRemoval.valid (r : JudicialRemoval) : Prop :=
  (r.removalResolutionAdopted →
    (r.JSCFindsIncapacity ∨ r.JSCFindsGrossIncompetence ∨
      r.JSCFindsGrossMisconduct) ∧
    (0 < r.totalNationalAssemblyMembers ∧
      r.nationalAssemblyVotesForRemoval ≤ r.totalNationalAssemblyMembers ∧
      r.nationalAssemblyVotesForRemoval * 3 ≥
        r.totalNationalAssemblyMembers * 2) ∧
    r.presidentRemovesJudge) ∧
  (r.presidentRemovesJudge →
    r.removalResolutionAdopted ∧
    (r.JSCFindsIncapacity ∨ r.JSCFindsGrossIncompetence ∨
      r.JSCFindsGrossMisconduct) ∧
    (0 < r.totalNationalAssemblyMembers ∧
      r.nationalAssemblyVotesForRemoval ≤ r.totalNationalAssemblyMembers ∧
      r.nationalAssemblyVotesForRemoval * 3 ≥
        r.totalNationalAssemblyMembers * 2)) ∧
  (r.presidentSuspendsJudge →
    r.JSCProcedurePending ∧ r.JSCAdvisesSuspension)

/-- Section 178: Judicial Service Commission composition and decision
rules, including the NCOP provincial support threshold. -/
structure JudicialServiceCommissionComposition where
  chiefJusticePresides : Prop
  supremeCourtOfAppealPresidentIncluded : Prop
  judgePresidentDesignatedByJudgesPresidents : Prop
  justiceCabinetMemberOrAlternateIncluded : Prop
  practisingAdvocatesNominatedAndAppointed : Nat
  practisingAttorneysNominatedAndAppointed : Nat
  lawTeacherDesignatedByUniversityTeachers : Prop
  nationalAssemblyDesignees : Nat
  oppositionMembersAmongAssemblyDesignees : Nat
  NCOPPermanentDelegates : Nat
  provincesSupportingNCOPDesignation : Nat
  presidentialDesigneesAfterPartyConsultation : Nat
  divisionMatterUnderConsideration : Prop
  judgePresidentParticipatesWhenRelevant : Prop
  judgePresidentAlternateParticipatesWhenRelevant : Prop
  judgePresidentAlternateDesignatedByJudgePresident : Prop
  provincialPremierParticipatesWhenRelevant : Prop
  provincialPremierAlternateParticipatesWhenRelevant : Prop
  provincialPremierAlternateDesignatedByPremier : Prop
  commissionDecisionsSupportedByMajority : Prop
  nonAppointmentBusinessExcludesAssemblyAndNCOPDesignees : Prop
  commissionHasConstitutionalAndStatutoryPowers : Prop
  mayAdviseNationalGovernmentOnJudiciaryAndJustice : Prop

def JudicialServiceCommissionComposition.valid
    (j : JudicialServiceCommissionComposition) : Prop :=
  j.chiefJusticePresides ∧ j.supremeCourtOfAppealPresidentIncluded ∧
  j.judgePresidentDesignatedByJudgesPresidents ∧
  j.justiceCabinetMemberOrAlternateIncluded ∧
  j.practisingAdvocatesNominatedAndAppointed = 2 ∧
  j.practisingAttorneysNominatedAndAppointed = 2 ∧
  j.lawTeacherDesignatedByUniversityTeachers ∧
  j.nationalAssemblyDesignees = 6 ∧
  j.oppositionMembersAmongAssemblyDesignees ≥ 3 ∧
  j.NCOPPermanentDelegates = 4 ∧
  j.provincesSupportingNCOPDesignation ≥ 6 ∧
  j.presidentialDesigneesAfterPartyConsultation = 4 ∧
  (j.divisionMatterUnderConsideration →
    (j.judgePresidentParticipatesWhenRelevant ∨
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.judgePresidentAlternateParticipatesWhenRelevant →
      j.judgePresidentAlternateDesignatedByJudgePresident) ∧
    ¬ (j.judgePresidentParticipatesWhenRelevant ∧
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierParticipatesWhenRelevant ∨
      j.provincialPremierAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierAlternateParticipatesWhenRelevant →
      j.provincialPremierAlternateDesignatedByPremier) ∧
    ¬ (j.provincialPremierParticipatesWhenRelevant ∧
      j.provincialPremierAlternateParticipatesWhenRelevant)) ∧
  j.commissionDecisionsSupportedByMajority ∧
  j.nonAppointmentBusinessExcludesAssemblyAndNCOPDesignees ∧
  j.commissionHasConstitutionalAndStatutoryPowers ∧
  j.mayAdviseNationalGovernmentOnJudiciaryAndJustice

/-- Section 178(1)(k): where a Division-specific matter is considered,
the Judge President and provincial Premier participate, or each may be
represented by an alternate designated by that respective officeholder. -/
theorem section178_one_k_requires_each_division_officeholder_or_validly_designated_alternate
    (j : JudicialServiceCommissionComposition)
    (h : j.valid)
    (hDivisionMatter : j.divisionMatterUnderConsideration) :
    (j.judgePresidentParticipatesWhenRelevant ∨
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.judgePresidentAlternateParticipatesWhenRelevant →
      j.judgePresidentAlternateDesignatedByJudgePresident) ∧
    ¬ (j.judgePresidentParticipatesWhenRelevant ∧
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierParticipatesWhenRelevant ∨
      j.provincialPremierAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierAlternateParticipatesWhenRelevant →
      j.provincialPremierAlternateDesignatedByPremier) ∧
    ¬ (j.provincialPremierParticipatesWhenRelevant ∧
      j.provincialPremierAlternateParticipatesWhenRelevant) := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hDivision,
    _, _, _, _⟩
  exact hDivision hDivisionMatter

/-- Stable audit anchor retained for the earlier subsection (1)(k)
alternate-designation theorem; the strengthened statement now makes the
Division-specific trigger and each conditional designation explicit. -/
theorem section178_one_k_allows_each_officeholder_to_designate_alternate
    (j : JudicialServiceCommissionComposition)
    (h : j.valid)
    (hDivisionMatter : j.divisionMatterUnderConsideration) :
    (j.judgePresidentParticipatesWhenRelevant ∨
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.judgePresidentAlternateParticipatesWhenRelevant →
      j.judgePresidentAlternateDesignatedByJudgePresident) ∧
    ¬ (j.judgePresidentParticipatesWhenRelevant ∧
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierParticipatesWhenRelevant ∨
      j.provincialPremierAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierAlternateParticipatesWhenRelevant →
      j.provincialPremierAlternateDesignatedByPremier) ∧
    ¬ (j.provincialPremierParticipatesWhenRelevant ∧
      j.provincialPremierAlternateParticipatesWhenRelevant) :=
  section178_one_k_requires_each_division_officeholder_or_validly_designated_alternate
    j h hDivisionMatter

/-- Section 178(1)(d): the justice Cabinet member is included, or an
alternate designated by that Cabinet member. The alternate is not a member
of the separate subsection (8) alternate categories. -/
structure JudicialServiceCommissionJusticeMember where
  cabinetMemberParticipates : Prop
  cabinetMemberAlternateParticipates : Prop
  alternateDesignatedByCabinetMember : Prop

def JudicialServiceCommissionJusticeMember.valid
    (m : JudicialServiceCommissionJusticeMember) : Prop :=
  (m.cabinetMemberParticipates ∨ m.cabinetMemberAlternateParticipates) ∧
  ¬ (m.cabinetMemberParticipates ∧ m.cabinetMemberAlternateParticipates) ∧
  (m.cabinetMemberAlternateParticipates →
    m.alternateDesignatedByCabinetMember)

theorem section178_justice_member_alternate_requires_ministerial_designation
    (m : JudicialServiceCommissionJusticeMember)
    (h : m.valid)
    (hAlternate : m.cabinetMemberAlternateParticipates) :
    m.alternateDesignatedByCabinetMember :=
  h.2.2 hAlternate

def section178_justice_cabinet_member_alternate_case :
    JudicialServiceCommissionJusticeMember where
  cabinetMemberParticipates := False
  cabinetMemberAlternateParticipates := True
  alternateDesignatedByCabinetMember := True

theorem section178_justice_cabinet_member_may_be_represented_by_designated_alternate :
    section178_justice_cabinet_member_alternate_case.valid := by
  simp [JudicialServiceCommissionJusticeMember.valid,
    section178_justice_cabinet_member_alternate_case]

def section178_justice_member_and_alternate_both_participating :
    JudicialServiceCommissionJusticeMember where
  cabinetMemberParticipates := True
  cabinetMemberAlternateParticipates := True
  alternateDesignatedByCabinetMember := True

theorem section178_justice_member_and_alternate_are_not_both_members :
    ¬ section178_justice_member_and_alternate_both_participating.valid := by
  simp [JudicialServiceCommissionJusticeMember.valid,
    section178_justice_member_and_alternate_both_participating]

/-- Section 178(7) as inserted by the Second Amendment (1998), before
the Sixth Amendment's office-title substitutions. The two original routes
must remain distinct from the later Chief Justice / SCA President wording. -/
structure SecondAmendmentSection178Seven where
  chiefJusticeTemporarilyUnable : Prop
  deputyChiefJusticeActsAsAlternate : Prop
  constitutionalCourtPresidentTemporarilyUnable : Prop
  deputyPresidentOfConstitutionalCourtActsAsAlternate : Prop

def SecondAmendmentSection178Seven.valid
    (a : SecondAmendmentSection178Seven) : Prop :=
  (a.chiefJusticeTemporarilyUnable →
    a.deputyChiefJusticeActsAsAlternate) ∧
  (a.constitutionalCourtPresidentTemporarilyUnable →
    a.deputyPresidentOfConstitutionalCourtActsAsAlternate)

theorem second_amendment_section178_seven_deputy_chief_justice_acts_when_required
    (a : SecondAmendmentSection178Seven)
    (h : a.valid)
    (hUnable : a.chiefJusticeTemporarilyUnable) :
    a.deputyChiefJusticeActsAsAlternate :=
  h.1 hUnable

theorem second_amendment_section178_seven_deputy_constitutional_court_president_acts_when_required
    (a : SecondAmendmentSection178Seven)
    (h : a.valid)
    (hUnable : a.constitutionalCourtPresidentTemporarilyUnable) :
    a.deputyPresidentOfConstitutionalCourtActsAsAlternate :=
  h.2 hUnable

/-- Section 178(7) after the Sixth Amendment's office-title substitutions:
deputies act as automatic alternates for the Chief Justice and the President
of the Supreme Court of Appeal when either is temporarily unable to serve. -/
structure JudicialServiceCommissionDeputyAlternates where
  chiefJusticeTemporarilyUnable : Prop
  deputyChiefJusticeActsAsAlternate : Prop
  supremeCourtOfAppealPresidentTemporarilyUnable : Prop
  deputyPresidentOfSupremeCourtOfAppealActsAsAlternate : Prop

def JudicialServiceCommissionDeputyAlternates.compliant
    (a : JudicialServiceCommissionDeputyAlternates) : Prop :=
  (a.chiefJusticeTemporarilyUnable →
    a.deputyChiefJusticeActsAsAlternate) ∧
  (a.supremeCourtOfAppealPresidentTemporarilyUnable →
    a.deputyPresidentOfSupremeCourtOfAppealActsAsAlternate)

theorem section178_seven_deputy_chief_justice_acts_when_required
    (a : JudicialServiceCommissionDeputyAlternates)
    (h : a.compliant)
    (hUnable : a.chiefJusticeTemporarilyUnable) :
    a.deputyChiefJusticeActsAsAlternate :=
  h.1 hUnable

theorem section178_seven_deputy_sca_president_acts_when_required
    (a : JudicialServiceCommissionDeputyAlternates)
    (h : a.compliant)
    (hUnable : a.supremeCourtOfAppealPresidentTemporarilyUnable) :
    a.deputyPresidentOfSupremeCourtOfAppealActsAsAlternate :=
  h.2 hUnable

/-- The five member categories covered by section 178(8): the
President's designees under subsection (1)(j), the Judge President designated
by the Judges Presidents under (c), practising advocates under (e),
practising attorneys under (f), and the law teacher under (g). The Minister's
alternate under (d) and conditional Division members under (k) are governed
by their own subsection (1) wording, not this subsection (8) list. -/
inductive JudicialServiceCommissionAlternateCategory where
  | presidentiallyDesignatedMember
  | judgePresidentDesignatedByJudgesPresidents
  | practisingAdvocate
  | practisingAttorney
  | lawTeacher
  deriving DecidableEq, Repr

/-- Section 178(8) permits an alternate for each specified member, but does
not require an alternate to be appointed. An appointment is valid only if
made in the same manner as the original designation and only to serve when
the member is temporarily unable for a constitutionally sufficient reason. -/
inductive JudicialServiceCommissionAlternateReason where
  | incapacity
  | absenceFromRepublic
  | otherSufficientReason
  deriving DecidableEq, Repr

structure JudicialServiceCommissionAlternateAppointment where
  category : JudicialServiceCommissionAlternateCategory
  designatedByOriginalAppointingOrNominatingAuthority : Prop
  designatedInSameMannerAsOriginal : Prop
  originalMemberTemporarilyUnable : Prop
  reason : JudicialServiceCommissionAlternateReason

def JudicialServiceCommissionAlternateAppointment.permitted
    (a : JudicialServiceCommissionAlternateAppointment) : Prop :=
  a.designatedByOriginalAppointingOrNominatingAuthority ∧
  a.designatedInSameMannerAsOriginal ∧
  a.originalMemberTemporarilyUnable

theorem section178_eight_alternate_requires_same_manner_and_temporary_inability
    (a : JudicialServiceCommissionAlternateAppointment)
    (h : a.permitted) :
    a.designatedInSameMannerAsOriginal ∧
      a.originalMemberTemporarilyUnable :=
  ⟨h.2.1, h.2.2⟩

/-- Section 178(3): NCOP-designated members serve until they are
replaced together or a vacancy occurs in their number; other members serve
until replaced by the authority that designated or nominated them. -/
structure JudicialServiceCommissionMemberTenure where
  NCOPMembersStillServing : Prop
  NCOPMembersReplacedTogether : Prop
  VacancyOccurredInNCOPMemberNumber : Prop
  OtherMembersStillServing : Prop
  OtherMembersReplacedByDesignatingOrNominatingAuthority : Prop

def JudicialServiceCommissionMemberTenure.valid
    (t : JudicialServiceCommissionMemberTenure) : Prop :=
  (t.NCOPMembersStillServing ↔
    ¬ t.NCOPMembersReplacedTogether ∧
      ¬ t.VacancyOccurredInNCOPMemberNumber) ∧
  (t.OtherMembersStillServing ↔
    ¬ t.OtherMembersReplacedByDesignatingOrNominatingAuthority)

theorem section178_three_NCOP_member_tenure_ends_on_joint_replacement_or_vacancy
    (t : JudicialServiceCommissionMemberTenure) (h : t.valid) :
    (t.NCOPMembersStillServing ↔
      ¬ t.NCOPMembersReplacedTogether ∧
        ¬ t.VacancyOccurredInNCOPMemberNumber) :=
  h.1

theorem section178_three_other_member_tenure_ends_on_replacement
    (t : JudicialServiceCommissionMemberTenure) (h : t.valid) :
    (t.OtherMembersStillServing ↔
      ¬ t.OtherMembersReplacedByDesignatingOrNominatingAuthority) :=
  h.2


def section178_members_before_tenure_ending_event :
    JudicialServiceCommissionMemberTenure where
  NCOPMembersStillServing := True
  NCOPMembersReplacedTogether := False
  VacancyOccurredInNCOPMemberNumber := False
  OtherMembersStillServing := True
  OtherMembersReplacedByDesignatingOrNominatingAuthority := False

theorem section178_members_remain_in_office_before_replacement_or_vacancy :
    section178_members_before_tenure_ending_event.valid := by
  simp [JudicialServiceCommissionMemberTenure.valid,
    section178_members_before_tenure_ending_event]

def section178_ncop_members_still_serving_after_vacancy :
    JudicialServiceCommissionMemberTenure where
  NCOPMembersStillServing := True
  NCOPMembersReplacedTogether := False
  VacancyOccurredInNCOPMemberNumber := True
  OtherMembersStillServing := True
  OtherMembersReplacedByDesignatingOrNominatingAuthority := False

theorem section178_ncop_membership_ends_on_vacancy :
    ¬ section178_ncop_members_still_serving_after_vacancy.valid := by
  simp [JudicialServiceCommissionMemberTenure.valid,
    section178_ncop_members_still_serving_after_vacancy]

/-- Section 178(2), (3), (7) and (8): professional nominations,
membership tenure, automatic deputy alternates and optional alternates. -/
structure JudicialServiceCommissionAdditionalRules where
  advocateNominees : Nat
  advocateVacancies : Nat
  advocatesAppointed : Nat
  attorneyNominees : Nat
  attorneyVacancies : Nat
  attorneysAppointed : Nat
  presidentAppointsAllWhenNomineesEqualVacancies : Prop
  consultsProfessionWhenNomineesExceedVacancies : Prop
  appointmentsRepresentProfessionAsWhole : Prop
  memberTenure : JudicialServiceCommissionMemberTenure
  deputyAlternates : JudicialServiceCommissionDeputyAlternates
  optionalAlternateAppointments : List JudicialServiceCommissionAlternateAppointment

def JudicialServiceCommissionAdditionalRules.valid
    (j : JudicialServiceCommissionAdditionalRules) : Prop :=
  j.advocatesAppointed ≤ j.advocateNominees ∧
  j.attorneysAppointed ≤ j.attorneyNominees ∧
  (j.advocateNominees = j.advocateVacancies →
    j.presidentAppointsAllWhenNomineesEqualVacancies ∧
    j.advocatesAppointed = j.advocateVacancies) ∧
  (j.advocateNominees > j.advocateVacancies →
    j.consultsProfessionWhenNomineesExceedVacancies ∧
    j.appointmentsRepresentProfessionAsWhole ∧
    j.advocatesAppointed = j.advocateVacancies) ∧
  (j.attorneyNominees = j.attorneyVacancies →
    j.presidentAppointsAllWhenNomineesEqualVacancies ∧
    j.attorneysAppointed = j.attorneyVacancies) ∧
  (j.attorneyNominees > j.attorneyVacancies →
    j.consultsProfessionWhenNomineesExceedVacancies ∧
    j.appointmentsRepresentProfessionAsWhole ∧
    j.attorneysAppointed = j.attorneyVacancies) ∧
  j.memberTenure.valid ∧
  j.deputyAlternates.compliant ∧
  ∀ alternate, alternate ∈ j.optionalAlternateAppointments →
    alternate.permitted

/-- Section 179(1)(a): the National Director of Public Prosecutions
is appointed by the President acting as head of the national executive. -/
structure NationalDirectorAppointment where
  appointedByPresidentAsHeadOfNationalExecutive : Prop

def NationalDirectorAppointment.valid
    (a : NationalDirectorAppointment) : Prop :=
  a.appointedByPresidentAsHeadOfNationalExecutive

theorem section179_ndpp_appointment_requires_presidential_executive_capacity
    (a : NationalDirectorAppointment) (h : a.valid) :
    a.appointedByPresidentAsHeadOfNationalExecutive := h

def section179_ndpp_appointed_by_president_as_head :
    NationalDirectorAppointment where
  appointedByPresidentAsHeadOfNationalExecutive := True

theorem section179_ndpp_appointment_by_president_as_head_is_valid :
    section179_ndpp_appointed_by_president_as_head.valid := by
  simp [NationalDirectorAppointment.valid,
    section179_ndpp_appointed_by_president_as_head]

def section179_ndpp_appointment_without_executive_capacity :
    NationalDirectorAppointment where
  appointedByPresidentAsHeadOfNationalExecutive := False

theorem section179_ndpp_appointment_without_executive_capacity_is_invalid :
    ¬ section179_ndpp_appointment_without_executive_capacity.valid := by
  simp [NationalDirectorAppointment.valid,
    section179_ndpp_appointment_without_executive_capacity]

/-- Section 179(5): the National Director's intervention and review powers
are discretionary, while prosecution-policy and directive duties are
mandatory; review requires consultation and representations. -/
structure NationalDirectorProsecutionPowers where
  policyDeterminedWithJusticeMinisterConcurrence : Prop
  directorsConsultedOnPolicy : Prop
  policyDirectivesIssued : Prop
  mayInterveneWhenDirectivesNotCompliedWith : Prop
  mayReviewDecisionToProsecuteOrNot : Prop
  reviewOccurs : Prop
  relevantDirectorConsultedForReview : Prop
  accusedRepresentationsTaken : Prop
  complainantRepresentationsTaken : Prop
  otherPartyConsideredRelevant : Prop
  otherRelevantPartyRepresentationsTaken : Prop
  representationsTakenWithinSpecifiedPeriod : Prop

def NationalDirectorProsecutionPowers.valid
    (p : NationalDirectorProsecutionPowers) : Prop :=
  p.policyDeterminedWithJusticeMinisterConcurrence ∧
  p.directorsConsultedOnPolicy ∧ p.policyDirectivesIssued ∧
  p.mayInterveneWhenDirectivesNotCompliedWith ∧
  p.mayReviewDecisionToProsecuteOrNot ∧
  (p.reviewOccurs →
    p.relevantDirectorConsultedForReview ∧
    p.accusedRepresentationsTaken ∧
    p.complainantRepresentationsTaken ∧
    (p.otherPartyConsideredRelevant →
      p.otherRelevantPartyRepresentationsTaken) ∧
    p.representationsTakenWithinSpecifiedPeriod)

/-- A review is a discretionary NDPP power. The mandatory policy
and directive functions remain in place even when the NDPP elects not to
review a particular prosecution decision. -/
def section179_policy_functions_without_review :
    NationalDirectorProsecutionPowers where
  policyDeterminedWithJusticeMinisterConcurrence := True
  directorsConsultedOnPolicy := True
  policyDirectivesIssued := True
  mayInterveneWhenDirectivesNotCompliedWith := True
  mayReviewDecisionToProsecuteOrNot := True
  reviewOccurs := False
  relevantDirectorConsultedForReview := False
  accusedRepresentationsTaken := False
  complainantRepresentationsTaken := False
  otherPartyConsideredRelevant := False
  otherRelevantPartyRepresentationsTaken := False
  representationsTakenWithinSpecifiedPeriod := False

theorem section179_review_power_does_not_compel_review :
    section179_policy_functions_without_review.valid ∧
      ¬ section179_policy_functions_without_review.reviewOccurs := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_policy_functions_without_review]

def section179_review_omitting_relevant_party_representations :
    NationalDirectorProsecutionPowers where
  policyDeterminedWithJusticeMinisterConcurrence := True
  directorsConsultedOnPolicy := True
  policyDirectivesIssued := True
  mayInterveneWhenDirectivesNotCompliedWith := True
  mayReviewDecisionToProsecuteOrNot := True
  reviewOccurs := True
  relevantDirectorConsultedForReview := True
  accusedRepresentationsTaken := True
  complainantRepresentationsTaken := True
  otherPartyConsideredRelevant := True
  otherRelevantPartyRepresentationsTaken := False
  representationsTakenWithinSpecifiedPeriod := True

theorem section179_review_must_take_relevant_party_representations :
    ¬ section179_review_omitting_relevant_party_representations.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_review_omitting_relevant_party_representations]

/-- Section 179(4)–(5)(b): prosecution policy and policy directives must
be observed in the prosecution process. This process-level obligation is
kept separate from the existence of the NDPP's powers. -/
structure ProsecutionProcessCompliance where
  prosecutionPolicyObserved : Prop
  policyDirectivesObserved : Prop

def ProsecutionProcessCompliance.valid
    (p : ProsecutionProcessCompliance) : Prop :=
  p.prosecutionPolicyObserved ∧ p.policyDirectivesObserved

/-- Section 179(5)(c): the NDPP has intervention authority when directives
are not complied with. An intervention, if made, is tied to non-compliance;
the Constitution does not require intervention in every such instance. -/
structure ProsecutionDirectiveIntervention where
  ndppHasInterventionPower : Prop
  directivesNotCompliedWith : Prop
  interventionOccurs : Prop

def ProsecutionDirectiveIntervention.valid
    (i : ProsecutionDirectiveIntervention) : Prop :=
  i.ndppHasInterventionPower ∧
    (i.interventionOccurs → i.directivesNotCompliedWith)

def section179_directive_breach_without_intervention :
    ProsecutionDirectiveIntervention where
  ndppHasInterventionPower := True
  directivesNotCompliedWith := True
  interventionOccurs := False

theorem section179_intervention_is_discretionary :
    section179_directive_breach_without_intervention.valid ∧
      section179_directive_breach_without_intervention.directivesNotCompliedWith ∧
      ¬ section179_directive_breach_without_intervention.interventionOccurs := by
  simp [ProsecutionDirectiveIntervention.valid,
    section179_directive_breach_without_intervention]

def section179_directive_breach_with_intervention :
    ProsecutionDirectiveIntervention where
  ndppHasInterventionPower := True
  directivesNotCompliedWith := True
  interventionOccurs := True

theorem section179_intervention_is_permitted_on_noncompliance :
    section179_directive_breach_with_intervention.valid := by
  simp [ProsecutionDirectiveIntervention.valid,
    section179_directive_breach_with_intervention]


/-- Positive constitutional witness for the complete NPA structure and
mandate in section 179(1)–(4), (6) and (7). External Acts remain opaque
constitutional dependencies rather than separately modelled instruments. -/
def section179_valid_national_prosecuting_authority :
    NationalProsecutingAuthority where
  singleNationalAuthority := True
  establishedByNationalLegislation := True
  nationalDirectorHeadsAuthority := True
  nationalDirectorAppointedByPresidentAsHeadOfNationalExecutive := True
  directorsAndProsecutorsProvidedByAct := True
  directorsAppropriatelyQualified := True
  directorsResponsibleForSpecificJurisdictionsSubjectToSubsection5 := True
  mayInstituteCriminalProceedingsForState := True
  incidentalFunctionsNecessaryToProceedings := True
  actsWithoutFearFavourOrPrejudice := True
  justiceMinisterHasFinalResponsibility := True
  otherMattersDeterminedByNationalLegislation := True

theorem section179_valid_national_prosecuting_authority_is_compliant :
    section179_valid_national_prosecuting_authority.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_valid_national_prosecuting_authority]

def section179_multiple_prosecuting_authorities :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    singleNationalAuthority := False }

theorem section179_multiple_prosecuting_authorities_is_noncompliant :
    ¬ section179_multiple_prosecuting_authorities.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_multiple_prosecuting_authorities,
    section179_valid_national_prosecuting_authority]

def section179_authority_without_legislative_structure :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    establishedByNationalLegislation := False }

theorem section179_authority_without_legislative_structure_is_noncompliant :
    ¬ section179_authority_without_legislative_structure.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_authority_without_legislative_structure,
    section179_valid_national_prosecuting_authority]

def section179_authority_without_national_director_head :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    nationalDirectorHeadsAuthority := False }

theorem section179_authority_without_national_director_head_is_noncompliant :
    ¬ section179_authority_without_national_director_head.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_authority_without_national_director_head,
    section179_valid_national_prosecuting_authority]

def section179_dpps_and_prosecutors_not_provided_by_act :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    directorsAndProsecutorsProvidedByAct := False }

theorem section179_dpps_and_prosecutors_not_provided_by_act_is_noncompliant :
    ¬ section179_dpps_and_prosecutors_not_provided_by_act.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_dpps_and_prosecutors_not_provided_by_act,
    section179_valid_national_prosecuting_authority]

def section179_prosecuting_authority_without_independence :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    actsWithoutFearFavourOrPrejudice := False }

theorem section179_prosecuting_authority_without_independence_is_noncompliant :
    ¬ section179_prosecuting_authority_without_independence.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_prosecuting_authority_without_independence,
    section179_valid_national_prosecuting_authority]

def section179_prosecuting_authority_without_incidental_functions :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    incidentalFunctionsNecessaryToProceedings := False }

theorem section179_prosecuting_authority_without_incidental_functions_is_noncompliant :
    ¬ section179_prosecuting_authority_without_incidental_functions.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_prosecuting_authority_without_incidental_functions,
    section179_valid_national_prosecuting_authority]

def section179_unqualified_dpps :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    directorsAppropriatelyQualified := False }

theorem section179_unqualified_dpps_are_noncompliant :
    ¬ section179_unqualified_dpps.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_unqualified_dpps,
    section179_valid_national_prosecuting_authority]

def section179_dpps_without_specific_jurisdictions :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    directorsResponsibleForSpecificJurisdictionsSubjectToSubsection5 := False }

theorem section179_dpps_without_specific_jurisdictions_are_noncompliant :
    ¬ section179_dpps_without_specific_jurisdictions.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_dpps_without_specific_jurisdictions,
    section179_valid_national_prosecuting_authority]

def section179_authority_without_final_ministerial_responsibility :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    justiceMinisterHasFinalResponsibility := False }

theorem section179_authority_without_final_ministerial_responsibility_is_noncompliant :
    ¬ section179_authority_without_final_ministerial_responsibility.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_authority_without_final_ministerial_responsibility,
    section179_valid_national_prosecuting_authority]

def section179_authority_without_residual_legislation :
    NationalProsecutingAuthority :=
  { section179_valid_national_prosecuting_authority with
    otherMattersDeterminedByNationalLegislation := False }

theorem section179_authority_without_residual_legislation_is_noncompliant :
    ¬ section179_authority_without_residual_legislation.compliant := by
  simp [NationalProsecutingAuthority.compliant,
    section179_authority_without_residual_legislation,
    section179_valid_national_prosecuting_authority]

/-- Positive review witness with consultation and all constitutionally
required representations taken within the NDPP-specified period. -/
def section179_review_with_all_representations :
    NationalDirectorProsecutionPowers where
  policyDeterminedWithJusticeMinisterConcurrence := True
  directorsConsultedOnPolicy := True
  policyDirectivesIssued := True
  mayInterveneWhenDirectivesNotCompliedWith := True
  mayReviewDecisionToProsecuteOrNot := True
  reviewOccurs := True
  relevantDirectorConsultedForReview := True
  accusedRepresentationsTaken := True
  complainantRepresentationsTaken := True
  otherPartyConsideredRelevant := True
  otherRelevantPartyRepresentationsTaken := True
  representationsTakenWithinSpecifiedPeriod := True

theorem section179_review_with_all_representations_is_valid :
    section179_review_with_all_representations.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_review_with_all_representations]

def section179_review_without_relevant_director_consultation :
    NationalDirectorProsecutionPowers :=
  { section179_review_with_all_representations with
    relevantDirectorConsultedForReview := False }

theorem section179_review_without_relevant_director_consultation_is_invalid :
    ¬ section179_review_without_relevant_director_consultation.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_review_without_relevant_director_consultation,
    section179_review_with_all_representations]

def section179_review_without_accused_representations :
    NationalDirectorProsecutionPowers :=
  { section179_review_with_all_representations with
    accusedRepresentationsTaken := False }

theorem section179_review_without_accused_representations_is_invalid :
    ¬ section179_review_without_accused_representations.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_review_without_accused_representations,
    section179_review_with_all_representations]

def section179_review_without_complainant_representations :
    NationalDirectorProsecutionPowers :=
  { section179_review_with_all_representations with
    complainantRepresentationsTaken := False }

theorem section179_review_without_complainant_representations_is_invalid :
    ¬ section179_review_without_complainant_representations.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_review_without_complainant_representations,
    section179_review_with_all_representations]

def section179_review_outside_ndpp_specified_period :
    NationalDirectorProsecutionPowers :=
  { section179_review_with_all_representations with
    representationsTakenWithinSpecifiedPeriod := False }

theorem section179_review_outside_ndpp_specified_period_is_invalid :
    ¬ section179_review_outside_ndpp_specified_period.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_review_outside_ndpp_specified_period,
    section179_review_with_all_representations]

def section179_policy_without_justice_minister_concurrence :
    NationalDirectorProsecutionPowers :=
  { section179_policy_functions_without_review with
    policyDeterminedWithJusticeMinisterConcurrence := False }

theorem section179_policy_without_justice_minister_concurrence_is_invalid :
    ¬ section179_policy_without_justice_minister_concurrence.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_policy_without_justice_minister_concurrence,
    section179_policy_functions_without_review]

def section179_policy_without_dpp_consultation :
    NationalDirectorProsecutionPowers :=
  { section179_policy_functions_without_review with
    directorsConsultedOnPolicy := False }

theorem section179_policy_without_dpp_consultation_is_invalid :
    ¬ section179_policy_without_dpp_consultation.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_policy_without_dpp_consultation,
    section179_policy_functions_without_review]

def section179_policy_without_directives :
    NationalDirectorProsecutionPowers :=
  { section179_policy_functions_without_review with
    policyDirectivesIssued := False }

theorem section179_policy_without_directives_is_invalid :
    ¬ section179_policy_without_directives.valid := by
  simp [NationalDirectorProsecutionPowers.valid,
    section179_policy_without_directives,
    section179_policy_functions_without_review]

def section179_process_observes_policy_and_directives :
    ProsecutionProcessCompliance where
  prosecutionPolicyObserved := True
  policyDirectivesObserved := True

theorem section179_process_observes_policy_and_directives_is_valid :
    section179_process_observes_policy_and_directives.valid := by
  simp [ProsecutionProcessCompliance.valid,
    section179_process_observes_policy_and_directives]

def section179_process_ignores_policy :
    ProsecutionProcessCompliance where
  prosecutionPolicyObserved := False
  policyDirectivesObserved := True

theorem section179_process_ignores_policy_is_invalid :
    ¬ section179_process_ignores_policy.valid := by
  simp [ProsecutionProcessCompliance.valid, section179_process_ignores_policy]

def section179_process_ignores_directives :
    ProsecutionProcessCompliance where
  prosecutionPolicyObserved := True
  policyDirectivesObserved := False

theorem section179_process_ignores_directives_is_invalid :
    ¬ section179_process_ignores_directives.valid := by
  simp [ProsecutionProcessCompliance.valid, section179_process_ignores_directives]

def section179_intervention_without_directive_breach :
    ProsecutionDirectiveIntervention where
  ndppHasInterventionPower := True
  directivesNotCompliedWith := False
  interventionOccurs := True

theorem section179_intervention_without_directive_breach_is_invalid :
    ¬ section179_intervention_without_directive.valid := by
  simp [ProsecutionDirectiveIntervention.valid,
    section179_intervention_without_directive]

/-- Section 180: national legislation may address judicial training,
complaints and participation of non-judicial persons in decisions. -/
structure OtherAdministrationOfJusticeMatters where
  matterConcerningAdministrationOfJustice : Prop
  matterNotDealtWithInConstitution : Prop
  nationalLegislationMayProvideForMatter : Prop
  nationalLegislationEnactedForMatter : Prop
  mayProvideForJudicialTraining : Prop
  mayProvideForJudicialComplaintsProcedures : Prop
  mayProvideForNonJudicialParticipationInCourtDecisions : Prop


/-! ## Direct proof anchors: Chapter 8, Sections 165–168 -/

/-- Section 165(1): judicial authority is vested in the courts. -/
theorem section165_judicial_authority_vested_in_courts
    (j : JudicialAuthority) (h : j.compliant) : j.vestedInCourts := h.1

/-- Section 165(2): courts are independent, subject only to the Constitution
and law, and required to apply the law impartially without fear, favour or
prejudice. -/
theorem section165_judicial_independence_and_impartiality
    (j : JudicialAuthority) (h : j.compliant) :
    j.courtsIndependent ∧ j.subjectOnlyToConstitutionAndLaw ∧
      j.appliesLawImpartiallyWithoutFearFavourOrPrejudice := by
  rcases h with ⟨_, hIndependent, hSubject, hImpartial, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hIndependent, hSubject, hImpartial⟩

/-- Section 165(3): the non-interference prohibition separately covers every
person and every organ of state. -/
theorem section165_prohibits_interference_with_courts
    (j : JudicialAuthority) (h : j.compliant) :
    j.noPersonMayInterfereWithCourtFunctioning ∧
      j.noOrganOfStateMayInterfereWithCourtFunctioning := by
  rcases h with ⟨_, _, _, _, hPerson, hOrgan, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hPerson, hOrgan⟩

/-- Section 165(4): the State's positive duty has two means (legislative and
other measures) and five distinct ends (independence, impartiality, dignity,
accessibility and effectiveness). -/
theorem section165_state_must_assist_and_protect_courts
    (j : JudicialAuthority) (h : j.compliant) :
    j.organsOfStateUseLegislativeMeasuresToAssistAndProtectCourts ∧
    j.organsOfStateUseOtherMeasuresToAssistAndProtectCourts ∧
    j.measuresEnsureJudicialIndependence ∧
    j.measuresEnsureJudicialImpartiality ∧
    j.measuresEnsureJudicialDignity ∧
    j.measuresEnsureJudicialAccessibility ∧
    j.measuresEnsureJudicialEffectiveness := by
  rcases h with ⟨_, _, _, _, _, _, hLegislative, hOther, hIndependence,
    hImpartiality, hDignity, hAccessibility, hEffectiveness, _, _, _, _, _, _⟩
  exact ⟨hLegislative, hOther, hIndependence, hImpartiality, hDignity,
    hAccessibility, hEffectiveness⟩

/-- Section 165(5): court orders bind both natural/legal persons and organs
of state within the order's own scope of application. -/
theorem section165_court_orders_are_binding
    (j : JudicialAuthority) (h : j.compliant) :
    j.courtOrdersBindAllPersonsToWhomTheyApply ∧
      j.courtOrdersBindAllOrgansOfStateToWhichTheyApply := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hPersons,
    hOrgans, _, _, _, _⟩
  exact ⟨hPersons, hOrgans⟩

/-- Section 165(6): the Chief Justice is head of the judiciary and is
responsible for establishing and monitoring norms and standards for the
judicial functions of all courts. -/
theorem section165_chief_justice_heads_judiciary
    (j : JudicialAuthority) (h : j.compliant) :
    j.chiefJusticeIsHeadOfJudiciary ∧
    j.chiefJusticeResponsibleForEstablishmentOfNormsAndStandards ∧
    j.chiefJusticeResponsibleForMonitoringNormsAndStandards ∧
    j.normsAndStandardsCoverJudicialFunctionsOfAllCourts := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hHead, hEstablish, hMonitor, hAllCourts⟩
  exact ⟨hHead, hEstablish, hMonitor, hAllCourts⟩

/-- Omitting accessibility from the positive State duty fails Section 165(4)
even when the other four ends and both means are present. -/
def section165_4_missing_accessibility_countermodel : JudicialAuthority where
  vestedInCourts := True
  courtsIndependent := True
  subjectOnlyToConstitutionAndLaw := True
  appliesLawImpartiallyWithoutFearFavourOrPrejudice := True
  noPersonMayInterfereWithCourtFunctioning := True
  noOrganOfStateMayInterfereWithCourtFunctioning := True
  organsOfStateUseLegislativeMeasuresToAssistAndProtectCourts := True
  organsOfStateUseOtherMeasuresToAssistAndProtectCourts := True
  measuresEnsureJudicialIndependence := True
  measuresEnsureJudicialImpartiality := True
  measuresEnsureJudicialDignity := True
  measuresEnsureJudicialAccessibility := False
  measuresEnsureJudicialEffectiveness := True
  courtOrdersBindAllPersonsToWhomTheyApply := True
  courtOrdersBindAllOrgansOfStateToWhichTheyApply := True
  chiefJusticeIsHeadOfJudiciary := True
  chiefJusticeResponsibleForEstablishmentOfNormsAndStandards := True
  chiefJusticeResponsibleForMonitoringNormsAndStandards := True
  normsAndStandardsCoverJudicialFunctionsOfAllCourts := True

theorem section165_4_accessibility_is_a_distinct_required_end :
    ¬ section165_4_missing_accessibility_countermodel.compliant := by
  simp [JudicialAuthority.compliant,
    section165_4_missing_accessibility_countermodel]

/-- A fully compliant Section 165 witness keeps the six subsections'
institutional, negative and positive duties distinct. -/
def section165_compliant_judicial_authority : JudicialAuthority where
  vestedInCourts := True
  courtsIndependent := True
  subjectOnlyToConstitutionAndLaw := True
  appliesLawImpartiallyWithoutFearFavourOrPrejudice := True
  noPersonMayInterfereWithCourtFunctioning := True
  noOrganOfStateMayInterfereWithCourtFunctioning := True
  organsOfStateUseLegislativeMeasuresToAssistAndProtectCourts := True
  organsOfStateUseOtherMeasuresToAssistAndProtectCourts := True
  measuresEnsureJudicialIndependence := True
  measuresEnsureJudicialImpartiality := True
  measuresEnsureJudicialDignity := True
  measuresEnsureJudicialAccessibility := True
  measuresEnsureJudicialEffectiveness := True
  courtOrdersBindAllPersonsToWhomTheyApply := True
  courtOrdersBindAllOrgansOfStateToWhichTheyApply := True
  chiefJusticeIsHeadOfJudiciary := True
  chiefJusticeResponsibleForEstablishmentOfNormsAndStandards := True
  chiefJusticeResponsibleForMonitoringNormsAndStandards := True
  normsAndStandardsCoverJudicialFunctionsOfAllCourts := True

theorem section165_compliant_judicial_authority_is_valid :
    section165_compliant_judicial_authority.compliant := by
  simp [JudicialAuthority.compliant, section165_compliant_judicial_authority]

def section165_judicial_authority_not_vested_in_courts :=
  { section165_compliant_judicial_authority with vestedInCourts := False }

theorem section165_judicial_authority_not_vested_in_courts_is_invalid :
    ¬ section165_judicial_authority_not_vested_in_courts.compliant := by
  simp [JudicialAuthority.compliant,
    section165_judicial_authority_not_vested_in_courts,
    section165_compliant_judicial_authority]

def section165_courts_not_independent :=
  { section165_compliant_judicial_authority with courtsIndependent := False }

theorem section165_courts_not_independent_is_invalid :
    ¬ section165_courts_not_independent.compliant := by
  simp [JudicialAuthority.compliant, section165_courts_not_independent,
    section165_compliant_judicial_authority]

def section165_courts_not_subject_only_to_law :=
  { section165_compliant_judicial_authority with
    subjectOnlyToConstitutionAndLaw := False }

theorem section165_courts_not_subject_only_to_law_is_invalid :
    ¬ section165_courts_not_subject_only_to_law.compliant := by
  simp [JudicialAuthority.compliant,
    section165_courts_not_subject_only_to_law,
    section165_compliant_judicial_authority]

def section165_courts_apply_law_with_favour :=
  { section165_compliant_judicial_authority with
    appliesLawImpartiallyWithoutFearFavourOrPrejudice := False }

theorem section165_courts_apply_law_with_favour_is_invalid :
    ¬ section165_courts_apply_law_with_favour.compliant := by
  simp [JudicialAuthority.compliant,
    section165_courts_apply_law_with_favour,
    section165_compliant_judicial_authority]

def section165_person_interferes_with_courts :=
  { section165_compliant_judicial_authority with
    noPersonMayInterfereWithCourtFunctioning := False }

theorem section165_person_interference_is_invalid :
    ¬ section165_person_interferes_with_courts.compliant := by
  simp [JudicialAuthority.compliant, section165_person_interferes_with_courts,
    section165_compliant_judicial_authority]

def section165_state_organ_interferes_with_courts :=
  { section165_compliant_judicial_authority with
    noOrganOfStateMayInterfereWithCourtFunctioning := False }

theorem section165_state_organ_interference_is_invalid :
    ¬ section165_state_organ_interferes_with_courts.compliant := by
  simp [JudicialAuthority.compliant, section165_state_organ_interferes_with_courts,
    section165_compliant_judicial_authority]

def section165_state_omits_legislative_support :=
  { section165_compliant_judicial_authority with
    organsOfStateUseLegislativeMeasuresToAssistAndProtectCourts := False }

theorem section165_state_omits_legislative_support_is_invalid :
    ¬ section165_state_omits_legislative_support.compliant := by
  simp [JudicialAuthority.compliant, section165_state_omits_legislative_support,
    section165_compliant_judicial_authority]

def section165_state_omits_other_support :=
  { section165_compliant_judicial_authority with
    organsOfStateUseOtherMeasuresToAssistAndProtectCourts := False }

theorem section165_state_omits_other_support_is_invalid :
    ¬ section165_state_omits_other_support.compliant := by
  simp [JudicialAuthority.compliant, section165_state_omits_other_support,
    section165_compliant_judicial_authority]

def section165_state_measures_omit_independence :=
  { section165_compliant_judicial_authority with
    measuresEnsureJudicialIndependence := False }

theorem section165_state_measures_omit_independence_is_invalid :
    ¬ section165_state_measures_omit_independence.compliant := by
  simp [JudicialAuthority.compliant,
    section165_state_measures_omit_independence,
    section165_compliant_judicial_authority]

def section165_state_measures_omit_impartiality :=
  { section165_compliant_judicial_authority with
    measuresEnsureJudicialImpartiality := False }

theorem section165_state_measures_omit_impartiality_is_invalid :
    ¬ section165_state_measures_omit_impartiality.compliant := by
  simp [JudicialAuthority.compliant,
    section165_state_measures_omit_impartiality,
    section165_compliant_judicial_authority]

def section165_state_measures_omit_dignity :=
  { section165_compliant_judicial_authority with
    measuresEnsureJudicialDignity := False }

theorem section165_state_measures_omit_dignity_is_invalid :
    ¬ section165_state_measures_omit_dignity.compliant := by
  simp [JudicialAuthority.compliant, section165_state_measures_omit_dignity,
    section165_compliant_judicial_authority]

def section165_state_measures_omit_effectiveness :=
  { section165_compliant_judicial_authority with
    measuresEnsureJudicialEffectiveness := False }

theorem section165_state_measures_omit_effectiveness_is_invalid :
    ¬ section165_state_measures_omit_effectiveness.compliant := by
  simp [JudicialAuthority.compliant,
    section165_state_measures_omit_effectiveness,
    section165_compliant_judicial_authority]

def section165_court_order_not_binding_on_persons :=
  { section165_compliant_judicial_authority with
    courtOrdersBindAllPersonsToWhomTheyApply := False }

theorem section165_court_order_not_binding_on_persons_is_invalid :
    ¬ section165_court_order_not_binding_on_persons.compliant := by
  simp [JudicialAuthority.compliant,
    section165_court_order_not_binding_on_persons,
    section165_compliant_judicial_authority]

def section165_court_order_not_binding_on_state_organs :=
  { section165_compliant_judicial_authority with
    courtOrdersBindAllOrgansOfStateToWhichTheyApply := False }

theorem section165_court_order_not_binding_on_state_organs_is_invalid :
    ¬ section165_court_order_not_binding_on_state_organs.compliant := by
  simp [JudicialAuthority.compliant,
    section165_court_order_not_binding_on_state_organs,
    section165_compliant_judicial_authority]

def section165_chief_justice_not_head :=
  { section165_compliant_judicial_authority with
    chiefJusticeIsHeadOfJudiciary := False }

theorem section165_chief_justice_not_head_is_invalid :
    ¬ section165_chief_justice_not_head.compliant := by
  simp [JudicialAuthority.compliant, section165_chief_justice_not_head,
    section165_compliant_judicial_authority]

def section165_chief_justice_not_monitoring_norms :=
  { section165_compliant_judicial_authority with
    chiefJusticeResponsibleForMonitoringNormsAndStandards := False }

theorem section165_chief_justice_not_monitoring_norms_is_invalid :
    ¬ section165_chief_justice_not_monitoring_norms.compliant := by
  simp [JudicialAuthority.compliant,
    section165_chief_justice_not_monitoring_norms,
    section165_compliant_judicial_authority]

/-- Section 166: all five court classes are explicitly enumerated. -/
theorem section166_five_constitutional_court_classes_are_enumerated :
    constitutionallyRecognisedCourtTypes =
      [ .constitutionalCourt, .supremeCourtOfAppeal,
        .highCourtOfSouthAfrica, .magistratesCourt,
        .otherStatutoryOrRecognisedCourt ] := by
  rfl

/-- Section 167(1)–(2): composition and minimum hearing panel. The
four-prior-judges rule is not imported here; it belongs to section 174(5). -/
theorem section167_composition_and_minimum_panel
    (c : ConstitutionalCourtComposition) (h : c.valid) :
    c.chiefJusticeCount = 1 ∧ c.deputyChiefJusticeCount = 1 ∧
      c.otherJudgesCount = 9 ∧ c.judgesHearingMatter ≥ 8 ∧
      c.judgesHearingMatter ≤ 11 := by
  rcases h with ⟨h1, h2, h3, h4, h5⟩
  exact ⟨h1, h2, h3, h4, by omega⟩

/-- Section 167(3): a non-constitutional matter requires leave, an
arguable point of law of general public importance, and that the point ought
to be considered by the Constitutional Court. -/
theorem section167_constitutional_court_jurisdiction
    (j : ConstitutionalCourtJurisdiction) (h : j.withinPower) :
    j.highestCourt ∧ j.finalDecisionOnOwnJurisdiction ∧
      (j.constitutionalMatter ∨
        (j.nonConstitutionalMatter ∧ ¬ j.constitutionalMatter ∧
          j.leaveGrantedByConstitutionalCourt ∧
          j.arguablePointOfLawOfGeneralPublicImportance ∧
          j.oughtToBeConsideredByConstitutionalCourt)) := h

/-- Section 167(4): the six enumerated powers are exclusive to the
Constitutional Court. -/
theorem section167_exclusive_jurisdiction_categories
    (j : ConstitutionalCourtExclusiveJurisdiction) (h : j.valid) :
    j.onlyConstitutionalCourtMayExerciseListedPowers ∧
      j.decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes ∧
      j.decidesBillsOnlyUnderSections79Or121 ∧
      j.decidesApplicationsUnderSections80Or122 ∧
      j.decidesConstitutionalAmendmentValidity ∧
      j.decidesParliamentOrPresidentConstitutionalFailure ∧
      j.certifiesProvincialConstitutionsUnderSection144 := by
  rcases h with ⟨hOnly, h1, h2, h3, h4, h5, h6, _, _, _, _, _, _, _⟩
  exact ⟨hOnly, h1, h2, h3, h4, h5, h6⟩

/-- Section 167(5): final constitutional decisions cover Acts of Parliament,
provincial Acts and conduct of the President as separate subjects. -/
theorem section167_final_constitutionality_decisions_cover_three_subjects
    (j : ConstitutionalCourtExclusiveJurisdiction) (h : j.valid) :
    j.finalDecisionOnActsOfParliamentConstitutionality ∧
      j.finalDecisionOnProvincialActsConstitutionality ∧
      j.finalDecisionOnPresidentialConductConstitutionality := by
  rcases h with ⟨_, _, _, _, _, _, _, hNational, hProvincial, hPresident,
    _, _, _, _⟩
  exact ⟨hNational, hProvincial, hPresident⟩

/-- Section 167(5): any invalidity order from a listed court has no
force until the Constitutional Court confirms it. -/
theorem section167_invalidity_order_requires_confirmation
    (c : ConstitutionalInvalidityConfirmation)
    (hForce : c.hasForce)
    (hSource : c.orderBySupremeCourtOfAppeal ∨
      c.orderByHighCourtOfSouthAfrica ∨ c.orderByCourtOfSimilarStatus) :
    c.confirmedByConstitutionalCourt := hForce hSource

/-- Section 167(6): national legislation or Constitutional Court rules must
provide both direct-access and direct-appeal routes. -/
theorem section167_rules_must_allow_direct_access_and_direct_appeal
    (j : ConstitutionalCourtExclusiveJurisdiction) (h : j.valid) :
    j.nationalLegislationOrCourtRulesAllowDirectAccess ∧
      j.nationalLegislationOrCourtRulesAllowDirectAppeal := by
  rcases h with ⟨hOnly, hDispute, hBills, hApplications,
    hAmendment, hFailure, hCertification, hActs, hProvincialActs,
    hPresident, hAllowAccess, hAllowAppeal, hDirectAccess, hDirectAppeal⟩
  exact ⟨hAllowAccess, hAllowAppeal⟩

/-- Section 167(6)(a): direct access is available only in the interests of
justice and with leave of the Constitutional Court. -/
theorem section167_direct_access_requires_leave
    (j : ConstitutionalCourtExclusiveJurisdiction) (h : j.valid)
    (hDirect : j.directAccessOccurs) :
    j.directAccessIsInInterestsOfJustice ∧
      j.leaveGrantedByConstitutionalCourt := by
  rcases h with ⟨hOnly, hDispute, hBills, hApplications,
    hAmendment, hFailure, hCertification, hActs, hProvincialActs,
    hPresident, hAllowAccess, hAllowAppeal, hAccess, hAppeal⟩
  exact hAccess hDirect

/-- Section 167(6)(b): a direct appeal is available only in the interests
of justice and with leave of the Constitutional Court. -/
theorem section167_direct_appeal_requires_leave
    (j : ConstitutionalCourtExclusiveJurisdiction) (h : j.valid)
    (hDirect : j.directAppealOccurs) :
    j.directAppealIsInInterestsOfJustice ∧
      j.leaveGrantedByConstitutionalCourt := by
  rcases h with ⟨hOnly, hDispute, hBills, hApplications,
    hAmendment, hFailure, hCertification, hActs, hProvincialActs,
    hPresident, hAllowAccess, hAllowAppeal, hAccess, hAppeal⟩
  exact hAppeal hDirect

/-- Section 167(7): any issue involving interpretation, protection or
enforcement of the Constitution is included within "constitutional matter".
This is not an exhaustive definition in the reverse direction. -/
theorem section167_constitutional_matter_scope
    (m : ConstitutionalMatterDefinition) (h : m.includes)
    (hIssue : m.issueInvolvesInterpretation ∨
      m.issueInvolvesProtection ∨ m.issueInvolvesEnforcement) :
    m.isConstitutionalMatter := h hIssue

/-! ## Section 167 concrete witnesses and countermodels -/

/-- A constitutional matter may be decided without invoking the separate
leave route for other matters. -/
def section167_valid_constitutional_matter_route : ConstitutionalCourtJurisdiction where
  highestCourt := True
  constitutionalMatter := True
  nonConstitutionalMatter := False
  leaveGrantedByConstitutionalCourt := False
  arguablePointOfLawOfGeneralPublicImportance := False
  oughtToBeConsideredByConstitutionalCourt := False
  finalDecisionOnOwnJurisdiction := True

theorem section167_valid_constitutional_matter_route_is_within_power :
    section167_valid_constitutional_matter_route.withinPower := by
  simp [ConstitutionalCourtJurisdiction.withinPower,
    section167_valid_constitutional_matter_route]

/-- A non-constitutional matter is within the other-matter route only when
leave, arguability, general public importance and ought-to-be-considered
conditions are all present. -/
def section167_valid_other_matter_route : ConstitutionalCourtJurisdiction where
  highestCourt := True
  constitutionalMatter := False
  nonConstitutionalMatter := True
  leaveGrantedByConstitutionalCourt := True
  arguablePointOfLawOfGeneralPublicImportance := True
  oughtToBeConsideredByConstitutionalCourt := True
  finalDecisionOnOwnJurisdiction := True

theorem section167_valid_other_matter_route_is_within_power :
    section167_valid_other_matter_route.withinPower := by
  simp [ConstitutionalCourtJurisdiction.withinPower,
    section167_valid_other_matter_route]

def section167_other_matter_without_leave : ConstitutionalCourtJurisdiction where
  highestCourt := True
  constitutionalMatter := False
  nonConstitutionalMatter := True
  leaveGrantedByConstitutionalCourt := False
  arguablePointOfLawOfGeneralPublicImportance := True
  oughtToBeConsideredByConstitutionalCourt := True
  finalDecisionOnOwnJurisdiction := True

theorem section167_other_matter_without_leave_is_invalid :
    ¬ section167_other_matter_without_leave.withinPower := by
  simp [ConstitutionalCourtJurisdiction.withinPower,
    section167_other_matter_without_leave]

def section167_other_matter_without_arguable_point : ConstitutionalCourtJurisdiction where
  highestCourt := True
  constitutionalMatter := False
  nonConstitutionalMatter := True
  leaveGrantedByConstitutionalCourt := True
  arguablePointOfLawOfGeneralPublicImportance := False
  oughtToBeConsideredByConstitutionalCourt := True
  finalDecisionOnOwnJurisdiction := True

theorem section167_other_matter_without_arguable_point_is_invalid :
    ¬ section167_other_matter_without_arguable_point.withinPower := by
  simp [ConstitutionalCourtJurisdiction.withinPower,
    section167_other_matter_without_arguable_point]

def section167_other_matter_not_ought_to_be_considered : ConstitutionalCourtJurisdiction where
  highestCourt := True
  constitutionalMatter := False
  nonConstitutionalMatter := True
  leaveGrantedByConstitutionalCourt := True
  arguablePointOfLawOfGeneralPublicImportance := True
  oughtToBeConsideredByConstitutionalCourt := False
  finalDecisionOnOwnJurisdiction := True

theorem section167_other_matter_not_ought_to_be_considered_is_invalid :
    ¬ section167_other_matter_not_ought_to_be_considered.withinPower := by
  simp [ConstitutionalCourtJurisdiction.withinPower,
    section167_other_matter_not_ought_to_be_considered]

/-- A complete witness supplies each of the six exclusive jurisdiction
categories, the three final constitutional-decision subjects, both mandatory
direct routes, and their conditional leave/interests safeguards. -/
def section167_valid_exclusive_jurisdiction : ConstitutionalCourtExclusiveJurisdiction where
  onlyConstitutionalCourtMayExerciseListedPowers := True
  decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes := True
  decidesBillsOnlyUnderSections79Or121 := True
  decidesApplicationsUnderSections80Or122 := True
  decidesConstitutionalAmendmentValidity := True
  decidesParliamentOrPresidentConstitutionalFailure := True
  certifiesProvincialConstitutionsUnderSection144 := True
  finalDecisionOnActsOfParliamentConstitutionality := True
  finalDecisionOnProvincialActsConstitutionality := True
  finalDecisionOnPresidentialConductConstitutionality := True
  nationalLegislationOrCourtRulesAllowDirectAccess := True
  nationalLegislationOrCourtRulesAllowDirectAppeal := True
  directAccessOccurs := False
  directAppealOccurs := False
  directAccessIsInInterestsOfJustice := False
  directAppealIsInInterestsOfJustice := False
  leaveGrantedByConstitutionalCourt := False

theorem section167_valid_exclusive_jurisdiction_is_valid :
    section167_valid_exclusive_jurisdiction.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

/-- When direct access is exercised, both interests of justice and leave
are required; the same leave predicate may serve both separately exercised
routes. -/
def section167_valid_direct_access_route : ConstitutionalCourtExclusiveJurisdiction where
  onlyConstitutionalCourtMayExerciseListedPowers := True
  decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes := True
  decidesBillsOnlyUnderSections79Or121 := True
  decidesApplicationsUnderSections80Or122 := True
  decidesConstitutionalAmendmentValidity := True
  decidesParliamentOrPresidentConstitutionalFailure := True
  certifiesProvincialConstitutionsUnderSection144 := True
  finalDecisionOnActsOfParliamentConstitutionality := True
  finalDecisionOnProvincialActsConstitutionality := True
  finalDecisionOnPresidentialConductConstitutionality := True
  nationalLegislationOrCourtRulesAllowDirectAccess := True
  nationalLegislationOrCourtRulesAllowDirectAppeal := True
  directAccessOccurs := True
  directAppealOccurs := False
  directAccessIsInInterestsOfJustice := True
  directAppealIsInInterestsOfJustice := False
  leaveGrantedByConstitutionalCourt := True

theorem section167_valid_direct_access_route_is_valid :
    section167_valid_direct_access_route.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_direct_access_route]

def section167_valid_direct_appeal_route : ConstitutionalCourtExclusiveJurisdiction where
  onlyConstitutionalCourtMayExerciseListedPowers := True
  decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes := True
  decidesBillsOnlyUnderSections79Or121 := True
  decidesApplicationsUnderSections80Or122 := True
  decidesConstitutionalAmendmentValidity := True
  decidesParliamentOrPresidentConstitutionalFailure := True
  certifiesProvincialConstitutionsUnderSection144 := True
  finalDecisionOnActsOfParliamentConstitutionality := True
  finalDecisionOnProvincialActsConstitutionality := True
  finalDecisionOnPresidentialConductConstitutionality := True
  nationalLegislationOrCourtRulesAllowDirectAccess := True
  nationalLegislationOrCourtRulesAllowDirectAppeal := True
  directAccessOccurs := False
  directAppealOccurs := True
  directAccessIsInInterestsOfJustice := False
  directAppealIsInInterestsOfJustice := True
  leaveGrantedByConstitutionalCourt := True

theorem section167_valid_direct_appeal_route_is_valid :
    section167_valid_direct_appeal_route.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_direct_appeal_route]

theorem section167_direct_access_without_interests_of_justice_is_invalid :
    ¬ { section167_valid_direct_access_route with
        directAccessIsInInterestsOfJustice := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_direct_access_route]

theorem section167_direct_access_without_leave_is_invalid :
    ¬ { section167_valid_direct_access_route with
        leaveGrantedByConstitutionalCourt := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_direct_access_route]

theorem section167_direct_appeal_without_interests_of_justice_is_invalid :
    ¬ { section167_valid_direct_appeal_route with
        directAppealIsInInterestsOfJustice := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_direct_appeal_route]

theorem section167_direct_appeal_without_leave_is_invalid :
    ¬ { section167_valid_direct_appeal_route with
        leaveGrantedByConstitutionalCourt := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_direct_appeal_route]

theorem section167_direct_access_rules_are_mandatory :
    ¬ { section167_valid_exclusive_jurisdiction with
        nationalLegislationOrCourtRulesAllowDirectAccess := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

theorem section167_direct_appeal_rules_are_mandatory :
    ¬ { section167_valid_exclusive_jurisdiction with
        nationalLegislationOrCourtRulesAllowDirectAppeal := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

/-- The exclusive-jurisdiction list cannot be exercised by another court:
the exclusivity condition is an explicit conjunct, not an annotation. -/
theorem section167_listed_powers_are_exclusive :
    ¬ { section167_valid_exclusive_jurisdiction with
        onlyConstitutionalCourtMayExerciseListedPowers := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

theorem section167_exclusive_status_powers_dispute_is_required :
    ¬ { section167_valid_exclusive_jurisdiction with
        decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

theorem section167_exclusive_bill_review_is_required :
    ¬ { section167_valid_exclusive_jurisdiction with
        decidesBillsOnlyUnderSections79Or121 := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

theorem section167_exclusive_sections80_122_applications_are_required :
    ¬ { section167_valid_exclusive_jurisdiction with
        decidesApplicationsUnderSections80Or122 := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

theorem section167_exclusive_amendment_validity_is_required :
    ¬ { section167_valid_exclusive_jurisdiction with
        decidesConstitutionalAmendmentValidity := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

theorem section167_exclusive_constitutional_failure_is_required :
    ¬ { section167_valid_exclusive_jurisdiction with
        decidesParliamentOrPresidentConstitutionalFailure := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

theorem section167_exclusive_provincial_constitution_certification_is_required :
    ¬ { section167_valid_exclusive_jurisdiction with
        certifiesProvincialConstitutionsUnderSection144 := False }.valid := by
  simp [ConstitutionalCourtExclusiveJurisdiction.valid,
    section167_valid_exclusive_jurisdiction]

def section167_valid_invalidity_confirmation : ConstitutionalInvalidityConfirmation where
  orderBySupremeCourtOfAppeal := True
  orderByHighCourtOfSouthAfrica := True
  orderByCourtOfSimilarStatus := True
  confirmedByConstitutionalCourt := True

theorem section167_confirmed_invalidity_orders_have_force :
    section167_valid_invalidity_confirmation.hasForce := by
  simp [ConstitutionalInvalidityConfirmation.hasForce,
    section167_valid_invalidity_confirmation]

theorem section167_sca_invalidity_order_without_confirmation_has_no_force :
    ¬ { section167_valid_invalidity_confirmation with
        confirmedByConstitutionalCourt := False,
        orderByHighCourtOfSouthAfrica := False,
        orderByCourtOfSimilarStatus := False }.hasForce := by
  simp [ConstitutionalInvalidityConfirmation.hasForce,
    section167_valid_invalidity_confirmation]

theorem section167_high_court_invalidity_order_without_confirmation_has_no_force :
    ¬ { section167_valid_invalidity_confirmation with
        confirmedByConstitutionalCourt := False,
        orderBySupremeCourtOfAppeal := False,
        orderByCourtOfSimilarStatus := False }.hasForce := by
  simp [ConstitutionalInvalidityConfirmation.hasForce,
    section167_valid_invalidity_confirmation]

theorem section167_similar_status_invalidity_order_without_confirmation_has_no_force :
    ¬ { section167_valid_invalidity_confirmation with
        confirmedByConstitutionalCourt := False,
        orderBySupremeCourtOfAppeal := False,
        orderByHighCourtOfSouthAfrica := False }.hasForce := by
  simp [ConstitutionalInvalidityConfirmation.hasForce,
    section167_valid_invalidity_confirmation]

def section167_interpretation_issue_is_constitutional :
    ConstitutionalMatterDefinition where
  issueInvolvesInterpretation := True
  issueInvolvesProtection := False
  issueInvolvesEnforcement := False
  isConstitutionalMatter := True

def section167_protection_issue_is_constitutional :
    ConstitutionalMatterDefinition where
  issueInvolvesInterpretation := False
  issueInvolvesProtection := True
  issueInvolvesEnforcement := False
  isConstitutionalMatter := True

def section167_enforcement_issue_is_constitutional :
    ConstitutionalMatterDefinition where
  issueInvolvesInterpretation := False
  issueInvolvesProtection := False
  issueInvolvesEnforcement := True
  isConstitutionalMatter := True

theorem section167_interpretation_issue_is_included :
    section167_interpretation_issue_is_constitutional.includes := by
  simp [ConstitutionalMatterDefinition.includes,
    section167_interpretation_issue_is_constitutional]

theorem section167_protection_issue_is_included :
    section167_protection_issue_is_constitutional.includes := by
  simp [ConstitutionalMatterDefinition.includes,
    section167_protection_issue_is_constitutional]

theorem section167_enforcement_issue_is_included :
    section167_enforcement_issue_is_constitutional.includes := by
  simp [ConstitutionalMatterDefinition.includes,
    section167_enforcement_issue_is_constitutional]

def section167_listed_issue_not_classified_constitutional :
    ConstitutionalMatterDefinition where
  issueInvolvesInterpretation := True
  issueInvolvesProtection := False
  issueInvolvesEnforcement := False
  isConstitutionalMatter := False

theorem section167_listed_issue_without_constitutional_classification_is_invalid :
    ¬ section167_listed_issue_not_classified_constitutional.includes := by
  simp [ConstitutionalMatterDefinition.includes,
    section167_listed_issue_not_classified_constitutional]

/-- The statutory word "includes" does not make the three examples an
exhaustive definition: another matter may be constitutional. -/
def section167_unlisted_constitutional_matter :
    ConstitutionalMatterDefinition where
  issueInvolvesInterpretation := False
  issueInvolvesProtection := False
  issueInvolvesEnforcement := False
  isConstitutionalMatter := True

theorem section167_constitutional_matter_definition_is_inclusive_not_exhaustive :
    section167_unlisted_constitutional_matter.includes ∧
      section167_unlisted_constitutional_matter.isConstitutionalMatter ∧
      ¬ (section167_unlisted_constitutional_matter.issueInvolvesInterpretation ∨
        section167_unlisted_constitutional_matter.issueInvolvesProtection ∨
        section167_unlisted_constitutional_matter.issueInvolvesEnforcement) := by
  simp [ConstitutionalMatterDefinition.includes,
    section167_unlisted_constitutional_matter]


/-- Section 168(1)–(2): SCA composition and bench size are statutory. -/
theorem section168_sca_composition_is_statutorily_determined
    (c : SupremeCourtOfAppealComposition) (h : c.valid) :
    c.hasPresident ∧ c.hasDeputyPresident ∧
      c.numberOfAppealJudgesDeterminedByNationalAct ∧
      c.numberOfJudgesForEachMatterDeterminedByNationalAct := h

/-! ## Section 168 concrete composition and jurisdiction witnesses -/

/-- Section 168(1)–(2): both office-holders exist and both the total
appeal-judge complement and the bench for each matter are determined by
national legislation. No statutory number is invented here. -/
def section168_valid_sca_composition : SupremeCourtOfAppealComposition where
  hasPresident := True
  hasDeputyPresident := True
  numberOfAppealJudgesDeterminedByNationalAct := True
  numberOfJudgesForEachMatterDeterminedByNationalAct := True

theorem section168_valid_sca_composition_is_valid :
    section168_valid_sca_composition.valid := by
  simp [SupremeCourtOfAppealComposition.valid,
    section168_valid_sca_composition]

theorem section168_sca_requires_president :
    ¬ { section168_valid_sca_composition with hasPresident := False }.valid := by
  simp [SupremeCourtOfAppealComposition.valid,
    section168_valid_sca_composition]

theorem section168_sca_requires_deputy_president :
    ¬ { section168_valid_sca_composition with hasDeputyPresident := False }.valid := by
  simp [SupremeCourtOfAppealComposition.valid,
    section168_valid_sca_composition]

theorem section168_sca_total_judges_must_be_statutorily_determined :
    ¬ { section168_valid_sca_composition with
        numberOfAppealJudgesDeterminedByNationalAct := False }.valid := by
  simp [SupremeCourtOfAppealComposition.valid,
    section168_valid_sca_composition]

theorem section168_sca_panel_size_must_be_statutorily_determined :
    ¬ { section168_valid_sca_composition with
        numberOfJudgesForEachMatterDeterminedByNationalAct := False }.valid := by
  simp [SupremeCourtOfAppealComposition.valid,
    section168_valid_sca_composition]

/-- A connected issue is a separate jurisdictional class, but its appeal
must still arise from the High Court or a court of similar status. -/
def section168_connected_issue_from_qualifying_appeal :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := False
  appealArisesFromHighCourtOrSimilarStatusCourt := False
  matterIsLabourOrCompetition := False
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := True
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := True
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := False
  referralCircumstancesDefinedByAct := False

theorem section168_connected_issue_from_qualifying_appeal_is_within_power :
    section168_connected_issue_from_qualifying_appeal.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_connected_issue_from_qualifying_appeal]

def section168_appeal_from_non_qualifying_court :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := True
  appealArisesFromHighCourtOrSimilarStatusCourt := False
  matterIsLabourOrCompetition := False
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := False
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := False
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := False
  referralCircumstancesDefinedByAct := False

theorem section168_appeal_from_non_qualifying_court_is_invalid :
    ¬ section168_appeal_from_non_qualifying_court.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_appeal_from_non_qualifying_court]

def section168_connected_issue_from_non_qualifying_court :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := False
  appealArisesFromHighCourtOrSimilarStatusCourt := False
  matterIsLabourOrCompetition := False
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := True
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := False
  connectedAppealExcludedByAct := False
  matterIsOtherMatterReferredByAct := False
  referralCircumstancesDefinedByAct := False

theorem section168_connected_issue_from_non_qualifying_court_is_invalid :
    ¬ section168_connected_issue_from_non_qualifying_court.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_connected_issue_from_non_qualifying_court]

def section168_connected_labour_issue_excluded_by_act :
    SupremeCourtOfAppealJurisdiction where
  matterIsAppeal := False
  appealArisesFromHighCourtOrSimilarStatusCourt := False
  matterIsLabourOrCompetition := True
  ActExcludesLabourOrCompetitionMatter := False
  matterIsIssueConnectedWithAppeal := True
  connectedAppealArisesFromHighCourtOrSimilarStatusCourt := True
  connectedAppealExcludedByAct := True
  matterIsOtherMatterReferredByAct := False
  referralCircumstancesDefinedByAct := False

theorem section168_connected_labour_issue_excluded_by_act_is_invalid :
    ¬ section168_connected_labour_issue_excluded_by_act.withinPower := by
  simp [SupremeCourtOfAppealJurisdiction.withinPower,
    section168_connected_labour_issue_excluded_by_act]

/-- Section 168(3): appeal/connected-issue routes, the limited labour and
competition exclusion, and the separate statutory-referral route. -/
theorem section168_sca_appellate_jurisdiction
    (j : SupremeCourtOfAppealJurisdiction) (h : j.withinPower) :
    (j.matterIsAppeal →
      j.appealArisesFromHighCourtOrSimilarStatusCourt ∧
      ¬ (j.matterIsLabourOrCompetition ∧
        j.ActExcludesLabourOrCompetitionMatter)) ∧
    (j.matterIsIssueConnectedWithAppeal →
      j.connectedAppealArisesFromHighCourtOrSimilarStatusCourt ∧
      ¬ (j.matterIsLabourOrCompetition ∧
        j.connectedAppealExcludedByAct)) ∧
    (j.matterIsOtherMatterReferredByAct →
      j.referralCircumstancesDefinedByAct) ∧
    (j.matterIsAppeal ∨ j.matterIsIssueConnectedWithAppeal ∨
      j.matterIsOtherMatterReferredByAct) := h


/-! ## Direct proof anchors: Chapter 8, Sections 169–173 -/

/-- Section 169(1): High Court jurisdiction respects direct Constitutional
Court jurisdiction and statutory allocation to similar-status courts. -/
theorem section169_high_court_jurisdiction_is_bounded
    (j : HighCourtJurisdiction) (h : j.withinPower) : j.withinPower := h

/-- Section 169(2)–(3): Division, seat, jurisdiction and judicial
leadership arrangements are determined by national legislation. -/
theorem section169_high_court_divisions_follow_statutory_framework
    (d : HighCourtDivisionStructure) (h : d.valid) :
    d.divisionsDeterminedByNationalAct ∧
      d.eachDivisionHasOneOrMoreSeats ∧
      d.jurisdictionAssignedToDivisionOrSeatWithinDivisionByAct ∧
      d.eachDivisionHasJudgePresident ∧
      d.mayHaveOneOrMoreDeputyJudgesPresident ∧
      d.numberOfOtherJudgesDeterminedByNationalLaw := h

/-- Section 170: lower-status courts may not determine legislative or
presidential-conduct constitutionality. -/
theorem section170_lower_court_constitutional_limit
    (j : OtherCourtJurisdiction) (h : j.withinPower)
    (hLower : j.courtBelowHighCourtStatus) :
    ¬ j.enquiresIntoConstitutionalityOfLegislation ∧
      ¬ j.rulesOnConstitutionalityOfPresidentialConduct :=
  h.2.2 hLower

/-- Section 171: court procedures and rules are provided for in national law. -/
theorem section171_court_procedure_is_governed_by_national_law
    (p : CourtProcedureFramework) (h : p.valid) :
    p.allCourtsFunctionUnderNationalLegislation ∧
      p.rulesAndProceduresProvidedByNationalLegislation := h

/-- Section 171 positive witness: both the functioning of every court
and the provision of its rules and procedures are grounded in national
legislation. -/
def section171_valid_court_procedure_framework : CourtProcedureFramework where
  allCourtsFunctionUnderNationalLegislation := True
  rulesAndProceduresProvidedByNationalLegislation := True

theorem section171_valid_court_procedure_framework_is_valid :
    section171_valid_court_procedure_framework.valid := by
  simp [CourtProcedureFramework.valid,
    section171_valid_court_procedure_framework]

theorem section171_courts_must_function_under_national_legislation :
    ¬ { section171_valid_court_procedure_framework with
        allCourtsFunctionUnderNationalLegislation := False }.valid := by
  simp [CourtProcedureFramework.valid,
    section171_valid_court_procedure_framework]

theorem section171_rules_and_procedures_require_national_legislation :
    ¬ { section171_valid_court_procedure_framework with
        rulesAndProceduresProvidedByNationalLegislation := False }.valid := by
  simp [CourtProcedureFramework.valid,
    section171_valid_court_procedure_framework]

/-- Section 172(1): inconsistency requires invalidity to the extent of
inconsistency; remedial tailoring remains discretionary. -/
theorem section172_constitutional_remedy_obligations
    (r : ConstitutionalMatterRemedy) (h : r.compliant) :
    (r.lawOrConductInconsistentWithConstitution →
      r.declaredInvalidToExtentOfInconsistency) ∧
    (r.retrospectiveEffectLimited → r.justAndEquitableOrderMade) ∧
    (r.declarationSuspended →
      r.justAndEquitableOrderMade ∧ r.suspensionPeriodSpecified ∧
        r.suspensionConditionsSpecified) := h

/-- Section 172(2): specified invalidity orders acquire force only after
Constitutional Court confirmation. -/
theorem section172_invalidity_order_requires_confirmation
    (c : ConstitutionalInvalidityConfirmation) (h : c.hasForce)
    (hSource : c.orderBySupremeCourtOfAppeal ∨
      c.orderByHighCourtOfSouthAfrica ∨ c.orderByCourtOfSimilarStatus) :
    c.confirmedByConstitutionalCourt := h hSource

/-- Section 172(2): referral, interim relief and direct application routes
are constrained by the invalidity-order and sufficient-interest predicates. -/
theorem section172_national_legislation_must_provide_for_referral
    (r : ConstitutionalInvalidityReferral) (h : r.valid) :
    r.nationalLawProvidesReferralToConstitutionalCourt := h.1

theorem section172_invalidity_order_must_be_referred
    (r : ConstitutionalInvalidityReferral) (h : r.valid)
    (hOrder : r.orderMadeBySpecifiedSuperiorCourt ∧
      r.orderIsConstitutionallyInvalid) :
    r.orderReferredToConstitutionalCourt := h.2.1 hOrder

theorem section172_invalidity_referral_and_interim_relief
    (r : ConstitutionalInvalidityReferral) (h : r.valid) :
    (r.orderMadeBySpecifiedSuperiorCourt ∧
      r.orderIsConstitutionallyInvalid →
      r.orderReferredToConstitutionalCourt) ∧
    (r.temporaryInterdictOrOtherReliefGrantedToParty →
      r.orderIsConstitutionallyInvalid) ∧
    (r.proceedingsAdjournedPendingConstitutionalCourtDecision →
      r.orderIsConstitutionallyInvalid) ∧
    (r.directAppealOccurs →
      r.orderMadeBySpecifiedSuperiorCourt ∧
        r.orderIsConstitutionallyInvalid ∧
        r.applicantHasSufficientInterest ∧
        r.directAppealSeeksConfirmationOrVariation) ∧
    (r.directApplicationOccurs →
      r.orderMadeBySpecifiedSuperiorCourt ∧
        r.orderIsConstitutionallyInvalid ∧
        r.applicantHasSufficientInterest ∧
        r.directApplicationSeeksConfirmationOrVariation) := by
  rcases h with ⟨hLaw, hReferral, hRelief, hAdjourn, hAppeal, hApplication⟩
  exact ⟨hReferral, hRelief, hAdjourn, hAppeal, hApplication⟩

theorem section172_direct_appeal_requires_sufficient_interest_and_proper_object
    (r : ConstitutionalInvalidityReferral) (h : r.valid)
    (hAppeal : r.directAppealOccurs) :
    r.orderMadeBySpecifiedSuperiorCourt ∧
      r.orderIsConstitutionallyInvalid ∧
      r.applicantHasSufficientInterest ∧
      r.directAppealSeeksConfirmationOrVariation := by
  rcases h with ⟨hLaw, hReferral, hRelief, hAdjourn,
    hAppealRule, hApplicationRule⟩
  exact hAppealRule hAppeal

theorem section172_direct_application_requires_sufficient_interest_and_proper_object
    (r : ConstitutionalInvalidityReferral) (h : r.valid)
    (hApplication : r.directApplicationOccurs) :
    r.orderMadeBySpecifiedSuperiorCourt ∧
      r.orderIsConstitutionallyInvalid ∧
      r.applicantHasSufficientInterest ∧
      r.directApplicationSeeksConfirmationOrVariation := by
  rcases h with ⟨hLaw, hReferral, hRelief, hAdjourn,
    hAppealRule, hApplicationRule⟩
  exact hApplicationRule hApplication

/-- Section 173: the specified superior courts retain inherent process and
common-law powers, taking the interests of justice into account. -/
theorem section173_inherent_judicial_power
    (p : InherentJudicialPower) (h : p.valid) :
    p.courtIsConstitutionalCourt ∨
      p.courtIsSupremeCourtOfAppeal ∨
      p.courtIsHighCourtOfSouthAfrica := h


/-! ## Direct proof anchors: Chapter 8, Sections 174–180 -/

/-- Section 174(1)–(2): all appointees must be qualified and fit and proper;
Constitutional Court appointees must also be citizens, and broad demographic
representation must be considered. -/
theorem section174_qualification_citizenship_and_representation
    (a : DetailedJudicialAppointment) (h : a.valid)
    (hCC : a.route = .chiefJusticeOrDeputyChiefJustice ∨
      a.route = .otherConstitutionalCourtJudge) :
    a.appropriatelyQualifiedAndFitAndProper ∧
      a.constitutionalCourtAppointeeIsSouthAfricanCitizen ∧
      a.broadRacialAndGenderCompositionConsidered := by
  simp only [DetailedJudicialAppointment.valid] at h
  rcases h with ⟨hFit, hCitizen, hRepresentation, hChief, hSCA,
    hCCRoute, hOther, hOfficer, hOath⟩
  exact ⟨hFit, hCitizen hCC, hRepresentation⟩

/-- Section 174(3): the senior judicial appointments follow their distinct
presidential consultation requirements. -/
theorem section174_senior_appointments_follow_consultation_routes
    (a : DetailedJudicialAppointment) (h : a.valid) :
    (a.route = .chiefJusticeOrDeputyChiefJustice →
      a.presidentAppoints ∧ a.consultsJSC ∧
        a.consultsNationalAssemblyPartyLeaders) ∧
    (a.route = .supremeCourtOfAppealPresidentOrDeputyPresident →
      a.presidentAppoints ∧ a.consultsJSC) := by
  simp only [DetailedJudicialAppointment.valid] at h
  rcases h with ⟨_, _, _, hChief, hSCA, _, _, _, _⟩
  exact ⟨hChief, hSCA⟩

/-- Section 174(4): Constitutional Court appointments use the JSC list,
reasoned rejection and supplementary-list sequence. -/
theorem section174_constitutional_court_appointment_list_process
    (a : DetailedJudicialAppointment) (h : a.valid)
    (hCC : a.route = .otherConstitutionalCourtJudge) :
    a.presidentAppoints ∧ a.consultsChiefJustice ∧
      a.consultsNationalAssemblyPartyLeaders ∧
      a.JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade ∧
      a.presidentMayAppointFromInitialList ∧
      (a.anyNomineeUnacceptableAndAppointmentRemains →
        a.presidentGivesReasonsForUnacceptableNominees ∧
        a.JSCProvidesSupplementaryNominees ∧
        a.remainingAppointmentsFromSupplementedList) := by
  simp only [DetailedJudicialAppointment.valid] at h
  rcases h with ⟨_, _, _, _, _, hCCRoute, _, _, _⟩
  exact hCCRoute hCC

/-- Section 174(6): judges of other courts are appointed on JSC advice. -/
theorem section174_other_court_judges_appointed_on_jsc_advice
    (a : DetailedJudicialAppointment) (h : a.valid)
    (hOther : a.route = .judgeOfAnotherCourt) :
    a.presidentAppoints ∧ a.appointmentOnJSCAdvice := by
  simp only [DetailedJudicialAppointment.valid] at h
  rcases h with ⟨_, _, _, _, _, _, hOtherRoute, _, _⟩
  exact hOtherRoute hOther

/-- Section 174(7): an Act must govern the appointment and personnel actions
of other judicial officers and ensure each listed action occurs without
favour or prejudice. -/
theorem section174_other_judicial_officers_act_and_fair_process
    (a : DetailedJudicialAppointment) (h : a.valid)
    (hOther : a.route = .otherJudicialOfficer) :
    a.otherOfficerPersonnelActionsGovernedByNationalAct ∧
    a.otherOfficerAppointmentsWithoutFavourOrPrejudice ∧
    a.otherOfficerPromotionsWithoutFavourOrPrejudice ∧
    a.otherOfficerTransfersWithoutFavourOrPrejudice ∧
    a.otherOfficerDismissalsWithoutFavourOrPrejudice ∧
    a.otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice := by
  simp only [DetailedJudicialAppointment.valid] at h
  rcases h with ⟨_, _, _, _, _, _, _, hOfficer, _⟩
  exact hOfficer hOther

/-- Section 174(8): the constitutional oath or affirmation precedes
performance of judicial functions. -/
theorem section174_oath_precedes_judicial_functions
    (a : DetailedJudicialAppointment) (h : a.valid) :
    a.oathTakenUnderSchedule2BeforeFunctions := by
  simp only [DetailedJudicialAppointment.valid] at h
  rcases h with ⟨_, _, _, _, _, _, _, _, hOath⟩
  exact hOath

/-- Section 175(1): an acting senior-court appointment is within the
President's authority only where the vacancy/absence and recommendation/
concurrence conditions are met. The Constitution confers a power; it does
not require the President to exercise it in every qualifying case. -/
theorem section175_acting_constitutional_court_appointment_conditions
    (a : ActingJudicialAppointment) (h : a.valid)
    (hActing : a.appointmentToActingDeputyChiefJustice ∨
      a.appointmentToActingConstitutionalCourtJudge) :
    a.presidentHasAuthorityToAppointActingJudicialOfficer ∧ a.vacancyOrAbsenceInOffice ∧
      a.recommendedByJusticeCabinetMember ∧ a.chiefJusticeConcurs := by
  rcases h with ⟨hAuthority, hAppointment, _, _⟩
  have hHasAuthority := hAppointment hActing
  exact ⟨hHasAuthority, hAuthority hHasAuthority⟩

/-- Section 175(1): the Section 174(4) eligibility restriction applies to
an acting Deputy Chief Justice, not to every acting Constitutional Court
judge. -/
theorem section175_acting_deputy_chief_justice_eligibility
    (a : ActingJudicialAppointment) (h : a.valid)
    (hActingDeputy : a.appointmentToActingDeputyChiefJustice) :
    a.actingDeputyChiefJusticeAppointeeWasAppointedUnderSection174_4 :=
  h.2.2.1 hActingDeputy

/-- Section 175(2): the justice Cabinet member has a discretionary
power to appoint acting judges to other courts, after consulting the
senior judge of the court concerned. -/
theorem section175_other_court_acting_appointment_conditions
    (a : ActingJudicialAppointment) (h : a.valid)
    (hOther : a.appointmentToOtherCourt) :
    a.ministerHasAuthorityToAppointActingJudge ∧ a.seniorJudgeConsulted := by
  exact h.2.2.2.1 hOther

/-- Section 175(2) uses mandatory language. When the factual need for an
acting appointment to another court exists, the justice Cabinet member must
make the appointment after consulting that court's senior judge. The model
keeps the factual need separate from the constitutional duty. -/
theorem section175_other_court_must_appoint_after_consultation
    (a : ActingJudicialAppointment) (h : a.valid)
    (hNeed : a.otherCourtAppointmentNeedExists) :
    a.appointmentToOtherCourt ∧ a.ministerHasAuthorityToAppointActingJudge ∧
      a.seniorJudgeConsulted := h.2.2.2.2 hNeed

/-- Section 176: Constitutional Court tenure, statutory discharge of other
judges and non-reduction of judicial remuneration. -/
theorem section176_tenure_and_remuneration_protections
    (t : JudicialTenureAndRemuneration) (h : t.valid) :
    (((t.constitutionalCourtYearsInOffice = 12 ∧
        t.constitutionalCourtAgeAtEnd ≤ 70) ∨
      (t.constitutionalCourtAgeAtEnd = 70 ∧
        t.constitutionalCourtYearsInOffice ≤ 12)) ∨ t.termExtendedByAct) ∧
      t.constitutionalCourtTermNonRenewable ∧
      (t.otherJudgeStillInOffice ↔
        ¬ t.otherJudgeDischargedUnderNationalAct) ∧
      t.judicialSalariesAllowancesBenefitsNotReduced := h

/-- Section 176(3): the remuneration guarantee is independently
testable; salaries, allowances and benefits cannot be reduced. -/
def section176_judicial_remuneration_protected :
    JudicialTenureAndRemuneration where
  constitutionalCourtYearsInOffice := 12
  constitutionalCourtAgeAtEnd := 70
  constitutionalCourtTermNonRenewable := True
  termExtendedByAct := False
  otherJudgeStillInOffice := True
  otherJudgeDischargedUnderNationalAct := False
  judicialSalariesAllowancesBenefitsNotReduced := True

theorem section176_judicial_remuneration_protection_is_compliant :
    section176_judicial_remuneration_protected.valid := by
  simp [JudicialTenureAndRemuneration.valid,
    section176_judicial_remuneration_protected]

def section176_judicial_remuneration_reduced :
    JudicialTenureAndRemuneration where
  constitutionalCourtYearsInOffice := 12
  constitutionalCourtAgeAtEnd := 70
  constitutionalCourtTermNonRenewable := True
  termExtendedByAct := False
  otherJudgeStillInOffice := True
  otherJudgeDischargedUnderNationalAct := False
  judicialSalariesAllowancesBenefitsNotReduced := False

theorem section176_reduction_of_judicial_remuneration_is_noncompliant :
    ¬ section176_judicial_remuneration_reduced.valid := by
  simp [JudicialTenureAndRemuneration.valid,
    section176_judicial_remuneration_reduced]

/-- Section 177(1)–(2): removal requires a specified JSC finding, a
two-thirds National Assembly resolution and presidential removal. -/
theorem section177_removal_requires_one_jsc_ground_and_two_thirds
    (r : JudicialRemoval) (h : r.valid)
    (hResolution : r.removalResolutionAdopted) :
    (r.JSCFindsIncapacity ∨ r.JSCFindsGrossIncompetence ∨
      r.JSCFindsGrossMisconduct) ∧
      (0 < r.totalNationalAssemblyMembers ∧
        r.nationalAssemblyVotesForRemoval ≤ r.totalNationalAssemblyMembers ∧
        r.nationalAssemblyVotesForRemoval * 3 ≥
          r.totalNationalAssemblyMembers * 2) ∧
      r.presidentRemovesJudge := by
  exact h.1 hResolution

/-- A zero-member National Assembly cannot satisfy the section 177(1)(b)
two-thirds removal threshold. -/
def section177_zero_member_assembly_removal : JudicialRemoval where
  JSCFindsIncapacity := False
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := True
  nationalAssemblyVotesForRemoval := 0
  totalNationalAssemblyMembers := 0
  removalResolutionAdopted := True
  presidentRemovesJudge := True
  JSCProcedurePending := False
  JSCAdvisesSuspension := False
  presidentSuspendsJudge := False

theorem section177_zero_member_assembly_removal_is_invalid :
    ¬ section177_zero_member_assembly_removal.valid := by
  simp [JudicialRemoval.valid,
    section177_zero_member_assembly_removal]

def section177_two_thirds_removal_boundary_valid : JudicialRemoval where
  JSCFindsIncapacity := False
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := True
  nationalAssemblyVotesForRemoval := 267
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := True
  presidentRemovesJudge := True
  JSCProcedurePending := False
  JSCAdvisesSuspension := False
  presidentSuspendsJudge := False

theorem section177_two_thirds_boundary_is_sufficient :
    section177_two_thirds_removal_boundary_valid.valid := by
  simp [JudicialRemoval.valid, section177_two_thirds_removal_boundary_valid]


/-- Reusable valid removal record for each of the three separate JSC grounds. -/
def section177_removal_case
    (incapacity grossIncompetence grossMisconduct : Prop) :
    JudicialRemoval where
  JSCFindsIncapacity := incapacity
  JSCFindsGrossIncompetence := grossIncompetence
  JSCFindsGrossMisconduct := grossMisconduct
  nationalAssemblyVotesForRemoval := 267
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := True
  presidentRemovesJudge := True
  JSCProcedurePending := False
  JSCAdvisesSuspension := False
  presidentSuspendsJudge := False

theorem section177_incapacity_ground_is_sufficient :
    (section177_removal_case True False False).valid := by
  simp [section177_removal_case, JudicialRemoval.valid]

theorem section177_gross_incompetence_ground_is_sufficient :
    (section177_removal_case False True False).valid := by
  simp [section177_removal_case, JudicialRemoval.valid]

theorem section177_gross_misconduct_ground_is_sufficient :
    (section177_removal_case False False True).valid := by
  simp [section177_removal_case, JudicialRemoval.valid]

def section177_removal_without_any_jsc_ground :
    JudicialRemoval :=
  section177_removal_case False False False

theorem section177_removal_without_any_jsc_ground_is_invalid :
    ¬ section177_removal_without_any_jsc_ground.valid := by
  simp [section177_removal_without_any_jsc_ground,
    section177_removal_case, JudicialRemoval.valid]

/-- Once a qualifying subsection (1) resolution is adopted, subsection (2)
makes the President's removal of the judge mandatory. -/
theorem section177_president_must_remove_after_resolution
    (r : JudicialRemoval) (h : r.valid)
    (hResolution : r.removalResolutionAdopted) :
    r.presidentRemovesJudge := (h.1 hResolution).2.2

def section177_resolution_without_presidential_removal :
    JudicialRemoval where
  JSCFindsIncapacity := True
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := False
  nationalAssemblyVotesForRemoval := 267
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := True
  presidentRemovesJudge := False
  JSCProcedurePending := False
  JSCAdvisesSuspension := False
  presidentSuspendsJudge := False

theorem section177_resolution_without_presidential_removal_is_invalid :
    ¬ section177_resolution_without_presidential_removal.valid := by
  simp [JudicialRemoval.valid,
    section177_resolution_without_presidential_removal]

def section177_suspension_without_jsc_advice :
    JudicialRemoval where
  JSCFindsIncapacity := False
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := False
  nationalAssemblyVotesForRemoval := 0
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := False
  presidentRemovesJudge := False
  JSCProcedurePending := True
  JSCAdvisesSuspension := False
  presidentSuspendsJudge := True

theorem section177_suspension_without_jsc_advice_is_invalid :
    ¬ section177_suspension_without_jsc_advice.valid := by
  simp [JudicialRemoval.valid, section177_suspension_without_jsc_advice]

def section177_suspension_without_pending_procedure :
    JudicialRemoval where
  JSCFindsIncapacity := False
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := False
  nationalAssemblyVotesForRemoval := 0
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := False
  presidentRemovesJudge := False
  JSCProcedurePending := False
  JSCAdvisesSuspension := True
  presidentSuspendsJudge := True

theorem section177_suspension_without_pending_procedure_is_invalid :
    ¬ section177_suspension_without_pending_procedure.valid := by
  simp [JudicialRemoval.valid, section177_suspension_without_pending_procedure]

def section177_below_two_thirds_removal_boundary : JudicialRemoval where
  JSCFindsIncapacity := True
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := False
  nationalAssemblyVotesForRemoval := 266
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := True
  presidentRemovesJudge := True
  JSCProcedurePending := False
  JSCAdvisesSuspension := False
  presidentSuspendsJudge := False

theorem section177_below_two_thirds_is_insufficient :
    ¬ section177_below_two_thirds_removal_boundary.valid := by
  simp [JudicialRemoval.valid, section177_below_two_thirds_removal_boundary]

/-- Section 177(3): suspension is discretionary and requires both a
pending subsection (1) procedure and advice from the JSC. -/
theorem section177_suspension_requires_jsc_procedure_and_advice
    (r : JudicialRemoval) (h : r.valid)
    (hSuspend : r.presidentSuspendsJudge) :
    r.JSCProcedurePending ∧ r.JSCAdvisesSuspension := h.2.2 hSuspend



/-- Section 177(1)'s "only if" also excludes presidential removal without
the qualifying Assembly resolution and the JSC finding. -/
theorem section177_president_cannot_remove_without_constitutional_predicates
    (r : JudicialRemoval) (h : r.valid)
    (hRemoval : r.presidentRemovesJudge) :
    r.removalResolutionAdopted ∧
      (r.JSCFindsIncapacity ∨ r.JSCFindsGrossIncompetence ∨
        r.JSCFindsGrossMisconduct) ∧
      (0 < r.totalNationalAssemblyMembers ∧
        r.nationalAssemblyVotesForRemoval ≤ r.totalNationalAssemblyMembers ∧
        r.nationalAssemblyVotesForRemoval * 3 ≥
          r.totalNationalAssemblyMembers * 2) :=
  h.2.1 hRemoval

/-- Section 177(3) is discretionary: JSC advice and a pending procedure
permit suspension but do not compel the President to suspend. -/
def section177_procedure_without_suspension : JudicialRemoval where
  JSCFindsIncapacity := False
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := False
  nationalAssemblyVotesForRemoval := 0
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := False
  presidentRemovesJudge := False
  JSCProcedurePending := True
  JSCAdvisesSuspension := True
  presidentSuspendsJudge := False

theorem section177_advice_does_not_compel_suspension :
    section177_procedure_without_suspension.valid ∧
      section177_procedure_without_suspension.JSCProcedurePending ∧
      section177_procedure_without_suspension.JSCAdvisesSuspension ∧
      ¬ section177_procedure_without_suspension.presidentSuspendsJudge := by
  simp [JudicialRemoval.valid, section177_procedure_without_suspension]

def section177_suspension_during_pending_jsc_procedure : JudicialRemoval where
  JSCFindsIncapacity := False
  JSCFindsGrossIncompetence := False
  JSCFindsGrossMisconduct := False
  nationalAssemblyVotesForRemoval := 0
  totalNationalAssemblyMembers := 400
  removalResolutionAdopted := False
  presidentRemovesJudge := False
  JSCProcedurePending := True
  JSCAdvisesSuspension := True
  presidentSuspendsJudge := True

theorem section177_suspension_is_permitted_during_jsc_procedure :
    section177_suspension_during_pending_jsc_procedure.valid := by
  simp [JudicialRemoval.valid, section177_suspension_during_pending_jsc_procedure]

/-- Section 178(6): a Commission decision requires support from a
majority of the Commission's members, not merely a majority of votes cast. -/
structure JudicialServiceCommissionDecision where
  totalCommissionMembers : Nat
  votesSupportingDecision : Nat
  decisionAdopted : Prop

def JudicialServiceCommissionDecision.valid
    (d : JudicialServiceCommissionDecision) : Prop :=
  d.decisionAdopted →
    0 < d.totalCommissionMembers ∧
    d.votesSupportingDecision ≤ d.totalCommissionMembers ∧
    d.votesSupportingDecision * 2 > d.totalCommissionMembers

theorem section178_six_decision_requires_majority_of_all_members
    (d : JudicialServiceCommissionDecision) (h : d.valid)
    (hAdopted : d.decisionAdopted) :
    0 < d.totalCommissionMembers ∧
      d.votesSupportingDecision ≤ d.totalCommissionMembers ∧
      d.votesSupportingDecision * 2 > d.totalCommissionMembers :=
  h hAdopted

def section178_half_of_members_is_not_a_majority :
    JudicialServiceCommissionDecision where
  totalCommissionMembers := 10
  votesSupportingDecision := 5
  decisionAdopted := True

theorem section178_half_of_members_does_not_satisfy_majority :
    ¬ section178_half_of_members_is_not_a_majority.valid := by
  simp [JudicialServiceCommissionDecision.valid,
    section178_half_of_members_is_not_a_majority]

/-- Section 178(1): the JSC's constitutionally specified membership
numbers and provincial/opposition thresholds are preserved. -/
theorem section178_membership_numbers_and_thresholds
    (j : JudicialServiceCommissionComposition) (h : j.valid) :
    j.practisingAdvocatesNominatedAndAppointed = 2 ∧
      j.practisingAttorneysNominatedAndAppointed = 2 ∧
      j.nationalAssemblyDesignees = 6 ∧
      j.oppositionMembersAmongAssemblyDesignees ≥ 3 ∧
      j.NCOPPermanentDelegates = 4 ∧
      j.provincesSupportingNCOPDesignation ≥ 6 ∧
      j.presidentialDesigneesAfterPartyConsultation = 4 := by
  rcases h with ⟨_, _, _, _, hAdv, hAtt, _, hNA, hOpp, hNCOP, hProv, hPres, _, _, _, _, _⟩
  exact ⟨hAdv, hAtt, hNA, hOpp, hNCOP, hProv, hPres⟩

/-- Section 178(4): the Commission has the powers and functions
assigned to it by the Constitution and national legislation. -/
theorem section178_four_commission_powers_and_functions
    (j : JudicialServiceCommissionComposition) (h : j.valid) :
    j.commissionHasConstitutionalAndStatutoryPowers := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hPowers, _⟩
  exact hPowers

/-- Section 178(5): for non-appointment business, designated Assembly and
NCOP members do not sit; the Commission may advise national government on
judiciary and administration-of-justice matters. -/
theorem section178_non_appointment_business_and_advisory_power
    (j : JudicialServiceCommissionComposition) (h : j.valid) :
    j.nonAppointmentBusinessExcludesAssemblyAndNCOPDesignees ∧
      j.mayAdviseNationalGovernmentOnJudiciaryAndJustice := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hBusiness, _, hAdvice⟩
  exact ⟨hBusiness, hAdvice⟩

/-- Section 178(2): when nominees equal vacancies, all are appointed;
when nominees exceed vacancies, sufficient nominees are appointed to fill
the vacancies after consultation and with profession-wide representation. -/
theorem section178_two_professional_appointments_fill_vacancies
    (j : JudicialServiceCommissionAdditionalRules)
    (h : j.valid) :
    (j.advocateNominees = j.advocateVacancies →
      j.advocatesAppointed = j.advocateVacancies) ∧
    (j.advocateNominees > j.advocateVacancies →
      j.consultsProfessionWhenNomineesExceedVacancies ∧
      j.appointmentsRepresentProfessionAsWhole ∧
      j.advocatesAppointed = j.advocateVacancies) ∧
    (j.attorneyNominees = j.attorneyVacancies →
      j.attorneysAppointed = j.attorneyVacancies) ∧
    (j.attorneyNominees > j.attorneyVacancies →
      j.consultsProfessionWhenNomineesExceedVacancies ∧
      j.appointmentsRepresentProfessionAsWhole ∧
      j.attorneysAppointed = j.attorneyVacancies) := by
  rcases h with ⟨_, _, hAdvEqual, hAdvExcess, hAttEqual,
    hAttExcess, _, _, _⟩
  exact ⟨(fun hEqual => (hAdvEqual hEqual).2),
    hAdvExcess,
    (fun hEqual => (hAttEqual hEqual).2),
    hAttExcess⟩

/-- A profession with five nominees and three vacancies cannot be
treated as compliant if only two nominees are appointed. -/
def section178_advocate_vacancies_underfilled :
    JudicialServiceCommissionAdditionalRules where
  advocateNominees := 5
  advocateVacancies := 3
  advocatesAppointed := 2
  attorneyNominees := 0
  attorneyVacancies := 0
  attorneysAppointed := 0
  presidentAppointsAllWhenNomineesEqualVacancies := True
  consultsProfessionWhenNomineesExceedVacancies := True
  appointmentsRepresentProfessionAsWhole := True
  memberTenure := {
    NCOPMembersStillServing := True
    NCOPMembersReplacedTogether := False
    VacancyOccurredInNCOPMemberNumber := False
    OtherMembersStillServing := True
    OtherMembersReplacedByDesignatingOrNominatingAuthority := False }
  deputyAlternates := {
    chiefJusticeTemporarilyUnable := False
    deputyChiefJusticeActsAsAlternate := False
    supremeCourtOfAppealPresidentTemporarilyUnable := False
    deputyPresidentOfSupremeCourtOfAppealActsAsAlternate := False }
  optionalAlternateAppointments := []

theorem section178_underfilled_professional_vacancies_are_invalid :
    ¬ section178_advocate_vacancies_underfilled.valid := by
  simp [JudicialServiceCommissionAdditionalRules.valid,
    section178_advocate_vacancies_underfilled,
    JudicialServiceCommissionDeputyAlternates.compliant]

/-- Section 178(2), (3), (7) and (8): membership continuity,
profession-sensitive appointments and valid optional alternates are governed by the model. -/
theorem section178_additional_membership_and_alternate_rules
    (j : JudicialServiceCommissionAdditionalRules) (h : j.valid) :
    j.memberTenure.valid ∧
      j.deputyAlternates.compliant ∧
      (∀ alternate, alternate ∈ j.optionalAlternateAppointments →
        alternate.permitted) := by
  rcases h with ⟨_, _, _, _, _, _, hTenure, hDeputies, hAlternates⟩
  exact ⟨hTenure, hDeputies, hAlternates⟩


/-- Positive source witness for every current section 178(1) membership
category and the Division-specific participation condition. -/
def section178_valid_composition : JudicialServiceCommissionComposition where
  chiefJusticePresides := True
  supremeCourtOfAppealPresidentIncluded := True
  judgePresidentDesignatedByJudgesPresidents := True
  justiceCabinetMemberOrAlternateIncluded := True
  practisingAdvocatesNominatedAndAppointed := 2
  practisingAttorneysNominatedAndAppointed := 2
  lawTeacherDesignatedByUniversityTeachers := True
  nationalAssemblyDesignees := 6
  oppositionMembersAmongAssemblyDesignees := 3
  NCOPPermanentDelegates := 4
  provincesSupportingNCOPDesignation := 6
  presidentialDesigneesAfterPartyConsultation := 4
  divisionMatterUnderConsideration := True
  judgePresidentParticipatesWhenRelevant := True
  judgePresidentAlternateParticipatesWhenRelevant := False
  judgePresidentAlternateDesignatedByJudgePresident := False
  provincialPremierParticipatesWhenRelevant := True
  provincialPremierAlternateParticipatesWhenRelevant := False
  provincialPremierAlternateDesignatedByPremier := False
  commissionDecisionsSupportedByMajority := True
  nonAppointmentBusinessExcludesAssemblyAndNCOPDesignees := True
  commissionHasConstitutionalAndStatutoryPowers := True
  mayAdviseNationalGovernmentOnJudiciaryAndJustice := True

theorem section178_valid_composition_is_valid :
    section178_valid_composition.valid := by
  simp [JudicialServiceCommissionComposition.valid,
    section178_valid_composition]

theorem section178_required_officeholders_are_present
    (j : JudicialServiceCommissionComposition) (h : j.valid) :
    j.chiefJusticePresides ∧
      j.supremeCourtOfAppealPresidentIncluded ∧
      j.judgePresidentDesignatedByJudgesPresidents ∧
      j.justiceCabinetMemberOrAlternateIncluded ∧
      j.lawTeacherDesignatedByUniversityTeachers := by
  rcases h with ⟨hCJ, hSCA, hJP, hJustice, _, _, hTeacher, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hCJ, hSCA, hJP, hJustice, hTeacher⟩

def section178_composition_missing_chief_justice_presiding :
    JudicialServiceCommissionComposition :=
  { section178_valid_composition with chiefJusticePresides := False }

theorem section178_composition_missing_chief_justice_presiding_is_invalid :
    ¬ section178_composition_missing_chief_justice_presiding.valid := by
  simp [JudicialServiceCommissionComposition.valid,
    section178_composition_missing_chief_justice_presiding,
    section178_valid_composition]

def section178_composition_with_only_two_opposition_members :
    JudicialServiceCommissionComposition :=
  { section178_valid_composition with oppositionMembersAmongAssemblyDesignees := 2 }

theorem section178_composition_with_only_two_opposition_members_is_invalid :
    ¬ section178_composition_with_only_two_opposition_members.valid := by
  simp [JudicialServiceCommissionComposition.valid,
    section178_composition_with_only_two_opposition_members,
    section178_valid_composition]

def section178_composition_with_five_supporting_provinces :
    JudicialServiceCommissionComposition :=
  { section178_valid_composition with provincesSupportingNCOPDesignation := 5 }

theorem section178_composition_with_five_supporting_provinces_is_invalid :
    ¬ section178_composition_with_five_supporting_provinces.valid := by
  simp [JudicialServiceCommissionComposition.valid,
    section178_composition_with_five_supporting_provinces,
    section178_valid_composition]

def section178_division_matter_without_premier_participation :
    JudicialServiceCommissionComposition :=
  { section178_valid_composition with
    provincialPremierParticipatesWhenRelevant := False
    provincialPremierAlternateParticipatesWhenRelevant := False }

theorem section178_division_matter_without_premier_participation_is_invalid :
    ¬ section178_division_matter_without_premier_participation.valid := by
  simp [JudicialServiceCommissionComposition.valid,
    section178_division_matter_without_premier_participation,
    section178_valid_composition]

/-- Section 178(8)(c): the Judges Presidents may designate an alternate
for the Judge President member, in the same manner, for temporary inability. -/
def section178_judge_president_alternate :
    JudicialServiceCommissionAlternateAppointment where
  category := .judgePresidentDesignatedByJudgesPresidents
  designatedByOriginalAppointingOrNominatingAuthority := True
  designatedInSameMannerAsOriginal := True
  originalMemberTemporarilyUnable := True
  reason := .incapacity

theorem section178_judge_president_alternate_is_permitted :
    section178_judge_president_alternate.permitted := by
  simp [JudicialServiceCommissionAlternateAppointment.permitted,
    section178_judge_president_alternate]

def section178_judge_president_alternate_wrong_manner :
    JudicialServiceCommissionAlternateAppointment :=
  { section178_judge_president_alternate with
    designatedInSameMannerAsOriginal := False }

theorem section178_judge_president_alternate_wrong_manner_is_invalid :
    ¬ section178_judge_president_alternate_wrong_manner.permitted := by
  simp [JudicialServiceCommissionAlternateAppointment.permitted,
    section178_judge_president_alternate_wrong_manner,
    section178_judge_president_alternate]

def section178_judge_president_alternate_without_temporary_inability :
    JudicialServiceCommissionAlternateAppointment :=
  { section178_judge_president_alternate with
    originalMemberTemporarilyUnable := False }

theorem section178_judge_president_alternate_without_temporary_inability_is_invalid :
    ¬ section178_judge_president_alternate_without_temporary_inability.permitted := by
  simp [JudicialServiceCommissionAlternateAppointment.permitted,
    section178_judge_president_alternate_without_temporary_inability,
    section178_judge_president_alternate]

/-- Positive subsection (2) witness: advocates exceed vacancies and the
President consults the profession; attorneys exactly equal vacancies. -/
def section178_valid_additional_rules :
    JudicialServiceCommissionAdditionalRules where
  advocateNominees := 3
  advocateVacancies := 2
  advocatesAppointed := 2
  attorneyNominees := 2
  attorneyVacancies := 2
  attorneysAppointed := 2
  presidentAppointsAllWhenNomineesEqualVacancies := True
  consultsProfessionWhenNomineesExceedVacancies := True
  appointmentsRepresentProfessionAsWhole := True
  memberTenure := section178_members_before_tenure_ending_event
  deputyAlternates := {
    chiefJusticeTemporarilyUnable := False
    deputyChiefJusticeActsAsAlternate := False
    supremeCourtOfAppealPresidentTemporarilyUnable := False
    deputyPresidentOfSupremeCourtOfAppealActsAsAlternate := False
  }
  optionalAlternateAppointments := [section178_judge_president_alternate]

theorem section178_valid_additional_rules_is_valid :
    section178_valid_additional_rules.valid := by
  simp [JudicialServiceCommissionAdditionalRules.valid,
    section178_valid_additional_rules,
    section178_judge_president_alternate,
    JudicialServiceCommissionMemberTenure.valid,
    section178_members_before_tenure_ending_event,
    JudicialServiceCommissionDeputyAlternates.compliant,
    JudicialServiceCommissionAlternateAppointment.permitted,
    section178_members_remain_in_office_before_replacement_or_vacancy]

def section178_professional_excess_without_consultation :
    JudicialServiceCommissionAdditionalRules :=
  { section178_valid_additional_rules with
    consultsProfessionWhenNomineesExceedVacancies := False }

theorem section178_professional_excess_without_consultation_is_invalid :
    ¬ section178_professional_excess_without_consultation.valid := by
  simp [JudicialServiceCommissionAdditionalRules.valid,
    section178_professional_excess_without_consultation,
    section178_valid_additional_rules,
    section178_judge_president_alternate,
    JudicialServiceCommissionMemberTenure.valid,
    section178_members_before_tenure_ending_event,
    JudicialServiceCommissionDeputyAlternates.compliant,
    JudicialServiceCommissionAlternateAppointment.permitted]

def section178_majority_decision_is_valid : JudicialServiceCommissionDecision where
  totalCommissionMembers := 15
  votesSupportingDecision := 8
  decisionAdopted := True

theorem section178_majority_decision_is_valid_proof :
    section178_majority_decision_is_valid.valid := by
  simp [JudicialServiceCommissionDecision.valid,
    section178_majority_decision_is_valid]

/-- Section 179(1)–(4),(6): the national authority's single structure,
prosecutorial mandate, statutory director allocation, independence and
ministerial final responsibility. -/
theorem section179_national_prosecuting_authority_structure_and_mandate
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.singleNationalAuthority ∧ p.establishedByNationalLegislation ∧
      p.nationalDirectorHeadsAuthority ∧ p.nationalDirectorAppointedByPresidentAsHeadOfNationalExecutive ∧
      p.mayInstituteCriminalProceedingsForState ∧
      p.incidentalFunctionsNecessaryToProceedings ∧
      p.actsWithoutFearFavourOrPrejudice ∧
      p.justiceMinisterHasFinalResponsibility ∧
      p.otherMattersDeterminedByNationalLegislation := by
  rcases h with ⟨h1, h2, h3, h4, _, _, _, h8, h9, h10, h11, h12⟩
  exact ⟨h1, h2, h3, h4, h8, h9, h10, h11, h12⟩

/-- Section 179(5): policy and directives are mandatory; intervention
and review are conditional powers with their stated procedural safeguards. -/
theorem section179_national_director_policy_intervention_and_review
    (p : NationalDirectorProsecutionPowers) (h : p.valid) :
    p.policyDeterminedWithJusticeMinisterConcurrence ∧
      p.directorsConsultedOnPolicy ∧ p.policyDirectivesIssued ∧
      p.mayInterveneWhenDirectivesNotCompliedWith ∧
      p.mayReviewDecisionToProsecuteOrNot ∧
      (p.reviewOccurs →
        p.relevantDirectorConsultedForReview ∧
        p.accusedRepresentationsTaken ∧
        p.complainantRepresentationsTaken ∧
        (p.otherPartyConsideredRelevant →
          p.otherRelevantPartyRepresentationsTaken) ∧
        p.representationsTakenWithinSpecifiedPeriod) := h

theorem section179_prosecution_process_must_observe_policy_and_directives
    (p : ProsecutionProcessCompliance) (h : p.valid) :
    p.prosecutionPolicyObserved ∧ p.policyDirectivesObserved := h

theorem section179_review_requires_consultation_and_representations
    (p : NationalDirectorProsecutionPowers) (h : p.valid)
    (hReview : p.reviewOccurs) :
    p.relevantDirectorConsultedForReview ∧
      p.accusedRepresentationsTaken ∧
      p.complainantRepresentationsTaken ∧
      (p.otherPartyConsideredRelevant →
        p.otherRelevantPartyRepresentationsTaken) ∧
      p.representationsTakenWithinSpecifiedPeriod := by
  exact h.2.2.2.2.2 hReview

theorem section179_review_requires_accused_representations
    (p : NationalDirectorProsecutionPowers) (h : p.valid)
    (hReview : p.reviewOccurs) :
    p.accusedRepresentationsTaken :=
  (section179_review_requires_consultation_and_representations p h hReview).2.1

theorem section179_review_requires_complainant_representations
    (p : NationalDirectorProsecutionPowers) (h : p.valid)
    (hReview : p.reviewOccurs) :
    p.complainantRepresentationsTaken :=
  (section179_review_requires_consultation_and_representations p h hReview).2.2.1

theorem section179_review_requires_relevant_other_party_representations
    (p : NationalDirectorProsecutionPowers) (h : p.valid)
    (hReview : p.reviewOccurs) :
    p.otherPartyConsideredRelevant →
      p.otherRelevantPartyRepresentationsTaken :=
  (section179_review_requires_consultation_and_representations p h hReview).2.2.2.1

theorem section179_review_representations_within_specified_period
    (p : NationalDirectorProsecutionPowers) (h : p.valid)
    (hReview : p.reviewOccurs) :
    p.representationsTakenWithinSpecifiedPeriod :=
  (section179_review_requires_consultation_and_representations p h hReview).2.2.2.2

/-- Section 179(1): the Constitution requires one national
prosecuting authority structured by national legislation. -/
theorem section179_single_national_authority_and_legislative_structure
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.singleNationalAuthority ∧ p.establishedByNationalLegislation :=
  ⟨h.1, h.2.1⟩

/-- Section 179(1)(a): the NDPP heads the authority and is appointed by the
President acting as head of the national executive. -/
theorem section179_ndpp_heads_authority_and_is_executively_appointed
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.nationalDirectorHeadsAuthority ∧
      p.nationalDirectorAppointedByPresidentAsHeadOfNationalExecutive :=
  ⟨h.2.2.1, h.2.2.2.1⟩

/-- Section 179(1)(b): the Directors and prosecutors are provided for by
national legislation. -/
theorem section179_directors_and_prosecutors_are_legislatively_provided
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.directorsAndProsecutorsProvidedByAct := h.2.2.2.2.1

/-- Section 179(2): the prosecuting authority has the prosecution power and
the necessary incidental functions. -/
theorem section179_prosecution_power_and_incidental_functions
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.mayInstituteCriminalProceedingsForState ∧
      p.incidentalFunctionsNecessaryToProceedings := by
  rcases h with ⟨_, _, _, _, _, _, _, hPower, hIncidental, _, _, _⟩
  exact ⟨hPower, hIncidental⟩

/-- Section 179(3): national legislation must ensure appropriate
qualifications and specific-jurisdiction responsibility. -/
theorem section179_directors_qualification_and_jurisdiction
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.directorsAppropriatelyQualified ∧
      p.directorsResponsibleForSpecificJurisdictionsSubjectToSubsection5 := by
  rcases h with ⟨_, _, _, _, _, hQualified, hJurisdictions, _, _, _, _, _⟩
  exact ⟨hQualified, hJurisdictions⟩

/-- Section 179(4): the prosecuting authority's functions are exercised
without fear, favour or prejudice. -/
theorem section179_prosecutorial_independence
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.actsWithoutFearFavourOrPrejudice := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hIndependent, _, _⟩
  exact hIndependent

/-- Section 179(6): final responsibility rests with the justice Cabinet
member. -/
theorem section179_ministerial_final_responsibility
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.justiceMinisterHasFinalResponsibility := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hResponsibility, _⟩
  exact hResponsibility

/-- Section 179(7): all other prosecuting-authority matters are reserved
to national legislation. -/
theorem section179_other_matters_reserved_to_national_legislation
    (p : NationalProsecutingAuthority) (h : p.compliant) :
    p.otherMattersDeterminedByNationalLegislation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hOther⟩
  exact hOther

/-- Section 179(5)(a)–(b): policy determination, concurrence, consultation
and issuing directives are mandatory constitutional functions. -/
theorem section179_policy_and_directive_duties
    (p : NationalDirectorProsecutionPowers) (h : p.valid) :
    p.policyDeterminedWithJusticeMinisterConcurrence ∧
      p.directorsConsultedOnPolicy ∧ p.policyDirectivesIssued := by
  exact ⟨h.1, h.2.1, h.2.2.1⟩

/-- Section 179(5)(c): intervention is an available power, not a duty to
intervene in every instance of non-compliance. -/
theorem section179_intervention_power_is_conditional
    (i : ProsecutionDirectiveIntervention) (h : i.valid) :
    i.ndppHasInterventionPower ∧
      (i.interventionOccurs → i.directivesNotCompliedWith) := h

def OtherAdministrationOfJusticeMatters.valid
    (m : OtherAdministrationOfJusticeMatters) : Prop :=
  m.mayProvideForJudicialTraining ∧
  m.mayProvideForJudicialComplaintsProcedures ∧
  m.mayProvideForNonJudicialParticipationInCourtDecisions

/-- Section 180's listed subjects are permissive legislative
competences; their availability is not itself an enactment event. -/
theorem section180_lists_permissive_legislative_subjects
    (m : OtherAdministrationOfJusticeMatters) (h : m.valid) :
    m.mayProvideForJudicialTraining ∧
      m.mayProvideForJudicialComplaintsProcedures ∧
      m.mayProvideForNonJudicialParticipationInCourtDecisions :=
  ⟨h.1, h.2.1, h.2.2⟩

/-- Section 174(5): at least four Constitutional Court members must have
been judges when appointed to that Court. -/
structure ConstitutionalCourtPriorJudicialService where
  minimumOfFourMaintainedAtAllTimes : Prop
  membersWhoWereJudgesAtAppointment : Nat

def ConstitutionalCourtPriorJudicialService.valid
    (c : ConstitutionalCourtPriorJudicialService) : Prop :=
  c.minimumOfFourMaintainedAtAllTimes ∧
    c.membersWhoWereJudgesAtAppointment ≥ 4

theorem section174_four_constitutional_court_members_were_judges
    (c : ConstitutionalCourtPriorJudicialService) (h : c.valid) :
    c.minimumOfFourMaintainedAtAllTimes ∧
      c.membersWhoWereJudgesAtAppointment ≥ 4 := h

def section174_four_judges_snapshot_without_continuity :
    ConstitutionalCourtPriorJudicialService where
  minimumOfFourMaintainedAtAllTimes := False
  membersWhoWereJudgesAtAppointment := 4

theorem section174_four_judge_minimum_is_continuous_not_snapshot_only :
    ¬ section174_four_judges_snapshot_without_continuity.valid := by
  simp [ConstitutionalCourtPriorJudicialService.valid,
    section174_four_judges_snapshot_without_continuity]


/-! ## Section 174 — complete source-bounded appointment conditions -/

/-- Sections 174(1) and (2) apply across the appointment routes: qualification
and fitness are required, and broad racial/gender composition must be
considered. The latter is a duty of consideration, not a quota. -/
theorem section174_every_appointment_requires_qualification_and_fitness
    (a : DetailedJudicialAppointment) (h : a.valid) :
    a.appropriatelyQualifiedAndFitAndProper := h.1

theorem section174_every_appointment_requires_composition_consideration
    (a : DetailedJudicialAppointment) (h : a.valid) :
    a.broadRacialAndGenderCompositionConsidered := h.2.2.1

/-- Citizenship applies to every Constitutional Court appointment, including
the separate route for judges other than the Chief Justice and Deputy Chief
Justice. -/
theorem section174_other_constitutional_court_judge_requires_citizenship
    (a : DetailedJudicialAppointment) (h : a.valid)
    (hRoute : a.route = .otherConstitutionalCourtJudge) :
    a.constitutionalCourtAppointeeIsSouthAfricanCitizen :=
  h.2.1 (Or.inr hRoute)

theorem section174_non_citizen_other_constitutional_court_appointment_is_invalid
    (a : DetailedJudicialAppointment)
    (hRoute : a.route = .otherConstitutionalCourtJudge)
    (hNotCitizen : ¬ a.constitutionalCourtAppointeeIsSouthAfricanCitizen) :
    ¬ a.valid := by
  intro hValid
  exact hNotCitizen
    (section174_other_constitutional_court_judge_requires_citizenship
      a hValid hRoute)

/-- A Chief Justice appointment with both constitutionally required
consultations is a positive witness for section 174(3). -/
def section174_chief_justice_route_with_required_consultations :
    SeniorJudicialAppointmentConsultation where
  presidentActsAsHeadOfNationalExecutive := True
  appointmentIsChiefJusticeOrDeputyChiefJustice := True
  appointmentIsSCAPresidentOrDeputyPresident := False
  presidentAppoints := True
  JudicialServiceCommissionConsulted := True
  NationalAssemblyPartyLeadersConsulted := True

theorem section174_chief_justice_route_with_required_consultations_is_valid :
    section174_chief_justice_route_with_required_consultations.compliant := by
  simp [SeniorJudicialAppointmentConsultation.compliant,
    section174_chief_justice_route_with_required_consultations]

/-- The SCA leadership route fails if the Judicial Service Commission is
not consulted, even though party-leader consultation is not an additional
condition for that route. -/
def section174_sca_route_without_jsc_consultation :
    SeniorJudicialAppointmentConsultation where
  presidentActsAsHeadOfNationalExecutive := True
  appointmentIsChiefJusticeOrDeputyChiefJustice := False
  appointmentIsSCAPresidentOrDeputyPresident := True
  presidentAppoints := True
  JudicialServiceCommissionConsulted := False
  NationalAssemblyPartyLeadersConsulted := False

theorem section174_sca_route_without_jsc_consultation_is_invalid :
    ¬ section174_sca_route_without_jsc_consultation.compliant := by
  simp [SeniorJudicialAppointmentConsultation.compliant,
    section174_sca_route_without_jsc_consultation]

/-- Parametric witness for the conditional subsection (4)(b)–(c) sequence.
When an unacceptable nominee remains to be replaced, reasons, JSC
supplementation and appointment from the supplemented list are all required. -/
def section174_cc_other_judge_rejection_case
    (givesReasons : Prop) (jscSupplements : Prop)
    (remainingFromSupplementedList : Prop) :
    DetailedJudicialAppointment where
  route := .otherConstitutionalCourtJudge
  appropriatelyQualifiedAndFitAndProper := True
  constitutionalCourtAppointeeIsSouthAfricanCitizen := True
  broadRacialAndGenderCompositionConsidered := True
  presidentAppoints := True
  consultsJSC := False
  consultsNationalAssemblyPartyLeaders := True
  consultsChiefJustice := True
  JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade := True
  presidentMayAppointFromInitialList := True
  anyNomineeUnacceptableAndAppointmentRemains := True
  presidentGivesReasonsForUnacceptableNominees := givesReasons
  JSCProvidesSupplementaryNominees := jscSupplements
  remainingAppointmentsFromSupplementedList := remainingFromSupplementedList
  appointmentOnJSCAdvice := False
  otherOfficerPersonnelActionsGovernedByNationalAct := False
  otherOfficerAppointmentsWithoutFavourOrPrejudice := False
  otherOfficerPromotionsWithoutFavourOrPrejudice := False
  otherOfficerTransfersWithoutFavourOrPrejudice := False
  otherOfficerDismissalsWithoutFavourOrPrejudice := False
  otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice := False
  oathTakenUnderSchedule2BeforeFunctions := True

def section174_cc_other_judge_rejection_with_supplement :
    DetailedJudicialAppointment :=
  section174_cc_other_judge_rejection_case True True True

theorem section174_cc_other_judge_rejection_with_supplement_is_valid :
    section174_cc_other_judge_rejection_with_supplement.valid := by
  simp [section174_cc_other_judge_rejection_with_supplement,
    section174_cc_other_judge_rejection_case,
    DetailedJudicialAppointment.valid]

theorem section174_cc_rejection_without_reasons_is_invalid :
    ¬ (section174_cc_other_judge_rejection_case False True True).valid := by
  simp [section174_cc_other_judge_rejection_case,
    DetailedJudicialAppointment.valid]

theorem section174_cc_rejection_without_jsc_supplement_is_invalid :
    ¬ (section174_cc_other_judge_rejection_case True False True).valid := by
  simp [section174_cc_other_judge_rejection_case,
    DetailedJudicialAppointment.valid]

theorem section174_cc_remaining_appointment_not_from_supplement_is_invalid :
    ¬ (section174_cc_other_judge_rejection_case True True False).valid := by
  simp [section174_cc_other_judge_rejection_case,
    DetailedJudicialAppointment.valid]

/-- The continuous four-member requirement has a positive exact-boundary
witness, distinct from a mere snapshot count. -/
def section174_four_prior_judges_at_all_times :
    ConstitutionalCourtPriorJudicialService where
  minimumOfFourMaintainedAtAllTimes := True
  membersWhoWereJudgesAtAppointment := 4

theorem section174_four_prior_judges_at_all_times_is_valid :
    section174_four_prior_judges_at_all_times.valid := by
  simp [ConstitutionalCourtPriorJudicialService.valid,
    section174_four_prior_judges_at_all_times]

def section174_only_three_prior_judges_is_invalid :
    ConstitutionalCourtPriorJudicialService where
  minimumOfFourMaintainedAtAllTimes := True
  membersWhoWereJudgesAtAppointment := 3

theorem section174_only_three_prior_judges_is_invalid_proof :
    ¬ section174_only_three_prior_judges_is_invalid.valid := by
  simp [ConstitutionalCourtPriorJudicialService.valid,
    section174_only_three_prior_judges_is_invalid]

/-- A judge of another court is appointed by the President on JSC advice;
the advice is an express constitutional condition. -/
def section174_other_court_judge_case (hasJSCAdvice : Prop) :
    DetailedJudicialAppointment where
  route := .judgeOfAnotherCourt
  appropriatelyQualifiedAndFitAndProper := True
  constitutionalCourtAppointeeIsSouthAfricanCitizen := False
  broadRacialAndGenderCompositionConsidered := True
  presidentAppoints := True
  consultsJSC := False
  consultsNationalAssemblyPartyLeaders := False
  consultsChiefJustice := False
  JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade := False
  presidentMayAppointFromInitialList := False
  anyNomineeUnacceptableAndAppointmentRemains := False
  presidentGivesReasonsForUnacceptableNominees := False
  JSCProvidesSupplementaryNominees := False
  remainingAppointmentsFromSupplementedList := False
  appointmentOnJSCAdvice := hasJSCAdvice
  otherOfficerPersonnelActionsGovernedByNationalAct := False
  otherOfficerAppointmentsWithoutFavourOrPrejudice := False
  otherOfficerPromotionsWithoutFavourOrPrejudice := False
  otherOfficerTransfersWithoutFavourOrPrejudice := False
  otherOfficerDismissalsWithoutFavourOrPrejudice := False
  otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice := False
  oathTakenUnderSchedule2BeforeFunctions := True

theorem section174_other_court_judge_with_jsc_advice_is_valid :
    (section174_other_court_judge_case True).valid := by
  simp [section174_other_court_judge_case, DetailedJudicialAppointment.valid]

theorem section174_other_court_judge_without_jsc_advice_is_invalid :
    ¬ (section174_other_court_judge_case False).valid := by
  simp [section174_other_court_judge_case, DetailedJudicialAppointment.valid]

/-- Other judicial officers' personnel regime: the Constitution requires an
Act to govern the listed actions and to ensure each occurs without favour or
prejudice. The contents of that Act are deliberately not researched here. -/
def section174_other_judicial_officer_case
    (actProvidesFramework appointmentsFair promotionsFair transfersFair
      dismissalsFair disciplineFair : Prop) :
    DetailedJudicialAppointment where
  route := .otherJudicialOfficer
  appropriatelyQualifiedAndFitAndProper := True
  constitutionalCourtAppointeeIsSouthAfricanCitizen := False
  broadRacialAndGenderCompositionConsidered := True
  presidentAppoints := False
  consultsJSC := False
  consultsNationalAssemblyPartyLeaders := False
  consultsChiefJustice := False
  JSCPreparesListWithThreeMoreNamesThanAppointmentsToBeMade := False
  presidentMayAppointFromInitialList := False
  anyNomineeUnacceptableAndAppointmentRemains := False
  presidentGivesReasonsForUnacceptableNominees := False
  JSCProvidesSupplementaryNominees := False
  remainingAppointmentsFromSupplementedList := False
  appointmentOnJSCAdvice := False
  otherOfficerPersonnelActionsGovernedByNationalAct := actProvidesFramework
  otherOfficerAppointmentsWithoutFavourOrPrejudice := appointmentsFair
  otherOfficerPromotionsWithoutFavourOrPrejudice := promotionsFair
  otherOfficerTransfersWithoutFavourOrPrejudice := transfersFair
  otherOfficerDismissalsWithoutFavourOrPrejudice := dismissalsFair
  otherOfficerDisciplinaryStepsWithoutFavourOrPrejudice := disciplineFair
  oathTakenUnderSchedule2BeforeFunctions := True

def section174_other_judicial_officer_fair_process :
    DetailedJudicialAppointment :=
  section174_other_judicial_officer_case True True True True True True

theorem section174_other_judicial_officer_fair_process_is_valid :
    section174_other_judicial_officer_fair_process.valid := by
  simp [section174_other_judicial_officer_fair_process,
    section174_other_judicial_officer_case, DetailedJudicialAppointment.valid]

theorem section174_other_judicial_officer_without_act_is_invalid :
    ¬ (section174_other_judicial_officer_case False True True True True True).valid := by
  simp [section174_other_judicial_officer_case, DetailedJudicialAppointment.valid]

theorem section174_other_judicial_officer_unfair_appointment_is_invalid :
    ¬ (section174_other_judicial_officer_case True False True True True True).valid := by
  simp [section174_other_judicial_officer_case, DetailedJudicialAppointment.valid]

theorem section174_other_judicial_officer_unfair_promotion_is_invalid :
    ¬ (section174_other_judicial_officer_case True True False True True True).valid := by
  simp [section174_other_judicial_officer_case, DetailedJudicialAppointment.valid]

theorem section174_other_judicial_officer_unfair_transfer_is_invalid :
    ¬ (section174_other_judicial_officer_case True True True False True True).valid := by
  simp [section174_other_judicial_officer_case, DetailedJudicialAppointment.valid]

theorem section174_other_judicial_officer_unfair_dismissal_is_invalid :
    ¬ (section174_other_judicial_officer_case True True True True False True).valid := by
  simp [section174_other_judicial_officer_case, DetailedJudicialAppointment.valid]

theorem section174_other_judicial_officer_unfair_disciplinary_step_is_invalid :
    ¬ (section174_other_judicial_officer_case True True True True True False).valid := by
  simp [section174_other_judicial_officer_case, DetailedJudicialAppointment.valid]

/-- Section 174(8) is linked directly to the Constitution's Schedule 2
office-specific oath event. Judges use item 6(1)–(2); other judicial officers
use item 6(3)'s nationally prescribed form. -/
structure Section174JudicialOathSequence where
  event : SouthAfricaConstitution.Schedules.Schedule2OathEvent
  oathOrAffirmationCompleted : Prop
  judicialFunctionsBegin : Prop

def Section174JudicialOathSequence.valid
    (s : Section174JudicialOathSequence) : Prop :=
  (s.event.office = .judgeOrActingJudge ∨
    s.event.office = .otherJudicialOfficer) ∧
  s.event.valid ∧
  (s.judicialFunctionsBegin → s.oathOrAffirmationCompleted)

theorem section174_schedule2_oath_event_is_required
    (s : Section174JudicialOathSequence) (h : s.valid) :
    s.event.valid := h.2.1

theorem section174_oath_or_affirmation_must_precede_functions
    (s : Section174JudicialOathSequence) (h : s.valid)
    (hFunctions : s.judicialFunctionsBegin) :
    s.oathOrAffirmationCompleted := h.2.2 hFunctions

def section174_judge_schedule2_oath_event :
    SouthAfricaConstitution.Schedules.Schedule2OathEvent where
  office := .judgeOrActingJudge
  judicialCourt := some .highCourt
  commitment := .judge {
    faithfulToRepublic := True
    upholdAndProtectConstitutionAndHumanRights := True
    administerJusticeToAllPersonsAlike := True
    administerJusticeWithoutFear := True
    administerJusticeWithoutFavour := True
    administerJusticeWithoutPrejudice := True
    administerJusticeInAccordanceWithConstitutionAndLaw := True
  }
  invocation := { form := .solemnAffirmation, saysSoHelpMeGod := false }
  administeringAuthority := .chiefJusticeOrDesignatedJudge
  legislativeVacancy := False
  newChiefJusticeNotAlreadyJudge := False
  deputyChiefJusticeAvailable := False
  oathTakenInPresenceOfAssembly := False

def section174_other_officer_schedule2_oath_event :
    SouthAfricaConstitution.Schedules.Schedule2OathEvent where
  office := .otherJudicialOfficer
  judicialCourt := none
  commitment := .otherJudicialOfficerUnderNationalLaw True
  invocation := { form := .solemnAffirmation, saysSoHelpMeGod := false }
  administeringAuthority := .nationalLegislation
  legislativeVacancy := False
  newChiefJusticeNotAlreadyJudge := False
  deputyChiefJusticeAvailable := False
  oathTakenInPresenceOfAssembly := False

def section174_judge_oath_before_functions :
    Section174JudicialOathSequence where
  event := section174_judge_schedule2_oath_event
  oathOrAffirmationCompleted := True
  judicialFunctionsBegin := True

def section174_other_officer_oath_before_functions :
    Section174JudicialOathSequence where
  event := section174_other_officer_schedule2_oath_event
  oathOrAffirmationCompleted := True
  judicialFunctionsBegin := True

theorem section174_judge_oath_before_functions_is_valid :
    section174_judge_oath_before_functions.valid := by
  simp [Section174JudicialOathSequence.valid,
    section174_judge_oath_before_functions,
    section174_judge_schedule2_oath_event,
    SouthAfricaConstitution.Schedules.Schedule2OathEvent.valid,
    SouthAfricaConstitution.Schedules.Schedule2OathCommitment.matchesOffice,
    SouthAfricaConstitution.Schedules.Schedule2OathCommitment.compliant,
    SouthAfricaConstitution.Schedules.JudicialOathCommitment.compliant,
    SouthAfricaConstitution.Schedules.Schedule2Invocation.valid]

theorem section174_other_officer_oath_before_functions_is_valid :
    section174_other_officer_oath_before_functions.valid := by
  simp [Section174JudicialOathSequence.valid,
    section174_other_officer_oath_before_functions,
    section174_other_officer_schedule2_oath_event,
    SouthAfricaConstitution.Schedules.Schedule2OathEvent.valid,
    SouthAfricaConstitution.Schedules.Schedule2OathCommitment.matchesOffice,
    SouthAfricaConstitution.Schedules.Schedule2OathCommitment.compliant,
    SouthAfricaConstitution.Schedules.Schedule2Invocation.valid]

def section174_judicial_functions_begin_before_oath :
    Section174JudicialOathSequence where
  event := section174_judge_schedule2_oath_event
  oathOrAffirmationCompleted := False
  judicialFunctionsBegin := True

theorem section174_judicial_functions_before_oath_is_invalid :
    ¬ section174_judicial_functions_begin_before_oath.valid := by
  simp [Section174JudicialOathSequence.valid,
    section174_judicial_functions_begin_before_oath,
    section174_judge_schedule2_oath_event,
    SouthAfricaConstitution.Schedules.Schedule2OathEvent.valid,
    SouthAfricaConstitution.Schedules.Schedule2OathCommitment.matchesOffice,
    SouthAfricaConstitution.Schedules.Schedule2OathCommitment.compliant,
    SouthAfricaConstitution.Schedules.JudicialOathCommitment.compliant,
    SouthAfricaConstitution.Schedules.Schedule2Invocation.valid]


/-- Section 180: the residual legislative authority concerns matters not
dealt with in the Constitution; the listed subjects remain permissive. -/
def OtherAdministrationOfJusticeMatters.permitted
    (m : OtherAdministrationOfJusticeMatters) : Prop :=
  m.matterConcerningAdministrationOfJustice ∧
    m.valid ∧
    (m.nationalLegislationMayProvideForMatter ↔
      m.matterNotDealtWithInConstitution)

theorem section180_residual_legislation_requires_unaddressed_matter
    (m : OtherAdministrationOfJusticeMatters) (h : m.permitted)
    (hUnaddressed : m.matterNotDealtWithInConstitution) :
    m.nationalLegislationMayProvideForMatter := h.2.2.mpr hUnaddressed

theorem section180_permission_requires_administration_of_justice
    (m : OtherAdministrationOfJusticeMatters) (h : m.permitted) :
    m.matterConcerningAdministrationOfJustice := h.1

theorem section180_judicial_training_is_a_listed_permissive_subject
    (m : OtherAdministrationOfJusticeMatters) (h : m.permitted) :
    m.mayProvideForJudicialTraining := h.2.1.1

theorem section180_judicial_complaints_are_a_listed_permissive_subject
    (m : OtherAdministrationOfJusticeMatters) (h : m.permitted) :
    m.mayProvideForJudicialComplaintsProcedures := h.2.1.2.1

theorem section180_nonjudicial_participation_is_a_listed_permissive_subject
    (m : OtherAdministrationOfJusticeMatters) (h : m.permitted) :
    m.mayProvideForNonJudicialParticipationInCourtDecisions := h.2.1.2.2

def section180_nonjustice_matter_claiming_residual_power :
    OtherAdministrationOfJusticeMatters where
  matterConcerningAdministrationOfJustice := False
  matterNotDealtWithInConstitution := True
  nationalLegislationMayProvideForMatter := True
  nationalLegislationEnactedForMatter := False
  mayProvideForJudicialTraining := True
  mayProvideForJudicialComplaintsProcedures := True
  mayProvideForNonJudicialParticipationInCourtDecisions := True

theorem section180_residual_power_requires_justice_matter :
    ¬ section180_nonjustice_matter_claiming_residual_power.permitted := by
  simp [OtherAdministrationOfJusticeMatters.permitted,
    OtherAdministrationOfJusticeMatters.valid,
    section180_nonjustice_matter_claiming_residual_power]

/-- A residual administration-of-justice matter may remain unlegislated:
section 180 grants legislative competence but does not impose a duty to
enact legislation for every qualifying matter. -/
def section180_residual_matter_left_unlegislated :
    OtherAdministrationOfJusticeMatters where
  matterConcerningAdministrationOfJustice := True
  matterNotDealtWithInConstitution := True
  nationalLegislationMayProvideForMatter := True
  nationalLegislationEnactedForMatter := False
  mayProvideForJudicialTraining := True
  mayProvideForJudicialComplaintsProcedures := True
  mayProvideForNonJudicialParticipationInCourtDecisions := True

theorem section180_residual_legislative_permission_does_not_compel_enactment :
    section180_residual_matter_left_unlegislated.permitted ∧
      section180_residual_matter_left_unlegislated.nationalLegislationMayProvideForMatter ∧
      ¬ section180_residual_matter_left_unlegislated.nationalLegislationEnactedForMatter := by
  simp [OtherAdministrationOfJusticeMatters.permitted,
    OtherAdministrationOfJusticeMatters.valid,
    section180_residual_matter_left_unlegislated]

def section180_matter_already_dealt_with_but_claims_residual_power :
    OtherAdministrationOfJusticeMatters where
  matterConcerningAdministrationOfJustice := True
  matterNotDealtWithInConstitution := False
  nationalLegislationMayProvideForMatter := True
  nationalLegislationEnactedForMatter := False
  mayProvideForJudicialTraining := True
  mayProvideForJudicialComplaintsProcedures := True
  mayProvideForNonJudicialParticipationInCourtDecisions := True

theorem section180_residual_power_unavailable_for_matter_already_dealt_with :
    ¬ section180_matter_already_dealt_with_but_claims_residual_power.permitted := by
  simp [OtherAdministrationOfJusticeMatters.permitted,
    OtherAdministrationOfJusticeMatters.valid,
    section180_matter_already_dealt_with_but_claims_residual_power]


/-! ## Seventeenth Amendment: judicial-system restructuring

The Seventeenth Amendment (assented to 1 February 2013; commenced
23 August 2013) altered the constitutional architecture of Chapter 8.
This summary structure captures the Act's eleven distinct operative
changes without treating the later Superior Courts Act as part of the
constitutional amendment itself.
-/

/-- The Seventeenth Amendment's Chapter 8 change-set. Each field states
one bounded effect of sections 1–10 of the Act. -/
structure SeventeenthAmendmentJudicialRestructuring where
  chiefJusticeHeadsJudiciaryAndSetsCourtNormsAndStandards : Prop
  singleHighCourtOfSouthAfricaAndSimilarStatusAppealCourtsRecognised : Prop
  constitutionalCourtHighestCourtInAllMattersWithLeaveForOtherMatters : Prop
  constitutionalCourtConfirmsSpecifiedInvalidityOrders : Prop
  supremeCourtOfAppealJurisdictionReframedAsAppealsAndStatutoryReferrals : Prop
  highCourtOfSouthAfricaDivisionsAndSeatsStatutorilyDetermined : Prop
  lowerStatusCourtsCannotRuleOnLegislationOrPresidentialConductValidity : Prop
  specifiedInvalidityOrdersRequireConstitutionalCourtConfirmation : Prop
  superiorCourtsRetainInherentProcessAndCommonLawPower : Prop
  actingDeputyChiefJusticeAndActingJudicialAppointmentsRegulated : Prop
  judicialServiceCommissionProvincialMembershipTiedToHighCourtDivision : Prop

def SeventeenthAmendmentJudicialRestructuring.valid
    (a : SeventeenthAmendmentJudicialRestructuring) : Prop :=
  a.chiefJusticeHeadsJudiciaryAndSetsCourtNormsAndStandards ∧
  a.singleHighCourtOfSouthAfricaAndSimilarStatusAppealCourtsRecognised ∧
  a.constitutionalCourtHighestCourtInAllMattersWithLeaveForOtherMatters ∧
  a.constitutionalCourtConfirmsSpecifiedInvalidityOrders ∧
  a.supremeCourtOfAppealJurisdictionReframedAsAppealsAndStatutoryReferrals ∧
  a.highCourtOfSouthAfricaDivisionsAndSeatsStatutorilyDetermined ∧
  a.lowerStatusCourtsCannotRuleOnLegislationOrPresidentialConductValidity ∧
  a.specifiedInvalidityOrdersRequireConstitutionalCourtConfirmation ∧
  a.superiorCourtsRetainInherentProcessAndCommonLawPower ∧
  a.actingDeputyChiefJusticeAndActingJudicialAppointmentsRegulated ∧
  a.judicialServiceCommissionProvincialMembershipTiedToHighCourtDivision

/-- A complete Seventeenth Amendment change-set entails all eleven
separately registered constitutional effects. -/
theorem seventeenth_amendment_judicial_restructuring_effects
    (a : SeventeenthAmendmentJudicialRestructuring)
    (h : a.valid) :
    a.chiefJusticeHeadsJudiciaryAndSetsCourtNormsAndStandards ∧
    a.singleHighCourtOfSouthAfricaAndSimilarStatusAppealCourtsRecognised ∧
    a.constitutionalCourtHighestCourtInAllMattersWithLeaveForOtherMatters ∧
    a.constitutionalCourtConfirmsSpecifiedInvalidityOrders ∧
    a.supremeCourtOfAppealJurisdictionReframedAsAppealsAndStatutoryReferrals ∧
    a.highCourtOfSouthAfricaDivisionsAndSeatsStatutorilyDetermined ∧
    a.lowerStatusCourtsCannotRuleOnLegislationOrPresidentialConductValidity ∧
    a.specifiedInvalidityOrdersRequireConstitutionalCourtConfirmation ∧
    a.superiorCourtsRetainInherentProcessAndCommonLawPower ∧
    a.actingDeputyChiefJusticeAndActingJudicialAppointmentsRegulated ∧
    a.judicialServiceCommissionProvincialMembershipTiedToHighCourtDivision := h

/-- Fine-grained section 167 change-set for Act 72 of 2013, section 3.
The fields separate each jurisdictional condition and each category of
invalidity order that requires confirmation. -/
structure SeventeenthAmendmentSection167 where
  constitutionalCourtIsHighestCourtOfRepublic : Prop
  mayDecideConstitutionalMatters : Prop
  otherMattersRequireLeaveToAppeal : Prop
  otherMatterRaisesArguablePointOfLaw : Prop
  otherMatterIsOfGeneralPublicImportance : Prop
  otherMatterOughtToBeConsideredByConstitutionalCourt : Prop
  constitutionalCourtMakesFinalDecisionWithinItsJurisdiction : Prop
  constitutionalCourtMakesFinalDecisionOnActOfParliamentValidity : Prop
  constitutionalCourtMakesFinalDecisionOnProvincialActValidity : Prop
  constitutionalCourtMakesFinalDecisionOnPresidentialConductValidity : Prop
  mustConfirmSupremeCourtOfAppealInvalidityOrder : Prop
  mustConfirmHighCourtOfSouthAfricaInvalidityOrder : Prop
  mustConfirmSimilarStatusCourtInvalidityOrder : Prop

def SeventeenthAmendmentSection167.valid
    (s : SeventeenthAmendmentSection167) : Prop :=
  s.constitutionalCourtIsHighestCourtOfRepublic ∧
  s.mayDecideConstitutionalMatters ∧
  s.otherMattersRequireLeaveToAppeal ∧
  s.otherMatterRaisesArguablePointOfLaw ∧
  s.otherMatterIsOfGeneralPublicImportance ∧
  s.otherMatterOughtToBeConsideredByConstitutionalCourt ∧
  s.constitutionalCourtMakesFinalDecisionWithinItsJurisdiction ∧
  s.constitutionalCourtMakesFinalDecisionOnActOfParliamentValidity ∧
  s.constitutionalCourtMakesFinalDecisionOnProvincialActValidity ∧
  s.constitutionalCourtMakesFinalDecisionOnPresidentialConductValidity ∧
  s.mustConfirmSupremeCourtOfAppealInvalidityOrder ∧
  s.mustConfirmHighCourtOfSouthAfricaInvalidityOrder ∧
  s.mustConfirmSimilarStatusCourtInvalidityOrder

/-- Every distinct jurisdictional and confirmation condition in the
section 167 change-set is exposed by the validity proposition. -/
theorem seventeenth_amendment_section167_exact_conditions
    (s : SeventeenthAmendmentSection167)
    (h : s.valid) :
    s.constitutionalCourtIsHighestCourtOfRepublic ∧
    s.mayDecideConstitutionalMatters ∧
    s.otherMattersRequireLeaveToAppeal ∧
    s.otherMatterRaisesArguablePointOfLaw ∧
    s.otherMatterIsOfGeneralPublicImportance ∧
    s.otherMatterOughtToBeConsideredByConstitutionalCourt ∧
    s.constitutionalCourtMakesFinalDecisionWithinItsJurisdiction ∧
    s.constitutionalCourtMakesFinalDecisionOnActOfParliamentValidity ∧
    s.constitutionalCourtMakesFinalDecisionOnProvincialActValidity ∧
    s.constitutionalCourtMakesFinalDecisionOnPresidentialConductValidity ∧
    s.mustConfirmSupremeCourtOfAppealInvalidityOrder ∧
    s.mustConfirmHighCourtOfSouthAfricaInvalidityOrder ∧
    s.mustConfirmSimilarStatusCourtInvalidityOrder := h

/-- Fine-grained change-set for the multi-part Seventeenth Amendment
replacements in sections 166, 168, 169 and 175. Each field corresponds to a
separate clause-level condition in the enacted replacement text. -/
structure SeventeenthAmendmentSections166168169175 where
  section166HighCourtOfSouthAfricaRecognised : Prop
  section166HighCourtOfAppealMayBeEstablishedByAct : Prop
  section166AppealCourtHearsAppealsFromSimilarStatusCourts : Prop
  section166OtherCourtsEstablishedOrRecognisedByAct : Prop
  section166OtherCourtsMayIncludeSimilarStatusOrMagistratesCourts : Prop
  section168AppealsFromHighCourtOrSimilarStatusCourt : Prop
  section168LabourCompetitionExceptionAsDeterminedByAct : Prop
  section168OnlyAppeals : Prop
  section168IssuesConnectedWithAppeals : Prop
  section168OtherMattersReferredUnderActDefinedCircumstances : Prop
  section169ConstitutionalMattersSubjectToDirectConstitutionalCourtException : Prop
  section169SimilarStatusCourtAssignmentException : Prop
  section169OtherMattersNotAssignedToAnotherCourt : Prop
  section169DivisionsDeterminedByAct : Prop
  section169ActProvidesForEstablishmentOfDivisionsAndSeats : Prop
  section169ActProvidesForJurisdictionAssignmentToDivisionOrSeat : Prop
  section169EachDivisionHasJudgePresident : Prop
  section169DivisionMayHaveDeputyJudgesPresident : Prop
  section169OtherJudgesNumbersDeterminedByNationalLegislation : Prop
  section175ActingDeputyChiefJusticeOrConstitutionalCourtJudgeForVacancyOrAbsence : Prop
  section175AppointmentOnJusticeMinisterRecommendationAndChiefJusticeConcurrence : Prop
  section175ActingDeputyChiefJusticeChosenFromSection1744ConstitutionalCourtJudges : Prop
  section175OtherActingJudgesAppointedAfterConsultingSeniorJudge : Prop

def SeventeenthAmendmentSections166168169175.valid
    (s : SeventeenthAmendmentSections166168169175) : Prop :=
  s.section166HighCourtOfSouthAfricaRecognised ∧
  s.section166HighCourtOfAppealMayBeEstablishedByAct ∧
  s.section166AppealCourtHearsAppealsFromSimilarStatusCourts ∧
  s.section166OtherCourtsEstablishedOrRecognisedByAct ∧
  s.section166OtherCourtsMayIncludeSimilarStatusOrMagistratesCourts ∧
  s.section168AppealsFromHighCourtOrSimilarStatusCourt ∧
  s.section168LabourCompetitionExceptionAsDeterminedByAct ∧
  s.section168OnlyAppeals ∧
  s.section168IssuesConnectedWithAppeals ∧
  s.section168OtherMattersReferredUnderActDefinedCircumstances ∧
  s.section169ConstitutionalMattersSubjectToDirectConstitutionalCourtException ∧
  s.section169SimilarStatusCourtAssignmentException ∧
  s.section169OtherMattersNotAssignedToAnotherCourt ∧
  s.section169DivisionsDeterminedByAct ∧
  s.section169ActProvidesForEstablishmentOfDivisionsAndSeats ∧
  s.section169ActProvidesForJurisdictionAssignmentToDivisionOrSeat ∧
  s.section169EachDivisionHasJudgePresident ∧
  s.section169DivisionMayHaveDeputyJudgesPresident ∧
  s.section169OtherJudgesNumbersDeterminedByNationalLegislation ∧
  s.section175ActingDeputyChiefJusticeOrConstitutionalCourtJudgeForVacancyOrAbsence ∧
  s.section175AppointmentOnJusticeMinisterRecommendationAndChiefJusticeConcurrence ∧
  s.section175ActingDeputyChiefJusticeChosenFromSection1744ConstitutionalCourtJudges ∧
  s.section175OtherActingJudgesAppointedAfterConsultingSeniorJudge

/-- The detailed change-set exposes the separate conditions in each
multi-part replacement. This is a structural completeness theorem, not a
claim that the propositions are themselves verbatim text. -/
theorem seventeenth_amendment_sections166_168_169_175_conditions
    (s : SeventeenthAmendmentSections166168169175)
    (h : s.valid) :
    s.section166HighCourtOfSouthAfricaRecognised ∧
    s.section166HighCourtOfAppealMayBeEstablishedByAct ∧
    s.section166AppealCourtHearsAppealsFromSimilarStatusCourts ∧
    s.section166OtherCourtsEstablishedOrRecognisedByAct ∧
    s.section166OtherCourtsMayIncludeSimilarStatusOrMagistratesCourts ∧
    s.section168AppealsFromHighCourtOrSimilarStatusCourt ∧
    s.section168LabourCompetitionExceptionAsDeterminedByAct ∧
    s.section168OnlyAppeals ∧
    s.section168IssuesConnectedWithAppeals ∧
    s.section168OtherMattersReferredUnderActDefinedCircumstances ∧
    s.section169ConstitutionalMattersSubjectToDirectConstitutionalCourtException ∧
    s.section169SimilarStatusCourtAssignmentException ∧
    s.section169OtherMattersNotAssignedToAnotherCourt ∧
    s.section169DivisionsDeterminedByAct ∧
    s.section169ActProvidesForEstablishmentOfDivisionsAndSeats ∧
    s.section169ActProvidesForJurisdictionAssignmentToDivisionOrSeat ∧
    s.section169EachDivisionHasJudgePresident ∧
    s.section169DivisionMayHaveDeputyJudgesPresident ∧
    s.section169OtherJudgesNumbersDeterminedByNationalLegislation ∧
    s.section175ActingDeputyChiefJusticeOrConstitutionalCourtJudgeForVacancyOrAbsence ∧
    s.section175AppointmentOnJusticeMinisterRecommendationAndChiefJusticeConcurrence ∧
    s.section175ActingDeputyChiefJusticeChosenFromSection1744ConstitutionalCourtJudges ∧
    s.section175OtherActingJudgesAppointedAfterConsultingSeniorJudge := h

/-- Seventeenth Amendment baseline mapping. The legacy amendment
anchor is section178_one_k_allows_each_officeholder_to_designate_alternate;
the current primary model strengthens it with the Division-specific trigger
and exclusive principal/alternate representation for each office. -/
theorem seventeenth_amendment_section178_division_membership_baseline
    (j : JudicialServiceCommissionComposition) (h : j.valid)
    (hDivisionMatter : j.divisionMatterUnderConsideration) :
    (j.judgePresidentParticipatesWhenRelevant ∨
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.judgePresidentAlternateParticipatesWhenRelevant →
      j.judgePresidentAlternateDesignatedByJudgePresident) ∧
    ¬ (j.judgePresidentParticipatesWhenRelevant ∧
      j.judgePresidentAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierParticipatesWhenRelevant ∨
      j.provincialPremierAlternateParticipatesWhenRelevant) ∧
    (j.provincialPremierAlternateParticipatesWhenRelevant →
      j.provincialPremierAlternateDesignatedByPremier) ∧
    ¬ (j.provincialPremierParticipatesWhenRelevant ∧
      j.provincialPremierAlternateParticipatesWhenRelevant) :=
  section178_one_k_requires_each_division_officeholder_or_validly_designated_alternate
    j h hDivisionMatter

end SouthAfricaConstitution.Judiciary
