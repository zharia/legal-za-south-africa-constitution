import Lean
import SouthAfricaConstitution.Schedules

/-!
# Chapter 5: The President and National Executive

This module formalises the principal presidential, Cabinet, accountability,
delegation and national-intervention rules in sections 83–102. It keeps
constitutional thresholds and temporal conditions explicit.
-/

namespace SouthAfricaConstitution.Executive

open SouthAfricaConstitution.Schedules

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Actor` and `ZA-CONST:Duty`. Section 83: constitutional office and core obligations of the President. -/
structure PresidentialOffice where
  headOfState : Prop
  headOfNationalExecutive : Prop
  upholdsDefendsAndRespectsConstitution : Prop
  promotesNationalUnityAndRepublic : Prop

def PresidentialOffice.compliant (p : PresidentialOffice) : Prop :=
  p.headOfState ∧ p.headOfNationalExecutive ∧
  p.upholdsDefendsAndRespectsConstitution ∧ p.promotesNationalUnityAndRepublic

/-- Section 84(2): the eleven enumerated presidential responsibility classes.
This list is not the full Section 84(1) power universe; that broader,
source-backed scope is modelled separately by Section84GeneralPower. -/
inductive PresidentialFunction where
  | assentAndSignBills
  | referBillBackToAssembly
  | referBillToConstitutionalCourt
  | summonHouseOrParliamentForSpecialBusiness
  | makeConstitutionalOrStatutoryAppointmentsOutsideExecutiveHeadRole
  | appointCommissionsOfInquiry
  | callReferendumUnderAct
  | receiveAndRecogniseForeignRepresentatives
  | appointDiplomaticAndConsularRepresentatives
  | pardonOrReprieveAndRemitPenalties
  | conferHonours
  deriving DecidableEq, Repr

def section84EnumeratedFunctions : List PresidentialFunction :=
  [ .assentAndSignBills, .referBillBackToAssembly,
    .referBillToConstitutionalCourt,
    .summonHouseOrParliamentForSpecialBusiness,
    .makeConstitutionalOrStatutoryAppointmentsOutsideExecutiveHeadRole,
    .appointCommissionsOfInquiry, .callReferendumUnderAct,
    .receiveAndRecogniseForeignRepresentatives,
    .appointDiplomaticAndConsularRepresentatives,
    .pardonOrReprieveAndRemitPenalties, .conferHonours ]

theorem section84_has_eleven_enumerated_function_classes :
    section84EnumeratedFunctions.length = 11 := by rfl

/-- The finite enumeration is duplicate-free and covers every one of the
eleven constitutional responsibility classes exactly once. -/
theorem section84_enumerated_functions_are_nodup :
    section84EnumeratedFunctions.Nodup := by
  decide

theorem section84_every_function_is_enumerated
    (f : PresidentialFunction) :
    f ∈ section84EnumeratedFunctions := by
  cases f <;> simp [section84EnumeratedFunctions]

/-- One of the eleven Section 84(2) listed responsibility classes and its
specific source and conditional requirements. This is not the complete
Section 84(1) universe of presidential powers. -/
structure PresidentialPowers where
  powersEntrustedByConstitutionOrLegislation : Prop
  function : PresidentialFunction
  statutoryReferendumAuthorisedByAct : Prop
  appointmentIsOutsideHeadOfNationalExecutiveRole : Prop

def PresidentialPowers.valid (p : PresidentialPowers) : Prop :=
  p.powersEntrustedByConstitutionOrLegislation ∧
  (match p.function with
   | .callReferendumUnderAct => p.statutoryReferendumAuthorisedByAct
   | .makeConstitutionalOrStatutoryAppointmentsOutsideExecutiveHeadRole =>
       p.appointmentIsOutsideHeadOfNationalExecutiveRole
   | _ => True)


/-- The broader Section 84(1) power universe. A power is available
either because it is expressly entrusted by the Constitution or legislation,
or as an auxiliary power reasonably necessary to fulfil a function assigned
by the Constitution or legislation. This is the narrow Chonco [2009] ZACC 25
rule (paras 29, 31–33). The two presidential-capacity assessments remain
separate; none means unassessed, not false. An absent enumerated responsibility
means the power is not one of subsection (2)'s eleven classes. -/
structure Section84GeneralPower where
  powersEntrustedByConstitutionOrLegislation : Prop
  functionAssignedByConstitutionOrLegislation : Prop
  reasonablyNecessaryForAssignedFunction : Option Bool
  necessaryForHeadOfStateFunctions : Option Bool
  necessaryForHeadOfNationalExecutiveFunctions : Option Bool
  enumeratedResponsibility : Option PresidentialFunction

def Section84GeneralPower.valid (p : Section84GeneralPower) : Prop :=
  p.powersEntrustedByConstitutionOrLegislation ∨
    (p.functionAssignedByConstitutionOrLegislation ∧
      p.reasonablyNecessaryForAssignedFunction = some true)

/-- Project a subsection (2) responsibility into the broader subsection (1)
power universe. The listed responsibility is assigned, but no separate
necessity assessment is inferred from its enumeration. -/
def PresidentialPowers.asSection84GeneralPower (p : PresidentialPowers) :
    Section84GeneralPower where
  powersEntrustedByConstitutionOrLegislation :=
    p.powersEntrustedByConstitutionOrLegislation
  functionAssignedByConstitutionOrLegislation := True
  reasonablyNecessaryForAssignedFunction := none
  necessaryForHeadOfStateFunctions := none
  necessaryForHeadOfNationalExecutiveFunctions := none
  enumeratedResponsibility := some p.function

inductive ExecutiveFunction where
  | implementNationalLegislation
  | developAndImplementNationalPolicy
  | coordinateDepartmentsAndAdministrations
  | prepareAndInitiateLegislation
  | otherConstitutionalOrStatutoryExecutiveFunction
  deriving DecidableEq, Repr

def section85ExecutiveFunctions : List ExecutiveFunction :=
  [ .implementNationalLegislation, .developAndImplementNationalPolicy
  , .coordinateDepartmentsAndAdministrations, .prepareAndInitiateLegislation
  , .otherConstitutionalOrStatutoryExecutiveFunction ]

/-- The five executive-function classes form an exhaustive,
duplicate-free enumeration. -/
theorem section85_executive_functions_are_nodup :
    section85ExecutiveFunctions.Nodup := by
  decide

theorem section85_every_executive_function_is_enumerated
    (f : ExecutiveFunction) :
    f ∈ section85ExecutiveFunctions := by
  cases f <;> simp [section85ExecutiveFunctions]

/-- A positive witness schema for every enumerated presidential function.
The constitutional/legislative source is explicit; the two special
conditions are supplied without being imposed on unrelated functions. -/
def section84_valid_power_witness
    (f : PresidentialFunction) : PresidentialPowers where
  powersEntrustedByConstitutionOrLegislation := True
  function := f
  statutoryReferendumAuthorisedByAct := True
  appointmentIsOutsideHeadOfNationalExecutiveRole := True

theorem section84_every_enumerated_function_has_valid_witness
    (f : PresidentialFunction) :
    (section84_valid_power_witness f).valid := by
  cases f <;> simp [PresidentialPowers.valid,
    section84_valid_power_witness]

/-- Countermodel: an enumerated function without a constitutional or
legislative source is not a valid exercise of presidential power. -/
def section84_function_without_source_countermodel :
    PresidentialPowers where
  powersEntrustedByConstitutionOrLegislation := False
  function := .assentAndSignBills
  statutoryReferendumAuthorisedByAct := True
  appointmentIsOutsideHeadOfNationalExecutiveRole := True

theorem section84_every_power_requires_constitutional_or_legislative_source :
    ¬ section84_function_without_source_countermodel.valid := by
  simp [PresidentialPowers.valid,
    section84_function_without_source_countermodel]

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Power` and `ZA-CONST:Competence`. Section 85(1)–(2): executive authority is vested in the President and
exercised together with Cabinet through the enumerated functions. -/
structure NationalExecutiveAuthority where
  authorityVestedInPresident : Prop
  exercisedWithOtherCabinetMembers : Prop
  constitutionProvidesOtherwiseForLegislationImplementation : Prop
  actProvidesOtherwiseForLegislationImplementation : Prop
  nationalLegislationImplementation : Prop
  policyDevelopmentAndImplementation : Prop
  departmentalCoordination : Prop
  preparationAndInitiationOfLegislation : Prop
  otherConstitutionalOrStatutoryExecutiveFunction : Prop
  otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation : Prop

def NationalExecutiveAuthority.valid
    (a : NationalExecutiveAuthority) : Prop :=
  a.authorityVestedInPresident ∧ a.exercisedWithOtherCabinetMembers ∧
  (¬ (a.constitutionProvidesOtherwiseForLegislationImplementation ∨
      a.actProvidesOtherwiseForLegislationImplementation) →
    a.nationalLegislationImplementation) ∧
  a.policyDevelopmentAndImplementation ∧ a.departmentalCoordination ∧
  a.preparationAndInitiationOfLegislation ∧
  (a.otherConstitutionalOrStatutoryExecutiveFunction →
    a.otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation)


/-- Each constructor in the exhaustive Section 85 function enumeration
is connected to its corresponding normative requirement. The national
legislation function alone carries the express constitutional/Act exception;
the residual function carries its own source condition. -/
def NationalExecutiveAuthority.satisfiesFunction
    (a : NationalExecutiveAuthority) : ExecutiveFunction → Prop
  | .implementNationalLegislation =>
      ¬ (a.constitutionProvidesOtherwiseForLegislationImplementation ∨
         a.actProvidesOtherwiseForLegislationImplementation) →
        a.nationalLegislationImplementation
  | .developAndImplementNationalPolicy =>
      a.policyDevelopmentAndImplementation
  | .coordinateDepartmentsAndAdministrations =>
      a.departmentalCoordination
  | .prepareAndInitiateLegislation =>
      a.preparationAndInitiationOfLegislation
  | .otherConstitutionalOrStatutoryExecutiveFunction =>
      a.otherConstitutionalOrStatutoryExecutiveFunction →
        a.otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation

/-- The Section 85 validity predicate is exactly the conjunction of
presidential vesting, Cabinet exercise, and satisfaction of every
enumerated executive-function class. -/
theorem section85_validity_iff_all_enumerated_functions_satisfied
    (a : NationalExecutiveAuthority) :
    a.valid ↔
      a.authorityVestedInPresident ∧
      a.exercisedWithOtherCabinetMembers ∧
      ∀ f ∈ section85ExecutiveFunctions, a.satisfiesFunction f := by
  constructor
  · intro h
    refine ⟨h.1, h.2.1, ?_⟩
    intro f hf
    cases f with
    | implementNationalLegislation => exact h.2.2.1
    | developAndImplementNationalPolicy => exact h.2.2.2.1
    | coordinateDepartmentsAndAdministrations => exact h.2.2.2.2.1
    | prepareAndInitiateLegislation => exact h.2.2.2.2.2.1
    | otherConstitutionalOrStatutoryExecutiveFunction =>
        exact h.2.2.2.2.2.2
  · rintro ⟨hVested, hTogether, hFunctions⟩
    refine ⟨hVested, hTogether, ?_, ?_, ?_, ?_, ?_⟩
    · exact hFunctions .implementNationalLegislation
        (by simp [section85ExecutiveFunctions])
    · exact hFunctions .developAndImplementNationalPolicy
        (by simp [section85ExecutiveFunctions])
    · exact hFunctions .coordinateDepartmentsAndAdministrations
        (by simp [section85ExecutiveFunctions])
    · exact hFunctions .prepareAndInitiateLegislation
        (by simp [section85ExecutiveFunctions])
    · exact hFunctions .otherConstitutionalOrStatutoryExecutiveFunction
        (by simp [section85ExecutiveFunctions])


/-- Positive witness: the President holds executive authority, exercises
it with Cabinet, and the default implementation duty and all four other
listed function classes are present. -/
def section85_complete_authority_witness : NationalExecutiveAuthority where
  authorityVestedInPresident := True
  exercisedWithOtherCabinetMembers := True
  constitutionProvidesOtherwiseForLegislationImplementation := False
  actProvidesOtherwiseForLegislationImplementation := False
  nationalLegislationImplementation := True
  policyDevelopmentAndImplementation := True
  departmentalCoordination := True
  preparationAndInitiationOfLegislation := True
  otherConstitutionalOrStatutoryExecutiveFunction := True
  otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation := True

theorem section85_complete_authority_witness_is_valid :
    section85_complete_authority_witness.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_complete_authority_witness]

/-- Countermodel: the executive authority is not vested in the President. -/
def section85_authority_without_presidential_vesting :
    NationalExecutiveAuthority :=
  { section85_complete_authority_witness with
    authorityVestedInPresident := False }

theorem section85_presidential_vesting_is_required :
    ¬ section85_authority_without_presidential_vesting.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_authority_without_presidential_vesting,
    section85_complete_authority_witness]

/-- Countermodel: executive authority is not exercised together with
the other members of Cabinet. -/
def section85_authority_without_cabinet_exercise :
    NationalExecutiveAuthority :=
  { section85_complete_authority_witness with
    exercisedWithOtherCabinetMembers := False }

theorem section85_cabinet_exercise_is_required :
    ¬ section85_authority_without_cabinet_exercise.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_authority_without_cabinet_exercise,
    section85_complete_authority_witness]

/-- Countermodel: an asserted additional executive function has no
constitutional or national-legislation source. -/
def section85_other_function_without_source :
    NationalExecutiveAuthority :=
  { section85_complete_authority_witness with
    otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation := False }

theorem section85_other_function_requires_constitutional_or_national_source :
    ¬ section85_other_function_without_source.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_other_function_without_source,
    section85_complete_authority_witness]


/-- Countermodel: the President omits the national-policy
development and implementation function. -/
def section85_authority_without_policy_function :
    NationalExecutiveAuthority :=
  { section85_complete_authority_witness with
    policyDevelopmentAndImplementation := False }

theorem section85_policy_function_is_required :
    ¬ section85_authority_without_policy_function.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_authority_without_policy_function,
    section85_complete_authority_witness]

/-- Countermodel: the President omits coordination of State departments
and administrations. -/
def section85_authority_without_coordination_function :
    NationalExecutiveAuthority :=
  { section85_complete_authority_witness with
    departmentalCoordination := False }

theorem section85_coordination_function_is_required :
    ¬ section85_authority_without_coordination_function.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_authority_without_coordination_function,
    section85_complete_authority_witness]

/-- Countermodel: the President omits preparation and initiation of
legislation. -/
def section85_authority_without_legislative_function :
    NationalExecutiveAuthority :=
  { section85_complete_authority_witness with
    preparationAndInitiationOfLegislation := False }

theorem section85_legislative_function_is_required :
    ¬ section85_authority_without_legislative_function.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_authority_without_legislative_function,
    section85_complete_authority_witness]

/-- Positive boundary witness: the optional residual function may be
absent. Its source condition is conditional and does not become a sixth
mandatory executive duty. -/
def section85_authority_without_residual_function :
    NationalExecutiveAuthority :=
  { section85_complete_authority_witness with
    otherConstitutionalOrStatutoryExecutiveFunction := False
    otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation := False }

theorem section85_residual_function_is_not_compulsory :
    section85_authority_without_residual_function.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_authority_without_residual_function,
    section85_complete_authority_witness]


/-- A concrete valid Schedule 3 Part A process for a presidential
single-candidate election. The reusable process supplies the detailed
Schedule 3 nomination and single-candidate branch; section 86 separately
supplies the constitutional candidate, occasion, presiding and timing rules. -/
def section86_schedule3_presidential_single_candidate_process :
    Schedule3ElectionProcess where
  coveredElection := .nationalAssemblyPresident
  meetingConstitutedUnderApplicableConstitutionalAndHouseRules := True
  presidingPersonAuthorisedForForum := True
  allNominatedCandidatesMeetApplicableConstitutionalEligibility := True
  nominationFormalities := {
    forum := .nationalAssembly
    nominationFormPrescribedByChiefJusticeRules := True
    signedByTwoNationalAssemblyMembers := True
    nationalAssemblySignatoriesAreMembers := True
    signedOnBehalfOfTwoProvincialDelegations := False
    ncopSignatoriesAuthorisedByProvincialDelegations := False
    signedByTwoRelevantProvincialLegislatureMembers := False
    provincialLegislatureSignatoriesAreMembers := False
    candidateAcceptsInWriting := True
  }
  nomination := {
    nominationsCalledAtMeeting := True
    requiredTwoMemberOrDelegationNominations := True
    candidateAcceptsNominationInWriting := True
    candidateNamesAnnouncedWithoutDebate := True
  }
  candidateCount := 1
  singleCandidateElection := some {
    candidateCount := 1
    presidingPersonDeclaresCandidateElected := True
  }
  contestedElection := none

@[simp] theorem section86_schedule3_presidential_process_is_for_president :
    section86_schedule3_presidential_single_candidate_process.coveredElection =
      .nationalAssemblyPresident := rfl

@[simp] theorem section86_schedule3_presidential_process_is_valid :
    section86_schedule3_presidential_single_candidate_process.valid := by
  simp [Schedule3ElectionProcess.valid,
    Schedule3NominationFormalities.valid,
    Schedule3NominationFormalities.signatureRouteValid,
    Schedule3CoveredElection.forum,
    ElectionNomination.valid,
    Schedule3SingleCandidateElection.valid,
    section86_schedule3_presidential_single_candidate_process]

/-- A concrete contested presidential election exercises Schedule 3 Part A's
secret-ballot, one-vote, majority-declaration branch. The single-candidate
and contested branches remain mutually exclusive. -/
def section86_schedule3_presidential_contested_process :
    Schedule3ElectionProcess :=
  { section86_schedule3_presidential_single_candidate_process with
    candidateCount := 2
    singleCandidateElection := none
    contestedElection := some {
      candidateCount := 2
      secretBallotWhenMultipleCandidates := True
      oneVotePerMemberOrRepresentedProvince := True
      votesForWinner := 2
      votesCast := 3
      winnerReceivesMajority := True
      presidingPersonDeclaresMajorityWinnerElected := True
      lowestCandidateHasFewestVotes := False
      lowestCandidateEliminatedIfNoMajority := False
      candidateCountAfterElimination := 0
      tieForLowestExists := False
      tieForLowestResolvedBySeparateVote := False
      separateVoteRepeatedUntilEliminationDetermined := False
      finalTieBetweenTwoCandidates := False
      furtherMeetingHeld := False
      finalTieFurtherMeetingWithinDays := 0
      furtherMeetingTimeDeterminedByPresidingOfficer := False
      furtherMeetingUsesProcedureAsFirstMeeting := False
    } }

@[simp] theorem section86_schedule3_presidential_contested_process_is_for_president :
    section86_schedule3_presidential_contested_process.coveredElection =
      .nationalAssemblyPresident := by
  rfl

theorem section86_schedule3_presidential_contested_process_is_valid :
    section86_schedule3_presidential_contested_process.valid := by
  simp [Schedule3ElectionProcess.valid,
    Schedule3NominationFormalities.valid,
    Schedule3NominationFormalities.signatureRouteValid,
    Schedule3CoveredElection.forum,
    ElectionNomination.valid,
    ConstitutionalOfficeElection.valid,
    section86_schedule3_presidential_contested_process,
    section86_schedule3_presidential_single_candidate_process]

/-- Schedule 3 Part A item 9: the Chief Justice's rules cover meeting
procedure, presiding/assistance duties, nomination forms and voting, and
must be made known as the Chief Justice determines. -/
def section86_schedule3_presidential_rules : Schedule3Rulemaking where
  chiefJusticePrescribesMeetingProcedure := True
  chiefJusticePrescribesPresidingAndAssistanceDuties := True
  chiefJusticePrescribesNominationForm := True
  chiefJusticePrescribesVotingMethod := True
  rulesMadeKnownAsChiefJusticeDetermines := True

theorem section86_schedule3_presidential_rules_are_valid :
    section86_schedule3_presidential_rules.valid := by
  simp [Schedule3Rulemaking.valid,
    section86_schedule3_presidential_rules]

/-- A malformed Schedule 3 process with no call for nominations
fails Part A item 2 and cannot satisfy section 86's incorporated procedure. -/
def section86_schedule3_missing_nomination_call_process :
    Schedule3ElectionProcess :=
  { section86_schedule3_presidential_single_candidate_process with
    nomination :=
      { section86_schedule3_presidential_single_candidate_process.nomination with
        nominationsCalledAtMeeting := False } }

theorem section86_schedule3_missing_nomination_call_process_is_invalid :
    ¬ section86_schedule3_missing_nomination_call_process.valid := by
  simp [Schedule3ElectionProcess.valid, ElectionNomination.valid,
    section86_schedule3_missing_nomination_call_process,
    section86_schedule3_presidential_single_candidate_process,
    Schedule3NominationFormalities.valid,
    Schedule3NominationFormalities.signatureRouteValid,
    Schedule3SingleCandidateElection.valid]

/-- Section 86: the National Assembly elects the President from among its
members; a vacancy election is held within 30 days. -/
structure PresidentialElection where
  electedByNationalAssembly : Prop
  electedFromAmongAssemblyMembers : Prop
  electionAtFirstSittingAfterAssemblyElection : Prop
  fillsPresidentialVacancy : Prop
  vacancyElectionWithinDays : Nat
  chiefJusticePresides : Prop
  anotherJudgePresides : Prop
  anotherJudgeDesignatedByChiefJustice : Prop
  schedule3Process : Schedule3ElectionProcess
  schedule3Rules : Schedule3Rulemaking
  candidateIsWomanOrMan : Prop
  vacancyElectionTimeAndDateDeterminedByChiefJustice : Prop

def PresidentialElection.valid (e : PresidentialElection) : Prop :=
  e.electedByNationalAssembly ∧ e.electedFromAmongAssemblyMembers ∧
  (e.electionAtFirstSittingAfterAssemblyElection ∨ e.fillsPresidentialVacancy) ∧
  (e.fillsPresidentialVacancy → e.vacancyElectionWithinDays ≤ 30) ∧
  (e.chiefJusticePresides ∨
    (e.anotherJudgePresides ∧ e.anotherJudgeDesignatedByChiefJustice)) ∧
  e.schedule3Process.coveredElection = .nationalAssemblyPresident ∧
  e.schedule3Process.valid ∧ e.schedule3Rules.valid ∧
  e.candidateIsWomanOrMan ∧
  (e.fillsPresidentialVacancy →
    e.vacancyElectionTimeAndDateDeterminedByChiefJustice)

/-- The First Amendment's Schedule 2 item 1 wording expressly covers both
the President and Acting President. -/
inductive PresidentOrActingPresident where
  | president
  | actingPresident
  deriving DecidableEq, Repr

inductive PresidentialOathMode where
  | oath
  | solemnAffirmation
  deriving DecidableEq, Repr

/-- Schedule 2 item 1: the oath/affirmation is administered before the Chief
Justice or a judge designated by the Chief Justice and carries the specified
constitutional and public-duty commitments. -/
structure Schedule2PresidentOath where
  officeholder : PresidentOrActingPresident
  mode : PresidentialOathMode
  takenBeforeAssumption : Prop
  administeredByChiefJusticeOrDesignatedJudge : Prop
  faithfulToRepublic : Prop
  obeyObserveUpholdMaintainConstitutionAndOtherLaw : Prop
  promoteAllThatAdvancesRepublicAndOpposeHarm : Prop
  beTrueAndFaithfulCounsellor : Prop
  dischargeDutiesWithStrengthTalentKnowledgeAbilityAndConscience : Prop
  doJusticeToAll : Prop
  devoteToWellbeingOfRepublicAndAllItsPeople : Prop
  soHelpMeGodWhenOath : Prop

/-- The substantive Schedule 2 commitments, separated from the
timing condition so a previously sworn or affirmed Acting President can rely on the
same-period non-repetition rule without pretending to take a new oath. -/
def Schedule2PresidentOath.commitmentsValid
    (o : Schedule2PresidentOath) : Prop :=
  o.administeredByChiefJusticeOrDesignatedJudge ∧
  o.faithfulToRepublic ∧
  o.obeyObserveUpholdMaintainConstitutionAndOtherLaw ∧
  o.promoteAllThatAdvancesRepublicAndOpposeHarm ∧
  o.beTrueAndFaithfulCounsellor ∧
  o.dischargeDutiesWithStrengthTalentKnowledgeAbilityAndConscience ∧
  o.doJusticeToAll ∧
  o.devoteToWellbeingOfRepublicAndAllItsPeople ∧
  (o.mode = .oath → o.soHelpMeGodWhenOath)

def Schedule2PresidentOath.valid (o : Schedule2PresidentOath) : Prop :=
  o.takenBeforeAssumption ∧ o.commitmentsValid

theorem first_amendment_schedule2_item1_covers_acting_president
    (o : Schedule2PresidentOath)
    (h : o.valid)
    (hActingPresident : o.officeholder = .actingPresident) :
    o.officeholder = .actingPresident ∧
      o.administeredByChiefJusticeOrDesignatedJudge :=
  ⟨hActingPresident, h.2.1⟩

/-- Historical administrator alternatives enacted by the First Amendment
for Schedule 2 item 1, before the Sixth Amendment replaced the whole Schedule.
This type deliberately preserves the original constitutional office title. -/
inductive FirstAmendmentSchedule2Administrator where
  | presidentOfConstitutionalCourt
  | judgeDesignatedByPresidentOfConstitutionalCourt
  deriving DecidableEq, Repr

/-- First Amendment Schedule 2 item 1: both the President and Acting President
are covered, with the original Constitutional Court President designation
route. The oath commitments remain those stated in the constitutional text. -/
structure FirstAmendmentSchedule2Item1 where
  officeholder : PresidentOrActingPresident
  administrator : FirstAmendmentSchedule2Administrator
  oathCommitmentsValid : Prop

def FirstAmendmentSchedule2Item1.valid
    (o : FirstAmendmentSchedule2Item1) : Prop :=
  o.oathCommitmentsValid

def first_amendment_schedule2_acting_president_witness :
    FirstAmendmentSchedule2Item1 where
  officeholder := .actingPresident
  administrator := .presidentOfConstitutionalCourt
  oathCommitmentsValid := True

theorem first_amendment_schedule2_historical_item1_covers_acting_president :
    first_amendment_schedule2_acting_president_witness.valid ∧
      first_amendment_schedule2_acting_president_witness.officeholder =
        .actingPresident ∧
      first_amendment_schedule2_acting_president_witness.administrator =
        .presidentOfConstitutionalCourt := by
  simp [FirstAmendmentSchedule2Item1.valid,
    first_amendment_schedule2_acting_president_witness]


/-- Section 87: the President assumes office within five days and takes the
Schedule 2 President oath/affirmation. -/
structure PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember : Prop
  daysAfterElection : Nat
  schedule2Oath : Schedule2PresidentOath

def PresidentialAssumptionOfOffice.valid
    (a : PresidentialAssumptionOfOffice) : Prop :=
  a.ceasesToBeAssemblyMember ∧ a.daysAfterElection ≤ 5 ∧
  a.schedule2Oath.officeholder = .president ∧ a.schedule2Oath.valid

/-- Section 88(1): the President's term begins on assumption of office
and ends when a vacancy occurs or the next elected President assumes office. -/
structure PresidentialTermLifecycle where
  termBeginsOnAssumptionOfOffice : Prop
  vacancyOccurs : Prop
  nextElectedPresidentAssumesOffice : Prop
  termEndsOnSpecifiedEvent : Prop

def PresidentialTermLifecycle.valid
    (t : PresidentialTermLifecycle) : Prop :=
  t.termBeginsOnAssumptionOfOffice ∧
  (t.termEndsOnSpecifiedEvent ↔
    (t.vacancyOccurs ∨ t.nextElectedPresidentAssumesOffice))

/-- Section 88(2): no person may hold office for more than two counted
terms. The partial period after election to fill a vacancy is not a term. -/
structure PresidentialTermLimit where
  fullTermsHeld : Nat
  totalCountedTerms : Nat
  electedToFillVacancy : Prop
  partialVacancyPeriodCountsAsTerm : Bool

/-- The counted-term total is reconciled to completed full terms plus the
partial vacancy-filling period only if that period is (impermissibly)
treated as a term. The constitutional rule excludes that partial period. -/
def PresidentialTermLimit.valid (t : PresidentialTermLimit) : Prop :=
  t.totalCountedTerms =
    t.fullTermsHeld + (if t.partialVacancyPeriodCountsAsTerm then 1 else 0) ∧
  t.totalCountedTerms ≤ 2 ∧
  (t.electedToFillVacancy → t.partialVacancyPeriodCountsAsTerm = false) ∧
  (t.partialVacancyPeriodCountsAsTerm = true → t.electedToFillVacancy)

/-- Section 89: removal requires a two-thirds supporting vote and one of
three exhaustive constitutional grounds. -/
inductive PresidentialRemovalGround where
  | seriousViolationOfConstitutionOrLaw
  | seriousMisconduct
  | inabilityToPerformFunctions
  deriving DecidableEq, Repr

/-- Section 89(2): a President removed for a serious constitutional/legal
violation or serious misconduct loses the benefits of that office and is
disqualified from serving in any public office. Removal for inability alone
does not trigger these additional consequences. -/
structure PresidentialRemovalConsequences where
  ground : PresidentialRemovalGround
  removedFromOffice : Prop
  receivesBenefitsOfOffice : Prop
  servesInPublicOffice : Prop

def PresidentialRemovalConsequences.valid
    (c : PresidentialRemovalConsequences) : Prop :=
  c.removedFromOffice →
    (match c.ground with
    | .seriousViolationOfConstitutionOrLaw | .seriousMisconduct =>
        ¬ c.receivesBenefitsOfOffice ∧ ¬ c.servesInPublicOffice
    | .inabilityToPerformFunctions => True)

