import Lean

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

/-- Ontology: `ZA-CONST:Institution`. -/\ninductive Court where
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

/-- Ontology: `ZA-CONST:Institution`. Section 167: the Constitutional Court has eleven judges and a minimum
hearing panel of eight. -/
structure ConstitutionalCourtComposition where
  chiefJusticeCount : Nat
  deputyChiefJusticeCount : Nat
  otherJudgesCount : Nat
  judgesHearingMatter : Nat
  atLeastFourWereJudgesAtAppointment : Prop

def ConstitutionalCourtComposition.valid
    (c : ConstitutionalCourtComposition) : Prop :=
  c.chiefJusticeCount = 1 ∧ c.deputyChiefJusticeCount = 1 ∧
  c.otherJudgesCount = 9 ∧
  c.judgesHearingMatter ≥ 8 ∧
  c.judgesHearingMatter ≤
    c.chiefJusticeCount + c.deputyChiefJusticeCount + c.otherJudgesCount ∧
  c.atLeastFourWereJudgesAtAppointment

/-- Ontology: `ZA-CONST:Competence` and `ZA-CONST:Power`. The Constitutional Court is the highest court; it decides constitutional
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

/-- Section 167(4)–(7): exclusive Constitutional Court jurisdiction,
finality, direct access and the breadth of a constitutional matter. -/
structure ConstitutionalCourtExclusiveJurisdiction where
  decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes : Prop
  decidesBillsOnlyUnderSections79Or121 : Prop
  decidesApplicationsUnderSections80Or122 : Prop
  decidesConstitutionalAmendmentValidity : Prop
  decidesParliamentOrPresidentConstitutionalFailure : Prop
  certifiesProvincialConstitutionsUnderSection144 : Prop
  finalDecisionOnActsAndPresidentialConduct : Prop
  directAccessOrAppealInInterestsOfJustice : Prop
  leaveGrantedForDirectAccessOrAppeal : Prop
  constitutionalMatterInvolvesInterpretationProtectionOrEnforcement : Prop

def ConstitutionalCourtExclusiveJurisdiction.valid
    (j : ConstitutionalCourtExclusiveJurisdiction) : Prop :=
  j.decidesNationalOrProvincialOrganStatusPowersOrFunctionsDisputes ∧
  j.decidesBillsOnlyUnderSections79Or121 ∧
  j.decidesApplicationsUnderSections80Or122 ∧
  j.decidesConstitutionalAmendmentValidity ∧
  j.decidesParliamentOrPresidentConstitutionalFailure ∧
  j.certifiesProvincialConstitutionsUnderSection144 ∧
  j.finalDecisionOnActsAndPresidentialConduct ∧
  (j.directAccessOrAppealInInterestsOfJustice →
    j.leaveGrantedForDirectAccessOrAppeal) ∧
  j.constitutionalMatterInvolvesInterpretationProtectionOrEnforcement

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

/-- Section 168(1)–(2): the SCA's leadership and bench size are determined
by statute. -/
structure SupremeCourtOfAppealComposition where
  presidentAndDeputyPresidentAppointed : Prop
  numberOfAppealJudgesDeterminedByNationalAct : Prop
  numberOfJudgesForEachMatterDeterminedByNationalAct : Prop

def SupremeCourtOfAppealComposition.valid
    (c : SupremeCourtOfAppealComposition) : Prop :=
  c.presidentAndDeputyPresidentAppointed ∧
  c.numberOfAppealJudgesDeterminedByNationalAct ∧
  c.numberOfJudgesForEachMatterDeterminedByNationalAct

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
  jurisdictionAssignedToDivisionOrSeatByAct : Prop
  eachDivisionHasJudgePresident : Prop
  mayHaveOneOrMoreDeputyJudgesPresident : Prop
  numberOfOtherJudgesDeterminedByNationalLaw : Prop

def HighCourtDivisionStructure.valid
    (h : HighCourtDivisionStructure) : Prop :=
  h.divisionsDeterminedByNationalAct ∧ h.eachDivisionHasOneOrMoreSeats ∧
  h.jurisdictionAssignedToDivisionOrSeatByAct ∧
  h.eachDivisionHasJudgePresident ∧
  h.numberOfOtherJudgesDeterminedByNationalLaw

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
  declarationSuspended : Prop
  suspensionPeriodDays : Nat
  suspensionConditionsSpecified : Prop

def ConstitutionalMatterRemedy.compliant
    (r : ConstitutionalMatterRemedy) : Prop :=
  (r.lawOrConductInconsistentWithConstitution →
    r.declaredInvalidToExtentOfInconsistency) ∧
  (r.retrospectiveEffectLimited → r.justAndEquitableOrderMade) ∧
  (r.declarationSuspended →
    r.justAndEquitableOrderMade ∧ r.suspensionPeriodDays > 0 ∧
    r.suspensionConditionsSpecified)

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
  directorsAppropriatelyQualified : Prop
  directorsResponsibleForSpecificJurisdictionsSubjectToSubsection5 : Prop
  mayInstituteCriminalProceedingsForState : Prop
  incidentalFunctionsNecessaryToProceedings : Prop
  actsWithoutFearFavourOrPrejudice : Prop
  justiceMinisterHasFinalResponsibility : Prop

def NationalProsecutingAuthority.compliant
    (p : NationalProsecutingAuthority) : Prop :=
  p.singleNationalAuthority ∧ p.establishedByNationalLegislation ∧
  p.nationalDirectorHeadsAuthority ∧ p.nationalDirectorAppointedByPresident ∧
  p.directorsAndProsecutorsProvidedByAct ∧
  p.directorsAppropriatelyQualified ∧
  p.directorsResponsibleForSpecificJurisdictionsSubjectToSubsection5 ∧
  p.mayInstituteCriminalProceedingsForState ∧
  p.incidentalFunctionsNecessaryToProceedings ∧
  p.actsWithoutFearFavourOrPrejudice ∧ p.justiceMinisterHasFinalResponsibility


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

/-- Section 172(2): lower superior courts may grant temporary relief or
adjourn while Constitutional Court confirmation is pending; national law
must provide the referral route. -/
structure ConstitutionalInvalidityReferral where
  orderByHighCourtOrSupremeCourtOfAppealOrSimilarStatus : Prop
  orderOfConstitutionalInvalidity : Prop
  temporaryInterdictOrReliefGranted : Prop
  proceedingsAdjournedPendingConfirmation : Prop
  nationalLawProvidesReferralToConstitutionalCourt : Prop
  sufficientInterestedPersonOrOrganAppliesDirectly : Prop
  directApplicationSeeksConfirmationOrVariation : Prop

def ConstitutionalInvalidityReferral.valid
    (r : ConstitutionalInvalidityReferral) : Prop :=
  (r.orderByHighCourtOrSupremeCourtOfAppealOrSimilarStatus ∧
    r.orderOfConstitutionalInvalidity →
    r.nationalLawProvidesReferralToConstitutionalCourt) ∧
  (r.temporaryInterdictOrReliefGranted →
    r.orderOfConstitutionalInvalidity) ∧
  (r.proceedingsAdjournedPendingConfirmation →
    r.orderOfConstitutionalInvalidity) ∧
  (r.sufficientInterestedPersonOrOrganAppliesDirectly →
    r.directApplicationSeeksConfirmationOrVariation)

/-- Section 173: the Constitutional Court, SCA and High Court retain
inherent process-regulation and common-law development powers, guided by
the interests of justice. -/
structure InherentJudicialPower where
  courtIsConstitutionalCourtSCAOrHighCourt : Prop
  protectsAndRegulatesOwnProcess : Prop
  developsCommonLaw : Prop
  takesInterestsOfJusticeIntoAccount : Prop

def InherentJudicialPower.valid (p : InherentJudicialPower) : Prop :=
  p.courtIsConstitutionalCourtSCAOrHighCourt ∧
  p.protectsAndRegulatesOwnProcess ∧ p.developsCommonLaw ∧
  p.takesInterestsOfJusticeIntoAccount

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
  JSCPreparesListWithThreeMoreNamesThanVacancies : Prop
  anyNomineeUnacceptableAndAppointmentRemains : Prop
  presidentGivesReasonsForUnacceptableNominees : Prop
  JSCProvidesSupplementaryNominees : Prop
  remainingAppointmentsFromSupplementedList : Prop
  appointmentOnJSCAdvice : Prop
  otherOfficerAppointmentGovernedByNationalAct : Prop
  officerDecisionsWithoutFavourOrPrejudice : Prop
  oathTakenUnderSchedule2BeforeFunctions : Prop