structure PresidentialRemoval where
  resolutionAdopted : Prop
  votesFor : Nat
  totalAssemblyMembers : Nat
  ground : PresidentialRemovalGround
  groundEstablished : Prop
  removalOccurs : Prop
  consequences : PresidentialRemovalConsequences

/-- Section 89(1) permits removal only where a National Assembly resolution
is adopted with at least two thirds of all Assembly members supporting it
and one of the three enumerated grounds is established. The word “may” is
preserved: satisfaction of the conditions does not compel removal. Section
89(2) consequences are linked to the same removal event and ground. -/
def PresidentialRemoval.valid (r : PresidentialRemoval) : Prop :=
  (r.removalOccurs →
    r.resolutionAdopted ∧ r.groundEstablished ∧
      r.votesFor * 3 ≥ r.totalAssemblyMembers * 2 ∧
      r.votesFor ≤ r.totalAssemblyMembers) ∧
  r.consequences.valid ∧
  r.consequences.removedFromOffice = r.removalOccurs ∧
  r.consequences.ground = r.ground

/-- Section 90: acting presidential succession order. -/
inductive ActingPresidentSource where
  | deputyPresident
  | ministerDesignatedByPresident
  | ministerDesignatedByCabinet
  | speakerPendingAssemblyDesignation
  deriving DecidableEq, Repr

def actingPresidentOrder : List ActingPresidentSource :=
  [ .deputyPresident, .ministerDesignatedByPresident
  , .ministerDesignatedByCabinet, .speakerPendingAssemblyDesignation ]

/-- Section 90(1): the succession sequence is activated by presidential
absence, inability or vacancy. The Speaker's authority is provisional and
ends when the Assembly designates one of its other members. -/
structure ActingPresidentSuccession where
  presidentAbsentFromRepublic : Prop
  presidentOtherwiseUnable : Prop
  presidentialOfficeVacant : Prop
  source : ActingPresidentSource
  deputyPresidentUnavailable : Prop
  presidentDesignatedMinisterUnavailable : Prop
  cabinetDesignatedMinisterUnavailable : Prop
  sourceIsDulyDesignated : Prop
  speakerActsPendingAssemblyDesignation : Prop
  assemblyHasDesignatedAnotherMember : Prop
  speakerContinuesActing : Prop

def ActingPresidentSuccession.triggered
    (s : ActingPresidentSuccession) : Prop :=
  s.presidentAbsentFromRepublic ∨ s.presidentOtherwiseUnable ∨
  s.presidentialOfficeVacant

def ActingPresidentSuccession.valid
    (s : ActingPresidentSuccession) : Prop :=
  s.triggered ∧ s.sourceIsDulyDesignated ∧
  (s.source = .deputyPresident → ¬ s.deputyPresidentUnavailable) ∧
  (s.source = .ministerDesignatedByPresident →
    s.deputyPresidentUnavailable ∧
    ¬ s.presidentDesignatedMinisterUnavailable) ∧
  (s.source = .ministerDesignatedByCabinet →
    s.deputyPresidentUnavailable ∧
    s.presidentDesignatedMinisterUnavailable ∧
    ¬ s.cabinetDesignatedMinisterUnavailable) ∧
  (s.source = .speakerPendingAssemblyDesignation →
    s.deputyPresidentUnavailable ∧
    s.presidentDesignatedMinisterUnavailable ∧
    s.cabinetDesignatedMinisterUnavailable ∧
    s.speakerActsPendingAssemblyDesignation ∧
    (s.assemblyHasDesignatedAnotherMember → ¬ s.speakerContinuesActing) ∧
    (¬ s.assemblyHasDesignatedAnotherMember → s.speakerContinuesActing))

theorem section90_deputy_president_has_first_priority
    (s : ActingPresidentSuccession) (h : s.valid)
    (hDeputySource : s.source = .deputyPresident) :
    ¬ s.deputyPresidentUnavailable := by
  rcases h with ⟨_, _, hDeputy, _, _, _⟩
  exact hDeputy hDeputySource

theorem section90_presidentially_designated_minister_requires_deputy_unavailable
    (s : ActingPresidentSuccession) (h : s.valid)
    (hMinisterSource : s.source = .ministerDesignatedByPresident) :
    s.deputyPresidentUnavailable ∧
      ¬ s.presidentDesignatedMinisterUnavailable := by
  rcases h with ⟨_, _, _, hPresidentMinister, _, _⟩
  exact hPresidentMinister hMinisterSource

theorem section90_cabinet_designated_minister_requires_higher_sources_unavailable
    (s : ActingPresidentSuccession) (h : s.valid)
    (hMinisterSource : s.source = .ministerDesignatedByCabinet) :
    s.deputyPresidentUnavailable ∧
      s.presidentDesignatedMinisterUnavailable ∧
      ¬ s.cabinetDesignatedMinisterUnavailable := by
  rcases h with ⟨_, _, _, _, hCabinetMinister, _⟩
  exact hCabinetMinister hMinisterSource

theorem section90_speaker_authority_ends_on_assembly_designation
    (s : ActingPresidentSuccession) (h : s.valid)
    (hSpeakerSource : s.source = .speakerPendingAssemblyDesignation)
    (hDesignated : s.assemblyHasDesignatedAnotherMember) :
    ¬ s.speakerContinuesActing := by
  rcases h with ⟨_, _, _, _, _, hSpeaker⟩
  rcases hSpeaker hSpeakerSource with
    ⟨_, _, _, _, hMustStop, _⟩
  exact hMustStop hDesignated

theorem section90_speaker_continues_until_assembly_designation
    (s : ActingPresidentSuccession) (h : s.valid)
    (hSpeakerSource : s.source = .speakerPendingAssemblyDesignation)
    (hNotDesignated : ¬ s.assemblyHasDesignatedAnotherMember) :
    s.speakerContinuesActing := by
  rcases h with ⟨_, _, _, _, _, hSpeaker⟩
  rcases hSpeaker hSpeakerSource with
    ⟨_, _, _, _, _, hMustContinue⟩
  exact hMustContinue hNotDesignated

/-- Sections 90(2)–(4): an Acting President exercises presidential powers,
takes the Schedule 2 oath before acting, and need not repeat it during the
same inter-election period after already swearing or affirming. -/
structure ActingPresidentAuthority where
  hasPresidentialResponsibilitiesPowersAndFunctions : Prop
  assumesFunctions : Prop
  schedule2Oath : Schedule2PresidentOath
  previouslySwornOrAffirmedInSameInterElectionPeriod : Prop
  nextElectedPresidentHasAssumedOffice : Prop
  repeatsOath : Prop

def ActingPresidentAuthority.valid
    (a : ActingPresidentAuthority) : Prop :=
  a.hasPresidentialResponsibilitiesPowersAndFunctions ∧
  a.schedule2Oath.officeholder = .actingPresident ∧
  a.schedule2Oath.commitmentsValid ∧
  (a.assumesFunctions →
    (a.schedule2Oath.takenBeforeAssumption ∨
      (a.previouslySwornOrAffirmedInSameInterElectionPeriod ∧
        ¬ a.nextElectedPresidentHasAssumedOffice))) ∧
  (a.previouslySwornOrAffirmedInSameInterElectionPeriod ∧
      ¬ a.nextElectedPresidentHasAssumedOffice →
    ¬ a.repeatsOath)

theorem section90_four_previously_sworn_acting_president_does_not_repeat_oath
    (a : ActingPresidentAuthority)
    (h : a.valid)
    (hPreviouslySworn : a.previouslySwornOrAffirmedInSameInterElectionPeriod)
    (hBeforeNextPresident : ¬ a.nextElectedPresidentHasAssumedOffice) :
    ¬ a.repeatsOath :=
  h.2.2.2.2 ⟨hPreviouslySworn, hBeforeNextPresident⟩

theorem section90_prior_oath_waiver_expires_after_next_president_assumes
    (a : ActingPresidentAuthority) (h : a.valid)
    (hAssumes : a.assumesFunctions)
    (hNextPresident : a.nextElectedPresidentHasAssumedOffice) :
    a.schedule2Oath.takenBeforeAssumption := by
  rcases h.2.2.2.1 hAssumes with hNewOath | ⟨_hPriorOath, hNotNext⟩
  · exact hNewOath
  · exact False.elim (hNotNext hNextPresident)

/-- A previously sworn or affirmed Acting President may rely on the same-period
non-repetition rule before the next elected President assumes office. -/
def section90_prior_acting_president_oath : Schedule2PresidentOath where
  officeholder := .actingPresident
  mode := .oath
  takenBeforeAssumption := False
  administeredByChiefJusticeOrDesignatedJudge := True
  faithfulToRepublic := True
  obeyObserveUpholdMaintainConstitutionAndOtherLaw := True
  promoteAllThatAdvancesRepublicAndOpposeHarm := True
  beTrueAndFaithfulCounsellor := True
  dischargeDutiesWithStrengthTalentKnowledgeAbilityAndConscience := True
  doJusticeToAll := True
  devoteToWellbeingOfRepublicAndAllItsPeople := True
  soHelpMeGodWhenOath := True

def section90_prior_oath_same_inter_election_period : ActingPresidentAuthority where
  hasPresidentialResponsibilitiesPowersAndFunctions := True
  assumesFunctions := True
  schedule2Oath := section90_prior_acting_president_oath
  previouslySwornOrAffirmedInSameInterElectionPeriod := True
  nextElectedPresidentHasAssumedOffice := False
  repeatsOath := False

theorem section90_prior_oath_same_inter_election_period_is_valid :
    section90_prior_oath_same_inter_election_period.valid := by
  simp [ActingPresidentAuthority.valid,
    Schedule2PresidentOath.commitmentsValid,
    section90_prior_oath_same_inter_election_period,
    section90_prior_acting_president_oath]

/-- The prior-oath waiver cannot be carried across the assumption of the
next elected President. -/
def section90_prior_oath_after_next_president : ActingPresidentAuthority where
  hasPresidentialResponsibilitiesPowersAndFunctions := True
  assumesFunctions := True
  schedule2Oath := section90_prior_acting_president_oath
  previouslySwornOrAffirmedInSameInterElectionPeriod := True
  nextElectedPresidentHasAssumedOffice := True
  repeatsOath := False

theorem section90_prior_oath_after_next_president_is_invalid :
    ¬ section90_prior_oath_after_next_president.valid := by
  simp [ActingPresidentAuthority.valid,
    Schedule2PresidentOath.commitmentsValid,
    section90_prior_oath_after_next_president,
    section90_prior_acting_president_oath]

/-- A new oath may be taken for an Acting President's term in the period
after the next elected President has assumed office. -/
def section90_new_oath_after_next_president : ActingPresidentAuthority where
  hasPresidentialResponsibilitiesPowersAndFunctions := True
  assumesFunctions := True
  schedule2Oath :=
    { section90_prior_acting_president_oath with takenBeforeAssumption := True }
  previouslySwornOrAffirmedInSameInterElectionPeriod := False
  nextElectedPresidentHasAssumedOffice := True
  repeatsOath := False

theorem section90_new_oath_after_next_president_is_valid :
    section90_new_oath_after_next_president.valid := by
  simp [ActingPresidentAuthority.valid,
    Schedule2PresidentOath.commitmentsValid,
    section90_new_oath_after_next_president,
    section90_prior_acting_president_oath]

/-- Repeating the oath during the same inter-election period is unnecessary
and contrary to section 90(4). -/
def section90_repeated_oath_inside_same_period : ActingPresidentAuthority where
  hasPresidentialResponsibilitiesPowersAndFunctions := True
  assumesFunctions := True
  schedule2Oath := section90_prior_acting_president_oath
  previouslySwornOrAffirmedInSameInterElectionPeriod := True
  nextElectedPresidentHasAssumedOffice := False
  repeatsOath := True

theorem section90_repeated_oath_inside_same_period_is_invalid :
    ¬ section90_repeated_oath_inside_same_period.valid := by
  simp [ActingPresidentAuthority.valid,
    Schedule2PresidentOath.commitmentsValid,
    section90_repeated_oath_inside_same_period,
    section90_prior_acting_president_oath]

/-- A Deputy President cannot be skipped while available. -/
def section90_skip_available_deputy_president : ActingPresidentSuccession where
  presidentAbsentFromRepublic := True
  presidentOtherwiseUnable := False
  presidentialOfficeVacant := False
  source := .ministerDesignatedByPresident
  deputyPresidentUnavailable := False
  presidentDesignatedMinisterUnavailable := False
  cabinetDesignatedMinisterUnavailable := False
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := False
  assemblyHasDesignatedAnotherMember := False
  speakerContinuesActing := False

theorem section90_skip_available_deputy_president_is_invalid :
    ¬ section90_skip_available_deputy_president.valid := by
  simp [ActingPresidentSuccession.valid,
    ActingPresidentSuccession.triggered,
    section90_skip_available_deputy_president]

/-- The Speaker cannot continue acting after the Assembly designates one of
its other members. -/
def section90_speaker_continues_after_assembly_designation :
    ActingPresidentSuccession where
  presidentAbsentFromRepublic := False
  presidentOtherwiseUnable := False
  presidentialOfficeVacant := True
  source := .speakerPendingAssemblyDesignation
  deputyPresidentUnavailable := True
  presidentDesignatedMinisterUnavailable := True
  cabinetDesignatedMinisterUnavailable := True
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := True
  assemblyHasDesignatedAnotherMember := True
  speakerContinuesActing := True

theorem section90_speaker_continues_after_assembly_designation_is_invalid :
    ¬ section90_speaker_continues_after_assembly_designation.valid := by
  simp [ActingPresidentSuccession.valid,
    ActingPresidentSuccession.triggered,
    section90_speaker_continues_after_assembly_designation]

/-- Before the Assembly makes its designation, the Speaker remains the
provisional Acting President. -/
def section90_speaker_stops_before_assembly_designation :
    ActingPresidentSuccession where
  presidentAbsentFromRepublic := False
  presidentOtherwiseUnable := False
  presidentialOfficeVacant := True
  source := .speakerPendingAssemblyDesignation
  deputyPresidentUnavailable := True
  presidentDesignatedMinisterUnavailable := True
  cabinetDesignatedMinisterUnavailable := True
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := True
  assemblyHasDesignatedAnotherMember := False
  speakerContinuesActing := False

theorem section90_speaker_stops_before_assembly_designation_is_invalid :
    ¬ section90_speaker_stops_before_assembly_designation.valid := by
  simp [ActingPresidentSuccession.valid,
    ActingPresidentSuccession.triggered,
    section90_speaker_stops_before_assembly_designation]

/-- Section 91: Cabinet membership and appointment constraints. -/
structure CabinetComposition where
  presidentHeadsCabinet : Prop
  deputyPresidentAppointed : Prop
  numberOfMinistersAppointed : Nat
  deputyPresidentSelectedFromAssembly : Prop
  ministersSelectedFromAssembly : Nat
  ministersFromOutsideAssembly : Nat
  leaderOfGovernmentBusinessAppointed : Prop
  presidentMayDismissDeputyPresidentOrMinister : Prop
  deputyPresidentAssistsPresidentInGovernmentFunctions : Prop

def CabinetComposition.valid (c : CabinetComposition) : Prop :=
  c.presidentHeadsCabinet ∧ c.deputyPresidentAppointed ∧
  c.numberOfMinistersAppointed =
    c.ministersSelectedFromAssembly + c.ministersFromOutsideAssembly ∧
  c.deputyPresidentSelectedFromAssembly ∧
  c.ministersFromOutsideAssembly ≤ 2 ∧
  c.leaderOfGovernmentBusinessAppointed ∧
  c.presidentMayDismissDeputyPresidentOrMinister ∧
  c.deputyPresidentAssistsPresidentInGovernmentFunctions

/--
Section 91's operative rules are kept separate from the legacy summary
predicate above. In particular, appointment, allocation of powers/functions,
and dismissal are distinct presidential acts; the Deputy President's Assembly
eligibility is not imposed on Ministers; and the outside-Assembly ceiling
applies only to Ministers selected from outside the Assembly.
-/
structure Section91Cabinet where
  presidentIsCabinetHead : Prop
  presidentIsCabinetMember : Prop
  deputyPresidentIsCabinetMember : Prop
  ministersAreCabinetMembers : Prop
  presidentAppointsDeputyPresident : Prop
  presidentAppointsMinisters : Prop
  presidentAssignsDeputyPresidentPowersAndFunctions : Prop
  presidentAssignsMinisterPowersAndFunctions : Prop
  presidentMayDismissDeputyPresident : Prop
  presidentMayDismissMinisters : Prop
  deputyPresidentSelectedFromAssembly : Prop
  presidentAppointsLeaderOfGovernmentBusiness : Prop
  leaderOfGovernmentBusinessIsCabinetMember : Prop
  deputyPresidentAssistsPresidentInGovernmentFunctions : Prop
  totalMinistersAppointed : Nat
  ministersSelectedFromAssembly : Nat
  ministersSelectedFromOutsideAssembly : Nat

def Section91Cabinet.valid (c : Section91Cabinet) : Prop :=
  c.presidentIsCabinetHead ∧
  c.presidentIsCabinetMember ∧
  c.deputyPresidentIsCabinetMember ∧
  c.ministersAreCabinetMembers ∧
  c.presidentAppointsDeputyPresident ∧
  c.presidentAppointsMinisters ∧
  c.presidentAssignsDeputyPresidentPowersAndFunctions ∧
  c.presidentAssignsMinisterPowersAndFunctions ∧
  c.presidentMayDismissDeputyPresident ∧
  c.presidentMayDismissMinisters ∧
  c.deputyPresidentSelectedFromAssembly ∧
  c.presidentAppointsLeaderOfGovernmentBusiness ∧
  c.leaderOfGovernmentBusinessIsCabinetMember ∧
  c.deputyPresidentAssistsPresidentInGovernmentFunctions ∧
  c.totalMinistersAppointed =
    c.ministersSelectedFromAssembly + c.ministersSelectedFromOutsideAssembly ∧
  c.ministersSelectedFromOutsideAssembly ≤ 2

/-- The Cabinet consists of the President, Deputy President and Ministers;
membership of each category is represented explicitly. -/
theorem section91_cabinet_membership_is_explicit
    (c : Section91Cabinet) (h : c.valid) :
    c.presidentIsCabinetHead ∧ c.presidentIsCabinetMember ∧
      c.deputyPresidentIsCabinetMember ∧ c.ministersAreCabinetMembers := by
  rcases h with ⟨hHead, hPresident, hDeputy, hMinisters, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hHead, hPresident, hDeputy, hMinisters⟩

theorem section91_ministers_are_cabinet_members
    (c : Section91Cabinet) (h : c.valid) :
    c.ministersAreCabinetMembers := by
  rcases h with ⟨_, _, _, hMinisters, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hMinisters

/-- Appointment and assignment of powers/functions are distinct
constitutional acts and are each represented explicitly. -/
theorem section91_presidential_appointment_and_assignment_are_distinct
    (c : Section91Cabinet) (h : c.valid) :
    c.presidentAppointsDeputyPresident ∧
      c.presidentAppointsMinisters ∧
      c.presidentAssignsDeputyPresidentPowersAndFunctions ∧
      c.presidentAssignsMinisterPowersAndFunctions := by
  rcases h with ⟨_, _, _, _, hDeputyAppointment, hMinisterAppointment,
    hDeputyAssignment, hMinisterAssignment, _, _, _, _, _, _, _, _⟩
  exact ⟨hDeputyAppointment, hMinisterAppointment,
    hDeputyAssignment, hMinisterAssignment⟩

/-- The Deputy President's Assembly-membership condition is a separate
predicate; no corresponding Assembly-membership condition is imposed on
Ministers selected from outside the Assembly. -/
theorem section91_deputy_president_eligibility_is_separate
    (c : Section91Cabinet) (h : c.valid) :
    c.deputyPresidentSelectedFromAssembly := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hEligible, _, _, _, _, _⟩
  exact hEligible

/-- The Constitution supplies no numerical ceiling for Ministers selected
from the Assembly: for every natural number n there is a valid model with
exactly n such Ministers and none selected from outside the Assembly. -/
def section91_unbounded_assembly_minister_witness
    (n : Nat) : Section91Cabinet where
  presidentIsCabinetHead := True
  presidentIsCabinetMember := True
  deputyPresidentIsCabinetMember := True
  ministersAreCabinetMembers := True
  presidentAppointsDeputyPresident := True
  presidentAppointsMinisters := True
  presidentAssignsDeputyPresidentPowersAndFunctions := True
  presidentAssignsMinisterPowersAndFunctions := True
  presidentMayDismissDeputyPresident := True
  presidentMayDismissMinisters := True
  deputyPresidentSelectedFromAssembly := True
  presidentAppointsLeaderOfGovernmentBusiness := True
  leaderOfGovernmentBusinessIsCabinetMember := True
  deputyPresidentAssistsPresidentInGovernmentFunctions := True
  totalMinistersAppointed := n
  ministersSelectedFromAssembly := n
  ministersSelectedFromOutsideAssembly := 0

theorem section91_any_assembly_minister_count_is_permitted
    (n : Nat) :
    (section91_unbounded_assembly_minister_witness n).valid := by
  simp [Section91Cabinet.valid,
    section91_unbounded_assembly_minister_witness]

/-- Boundary witness: exactly two outside-Assembly Ministers is permitted. -/
def section91_two_outside_ministers_witness : Section91Cabinet :=
  { section91_unbounded_assembly_minister_witness 0 with
    totalMinistersAppointed := 2
    ministersSelectedFromOutsideAssembly := 2 }

theorem section91_two_outside_ministers_is_valid :
    section91_two_outside_ministers_witness.valid := by
  simp [Section91Cabinet.valid,
    section91_two_outside_ministers_witness,
    section91_unbounded_assembly_minister_witness]

/-- Countermodel: three outside-Assembly Ministers exceed the
constitutional ceiling. -/
def section91_three_outside_ministers_countermodel : Section91Cabinet :=
  { section91_unbounded_assembly_minister_witness 0 with
    totalMinistersAppointed := 3
    ministersSelectedFromOutsideAssembly := 3 }

theorem section91_three_outside_ministers_is_invalid :
    ¬ section91_three_outside_ministers_countermodel.valid := by
  simp [Section91Cabinet.valid,
    section91_three_outside_ministers_countermodel,
    section91_unbounded_assembly_minister_witness]

/-- The recorded Minister total is exactly partitioned into the
Assembly-selected and outside-Assembly groups. -/
theorem section91_minister_count_is_partitioned
    (c : Section91Cabinet) (h : c.valid) :
    c.totalMinistersAppointed =
      c.ministersSelectedFromAssembly + c.ministersSelectedFromOutsideAssembly := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hCount, _⟩
  exact hCount

/-- Presidential authority to dismiss the Deputy President and Ministers
is represented independently from appointment and assignment. -/
theorem section91_presidential_dismissal_authority_is_explicit
    (c : Section91Cabinet) (h : c.valid) :
    c.presidentMayDismissDeputyPresident ∧ c.presidentMayDismissMinisters := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hDeputy, hMinisters, _, _, _, _, _, _⟩
  exact ⟨hDeputy, hMinisters⟩

/-- The President must appoint the leader of government business, and that
appointee must be a member of Cabinet. -/
theorem section91_leader_of_government_business_is_presidentially_appointed_cabinet_member
    (c : Section91Cabinet) (h : c.valid) :
    c.presidentAppointsLeaderOfGovernmentBusiness ∧
      c.leaderOfGovernmentBusinessIsCabinetMember := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hAppointment, hMember, _, _, _⟩
  exact ⟨hAppointment, hMember⟩

theorem section91_president_appoints_leader_of_government_business
    (c : Section91Cabinet) (h : c.valid) :
    c.presidentAppointsLeaderOfGovernmentBusiness := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hAppointment, _, _, _, _⟩
  exact hAppointment

/-- Appointment of the leader of government business is constrained to a
Cabinet member; it need not be a Minister rather than the Deputy President
or another Cabinet member. -/
theorem section91_leader_of_government_business_is_cabinet_member
    (c : Section91Cabinet) (h : c.valid) :
    c.leaderOfGovernmentBusinessIsCabinetMember := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hMember, _, _, _⟩
  exact hMember

/-- The Deputy President's assistance is a mandatory Cabinet duty. -/
theorem section91_deputy_president_must_assist
    (c : Section91Cabinet) (h : c.valid) :
    c.deputyPresidentAssistsPresidentInGovernmentFunctions := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hAssists, _, _⟩
  exact hAssists

/-- The two-Minister ceiling applies only to Ministers selected from outside
the Assembly, not to the Assembly-selected group. -/
theorem section91_outside_minister_ceiling
    (c : Section91Cabinet) (h : c.valid) :
    c.ministersSelectedFromOutsideAssembly ≤ 2 := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCeiling⟩
  exact hCeiling

def section91_ministers_not_in_cabinet_countermodel : Section91Cabinet :=
  { section91_unbounded_assembly_minister_witness 0 with
    ministersAreCabinetMembers := False }

theorem section91_ministers_must_be_cabinet_members :
    ¬ section91_ministers_not_in_cabinet_countermodel.valid := by
  simp [Section91Cabinet.valid,
    section91_ministers_not_in_cabinet_countermodel,
    section91_unbounded_assembly_minister_witness]

def section91_leader_not_presidentially_appointed_countermodel : Section91Cabinet :=
  { section91_unbounded_assembly_minister_witness 0 with
    presidentAppointsLeaderOfGovernmentBusiness := False }

theorem section91_leader_must_be_appointed_by_president :
    ¬ section91_leader_not_presidentially_appointed_countermodel.valid := by
  simp [Section91Cabinet.valid,
    section91_leader_not_presidentially_appointed_countermodel,
    section91_unbounded_assembly_minister_witness]

/-- Section 92: assignments, Cabinet accountability, constitutional
conduct and full/regular reporting are represented as distinct obligations. -/
structure CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident : Prop
  ministersAssignmentMadeByPresident : Prop
  deputyPresidentResponsibleForAssignedFunctions : Prop
  ministersResponsibleForAssignedFunctions : Prop
  collectivelyAccountableToParliament : Prop
  individuallyAccountableToParliament : Prop
  actsInAccordanceWithConstitution : Prop
  reportsToParliament : Prop
  reportsAreFull : Prop
  reportsAreRegular : Prop
  reportsConcernMattersUnderControl : Prop

def CabinetAccountability.compliant (a : CabinetAccountability) : Prop :=
  (a.deputyPresidentAssignmentMadeByPresident →
    a.deputyPresidentResponsibleForAssignedFunctions) ∧
  (a.ministersAssignmentMadeByPresident →
    a.ministersResponsibleForAssignedFunctions) ∧
  a.collectivelyAccountableToParliament ∧
  a.individuallyAccountableToParliament ∧
  a.actsInAccordanceWithConstitution ∧
  a.reportsToParliament ∧ a.reportsAreFull ∧
  a.reportsAreRegular ∧ a.reportsConcernMattersUnderControl

theorem section92_deputy_president_responsible_for_presidential_assignments
    (a : CabinetAccountability) (h : a.compliant)
    (hAssigned : a.deputyPresidentAssignmentMadeByPresident) :
    a.deputyPresidentResponsibleForAssignedFunctions :=
  h.1 hAssigned

theorem section92_ministers_responsible_for_presidential_assignments
    (a : CabinetAccountability) (h : a.compliant)
    (hAssigned : a.ministersAssignmentMadeByPresident) :
    a.ministersResponsibleForAssignedFunctions :=
  h.2.1 hAssigned

theorem section92_cabinet_collectively_accountable_to_parliament
    (a : CabinetAccountability) (h : a.compliant) :
    a.collectivelyAccountableToParliament := h.2.2.1

theorem section92_cabinet_individually_accountable_to_parliament
    (a : CabinetAccountability) (h : a.compliant) :
    a.individuallyAccountableToParliament := h.2.2.2.1

theorem section92_cabinet_must_act_in_accordance_with_constitution
    (a : CabinetAccountability) (h : a.compliant) :
    a.actsInAccordanceWithConstitution := h.2.2.2.2.1

theorem section92_cabinet_must_report_to_parliament
    (a : CabinetAccountability) (h : a.compliant) :
    a.reportsToParliament := h.2.2.2.2.2.1

theorem section92_cabinet_reports_must_be_full
    (a : CabinetAccountability) (h : a.compliant) :
    a.reportsAreFull := h.2.2.2.2.2.2.1

theorem section92_cabinet_reports_must_be_regular
    (a : CabinetAccountability) (h : a.compliant) :
    a.reportsAreRegular := h.2.2.2.2.2.2.2.1

theorem section92_cabinet_reports_must_cover_matters_under_control
    (a : CabinetAccountability) (h : a.compliant) :
    a.reportsConcernMattersUnderControl := h.2.2.2.2.2.2.2.2

/-- A Cabinet member's individual accountability does not entail the
Cabinet's separate collective accountability. -/
def section92_individual_without_collective_accountability : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := False
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_individual_without_collective_accountability_is_invalid :
    ¬ section92_individual_without_collective_accountability.compliant := by
  simp [CabinetAccountability.compliant,
    section92_individual_without_collective_accountability]

/-- Collective accountability does not substitute for individual
accountability of Cabinet members. -/
def section92_collective_without_individual_accountability : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := False
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_collective_without_individual_accountability_is_invalid :
    ¬ section92_collective_without_individual_accountability.compliant := by
  simp [CabinetAccountability.compliant,
    section92_collective_without_individual_accountability]

/-- A valid record with distinct assignments, both forms of accountability,
constitutional conduct and full, regular reports. -/
def section92_fully_compliant_cabinet : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := True
  ministersAssignmentMadeByPresident := True
  deputyPresidentResponsibleForAssignedFunctions := True
  ministersResponsibleForAssignedFunctions := True
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_fully_compliant_cabinet_is_compliant :
    section92_fully_compliant_cabinet.compliant := by
  simp [CabinetAccountability.compliant,
    section92_fully_compliant_cabinet]