def DetailedJudicialAppointment.valid
    (a : DetailedJudicialAppointment) : Prop :=
  a.appropriatelyQualifiedAndFitAndProper ∧
  (a.route = .otherConstitutionalCourtJudge →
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
      a.JSCPreparesListWithThreeMoreNamesThanVacancies ∧
      (a.anyNomineeUnacceptableAndAppointmentRemains →
        a.presidentGivesReasonsForUnacceptableNominees) ∧
      a.JSCProvidesSupplementaryNominees ∧
      a.remainingAppointmentsFromSupplementedList) ∧
  (a.route = .judgeOfAnotherCourt →
    a.presidentAppoints ∧ a.appointmentOnJSCAdvice) ∧
  (a.route = .otherJudicialOfficer →
    a.otherOfficerAppointmentGovernedByNationalAct ∧
      a.officerDecisionsWithoutFavourOrPrejudice) ∧
  a.oathTakenUnderSchedule2BeforeFunctions

/-- Section 175: acting Constitutional Court appointments and acting
appointments to other courts have distinct recommendation/consultation
routes and eligibility limits. -/
structure ActingJudicialAppointment where
  appointmentToActingDeputyChiefJusticeOrConstitutionalCourt : Prop
  presidentAppointsActingJudicialOfficer : Prop
  vacancyOrAbsenceInOffice : Prop
  recommendedByJusticeCabinetMember : Prop
  chiefJusticeConcurs : Prop
  actingDeputyChiefJusticeChosenFromSection174_4Judges : Prop
  appointmentToOtherCourt : Prop
  appointedByJusticeCabinetMember : Prop
  seniorJudgeConsulted : Prop

def ActingJudicialAppointment.valid
    (a : ActingJudicialAppointment) : Prop :=
  (a.appointmentToActingDeputyChiefJusticeOrConstitutionalCourt →
    a.presidentAppointsActingJudicialOfficer ∧
    a.vacancyOrAbsenceInOffice ∧
    a.recommendedByJusticeCabinetMember ∧ a.chiefJusticeConcurs) ∧
  (a.actingDeputyChiefJusticeChosenFromSection174_4Judges →
    a.appointmentToActingDeputyChiefJusticeOrConstitutionalCourt) ∧
  (a.appointmentToOtherCourt →
    a.appointedByJusticeCabinetMember ∧ a.seniorJudgeConsulted)

/-- Section 176: other judges remain in office until statutory discharge
from active service; judicial remuneration is constitutionally protected. -/
structure JudicialTenureAndRemuneration where
  constitutionalCourtYearsInOffice : Nat
  constitutionalCourtAgeAtEnd : Nat
  constitutionalCourtTermNonRenewable : Prop
  termExtendedByAct : Prop
  otherJudgeDischargedUnderNationalAct : Prop
  judicialSalariesAllowancesBenefitsNotReduced : Prop

def JudicialTenureAndRemuneration.valid
    (t : JudicialTenureAndRemuneration) : Prop :=
  ((t.constitutionalCourtYearsInOffice ≤ 12 ∧
    t.constitutionalCourtAgeAtEnd ≤ 70) ∨ t.termExtendedByAct) ∧
  t.constitutionalCourtTermNonRenewable ∧
  t.otherJudgeDischargedUnderNationalAct ∧
  t.judicialSalariesAllowancesBenefitsNotReduced

/-- Section 177: removal requires both a JSC finding on a specified ground
and a two-thirds National Assembly resolution; suspension is separate. -/
structure JudicialRemoval where
  JSCFindsIncapacityGrossIncompetenceOrGrossMisconduct : Prop
  nationalAssemblyVotesForRemoval : Nat
  totalNationalAssemblyMembers : Nat
  removalResolutionAdopted : Prop
  presidentRemovesJudge : Prop
  JSCProcedurePending : Prop
  JSCAdvisesSuspension : Prop
  presidentSuspendsJudge : Prop

def JudicialRemoval.valid (r : JudicialRemoval) : Prop :=
  (r.removalResolutionAdopted →
    r.JSCFindsIncapacityGrossIncompetenceOrGrossMisconduct ∧
    r.nationalAssemblyVotesForRemoval * 3 ≥
      r.totalNationalAssemblyMembers * 2 ∧
    r.presidentRemovesJudge) ∧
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
  divisionJudgePresidentAndProvincialPremierWhenRelevant : Prop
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
  j.divisionJudgePresidentAndProvincialPremierWhenRelevant ∧
  j.commissionDecisionsSupportedByMajority ∧
  j.nonAppointmentBusinessExcludesAssemblyAndNCOPDesignees ∧
  j.commissionHasConstitutionalAndStatutoryPowers ∧
  j.mayAdviseNationalGovernmentOnJudiciaryAndJustice

/-- Section 178(7): deputies act as automatic alternates for the
Chief Justice and the President of the Supreme Court of Appeal when either
is temporarily unable to serve on the Commission. -/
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

/-- The original-member categories for which section 178(8) permits an
alternate designation. The President is the appointing authority for
presidentially appointed members; the other categories follow their
constitutionally specified designating/nominating authority. -/
inductive JudicialServiceCommissionAlternateCategory where
  | judgePresidentDesignee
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

/-- Section 178(5)–(8): professional nominations, membership tenure,
optional alternate appointments and Commission advisory work. -/
structure JudicialServiceCommissionAdditionalRules where
  advocateNominees : Nat
  advocateVacancies : Nat
  attorneyNominees : Nat
  attorneyVacancies : Nat
  presidentAppointsAllWhenNomineesEqualVacancies : Prop
  consultsProfessionWhenNomineesExceedVacancies : Prop
  appointmentsRepresentProfessionAsWhole : Prop
  NCOPMembersServeUntilJointReplacementOrVacancy : Prop
  otherMembersServeUntilReplacedByDesignatingAuthority : Prop
  deputyAlternates : JudicialServiceCommissionDeputyAlternates
  optionalAlternateAppointments : List JudicialServiceCommissionAlternateAppointment

def JudicialServiceCommissionAdditionalRules.valid
    (j : JudicialServiceCommissionAdditionalRules) : Prop :=
  (j.advocateNominees = j.advocateVacancies →
    j.presidentAppointsAllWhenNomineesEqualVacancies) ∧
  (j.advocateNominees > j.advocateVacancies →
    j.consultsProfessionWhenNomineesExceedVacancies ∧
    j.appointmentsRepresentProfessionAsWhole) ∧
  (j.attorneyNominees = j.attorneyVacancies →
    j.presidentAppointsAllWhenNomineesEqualVacancies) ∧
  (j.attorneyNominees > j.attorneyVacancies →
    j.consultsProfessionWhenNomineesExceedVacancies ∧
    j.appointmentsRepresentProfessionAsWhole) ∧
  j.NCOPMembersServeUntilJointReplacementOrVacancy ∧
  j.otherMembersServeUntilReplacedByDesignatingAuthority ∧
  j.deputyAlternates.compliant ∧
  ∀ alternate, alternate ∈ j.optionalAlternateAppointments →
    alternate.permitted

/-- Section 179(5): the National Director's intervention and review powers
are discretionary, while prosecution-policy and directive duties are
mandatory; review requires consultation and representations. -/
structure NationalDirectorProsecutionPowers where
  policyDeterminedWithJusticeMinisterConcurrence : Prop
  directorsConsultedOnPolicy : Prop
  policyDirectivesIssued : Prop
  policyObservedInProsecutionProcess : Prop
  mayInterveneWhenDirectivesNotCompliedWith : Prop
  directivesNotCompliedWith : Prop
  intervenesInProsecutionProcess : Prop
  mayReviewDecisionAfterConsultationAndRepresentations : Prop
  relevantDirectorConsultedForReview : Prop
  accusedAndComplainantAndRelevantPartiesMayMakeRepresentations : Prop
  representationsTakenWithinSpecifiedPeriod : Prop

def NationalDirectorProsecutionPowers.valid
    (p : NationalDirectorProsecutionPowers) : Prop :=
  p.policyDeterminedWithJusticeMinisterConcurrence ∧
  p.directorsConsultedOnPolicy ∧ p.policyDirectivesIssued ∧
  p.policyObservedInProsecutionProcess ∧
  (p.intervenesInProsecutionProcess →
    p.mayInterveneWhenDirectivesNotCompliedWith ∧
    p.directivesNotCompliedWith) ∧
  (p.mayReviewDecisionAfterConsultationAndRepresentations →
    p.relevantDirectorConsultedForReview ∧
    p.accusedAndComplainantAndRelevantPartiesMayMakeRepresentations ∧
    p.representationsTakenWithinSpecifiedPeriod)

/-- Section 180: national legislation may address judicial training,
complaints and participation of non-judicial persons in decisions. -/
structure OtherAdministrationOfJusticeMatters where
  mayProvideForJudicialTraining : Prop
  mayProvideForJudicialComplaintsProcedures : Prop
  mayProvideForNonJudicialParticipationInCourtDecisions : Prop

end SouthAfricaConstitution.Judiciary