/-- Section 92(1) does not itself require the President to assign
functions; responsibility for the relevant functions attaches when they
are assigned. -/
def section92_no_assignments_no_assignment_responsibility_duty :
    CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_no_assignments_no_assignment_responsibility_duty_is_compliant :
    section92_no_assignments_no_assignment_responsibility_duty.compliant := by
  simp [CabinetAccountability.compliant,
    section92_no_assignments_no_assignment_responsibility_duty]

/-- An assigned Minister's failure to take responsibility violates
subsection (1), even if the other accountability duties are met. -/
def section92_ministers_ignore_assigned_functions : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := True
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_ministers_ignore_assigned_functions_is_invalid :
    ¬ section92_ministers_ignore_assigned_functions.compliant := by
  simp [CabinetAccountability.compliant,
    section92_ministers_ignore_assigned_functions]

/-- Reporting that is not full does not satisfy subsection (3)(b). -/
def section92_incomplete_reports : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := False
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_incomplete_reports_is_invalid :
    ¬ section92_incomplete_reports.compliant := by
  simp [CabinetAccountability.compliant, section92_incomplete_reports]

/-- Reporting that is not regular does not satisfy subsection (3)(b). -/
def section92_irregular_reports : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := False
  reportsConcernMattersUnderControl := True

theorem section92_irregular_reports_is_invalid :
    ¬ section92_irregular_reports.compliant := by
  simp [CabinetAccountability.compliant, section92_irregular_reports]

/-- Cabinet reporting must be to Parliament and concern matters under the
reporting member's control. -/
def section92_reports_outside_parliamentary_control : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := False
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := False

theorem section92_reports_outside_parliamentary_control_is_invalid :
    ¬ section92_reports_outside_parliamentary_control.compliant := by
  simp [CabinetAccountability.compliant,
    section92_reports_outside_parliamentary_control]

/-- The Deputy President, like Ministers, must be responsible for
executive functions assigned by the President. -/
def section92_deputy_president_ignores_assigned_functions : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := True
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := True
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_deputy_president_ignores_assigned_functions_is_invalid :
    ¬ section92_deputy_president_ignores_assigned_functions.compliant := by
  simp [CabinetAccountability.compliant,
    section92_deputy_president_ignores_assigned_functions]

/-- Cabinet members must act in accordance with the Constitution,
independently of their accountability and reporting duties. -/
def section92_unconstitutional_cabinet_conduct : CabinetAccountability where
  deputyPresidentAssignmentMadeByPresident := False
  ministersAssignmentMadeByPresident := False
  deputyPresidentResponsibleForAssignedFunctions := False
  ministersResponsibleForAssignedFunctions := False
  collectivelyAccountableToParliament := True
  individuallyAccountableToParliament := True
  actsInAccordanceWithConstitution := False
  reportsToParliament := True
  reportsAreFull := True
  reportsAreRegular := True
  reportsConcernMattersUnderControl := True

theorem section92_unconstitutional_cabinet_conduct_is_invalid :
    ¬ section92_unconstitutional_cabinet_conduct.compliant := by
  simp [CabinetAccountability.compliant,
    section92_unconstitutional_cabinet_conduct]

/-- Section 93: no more than two Deputy Ministers may be appointed from
outside the National Assembly. -/
structure DeputyMinisterAppointments where
  presidentHasPowerToAppoint : Prop
  totalDeputyMinistersAppointed : Nat
  appointedFromAssembly : Nat
  appointedFromOutsideAssembly : Nat
  appointmentsAreForAssistingCabinetMembers : Prop
  mayBeDismissedByPresident : Prop
  accountableToParliamentWhenAppointedFromOutside : Prop

def DeputyMinisterAppointments.valid (d : DeputyMinisterAppointments) : Prop :=
  d.presidentHasPowerToAppoint ∧
  d.totalDeputyMinistersAppointed =
    d.appointedFromAssembly + d.appointedFromOutsideAssembly ∧
  d.appointedFromOutsideAssembly ≤ 2 ∧
  d.mayBeDismissedByPresident ∧
  (0 < d.totalDeputyMinistersAppointed →
    d.appointmentsAreForAssistingCabinetMembers) ∧
  (0 < d.appointedFromOutsideAssembly →
    d.accountableToParliamentWhenAppointedFromOutside)

/-- Parent-level projection: validity preserves the presidential
appointment/dismissal powers, exact count partition, outside-Assembly ceiling,
and the conditional assistance and accountability duties. -/
theorem section93_all_constraints_follow_from_validity
    (d : DeputyMinisterAppointments) (h : d.valid) :
    d.presidentHasPowerToAppoint ∧
    d.totalDeputyMinistersAppointed =
      d.appointedFromAssembly + d.appointedFromOutsideAssembly ∧
    d.appointedFromOutsideAssembly ≤ 2 ∧
    d.mayBeDismissedByPresident ∧
    (0 < d.totalDeputyMinistersAppointed →
      d.appointmentsAreForAssistingCabinetMembers) ∧
    (0 < d.appointedFromOutsideAssembly →
      d.accountableToParliamentWhenAppointedFromOutside) := h

/-- Section 96: Cabinet members and Deputy Ministers are subject to the
statutory ethics code and the express conflict/enrichment prohibitions. -/
structure ExecutiveEthics where
  ethicsCodePrescribedByNationalLegislation : Prop
  compliesWithNationalEthicsCode : Prop
  undertakesNoOtherPaidWork : Prop
  doesNotActInconsistentlyWithOffice : Prop
  doesNotExposeToConflictRisk : Prop
  doesNotUsePositionToEnrichSelf : Prop
  doesNotUseEntrustedInformationToEnrichSelf : Prop
  doesNotUsePositionToImproperlyBenefitAnotherPerson : Prop
  doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson : Prop

/-- Section 96(1)–(2): ethics-code compliance, the prohibition on other
paid work, inconsistent conduct and conflict risk, and the four distinct
position/information × self-enrichment/third-party-benefit prohibitions. -/
def ExecutiveEthics.compliant (e : ExecutiveEthics) : Prop :=
  e.ethicsCodePrescribedByNationalLegislation ∧
  e.compliesWithNationalEthicsCode ∧
  e.undertakesNoOtherPaidWork ∧
  e.doesNotActInconsistentlyWithOffice ∧
  e.doesNotExposeToConflictRisk ∧
  e.doesNotUsePositionToEnrichSelf ∧
  e.doesNotUseEntrustedInformationToEnrichSelf ∧
  e.doesNotUsePositionToImproperlyBenefitAnotherPerson ∧
  e.doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson

/-- Sections 97–99 distinguish transfer, temporary assignment and
inter-sphere assignment of executive functions. -/
inductive PresidentialFunctionTransferKind where
  | administrationOfLegislation
  | statutoryPowerOrFunction
  deriving DecidableEq, Repr

structure InterMemberFunctionTransfer where
  transferByPresidentialProclamation : Prop
  kind : PresidentialFunctionTransferKind
  administrationOfLegislationEntrustedToAnotherMember : Prop
  administrationTransferredToCabinetMember : Prop
  statutoryPowerOrFunctionEntrustedByLegislationToAnotherMember : Prop
  statutoryPowerOrFunctionTransferredToCabinetMember : Prop

/-- Section 97 has two distinct transfer routes. The proclamation must
transfer either administration of legislation entrusted to another
Cabinet member, or a power/function entrusted by legislation to another
Cabinet member; the route-specific source and transfer are paired. -/
def InterMemberFunctionTransfer.valid
    (t : InterMemberFunctionTransfer) : Prop :=
  t.transferByPresidentialProclamation ∧
  (match t.kind with
   | .administrationOfLegislation =>
      t.administrationOfLegislationEntrustedToAnotherMember ∧
      t.administrationTransferredToCabinetMember
   | .statutoryPowerOrFunction =>
      t.statutoryPowerOrFunctionEntrustedByLegislationToAnotherMember ∧
      t.statutoryPowerOrFunctionTransferredToCabinetMember)

/-- Valid section 97(a) transfer of administration of legislation. -/
def section97_valid_administration_transfer : InterMemberFunctionTransfer where
  transferByPresidentialProclamation := True
  kind := .administrationOfLegislation
  administrationOfLegislationEntrustedToAnotherMember := True
  administrationTransferredToCabinetMember := True
  statutoryPowerOrFunctionEntrustedByLegislationToAnotherMember := False
  statutoryPowerOrFunctionTransferredToCabinetMember := False

theorem section97_valid_administration_transfer_is_valid :
    section97_valid_administration_transfer.valid := by
  simp [InterMemberFunctionTransfer.valid,
    section97_valid_administration_transfer]

/-- Valid section 97(b) transfer of a statutory power or function. -/
def section97_valid_statutory_power_transfer : InterMemberFunctionTransfer where
  transferByPresidentialProclamation := True
  kind := .statutoryPowerOrFunction
  administrationOfLegislationEntrustedToAnotherMember := False
  administrationTransferredToCabinetMember := False
  statutoryPowerOrFunctionEntrustedByLegislationToAnotherMember := True
  statutoryPowerOrFunctionTransferredToCabinetMember := True

theorem section97_valid_statutory_power_transfer_is_valid :
    section97_valid_statutory_power_transfer.valid := by
  simp [InterMemberFunctionTransfer.valid,
    section97_valid_statutory_power_transfer]

/-- A proclamation cannot use the administration-of-legislation route
without an actual legislative administration entrustment and transfer. -/
def section97_unentrusted_administration_transfer : InterMemberFunctionTransfer where
  transferByPresidentialProclamation := True
  kind := .administrationOfLegislation
  administrationOfLegislationEntrustedToAnotherMember := False
  administrationTransferredToCabinetMember := True
  statutoryPowerOrFunctionEntrustedByLegislationToAnotherMember := True
  statutoryPowerOrFunctionTransferredToCabinetMember := True

theorem section97_unentrusted_administration_transfer_is_invalid :
    ¬ section97_unentrusted_administration_transfer.valid := by
  simp [InterMemberFunctionTransfer.valid,
    section97_unentrusted_administration_transfer]

/-- A statutory power/function cannot be transferred under section 97(b)
unless legislation entrusted it to another Cabinet member. -/
def section97_unentrusted_statutory_power_transfer : InterMemberFunctionTransfer where
  transferByPresidentialProclamation := True
  kind := .statutoryPowerOrFunction
  administrationOfLegislationEntrustedToAnotherMember := True
  administrationTransferredToCabinetMember := True
  statutoryPowerOrFunctionEntrustedByLegislationToAnotherMember := False
  statutoryPowerOrFunctionTransferredToCabinetMember := True

theorem section97_unentrusted_statutory_power_transfer_is_invalid :
    ¬ section97_unentrusted_statutory_power_transfer.valid := by
  simp [InterMemberFunctionTransfer.valid,
    section97_unentrusted_statutory_power_transfer]


/-- Section 97 is a permission, not a duty to transfer. Conditions on
proclamation and source/recipient validity attach only when the President
actually exercises the transfer power. -/
structure PresidentialFunctionTransferAuthority where
  transferExercised : Prop
  proposedTransfer : InterMemberFunctionTransfer

def PresidentialFunctionTransferAuthority.valid
    (a : PresidentialFunctionTransferAuthority) : Prop :=
  a.transferExercised → a.proposedTransfer.valid

theorem section97_exercised_transfer_must_be_valid
    (a : PresidentialFunctionTransferAuthority)
    (h : a.valid) (hExercise : a.transferExercised) :
    a.proposedTransfer.valid := h hExercise

/-- Non-exercise is constitutionally permitted; the conditional transfer
requirements do not turn the permissive power into a mandatory duty. -/
def section97_no_transfer_is_permitted :
    PresidentialFunctionTransferAuthority where
  transferExercised := False
  proposedTransfer := section97_unentrusted_administration_transfer

theorem section97_no_transfer_is_permitted_is_valid :
    section97_no_transfer_is_permitted.valid := by
  intro hExercise
  exact False.elim hExercise

/-- A transfer without the required presidential proclamation is invalid
even where its administration-of-legislation route is otherwise complete. -/
def section97_transfer_without_proclamation :
    InterMemberFunctionTransfer :=
  { section97_valid_administration_transfer with
    transferByPresidentialProclamation := False }

theorem section97_transfer_without_proclamation_is_invalid :
    ¬ section97_transfer_without_proclamation.valid := by
  simp [InterMemberFunctionTransfer.valid,
    section97_transfer_without_proclamation]

/-- Section 98 permits temporary assignment only where the source member
is absent from office or unable to exercise the relevant power/function.
The assigned function must belong to that same absent or unable member. -/
structure TemporaryExecutiveAssignment where
  sourceMemberId : Nat
  recipientMemberId : Nat
  sourceMemberAbsentFromOffice : Prop
  sourceMemberUnableToExerciseRelevantPowerOrFunction : Prop
  powerOrFunctionBelongsToThatMember : Prop
  assignedToCabinetMember : Prop
  temporaryAssignmentMade : Prop

def TemporaryExecutiveAssignment.valid
    (a : TemporaryExecutiveAssignment) : Prop :=
  (a.sourceMemberAbsentFromOffice ∨
    a.sourceMemberUnableToExerciseRelevantPowerOrFunction) ∧
  a.powerOrFunctionBelongsToThatMember ∧
  a.assignedToCabinetMember ∧
  a.temporaryAssignmentMade ∧
  a.sourceMemberId ≠ a.recipientMemberId

inductive InterSphereAssignmentRecipient where
  | provincialExecutiveCouncilMember
  | municipalCouncil
  deriving DecidableEq, Repr

structure InterSphereFunctionAssignment where
  recipient : InterSphereAssignmentRecipient
  powerOrFunctionExercisedUnderActOfParliament : Prop
  agreementBetweenCabinetMemberAndRecipient : Prop
  consistentWithEnablingAct : Prop
  takesEffectByPresidentialProclamation : Prop

def InterSphereFunctionAssignment.valid
    (a : InterSphereFunctionAssignment) : Prop :=
  a.powerOrFunctionExercisedUnderActOfParliament ∧
  a.agreementBetweenCabinetMemberAndRecipient ∧
  a.consistentWithEnablingAct ∧ a.takesEffectByPresidentialProclamation

/-- Section 98: an absent source member's function may be temporarily
assigned to another Cabinet member. -/
def section98_valid_assignment_due_to_absence : TemporaryExecutiveAssignment where
  sourceMemberId := 1
  recipientMemberId := 2
  sourceMemberAbsentFromOffice := True
  sourceMemberUnableToExerciseRelevantPowerOrFunction := False
  powerOrFunctionBelongsToThatMember := True
  assignedToCabinetMember := True
  temporaryAssignmentMade := True

theorem section98_valid_assignment_due_to_absence_is_valid :
    section98_valid_assignment_due_to_absence.valid := by
  simp [TemporaryExecutiveAssignment.valid,
    section98_valid_assignment_due_to_absence]

theorem section98_temporary_assignment_recipient_must_be_cabinet_member
    (a : TemporaryExecutiveAssignment) (h : a.valid) :
    a.assignedToCabinetMember := h.2.2.1

/-- Section 98 may be used when the source member is unable to exercise
the relevant function even if the member is not absent from office. -/
def section98_valid_assignment_due_to_inability : TemporaryExecutiveAssignment where
  sourceMemberId := 1
  recipientMemberId := 2
  sourceMemberAbsentFromOffice := False
  sourceMemberUnableToExerciseRelevantPowerOrFunction := True
  powerOrFunctionBelongsToThatMember := True
  assignedToCabinetMember := True
  temporaryAssignmentMade := True

theorem section98_valid_assignment_due_to_inability_is_valid :
    section98_valid_assignment_due_to_inability.valid := by
  simp [TemporaryExecutiveAssignment.valid,
    section98_valid_assignment_due_to_inability]

/-- Section 98 does not permit assignment to a person who is not
a Cabinet member, even where the source member is absent. -/
def section98_assignment_to_non_cabinet_member : TemporaryExecutiveAssignment where
  sourceMemberId := 1
  recipientMemberId := 2
  sourceMemberAbsentFromOffice := True
  sourceMemberUnableToExerciseRelevantPowerOrFunction := False
  powerOrFunctionBelongsToThatMember := True
  assignedToCabinetMember := False
  temporaryAssignmentMade := True

theorem section98_assignment_to_non_cabinet_member_is_invalid :
    ¬ section98_assignment_to_non_cabinet_member.valid := by
  simp [TemporaryExecutiveAssignment.valid,
    section98_assignment_to_non_cabinet_member]

/-- Section 98 does not authorise temporary assignment merely for
convenience where the source member is neither absent nor unable. -/
def section98_assignment_without_absence_or_inability : TemporaryExecutiveAssignment where
  sourceMemberId := 1
  recipientMemberId := 2
  sourceMemberAbsentFromOffice := False
  sourceMemberUnableToExerciseRelevantPowerOrFunction := False
  powerOrFunctionBelongsToThatMember := True
  assignedToCabinetMember := True
  temporaryAssignmentMade := True

theorem section98_assignment_without_absence_or_inability_is_invalid :
    ¬ section98_assignment_without_absence_or_inability.valid := by
  simp [TemporaryExecutiveAssignment.valid,
    section98_assignment_without_absence_or_inability]

/-- The source and recipient must be distinct members: the
constitutional phrase "another member" is not satisfied by self-assignment. -/
def section98_assignment_to_same_member : TemporaryExecutiveAssignment where
  sourceMemberId := 7
  recipientMemberId := 7
  sourceMemberAbsentFromOffice := True
  sourceMemberUnableToExerciseRelevantPowerOrFunction := False
  powerOrFunctionBelongsToThatMember := True
  assignedToCabinetMember := True
  temporaryAssignmentMade := True

theorem section98_assignment_to_same_member_is_invalid :
    ¬ section98_assignment_to_same_member.valid := by
  simp [TemporaryExecutiveAssignment.valid,
    section98_assignment_to_same_member]

theorem section98_source_and_recipient_are_distinct
    (a : TemporaryExecutiveAssignment) (h : a.valid) :
    a.sourceMemberId ≠ a.recipientMemberId := h.2.2.2.2

/-- Section 98's authority is permissive. If no temporary assignment is
made, the conditional requirements for an actual assignment do not apply. -/
structure PresidentialTemporaryAssignmentAuthority where
  assignmentExercised : Prop
  proposedAssignment : TemporaryExecutiveAssignment

def PresidentialTemporaryAssignmentAuthority.valid
    (a : PresidentialTemporaryAssignmentAuthority) : Prop :=
  a.assignmentExercised → a.proposedAssignment.valid

def section98_no_temporary_assignment_is_permitted :
    PresidentialTemporaryAssignmentAuthority where
  assignmentExercised := False
  proposedAssignment := section98_assignment_without_absence_or_inability

theorem section98_no_temporary_assignment_is_permitted_is_valid :
    section98_no_temporary_assignment_is_permitted.valid := by
  intro hExercise
  exact False.elim hExercise

theorem section98_exercised_assignment_must_be_valid
    (a : PresidentialTemporaryAssignmentAuthority)
    (h : a.valid) (hExercise : a.assignmentExercised) :
    a.proposedAssignment.valid := h hExercise

/-- Section 99 assignment to a provincial Executive Council member, with
agreement, consistency with the enabling Act and proclamation. -/
def section99_valid_provincial_assignment : InterSphereFunctionAssignment where
  recipient := .provincialExecutiveCouncilMember
  powerOrFunctionExercisedUnderActOfParliament := True
  agreementBetweenCabinetMemberAndRecipient := True
  consistentWithEnablingAct := True
  takesEffectByPresidentialProclamation := True

theorem section99_valid_provincial_assignment_is_valid :
    section99_valid_provincial_assignment.valid := by
  simp [InterSphereFunctionAssignment.valid,
    section99_valid_provincial_assignment]

/-- Section 99 assignment to a municipality is also within the specified
recipient classes, subject to the same statutory and procedural conditions. -/
def section99_valid_municipal_assignment : InterSphereFunctionAssignment where
  recipient := .municipalCouncil
  powerOrFunctionExercisedUnderActOfParliament := True
  agreementBetweenCabinetMemberAndRecipient := True
  consistentWithEnablingAct := True
  takesEffectByPresidentialProclamation := True

theorem section99_valid_municipal_assignment_is_valid :
    section99_valid_municipal_assignment.valid := by
  simp [InterSphereFunctionAssignment.valid,
    section99_valid_municipal_assignment]

/-- An inter-sphere assignment without the required agreement is invalid. -/
def section99_assignment_without_agreement : InterSphereFunctionAssignment where
  recipient := .municipalCouncil
  powerOrFunctionExercisedUnderActOfParliament := True
  agreementBetweenCabinetMemberAndRecipient := False
  consistentWithEnablingAct := True
  takesEffectByPresidentialProclamation := True

theorem section99_assignment_without_agreement_is_invalid :
    ¬ section99_assignment_without_agreement.valid := by
  simp [InterSphereFunctionAssignment.valid,
    section99_assignment_without_agreement]

/-- An inter-sphere assignment does not take effect without the required
presidential proclamation. -/
def section99_assignment_without_proclamation : InterSphereFunctionAssignment where
  recipient := .provincialExecutiveCouncilMember
  powerOrFunctionExercisedUnderActOfParliament := True
  agreementBetweenCabinetMemberAndRecipient := True
  consistentWithEnablingAct := True
  takesEffectByPresidentialProclamation := False

theorem section99_assignment_without_proclamation_is_invalid :
    ¬ section99_assignment_without_proclamation.valid := by
  simp [InterSphereFunctionAssignment.valid,
    section99_assignment_without_proclamation]

/-- Countermodel: a power/function not exercised under an Act of
Parliament cannot be assigned through Section 99. -/
def section99_assignment_without_act_basis : InterSphereFunctionAssignment where
  recipient := .provincialExecutiveCouncilMember
  powerOrFunctionExercisedUnderActOfParliament := False
  agreementBetweenCabinetMemberAndRecipient := True
  consistentWithEnablingAct := True
  takesEffectByPresidentialProclamation := True

theorem section99_assignment_without_act_basis_is_invalid :
    ¬ section99_assignment_without_act_basis.valid := by
  simp [InterSphereFunctionAssignment.valid,
    section99_assignment_without_act_basis]

/-- Countermodel: an assignment inconsistent with its enabling Act is
invalid even where agreement and proclamation exist. -/
def section99_assignment_inconsistent_with_act : InterSphereFunctionAssignment where
  recipient := .municipalCouncil
  powerOrFunctionExercisedUnderActOfParliament := True
  agreementBetweenCabinetMemberAndRecipient := True
  consistentWithEnablingAct := False
  takesEffectByPresidentialProclamation := True

theorem section99_assignment_inconsistent_with_act_is_invalid :
    ¬ section99_assignment_inconsistent_with_act.valid := by
  simp [InterSphereFunctionAssignment.valid,
    section99_assignment_inconsistent_with_act]

/-- Section 99 is permissive. Its agreement, enabling-Act consistency and
proclamation conditions apply only when an inter-sphere assignment is made. -/
structure PresidentialInterSphereAssignmentAuthority where
  assignmentExercised : Prop
  proposedAssignment : InterSphereFunctionAssignment

def PresidentialInterSphereAssignmentAuthority.valid
    (a : PresidentialInterSphereAssignmentAuthority) : Prop :=
  a.assignmentExercised → a.proposedAssignment.valid

def section99_no_inter_sphere_assignment_is_permitted :
    PresidentialInterSphereAssignmentAuthority where
  assignmentExercised := False
  proposedAssignment := section99_assignment_without_act_basis

theorem section99_no_inter_sphere_assignment_is_permitted_is_valid :
    section99_no_inter_sphere_assignment_is_permitted.valid := by
  intro hExercise
  exact False.elim hExercise

theorem section99_exercised_assignment_must_be_valid
    (a : PresidentialInterSphereAssignmentAuthority)
    (h : a.valid) (hExercise : a.assignmentExercised) :
    a.proposedAssignment.valid := h hExercise

/-- Section 100: intervention is triggered by provincial failure to fulfil
an executive obligation and is limited to the necessary constitutional
grounds and procedural safeguards. -/
inductive NationalInterventionGround where
  | essentialNationalOrMinimumServiceStandards
  | economicUnity
  | nationalSecurity
  | preventUnreasonablePrejudiceToOtherProvinceOrCountry
  deriving DecidableEq, Repr

structure NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation : Prop
  obligationArisesUnderConstitution : Prop
  obligationArisesUnderLegislation : Prop
  interventionStepsAreAppropriateAndEnsureFulfilment : Prop
  directiveIssued : Prop
  directiveDescribesExtentOfFailure : Prop
  directiveStatesRequiredSteps : Prop
  responsibilityAssumed : Prop
  responsibilityAssumedOnlyToNecessaryExtent : Prop
  ground : NationalInterventionGround
  maintainsEssentialNationalStandards : Prop
  meetsEstablishedMinimumServiceStandards : Prop
  maintainsEconomicUnity : Prop
  maintainsNationalSecurity : Prop
  preventsUnreasonablePrejudiceToProvinceOrCountry : Prop
  writtenNoticeSubmittedToNCOP : Prop
  noticeToNCOPWithinDays : Nat
  daysSinceInterventionStarted : Nat
  interventionContinues : Prop
  councilDisapprovesWithin180Days : Prop
  councilApprovedWithin180Days : Prop
  councilReviewsInterventionRegularly : Prop

def NationalProvincialIntervention.groundSatisfied
    (i : NationalProvincialIntervention) : Prop :=
  match i.ground with
  | .essentialNationalOrMinimumServiceStandards =>
      (i.maintainsEssentialNationalStandards ∨
        i.meetsEstablishedMinimumServiceStandards)
  | .economicUnity => i.maintainsEconomicUnity
  | .nationalSecurity => i.maintainsNationalSecurity
  | .preventUnreasonablePrejudiceToOtherProvinceOrCountry =>
      i.preventsUnreasonablePrejudiceToProvinceOrCountry

def NationalProvincialIntervention.procedurallyValid
    (i : NationalProvincialIntervention) : Prop :=
  (i.provinceFailsToFulfilExecutiveObligation ∧
    (i.obligationArisesUnderConstitution ∨
      i.obligationArisesUnderLegislation) ∧
    i.interventionStepsAreAppropriateAndEnsureFulfilment) ∧
  (i.directiveIssued →
    i.directiveDescribesExtentOfFailure ∧ i.directiveStatesRequiredSteps) ∧
  (i.responsibilityAssumed →
    i.groundSatisfied ∧ i.responsibilityAssumedOnlyToNecessaryExtent) ∧
  (i.responsibilityAssumed →
    i.writtenNoticeSubmittedToNCOP ∧ i.noticeToNCOPWithinDays ≤ 14) ∧
  (i.interventionContinues →
    (i.daysSinceInterventionStarted ≤ 180 ∨
      i.councilApprovedWithin180Days) ∧
    ¬ (i.daysSinceInterventionStarted ≥ 180 ∧
      ¬ i.councilApprovedWithin180Days) ∧
    ¬ i.councilDisapprovesWithin180Days ∧
    i.councilReviewsInterventionRegularly)

/-- Section 100(1) is a permissive intervention power. Its substantive
and procedural conditions apply when the national executive exercises it;
the Constitution does not compel intervention in every provincial failure. -/
structure NationalInterventionAuthority where
  interventionExercised : Prop
  proposedIntervention : NationalProvincialIntervention

def NationalInterventionAuthority.valid
    (a : NationalInterventionAuthority) : Prop :=
  a.interventionExercised → a.proposedIntervention.procedurallyValid

theorem section100_exercised_intervention_must_be_valid
    (a : NationalInterventionAuthority) (h : a.valid)
    (hExercise : a.interventionExercised) :
    a.proposedIntervention.procedurallyValid := h hExercise

/-- A positive intervention witness for any of the four enumerated
subsection (1)(b)(ii) grounds. -/
def section100_valid_intervention_for_ground
    (g : NationalInterventionGround) : NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := True
  obligationArisesUnderLegislation := False
  interventionStepsAreAppropriateAndEnsureFulfilment := True
  directiveIssued := True
  directiveDescribesExtentOfFailure := True
  directiveStatesRequiredSteps := True
  responsibilityAssumed := True
  responsibilityAssumedOnlyToNecessaryExtent := True
  ground := g
  maintainsEssentialNationalStandards := True
  meetsEstablishedMinimumServiceStandards := True
  maintainsEconomicUnity := True
  maintainsNationalSecurity := True
  preventsUnreasonablePrejudiceToProvinceOrCountry := True
  writtenNoticeSubmittedToNCOP := True
  noticeToNCOPWithinDays := 14
  daysSinceInterventionStarted := 180
  interventionContinues := True
  councilDisapprovesWithin180Days := False
  councilApprovedWithin180Days := True
  councilReviewsInterventionRegularly := True

theorem section100_each_enumerated_intervention_ground_has_a_valid_witness
    (g : NationalInterventionGround) :
    (section100_valid_intervention_for_ground g).procedurallyValid := by
  cases g <;>
    simp [NationalProvincialIntervention.procedurallyValid,
      NationalProvincialIntervention.groundSatisfied,
      section100_valid_intervention_for_ground]

/-- The service-standards ground can be satisfied by maintaining
essential national standards without relying on the minimum-standards limb. -/
def section100_essential_national_standards_only :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    meetsEstablishedMinimumServiceStandards := False }

theorem section100_essential_national_standards_only_is_valid :
    section100_essential_national_standards_only.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_essential_national_standards_only,
    section100_valid_intervention_for_ground]

/-- The service-standards ground can alternatively be satisfied by
meeting established minimum service standards. -/
def section100_minimum_service_standards_only :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    maintainsEssentialNationalStandards := False }

theorem section100_minimum_service_standards_only_is_valid :
    section100_minimum_service_standards_only.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_minimum_service_standards_only,
    section100_valid_intervention_for_ground]

/-- Non-exercise of the national intervention power is permitted. -/
def section100_no_intervention_is_permitted :
    NationalInterventionAuthority where
  interventionExercised := False
  proposedIntervention :=
    section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards

theorem section100_no_intervention_is_permitted_is_valid :
    section100_no_intervention_is_permitted.valid := by
  intro hExercise
  exact False.elim hExercise

/-- If the selected statutory ground is not satisfied, assumed
responsibility is invalid even where the other grounds happen to be true. -/
def section100_selected_intervention_ground_not_satisfied
    (g : NationalInterventionGround) : NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := True
  obligationArisesUnderLegislation := False
  interventionStepsAreAppropriateAndEnsureFulfilment := True
  directiveIssued := False
  directiveDescribesExtentOfFailure := False
  directiveStatesRequiredSteps := False
  responsibilityAssumed := True
  responsibilityAssumedOnlyToNecessaryExtent := True
  ground := g
  maintainsEssentialNationalStandards := False
  meetsEstablishedMinimumServiceStandards := False
  maintainsEconomicUnity := False
  maintainsNationalSecurity := False
  preventsUnreasonablePrejudiceToProvinceOrCountry := False
  writtenNoticeSubmittedToNCOP := True
  noticeToNCOPWithinDays := 14
  daysSinceInterventionStarted := 0
  interventionContinues := False
  councilDisapprovesWithin180Days := False
  councilApprovedWithin180Days := False
  councilReviewsInterventionRegularly := False

theorem section100_unsatisfied_selected_ground_is_invalid
    (g : NationalInterventionGround) :
    ¬ (section100_selected_intervention_ground_not_satisfied g).procedurallyValid := by
  cases g <;>
    simp [NationalProvincialIntervention.procedurallyValid,
      NationalProvincialIntervention.groundSatisfied,
      section100_selected_intervention_ground_not_satisfied]

/-- Countermodel: even with a listed ground satisfied, the national
executive may not assume responsibility beyond the extent necessary. -/
def section100_assumption_beyond_necessary_extent :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    responsibilityAssumedOnlyToNecessaryExtent := False }

theorem section100_assumption_beyond_necessary_extent_is_invalid :
    ¬ section100_assumption_beyond_necessary_extent.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_assumption_beyond_necessary_extent,
    section100_valid_intervention_for_ground]

/-- The 14-day notice boundary is inclusive. -/
theorem section100_notice_on_day_fourteen_is_valid :
    (section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards).procedurallyValid := by
  exact section100_each_enumerated_intervention_ground_has_a_valid_witness _

/-- A notice submitted after day fourteen does not satisfy subsection
(2)(a), where responsibility has been assumed under subsection (1)(b). -/
def section100_notice_on_day_fifteen :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    noticeToNCOPWithinDays := 15 }

theorem section100_notice_on_day_fifteen_is_invalid :
    ¬ section100_notice_on_day_fifteen.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_notice_on_day_fifteen,
    section100_valid_intervention_for_ground]

/-- A continuing intervention without a prior NCOP disapproval may
continue on day 179 even if the Council has not yet approved it. -/
def section100_continuing_on_day_179_without_approval :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    daysSinceInterventionStarted := 179
    councilApprovedWithin180Days := False }

theorem section100_continuing_on_day_179_without_approval_is_valid :
    section100_continuing_on_day_179_without_approval.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_continuing_on_day_179_without_approval,
    section100_valid_intervention_for_ground]

/-- At the end of day 180, a continuing subsection (1)(b) intervention
without NCOP approval is invalid. -/
def section100_continuing_on_day_180_without_approval :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    daysSinceInterventionStarted := 180
    councilApprovedWithin180Days := False }

theorem section100_continuing_on_day_180_without_approval_is_invalid :
    ¬ section100_continuing_on_day_180_without_approval.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_continuing_on_day_180_without_approval,
    section100_valid_intervention_for_ground]

/-- Regular NCOP review is a duty throughout every continuing intervention. -/
theorem section100_continuing_intervention_requires_regular_review
    (i : NationalProvincialIntervention) (h : i.procedurallyValid)
    (hContinues : i.interventionContinues) :
    i.councilReviewsInterventionRegularly :=
  (h.2.2.2.2 hContinues).2.2.2

/-- Countermodel: an intervention cannot continue without regular NCOP
review, even if the other subsection (2)(b) conditions are met. -/
def section100_continuing_without_regular_review :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    councilReviewsInterventionRegularly := False }

theorem section100_continuing_without_regular_review_is_invalid :
    ¬ section100_continuing_without_regular_review.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_continuing_without_regular_review,
    section100_valid_intervention_for_ground]

/-- A directive must describe both the extent of the provincial failure
and the steps required to meet the obligation. -/
theorem section100_issued_directive_requires_description
    (i : NationalProvincialIntervention) (h : i.procedurallyValid)
    (hIssued : i.directiveIssued) :
    i.directiveDescribesExtentOfFailure ∧
      i.directiveStatesRequiredSteps := h.2.1 hIssued

/-- A directive that omits the extent of the provincial failure is
invalid even if it states the steps required to meet the obligation. -/
def section100_directive_omits_failure_extent :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    directiveDescribesExtentOfFailure := False }

theorem section100_directive_omits_failure_extent_is_invalid :
    ¬ section100_directive_omits_failure_extent.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_directive_omits_failure_extent,
    section100_valid_intervention_for_ground]

/-- A directive that omits the required steps is invalid even if it
describes the extent of the provincial failure. -/
def section100_directive_omits_required_steps :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    directiveStatesRequiredSteps := False }

theorem section100_directive_omits_required_steps_is_invalid :
    ¬ section100_directive_omits_required_steps.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_directive_omits_required_steps,
    section100_valid_intervention_for_ground]

/-- The directive-specific description conditions are not triggered
where the national executive does not issue a directive. -/
def section100_no_directive_issued :
    NationalProvincialIntervention :=
  { section100_valid_intervention_for_ground
      .essentialNationalOrMinimumServiceStandards with
    directiveIssued := False
    directiveDescribesExtentOfFailure := False
    directiveStatesRequiredSteps := False }

theorem section100_no_directive_issued_is_valid :
    section100_no_directive_issued.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    NationalProvincialIntervention.groundSatisfied,
    section100_no_directive_issued,
    section100_valid_intervention_for_ground]

/--
Section 100(2)(c): while an intervention continues, the NCOP has the
constitutional power to make appropriate recommendations to the national
executive. The power is distinct from the separate duty to review regularly.
-/
structure Section100RecommendationAuthority where
  interventionContinues : Prop
  councilHasPowerToMakeAppropriateRecommendations : Prop
  recommendationsMade : Prop

def Section100RecommendationAuthority.valid
    (r : Section100RecommendationAuthority) : Prop :=
  (r.interventionContinues →
    r.councilHasPowerToMakeAppropriateRecommendations) ∧
  (r.councilHasPowerToMakeAppropriateRecommendations →
    r.interventionContinues) ∧
  (r.recommendationsMade →
    r.councilHasPowerToMakeAppropriateRecommendations)

theorem section100_recommendation_power_exists
    (r : Section100RecommendationAuthority) (h : r.valid)
    (hContinues : r.interventionContinues) :
    r.councilHasPowerToMakeAppropriateRecommendations := h.1 hContinues

theorem section100_recommendations_are_exercised_during_continuing_intervention
    (r : Section100RecommendationAuthority) (h : r.valid)
    (hMade : r.recommendationsMade) :
    r.interventionContinues :=
  h.2.1 (h.2.2 hMade)

theorem section100_recommendations_require_constitutional_authority
    (r : Section100RecommendationAuthority) (h : r.valid)
    (hMade : r.recommendationsMade) :
    r.councilHasPowerToMakeAppropriateRecommendations := h.2.2 hMade

/-- The NCOP's recommendation power need not be exercised in every
continuing intervention; the Constitution confers a power, not a duty to
make a recommendation. -/
def section100_recommendation_power_not_exercised :
    Section100RecommendationAuthority where
  interventionContinues := True
  councilHasPowerToMakeAppropriateRecommendations := True
  recommendationsMade := False

theorem section100_recommendation_power_is_not_a_duty_to_recommend :
    section100_recommendation_power_not_exercised.valid := by
  simp [Section100RecommendationAuthority.valid,
    section100_recommendation_power_not_exercised]

/-- Outside a continuing intervention, section 100(2)(c) confers no
recommendation power under this subsection. -/
def section100_no_intervention_no_recommendation_power :
    Section100RecommendationAuthority where
  interventionContinues := False
  councilHasPowerToMakeAppropriateRecommendations := False
  recommendationsMade := False

theorem section100_no_recommendation_power_without_continuing_intervention :
    section100_no_intervention_no_recommendation_power.valid := by
  simp [Section100RecommendationAuthority.valid,
    section100_no_intervention_no_recommendation_power]

/-- Countermodel: the subsection (2)(c) recommendation power cannot be
detached from a continuing intervention. -/
def section100_recommendation_power_without_continuing_intervention :
    Section100RecommendationAuthority where
  interventionContinues := False
  councilHasPowerToMakeAppropriateRecommendations := True
  recommendationsMade := False

theorem section100_recommendation_power_without_continuing_intervention_is_invalid :
    ¬ section100_recommendation_power_without_continuing_intervention.valid := by
  simp [Section100RecommendationAuthority.valid,
    section100_recommendation_power_without_continuing_intervention]

/-- Countermodel: a recommendation cannot be made under this section's
power when the constitutional recommendation authority is absent. -/
def section100_recommendation_without_authority :
    Section100RecommendationAuthority where
  interventionContinues := True
  councilHasPowerToMakeAppropriateRecommendations := False
  recommendationsMade := True

theorem section100_recommendation_without_authority_is_invalid :
    ¬ section100_recommendation_without_authority.valid := by
  simp [Section100RecommendationAuthority.valid,
    section100_recommendation_without_authority]

/--
Section 100(3): national legislation is permitted, but not required, to
regulate the intervention process established by this section.
-/
structure Section100ProcessRegulationAuthority where
  nationalLegislationHasPowerToRegulateProcess : Prop
  nationalLegislationEnactsProcessRegulation : Prop
  regulationConcernsProcessEstablishedBySection100 : Prop

def Section100ProcessRegulationAuthority.valid
    (r : Section100ProcessRegulationAuthority) : Prop :=
  r.nationalLegislationHasPowerToRegulateProcess ∧
  (r.nationalLegislationEnactsProcessRegulation →
    r.regulationConcernsProcessEstablishedBySection100)

theorem section100_national_legislation_has_process_regulation_power
    (r : Section100ProcessRegulationAuthority) (h : r.valid) :
    r.nationalLegislationHasPowerToRegulateProcess := h.1

/-- The constitutional permission to regulate does not compel Parliament
to enact implementing legislation. -/
def section100_no_implementing_regulation_enacted :
    Section100ProcessRegulationAuthority where
  nationalLegislationHasPowerToRegulateProcess := True
  nationalLegislationEnactsProcessRegulation := False
  regulationConcernsProcessEstablishedBySection100 := False

theorem section100_process_regulation_is_permissive_not_mandatory :
    section100_no_implementing_regulation_enacted.valid := by
  simp [Section100ProcessRegulationAuthority.valid,
    section100_no_implementing_regulation_enacted]

/-- Positive witness: national legislation may regulate the process
established by section 100. -/
def section100_valid_process_regulation :
    Section100ProcessRegulationAuthority where
  nationalLegislationHasPowerToRegulateProcess := True
  nationalLegislationEnactsProcessRegulation := True
  regulationConcernsProcessEstablishedBySection100 := True

theorem section100_valid_process_regulation_is_valid :
    section100_valid_process_regulation.valid := by
  simp [Section100ProcessRegulationAuthority.valid,
    section100_valid_process_regulation]

/-- Countermodel: an enacted regulation under subsection (3) must concern
the intervention process established by section 100. -/
def section100_regulation_outside_constitutional_process :
    Section100ProcessRegulationAuthority where
  nationalLegislationHasPowerToRegulateProcess := True
  nationalLegislationEnactsProcessRegulation := True
  regulationConcernsProcessEstablishedBySection100 := False

theorem section100_regulation_outside_constitutional_process_is_invalid :
    ¬ section100_regulation_outside_constitutional_process.valid := by
  simp [Section100ProcessRegulationAuthority.valid,
    section100_regulation_outside_constitutional_process]

/-- Section 101: decisions with legal consequences or taken under
legislation must be written; specified decisions require countersignature. -/
structure PresidentialDecisionForm where
  takenUnderLegislation : Prop
  hasLegalConsequences : Prop
  decisionInWriting : Prop
  concernsFunctionAssignedToOtherCabinetMember : Prop
  countersignedByAssignedCabinetMember : Prop
  subordinateInstrumentsExist : Prop
  subordinateInstrumentsPubliclyAccessible : Prop
  legislationSpecifiesTablingRequirements : Prop
  subordinateInstrumentsTabledAsRequired : Prop
  legislationSpecifiesApprovalRequirements : Prop
  subordinateInstrumentsApprovedAsRequired : Prop

def PresidentialDecisionForm.compliant
    (d : PresidentialDecisionForm) : Prop :=
  ((d.takenUnderLegislation ∨ d.hasLegalConsequences) → d.decisionInWriting) ∧
  (d.decisionInWriting ∧ d.concernsFunctionAssignedToOtherCabinetMember →
    d.countersignedByAssignedCabinetMember) ∧
  (d.subordinateInstrumentsExist →
    d.subordinateInstrumentsPubliclyAccessible) ∧
  (d.subordinateInstrumentsExist ∧ d.legislationSpecifiesTablingRequirements →
    d.subordinateInstrumentsTabledAsRequired) ∧
  (d.subordinateInstrumentsExist ∧ d.legislationSpecifiesApprovalRequirements →
    d.subordinateInstrumentsApprovedAsRequired)

/-- Section 102: motions of no confidence require a majority of all Assembly
members, not merely a majority of votes cast. -/
structure MotionOfNoConfidence where
  concernsPresident : Prop
  votesFor : Nat
  totalAssemblyMembers : Nat
  cabinetReconstitutedWhenMotionExcludesPresident : Prop
  presidentAndCabinetResignWhenMotionTargetsPresident : Prop

def MotionOfNoConfidence.valid (m : MotionOfNoConfidence) : Prop :=
  m.votesFor ≤ m.totalAssemblyMembers ∧
  m.votesFor * 2 > m.totalAssemblyMembers ∧
  (m.concernsPresident →
    m.presidentAndCabinetResignWhenMotionTargetsPresident) ∧
  (¬ m.concernsPresident →
    m.cabinetReconstitutedWhenMotionExcludesPresident)


/-- The subsection (2) disqualification follows from removal on either
specified misconduct ground; it is not extended to inability. -/
theorem section89_2_disqualification_for_misconduct
    (c : PresidentialRemovalConsequences)
    (h : c.valid)
    (hr : c.removedFromOffice)
    (hg : c.ground = .seriousViolationOfConstitutionOrLaw ∨
      c.ground = .seriousMisconduct) :
    ¬ c.receivesBenefitsOfOffice ∧ ¬ c.servesInPublicOffice := by
  have hcon := h hr
  rcases hg with hg | hg
  · rw [hg] at hcon
    exact hcon
  · rw [hg] at hcon
    exact hcon


/-- Section 94: the outgoing Cabinet and Deputy Ministers remain competent
after an Assembly election until the newly elected President assumes office. -/
structure ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld : Prop
  cabinetRemainsCompetent : Prop
  deputyPresidentRemainsCompetent : Prop
  ministersRemainCompetent : Prop
  deputyMinistersRemainCompetent : Prop
  newlyElectedPresidentHasAssumedOffice : Prop

def ExecutiveContinuityAfterElection.valid
    (c : ExecutiveContinuityAfterElection) : Prop :=
  c.nationalAssemblyElectionHeld →
    (¬ c.newlyElectedPresidentHasAssumedOffice →
      c.cabinetRemainsCompetent ∧ c.deputyPresidentRemainsCompetent ∧
      c.ministersRemainCompetent ∧ c.deputyMinistersRemainCompetent)

/-- Section 94: a newly elected President's assumption of office is the
endpoint of the outgoing executive's post-election continuation. -/
def section94_new_president_assumes_and_continuation_ends :
    ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld := True
  cabinetRemainsCompetent := False
  deputyPresidentRemainsCompetent := False
  ministersRemainCompetent := False
  deputyMinistersRemainCompetent := False
  newlyElectedPresidentHasAssumedOffice := True

theorem section94_continuation_duty_ends_on_new_president_assumption :
    section94_new_president_assumes_and_continuation_ends.valid := by
  simp [ExecutiveContinuityAfterElection.valid,
    section94_new_president_assumes_and_continuation_ends]

/-- Section 94: without a National Assembly election, this particular
post-election continuation rule is not triggered. -/
def section94_no_assembly_election :
    ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld := False
  cabinetRemainsCompetent := False
  deputyPresidentRemainsCompetent := False
  ministersRemainCompetent := False
  deputyMinistersRemainCompetent := False
  newlyElectedPresidentHasAssumedOffice := False

theorem section94_no_assembly_election_does_not_trigger_continuation :
    section94_no_assembly_election.valid := by
  simp [ExecutiveContinuityAfterElection.valid,
    section94_no_assembly_election]

/-- Section 94: all listed officeholders remain competent until the new
President assumes office; omission of even one category is invalid. -/
def section94_outgoing_deputy_ministers_cease_early :
    ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld := True
  cabinetRemainsCompetent := True
  deputyPresidentRemainsCompetent := True
  ministersRemainCompetent := True
  deputyMinistersRemainCompetent := False
  newlyElectedPresidentHasAssumedOffice := False

theorem section94_outgoing_deputy_ministers_cease_early_is_invalid :
    ¬ section94_outgoing_deputy_ministers_cease_early.valid := by
  simp [ExecutiveContinuityAfterElection.valid,
    section94_outgoing_deputy_ministers_cease_early]

/-- Positive witness: every outgoing executive category remains competent
after the Assembly election and before the newly elected President assumes
office. -/
def section94_all_outgoing_officeholders_remain_competent :
    ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld := True
  cabinetRemainsCompetent := True
  deputyPresidentRemainsCompetent := True
  ministersRemainCompetent := True
  deputyMinistersRemainCompetent := True
  newlyElectedPresidentHasAssumedOffice := False

theorem section94_all_outgoing_officeholders_remain_competent_is_valid :
    section94_all_outgoing_officeholders_remain_competent.valid := by
  simp [ExecutiveContinuityAfterElection.valid,
    section94_all_outgoing_officeholders_remain_competent]

/-- Compatibility name retained by the canonical clause-audit index:
the executive officeholder set is exactly the Cabinet, Deputy President,
Ministers and Deputy Ministers enumerated by section 94. -/
def section94_all_outgoing_executive_remains_competent :
    ExecutiveContinuityAfterElection :=
  section94_all_outgoing_officeholders_remain_competent

theorem section94_all_outgoing_executive_remains_competent_is_valid :
    section94_all_outgoing_executive_remains_competent.valid :=
  section94_all_outgoing_officeholders_remain_competent_is_valid

/-- Validity extracts all four continuation guarantees together. -/
theorem section94_all_four_categories_remain_competent
    (c : ExecutiveContinuityAfterElection) (h : c.valid)
    (hElection : c.nationalAssemblyElectionHeld)
    (hNotAssumed : ¬ c.newlyElectedPresidentHasAssumedOffice) :
    c.cabinetRemainsCompetent ∧
    c.deputyPresidentRemainsCompetent ∧
    c.ministersRemainCompetent ∧
    c.deputyMinistersRemainCompetent :=
  h hElection hNotAssumed

/-- Countermodel: the Cabinet cannot cease before the incoming President
assumes office. -/
def section94_cabinet_ceases_early : ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld := True
  cabinetRemainsCompetent := False
  deputyPresidentRemainsCompetent := True
  ministersRemainCompetent := True
  deputyMinistersRemainCompetent := True
  newlyElectedPresidentHasAssumedOffice := False

theorem section94_cabinet_ceases_early_is_invalid :
    ¬ section94_cabinet_ceases_early.valid := by
  simp [ExecutiveContinuityAfterElection.valid, section94_cabinet_ceases_early]

/-- Countermodel: the Deputy President cannot cease before the incoming
President assumes office. -/
def section94_deputy_president_ceases_early :
    ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld := True
  cabinetRemainsCompetent := True
  deputyPresidentRemainsCompetent := False
  ministersRemainCompetent := True
  deputyMinistersRemainCompetent := True
  newlyElectedPresidentHasAssumedOffice := False

theorem section94_deputy_president_ceases_early_is_invalid :
    ¬ section94_deputy_president_ceases_early.valid := by
  simp [ExecutiveContinuityAfterElection.valid,
    section94_deputy_president_ceases_early]

/-- Countermodel: Ministers cannot cease before the incoming President
assumes office. -/
def section94_ministers_cease_early : ExecutiveContinuityAfterElection where
  nationalAssemblyElectionHeld := True
  cabinetRemainsCompetent := True
  deputyPresidentRemainsCompetent := True
  ministersRemainCompetent := False
  deputyMinistersRemainCompetent := True
  newlyElectedPresidentHasAssumedOffice := False

theorem section94_ministers_cease_early_is_invalid :
    ¬ section94_ministers_cease_early.valid := by
  simp [ExecutiveContinuityAfterElection.valid,
    section94_ministers_cease_early]

/-- Section 95: bind the officeholder to the correct Schedule 2 oath event
and office-specific commitments; beginning functions requires the oath or
affirmation to have been taken beforehand. -/
structure ExecutiveMemberOath where
  office : Schedule2Office
  beginsFunctions : Prop
  schedule2OathEvent : Schedule2OathEvent
  oathTakenBeforeBeginningFunctions : Prop

def ExecutiveMemberOath.valid (o : ExecutiveMemberOath) : Prop :=
  (o.office = .deputyPresident ∨
    o.office = .ministerOrDeputyMinister) ∧
  o.schedule2OathEvent.office = o.office ∧
  o.schedule2OathEvent.valid ∧
  (o.beginsFunctions → o.oathTakenBeforeBeginningFunctions)


/-- Section 102: a no-confidence motion requires a majority of all
National Assembly members; the constitutional consequence depends on
whether the motion targets the Cabinet excluding the President or the
President personally. -/
structure NationalExecutiveNoConfidence where
  votesFor : Nat
  totalNationalAssemblyMembers : Nat
  motionTargetsPresident : Prop
  motionTargetsCabinetExcludingPresident : Prop
  presidentReconstitutesCabinet : Prop
  presidentResigns : Prop
  otherCabinetMembersResign : Prop
  deputyMinistersResign : Prop

def NationalExecutiveNoConfidence.valid
    (m : NationalExecutiveNoConfidence) : Prop :=
  m.votesFor ≤ m.totalNationalAssemblyMembers ∧
  m.votesFor * 2 > m.totalNationalAssemblyMembers ∧
  (m.motionTargetsCabinetExcludingPresident →
    m.presidentReconstitutesCabinet) ∧
  (m.motionTargetsPresident →
    m.presidentResigns ∧ m.otherCabinetMembersResign ∧
    m.deputyMinistersResign ∧
    ¬ m.motionTargetsCabinetExcludingPresident) ∧
  (m.motionTargetsPresident ∨ m.motionTargetsCabinetExcludingPresident)


/-! ## Direct proof anchors: presidential office and succession (Sections 83–89) -/

/-- Section 83: the President's constitutional status and core obligations
are conjunctively represented; the duties are not reduced to mere titles. -/
theorem section83_president_is_head_of_state_and_national_executive
    (p : PresidentialOffice) (h : p.compliant) :
    p.headOfState ∧ p.headOfNationalExecutive := ⟨h.1, h.2.1⟩

theorem section83_president_must_respect_constitution_and_promote_unity
    (p : PresidentialOffice) (h : p.compliant) :
    p.upholdsDefendsAndRespectsConstitution ∧ p.promotesNationalUnityAndRepublic :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- The President's constitutional titles do not, by themselves, prove
compliance with the distinct substantive duties in section 83. -/
def section83_titles_without_constitutional_duty : PresidentialOffice where
  headOfState := True
  headOfNationalExecutive := True
  upholdsDefendsAndRespectsConstitution := False
  promotesNationalUnityAndRepublic := True

theorem section83_titles_do_not_entail_constitutional_respect :
    ¬ section83_titles_without_constitutional_duty.compliant := by
  simp [PresidentialOffice.compliant,
    section83_titles_without_constitutional_duty]

/-- A President may hold both constitutional titles while failing the
separate national-unity/Republic-advancement duty. -/
def section83_titles_without_unity_duty : PresidentialOffice where
  headOfState := True
  headOfNationalExecutive := True
  upholdsDefendsAndRespectsConstitution := True
  promotesNationalUnityAndRepublic := False

theorem section83_titles_do_not_entail_unity_or_advancement :
    ¬ section83_titles_without_unity_duty.compliant := by
  simp [PresidentialOffice.compliant,
    section83_titles_without_unity_duty]

/-- Section 83's two affirmative duties are independently represented:
satisfying one does not entail satisfying the other. -/
theorem section83_constitutional_respect_does_not_entail_unity_duty :
    section83_titles_without_unity_duty.upholdsDefendsAndRespectsConstitution ∧
      ¬ section83_titles_without_unity_duty.promotesNationalUnityAndRepublic := by
  simp [section83_titles_without_unity_duty]

theorem section83_unity_duty_does_not_entail_constitutional_respect :
    section83_titles_without_constitutional_duty.promotesNationalUnityAndRepublic ∧
      ¬ section83_titles_without_constitutional_duty.upholdsDefendsAndRespectsConstitution := by
  simp [section83_titles_without_constitutional_duty]

/-- Section 83(1)(b) is decomposed into its three distinct verbs. The
"as the supreme law" qualification attaches to respect for the Constitution
and is preserved as an explicit predicate rather than an inferred outcome. -/
structure Section83ConstitutionalDuties where
  upholdsConstitution : Prop
  defendsConstitution : Prop
  respectsConstitutionAsSupremeLaw : Prop

def Section83ConstitutionalDuties.valid
    (d : Section83ConstitutionalDuties) : Prop :=
  d.upholdsConstitution ∧
  d.defendsConstitution ∧
  d.respectsConstitutionAsSupremeLaw

/-- Section 83(1)(c) separately requires promotion of national unity and
promotion of that which advances the Republic. -/
structure Section83UnityAndAdvancementDuties where
  promotesUnityOfNation : Prop
  promotesThatWhichAdvancesRepublic : Prop

def Section83UnityAndAdvancementDuties.valid
    (d : Section83UnityAndAdvancementDuties) : Prop :=
  d.promotesUnityOfNation ∧ d.promotesThatWhichAdvancesRepublic

/-- Integrated Section 83 role: the two constitutional titles and all five
affirmative duties are independent components. -/
structure Section83PresidentialRole where
  isHeadOfState : Prop
  isHeadOfNationalExecutive : Prop
  constitutionalDuties : Section83ConstitutionalDuties
  unityAndAdvancementDuties : Section83UnityAndAdvancementDuties

def Section83PresidentialRole.valid
    (p : Section83PresidentialRole) : Prop :=
  p.isHeadOfState ∧
  p.isHeadOfNationalExecutive ∧
  p.constitutionalDuties.valid ∧
  p.unityAndAdvancementDuties.valid

def section83_complete_presidential_role_witness :
    Section83PresidentialRole where
  isHeadOfState := True
  isHeadOfNationalExecutive := True
  constitutionalDuties :=
    { upholdsConstitution := True
      defendsConstitution := True
      respectsConstitutionAsSupremeLaw := True }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := True
      promotesThatWhichAdvancesRepublic := True }

theorem section83_complete_presidential_role_is_valid :
    section83_complete_presidential_role_witness.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_complete_presidential_role_witness]

def section83_omits_uphold_duty_countermodel :
    Section83PresidentialRole where
  isHeadOfState := True
  isHeadOfNationalExecutive := True
  constitutionalDuties :=
    { upholdsConstitution := False
      defendsConstitution := True
      respectsConstitutionAsSupremeLaw := True }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := True
      promotesThatWhichAdvancesRepublic := True }

theorem section83_uphold_duty_is_independent :
    ¬ section83_omits_uphold_duty_countermodel.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_omits_uphold_duty_countermodel]

def section83_omits_defend_duty_countermodel :
    Section83PresidentialRole where
  isHeadOfState := True
  isHeadOfNationalExecutive := True
  constitutionalDuties :=
    { upholdsConstitution := True
      defendsConstitution := False
      respectsConstitutionAsSupremeLaw := True }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := True
      promotesThatWhichAdvancesRepublic := True }

theorem section83_defend_duty_is_independent :
    ¬ section83_omits_defend_duty_countermodel.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_omits_defend_duty_countermodel]

def section83_omits_respect_duty_countermodel :
    Section83PresidentialRole where
  isHeadOfState := True
  isHeadOfNationalExecutive := True
  constitutionalDuties :=
    { upholdsConstitution := True
      defendsConstitution := True
      respectsConstitutionAsSupremeLaw := False }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := True
      promotesThatWhichAdvancesRepublic := True }

theorem section83_respect_as_supreme_law_is_independent :
    ¬ section83_omits_respect_duty_countermodel.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_omits_respect_duty_countermodel]

def section83_omits_unity_duty_countermodel :
    Section83PresidentialRole where
  isHeadOfState := True
  isHeadOfNationalExecutive := True
  constitutionalDuties :=
    { upholdsConstitution := True
      defendsConstitution := True
      respectsConstitutionAsSupremeLaw := True }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := False
      promotesThatWhichAdvancesRepublic := True }

theorem section83_promotion_of_unity_is_independent :
    ¬ section83_omits_unity_duty_countermodel.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_omits_unity_duty_countermodel]

def section83_omits_republic_advancement_duty_countermodel :
    Section83PresidentialRole where
  isHeadOfState := True
  isHeadOfNationalExecutive := True
  constitutionalDuties :=
    { upholdsConstitution := True
      defendsConstitution := True
      respectsConstitutionAsSupremeLaw := True }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := True
      promotesThatWhichAdvancesRepublic := False }

theorem section83_promotion_of_republic_advancement_is_independent :
    ¬ section83_omits_republic_advancement_duty_countermodel.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_omits_republic_advancement_duty_countermodel]

/-- EFF v Speaker (2016) held that the President's section 83(b) duty
includes compliance with binding Public Protector remedial action issued
under section 182(1)(c), read with the protection in section 181(3). This
bounded model does not encode the full remedial-action jurisdiction. -/
structure Section83PublicProtectorRemedialAction where
  remedialActionIsBinding : Prop
  remedialActionIssuedUnderSection182_1_c : Prop
  presidentCompliesWithRemedialAction : Prop

def Section83PublicProtectorRemedialAction.valid
    (a : Section83PublicProtectorRemedialAction) : Prop :=
  (a.remedialActionIsBinding ∧ a.remedialActionIssuedUnderSection182_1_c) →
    a.presidentCompliesWithRemedialAction

theorem section83_binding_public_protector_remedial_action_must_be_obeyed
    (a : Section83PublicProtectorRemedialAction)
    (h : a.valid)
    (hBinding : a.remedialActionIsBinding)
    (hIssued : a.remedialActionIssuedUnderSection182_1_c) :
    a.presidentCompliesWithRemedialAction :=
  h ⟨hBinding, hIssued⟩

def section83_invalid_noncompliance_with_binding_public_protector_action :
    Section83PublicProtectorRemedialAction where
  remedialActionIsBinding := True
  remedialActionIssuedUnderSection182_1_c := True
  presidentCompliesWithRemedialAction := False

theorem section83_noncompliance_with_binding_public_protector_action_is_invalid :
    ¬ section83_invalid_noncompliance_with_binding_public_protector_action.valid := by
  simp [Section83PublicProtectorRemedialAction.valid,
    section83_invalid_noncompliance_with_binding_public_protector_action]

/-- EFF v Speaker (2016), para 26, distinguishes the interpretive content
of section 83(c) from a universal checklist. Unity concerns conduct or
statements capable of bringing people together and healing past divisions;
advancement concerns conduct or statements with wide-ranging implications
for the Republic. The Court expressly left the trigger to case-specific
determination and did not lay down a general test. These are interpretive
guideposts, not cumulative jurisdictional elements for every presidential act. -/
structure Section83UnityAdvancementInterpretation where
  unityConcernsBringingPeopleTogetherAndHealingPastDivisions : Prop
  advancementConcernsWideRangingImplicationsForRepublic : Prop
  triggerRequiresCaseSpecificDetermination : Prop
  noGeneralTriggerTestLaidDown : Prop

def Section83UnityAdvancementInterpretation.recorded
    (i : Section83UnityAdvancementInterpretation) : Prop :=
  i.unityConcernsBringingPeopleTogetherAndHealingPastDivisions ∧
  i.advancementConcernsWideRangingImplicationsForRepublic ∧
  i.triggerRequiresCaseSpecificDetermination ∧
  i.noGeneralTriggerTestLaidDown

def section83_EFF_interpretive_guideposts :
    Section83UnityAdvancementInterpretation where
  unityConcernsBringingPeopleTogetherAndHealingPastDivisions := True
  advancementConcernsWideRangingImplicationsForRepublic := True
  triggerRequiresCaseSpecificDetermination := True
  noGeneralTriggerTestLaidDown := True

theorem section83_EFF_interpretive_guideposts_are_recorded :
    section83_EFF_interpretive_guideposts.recorded := by
  simp [Section83UnityAdvancementInterpretation.recorded,
    section83_EFF_interpretive_guideposts]

theorem section83_c_trigger_is_case_specific :
    section83_EFF_interpretive_guideposts.triggerRequiresCaseSpecificDetermination :=
  section83_EFF_interpretive_guideposts_are_recorded.2.2.1

theorem section83_c_has_no_general_trigger_test :
    section83_EFF_interpretive_guideposts.noGeneralTriggerTestLaidDown :=
  section83_EFF_interpretive_guideposts_are_recorded.2.2.2



/-- The detailed Section 83 role projects exactly to the earlier office
abstraction. This prevents the aggregate duties in PresidentialOffice from
drifting away from the five independently modelled duties. -/
def Section83PresidentialRole.asPresidentialOffice
    (p : Section83PresidentialRole) : PresidentialOffice where
  headOfState := p.isHeadOfState
  headOfNationalExecutive := p.isHeadOfNationalExecutive
  upholdsDefendsAndRespectsConstitution := p.constitutionalDuties.valid
  promotesNationalUnityAndRepublic := p.unityAndAdvancementDuties.valid

theorem section83_integrated_role_matches_office_compliance
    (p : Section83PresidentialRole) :
    p.asPresidentialOffice.compliant ↔ p.valid := by
  rfl

theorem section83_office_projection_exposes_all_seven_components
    (p : Section83PresidentialRole) (h : p.asPresidentialOffice.compliant) :
    p.isHeadOfState ∧
    p.isHeadOfNationalExecutive ∧
    p.constitutionalDuties.upholdsConstitution ∧
    p.constitutionalDuties.defendsConstitution ∧
    p.constitutionalDuties.respectsConstitutionAsSupremeLaw ∧
    p.unityAndAdvancementDuties.promotesUnityOfNation ∧
    p.unityAndAdvancementDuties.promotesThatWhichAdvancesRepublic := by
  have hValid : p.valid :=
    (section83_integrated_role_matches_office_compliance p).mp h
  rcases hValid with ⟨hState, hExecutive, hConstitution, hUnity⟩
  exact ⟨hState, hExecutive, hConstitution.1, hConstitution.2.1,
    hConstitution.2.2, hUnity.1, hUnity.2⟩

theorem section83_complete_role_is_valid_in_office_projection :
    section83_complete_presidential_role_witness.asPresidentialOffice.compliant :=
  (section83_integrated_role_matches_office_compliance
    section83_complete_presidential_role_witness).2
    section83_complete_presidential_role_is_valid

def section83_omits_head_of_state_countermodel :
    Section83PresidentialRole where
  isHeadOfState := False
  isHeadOfNationalExecutive := True
  constitutionalDuties :=
    { upholdsConstitution := True
      defendsConstitution := True
      respectsConstitutionAsSupremeLaw := True }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := True
      promotesThatWhichAdvancesRepublic := True }

theorem section83_head_of_state_is_independent :
    ¬ section83_omits_head_of_state_countermodel.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_omits_head_of_state_countermodel]

def section83_omits_head_of_national_executive_countermodel :
    Section83PresidentialRole where
  isHeadOfState := True
  isHeadOfNationalExecutive := False
  constitutionalDuties :=
    { upholdsConstitution := True
      defendsConstitution := True
      respectsConstitutionAsSupremeLaw := True }
  unityAndAdvancementDuties :=
    { promotesUnityOfNation := True
      promotesThatWhichAdvancesRepublic := True }

theorem section83_head_of_national_executive_is_independent :
    ¬ section83_omits_head_of_national_executive_countermodel.valid := by
  simp [Section83PresidentialRole.valid,
    Section83ConstitutionalDuties.valid,
    Section83UnityAndAdvancementDuties.valid,
    section83_omits_head_of_national_executive_countermodel]

theorem section83_all_seven_component_countermodels_reject_role :
    ¬ section83_omits_head_of_state_countermodel.valid ∧
    ¬ section83_omits_head_of_national_executive_countermodel.valid ∧
    ¬ section83_omits_uphold_duty_countermodel.valid ∧
    ¬ section83_omits_defend_duty_countermodel.valid ∧
    ¬ section83_omits_respect_duty_countermodel.valid ∧
    ¬ section83_omits_unity_duty_countermodel.valid ∧
    ¬ section83_omits_republic_advancement_duty_countermodel.valid :=
  ⟨section83_head_of_state_is_independent,
    section83_head_of_national_executive_is_independent,
    section83_uphold_duty_is_independent,
    section83_defend_duty_is_independent,
    section83_respect_as_supreme_law_is_independent,
    section83_promotion_of_unity_is_independent,
    section83_promotion_of_republic_advancement_is_independent⟩

/-- Section 84(2): all eleven listed presidential responsibility classes are
retained as a finite enumeration. -/
theorem section84_enumerated_functions_are_eleven :
    section84EnumeratedFunctions.length = 11 := by rfl

/-- Section 84(1): every represented presidential function must be
entrusted by the Constitution or legislation; the enumeration does not
create a free-standing source of presidential power. -/
theorem section84_function_requires_constitutional_or_legislative_source
    (p : PresidentialPowers) (h : p.valid) :
    p.powersEntrustedByConstitutionOrLegislation := h.1

/-- Section 84(2)(g): the referendum power is available only under an Act
of Parliament. -/
theorem section84_referendum_requires_act
    (p : PresidentialPowers) (h : p.valid)
    (hReferendum : p.function = .callReferendumUnderAct) :
    p.statutoryReferendumAuthorisedByAct := by
  simp only [PresidentialPowers.valid, hReferendum] at h
  exact h.2

/-- Section 84(2)(e): appointments under this listed responsibility must
be distinct from appointments made as head of the national executive. -/
theorem section84_other_appointments_are_outside_executive_head_role
    (p : PresidentialPowers) (h : p.valid)
    (hAppointment : p.function =
      .makeConstitutionalOrStatutoryAppointmentsOutsideExecutiveHeadRole) :
    p.appointmentIsOutsideHeadOfNationalExecutiveRole := by
  simp only [PresidentialPowers.valid, hAppointment] at h
  exact h.2

/-- A referendum without authorisation by an Act does not satisfy the
section 84 presidential-power model. -/
def section84_referendum_without_act : PresidentialPowers where
  powersEntrustedByConstitutionOrLegislation := True
  function := .callReferendumUnderAct
  statutoryReferendumAuthorisedByAct := False
  appointmentIsOutsideHeadOfNationalExecutiveRole := True

theorem section84_referendum_without_act_is_invalid :
    ¬ section84_referendum_without_act.valid := by
  simp [PresidentialPowers.valid, section84_referendum_without_act]

/-- An appointment assigned to the President in the capacity of head of
the national executive is not the separate appointment class in
section 84(2)(e). -/
def section84_other_appointment_in_executive_head_capacity :
    PresidentialPowers where
  powersEntrustedByConstitutionOrLegislation := True
  function := .makeConstitutionalOrStatutoryAppointmentsOutsideExecutiveHeadRole
  statutoryReferendumAuthorisedByAct := True
  appointmentIsOutsideHeadOfNationalExecutiveRole := False

theorem section84_other_appointment_in_executive_head_capacity_is_invalid :
    ¬ section84_other_appointment_in_executive_head_capacity.valid := by
  simp [PresidentialPowers.valid,
    section84_other_appointment_in_executive_head_capacity]



/-- Every enumerated subsection (2) responsibility is also represented in
the broader subsection (1) source-backed power universe. -/
theorem section84_enumerated_responsibility_projects_to_general_power
    (p : PresidentialPowers) (h : p.valid) :
    p.asSection84GeneralPower.valid ∧
    p.asSection84GeneralPower.enumeratedResponsibility = some p.function := by
  exact ⟨Or.inl h.1, rfl⟩

/-- An unlisted power may be necessary for Head-of-State functions without
being a subsection (2) enumerated responsibility. -/
def section84_unlisted_head_of_state_necessary_power_witness :
    Section84GeneralPower where
  powersEntrustedByConstitutionOrLegislation := False
  functionAssignedByConstitutionOrLegislation := True
  reasonablyNecessaryForAssignedFunction := some true
  necessaryForHeadOfStateFunctions := some true
  necessaryForHeadOfNationalExecutiveFunctions := some false
  enumeratedResponsibility := none

/-- An unlisted power may instead be necessary for head-of-national-executive
functions. The two capacity assessments are not collapsed. -/
def section84_unlisted_head_of_national_executive_necessary_power_witness :
    Section84GeneralPower where
  powersEntrustedByConstitutionOrLegislation := False
  functionAssignedByConstitutionOrLegislation := True
  reasonablyNecessaryForAssignedFunction := some true
  necessaryForHeadOfStateFunctions := some false
  necessaryForHeadOfNationalExecutiveFunctions := some true
  enumeratedResponsibility := none

theorem section84_unlisted_necessary_power_witnesses_are_valid :
    section84_unlisted_head_of_state_necessary_power_witness.valid ∧
    section84_unlisted_head_of_national_executive_necessary_power_witness.valid ∧
    section84_unlisted_head_of_state_necessary_power_witness.enumeratedResponsibility = none ∧
    section84_unlisted_head_of_national_executive_necessary_power_witness.enumeratedResponsibility = none := by
  simp [Section84GeneralPower.valid,
    section84_unlisted_head_of_state_necessary_power_witness,
    section84_unlisted_head_of_national_executive_necessary_power_witness]

theorem section84_necessity_assessments_separate_both_capacities :
    section84_unlisted_head_of_state_necessary_power_witness.necessaryForHeadOfStateFunctions = some true ∧
    section84_unlisted_head_of_state_necessary_power_witness.necessaryForHeadOfNationalExecutiveFunctions = some false ∧
    section84_unlisted_head_of_national_executive_necessary_power_witness.necessaryForHeadOfStateFunctions = some false ∧
    section84_unlisted_head_of_national_executive_necessary_power_witness.necessaryForHeadOfNationalExecutiveFunctions = some true := by
  simp [section84_unlisted_head_of_state_necessary_power_witness,
    section84_unlisted_head_of_national_executive_necessary_power_witness]

/-- Subsection (2)'s eleven responsibilities do not exhaust subsection (1)'s
broader source-backed power universe. -/
theorem section84_subsection2_is_not_exhaustive_of_subsection1_powers :
    ∃ p : Section84GeneralPower, p.valid ∧ p.enumeratedResponsibility = none :=
  ⟨section84_unlisted_head_of_state_necessary_power_witness,
    by simp [Section84GeneralPower.valid,
      section84_unlisted_head_of_state_necessary_power_witness], rfl⟩

/-- Necessity for either presidential capacity does not create an
unentrusted power independently of the constitutional/statutory source. -/
def section84_necessity_without_source_countermodel :
    Section84GeneralPower where
  powersEntrustedByConstitutionOrLegislation := False
  functionAssignedByConstitutionOrLegislation := False
  reasonablyNecessaryForAssignedFunction := some true
  necessaryForHeadOfStateFunctions := some true
  necessaryForHeadOfNationalExecutiveFunctions := some true
  enumeratedResponsibility := none

theorem section84_necessity_alone_does_not_create_presidential_power :
    ¬ section84_necessity_without_source_countermodel.valid := by
  simp [Section84GeneralPower.valid,
    section84_necessity_without_source_countermodel]

/-- An auxiliary Section 84(1) power cannot be justified by necessity
alone: it must fulfil a function assigned by the Constitution or legislation
and be reasonably necessary to fulfil that function. -/
def section84_assigned_but_not_reasonably_necessary_countermodel :
    Section84GeneralPower where
  powersEntrustedByConstitutionOrLegislation := False
  functionAssignedByConstitutionOrLegislation := True
  reasonablyNecessaryForAssignedFunction := some false
  necessaryForHeadOfStateFunctions := some true
  necessaryForHeadOfNationalExecutiveFunctions := some false
  enumeratedResponsibility := none

theorem section84_assigned_but_not_reasonably_necessary_is_invalid :
    ¬ section84_assigned_but_not_reasonably_necessary_countermodel.valid := by
  simp [Section84GeneralPower.valid,
    section84_assigned_but_not_reasonably_necessary_countermodel]

theorem section84_auxiliary_power_requires_reasonable_necessity
    (p : Section84GeneralPower)
    (hNoExplicitSource : ¬ p.powersEntrustedByConstitutionOrLegislation)
    (hValid : p.valid) :
    p.functionAssignedByConstitutionOrLegislation ∧
      p.reasonablyNecessaryForAssignedFunction = some true := by
  rcases hValid with hSource | hAuxiliary
  · exact False.elim (hNoExplicitSource hSource)
  · exact hAuxiliary

theorem section84_general_power_requires_explicit_or_reasonable_auxiliary_source
    (p : Section84GeneralPower) (h : p.valid) :
    p.powersEntrustedByConstitutionOrLegislation ∨
      (p.functionAssignedByConstitutionOrLegislation ∧
        p.reasonablyNecessaryForAssignedFunction = some true) := h

/-- Chonco [2009] ZACC 25 distinguishes the President-alone Head-of-State
functions under Section 84 from the collective presidential-and-Cabinet
functions under Section 85. -/
inductive ExecutiveFunctionaryMode where
  | presidentAlone
  | presidentAndCabinet
  deriving DecidableEq, Repr

def section84FunctionaryMode : ExecutiveFunctionaryMode := .presidentAlone
def section85FunctionaryMode : ExecutiveFunctionaryMode := .presidentAndCabinet

theorem section84_functionary_mode_is_president_alone :
    section84FunctionaryMode = .presidentAlone := rfl

theorem section85_functionary_mode_is_collective :
    section85FunctionaryMode = .presidentAndCabinet := rfl

theorem section84_and_section85_functionary_modes_are_distinct :
    section84FunctionaryMode ≠ section85FunctionaryMode := by
  decide

/-- Chonco's bounded Section 84(2)(j) pardon doctrine: no right to a pardon
outcome, but a right to a rational, good-faith, lawful, diligent and timely
decision. Preparatory assistance remains auxiliary to the President, advice
is non-binding and may be bypassed, and responsibility remains with the
President. -/
structure Section84PardonDecisionDoctrine where
  noRightToPardonOutcome : Prop
  rightToDecision : Prop
  finalDecisionReservedToPresident : Prop
  decisionRational : Prop
  decisionInGoodFaith : Prop
  decisionCompliesWithLegality : Prop
  decisionDiligent : Prop
  decisionWithoutDelay : Prop
  preparatoryStepsAreAuxiliaryToPresident : Prop
  preparatoryStepsAreNotSeparateSection85CollectiveFunction : Prop
  recommendationIsNonBinding : Prop
  finalDecisionMayBypassOrDisregardRecommendation : Prop
  presidentRetainsAllPowersAndObligations : Prop

def Section84PardonDecisionDoctrine.valid
    (p : Section84PardonDecisionDoctrine) : Prop :=
  p.noRightToPardonOutcome ∧ p.rightToDecision ∧
  p.finalDecisionReservedToPresident ∧ p.decisionRational ∧
  p.decisionInGoodFaith ∧ p.decisionCompliesWithLegality ∧
  p.decisionDiligent ∧ p.decisionWithoutDelay ∧
  p.preparatoryStepsAreAuxiliaryToPresident ∧
  p.preparatoryStepsAreNotSeparateSection85CollectiveFunction ∧
  p.recommendationIsNonBinding ∧
  p.finalDecisionMayBypassOrDisregardRecommendation ∧
  p.presidentRetainsAllPowersAndObligations

def section84_chonco_pardon_doctrine_witness :
    Section84PardonDecisionDoctrine where
  noRightToPardonOutcome := True
  rightToDecision := True
  finalDecisionReservedToPresident := True
  decisionRational := True
  decisionInGoodFaith := True
  decisionCompliesWithLegality := True
  decisionDiligent := True
  decisionWithoutDelay := True
  preparatoryStepsAreAuxiliaryToPresident := True
  preparatoryStepsAreNotSeparateSection85CollectiveFunction := True
  recommendationIsNonBinding := True
  finalDecisionMayBypassOrDisregardRecommendation := True
  presidentRetainsAllPowersAndObligations := True

theorem section84_chonco_pardon_doctrine_is_valid :
    section84_chonco_pardon_doctrine_witness.valid := by
  simp [Section84PardonDecisionDoctrine.valid,
    section84_chonco_pardon_doctrine_witness]

theorem section84_pardon_application_right_to_decision_not_outcome :
    section84_chonco_pardon_doctrine_witness.rightToDecision ∧
    section84_chonco_pardon_doctrine_witness.noRightToPardonOutcome := by
  simp [section84_chonco_pardon_doctrine_witness]

theorem section84_pardon_decision_is_presidential_and_responsibility_retained :
    section84_chonco_pardon_doctrine_witness.finalDecisionReservedToPresident ∧
    section84_chonco_pardon_doctrine_witness.presidentRetainsAllPowersAndObligations := by
  simp [section84_chonco_pardon_doctrine_witness]

theorem section84_pardon_decision_requires_rationality_good_faith_legality_diligence_and_no_delay :
    section84_chonco_pardon_doctrine_witness.decisionRational ∧
    section84_chonco_pardon_doctrine_witness.decisionInGoodFaith ∧
    section84_chonco_pardon_doctrine_witness.decisionCompliesWithLegality ∧
    section84_chonco_pardon_doctrine_witness.decisionDiligent ∧
    section84_chonco_pardon_doctrine_witness.decisionWithoutDelay := by
  simp [section84_chonco_pardon_doctrine_witness]

theorem section84_pardon_preparatory_steps_are_auxiliary_not_collective :
    section84_chonco_pardon_doctrine_witness.preparatoryStepsAreAuxiliaryToPresident ∧
    section84_chonco_pardon_doctrine_witness.preparatoryStepsAreNotSeparateSection85CollectiveFunction := by
  simp [section84_chonco_pardon_doctrine_witness]

theorem section84_pardon_recommendation_is_nonbinding_and_bypassable :
    section84_chonco_pardon_doctrine_witness.recommendationIsNonBinding ∧
    section84_chonco_pardon_doctrine_witness.finalDecisionMayBypassOrDisregardRecommendation := by
  simp [section84_chonco_pardon_doctrine_witness]

/-- Section 85: executive authority is vested in the President and exercised
together with the other Cabinet members. -/
theorem section85_authority_is_vested_in_president
    (a : NationalExecutiveAuthority) (h : a.valid) :
    a.authorityVestedInPresident ∧ a.exercisedWithOtherCabinetMembers :=
  ⟨h.1, h.2.1⟩

/-- Section 85(2)(a): absent a constitutional or statutory exception,
national legislation must be implemented by the President together with
the other Cabinet members. -/
theorem section85_default_implementation_duty
    (a : NationalExecutiveAuthority) (h : a.valid)
    (hNoConstitutionalException :
      ¬ a.constitutionProvidesOtherwiseForLegislationImplementation)
    (hNoStatutoryException :
      ¬ a.actProvidesOtherwiseForLegislationImplementation) :
    a.nationalLegislationImplementation :=
  h.2.2.1 (by
    intro hException
    rcases hException with hConstitution | hAct
    · exact hNoConstitutionalException hConstitution
    · exact hNoStatutoryException hAct)

/-- The section 85(2)(a) exception is local to implementation of national
legislation. It does not disapply the other four executive functions or
the vesting/exercise-with-Cabinet requirements. -/
theorem section85_exception_preserves_other_executive_functions
    (a : NationalExecutiveAuthority) (h : a.valid) :
    a.authorityVestedInPresident ∧
    a.exercisedWithOtherCabinetMembers ∧
    a.policyDevelopmentAndImplementation ∧
    a.departmentalCoordination ∧
    a.preparationAndInitiationOfLegislation ∧
    (a.otherConstitutionalOrStatutoryExecutiveFunction →
      a.otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation) := by
  rcases h with ⟨hVested, hTogether, _hImplementation, hPolicy,
    hCoordination, hPreparation, hOtherSource⟩
  exact ⟨hVested, hTogether, hPolicy, hCoordination, hPreparation,
    hOtherSource⟩

/-- A constitutional exception may displace the default implementation
duty without displacing the President's other section 85 functions. -/
def section85_constitutional_implementation_exception :
    NationalExecutiveAuthority where
  authorityVestedInPresident := True
  exercisedWithOtherCabinetMembers := True
  constitutionProvidesOtherwiseForLegislationImplementation := True
  actProvidesOtherwiseForLegislationImplementation := False
  nationalLegislationImplementation := False
  policyDevelopmentAndImplementation := True
  departmentalCoordination := True
  preparationAndInitiationOfLegislation := True
  otherConstitutionalOrStatutoryExecutiveFunction := True
  otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation := True

theorem section85_constitutional_exception_is_valid :
    section85_constitutional_implementation_exception.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_constitutional_implementation_exception]

/-- An Act may independently provide otherwise for implementation; this
is distinct from a constitutional exception. -/
def section85_statutory_implementation_exception :
    NationalExecutiveAuthority where
  authorityVestedInPresident := True
  exercisedWithOtherCabinetMembers := True
  constitutionProvidesOtherwiseForLegislationImplementation := False
  actProvidesOtherwiseForLegislationImplementation := True
  nationalLegislationImplementation := False
  policyDevelopmentAndImplementation := True
  departmentalCoordination := True
  preparationAndInitiationOfLegislation := True
  otherConstitutionalOrStatutoryExecutiveFunction := True
  otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation := True

theorem section85_statutory_exception_is_valid :
    section85_statutory_implementation_exception.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_statutory_implementation_exception]

/-- Without either constitutional or statutory exception, omission of the
default implementation function makes the authority record invalid. -/
def section85_no_exception_no_implementation : NationalExecutiveAuthority where
  authorityVestedInPresident := True
  exercisedWithOtherCabinetMembers := True
  constitutionProvidesOtherwiseForLegislationImplementation := False
  actProvidesOtherwiseForLegislationImplementation := False
  nationalLegislationImplementation := False
  policyDevelopmentAndImplementation := True
  departmentalCoordination := True
  preparationAndInitiationOfLegislation := True
  otherConstitutionalOrStatutoryExecutiveFunction := True
  otherExecutiveFunctionProvidedByConstitutionOrNationalLegislation := True

theorem section85_no_exception_no_implementation_is_invalid :
    ¬ section85_no_exception_no_implementation.valid := by
  simp [NationalExecutiveAuthority.valid,
    section85_no_exception_no_implementation]

/-- Section 86(3): a vacancy election must occur within thirty days. -/
theorem section86_vacancy_election_within_thirty_days
    (e : PresidentialElection) (h : e.valid)
    (hVacancy : e.fillsPresidentialVacancy) :
    e.vacancyElectionWithinDays ≤ 30 := h.2.2.2.1 hVacancy

/-- Section 86(1): an ordinary election is valid at the first sitting
after the National Assembly's election; a vacancy election is a separate
constitutional occasion and need not be the Assembly's first sitting. -/
theorem section86_election_occurs_on_authorised_occasion
    (e : PresidentialElection) (h : e.valid) :
    e.electionAtFirstSittingAfterAssemblyElection ∨
      e.fillsPresidentialVacancy := h.2.2.1

/-- Section 86(2): the Chief Justice may preside personally, or another
judge may preside only when designated by the Chief Justice. -/
theorem section86_presiding_judge_is_authorised
    (e : PresidentialElection) (h : e.valid) :
    e.chiefJusticePresides ∨
      (e.anotherJudgePresides ∧ e.anotherJudgeDesignatedByChiefJustice) :=
  h.2.2.2.2.1

/-- Section 86's Schedule 3 cross-reference is bound to the
National Assembly presidential election, with both the process and the
Chief Justice's prescribed rules required to be valid. -/
theorem section86_schedule3_process_is_bound_and_valid
    (e : PresidentialElection) (h : e.valid) :
    e.schedule3Process.coveredElection = .nationalAssemblyPresident ∧
    e.schedule3Process.valid ∧ e.schedule3Rules.valid :=
  ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1⟩

/-- A vacancy election within the 30-day period is valid independently of
whether it is the Assembly's first sitting. -/
def section86_vacancy_election_within_deadline : PresidentialElection where
  electedByNationalAssembly := True
  electedFromAmongAssemblyMembers := True
  electionAtFirstSittingAfterAssemblyElection := False
  fillsPresidentialVacancy := True
  vacancyElectionWithinDays := 30
  chiefJusticePresides := True
  anotherJudgePresides := False
  anotherJudgeDesignatedByChiefJustice := False
  schedule3Process := section86_schedule3_presidential_single_candidate_process
  schedule3Rules := section86_schedule3_presidential_rules
  candidateIsWomanOrMan := True
  vacancyElectionTimeAndDateDeterminedByChiefJustice := True

theorem section86_vacancy_election_within_deadline_is_valid :
    section86_vacancy_election_within_deadline.valid := by
  simp [PresidentialElection.valid,
    section86_vacancy_election_within_deadline,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]

/-- An election that is neither at the first sitting nor to fill a vacancy
has no section 86(1) occasion. -/
def section86_election_without_authorised_occasion : PresidentialElection where
  electedByNationalAssembly := True
  electedFromAmongAssemblyMembers := True
  electionAtFirstSittingAfterAssemblyElection := False
  fillsPresidentialVacancy := False
  vacancyElectionWithinDays := 0
  chiefJusticePresides := True
  anotherJudgePresides := False
  anotherJudgeDesignatedByChiefJustice := False
  schedule3Process := section86_schedule3_presidential_single_candidate_process
  schedule3Rules := section86_schedule3_presidential_rules
  candidateIsWomanOrMan := True
  vacancyElectionTimeAndDateDeterminedByChiefJustice := False

theorem section86_election_without_authorised_occasion_is_invalid :
    ¬ section86_election_without_authorised_occasion.valid := by
  simp [PresidentialElection.valid,
    section86_election_without_authorised_occasion,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]

/-- Another judge's participation without designation by the Chief Justice
does not satisfy section 86(2). -/
def section86_undesignated_judge_presides : PresidentialElection where
  electedByNationalAssembly := True
  electedFromAmongAssemblyMembers := True
  electionAtFirstSittingAfterAssemblyElection := True
  fillsPresidentialVacancy := False
  vacancyElectionWithinDays := 0
  chiefJusticePresides := False
  anotherJudgePresides := True
  anotherJudgeDesignatedByChiefJustice := False
  schedule3Process := section86_schedule3_presidential_single_candidate_process
  schedule3Rules := section86_schedule3_presidential_rules
  candidateIsWomanOrMan := True
  vacancyElectionTimeAndDateDeterminedByChiefJustice := False

theorem section86_undesignated_judge_presides_is_invalid :
    ¬ section86_undesignated_judge_presides.valid := by
  simp [PresidentialElection.valid,
    section86_undesignated_judge_presides,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]

/-- Schedule 3 Part A remains a separate mandatory procedural condition;
meeting the actor and timing requirements does not waive it. -/
def section86_election_without_schedule3_procedure : PresidentialElection where
  electedByNationalAssembly := True
  electedFromAmongAssemblyMembers := True
  electionAtFirstSittingAfterAssemblyElection := True
  fillsPresidentialVacancy := False
  vacancyElectionWithinDays := 0
  chiefJusticePresides := True
  anotherJudgePresides := False
  anotherJudgeDesignatedByChiefJustice := False
  schedule3Process := section86_schedule3_missing_nomination_call_process
  schedule3Rules := section86_schedule3_presidential_rules
  candidateIsWomanOrMan := True
  vacancyElectionTimeAndDateDeterminedByChiefJustice := False

theorem section86_election_without_schedule3_procedure_is_invalid :
    ¬ section86_election_without_schedule3_procedure.valid := by
  intro h
  exact section86_schedule3_missing_nomination_call_process_is_invalid
    (h.2.2.2.2.2.2.1)

/-- A vacancy election after the 30-day maximum is invalid even when
all other election conditions are satisfied. -/
def section86_vacancy_election_after_deadline : PresidentialElection where
  electedByNationalAssembly := True
  electedFromAmongAssemblyMembers := True
  electionAtFirstSittingAfterAssemblyElection := False
  fillsPresidentialVacancy := True
  vacancyElectionWithinDays := 31
  chiefJusticePresides := True
  anotherJudgePresides := False
  anotherJudgeDesignatedByChiefJustice := False
  schedule3Process := section86_schedule3_presidential_single_candidate_process
  schedule3Rules := section86_schedule3_presidential_rules
  candidateIsWomanOrMan := True
  vacancyElectionTimeAndDateDeterminedByChiefJustice := True

theorem section86_vacancy_election_after_deadline_is_invalid :
    ¬ section86_vacancy_election_after_deadline.valid := by
  simp [PresidentialElection.valid,
    section86_vacancy_election_after_deadline,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]

/-- A person who is not a member of the National Assembly cannot be
elected President under section 86(1). -/
def section86_non_member_elected : PresidentialElection where
  electedByNationalAssembly := True
  electedFromAmongAssemblyMembers := False
  electionAtFirstSittingAfterAssemblyElection := True
  fillsPresidentialVacancy := False
  vacancyElectionWithinDays := 0
  chiefJusticePresides := True
  anotherJudgePresides := False
  anotherJudgeDesignatedByChiefJustice := False
  schedule3Process := section86_schedule3_presidential_single_candidate_process
  schedule3Rules := section86_schedule3_presidential_rules
  candidateIsWomanOrMan := True
  vacancyElectionTimeAndDateDeterminedByChiefJustice := False

theorem section86_non_member_elected_is_invalid :
    ¬ section86_non_member_elected.valid := by
  simp [PresidentialElection.valid, section86_non_member_elected,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]


/-- Section 86(1): the elected candidate must be a woman or a man
from among the National Assembly's members. -/
theorem section86_candidate_source_category_is_required
    (e : PresidentialElection) (h : e.valid) :
    e.candidateIsWomanOrMan := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hCandidate, _⟩
  exact hCandidate

/-- Section 86(3): the Chief Justice determines the time and date of a
vacancy election, in addition to the separate thirty-day maximum. -/
theorem section86_vacancy_time_and_date_are_chief_justice_determined
    (e : PresidentialElection) (h : e.valid)
    (hVacancy : e.fillsPresidentialVacancy) :
    e.vacancyElectionTimeAndDateDeterminedByChiefJustice := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hDetermined⟩
  exact hDetermined hVacancy

/-- Countermodel: a candidate outside the source's stated woman-or-man
category does not satisfy section 86(1). -/
def section86_candidate_outside_source_category :
    PresidentialElection :=
  { section86_vacancy_election_within_deadline with
    candidateIsWomanOrMan := False }

theorem section86_candidate_outside_source_category_is_invalid :
    ¬ section86_candidate_outside_source_category.valid := by
  simp [PresidentialElection.valid,
    section86_candidate_outside_source_category,
    section86_vacancy_election_within_deadline,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]

/-- Countermodel: a vacancy election within thirty days is still invalid
if the Chief Justice did not determine its time and date. -/
def section86_vacancy_time_not_determined_by_chief_justice :
    PresidentialElection :=
  { section86_vacancy_election_within_deadline with
    vacancyElectionTimeAndDateDeterminedByChiefJustice := False }

theorem section86_vacancy_time_not_determined_is_invalid :
    ¬ section86_vacancy_time_not_determined_by_chief_justice.valid := by
  simp [PresidentialElection.valid,
    section86_vacancy_time_not_determined_by_chief_justice,
    section86_vacancy_election_within_deadline,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]


/-- Positive ordinary-election witness: an election at the first sitting
does not trigger the vacancy-only Chief Justice scheduling condition. -/
def section86_first_sitting_election_witness : PresidentialElection where
  electedByNationalAssembly := True
  electedFromAmongAssemblyMembers := True
  electionAtFirstSittingAfterAssemblyElection := True
  fillsPresidentialVacancy := False
  vacancyElectionWithinDays := 0
  chiefJusticePresides := True
  anotherJudgePresides := False
  anotherJudgeDesignatedByChiefJustice := False
  schedule3Process := section86_schedule3_presidential_single_candidate_process
  schedule3Rules := section86_schedule3_presidential_rules
  candidateIsWomanOrMan := True
  vacancyElectionTimeAndDateDeterminedByChiefJustice := False

theorem section86_first_sitting_election_is_valid :
    section86_first_sitting_election_witness.valid := by
  simp [PresidentialElection.valid,
    section86_first_sitting_election_witness,
    section86_schedule3_presidential_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]

/-- A contested election at the Assembly's first sitting also satisfies the
Section 86 requirements, using the contested Schedule 3 Part A branch. -/
def section86_first_sitting_contested_election_witness :
    PresidentialElection :=
  { section86_first_sitting_election_witness with
    schedule3Process := section86_schedule3_presidential_contested_process }

theorem section86_first_sitting_contested_election_witness_is_valid :
    section86_first_sitting_contested_election_witness.valid := by
  simp [PresidentialElection.valid,
    section86_first_sitting_contested_election_witness,
    section86_first_sitting_election_witness,
    section86_schedule3_presidential_contested_process_is_valid,
    section86_schedule3_presidential_rules_are_valid]

/-- Section 87: assumption of office is required within five days and
requires the prescribed President oath/affirmation. -/
theorem section87_assumption_within_five_days
    (a : PresidentialAssumptionOfOffice) (h : a.valid) :
    a.daysAfterElection ≤ 5 := h.2.1

theorem section87_assumption_requires_prescribed_presidential_oath
    (a : PresidentialAssumptionOfOffice) (h : a.valid) :
    a.schedule2Oath.officeholder = .president ∧ a.schedule2Oath.valid :=
  ⟨h.2.2.1, h.2.2.2⟩

theorem section87_elected_president_ceases_assembly_membership
    (a : PresidentialAssumptionOfOffice) (h : a.valid) :
    a.ceasesToBeAssemblyMember := h.1

theorem section87_schedule2_oath_precedes_assumption
    (a : PresidentialAssumptionOfOffice) (h : a.valid) :
    a.schedule2Oath.takenBeforeAssumption := h.2.2.2.1

theorem section87_schedule2_oath_has_authorised_administrator
    (a : PresidentialAssumptionOfOffice) (h : a.valid) :
    a.schedule2Oath.administeredByChiefJusticeOrDesignatedJudge :=
  h.2.2.2.2.1

/-- Under Schedule 2 item 1, the “So help me God” clause belongs to the
oath mode and is not imposed on the solemn-affirmation mode. -/
theorem schedule2_oath_mode_requires_so_help_me_god
    (o : Schedule2PresidentOath) (h : o.valid)
    (hOath : o.mode = .oath) :
    o.soHelpMeGodWhenOath := by
  rcases h.2 with ⟨_, _, _, _, _, _, _, _, hOathClause⟩
  exact hOathClause hOath

/-- A fully specified example of a section 87 presidential oath. -/
def section87_valid_presidential_oath : Schedule2PresidentOath where
  officeholder := .president
  mode := .oath
  takenBeforeAssumption := True
  administeredByChiefJusticeOrDesignatedJudge := True
  faithfulToRepublic := True
  obeyObserveUpholdMaintainConstitutionAndOtherLaw := True
  promoteAllThatAdvancesRepublicAndOpposeHarm := True
  beTrueAndFaithfulCounsellor := True
  dischargeDutiesWithStrengthTalentKnowledgeAbilityAndConscience := True
  doJusticeToAll := True
  devoteToWellbeingOfRepublicAndAllItsPeople := True
  soHelpMeGodWhenOath := True

theorem section87_valid_presidential_oath_is_valid :
    section87_valid_presidential_oath.valid := by
  simp [Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]


/-- Positive Schedule 2 solemn-affirmation witness. Unlike the oath
mode, solemn affirmation does not carry the “So help me God” clause. -/
def section87_valid_presidential_affirmation : Schedule2PresidentOath where
  officeholder := .president
  mode := .solemnAffirmation
  takenBeforeAssumption := True
  administeredByChiefJusticeOrDesignatedJudge := True
  faithfulToRepublic := True
  obeyObserveUpholdMaintainConstitutionAndOtherLaw := True
  promoteAllThatAdvancesRepublicAndOpposeHarm := True
  beTrueAndFaithfulCounsellor := True
  dischargeDutiesWithStrengthTalentKnowledgeAbilityAndConscience := True
  doJusticeToAll := True
  devoteToWellbeingOfRepublicAndAllItsPeople := True
  soHelpMeGodWhenOath := False

theorem section87_valid_presidential_affirmation_is_valid :
    section87_valid_presidential_affirmation.valid := by
  simp [Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_affirmation]

/-- The President may assume office through a valid solemn affirmation
within the five-day period, without the oath-only closing clause. -/
def section87_valid_affirmation_assumption :
    PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := True
  daysAfterElection := 5
  schedule2Oath := section87_valid_presidential_affirmation

theorem section87_valid_affirmation_assumption_is_valid :
    section87_valid_affirmation_assumption.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_valid_affirmation_assumption,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_affirmation]

def section87_valid_assumption : PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := True
  daysAfterElection := 5
  schedule2Oath := section87_valid_presidential_oath

theorem section87_valid_assumption_is_valid :
    section87_valid_assumption.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_valid_assumption,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]

/-- Assumption on day six exceeds the constitutional five-day limit. -/
def section87_late_assumption : PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := True
  daysAfterElection := 6
  schedule2Oath := section87_valid_presidential_oath

theorem section87_late_assumption_is_invalid :
    ¬ section87_late_assumption.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_late_assumption,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]

/-- The elected President must cease to be a member of the Assembly. -/
def section87_assumption_without_ceasing_assembly_membership :
    PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := False
  daysAfterElection := 1
  schedule2Oath := section87_valid_presidential_oath

theorem section87_assumption_without_ceasing_assembly_membership_is_invalid :
    ¬ section87_assumption_without_ceasing_assembly_membership.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_assumption_without_ceasing_assembly_membership,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]

/-- An oath administered after assumption of office does not satisfy
Schedule 2 item 1. -/
def section87_assumption_before_oath : PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := True
  daysAfterElection := 1
  schedule2Oath :=
    { section87_valid_presidential_oath with takenBeforeAssumption := False }

theorem section87_assumption_before_oath_is_invalid :
    ¬ section87_assumption_before_oath.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_assumption_before_oath,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]

/-- The oath must be administered before the Chief Justice or a judge
designated by the Chief Justice. -/
def section87_assumption_with_unauthorised_oath_administrator :
    PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := True
  daysAfterElection := 1
  schedule2Oath :=
    { section87_valid_presidential_oath with
      administeredByChiefJusticeOrDesignatedJudge := False }

theorem section87_assumption_with_unauthorised_oath_administrator_is_invalid :
    ¬ section87_assumption_with_unauthorised_oath_administrator.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_assumption_with_unauthorised_oath_administrator,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]

/-- Section 87 concerns the elected President; the Acting President's
separate Schedule 2 status under section 90 does not replace this condition. -/
def section87_wrong_officeholder_oath : PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := True
  daysAfterElection := 1
  schedule2Oath :=
    { section87_valid_presidential_oath with officeholder := .actingPresident }

theorem section87_wrong_officeholder_oath_is_invalid :
    ¬ section87_wrong_officeholder_oath.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_wrong_officeholder_oath,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]

/-- Every substantive Schedule 2 commitment remains required; this
countermodel omits the duty to do justice to all. -/
def section87_incomplete_oath_commitment : PresidentialAssumptionOfOffice where
  ceasesToBeAssemblyMember := True
  daysAfterElection := 1
  schedule2Oath :=
    { section87_valid_presidential_oath with doJusticeToAll := False }

theorem section87_incomplete_oath_commitment_is_invalid :
    ¬ section87_incomplete_oath_commitment.valid := by
  simp [PresidentialAssumptionOfOffice.valid,
    section87_incomplete_oath_commitment,
    Schedule2PresidentOath.valid,
    Schedule2PresidentOath.commitmentsValid,
    section87_valid_presidential_oath]

/-- Section 88: the counted-term cap is two; the partial vacancy-filling
period is excluded when the election fills a vacancy. -/
theorem section88_term_begins_on_assumption_of_office
    (t : PresidentialTermLifecycle) (h : t.valid) :
    t.termBeginsOnAssumptionOfOffice := h.1

theorem section88_term_ends_on_vacancy_or_successor_assumption
    (t : PresidentialTermLifecycle) (h : t.valid) :
    t.termEndsOnSpecifiedEvent ↔
      (t.vacancyOccurs ∨ t.nextElectedPresidentAssumesOffice) :=
  h.2

/-- A valid term lifecycle ending on a vacancy. -/
def section88_term_ends_on_vacancy : PresidentialTermLifecycle where
  termBeginsOnAssumptionOfOffice := True
  vacancyOccurs := True
  nextElectedPresidentAssumesOffice := False
  termEndsOnSpecifiedEvent := True

theorem section88_term_ends_on_vacancy_is_valid :
    section88_term_ends_on_vacancy.valid := by
  simp [PresidentialTermLifecycle.valid, section88_term_ends_on_vacancy]

/-- A valid term lifecycle ending when the successor assumes office. -/
def section88_term_ends_on_successor_assumption : PresidentialTermLifecycle where
  termBeginsOnAssumptionOfOffice := True
  vacancyOccurs := False
  nextElectedPresidentAssumesOffice := True
  termEndsOnSpecifiedEvent := True

theorem section88_term_ends_on_successor_assumption_is_valid :
    section88_term_ends_on_successor_assumption.valid := by
  simp [PresidentialTermLifecycle.valid,
    section88_term_ends_on_successor_assumption]

/-- A presidential term cannot be represented as ending before either
constitutional termination event occurs. -/
def section88_term_ends_without_termination_event : PresidentialTermLifecycle where
  termBeginsOnAssumptionOfOffice := True
  vacancyOccurs := False
  nextElectedPresidentAssumesOffice := False
  termEndsOnSpecifiedEvent := True

theorem section88_term_ends_without_termination_event_is_invalid :
    ¬ section88_term_ends_without_termination_event.valid := by
  simp [PresidentialTermLifecycle.valid,
    section88_term_ends_without_termination_event]

theorem section88_count_is_reconciled_to_full_and_partial_periods
    (t : PresidentialTermLimit) (h : t.valid) :
    t.totalCountedTerms =
      t.fullTermsHeld + (if t.partialVacancyPeriodCountsAsTerm then 1 else 0) :=
  h.1

theorem section88_counted_presidential_terms_at_most_two
    (t : PresidentialTermLimit) (h : t.valid) :
    t.totalCountedTerms ≤ 2 := h.2.1

theorem section88_vacancy_period_excluded_from_term
    (t : PresidentialTermLimit) (h : t.valid)
    (hVacancy : t.electedToFillVacancy) :
    t.partialVacancyPeriodCountsAsTerm = false := h.2.2.1 hVacancy

theorem section88_counted_partial_vacancy_requires_vacancy_election
    (t : PresidentialTermLimit) (h : t.valid)
    (hCounted : t.partialVacancyPeriodCountsAsTerm = true) :
    t.electedToFillVacancy :=
  h.2.2.2 hCounted

/-- Countermodel: a purported counted partial-vacancy period cannot be
attached to a person who was not elected to fill a vacancy. -/
def section88_partial_period_without_vacancy_election :
    PresidentialTermLimit where
  fullTermsHeld := 1
  totalCountedTerms := 2
  electedToFillVacancy := False
  partialVacancyPeriodCountsAsTerm := true

theorem section88_partial_period_without_vacancy_election_is_invalid :
    ¬ section88_partial_period_without_vacancy_election.valid := by
  simp [PresidentialTermLimit.valid,
    section88_partial_period_without_vacancy_election]


/-- Two counted terms satisfy the absolute constitutional maximum. -/
def section88_two_counted_terms : PresidentialTermLimit where
  fullTermsHeld := 2
  totalCountedTerms := 2
  electedToFillVacancy := False
  partialVacancyPeriodCountsAsTerm := false

theorem section88_two_counted_terms_is_valid :
    section88_two_counted_terms.valid := by
  simp [PresidentialTermLimit.valid, section88_two_counted_terms]

/-- Three counted terms exceed the constitutional maximum. -/
def section88_three_counted_terms : PresidentialTermLimit where
  fullTermsHeld := 3
  totalCountedTerms := 3
  electedToFillVacancy := False
  partialVacancyPeriodCountsAsTerm := False

theorem section88_three_counted_terms_is_invalid :
    ¬ section88_three_counted_terms.valid := by
  simp [PresidentialTermLimit.valid, section88_three_counted_terms]

/-- The vacancy-filling interval is excluded from the term count. -/
def section88_vacancy_period_not_counted : PresidentialTermLimit where
  fullTermsHeld := 2
  totalCountedTerms := 2
  electedToFillVacancy := True
  partialVacancyPeriodCountsAsTerm := False

theorem section88_vacancy_period_not_counted_is_valid :
    section88_vacancy_period_not_counted.valid := by
  simp [PresidentialTermLimit.valid, section88_vacancy_period_not_counted]

/-- A total that does not equal the full terms plus any period actually
counted as a term is not a coherent term-count record. -/
def section88_unreconciled_term_total : PresidentialTermLimit where
  fullTermsHeld := 2
  totalCountedTerms := 1
  electedToFillVacancy := False
  partialVacancyPeriodCountsAsTerm := False

theorem section88_unreconciled_term_total_is_invalid :
    ¬ section88_unreconciled_term_total.valid := by
  simp [PresidentialTermLimit.valid,
    section88_unreconciled_term_total]

/-- Counting the vacancy-filling interval as a term violates section 88(2). -/
def section88_vacancy_period_counted : PresidentialTermLimit where
  fullTermsHeld := 1
  totalCountedTerms := 2
  electedToFillVacancy := True
  partialVacancyPeriodCountsAsTerm := true

theorem section88_vacancy_period_counted_is_invalid :
    ¬ section88_vacancy_period_counted.valid := by
  simp [PresidentialTermLimit.valid, section88_vacancy_period_counted]

/-- Section 89(1): removal is confined to the three enumerated grounds. -/
theorem section89_removal_ground_is_one_of_three
    (r : PresidentialRemoval) :
    r.ground = .seriousViolationOfConstitutionOrLaw ∨
      r.ground = .seriousMisconduct ∨
      r.ground = .inabilityToPerformFunctions := by
  cases r.ground <;> simp

/-- Section 89(1): the supporting vote is at least two thirds of all
National Assembly members. -/
theorem section89_removal_requires_resolution_ground_and_two_thirds
    (r : PresidentialRemoval) (h : r.valid)
    (hRemoval : r.removalOccurs) :
    r.resolutionAdopted ∧ r.groundEstablished ∧
      r.votesFor * 3 ≥ r.totalAssemblyMembers * 2 := by
  rcases h.1 hRemoval with ⟨hResolution, hGround, hThreshold, _hBound⟩
  exact ⟨hResolution, hGround, hThreshold⟩

/-- Vote counts are bounded by the total membership denominator; a
supporting-vote record cannot contain more votes than members. -/
theorem section89_removal_votes_do_not_exceed_members
    (r : PresidentialRemoval) (h : r.valid)
    (hRemoval : r.removalOccurs) :
    r.votesFor ≤ r.totalAssemblyMembers :=
  (h.1 hRemoval).2.2.2

/-- Countermodel: even a nominal two-thirds supporting vote is invalid
when the recorded number of votes exceeds the Assembly's membership. -/
def section89_votes_exceed_assembly_members : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 4
  totalAssemblyMembers := 3
  ground := .seriousMisconduct
  groundEstablished := True
  removalOccurs := True
  consequences := {
    ground := .seriousMisconduct
    removedFromOffice := True
    receivesBenefitsOfOffice := False
    servesInPublicOffice := False
  }

theorem section89_votes_exceed_assembly_members_is_invalid :
    ¬ section89_votes_exceed_assembly_members.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid,
    section89_votes_exceed_assembly_members]

theorem section89_removal_consequences_apply_only_to_grounds_a_and_b
    (r : PresidentialRemoval) (h : r.valid)
    (hRemoval : r.removalOccurs)
    (hGroundAB :
      r.ground = .seriousViolationOfConstitutionOrLaw ∨
        r.ground = .seriousMisconduct) :
    ¬ r.consequences.receivesBenefitsOfOffice ∧
      ¬ r.consequences.servesInPublicOffice := by
  have hRemoved : r.consequences.removedFromOffice :=
    h.2.2.1.symm ▸ hRemoval
  have hGround : r.consequences.ground =
      .seriousViolationOfConstitutionOrLaw ∨
      r.consequences.ground = .seriousMisconduct := by
    rw [h.2.2.2]
    exact hGroundAB
  exact section89_2_disqualification_for_misconduct
    r.consequences h.2.1 hRemoved hGround

/-- A valid removal for inability to perform the functions of office does
not activate subsection (2), which expressly applies only to grounds (a)
and (b). -/
def section89_inability_removal_without_subsection_two_disqualification : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 2
  totalAssemblyMembers := 3
  ground := .inabilityToPerformFunctions
  groundEstablished := True
  removalOccurs := True
  consequences := {
    ground := .inabilityToPerformFunctions
    removedFromOffice := True
    receivesBenefitsOfOffice := True
    servesInPublicOffice := True
  }

theorem section89_inability_removal_without_subsection_two_disqualification_is_valid :
    section89_inability_removal_without_subsection_two_disqualification.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid,
    section89_inability_removal_without_subsection_two_disqualification]

/-- A serious-misconduct removal must carry both subsection (2)
consequences: no benefits of the office and no public office. -/
def section89_serious_misconduct_removal_with_consequences : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 2
  totalAssemblyMembers := 3
  ground := .seriousMisconduct
  groundEstablished := True
  removalOccurs := True
  consequences := {
    ground := .seriousMisconduct
    removedFromOffice := True
    receivesBenefitsOfOffice := False
    servesInPublicOffice := False
  }

theorem section89_serious_misconduct_removal_with_consequences_is_valid :
    section89_serious_misconduct_removal_with_consequences.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid,
    section89_serious_misconduct_removal_with_consequences]

/-- A two-thirds threshold is calculated against all Assembly members;
two votes out of four do not suffice. -/
def section89_removal_below_two_thirds : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 2
  totalAssemblyMembers := 4
  ground := .seriousViolationOfConstitutionOrLaw
  groundEstablished := True
  removalOccurs := True
  consequences := {
    ground := .seriousViolationOfConstitutionOrLaw
    removedFromOffice := True
    receivesBenefitsOfOffice := False
    servesInPublicOffice := False
  }

theorem section89_removal_below_two_thirds_is_invalid :
    ¬ section89_removal_below_two_thirds.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid, section89_removal_below_two_thirds]

/-- A removal cannot occur without an adopted National Assembly resolution. -/
def section89_removal_without_resolution : PresidentialRemoval where
  resolutionAdopted := False
  votesFor := 3
  totalAssemblyMembers := 3
  ground := .seriousViolationOfConstitutionOrLaw
  groundEstablished := True
  removalOccurs := True
  consequences := {
    ground := .seriousViolationOfConstitutionOrLaw
    removedFromOffice := True
    receivesBenefitsOfOffice := False
    servesInPublicOffice := False
  }

theorem section89_removal_without_resolution_is_invalid :
    ¬ section89_removal_without_resolution.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid, section89_removal_without_resolution]

/-- A listed ground must actually be established before removal occurs. -/
def section89_removal_without_established_ground : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 3
  totalAssemblyMembers := 3
  ground := .seriousMisconduct
  groundEstablished := False
  removalOccurs := True
  consequences := {
    ground := .seriousMisconduct
    removedFromOffice := True
    receivesBenefitsOfOffice := False
    servesInPublicOffice := False
  }

theorem section89_removal_without_established_ground_is_invalid :
    ¬ section89_removal_without_established_ground.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid,
    section89_removal_without_established_ground]

/-- The constitutional power is permissive: even with a ground, resolution
and threshold present, removal need not occur. -/
def section89_conditions_met_but_removal_not_exercised : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 3
  totalAssemblyMembers := 3
  ground := .seriousViolationOfConstitutionOrLaw
  groundEstablished := True
  removalOccurs := False
  consequences := {
    ground := .seriousViolationOfConstitutionOrLaw
    removedFromOffice := False
    receivesBenefitsOfOffice := True
    servesInPublicOffice := True
  }

theorem section89_conditions_met_but_removal_not_exercised_is_valid :
    section89_conditions_met_but_removal_not_exercised.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid,
    section89_conditions_met_but_removal_not_exercised]

/-- Subsection (2) applies to a serious constitutional/law violation:
retaining office benefits after such removal is invalid. -/
def section89_serious_violation_removal_retains_benefits : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 3
  totalAssemblyMembers := 3
  ground := .seriousViolationOfConstitutionOrLaw
  groundEstablished := True
  removalOccurs := True
  consequences := {
    ground := .seriousViolationOfConstitutionOrLaw
    removedFromOffice := True
    receivesBenefitsOfOffice := True
    servesInPublicOffice := False
  }

theorem section89_serious_violation_removal_retains_benefits_is_invalid :
    ¬ section89_serious_violation_removal_retains_benefits.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid,
    section89_serious_violation_removal_retains_benefits]

/-- Subsection (2) also bars a person removed for serious misconduct from
serving in any public office. -/
def section89_serious_misconduct_removal_serves_publicly : PresidentialRemoval where
  resolutionAdopted := True
  votesFor := 3
  totalAssemblyMembers := 3
  ground := .seriousMisconduct
  groundEstablished := True
  removalOccurs := True
  consequences := {
    ground := .seriousMisconduct
    removedFromOffice := True
    receivesBenefitsOfOffice := False
    servesInPublicOffice := True
  }

theorem section89_serious_misconduct_removal_serves_publicly_is_invalid :
    ¬ section89_serious_misconduct_removal_serves_publicly.valid := by
  simp [PresidentialRemoval.valid, PresidentialRemovalConsequences.valid,
    section89_serious_misconduct_removal_serves_publicly]


/-! ## Direct proof anchors: acting President and Cabinet (Sections 90–95) -/

/-- Section 90(1): the succession order contains four distinct constitutional
sources, with the Speaker last and provisional. -/
theorem section90_succession_order_has_four_sources :
    actingPresidentOrder.length = 4 := by rfl

theorem section90_acting_president_requires_constitutional_trigger
    (s : ActingPresidentSuccession) (h : s.valid) :
    s.presidentAbsentFromRepublic ∨ s.presidentOtherwiseUnable ∨
      s.presidentialOfficeVacant := h.1

/-- Section 90(2)–(4): an Acting President exercises the office's powers,
must take the oath before assuming them unless already sworn in during the
same inter-election period, and does not repeat that oath. -/
theorem section90_acting_authority_includes_presidential_powers
    (a : ActingPresidentAuthority) (h : a.valid) :
    a.hasPresidentialResponsibilitiesPowersAndFunctions :=
  h.1

theorem section90_acting_authority_requires_prior_oath_or_same_period_oath
    (a : ActingPresidentAuthority) (h : a.valid)
    (hAssumes : a.assumesFunctions) :
    a.schedule2Oath.takenBeforeAssumption ∨
      (a.previouslySwornOrAffirmedInSameInterElectionPeriod ∧
        ¬ a.nextElectedPresidentHasAssumedOffice) :=
  h.2.2.2.1 hAssumes


/-! ### Section 90 positive succession witnesses -/

/-- The Deputy President is the first acting office-bearer when available. -/
def section90_deputy_president_succession_witness : ActingPresidentSuccession where
  presidentAbsentFromRepublic := True
  presidentOtherwiseUnable := False
  presidentialOfficeVacant := False
  source := .deputyPresident
  deputyPresidentUnavailable := False
  presidentDesignatedMinisterUnavailable := False
  cabinetDesignatedMinisterUnavailable := False
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := False
  assemblyHasDesignatedAnotherMember := False
  speakerContinuesActing := False

theorem section90_deputy_president_succession_witness_is_valid :
    section90_deputy_president_succession_witness.valid := by
  simp [ActingPresidentSuccession.valid, ActingPresidentSuccession.triggered,
    section90_deputy_president_succession_witness]

/-- A President-designated Minister acts only after the Deputy President
is unavailable and while the designated Minister remains available. -/
def section90_president_designated_minister_succession_witness :
    ActingPresidentSuccession where
  presidentAbsentFromRepublic := False
  presidentOtherwiseUnable := True
  presidentialOfficeVacant := False
  source := .ministerDesignatedByPresident
  deputyPresidentUnavailable := True
  presidentDesignatedMinisterUnavailable := False
  cabinetDesignatedMinisterUnavailable := False
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := False
  assemblyHasDesignatedAnotherMember := False
  speakerContinuesActing := False

theorem section90_president_designated_minister_succession_witness_is_valid :
    section90_president_designated_minister_succession_witness.valid := by
  simp [ActingPresidentSuccession.valid, ActingPresidentSuccession.triggered,
    section90_president_designated_minister_succession_witness]

/-- A Cabinet-designated Minister acts only after both higher-priority
sources are unavailable. -/
def section90_cabinet_designated_minister_succession_witness :
    ActingPresidentSuccession where
  presidentAbsentFromRepublic := False
  presidentOtherwiseUnable := False
  presidentialOfficeVacant := True
  source := .ministerDesignatedByCabinet
  deputyPresidentUnavailable := True
  presidentDesignatedMinisterUnavailable := True
  cabinetDesignatedMinisterUnavailable := False
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := False
  assemblyHasDesignatedAnotherMember := False
  speakerContinuesActing := False

theorem section90_cabinet_designated_minister_succession_witness_is_valid :
    section90_cabinet_designated_minister_succession_witness.valid := by
  simp [ActingPresidentSuccession.valid, ActingPresidentSuccession.triggered,
    section90_cabinet_designated_minister_succession_witness]

/-- The Speaker is the final, provisional source while the Assembly has
not yet designated another member. -/
def section90_speaker_succession_witness : ActingPresidentSuccession where
  presidentAbsentFromRepublic := False
  presidentOtherwiseUnable := False
  presidentialOfficeVacant := True
  source := .speakerPendingAssemblyDesignation
  deputyPresidentUnavailable := True
  presidentDesignatedMinisterUnavailable := True
  cabinetDesignatedMinisterUnavailable := True
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := True
  assemblyHasDesignatedAnotherMember := False
  speakerContinuesActing := True

theorem section90_speaker_succession_witness_is_valid :
    section90_speaker_succession_witness.valid := by
  simp [ActingPresidentSuccession.valid, ActingPresidentSuccession.triggered,
    section90_speaker_succession_witness]

/-- No acting succession is activated without one of the three
constitutional triggers. -/
def section90_no_trigger_countermodel : ActingPresidentSuccession where
  presidentAbsentFromRepublic := False
  presidentOtherwiseUnable := False
  presidentialOfficeVacant := False
  source := .deputyPresident
  deputyPresidentUnavailable := False
  presidentDesignatedMinisterUnavailable := False
  cabinetDesignatedMinisterUnavailable := False
  sourceIsDulyDesignated := True
  speakerActsPendingAssemblyDesignation := False
  assemblyHasDesignatedAnotherMember := False
  speakerContinuesActing := False

theorem section90_no_trigger_countermodel_is_invalid :
    ¬ section90_no_trigger_countermodel.valid := by
  simp [ActingPresidentSuccession.valid, ActingPresidentSuccession.triggered,
    section90_no_trigger_countermodel]

/-! ### Section 90 solemn-affirmation witness -/

/-- Schedule 2's solemn affirmation is a valid alternative to an oath.
The oath-only closing words are absent, as the schedule requires. -/
def section90_prior_acting_president_affirmation : Schedule2PresidentOath where
  officeholder := .actingPresident
  mode := .solemnAffirmation
  takenBeforeAssumption := True
  administeredByChiefJusticeOrDesignatedJudge := True
  faithfulToRepublic := True
  obeyObserveUpholdMaintainConstitutionAndOtherLaw := True
  promoteAllThatAdvancesRepublicAndOpposeHarm := True
  beTrueAndFaithfulCounsellor := True
  dischargeDutiesWithStrengthTalentKnowledgeAbilityAndConscience := True
  doJusticeToAll := True
  devoteToWellbeingOfRepublicAndAllItsPeople := True
  soHelpMeGodWhenOath := False

theorem section90_prior_acting_president_affirmation_is_valid :
    section90_prior_acting_president_affirmation.valid := by
  simp [Schedule2PresidentOath.valid, Schedule2PresidentOath.commitmentsValid,
    section90_prior_acting_president_affirmation]

/-- An Acting President who previously affirmed in the same inter-election
period need not repeat the affirmation before the next elected President
assumes office. -/
def section90_prior_affirmation_same_inter_election_period :
    ActingPresidentAuthority where
  hasPresidentialResponsibilitiesPowersAndFunctions := True
  assumesFunctions := True
  schedule2Oath :=
    { section90_prior_acting_president_affirmation with
      takenBeforeAssumption := False }
  previouslySwornOrAffirmedInSameInterElectionPeriod := True
  nextElectedPresidentHasAssumedOffice := False
  repeatsOath := False

theorem section90_prior_affirmation_same_inter_election_period_is_valid :
    section90_prior_affirmation_same_inter_election_period.valid := by
  simp [ActingPresidentAuthority.valid,
    Schedule2PresidentOath.commitmentsValid,
    section90_prior_affirmation_same_inter_election_period,
    section90_prior_acting_president_affirmation]

/-- Section 91: the Deputy President must be selected from the Assembly,
and no more than two Ministers may be selected from outside it. -/
theorem section91_minister_count_is_partitioned_by_assembly_status
    (c : CabinetComposition) (h : c.valid) :
    c.numberOfMinistersAppointed =
      c.ministersSelectedFromAssembly + c.ministersFromOutsideAssembly :=
  h.2.2.1

theorem section91_deputy_president_selected_from_assembly
    (c : CabinetComposition) (h : c.valid) :
    c.deputyPresidentSelectedFromAssembly := h.2.2.2.1

theorem section91_at_most_two_ministers_from_outside_assembly
    (c : CabinetComposition) (h : c.valid) :
    c.ministersFromOutsideAssembly ≤ 2 := h.2.2.2.2.1

/-- A Cabinet with three Ministers, two selected from the Assembly and one
appointed from outside it, satisfies the composition count. -/
def section91_three_ministers_two_inside_one_outside : CabinetComposition where
  presidentHeadsCabinet := True
  deputyPresidentAppointed := True
  numberOfMinistersAppointed := 3
  deputyPresidentSelectedFromAssembly := True
  ministersSelectedFromAssembly := 2
  ministersFromOutsideAssembly := 1
  leaderOfGovernmentBusinessAppointed := True
  presidentMayDismissDeputyPresidentOrMinister := True
  deputyPresidentAssistsPresidentInGovernmentFunctions := True

theorem section91_three_ministers_two_inside_one_outside_is_valid :
    section91_three_ministers_two_inside_one_outside.valid := by
  simp [CabinetComposition.valid,
    section91_three_ministers_two_inside_one_outside]

/-- The section 91(3)(b) phrase "any number" does not impose a
positive numerical minimum on Ministers selected from the Assembly. With
no Ministers appointed, the Cabinet still includes the President and
Deputy President, who may satisfy the separate Cabinet-membership role. -/
def section91_zero_ministers : CabinetComposition where
  presidentHeadsCabinet := True
  deputyPresidentAppointed := True
  numberOfMinistersAppointed := 0
  deputyPresidentSelectedFromAssembly := True
  ministersSelectedFromAssembly := 0
  ministersFromOutsideAssembly := 0
  leaderOfGovernmentBusinessAppointed := True
  presidentMayDismissDeputyPresidentOrMinister := True
  deputyPresidentAssistsPresidentInGovernmentFunctions := True

theorem section91_zero_ministers_is_valid :
    section91_zero_ministers.valid := by
  simp [CabinetComposition.valid, section91_zero_ministers]

/-- A claimed Cabinet size must equal the sum of Ministers selected from
the Assembly and Ministers appointed from outside it. -/
def section91_unreconciled_minister_count : CabinetComposition where
  presidentHeadsCabinet := True
  deputyPresidentAppointed := True
  numberOfMinistersAppointed := 3
  deputyPresidentSelectedFromAssembly := True
  ministersSelectedFromAssembly := 2
  ministersFromOutsideAssembly := 0
  leaderOfGovernmentBusinessAppointed := True
  presidentMayDismissDeputyPresidentOrMinister := True
  deputyPresidentAssistsPresidentInGovernmentFunctions := True

theorem section91_unreconciled_minister_count_is_invalid :
    ¬ section91_unreconciled_minister_count.valid := by
  simp [CabinetComposition.valid,
    section91_unreconciled_minister_count]

/-- The outside-Assembly exception is capped at two Ministers. -/
def section91_three_ministers_outside_assembly : CabinetComposition where
  presidentHeadsCabinet := True
  deputyPresidentAppointed := True
  numberOfMinistersAppointed := 3
  deputyPresidentSelectedFromAssembly := True
  ministersSelectedFromAssembly := 0
  ministersFromOutsideAssembly := 3
  leaderOfGovernmentBusinessAppointed := True
  presidentMayDismissDeputyPresidentOrMinister := True
  deputyPresidentAssistsPresidentInGovernmentFunctions := True

theorem section91_more_than_two_ministers_outside_assembly_is_invalid :
    ¬ section91_three_ministers_outside_assembly.valid := by
  simp [CabinetComposition.valid,
    section91_three_ministers_outside_assembly]

/-- Section 92: Cabinet members are individually and collectively
accountable to Parliament and owe constitutional/reporting duties. -/
theorem section92_collective_and_individual_accountability
    (a : CabinetAccountability) (h : a.compliant) :
    a.collectivelyAccountableToParliament ∧
      a.individuallyAccountableToParliament :=
  ⟨h.2.2.1, h.2.2.2.1⟩

/-- Parent-level projection: compliance entails both conditional
assignment-responsibility duties, both forms of parliamentary accountability,
constitutional conduct, and every element of full and regular reporting. -/
theorem section92_all_obligations_follow_from_compliance
    (a : CabinetAccountability) (h : a.compliant) :
    (a.deputyPresidentAssignmentMadeByPresident →
      a.deputyPresidentResponsibleForAssignedFunctions) ∧
    (a.ministersAssignmentMadeByPresident →
      a.ministersResponsibleForAssignedFunctions) ∧
    a.collectivelyAccountableToParliament ∧
    a.individuallyAccountableToParliament ∧
    a.actsInAccordanceWithConstitution ∧
    a.reportsToParliament ∧ a.reportsAreFull ∧
    a.reportsAreRegular ∧ a.reportsConcernMattersUnderControl := h

theorem section92_constitutional_conduct_and_regular_reporting
    (a : CabinetAccountability) (h : a.compliant) :
    a.actsInAccordanceWithConstitution ∧
      a.reportsToParliament ∧ a.reportsAreFull ∧
      a.reportsAreRegular ∧ a.reportsConcernMattersUnderControl :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.1,
    h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2⟩

/-- Section 93: no more than two Deputy Ministers may be appointed from
outside the Assembly. -/
theorem section93_deputy_minister_count_is_partitioned_by_assembly_status
    (d : DeputyMinisterAppointments) (h : d.valid) :
    d.totalDeputyMinistersAppointed =
      d.appointedFromAssembly + d.appointedFromOutsideAssembly := h.2.1

theorem section93_at_most_two_deputy_ministers_from_outside
    (d : DeputyMinisterAppointments) (h : d.valid) :
    d.appointedFromOutsideAssembly ≤ 2 := h.2.2.1

/-- Section 93(1): the appointment authority belongs to the President. -/
theorem section93_president_has_deputy_minister_appointment_power
    (d : DeputyMinisterAppointments) (h : d.valid) :
    d.presidentHasPowerToAppoint := h.1

/-- Section 93(1): appointed Deputy Ministers assist members of Cabinet;
this condition attaches only when appointments are actually made. -/
theorem section93_deputy_ministers_assist_cabinet_members
    (d : DeputyMinisterAppointments) (h : d.valid)
    (hAppointed : 0 < d.totalDeputyMinistersAppointed) :
    d.appointmentsAreForAssistingCabinetMembers :=
  h.2.2.2.2.1 hAppointed

/-- Section 93(1): the President has the power to dismiss Deputy Ministers. -/
theorem section93_president_may_dismiss_deputy_ministers
    (d : DeputyMinisterAppointments) (h : d.valid) :
    d.mayBeDismissedByPresident := h.2.2.2.1

theorem section93_outside_deputy_ministers_are_accountable
    (d : DeputyMinisterAppointments) (h : d.valid)
    (hOutside : 0 < d.appointedFromOutsideAssembly) :
    d.accountableToParliamentWhenAppointedFromOutside :=
  h.2.2.2.2.2 hOutside

/-- Every natural-number count of Assembly-selected Deputy Ministers
is permitted; the Constitution states no numerical ceiling for that group. -/
def section93_unbounded_assembly_deputy_minister_witness
    (n : Nat) : DeputyMinisterAppointments where
  presidentHasPowerToAppoint := True
  totalDeputyMinistersAppointed := n
  appointedFromAssembly := n
  appointedFromOutsideAssembly := 0
  appointmentsAreForAssistingCabinetMembers := True
  mayBeDismissedByPresident := True
  accountableToParliamentWhenAppointedFromOutside := False

theorem section93_any_assembly_deputy_minister_count_is_permitted
    (n : Nat) :
    (section93_unbounded_assembly_deputy_minister_witness n).valid := by
  simp [DeputyMinisterAppointments.valid,
    section93_unbounded_assembly_deputy_minister_witness]

/-- Exactly two Deputy Ministers from outside the Assembly is permitted. -/
def section93_two_outside_deputy_ministers : DeputyMinisterAppointments where
  presidentHasPowerToAppoint := True
  totalDeputyMinistersAppointed := 2
  appointedFromAssembly := 0
  appointedFromOutsideAssembly := 2
  appointmentsAreForAssistingCabinetMembers := True
  mayBeDismissedByPresident := True
  accountableToParliamentWhenAppointedFromOutside := True

theorem section93_two_outside_deputy_ministers_is_valid :
    section93_two_outside_deputy_ministers.valid := by
  simp [DeputyMinisterAppointments.valid,
    section93_two_outside_deputy_ministers]

/-- A zero-Deputy-Minister configuration is valid; subsection (2)
accountability is conditional on appointments from outside the Assembly. -/
def section93_no_deputy_ministers : DeputyMinisterAppointments where
  presidentHasPowerToAppoint := True
  totalDeputyMinistersAppointed := 0
  appointedFromAssembly := 0
  appointedFromOutsideAssembly := 0
  appointmentsAreForAssistingCabinetMembers := False
  mayBeDismissedByPresident := True
  accountableToParliamentWhenAppointedFromOutside := False

theorem section93_no_deputy_ministers_is_valid :
    section93_no_deputy_ministers.valid := by
  simp [DeputyMinisterAppointments.valid, section93_no_deputy_ministers]

/-- A valid mixed appointment count with one Deputy Minister from outside
the Assembly. -/
def section93_mixed_deputy_minister_appointments : DeputyMinisterAppointments where
  presidentHasPowerToAppoint := True
  totalDeputyMinistersAppointed := 3
  appointedFromAssembly := 2
  appointedFromOutsideAssembly := 1
  appointmentsAreForAssistingCabinetMembers := True
  mayBeDismissedByPresident := True
  accountableToParliamentWhenAppointedFromOutside := True

theorem section93_mixed_deputy_minister_appointments_is_valid :
    section93_mixed_deputy_minister_appointments.valid := by
  simp [DeputyMinisterAppointments.valid,
    section93_mixed_deputy_minister_appointments]

/-- A mismatched total cannot be reconciled with the two appointment classes. -/
def section93_unreconciled_deputy_minister_count : DeputyMinisterAppointments where
  presidentHasPowerToAppoint := True
  totalDeputyMinistersAppointed := 3
  appointedFromAssembly := 1
  appointedFromOutsideAssembly := 1
  appointmentsAreForAssistingCabinetMembers := True
  mayBeDismissedByPresident := True
  accountableToParliamentWhenAppointedFromOutside := True

theorem section93_unreconciled_deputy_minister_count_is_invalid :
    ¬ section93_unreconciled_deputy_minister_count.valid := by
  simp [DeputyMinisterAppointments.valid,
    section93_unreconciled_deputy_minister_count]

/-- Three Deputy Ministers from outside the Assembly exceed the cap. -/
def section93_three_outside_deputy_ministers : DeputyMinisterAppointments where
  presidentHasPowerToAppoint := True
  totalDeputyMinistersAppointed := 3
  appointedFromAssembly := 0
  appointedFromOutsideAssembly := 3
  appointmentsAreForAssistingCabinetMembers := True
  mayBeDismissedByPresident := True
  accountableToParliamentWhenAppointedFromOutside := True

theorem section93_three_outside_deputy_ministers_is_invalid :
    ¬ section93_three_outside_deputy_ministers.valid := by
  simp [DeputyMinisterAppointments.valid,
    section93_three_outside_deputy_ministers]

/-- Section 94: following an Assembly election, the outgoing executive
remains competent until the newly elected President assumes office. -/
theorem section94_executive_continues_until_new_president_assumes
    (c : ExecutiveContinuityAfterElection) (h : c.valid)
    (hElection : c.nationalAssemblyElectionHeld)
    (hNotAssumed : ¬ c.newlyElectedPresidentHasAssumedOffice) :
    c.cabinetRemainsCompetent ∧ c.deputyPresidentRemainsCompetent ∧
      c.ministersRemainCompetent ∧ c.deputyMinistersRemainCompetent :=
  h hElection hNotAssumed

/-- Section 95: the prescribed oath/affirmation is a precondition to
beginning the functions of the listed executive offices. -/
theorem section95_oath_required_before_executive_functions
    (o : ExecutiveMemberOath) (h : o.valid)
    (hBegins : o.beginsFunctions) :
    o.oathTakenBeforeBeginningFunctions := h.2.2.2 hBegins

theorem section95_oath_must_match_office_specific_schedule2_event
    (o : ExecutiveMemberOath) (h : o.valid) :
    o.schedule2OathEvent.office = o.office ∧
      o.schedule2OathEvent.valid := ⟨h.2.1, h.2.2.1⟩

/-- A valid Schedule 2 oath event for a Minister: the executive-office
commitments, invocation and administering authority are all bound to the
correct office category. -/
def section95_valid_minister_schedule2_oath_event : Schedule2OathEvent where
  office := .ministerOrDeputyMinister
  judicialCourt := none
  commitment := .executiveOffice {
    faithfulToRepublic := True
    obeyRespectAndUpholdConstitutionAndLaw := True
    holdOfficeWithHonourAndDignity := True
    beTrueAndFaithfulCounsellor := True
    notDivulgeDirectlyOrIndirectlyAnyEntrustedSecretMatter := True
    performFunctionsConscientiouslyAndToBestAbility := True
  }
  invocation := { form := .oath, saysSoHelpMeGod := true }
  administeringAuthority := .chiefJusticeOrDesignatedJudge
  legislativeVacancy := False
  newChiefJusticeNotAlreadyJudge := False
  deputyChiefJusticeAvailable := False
  oathTakenInPresenceOfAssembly := False

theorem section95_valid_minister_schedule2_oath_event_is_valid :
    section95_valid_minister_schedule2_oath_event.valid := by
  simp [Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section95_valid_minister_schedule2_oath_event]

/-- Positive Deputy President witness using the Schedule 2 solemn-affirmation
route, with office-specific commitments and the prescribed administering authority. -/
def section95_valid_deputy_president_schedule2_affirmation_event :
    Schedule2OathEvent where
  office := .deputyPresident
  judicialCourt := none
  commitment := .deputyPresident {
    faithfulToRepublic := True
    obeyObserveUpholdAndMaintainConstitutionAndLaw := True
    promoteWhatAdvancesRepublic := True
    opposeWhatMayHarmRepublic := True
    beTrueAndFaithfulCounsellor := True
    dischargeDutiesWithAllStrengthAndTalents := True
    dischargeDutiesToBestKnowledgeAndAbility := True
    dischargeDutiesTrueToConscience := True
    doJusticeToAll := True
    devoteToWellbeingOfRepublicAndPeople := True
  }
  invocation := { form := .solemnAffirmation, saysSoHelpMeGod := false }
  administeringAuthority := .chiefJusticeOrDesignatedJudge
  legislativeVacancy := False
  newChiefJusticeNotAlreadyJudge := False
  deputyChiefJusticeAvailable := False
  oathTakenInPresenceOfAssembly := True

theorem section95_valid_deputy_president_schedule2_affirmation_event_is_valid :
    section95_valid_deputy_president_schedule2_affirmation_event.valid := by
  simp [Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    DeputyPresidentOathCommitment.compliant,
    Schedule2Invocation.valid,
    section95_valid_deputy_president_schedule2_affirmation_event]

/-- A Deputy President's solemn affirmation is an authorised Schedule 2
alternative and, when taken beforehand, satisfies Section 95. -/
def section95_deputy_president_affirmation_before_functions :
    ExecutiveMemberOath where
  office := .deputyPresident
  beginsFunctions := True
  schedule2OathEvent := section95_valid_deputy_president_schedule2_affirmation_event
  oathTakenBeforeBeginningFunctions := True

theorem section95_deputy_president_affirmation_before_functions_is_valid :
    section95_deputy_president_affirmation_before_functions.valid := by
  refine ⟨Or.inl rfl, rfl,
    section95_valid_deputy_president_schedule2_affirmation_event_is_valid, ?_⟩
  intro _
  exact True.intro

/-- A Minister who has taken the correct Schedule 2 oath before beginning
functions satisfies section 95. -/
def section95_minister_oath_taken_before_functions : ExecutiveMemberOath where
  office := .ministerOrDeputyMinister
  beginsFunctions := True
  schedule2OathEvent := section95_valid_minister_schedule2_oath_event
  oathTakenBeforeBeginningFunctions := True

theorem section95_minister_oath_taken_before_functions_is_valid :
    section95_minister_oath_taken_before_functions.valid := by
  refine ⟨Or.inr rfl, rfl,
    section95_valid_minister_schedule2_oath_event_is_valid, ?_⟩
  intro _
  exact True.intro

/-- Beginning ministerial functions without first taking the oath is
invalid even when the prescribed Schedule 2 event form is otherwise valid. -/
def section95_minister_begins_without_prior_oath : ExecutiveMemberOath where
  office := .ministerOrDeputyMinister
  beginsFunctions := True
  schedule2OathEvent := section95_valid_minister_schedule2_oath_event
  oathTakenBeforeBeginningFunctions := False

theorem section95_minister_begins_without_prior_oath_is_invalid :
    ¬ section95_minister_begins_without_prior_oath.valid := by
  intro h
  have hBegins :
      section95_minister_begins_without_prior_oath.beginsFunctions := by
    trivial
  have hOathTaken := h.2.2.2 hBegins
  exact hOathTaken


/-! ## Direct proof anchors: executive ethics, transfers and national intervention (Sections 96–100) -/

/-- Section 96(1): national legislation must prescribe the ethics code,
and Cabinet members and Deputy Ministers must comply with that code. -/
theorem section96_ethics_code_required
    (e : ExecutiveEthics) (h : e.compliant) :
    e.ethicsCodePrescribedByNationalLegislation ∧
      e.compliesWithNationalEthicsCode := ⟨h.1, h.2.1⟩

/-- Section 96(2)(a): other paid work is prohibited. -/
theorem section96_paid_work_prohibited
    (e : ExecutiveEthics) (h : e.compliant) :
    e.undertakesNoOtherPaidWork := h.2.2.1

/-- Section 96(2)(b): inconsistent conduct and conflict-risk exposure
are independent prohibitions. -/
theorem section96_inconsistent_conduct_prohibited
    (e : ExecutiveEthics) (h : e.compliant) :
    e.doesNotActInconsistentlyWithOffice := h.2.2.2.1

theorem section96_conflict_risk_exposure_prohibited
    (e : ExecutiveEthics) (h : e.compliant) :
    e.doesNotExposeToConflictRisk := h.2.2.2.2.1

/-- Section 96(2)(c): neither office nor entrusted information may be used
to enrich the member or improperly benefit another person. -/
theorem section96_position_and_information_may_not_enrich_member
    (e : ExecutiveEthics) (h : e.compliant) :
    e.doesNotUsePositionToEnrichSelf ∧
      e.doesNotUseEntrustedInformationToEnrichSelf :=
  ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2.1⟩

theorem section96_position_and_information_may_not_improperly_benefit_another
    (e : ExecutiveEthics) (h : e.compliant) :
    e.doesNotUsePositionToImproperlyBenefitAnotherPerson ∧
      e.doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson :=
  ⟨h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2⟩

/-- A member's voluntary compliance with an ethics code does not
substitute for the constitutional requirement that national legislation
prescribe the code. -/
def section96_unprescribed_ethics_code : ExecutiveEthics where
  ethicsCodePrescribedByNationalLegislation := False
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictRisk := True
  doesNotUsePositionToEnrichSelf := True
  doesNotUseEntrustedInformationToEnrichSelf := True
  doesNotUsePositionToImproperlyBenefitAnotherPerson := True
  doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson := True

theorem section96_unprescribed_ethics_code_is_invalid :
    ¬ section96_unprescribed_ethics_code.compliant := by
  simp [ExecutiveEthics.compliant, section96_unprescribed_ethics_code]

/-- A conflict-risk exposure is prohibited even where inconsistent conduct
has not yet occurred. -/
def section96_conflict_risk_without_actual_inconsistency : ExecutiveEthics where
  ethicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictRisk := False
  doesNotUsePositionToEnrichSelf := True
  doesNotUseEntrustedInformationToEnrichSelf := True
  doesNotUsePositionToImproperlyBenefitAnotherPerson := True
  doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson := True

theorem section96_conflict_risk_without_actual_inconsistency_is_invalid :
    ¬ section96_conflict_risk_without_actual_inconsistency.compliant := by
  simp [ExecutiveEthics.compliant,
    section96_conflict_risk_without_actual_inconsistency]

/-- Improperly benefiting another person through entrusted information is
prohibited independently of whether the member enriches themself. -/
def section96_information_used_to_benefit_another : ExecutiveEthics where
  ethicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictRisk := True
  doesNotUsePositionToEnrichSelf := True
  doesNotUseEntrustedInformationToEnrichSelf := True
  doesNotUsePositionToImproperlyBenefitAnotherPerson := True
  doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson := False

theorem section96_information_used_to_benefit_another_is_invalid :
    ¬ section96_information_used_to_benefit_another.compliant := by
  simp [ExecutiveEthics.compliant,
    section96_information_used_to_benefit_another]

/-- The constitutional ethics restrictions apply to every Cabinet member
(including the President, Deputy President and Ministers) and every Deputy
Minister. -/
inductive ExecutiveEthicsSubject where
  | president
  | deputyPresident
  | minister
  | deputyMinister
  deriving DecidableEq, Repr

structure ExecutiveEthicsAssessment where
  subject : ExecutiveEthicsSubject
  obligations : ExecutiveEthics

def ExecutiveEthicsAssessment.compliant (a : ExecutiveEthicsAssessment) : Prop :=
  a.obligations.compliant

theorem section96_all_subject_categories_are_in_scope
    (a : ExecutiveEthicsAssessment) (h : a.compliant) :
    a.obligations.compliant := h

/-- Positive witness for a subject satisfying every statutory-code and
constitutional ethics requirement. -/
def section96_fully_compliant_ethics_assessment :
    ExecutiveEthicsAssessment where
  subject := .minister
  obligations := {
    ethicsCodePrescribedByNationalLegislation := True
    compliesWithNationalEthicsCode := True
    undertakesNoOtherPaidWork := True
    doesNotActInconsistentlyWithOffice := True
    doesNotExposeToConflictRisk := True
    doesNotUsePositionToEnrichSelf := True
    doesNotUseEntrustedInformationToEnrichSelf := True
    doesNotUsePositionToImproperlyBenefitAnotherPerson := True
    doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson := True
  }

theorem section96_fully_compliant_ethics_assessment_is_compliant :
    section96_fully_compliant_ethics_assessment.compliant := by
  simp [ExecutiveEthicsAssessment.compliant,
    ExecutiveEthics.compliant,
    section96_fully_compliant_ethics_assessment]

/-- Countermodel: using public office to enrich oneself violates the
position-based prohibition independently of entrusted information. -/
def section96_position_used_to_enrich_self : ExecutiveEthics where
  ethicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictRisk := True
  doesNotUsePositionToEnrichSelf := False
  doesNotUseEntrustedInformationToEnrichSelf := True
  doesNotUsePositionToImproperlyBenefitAnotherPerson := True
  doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson := True

theorem section96_position_used_to_enrich_self_is_invalid :
    ¬ section96_position_used_to_enrich_self.compliant := by
  simp [ExecutiveEthics.compliant, section96_position_used_to_enrich_self]

/-- Countermodel: using entrusted information to enrich oneself violates
the information-based prohibition independently of position misuse. -/
def section96_information_used_to_enrich_self : ExecutiveEthics where
  ethicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictRisk := True
  doesNotUsePositionToEnrichSelf := True
  doesNotUseEntrustedInformationToEnrichSelf := False
  doesNotUsePositionToImproperlyBenefitAnotherPerson := True
  doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson := True

theorem section96_information_used_to_enrich_self_is_invalid :
    ¬ section96_information_used_to_enrich_self.compliant := by
  simp [ExecutiveEthics.compliant, section96_information_used_to_enrich_self]

/-- Countermodel: using public office to improperly benefit another person
is prohibited independently of entrusted-information misuse. -/
def section96_position_used_to_benefit_another : ExecutiveEthics where
  ethicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictRisk := True
  doesNotUsePositionToEnrichSelf := True
  doesNotUseEntrustedInformationToEnrichSelf := True
  doesNotUsePositionToImproperlyBenefitAnotherPerson := False
  doesNotUseEntrustedInformationToImproperlyBenefitAnotherPerson := True

theorem section96_position_used_to_benefit_another_is_invalid :
    ¬ section96_position_used_to_benefit_another.compliant := by
  simp [ExecutiveEthics.compliant, section96_position_used_to_benefit_another]

/-- Section 97: a transfer is effected by presidential proclamation and concerns an entrustment to another Cabinet member. -/
theorem section97_transfer_requires_presidential_proclamation
    (t : InterMemberFunctionTransfer) (h : t.valid) :
    t.transferByPresidentialProclamation := h.1

/-- Section 97's transfer kind selects the corresponding source and target
requirements; the administration route cannot be substituted for the
statutory-power/function route or vice versa. -/
theorem section97_transfer_must_match_one_of_two_constitutional_routes
    (t : InterMemberFunctionTransfer) (h : t.valid) :
    match t.kind with
    | .administrationOfLegislation =>
        t.administrationOfLegislationEntrustedToAnotherMember ∧
          t.administrationTransferredToCabinetMember
    | .statutoryPowerOrFunction =>
        t.statutoryPowerOrFunctionEntrustedByLegislationToAnotherMember ∧
          t.statutoryPowerOrFunctionTransferredToCabinetMember := h.2

/-- Section 98: temporary assignment is conditional on the other member's absence or inability. -/
theorem section98_temporary_assignment_requires_source_absence_or_inability
    (a : TemporaryExecutiveAssignment) (h : a.valid) :
    a.sourceMemberAbsentFromOffice ∨
      a.sourceMemberUnableToExerciseRelevantPowerOrFunction := h.1

/-- Section 99: inter-sphere assignment requires an Act-based function, agreement, statutory consistency and presidential proclamation. -/
theorem section99_assignment_requires_all_constitutional_conditions
    (a : InterSphereFunctionAssignment) (h : a.valid) :
    a.powerOrFunctionExercisedUnderActOfParliament ∧
      a.agreementBetweenCabinetMemberAndRecipient ∧
      a.consistentWithEnablingAct ∧ a.takesEffectByPresidentialProclamation := h

/-- Section 100(1): intervention presupposes provincial failure to fulfil an executive obligation. -/
theorem section100_intervention_requires_provincial_executive_failure
    (i : NationalProvincialIntervention) (h : i.procedurallyValid) :
    i.provinceFailsToFulfilExecutiveObligation := h.1.1

theorem section100_failed_obligation_must_arise_under_constitution_or_legislation
    (i : NationalProvincialIntervention) (h : i.procedurallyValid) :
    i.obligationArisesUnderConstitution ∨
      i.obligationArisesUnderLegislation := h.1.2.1

/-- Section 100(1): intervention steps must be appropriate and directed
to ensuring fulfilment of the failed executive obligation. -/
theorem section100_intervention_requires_appropriate_steps
    (i : NationalProvincialIntervention) (h : i.procedurallyValid) :
    i.interventionStepsAreAppropriateAndEnsureFulfilment := h.1.2.2

/-- Countermodel: a provincial failure and a valid constitutional source
do not justify intervention steps that are not appropriate to ensure
fulfilment of the obligation. -/
def section100_inappropriate_intervention_steps :
    NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := True
  obligationArisesUnderLegislation := False
  interventionStepsAreAppropriateAndEnsureFulfilment := False
  directiveIssued := False
  directiveDescribesExtentOfFailure := False
  directiveStatesRequiredSteps := False
  responsibilityAssumed := False
  responsibilityAssumedOnlyToNecessaryExtent := False
  ground := .essentialNationalOrMinimumServiceStandards
  maintainsEssentialNationalStandards := False
  meetsEstablishedMinimumServiceStandards := False
  maintainsEconomicUnity := False
  maintainsNationalSecurity := False
  preventsUnreasonablePrejudiceToProvinceOrCountry := False
  writtenNoticeSubmittedToNCOP := False
  noticeToNCOPWithinDays := 0
  daysSinceInterventionStarted := 0
  interventionContinues := False
  councilDisapprovesWithin180Days := False
  councilApprovedWithin180Days := False
  councilReviewsInterventionRegularly := False

theorem section100_inappropriate_intervention_steps_are_invalid :
    ¬ section100_inappropriate_intervention_steps.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    section100_inappropriate_intervention_steps]

/-- A provincial failure in relation to an obligation with no constitutional
or legislative source is not a section 100 intervention trigger. -/
def section100_failure_without_constitutional_or_legislative_source :
    NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := False
  obligationArisesUnderLegislation := False
  interventionStepsAreAppropriateAndEnsureFulfilment := False
  directiveIssued := False
  directiveDescribesExtentOfFailure := False
  directiveStatesRequiredSteps := False
  responsibilityAssumed := False
  responsibilityAssumedOnlyToNecessaryExtent := False
  ground := .essentialNationalOrMinimumServiceStandards
  maintainsEssentialNationalStandards := False
  meetsEstablishedMinimumServiceStandards := False
  maintainsEconomicUnity := False
  maintainsNationalSecurity := False
  preventsUnreasonablePrejudiceToProvinceOrCountry := False
  writtenNoticeSubmittedToNCOP := False
  noticeToNCOPWithinDays := 0
  daysSinceInterventionStarted := 0
  interventionContinues := False
  councilDisapprovesWithin180Days := False
  councilApprovedWithin180Days := False
  councilReviewsInterventionRegularly := False

theorem section100_failure_without_constitutional_or_legislative_source_is_invalid :
    ¬ section100_failure_without_constitutional_or_legislative_source.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    section100_failure_without_constitutional_or_legislative_source]

/-- Section 100(1)(b): assumed responsibility is bounded by a listed ground and necessity. -/
theorem section100_assumption_requires_ground_and_necessity
    (i : NationalProvincialIntervention) (h : i.procedurallyValid)
    (hAssumes : i.responsibilityAssumed) :
    i.groundSatisfied ∧ i.responsibilityAssumedOnlyToNecessaryExtent :=
  h.2.2.1 hAssumes

/-- Section 100(2)(a): when the national executive assumes responsibility
under subsection (1)(b), written notice must reach the NCOP within 14 days
after the intervention began. -/
theorem section100_assumed_responsibility_requires_written_notice_within_14_days
    (i : NationalProvincialIntervention) (h : i.procedurallyValid)
    (hAssumes : i.responsibilityAssumed) :
    i.writtenNoticeSubmittedToNCOP ∧ i.noticeToNCOPWithinDays ≤ 14 :=
  h.2.2.2.1 hAssumes

/-- Section 100(2)(b): an intervention under subsection (1)(b) cannot
continue beyond 180 days unless the NCOP has approved it. -/
theorem section100_intervention_continuing_after_180_days_requires_ncop_approval
    (i : NationalProvincialIntervention) (h : i.procedurallyValid)
    (hContinues : i.interventionContinues)
    (h180DaysElapsed : i.daysSinceInterventionStarted ≥ 180) :
    i.councilApprovedWithin180Days := by
  have hNoNonapproval := (h.2.2.2.2 hContinues).2.1
  by_cases hApproved : i.councilApprovedWithin180Days
  · exact hApproved
  · exact False.elim (hNoNonapproval ⟨h180DaysElapsed, hApproved⟩)

/-- Section 100(2)(b): once the NCOP disapproves an intervention within
the 180-day period, that intervention must end; the prohibition persists
even if the model's elapsed-day count later exceeds 180. -/
theorem section100_intervention_must_end_after_ncop_disapproval
    (i : NationalProvincialIntervention) (h : i.procedurallyValid)
    (hDisapproved : i.councilDisapprovesWithin180Days) :
    ¬ i.interventionContinues := by
  intro hContinues
  exact (h.2.2.2.2 hContinues).2.2.1 hDisapproved

/-- A disapproved intervention may remain a valid historical record once
it has ended; disapproval does not invalidate the fact of the earlier
intervention. -/
def section100_disapproved_intervention_that_has_ended :
    NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := True
  obligationArisesUnderLegislation := False
  interventionStepsAreAppropriateAndEnsureFulfilment := True
  directiveIssued := False
  directiveDescribesExtentOfFailure := False
  directiveStatesRequiredSteps := False
  responsibilityAssumed := False
  responsibilityAssumedOnlyToNecessaryExtent := False
  ground := .essentialNationalOrMinimumServiceStandards
  maintainsEssentialNationalStandards := False
  meetsEstablishedMinimumServiceStandards := False
  maintainsEconomicUnity := False
  maintainsNationalSecurity := False
  preventsUnreasonablePrejudiceToProvinceOrCountry := False
  writtenNoticeSubmittedToNCOP := False
  noticeToNCOPWithinDays := 0
  daysSinceInterventionStarted := 181
  interventionContinues := False
  councilDisapprovesWithin180Days := True
  councilApprovedWithin180Days := False
  councilReviewsInterventionRegularly := False

theorem section100_disapproved_intervention_that_has_ended_is_valid :
    section100_disapproved_intervention_that_has_ended.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    section100_disapproved_intervention_that_has_ended]

/-- A prior NCOP disapproval within 180 days still bars continuation
after the elapsed-day count has advanced beyond 180. -/
def section100_intervention_continuing_after_prior_disapproval :
    NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := True
  obligationArisesUnderLegislation := False
  interventionStepsAreAppropriateAndEnsureFulfilment := True
  directiveIssued := False
  directiveDescribesExtentOfFailure := False
  directiveStatesRequiredSteps := False
  responsibilityAssumed := False
  responsibilityAssumedOnlyToNecessaryExtent := False
  ground := .essentialNationalOrMinimumServiceStandards
  maintainsEssentialNationalStandards := False
  meetsEstablishedMinimumServiceStandards := False
  maintainsEconomicUnity := False
  maintainsNationalSecurity := False
  preventsUnreasonablePrejudiceToProvinceOrCountry := False
  writtenNoticeSubmittedToNCOP := False
  noticeToNCOPWithinDays := 0
  daysSinceInterventionStarted := 181
  interventionContinues := True
  councilDisapprovesWithin180Days := True
  councilApprovedWithin180Days := False
  councilReviewsInterventionRegularly := True

theorem section100_intervention_continuing_after_prior_disapproval_is_invalid :
    ¬ section100_intervention_continuing_after_prior_disapproval.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    section100_intervention_continuing_after_prior_disapproval]

/-- Section 100(2)(b): a continuing intervention at day 181 without NCOP
approval is invalid, even if the Council did not earlier disapprove it. -/
def section100_unapproved_intervention_continuing_after_180_days :
    NationalProvincialIntervention where
  provinceFailsToFulfilExecutiveObligation := True
  obligationArisesUnderConstitution := True
  obligationArisesUnderLegislation := False
  interventionStepsAreAppropriateAndEnsureFulfilment := True
  directiveIssued := False
  directiveDescribesExtentOfFailure := False
  directiveStatesRequiredSteps := False
  responsibilityAssumed := False
  responsibilityAssumedOnlyToNecessaryExtent := False
  ground := .essentialNationalOrMinimumServiceStandards
  maintainsEssentialNationalStandards := False
  meetsEstablishedMinimumServiceStandards := False
  maintainsEconomicUnity := False
  maintainsNationalSecurity := False
  preventsUnreasonablePrejudiceToProvinceOrCountry := False
  writtenNoticeSubmittedToNCOP := False
  noticeToNCOPWithinDays := 0
  daysSinceInterventionStarted := 181
  interventionContinues := True
  councilDisapprovesWithin180Days := False
  councilApprovedWithin180Days := False
  councilReviewsInterventionRegularly := True

theorem section100_unapproved_intervention_continuing_after_180_days_is_invalid :
    ¬ section100_unapproved_intervention_continuing_after_180_days.procedurallyValid := by
  simp [NationalProvincialIntervention.procedurallyValid,
    section100_unapproved_intervention_continuing_after_180_days]

/-! ## Direct proof anchors: presidential decisions and no-confidence motions (Sections 101–102) -/

/-- Section 101(1): either statutory basis independently triggers the writing requirement. -/
theorem section101_statutory_decision_must_be_written
    (d : PresidentialDecisionForm) (h : d.compliant)
    (hStatutory : d.takenUnderLegislation) :
    d.decisionInWriting := h.1 (Or.inl hStatutory)

theorem section101_decision_with_legal_consequences_must_be_written
    (d : PresidentialDecisionForm) (h : d.compliant)
    (hConsequences : d.hasLegalConsequences) :
    d.decisionInWriting := h.1 (Or.inr hConsequences)

/-- Section 101(2): an assigned-function decision requires the relevant Cabinet countersignature. -/
theorem section101_assigned_function_decision_requires_countersignature
    (d : PresidentialDecisionForm) (h : d.compliant)
    (hWritten : d.decisionInWriting)
    (hAssigned : d.concernsFunctionAssignedToOtherCabinetMember) :
    d.countersignedByAssignedCabinetMember :=
  h.2.1 ⟨hWritten, hAssigned⟩

/-- Subsection (2) attaches the countersignature requirement only to a
written decision concerning a function assigned to the countersigning
Cabinet member. -/
theorem section101_countersignature_is_limited_to_written_assigned_decisions
    (d : PresidentialDecisionForm) (h : d.compliant)
    (hWritten : d.decisionInWriting)
    (hAssigned : d.concernsFunctionAssignedToOtherCabinetMember) :
    d.countersignedByAssignedCabinetMember :=
  h.2.1 ⟨hWritten, hAssigned⟩

/-- Section 101(3): an existing subordinate instrument must be
accessible to the public. The duty is not imposed where no such instrument
exists. -/
theorem section101_existing_subordinate_instrument_must_be_accessible
    (d : PresidentialDecisionForm) (h : d.compliant)
    (hExists : d.subordinateInstrumentsExist) :
    d.subordinateInstrumentsPubliclyAccessible :=
  h.2.2.1 hExists

/-- Section 101(4)(a): tabling requirements apply to an existing instrument
where national legislation specifies them. -/
theorem section101_existing_instrument_must_be_tabled_when_legislation_requires
    (d : PresidentialDecisionForm) (h : d.compliant)
    (hExists : d.subordinateInstrumentsExist)
    (hSpecified : d.legislationSpecifiesTablingRequirements) :
    d.subordinateInstrumentsTabledAsRequired :=
  h.2.2.2.1 ⟨hExists, hSpecified⟩

/-- Section 101(4)(b): approval requirements apply to an existing instrument
where national legislation specifies them. -/
theorem section101_existing_instrument_must_be_approved_when_legislation_requires
    (d : PresidentialDecisionForm) (h : d.compliant)
    (hExists : d.subordinateInstrumentsExist)
    (hSpecified : d.legislationSpecifiesApprovalRequirements) :
    d.subordinateInstrumentsApprovedAsRequired :=
  h.2.2.2.2 ⟨hExists, hSpecified⟩

/-- If no subordinate instrument exists, the accessibility, tabling and
approval duties in section 101(3)–(4) do not manufacture an instrument or
impose duties on a nonexistent one. -/
def section101_no_subordinate_instrument : PresidentialDecisionForm where
  takenUnderLegislation := False
  hasLegalConsequences := False
  decisionInWriting := False
  concernsFunctionAssignedToOtherCabinetMember := False
  countersignedByAssignedCabinetMember := False
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTablingRequirements := True
  subordinateInstrumentsTabledAsRequired := False
  legislationSpecifiesApprovalRequirements := True
  subordinateInstrumentsApprovedAsRequired := False

theorem section101_no_subordinate_instrument_is_compliant :
    section101_no_subordinate_instrument.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_no_subordinate_instrument]

/-- An existing subordinate instrument that is not publicly accessible is
not compliant with section 101(3). -/
def section101_inaccessible_existing_subordinate_instrument :
    PresidentialDecisionForm where
  takenUnderLegislation := False
  hasLegalConsequences := False
  decisionInWriting := False
  concernsFunctionAssignedToOtherCabinetMember := False
  countersignedByAssignedCabinetMember := False
  subordinateInstrumentsExist := True
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTablingRequirements := False
  subordinateInstrumentsTabledAsRequired := False
  legislationSpecifiesApprovalRequirements := False
  subordinateInstrumentsApprovedAsRequired := False

theorem section101_inaccessible_existing_subordinate_instrument_is_invalid :
    ¬ section101_inaccessible_existing_subordinate_instrument.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_inaccessible_existing_subordinate_instrument]

/-- Positive witness: a presidential decision satisfying both writing
triggers and the assigned-function countersignature condition, together
with a publicly accessible subordinate instrument that meets enacted
tabling and approval requirements. -/
def section101_compliant_presidential_decision :
    PresidentialDecisionForm where
  takenUnderLegislation := True
  hasLegalConsequences := True
  decisionInWriting := True
  concernsFunctionAssignedToOtherCabinetMember := True
  countersignedByAssignedCabinetMember := True
  subordinateInstrumentsExist := True
  subordinateInstrumentsPubliclyAccessible := True
  legislationSpecifiesTablingRequirements := True
  subordinateInstrumentsTabledAsRequired := True
  legislationSpecifiesApprovalRequirements := True
  subordinateInstrumentsApprovedAsRequired := True

theorem section101_compliant_presidential_decision_is_compliant :
    section101_compliant_presidential_decision.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_compliant_presidential_decision]

/-- Countermodel: a decision taken in terms of legislation cannot be
unwritten, even if it has no other trigger. -/
def section101_unwritten_statutory_decision :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    hasLegalConsequences := False
    decisionInWriting := False }

theorem section101_unwritten_statutory_decision_is_invalid :
    ¬ section101_unwritten_statutory_decision.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_unwritten_statutory_decision,
    section101_compliant_presidential_decision]

/-- Countermodel: a decision with legal consequences must be written
even when it is not taken in terms of legislation. -/
def section101_unwritten_legal_consequence_decision :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    takenUnderLegislation := False
    decisionInWriting := False }

theorem section101_unwritten_legal_consequence_decision_is_invalid :
    ¬ section101_unwritten_legal_consequence_decision.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_unwritten_legal_consequence_decision,
    section101_compliant_presidential_decision]

/-- Countermodel: a decision concerning a function assigned to another
Cabinet member requires that member's countersignature. -/
def section101_assigned_function_without_countersignature :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    countersignedByAssignedCabinetMember := False }

theorem section101_assigned_function_without_countersignature_is_invalid :
    ¬ section101_assigned_function_without_countersignature.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_assigned_function_without_countersignature,
    section101_compliant_presidential_decision]

/-- Countermodel: an existing subordinate instrument must be tabled
where national legislation specifies a tabling requirement. -/
def section101_instrument_not_tabled_when_required :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    subordinateInstrumentsTabledAsRequired := False }

theorem section101_instrument_not_tabled_when_required_is_invalid :
    ¬ section101_instrument_not_tabled_when_required.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_instrument_not_tabled_when_required,
    section101_compliant_presidential_decision]

/-- Countermodel: an existing subordinate instrument must be approved
where national legislation specifies an approval requirement. -/
def section101_instrument_not_approved_when_required :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    subordinateInstrumentsApprovedAsRequired := False }

theorem section101_instrument_not_approved_when_required_is_invalid :
    ¬ section101_instrument_not_approved_when_required.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_instrument_not_approved_when_required,
    section101_compliant_presidential_decision]

/-- Where national legislation has specified neither tabling nor
approval requirements, section 101(4) imposes neither conditional duty. -/
def section101_no_optional_tabulation_or_approval_rules :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    legislationSpecifiesTablingRequirements := False
    subordinateInstrumentsTabledAsRequired := False
    legislationSpecifiesApprovalRequirements := False
    subordinateInstrumentsApprovedAsRequired := False }

theorem section101_no_optional_tabulation_or_approval_rules_is_compliant :
    section101_no_optional_tabulation_or_approval_rules.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_no_optional_tabulation_or_approval_rules,
    section101_compliant_presidential_decision]

/-- The writing duty does not arise where neither statutory basis nor
legal consequences is present. -/
def section101_decision_without_either_writing_trigger :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    takenUnderLegislation := False
    hasLegalConsequences := False
    decisionInWriting := False }

theorem section101_decision_without_either_writing_trigger_is_compliant :
    section101_decision_without_either_writing_trigger.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_decision_without_either_writing_trigger,
    section101_compliant_presidential_decision]

/-- The countersignature condition is not triggered for a decision that
does not concern a function assigned to another Cabinet member. -/
def section101_unassigned_function_decision_without_countersignature :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    concernsFunctionAssignedToOtherCabinetMember := False
    countersignedByAssignedCabinetMember := False }

theorem section101_unassigned_function_decision_without_countersignature_is_compliant :
    section101_unassigned_function_decision_without_countersignature.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_unassigned_function_decision_without_countersignature,
    section101_compliant_presidential_decision]

/-- If neither writing trigger applies and the President does not voluntarily
write the decision, subsection (2) does not create a countersignature duty,
even when the subject function is assigned to another Cabinet member. -/
def section101_unwritten_assigned_function_decision_without_countersignature :
    PresidentialDecisionForm :=
  { section101_compliant_presidential_decision with
    takenUnderLegislation := False
    hasLegalConsequences := False
    decisionInWriting := False
    concernsFunctionAssignedToOtherCabinetMember := True
    countersignedByAssignedCabinetMember := False }

theorem section101_unwritten_assigned_function_decision_without_countersignature_is_compliant :
    section101_unwritten_assigned_function_decision_without_countersignature.compliant := by
  simp [PresidentialDecisionForm.compliant,
    section101_unwritten_assigned_function_decision_without_countersignature,
    section101_compliant_presidential_decision]

theorem section101_writing_trigger_is_disjunction
    (d : PresidentialDecisionForm) (h : d.compliant) :
    (d.takenUnderLegislation ∨ d.hasLegalConsequences) → d.decisionInWriting :=
  h.1

/-- Section 102: the supporting vote cannot exceed the Assembly membership and must exceed one half of all members. -/
theorem section102_no_confidence_requires_bounded_absolute_majority
    (m : NationalExecutiveNoConfidence) (h : m.valid) :
    m.votesFor ≤ m.totalNationalAssemblyMembers ∧
      m.votesFor * 2 > m.totalNationalAssemblyMembers :=
  ⟨h.1, h.2.1⟩

/-- Section 102(1): a motion against the Cabinet excluding the President requires reconstitution. -/
theorem section102_cabinet_no_confidence_requires_reconstitution
    (m : NationalExecutiveNoConfidence) (h : m.valid)
    (hCabinet : m.motionTargetsCabinetExcludingPresident) :
    m.presidentReconstitutesCabinet := h.2.2.1 hCabinet

/-- Section 102(2): a motion against the President requires resignation of the President, Cabinet and Deputy Ministers. -/
theorem section102_presidential_no_confidence_requires_resignation
    (m : NationalExecutiveNoConfidence) (h : m.valid)
    (hPresident : m.motionTargetsPresident) :
    m.presidentResigns ∧ m.otherCabinetMembersResign ∧
      m.deputyMinistersResign := by
  have hConsequences := h.2.2.2.1 hPresident
  exact ⟨hConsequences.1, hConsequences.2.1, hConsequences.2.2.1⟩


/-- Valid section 102(1) motion: a majority of the full Assembly supports
no confidence in the Cabinet excluding the President, and the President
reconstitutes the Cabinet. This branch does not impose the subsection (2)
resignation consequence. -/
def section102_valid_cabinet_only_no_confidence : NationalExecutiveNoConfidence where
  votesFor := 51
  totalNationalAssemblyMembers := 100
  motionTargetsPresident := False
  motionTargetsCabinetExcludingPresident := True
  presidentReconstitutesCabinet := True
  presidentResigns := False
  otherCabinetMembersResign := False
  deputyMinistersResign := False

theorem section102_valid_cabinet_only_no_confidence_is_valid :
    section102_valid_cabinet_only_no_confidence.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_valid_cabinet_only_no_confidence]

/-- Valid section 102(2) motion: a majority supports no confidence in the
President, requiring the President, other Cabinet members and Deputy
Ministers to resign. -/
def section102_valid_presidential_no_confidence : NationalExecutiveNoConfidence where
  votesFor := 51
  totalNationalAssemblyMembers := 100
  motionTargetsPresident := True
  motionTargetsCabinetExcludingPresident := False
  presidentReconstitutesCabinet := False
  presidentResigns := True
  otherCabinetMembersResign := True
  deputyMinistersResign := True

theorem section102_valid_presidential_no_confidence_is_valid :
    section102_valid_presidential_no_confidence.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_valid_presidential_no_confidence]

/-- Exactly half of the full Assembly is not a majority of all members. -/
def section102_exactly_half_votes_is_insufficient : NationalExecutiveNoConfidence where
  votesFor := 50
  totalNationalAssemblyMembers := 100
  motionTargetsPresident := False
  motionTargetsCabinetExcludingPresident := True
  presidentReconstitutesCabinet := True
  presidentResigns := False
  otherCabinetMembersResign := False
  deputyMinistersResign := False

theorem section102_exactly_half_votes_is_invalid :
    ¬ section102_exactly_half_votes_is_insufficient.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_exactly_half_votes_is_insufficient]

/-- A successful Cabinet-only motion cannot be followed by the President
simply retaining the existing Cabinet unchanged. -/
def section102_cabinet_motion_without_reconstitution : NationalExecutiveNoConfidence where
  votesFor := 51
  totalNationalAssemblyMembers := 100
  motionTargetsPresident := False
  motionTargetsCabinetExcludingPresident := True
  presidentReconstitutesCabinet := False
  presidentResigns := False
  otherCabinetMembersResign := False
  deputyMinistersResign := False

theorem section102_cabinet_motion_without_reconstitution_is_invalid :
    ¬ section102_cabinet_motion_without_reconstitution.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_cabinet_motion_without_reconstitution]

/-- A successful no-confidence motion against the President includes
resignation of Deputy Ministers as well as the President and other Cabinet
members. -/
def section102_presidential_motion_without_deputy_minister_resignation :
    NationalExecutiveNoConfidence where
  votesFor := 51
  totalNationalAssemblyMembers := 100
  motionTargetsPresident := True
  motionTargetsCabinetExcludingPresident := False
  presidentReconstitutesCabinet := False
  presidentResigns := True
  otherCabinetMembersResign := True
  deputyMinistersResign := False

theorem section102_presidential_motion_without_deputy_minister_resignation_is_invalid :
    ¬ section102_presidential_motion_without_deputy_minister_resignation.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_presidential_motion_without_deputy_minister_resignation]

/-- The two constitutionally distinct no-confidence motion targets cannot
be represented as one simultaneous motion category. -/
def section102_motion_targets_both_categories : NationalExecutiveNoConfidence where
  votesFor := 51
  totalNationalAssemblyMembers := 100
  motionTargetsPresident := True
  motionTargetsCabinetExcludingPresident := True
  presidentReconstitutesCabinet := True
  presidentResigns := True
  otherCabinetMembersResign := True
  deputyMinistersResign := True

theorem section102_motion_targets_both_categories_is_invalid :
    ¬ section102_motion_targets_both_categories.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_motion_targets_both_categories]

/-- A successful motion against the President is invalid if the President
does not resign, independently of the other resignation consequences. -/
def section102_presidential_motion_without_president_resignation :
    NationalExecutiveNoConfidence :=
  { section102_valid_presidential_no_confidence with
    presidentResigns := False }

theorem section102_presidential_motion_without_president_resignation_is_invalid :
    ¬ section102_presidential_motion_without_president_resignation.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_presidential_motion_without_president_resignation,
    section102_valid_presidential_no_confidence]

/-- A successful motion against the President is invalid if another
Cabinet member fails to resign, independently of the other consequences. -/
def section102_presidential_motion_without_other_cabinet_resignation :
    NationalExecutiveNoConfidence :=
  { section102_valid_presidential_no_confidence with
    otherCabinetMembersResign := False }

theorem section102_presidential_motion_without_other_cabinet_resignation_is_invalid :
    ¬ section102_presidential_motion_without_other_cabinet_resignation.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_presidential_motion_without_other_cabinet_resignation,
    section102_valid_presidential_no_confidence]

/-- A purported majority cannot contain more affirmative votes than
there are members of the National Assembly. -/
def section102_votes_exceed_assembly_members :
    NationalExecutiveNoConfidence :=
  { section102_valid_cabinet_only_no_confidence with
    votesFor := 101 }

theorem section102_votes_exceed_assembly_members_is_invalid :
    ¬ section102_votes_exceed_assembly_members.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_votes_exceed_assembly_members,
    section102_valid_cabinet_only_no_confidence]

/-- A record that targets neither constitutionally specified category is
not a valid section 102 no-confidence motion. -/
def section102_motion_without_valid_target :
    NationalExecutiveNoConfidence :=
  { section102_valid_cabinet_only_no_confidence with
    motionTargetsCabinetExcludingPresident := False }

theorem section102_motion_without_valid_target_is_invalid :
    ¬ section102_motion_without_valid_target.valid := by
  simp [NationalExecutiveNoConfidence.valid,
    section102_motion_without_valid_target,
    section102_valid_cabinet_only_no_confidence]

end SouthAfricaConstitution.Executive
