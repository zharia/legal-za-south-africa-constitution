import Lean
import SouthAfricaConstitution.Schedules

/-!
# Chapter 6: Provinces

The provincial model records the nine provinces, provincial legislative and
executive institutions, the Premier and Executive Council, provincial
constitutions, and the central national/provincial legislative-conflict rules.
-/

namespace SouthAfricaConstitution.Provinces

open SouthAfricaConstitution.Schedules

inductive Province where
  | easternCape
  | freeState
  | gauteng
  | kwaZuluNatal
  | limpopo
  | mpumalanga
  | northernCape
  | northWest
  | westernCape
  deriving DecidableEq, Repr

def provinces : List Province :=
  [ .easternCape, .freeState, .gauteng, .kwaZuluNatal, .limpopo
  , .mpumalanga, .northernCape, .northWest, .westernCape ]

theorem republic_has_nine_provinces : provinces.length = 9 := by rfl

/-- The Eleventh Amendment replaced the historical provincial name
"Northern Province" with "Limpopo" in section 103(1)(g). This small
lineage type keeps the former name historical rather than treating it as a
tenth or current province. -/
inductive EleventhAmendmentProvinceName where
  | northernProvince
  | limpopo
  deriving DecidableEq, Repr

def eleventhAmendmentProvinceName : EleventhAmendmentProvinceName := .limpopo

theorem eleventh_amendment_renames_northern_province_to_limpopo :
    eleventhAmendmentProvinceName = .limpopo := by rfl

theorem current_province_list_uses_limpopo_not_northern_province :
    Province.limpopo ∈ provinces := by simp [provinces]

/-- Ontology: `ZA-CONST:Competence`. Section 104(1)(b): the
four distinct textual bases for provincial legislation. Schedule 4 and
Schedule 5 remain separate categories; express national assignment and
constitutional contemplation are not collapsed into either Schedule. -/
inductive ProvincialLegislativeBasis where
  | schedule4ConcurrentMatter
  | schedule5ExclusiveProvincialMatter
  | expresslyAssignedByNationalLegislation
  | constitutionRequiresProvincialLegislation
  deriving DecidableEq, Repr

/-- Section 104(1): provincial legislative authority is vested in the
provincial legislature. The competence basis is separately represented,
rather than inferred from the fact of enactment. -/
structure ProvincialLegislativeAuthority where
  legislativeAuthorityVestedInProvincialLegislature : Prop
  basis : ProvincialLegislativeBasis
  actsWithinConstitutionalLimits : Prop
  withinSchedule4FunctionalArea : Prop
  withinSchedule5FunctionalArea : Prop
  expresslyAssignedByNationalLegislation : Prop
  constitutionEnvisagesProvincialLegislation : Prop

def ProvincialLegislativeAuthority.valid
    (a : ProvincialLegislativeAuthority) : Prop :=
  a.legislativeAuthorityVestedInProvincialLegislature ∧
  a.actsWithinConstitutionalLimits ∧
  (match a.basis with
   | .schedule4ConcurrentMatter => a.withinSchedule4FunctionalArea
   | .schedule5ExclusiveProvincialMatter => a.withinSchedule5FunctionalArea
   | .expresslyAssignedByNationalLegislation =>
       a.expresslyAssignedByNationalLegislation
   | .constitutionRequiresProvincialLegislation =>
       a.constitutionEnvisagesProvincialLegislation)

/-- Ontology: `ZA-CONST:Power`, `ZA-CONST:Procedure` and
`ZA-CONST:Competence`. Section 104(1)(a), (c) and subsections (2)–(5).
The model keeps the conditional provincial-constitution constraint, the
two-thirds request threshold, the alternative Schedule 4 incidental-power
classification grounds, and the two recommendation grounds distinct. -/
structure ProvincialLegislatureGeneralPowers where
  mayPassOrAmendProvincialConstitutionUnderSections142And143 : Prop
  provincialConstitutionPassedUnderSections142And143 : Prop
  mayPassProvincialLegislationOnSchedule4Matters : Prop
  mayPassProvincialLegislationOnSchedule5Matters : Prop
  mayPassProvincialLegislationOnMattersExpresslyAssignedByNationalLegislation : Prop
  mayPassProvincialLegislationOnMattersForWhichConstitutionEnvisagesProvincialLegislation : Prop
  provincialConstitutionExists : Prop
  boundOnlyByNationalConstitutionAndIfPassedProvincialConstitution : Prop
  actsInAccordanceWithNationalConstitution : Prop
  actsWithinLimitsOfNationalConstitution : Prop
  boundByProvincialConstitutionIfPassed : Prop
  actsInAccordanceWithProvincialConstitutionIfPassed : Prop
  actsWithinLimitsOfProvincialConstitutionIfPassed : Prop
  mayAssignAnyLegislativePowerToMunicipalCouncilInProvince : Prop
  mayRequestProvinceNameChange : Prop
  nameChangeResolutionVotesFor : Nat
  totalLegislatureMembers : Nat
  mayRecommendNationalLegislationOutsideCompetence : Prop
  mayRecommendLegislationWhereActOfParliamentPrevails : Prop
  provincialLegislationConcernsSchedule4Power : Prop
  matterReasonablyNecessaryForEffectiveExercise : Prop
  matterIncidentalToEffectiveExercise : Prop
  treatedAsSchedule4LegislationForAllPurposes : Prop

def ProvincialLegislatureGeneralPowers.valid
    (p : ProvincialLegislatureGeneralPowers) : Prop :=
  p.mayPassOrAmendProvincialConstitutionUnderSections142And143 ∧
  p.mayPassProvincialLegislationOnSchedule4Matters ∧
  p.mayPassProvincialLegislationOnSchedule5Matters ∧
  p.mayPassProvincialLegislationOnMattersExpresslyAssignedByNationalLegislation ∧
  p.mayPassProvincialLegislationOnMattersForWhichConstitutionEnvisagesProvincialLegislation ∧
  p.boundOnlyByNationalConstitutionAndIfPassedProvincialConstitution ∧
  p.actsInAccordanceWithNationalConstitution ∧
  p.actsWithinLimitsOfNationalConstitution ∧
  (p.provincialConstitutionExists →
    (p.provincialConstitutionPassedUnderSections142And143 ∧
     p.boundByProvincialConstitutionIfPassed ∧
     p.actsInAccordanceWithProvincialConstitutionIfPassed ∧
     p.actsWithinLimitsOfProvincialConstitutionIfPassed)) ∧
  p.mayAssignAnyLegislativePowerToMunicipalCouncilInProvince ∧
  (p.mayRequestProvinceNameChange →
    p.nameChangeResolutionVotesFor * 3 ≥ p.totalLegislatureMembers * 2 ∧
    p.nameChangeResolutionVotesFor ≤ p.totalLegislatureMembers) ∧
  p.mayRecommendNationalLegislationOutsideCompetence ∧
  p.mayRecommendLegislationWhereActOfParliamentPrevails ∧
  ((p.provincialLegislationConcernsSchedule4Power ∧
      (p.matterReasonablyNecessaryForEffectiveExercise ∨
       p.matterIncidentalToEffectiveExercise)) →
      p.treatedAsSchedule4LegislationForAllPurposes)

theorem section104_legislative_authority_is_vested_in_provincial_legislature
    (a : ProvincialLegislativeAuthority)
    (h : a.valid) :
    a.legislativeAuthorityVestedInProvincialLegislature := h.1

/-- Section 104(1)(a): a provincial legislature may pass a constitution
for its province or amend one passed in accordance with sections 142 and 143. -/
theorem section104_may_pass_or_amend_provincial_constitution
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayPassOrAmendProvincialConstitutionUnderSections142And143 := h.1

theorem section104_may_legislate_on_schedule4_matters
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayPassProvincialLegislationOnSchedule4Matters := by
  rcases h with ⟨_, hSchedule4, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hSchedule4

/-- Section 104(1)(b)(ii): provincial legislative authority extends to
matters within Schedule 5. -/
theorem section104_may_legislate_on_schedule5_matters
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayPassProvincialLegislationOnSchedule5Matters := by
  rcases h with ⟨_, _, hSchedule5, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hSchedule5

/-- Section 104(1)(b)(iii): an outside-schedule matter is included only
where national legislation expressly assigns it to the province. -/
theorem section104_outside_schedule_matter_requires_express_national_assignment
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayPassProvincialLegislationOnMattersExpresslyAssignedByNationalLegislation := by
  rcases h with ⟨_, _, _, hAssigned, _, _, _, _, _, _, _, _, _, _⟩
  exact hAssigned

/-- Section 104(1)(b)(iv): provincial legislative authority includes a
matter for which the Constitution envisages provincial legislation. -/
theorem section104_may_legislate_where_constitution_envisages_provincial_law
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayPassProvincialLegislationOnMattersForWhichConstitutionEnvisagesProvincialLegislation := by
  rcases h with ⟨_, _, _, _, hEnvisaged, _, _, _, _, _, _, _, _, _⟩
  exact hEnvisaged

/-- Each of the four Section 104(1)(b) jurisdictional routes is separately
represented; the routes are not collapsed into a generic legislative power. -/
theorem section104_all_four_provincial_legislative_subject_routes
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayPassProvincialLegislationOnSchedule4Matters ∧
    p.mayPassProvincialLegislationOnSchedule5Matters ∧
    p.mayPassProvincialLegislationOnMattersExpresslyAssignedByNationalLegislation ∧
    p.mayPassProvincialLegislationOnMattersForWhichConstitutionEnvisagesProvincialLegislation := by
  exact ⟨section104_may_legislate_on_schedule4_matters p h,
    section104_may_legislate_on_schedule5_matters p h,
    section104_outside_schedule_matter_requires_express_national_assignment p h,
    section104_may_legislate_where_constitution_envisages_provincial_law p h⟩

theorem section104_name_change_request_requires_two_thirds
    (p : ProvincialLegislatureGeneralPowers)
    (h : p.valid)
    (hRequest : p.mayRequestProvinceNameChange) :
    p.nameChangeResolutionVotesFor * 3 ≥ p.totalLegislatureMembers * 2 := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hRequestRule, _, _, _⟩
  exact (hRequestRule hRequest).1

theorem section104_name_change_votes_cannot_exceed_members
    (p : ProvincialLegislatureGeneralPowers)
    (h : p.valid)
    (hRequest : p.mayRequestProvinceNameChange) :
    p.nameChangeResolutionVotesFor ≤ p.totalLegislatureMembers := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hRequestRule, _, _, _⟩
  exact (hRequestRule hRequest).2

theorem section104_provincial_constitution_constraints_are_conditional
    (p : ProvincialLegislatureGeneralPowers)
    (h : p.valid)
    (hExists : p.provincialConstitutionExists) :
    p.provincialConstitutionPassedUnderSections142And143 ∧
    p.boundByProvincialConstitutionIfPassed ∧
    p.actsInAccordanceWithProvincialConstitutionIfPassed ∧
    p.actsWithinLimitsOfProvincialConstitutionIfPassed := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hProvincialRule, _, _, _, _, _⟩
  exact hProvincialRule hExists

/-- Section 104(1)(c): the provincial legislature may assign any of
its legislative powers to a Municipal Council in that province. -/
theorem section104_municipal_assignment_power_is_explicit
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayAssignAnyLegislativePowerToMunicipalCouncilInProvince := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hAssign, _, _, _, _⟩
  exact hAssign

/-- Section 104(5) preserves both grounds on which a provincial legislature
may recommend national legislation. -/
theorem section104_recommendation_powers_are_distinct
    (p : ProvincialLegislatureGeneralPowers) (h : p.valid) :
    p.mayRecommendNationalLegislationOutsideCompetence ∧
    p.mayRecommendLegislationWhereActOfParliamentPrevails := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hOutside, hPrevails, _⟩
  exact ⟨hOutside, hPrevails⟩

theorem section104_schedule4_incidental_legislation_classification
    (p : ProvincialLegislatureGeneralPowers)
    (h : p.valid)
    (hSchedule4 : p.provincialLegislationConcernsSchedule4Power)
    (hNecessaryOrIncidental :
      p.matterReasonablyNecessaryForEffectiveExercise ∨
      p.matterIncidentalToEffectiveExercise) :
    p.treatedAsSchedule4LegislationForAllPurposes := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hSchedule4Rule⟩
  exact hSchedule4Rule ⟨hSchedule4, hNecessaryOrIncidental⟩

/-- Section 105: a provincial legislature has 30–80 members, elected through
a nationally prescribed, proportional system based on the province's segment
of the common voters roll, with minimum voting age 18. -/
structure ProvincialLegislatureElection where
  numberOfMembers : Nat
  membersElectedUnderThatSystem : Prop
  electoralSystemPrescribedByNationalLegislation : Prop
  basedOnProvincialSegmentOfCommonVotersRoll : Prop
  minimumVotingAge : Nat
  generallyProportionalRepresentation : Prop
  membershipNumbersMayDifferAmongProvinces : Prop
  membershipNumberDeterminedByFormulaPrescribedInNationalLegislation : Prop

def ProvincialLegislatureElection.valid
    (e : ProvincialLegislatureElection) : Prop :=
  30 ≤ e.numberOfMembers ∧ e.numberOfMembers ≤ 80 ∧
  e.membersElectedUnderThatSystem ∧
  e.electoralSystemPrescribedByNationalLegislation ∧
  e.basedOnProvincialSegmentOfCommonVotersRoll ∧
  e.minimumVotingAge = 18 ∧
  e.generallyProportionalRepresentation ∧
  e.membershipNumbersMayDifferAmongProvinces ∧
  e.membershipNumberDeterminedByFormulaPrescribedInNationalLegislation

/-- Section 105(1): members are elected under the constitutionally
prescribed electoral system; the model keeps the election relation distinct
from the characteristics of that system. -/
theorem section105_members_are_elected_under_that_system
    (e : ProvincialLegislatureElection) (h : e.valid) :
    e.membersElectedUnderThatSystem := by
  rcases h with ⟨_, _, hElected, _, _, _, _, _, _⟩
  exact hElected

theorem section105_electoral_system_is_nationally_prescribed
    (e : ProvincialLegislatureElection) (h : e.valid) :
    e.electoralSystemPrescribedByNationalLegislation := by
  rcases h with ⟨_, _, _, hNational, _, _, _, _, _⟩
  exact hNational

theorem section105_electoral_system_uses_provincial_common_roll_segment
    (e : ProvincialLegislatureElection) (h : e.valid) :
    e.basedOnProvincialSegmentOfCommonVotersRoll := by
  rcases h with ⟨_, _, _, _, hRoll, _, _, _, _⟩
  exact hRoll

theorem section105_minimum_voting_age_is_eighteen
    (e : ProvincialLegislatureElection) (h : e.valid) :
    e.minimumVotingAge = 18 := by
  rcases h with ⟨_, _, _, _, _, hAge, _, _, _⟩
  exact hAge

theorem section105_system_generally_proportional
    (e : ProvincialLegislatureElection) (h : e.valid) :
    e.generallyProportionalRepresentation := by
  rcases h with ⟨_, _, _, _, _, _, hProportional, _, _⟩
  exact hProportional

/-- Section 105(2): the membership range, the permission for provincial
membership numbers to differ, and the prescribed formula are separate
constitutional elements. -/
theorem section105_membership_between_thirty_and_eighty
    (e : ProvincialLegislatureElection) (h : e.valid) :
    30 ≤ e.numberOfMembers ∧ e.numberOfMembers ≤ 80 :=
  ⟨h.1, h.2.1⟩

theorem section105_membership_numbers_may_differ_between_provinces
    (e : ProvincialLegislatureElection) (h : e.valid) :
    e.membershipNumbersMayDifferAmongProvinces := by
  rcases h with ⟨_, _, _, _, _, _, _, hMayDiffer, _⟩
  exact hMayDiffer

theorem section105_membership_formula_is_prescribed_by_national_law
    (e : ProvincialLegislatureElection) (h : e.valid) :
    e.membershipNumberDeterminedByFormulaPrescribedInNationalLegislation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hFormula⟩
  exact hFormula

/-- A reusable compliant witness with all non-numerical Section 105
conditions satisfied and an explicitly selected membership size. -/
def section105_valid_election_with_member_count
    (n : Nat) : ProvincialLegislatureElection where
  numberOfMembers := n
  membersElectedUnderThatSystem := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnProvincialSegmentOfCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := True
  membershipNumbersMayDifferAmongProvinces := True
  membershipNumberDeterminedByFormulaPrescribedInNationalLegislation := True

theorem section105_thirty_member_boundary_is_valid :
    (section105_valid_election_with_member_count 30).valid := by
  simp [ProvincialLegislatureElection.valid,
    section105_valid_election_with_member_count]

theorem section105_eighty_member_boundary_is_valid :
    (section105_valid_election_with_member_count 80).valid := by
  simp [ProvincialLegislatureElection.valid,
    section105_valid_election_with_member_count]

theorem section105_twenty_nine_members_is_invalid :
    ¬ (section105_valid_election_with_member_count 29).valid := by
  intro h
  exact (by decide : ¬ 30 ≤ 29) h.1

theorem section105_eighty_one_members_is_invalid :
    ¬ (section105_valid_election_with_member_count 81).valid := by
  intro h
  exact (by decide : ¬ 81 ≤ 80) h.2.1

def section105_wrong_voting_age_countermodel :
    ProvincialLegislatureElection :=
  { section105_valid_election_with_member_count 30 with
    minimumVotingAge := 17 }

theorem section105_seventeen_year_minimum_is_invalid :
    ¬ section105_wrong_voting_age_countermodel.valid := by
  simp [ProvincialLegislatureElection.valid,
    section105_wrong_voting_age_countermodel,
    section105_valid_election_with_member_count]

def provincialLegislatureTermYears : Nat := 5

theorem provincial_legislature_term_is_five_years :
    provincialLegislatureTermYears = 5 := by rfl

/-- Section 128: the provincial legislature elects the Premier from among its
members; a vacancy election is held within 30 days. -/
structure PremierElection where
  electedByProvincialLegislature : Prop
  candidateIsWomanOrMan : Prop
  electedFromAmongItsMembers : Prop
  electionAtFirstSittingAfterProvincialElection : Prop
  fillsPremierVacancy : Prop
  vacancyElectionWithinDays : Nat
  vacancyDateDeterminedByChiefJustice : Prop
  judgeDesignatedByChiefJusticePresides : Prop
  schedule3Process : Schedule3ElectionProcess
  schedule3Rules : Schedule3Rulemaking

def PremierElection.valid (e : PremierElection) : Prop :=
  e.electedByProvincialLegislature ∧
  (e.candidateIsWomanOrMan ∧ e.electedFromAmongItsMembers) ∧
  (e.electionAtFirstSittingAfterProvincialElection ∨
    e.fillsPremierVacancy) ∧
  (e.fillsPremierVacancy →
    e.vacancyDateDeterminedByChiefJustice ∧
    e.vacancyElectionWithinDays ≤ 30) ∧
  e.judgeDesignatedByChiefJusticePresides ∧
  e.schedule3Process.coveredElection = .provincialLegislaturePremier ∧
  e.schedule3Process.valid ∧ e.schedule3Rules.valid

structure PremierAssumptionOfOffice where
  daysAfterElection : Nat
  schedule2OathEvent : Schedule2OathEvent
  oathTakenBeforeAssumption : Prop

/-- Section 129 binds the Premier to the Premier/Acting Premier/Executive
Council office category in Schedule 2 and requires the oath or affirmation
to precede assumption of office within five days of election. -/
def PremierAssumptionOfOffice.valid (a : PremierAssumptionOfOffice) : Prop :=
  a.daysAfterElection ≤ 5 ∧
  a.schedule2OathEvent.office =
    .premierOrActingPremierOrProvincialExecutiveCouncilMember ∧
  a.schedule2OathEvent.valid ∧
  a.oathTakenBeforeAssumption

/-- Section 128: each express election safeguard is independently
recoverable from the clause-level validity predicate. -/
theorem section128_election_is_by_provincial_legislature
    (e : PremierElection) (h : e.valid) :
    e.electedByProvincialLegislature := h.1

theorem section128_candidate_is_woman_or_man
    (e : PremierElection) (h : e.valid) :
    e.candidateIsWomanOrMan := h.2.1.1

theorem section128_premier_is_elected_from_legislature_members
    (e : PremierElection) (h : e.valid) :
    e.electedFromAmongItsMembers := h.2.1.2

theorem section128_election_occurs_at_first_sitting_or_to_fill_vacancy
    (e : PremierElection) (h : e.valid) :
    e.electionAtFirstSittingAfterProvincialElection ∨ e.fillsPremierVacancy :=
  h.2.2.1

theorem section128_vacancy_election_date_is_determined_by_chief_justice
    (e : PremierElection) (h : e.valid)
    (hVacancy : e.fillsPremierVacancy) :
    e.vacancyDateDeterminedByChiefJustice :=
  (h.2.2.2.1 hVacancy).1

theorem section128_vacancy_election_within_thirty_days
    (e : PremierElection) (h : e.valid)
    (hVacancy : e.fillsPremierVacancy) :
    e.vacancyElectionWithinDays ≤ 30 :=
  (h.2.2.2.1 hVacancy).2

theorem section128_judge_designated_by_chief_justice_presides
    (e : PremierElection) (h : e.valid) :
    e.judgeDesignatedByChiefJusticePresides :=
  h.2.2.2.2.1

theorem section128_schedule3_part_a_procedure_applies
    (e : PremierElection) (h : e.valid) :
    e.schedule3Process.coveredElection = .provincialLegislaturePremier ∧
      e.schedule3Process.valid ∧ e.schedule3Rules.valid :=
  ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

/-- A valid Schedule 3 Part A process for electing a Premier by the
provincial legislature, including the provincial nomination signature
route and the single-candidate outcome. -/
def section128_valid_premier_schedule3_process : Schedule3ElectionProcess where
  coveredElection := .provincialLegislaturePremier
  meetingConstitutedUnderApplicableConstitutionalAndHouseRules := True
  presidingPersonAuthorisedForForum := True
  allNominatedCandidatesMeetApplicableConstitutionalEligibility := True
  nominationFormalities := {
    forum := .provincialLegislature
    nominationFormPrescribedByChiefJusticeRules := True
    signedByTwoNationalAssemblyMembers := False
    nationalAssemblySignatoriesAreMembers := False
    signedOnBehalfOfTwoProvincialDelegations := False
    ncopSignatoriesAuthorisedByProvincialDelegations := False
    signedByTwoRelevantProvincialLegislatureMembers := True
    provincialLegislatureSignatoriesAreMembers := True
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

def section128_valid_premier_schedule3_rules : Schedule3Rulemaking where
  chiefJusticePrescribesMeetingProcedure := True
  chiefJusticePrescribesPresidingAndAssistanceDuties := True
  chiefJusticePrescribesNominationForm := True
  chiefJusticePrescribesVotingMethod := True
  rulesMadeKnownAsChiefJusticeDetermines := True

theorem section128_valid_premier_schedule3_process_is_valid :
    section128_valid_premier_schedule3_process.valid := by
  simp [Schedule3ElectionProcess.valid,
    Schedule3NominationFormalities.valid,
    Schedule3NominationFormalities.signatureRouteValid,
    ElectionNomination.valid,
    Schedule3SingleCandidateElection.valid,
    Schedule3CoveredElection.forum,
    section128_valid_premier_schedule3_process]

theorem section128_valid_premier_schedule3_rules_are_valid :
    section128_valid_premier_schedule3_rules.valid := by
  simp [Schedule3Rulemaking.valid,
    section128_valid_premier_schedule3_rules]

/-- A Premier election meeting all section 128 requirements and the full
Schedule 3 Part A process. -/
def section128_valid_premier_election : PremierElection where
  electedByProvincialLegislature := True
  candidateIsWomanOrMan := True
  electedFromAmongItsMembers := True
  electionAtFirstSittingAfterProvincialElection := True
  fillsPremierVacancy := False
  vacancyElectionWithinDays := 0
  vacancyDateDeterminedByChiefJustice := False
  judgeDesignatedByChiefJusticePresides := True
  schedule3Process := section128_valid_premier_schedule3_process
  schedule3Rules := section128_valid_premier_schedule3_rules

theorem section128_valid_premier_election_is_valid :
    section128_valid_premier_election.valid := by
  refine ⟨True.intro, ⟨True.intro, True.intro⟩, Or.inl True.intro, ?_,
    True.intro, rfl,
    section128_valid_premier_schedule3_process_is_valid,
    section128_valid_premier_schedule3_rules_are_valid⟩
  intro hVacancy
  exact False.elim hVacancy

/-- The textually specified candidate class in section 128(1) is a
separate eligibility condition, not inferred merely from Assembly membership. -/
def section128_candidate_outside_textual_class : PremierElection :=
  { section128_valid_premier_election with candidateIsWomanOrMan := False }

theorem section128_candidate_outside_textual_class_is_invalid :
    ¬ section128_candidate_outside_textual_class.valid := by
  simp [PremierElection.valid, section128_candidate_outside_textual_class,
    section128_valid_premier_election]

/-- The legislature must itself elect the Premier; a purported election
by another actor does not satisfy section 128(1). -/
def section128_election_not_by_provincial_legislature : PremierElection :=
  { section128_valid_premier_election with
    electedByProvincialLegislature := False }

theorem section128_election_not_by_provincial_legislature_is_invalid :
    ¬ section128_election_not_by_provincial_legislature.valid := by
  simp [PremierElection.valid, section128_election_not_by_provincial_legislature,
    section128_valid_premier_election]

/-- Election from outside the provincial legislature is not an eligible
Premier election under section 128(1). -/
def section128_premier_not_from_legislature : PremierElection :=
  { section128_valid_premier_election with
    electedFromAmongItsMembers := False }

theorem section128_premier_not_from_legislature_is_invalid :
    ¬ section128_premier_not_from_legislature.valid := by
  simp [PremierElection.valid, section128_premier_not_from_legislature,
    section128_valid_premier_election]

/-- An election outside both the first-sitting and vacancy occasions is
not authorised by section 128(1). -/
def section128_election_without_required_occasion : PremierElection :=
  { section128_valid_premier_election with
    electionAtFirstSittingAfterProvincialElection := False }

theorem section128_election_without_required_occasion_is_invalid :
    ¬ section128_election_without_required_occasion.valid := by
  simp [PremierElection.valid, section128_election_without_required_occasion,
    section128_valid_premier_election]

/-- The presiding judge must be designated by the Chief Justice. -/
def section128_election_without_designated_judge : PremierElection :=
  { section128_valid_premier_election with
    judgeDesignatedByChiefJusticePresides := False }

theorem section128_election_without_designated_judge_is_invalid :
    ¬ section128_election_without_designated_judge.valid := by
  simp [PremierElection.valid, section128_election_without_designated_judge,
    section128_valid_premier_election]

/-- A Schedule 3 process for electing the National Assembly President may
itself be valid, but it cannot be substituted for the provincial Premier
election procedure. -/
def section128_wrong_national_assembly_schedule3_process :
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

theorem section128_wrong_national_assembly_schedule3_process_is_valid :
    section128_wrong_national_assembly_schedule3_process.valid := by
  simp [Schedule3ElectionProcess.valid,
    Schedule3NominationFormalities.valid,
    Schedule3NominationFormalities.signatureRouteValid,
    ElectionNomination.valid,
    Schedule3SingleCandidateElection.valid,
    Schedule3CoveredElection.forum,
    section128_wrong_national_assembly_schedule3_process]

def section128_premier_election_uses_wrong_schedule3_forum : PremierElection where
  electedByProvincialLegislature := True
  candidateIsWomanOrMan := True
  electedFromAmongItsMembers := True
  electionAtFirstSittingAfterProvincialElection := True
  fillsPremierVacancy := False
  vacancyElectionWithinDays := 0
  vacancyDateDeterminedByChiefJustice := False
  judgeDesignatedByChiefJusticePresides := True
  schedule3Process := section128_wrong_national_assembly_schedule3_process
  schedule3Rules := section128_valid_premier_schedule3_rules

theorem section128_premier_election_uses_wrong_schedule3_forum_is_invalid :
    ¬ section128_premier_election_uses_wrong_schedule3_forum.valid := by
  simp [PremierElection.valid,
    section128_premier_election_uses_wrong_schedule3_forum,
    section128_wrong_national_assembly_schedule3_process,
    section128_valid_premier_schedule3_rules,
    Schedule3Rulemaking.valid]

/-- A vacancy election on the thirtieth day is within the constitutional
outer limit when its date is determined by the Chief Justice. -/
def section128_vacancy_election_on_day_30 : PremierElection where
  electedByProvincialLegislature := True
  candidateIsWomanOrMan := True
  electedFromAmongItsMembers := True
  electionAtFirstSittingAfterProvincialElection := False
  fillsPremierVacancy := True
  vacancyElectionWithinDays := 30
  vacancyDateDeterminedByChiefJustice := True
  judgeDesignatedByChiefJusticePresides := True
  schedule3Process := section128_valid_premier_schedule3_process
  schedule3Rules := section128_valid_premier_schedule3_rules

theorem section128_vacancy_election_on_day_30_is_valid :
    section128_vacancy_election_on_day_30.valid := by
  simp [PremierElection.valid, section128_vacancy_election_on_day_30,
    Schedule3ElectionProcess.valid,
    Schedule3NominationFormalities.valid,
    Schedule3NominationFormalities.signatureRouteValid,
    ElectionNomination.valid,
    Schedule3SingleCandidateElection.valid,
    Schedule3CoveredElection.forum,
    Schedule3Rulemaking.valid,
    section128_valid_premier_schedule3_process,
    section128_valid_premier_schedule3_rules]

/-- A vacancy election on day 31 exceeds the constitutional deadline. -/
def section128_vacancy_election_on_day_31 : PremierElection where
  electedByProvincialLegislature := True
  candidateIsWomanOrMan := True
  electedFromAmongItsMembers := True
  electionAtFirstSittingAfterProvincialElection := False
  fillsPremierVacancy := True
  vacancyElectionWithinDays := 31
  vacancyDateDeterminedByChiefJustice := True
  judgeDesignatedByChiefJusticePresides := True
  schedule3Process := section128_valid_premier_schedule3_process
  schedule3Rules := section128_valid_premier_schedule3_rules

theorem section128_vacancy_election_on_day_31_is_invalid :
    ¬ section128_vacancy_election_on_day_31.valid := by
  simp [PremierElection.valid, section128_vacancy_election_on_day_31,
    section128_valid_premier_schedule3_process_is_valid,
    section128_valid_premier_schedule3_rules_are_valid]

/-- A vacancy election must use the date determined by the Chief Justice. -/
def section128_vacancy_election_without_chief_justice_date : PremierElection where
  electedByProvincialLegislature := True
  candidateIsWomanOrMan := True
  electedFromAmongItsMembers := True
  electionAtFirstSittingAfterProvincialElection := False
  fillsPremierVacancy := True
  vacancyElectionWithinDays := 20
  vacancyDateDeterminedByChiefJustice := False
  judgeDesignatedByChiefJusticePresides := True
  schedule3Process := section128_valid_premier_schedule3_process
  schedule3Rules := section128_valid_premier_schedule3_rules

theorem section128_vacancy_election_without_chief_justice_date_is_invalid :
    ¬ section128_vacancy_election_without_chief_justice_date.valid := by
  simp [PremierElection.valid,
    section128_vacancy_election_without_chief_justice_date,
    section128_valid_premier_schedule3_process_is_valid,
    section128_valid_premier_schedule3_rules_are_valid]

/-- Section 129: five-day assumption, oath/affirmation and Schedule 2 form. -/
theorem section129_assumption_within_five_days
    (a : PremierAssumptionOfOffice) (h : a.valid) :
    a.daysAfterElection ≤ 5 := h.1

theorem section129_oath_event_must_match_premier_schedule2_office
    (a : PremierAssumptionOfOffice) (h : a.valid) :
    a.schedule2OathEvent.office =
      .premierOrActingPremierOrProvincialExecutiveCouncilMember := h.2.1

theorem section129_schedule2_oath_form_required
    (a : PremierAssumptionOfOffice) (h : a.valid) :
    a.schedule2OathEvent.valid ∧ a.oathTakenBeforeAssumption :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- A valid Schedule 2 oath/affirmation event for a Premier, using
the executive-office commitments and the prescribed administering judge. -/
def section129_valid_premier_schedule2_oath_event : Schedule2OathEvent where
  office := .premierOrActingPremierOrProvincialExecutiveCouncilMember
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

theorem section129_valid_premier_schedule2_oath_event_is_valid :
    section129_valid_premier_schedule2_oath_event.valid := by
  simp [Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section129_valid_premier_schedule2_oath_event]

/-- The solemn-affirmation alternative is also valid for the Premier's
Schedule 2 commitment; the model does not force an oath invocation. -/
def section129_valid_premier_schedule2_affirmation_event : Schedule2OathEvent :=
  { section129_valid_premier_schedule2_oath_event with
    invocation := { form := .solemnAffirmation, saysSoHelpMeGod := false } }

theorem section129_valid_premier_schedule2_affirmation_event_is_valid :
    section129_valid_premier_schedule2_affirmation_event.valid := by
  simp [Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section129_valid_premier_schedule2_affirmation_event,
    section129_valid_premier_schedule2_oath_event]

/-- A Premier who assumes office within five days after taking the correct
Schedule 2 oath satisfies section 129. -/
def section129_valid_premier_assumption : PremierAssumptionOfOffice where
  daysAfterElection := 5
  schedule2OathEvent := section129_valid_premier_schedule2_oath_event
  oathTakenBeforeAssumption := True

theorem section129_valid_premier_assumption_is_valid :
    section129_valid_premier_assumption.valid := by
  refine ⟨by decide, rfl,
    section129_valid_premier_schedule2_oath_event_is_valid, True.intro⟩

/-- The solemn-affirmation route also satisfies section 129 at the
inclusive five-day boundary. -/
def section129_valid_premier_affirmation_assumption : PremierAssumptionOfOffice where
  daysAfterElection := 5
  schedule2OathEvent := section129_valid_premier_schedule2_affirmation_event
  oathTakenBeforeAssumption := True

theorem section129_valid_premier_affirmation_assumption_is_valid :
    section129_valid_premier_affirmation_assumption.valid := by
  refine ⟨by decide, rfl,
    section129_valid_premier_schedule2_affirmation_event_is_valid, True.intro⟩

/-- Assumption on the sixth day exceeds the section 129 deadline. -/
def section129_late_premier_assumption : PremierAssumptionOfOffice where
  daysAfterElection := 6
  schedule2OathEvent := section129_valid_premier_schedule2_oath_event
  oathTakenBeforeAssumption := True

theorem section129_late_premier_assumption_is_invalid :
    ¬ section129_late_premier_assumption.valid := by
  simp [PremierAssumptionOfOffice.valid,
    section129_late_premier_assumption]

/-- A valid Schedule 2 Minister oath event is not a substitute for the
Premier-specific office category required by section 129. -/
def section129_mismatched_minister_oath_event : Schedule2OathEvent where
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

theorem section129_mismatched_minister_oath_event_is_valid_schedule2_event :
    section129_mismatched_minister_oath_event.valid := by
  simp [Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section129_mismatched_minister_oath_event]

def section129_premier_uses_minister_oath_event : PremierAssumptionOfOffice where
  daysAfterElection := 3
  schedule2OathEvent := section129_mismatched_minister_oath_event
  oathTakenBeforeAssumption := True

theorem section129_premier_uses_minister_oath_event_is_invalid :
    ¬ section129_premier_uses_minister_oath_event.valid := by
  simp [PremierAssumptionOfOffice.valid,
    section129_premier_uses_minister_oath_event,
    section129_mismatched_minister_oath_event]

/-- The Schedule 2 form does not cure an oath taken only after the Premier
has already assumed office. -/
def section129_premier_assumes_before_oath : PremierAssumptionOfOffice where
  daysAfterElection := 3
  schedule2OathEvent := section129_valid_premier_schedule2_oath_event
  oathTakenBeforeAssumption := False

theorem section129_premier_assumes_before_oath_is_invalid :
    ¬ section129_premier_assumes_before_oath.valid := by
  simp [PremierAssumptionOfOffice.valid,
    section129_premier_assumes_before_oath,
    section129_valid_premier_schedule2_oath_event_is_valid]

structure PremierTermAndRemoval where
  termsCounted : Nat
  electedToFillVacancy : Prop
  partialVacancyPeriodExcluded : Prop
  removalProposed : Prop
  votesForRemoval : Nat
  totalLegislatureMembers : Nat
  removalGroundIsConstitutional : Prop

def PremierTermAndRemoval.valid (p : PremierTermAndRemoval) : Prop :=
  p.termsCounted ≤ 2 ∧
  (p.electedToFillVacancy → p.partialVacancyPeriodExcluded) ∧
  (p.removalProposed →
    p.votesForRemoval * 3 ≥ p.totalLegislatureMembers * 2 ∧
    p.removalGroundIsConstitutional)

/-- Section 132: the Premier heads an Executive Council of five to ten
members appointed from the provincial legislature. -/
structure ProvincialExecutiveCouncil where
  membersExcludingPremier : Nat
  allMembersFromProvincialLegislature : Prop
  appointedByPremier : Prop
  powersAndFunctionsAssigned : Prop

def ProvincialExecutiveCouncil.valid
    (c : ProvincialExecutiveCouncil) : Prop :=
  5 ≤ c.membersExcludingPremier ∧ c.membersExcludingPremier ≤ 10 ∧
  c.allMembersFromProvincialLegislature ∧ c.appointedByPremier ∧
  c.powersAndFunctionsAssigned

/-- Section 125(2): executive functions exercised by the Premier with the
Executive Council. -/
inductive ProvincialExecutiveFunction where
  | implementProvincialLegislation
  | implementNationalLegislationInSchedule4Or5
  | administerNationalLegislationAssignedByAct
  | developAndImplementProvincialPolicy
  | coordinateProvincialAdministration
  | prepareAndInitiateProvincialLegislation
  | otherConstitutionalOrStatutoryFunction
  deriving DecidableEq, Repr

def provincialExecutiveFunctions : List ProvincialExecutiveFunction :=
  [ .implementProvincialLegislation
  , .implementNationalLegislationInSchedule4Or5
  , .administerNationalLegislationAssignedByAct
  , .developAndImplementProvincialPolicy
  , .coordinateProvincialAdministration
  , .prepareAndInitiateProvincialLegislation
  , .otherConstitutionalOrStatutoryFunction ]

theorem section125_executive_function_catalogue_is_closed :
    provincialExecutiveFunctions.length = 7 ∧
    provincialExecutiveFunctions.Nodup := by
  constructor <;> decide

theorem section125_each_executive_function_category_is_enumerated
    (f : ProvincialExecutiveFunction) :
    f ∈ provincialExecutiveFunctions := by
  cases f <;> simp [provincialExecutiveFunctions]

structure ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority : Prop
  functionWithinSchedule4Or5FunctionalArea : Prop
  constitutionOrActProvidesOtherwise : Prop
  administrativeCapacityForFunction : Prop
  nationalGovernmentAssistsCapacityDevelopment : Prop
  capacityDisputeExists : Prop
  capacityDisputeReferredToNCOP : Prop
  daysToResolveDisputeAfterReferral : Nat

def ProvincialExecutiveCapacity.valid
    (c : ProvincialExecutiveCapacity) : Prop :=
  (c.exercisesSection125_2bExecutiveAuthority →
    (c.functionWithinSchedule4Or5FunctionalArea ∧
     ¬ c.constitutionOrActProvidesOtherwise ∧
     c.administrativeCapacityForFunction)) ∧
  c.nationalGovernmentAssistsCapacityDevelopment ∧
  (c.capacityDisputeExists →
    c.capacityDisputeReferredToNCOP ∧
    c.daysToResolveDisputeAfterReferral ≤ 30)

structure ProvincialExecutiveAccountability where
  collectivelyAccountableToLegislature : Prop
  individuallyAccountableToLegislature : Prop
  actsInAccordanceWithConstitution : Prop
  fullAndRegularReports : Prop

def ProvincialExecutiveAccountability.compliant
    (a : ProvincialExecutiveAccountability) : Prop :=
  a.collectivelyAccountableToLegislature ∧
  a.individuallyAccountableToLegislature ∧
  a.actsInAccordanceWithConstitution ∧ a.fullAndRegularReports

/-- Section 142–145: provincial constitutions require a two-thirds vote,
Constitutional Court certification, assent and publication. -/
structure ProvincialConstitutionAdoption where
  votesFor : Nat
  totalLegislatureMembers : Nat
  consistentWithNationalConstitution : Prop
  respectsSection1ValuesAndChapter3 : Prop
  withinProvincialCompetence : Prop
  certifiedByConstitutionalCourt : Prop
  assentedAndSignedByPremier : Prop
  publishedInGovernmentGazette : Prop

def ProvincialConstitutionAdoption.valid
    (c : ProvincialConstitutionAdoption) : Prop :=
  c.votesFor * 3 ≥ c.totalLegislatureMembers * 2 ∧
  c.consistentWithNationalConstitution ∧
  c.respectsSection1ValuesAndChapter3 ∧
  c.withinProvincialCompetence ∧
  c.certifiedByConstitutionalCourt ∧
  c.assentedAndSignedByPremier ∧ c.publishedInGovernmentGazette


/-! ## Provincial executive, intervention and constitutional provisions
(sections 126–145) -/


/-- Section 114: provincial legislative powers and mandatory executive
accountability/oversight mechanisms. -/
structure ProvincialBillIntroductionAndOversight where
  mayConsiderPassAmendOrRejectBills : Prop
  mayInitiateOrPrepareLegislation : Prop
  billIsMoneyBill : Prop
  mechanismsEnsureExecutiveOrgansAccountable : Prop
  oversightOfExecutiveAuthorityAndLegislationImplementation : Prop
  oversightOfProvincialOrgansOfState : Prop

def ProvincialBillIntroductionAndOversight.valid
    (b : ProvincialBillIntroductionAndOversight) : Prop :=
  b.mayConsiderPassAmendOrRejectBills ∧
  (b.mayInitiateOrPrepareLegislation → ¬ b.billIsMoneyBill) ∧
  b.mechanismsEnsureExecutiveOrgansAccountable ∧
  b.oversightOfExecutiveAuthorityAndLegislationImplementation ∧
  b.oversightOfProvincialOrgansOfState

/-- Section 119: only an Executive Council member, committee or legislature
member may introduce a Bill; only the finance MEC may introduce a money Bill. -/
structure ProvincialBillIntroduction where
  introducedByExecutiveCouncilMemberOrCommitteeOrLegislator : Prop
  billIsMoneyBill : Prop
  introducedByResponsibleFinanceMEC : Prop

def ProvincialBillIntroduction.valid
    (b : ProvincialBillIntroduction) : Prop :=
  b.introducedByExecutiveCouncilMemberOrCommitteeOrLegislator ∧
  (b.billIsMoneyBill → b.introducedByResponsibleFinanceMEC)

/-- Section 125: provincial executive authority is vested in the Premier,
exercised with the Executive Council, with provincial legislation
implementation reserved as an exclusive provincial executive power subject
to section 100. -/
structure ProvincialExecutiveAuthority where
  authorityVestedInPremier : Prop
  exercisedWithExecutiveCouncil : Prop
  provincialLegislationImplemented : Prop
  implementationOfProvincialLegislationExclusive : Prop
  subjectToSection100 : Prop
  actsInAccordanceWithNationalConstitution : Prop
  provincialConstitutionExists : Prop
  actsInAccordanceWithProvincialConstitution : Prop

def ProvincialExecutiveAuthority.valid
    (a : ProvincialExecutiveAuthority) : Prop :=
  a.authorityVestedInPremier ∧ a.exercisedWithExecutiveCouncil ∧
  a.provincialLegislationImplemented ∧
  a.implementationOfProvincialLegislationExclusive ∧ a.subjectToSection100 ∧
  a.actsInAccordanceWithNationalConstitution ∧
  (a.provincialConstitutionExists →
    a.actsInAccordanceWithProvincialConstitution)

/-- Section 126: MEC-to-municipality assignments require an agreement,
consistency with the enabling Act and proclamation by the Premier. -/
structure ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember : Prop
  recipientIsMunicipalCouncil : Prop
  functionConferredByParliamentaryOrProvincialAct : Prop
  agreementWithMunicipalCouncil : Prop
  consistentWithEnablingAct : Prop
  proclaimedByPremier : Prop

/-- Section 126 requires the assigning actor and recipient to be the
specified provincial Executive Council member and Municipal Council, in
addition to the Act-based, agreement, consistency and proclamation rules. -/
def ProvincialFunctionAssignment.valid
    (a : ProvincialFunctionAssignment) : Prop :=
  a.assignmentMadeByExecutiveCouncilMember ∧
  a.recipientIsMunicipalCouncil ∧
  a.functionConferredByParliamentaryOrProvincialAct ∧
  a.agreementWithMunicipalCouncil ∧
  a.consistentWithEnablingAct ∧ a.proclaimedByPremier

/-- Section 125: direct theorem anchors for vesting, joint exercise,
administrative capacity, the NCOP dispute deadline and exclusive
implementation of provincial legislation. -/
theorem section125_authority_is_vested_in_premier
    (a : ProvincialExecutiveAuthority) (h : a.valid) :
    a.authorityVestedInPremier := h.1

theorem section125_authority_is_exercised_with_executive_council
    (a : ProvincialExecutiveAuthority) (h : a.valid) :
    a.exercisedWithExecutiveCouncil := h.2.1

theorem section125_schedule4_or_5_function_requires_area_no_exception_and_capacity
    (c : ProvincialExecutiveCapacity) (h : c.valid)
    (hExercisesAuthority : c.exercisesSection125_2bExecutiveAuthority) :
    c.functionWithinSchedule4Or5FunctionalArea ∧
    ¬ c.constitutionOrActProvidesOtherwise ∧
    c.administrativeCapacityForFunction :=
  h.1 hExercisesAuthority

theorem section125_schedule4_or_5_function_requires_capacity
    (c : ProvincialExecutiveCapacity) (h : c.valid)
    (hExercisesAuthority : c.exercisesSection125_2bExecutiveAuthority) :
    c.administrativeCapacityForFunction :=
  (section125_schedule4_or_5_function_requires_area_no_exception_and_capacity
    c h hExercisesAuthority).2.2

theorem section125_national_government_must_assist_capacity_development
    (c : ProvincialExecutiveCapacity) (h : c.valid) :
    c.nationalGovernmentAssistsCapacityDevelopment := h.2.1

theorem section125_capacity_dispute_must_be_referred_and_resolved_within_thirty_days
    (c : ProvincialExecutiveCapacity) (h : c.valid)
    (hDispute : c.capacityDisputeExists) :
    c.capacityDisputeReferredToNCOP ∧
      c.daysToResolveDisputeAfterReferral ≤ 30 :=
  h.2.2 hDispute

/-- A province may lack capacity for a particular Schedule 4/5 function;
the constitutional limit is that it may not exercise the corresponding
section 125(2)(b) executive authority without that capacity. -/
def section125_no_capacity_no_authority_countermodel :
    ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority := False
  functionWithinSchedule4Or5FunctionalArea := False
  constitutionOrActProvidesOtherwise := False
  administrativeCapacityForFunction := False
  nationalGovernmentAssistsCapacityDevelopment := True
  capacityDisputeExists := False
  capacityDisputeReferredToNCOP := False
  daysToResolveDisputeAfterReferral := 0

theorem section125_no_capacity_no_authority_countermodel_is_valid :
    section125_no_capacity_no_authority_countermodel.valid := by
  simp [ProvincialExecutiveCapacity.valid,
    section125_no_capacity_no_authority_countermodel]

/-- Countermodel: the province cannot claim section 125(2)(b) authority for
a function for which it lacks the administrative capacity to assume effective
responsibility. -/
def section125_authority_without_capacity_countermodel :
    ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority := True
  functionWithinSchedule4Or5FunctionalArea := True
  constitutionOrActProvidesOtherwise := False
  administrativeCapacityForFunction := False
  nationalGovernmentAssistsCapacityDevelopment := True
  capacityDisputeExists := False
  capacityDisputeReferredToNCOP := False
  daysToResolveDisputeAfterReferral := 0

theorem section125_authority_without_capacity_is_invalid :
    ¬ section125_authority_without_capacity_countermodel.valid := by
  simp [ProvincialExecutiveCapacity.valid,
    section125_authority_without_capacity_countermodel]

/-- The Schedule 4/5 route is unavailable where the Constitution or an
Act of Parliament provides otherwise, even if the province has capacity. -/
def section125_schedule_implementation_with_constitutional_exception :
    ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority := True
  functionWithinSchedule4Or5FunctionalArea := True
  constitutionOrActProvidesOtherwise := True
  administrativeCapacityForFunction := True
  nationalGovernmentAssistsCapacityDevelopment := True
  capacityDisputeExists := False
  capacityDisputeReferredToNCOP := False
  daysToResolveDisputeAfterReferral := 0

theorem section125_schedule_implementation_with_exception_is_invalid :
    ¬ section125_schedule_implementation_with_constitutional_exception.valid := by
  simp [ProvincialExecutiveCapacity.valid,
    section125_schedule_implementation_with_constitutional_exception]

/-- The Schedule 4/5 implementation route is valid where the matter is
within the schedules, no constitutional/statutory exception applies, and
the province has administrative capacity. -/
def section125_schedule_implementation_with_capacity :
    ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority := True
  functionWithinSchedule4Or5FunctionalArea := True
  constitutionOrActProvidesOtherwise := False
  administrativeCapacityForFunction := True
  nationalGovernmentAssistsCapacityDevelopment := True
  capacityDisputeExists := False
  capacityDisputeReferredToNCOP := False
  daysToResolveDisputeAfterReferral := 0

theorem section125_schedule_implementation_with_capacity_is_valid :
    section125_schedule_implementation_with_capacity.valid := by
  simp [ProvincialExecutiveCapacity.valid,
    section125_schedule_implementation_with_capacity]

/-- A capacity dispute is validly resolved at the outer 30-day
constitutional limit when it is referred to the NCOP. -/
def section125_capacity_dispute_resolved_on_day_30 : ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority := False
  functionWithinSchedule4Or5FunctionalArea := False
  constitutionOrActProvidesOtherwise := False
  administrativeCapacityForFunction := False
  nationalGovernmentAssistsCapacityDevelopment := True
  capacityDisputeExists := True
  capacityDisputeReferredToNCOP := True
  daysToResolveDisputeAfterReferral := 30

theorem section125_capacity_dispute_resolved_on_day_30_is_valid :
    section125_capacity_dispute_resolved_on_day_30.valid := by
  simp [ProvincialExecutiveCapacity.valid,
    section125_capacity_dispute_resolved_on_day_30]

/-- A capacity dispute resolved after the constitutional 30-day period is
invalid under section 125(3). -/
def section125_capacity_dispute_resolved_on_day_31 : ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority := False
  functionWithinSchedule4Or5FunctionalArea := False
  constitutionOrActProvidesOtherwise := False
  administrativeCapacityForFunction := False
  nationalGovernmentAssistsCapacityDevelopment := True
  capacityDisputeExists := True
  capacityDisputeReferredToNCOP := True
  daysToResolveDisputeAfterReferral := 31

theorem section125_capacity_dispute_resolved_on_day_31_is_invalid :
    ¬ section125_capacity_dispute_resolved_on_day_31.valid := by
  simp [ProvincialExecutiveCapacity.valid,
    section125_capacity_dispute_resolved_on_day_31]

/-- A dispute concerning administrative capacity cannot be resolved
outside the NCOP referral route specified in section 125(3). -/
def section125_capacity_dispute_not_referred_to_ncop : ProvincialExecutiveCapacity where
  exercisesSection125_2bExecutiveAuthority := False
  functionWithinSchedule4Or5FunctionalArea := False
  constitutionOrActProvidesOtherwise := False
  administrativeCapacityForFunction := False
  nationalGovernmentAssistsCapacityDevelopment := True
  capacityDisputeExists := True
  capacityDisputeReferredToNCOP := False
  daysToResolveDisputeAfterReferral := 10

theorem section125_capacity_dispute_not_referred_to_ncop_is_invalid :
    ¬ section125_capacity_dispute_not_referred_to_ncop.valid := by
  simp [ProvincialExecutiveCapacity.valid,
    section125_capacity_dispute_not_referred_to_ncop]

/-- Section 125(2)(c) is a separate provincial executive route for
administering national legislation outside Schedules 4 and 5 where an Act
of Parliament assigns that administration to the provincial executive. -/
structure ProvincialAdministrationOfAssignedNationalLegislation where
  legislationIsNational : Prop
  matterOutsideSchedules4And5 : Prop
  administrationAssignedToProvincialExecutive : Prop
  assignmentMadeByActOfParliament : Prop
  administrationPerformedWithinProvince : Prop

def ProvincialAdministrationOfAssignedNationalLegislation.valid
    (a : ProvincialAdministrationOfAssignedNationalLegislation) : Prop :=
  a.legislationIsNational ∧
  a.matterOutsideSchedules4And5 ∧
  a.administrationAssignedToProvincialExecutive ∧
  a.assignmentMadeByActOfParliament ∧
  a.administrationPerformedWithinProvince

theorem section125_2c_requires_national_legislation_outside_schedules
    (a : ProvincialAdministrationOfAssignedNationalLegislation)
    (h : a.valid) :
    a.legislationIsNational ∧ a.matterOutsideSchedules4And5 :=
  ⟨h.1, h.2.1⟩

theorem section125_2c_requires_assignment_by_act_of_parliament
    (a : ProvincialAdministrationOfAssignedNationalLegislation)
    (h : a.valid) :
    a.administrationAssignedToProvincialExecutive ∧
      a.assignmentMadeByActOfParliament :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem section125_2c_administration_occurs_within_province
    (a : ProvincialAdministrationOfAssignedNationalLegislation)
    (h : a.valid) :
    a.administrationPerformedWithinProvince := h.2.2.2.2

/-- A valid section 125(2)(c) case: out-of-schedule national legislation
is assigned to the provincial executive by an Act and administered in the
province. -/
def section125_valid_assigned_national_administration :
    ProvincialAdministrationOfAssignedNationalLegislation where
  legislationIsNational := True
  matterOutsideSchedules4And5 := True
  administrationAssignedToProvincialExecutive := True
  assignmentMadeByActOfParliament := True
  administrationPerformedWithinProvince := True

theorem section125_valid_assigned_national_administration_is_valid :
    section125_valid_assigned_national_administration.valid := by
  simp [ProvincialAdministrationOfAssignedNationalLegislation.valid,
    section125_valid_assigned_national_administration]

/-- An agreement or proclamation alone cannot replace the Act of
Parliament required to assign out-of-schedule national administration. -/
def section125_assigned_national_administration_without_act :
    ProvincialAdministrationOfAssignedNationalLegislation where
  legislationIsNational := True
  matterOutsideSchedules4And5 := True
  administrationAssignedToProvincialExecutive := True
  assignmentMadeByActOfParliament := False
  administrationPerformedWithinProvince := True

theorem section125_assigned_national_administration_without_act_is_invalid :
    ¬ section125_assigned_national_administration_without_act.valid := by
  simp [ProvincialAdministrationOfAssignedNationalLegislation.valid,
    section125_assigned_national_administration_without_act]

/-- A matter within Schedules 4 or 5 cannot be classified as the distinct
out-of-schedule assignment route in section 125(2)(c); subsection (2)(b)
governs the Schedule 4/5 implementation route. -/
def section125_schedule_area_misclassified_as_outside_schedules :
    ProvincialAdministrationOfAssignedNationalLegislation where
  legislationIsNational := True
  matterOutsideSchedules4And5 := False
  administrationAssignedToProvincialExecutive := True
  assignmentMadeByActOfParliament := True
  administrationPerformedWithinProvince := True

theorem section125_schedule_area_misclassified_as_outside_schedules_is_invalid :
    ¬ section125_schedule_area_misclassified_as_outside_schedules.valid := by
  simp [ProvincialAdministrationOfAssignedNationalLegislation.valid,
    section125_schedule_area_misclassified_as_outside_schedules]

theorem section125_provincial_legislation_implementation_is_exclusive
    (a : ProvincialExecutiveAuthority) (h : a.valid) :
    a.implementationOfProvincialLegislationExclusive := by
  rcases h with ⟨_, _, _, hExclusive, _, _, _⟩
  exact hExclusive

theorem section125_executive_must_follow_provincial_constitution_if_present
    (a : ProvincialExecutiveAuthority) (h : a.valid)
    (hExists : a.provincialConstitutionExists) :
    a.actsInAccordanceWithProvincialConstitution := by
  rcases h with ⟨_, _, _, _, _, _, hProvincial⟩
  exact hProvincial hExists

/-- Section 125(2)(b): the Schedule 4/5 implementation route is
available only for national legislation in a listed functional area, only
where neither the Constitution nor an Act of Parliament provides otherwise,
and only to the extent the province has capacity to assume effective
responsibility. This is a route-specific limitation; it does not deny that
another constitutional or statutory route may apply. -/
structure ProvincialScheduleImplementation where
  legislationIsNational : Prop
  matterWithinSchedule4Or5 : Prop
  constitutionProvidesOtherwise : Prop
  actOfParliamentProvidesOtherwise : Prop
  administrativeCapacityForEffectiveResponsibility : Prop
  authorityExercisedUnder125_2b : Prop

def ProvincialScheduleImplementation.eligible
    (s : ProvincialScheduleImplementation) : Prop :=
  s.legislationIsNational ∧
  s.matterWithinSchedule4Or5 ∧
  ¬ s.constitutionProvidesOtherwise ∧
  ¬ s.actOfParliamentProvidesOtherwise ∧
  s.administrativeCapacityForEffectiveResponsibility

def ProvincialScheduleImplementation.valid
    (s : ProvincialScheduleImplementation) : Prop :=
  s.authorityExercisedUnder125_2b → s.eligible

theorem section125_2b_exercise_requires_national_scheduled_legislation
    (s : ProvincialScheduleImplementation)
    (h : s.valid) (hExercise : s.authorityExercisedUnder125_2b) :
    s.legislationIsNational ∧ s.matterWithinSchedule4Or5 := by
  have hEligible := h hExercise
  exact ⟨hEligible.1, hEligible.2.1⟩

theorem section125_2b_exceptions_displace_this_specific_route
    (s : ProvincialScheduleImplementation)
    (h : s.valid) (hExercise : s.authorityExercisedUnder125_2b) :
    ¬ s.constitutionProvidesOtherwise ∧
    ¬ s.actOfParliamentProvidesOtherwise := by
  have hEligible := h hExercise
  exact ⟨hEligible.2.2.1, hEligible.2.2.2.1⟩

theorem section125_2b_requires_effective_administrative_capacity
    (s : ProvincialScheduleImplementation)
    (h : s.valid) (hExercise : s.authorityExercisedUnder125_2b) :
    s.administrativeCapacityForEffectiveResponsibility :=
  (h hExercise).2.2.2.2

/-- Positive witness for the Schedule 4/5 route where no constitutional
or statutory exception applies and the province has effective capacity. -/
def section125_2b_valid_schedule_implementation :
    ProvincialScheduleImplementation where
  legislationIsNational := True
  matterWithinSchedule4Or5 := True
  constitutionProvidesOtherwise := False
  actOfParliamentProvidesOtherwise := False
  administrativeCapacityForEffectiveResponsibility := True
  authorityExercisedUnder125_2b := True

theorem section125_2b_valid_schedule_implementation_is_valid :
    section125_2b_valid_schedule_implementation.valid := by
  simp [ProvincialScheduleImplementation.valid,
    ProvincialScheduleImplementation.eligible,
    section125_2b_valid_schedule_implementation]

/-- A Schedule 4/5 matter for which an Act provides otherwise cannot be
treated as an exercise of the section 125(2)(b) route. -/
def section125_2b_act_exception_countermodel :
    ProvincialScheduleImplementation where
  legislationIsNational := True
  matterWithinSchedule4Or5 := True
  constitutionProvidesOtherwise := False
  actOfParliamentProvidesOtherwise := True
  administrativeCapacityForEffectiveResponsibility := True
  authorityExercisedUnder125_2b := True

theorem section125_2b_act_exception_countermodel_is_invalid :
    ¬ section125_2b_act_exception_countermodel.valid := by
  simp [ProvincialScheduleImplementation.valid,
    ProvincialScheduleImplementation.eligible,
    section125_2b_act_exception_countermodel]

/-- A province lacking effective administrative capacity cannot exercise
section 125(2)(b) authority for the function in question. -/
def section125_2b_no_capacity_countermodel :
    ProvincialScheduleImplementation where
  legislationIsNational := True
  matterWithinSchedule4Or5 := True
  constitutionProvidesOtherwise := False
  actOfParliamentProvidesOtherwise := False
  administrativeCapacityForEffectiveResponsibility := False
  authorityExercisedUnder125_2b := True

theorem section125_2b_no_capacity_countermodel_is_invalid :
    ¬ section125_2b_no_capacity_countermodel.valid := by
  simp [ProvincialScheduleImplementation.valid,
    ProvincialScheduleImplementation.eligible,
    section125_2b_no_capacity_countermodel]

/-- Section 125(3): the national government's capacity-development duty
has two distinct means and covers the powers and functions referred to in
subsection (2), not merely the Schedule 4/5 authority in paragraph (b). -/
structure ProvincialCapacityDevelopmentAssistance where
  nationalGovernmentTakesLegislativeMeasures : Prop
  nationalGovernmentTakesOtherMeasures : Prop
  measuresDevelopCapacityForAllSubsection2PowersAndFunctions : Prop

def ProvincialCapacityDevelopmentAssistance.valid
    (a : ProvincialCapacityDevelopmentAssistance) : Prop :=
  a.nationalGovernmentTakesLegislativeMeasures ∧
  a.nationalGovernmentTakesOtherMeasures ∧
  a.measuresDevelopCapacityForAllSubsection2PowersAndFunctions

theorem section125_3_national_capacity_assistance_has_both_measure_types
    (a : ProvincialCapacityDevelopmentAssistance) (h : a.valid) :
    a.nationalGovernmentTakesLegislativeMeasures ∧
    a.nationalGovernmentTakesOtherMeasures := ⟨h.1, h.2.1⟩

theorem section125_3_assistance_covers_all_subsection2_functions
    (a : ProvincialCapacityDevelopmentAssistance) (h : a.valid) :
    a.measuresDevelopCapacityForAllSubsection2PowersAndFunctions := h.2.2

/-- Section 125(2) enumerates seven executive-function classes. -/
theorem section125_subsection2_has_seven_function_classes :
    provincialExecutiveFunctions.length = 7 := by rfl

/-- Each of the seven Section 125(2) executive-function limbs has an
explicit constructor-level membership proof in the closed catalogue. -/
theorem section125_implement_provincial_legislation_is_enumerated :
    ProvincialExecutiveFunction.implementProvincialLegislation ∈
      provincialExecutiveFunctions := by
  simp [provincialExecutiveFunctions]

theorem section125_implement_national_schedule_legislation_is_enumerated :
    ProvincialExecutiveFunction.implementNationalLegislationInSchedule4Or5 ∈
      provincialExecutiveFunctions := by
  simp [provincialExecutiveFunctions]

theorem section125_administer_assigned_national_legislation_is_enumerated :
    ProvincialExecutiveFunction.administerNationalLegislationAssignedByAct ∈
      provincialExecutiveFunctions := by
  simp [provincialExecutiveFunctions]

theorem section125_develop_and_implement_policy_is_enumerated :
    ProvincialExecutiveFunction.developAndImplementProvincialPolicy ∈
      provincialExecutiveFunctions := by
  simp [provincialExecutiveFunctions]

theorem section125_coordinate_administration_is_enumerated :
    ProvincialExecutiveFunction.coordinateProvincialAdministration ∈
      provincialExecutiveFunctions := by
  simp [provincialExecutiveFunctions]

theorem section125_prepare_and_initiate_legislation_is_enumerated :
    ProvincialExecutiveFunction.prepareAndInitiateProvincialLegislation ∈
      provincialExecutiveFunctions := by
  simp [provincialExecutiveFunctions]

theorem section125_other_assigned_function_is_enumerated :
    ProvincialExecutiveFunction.otherConstitutionalOrStatutoryFunction ∈
      provincialExecutiveFunctions := by
  simp [provincialExecutiveFunctions]

/-- Positive witness that the Section 125 executive-authority obligations
are jointly satisfiable, including both constitutional-compliance limbs. -/
def section125_compliant_executive_authority : ProvincialExecutiveAuthority where
  authorityVestedInPremier := True
  exercisedWithExecutiveCouncil := True
  provincialLegislationImplemented := True
  implementationOfProvincialLegislationExclusive := True
  subjectToSection100 := True
  actsInAccordanceWithNationalConstitution := True
  provincialConstitutionExists := True
  actsInAccordanceWithProvincialConstitution := True

theorem section125_compliant_executive_authority_is_valid :
    section125_compliant_executive_authority.valid := by
  simp [ProvincialExecutiveAuthority.valid,
    section125_compliant_executive_authority]

theorem section125_executive_must_follow_national_constitution
    (a : ProvincialExecutiveAuthority) (h : a.valid) :
    a.actsInAccordanceWithNationalConstitution := by
  rcases h with ⟨_, _, _, _, _, hNational, _⟩
  exact hNational

theorem section125_exclusive_implementation_remains_subject_to_section100
    (a : ProvincialExecutiveAuthority) (h : a.valid) :
    a.implementationOfProvincialLegislationExclusive ∧ a.subjectToSection100 := by
  rcases h with ⟨_, _, _, hExclusive, hSection100, _, _⟩
  exact ⟨hExclusive, hSection100⟩

/-- Positive witness for the national government's two distinct capacity-
development measure duties and their full subsection (2) scope. -/
def section125_compliant_capacity_development_assistance :
    ProvincialCapacityDevelopmentAssistance where
  nationalGovernmentTakesLegislativeMeasures := True
  nationalGovernmentTakesOtherMeasures := True
  measuresDevelopCapacityForAllSubsection2PowersAndFunctions := True

theorem section125_compliant_capacity_development_assistance_is_valid :
    section125_compliant_capacity_development_assistance.valid := by
  simp [ProvincialCapacityDevelopmentAssistance.valid,
    section125_compliant_capacity_development_assistance]

/-- Omitting legislative capacity-development measures violates
Section 125(3), even where other measures are taken. -/
def section125_capacity_assistance_without_legislation :
    ProvincialCapacityDevelopmentAssistance where
  nationalGovernmentTakesLegislativeMeasures := False
  nationalGovernmentTakesOtherMeasures := True
  measuresDevelopCapacityForAllSubsection2PowersAndFunctions := True

theorem section125_capacity_assistance_without_legislation_is_invalid :
    ¬ section125_capacity_assistance_without_legislation.valid := by
  simp [ProvincialCapacityDevelopmentAssistance.valid,
    section125_capacity_assistance_without_legislation]

/-- Omitting other capacity-development measures independently violates
Section 125(3). -/
def section125_capacity_assistance_without_other_measures :
    ProvincialCapacityDevelopmentAssistance where
  nationalGovernmentTakesLegislativeMeasures := True
  nationalGovernmentTakesOtherMeasures := False
  measuresDevelopCapacityForAllSubsection2PowersAndFunctions := True

theorem section125_capacity_assistance_without_other_measures_is_invalid :
    ¬ section125_capacity_assistance_without_other_measures.valid := by
  simp [ProvincialCapacityDevelopmentAssistance.valid,
    section125_capacity_assistance_without_other_measures]

/-- Section 126: all express assignment safeguards are separately
recoverable from the validity predicate. -/
theorem section126_assignment_must_be_made_by_executive_council_member
    (a : ProvincialFunctionAssignment) (h : a.valid) :
    a.assignmentMadeByExecutiveCouncilMember := h.1

theorem section126_assignment_recipient_must_be_municipal_council
    (a : ProvincialFunctionAssignment) (h : a.valid) :
    a.recipientIsMunicipalCouncil := h.2.1

theorem section126_assignment_requires_enabling_act
    (a : ProvincialFunctionAssignment) (h : a.valid) :
    a.functionConferredByParliamentaryOrProvincialAct := h.2.2.1

theorem section126_assignment_requires_municipal_agreement
    (a : ProvincialFunctionAssignment) (h : a.valid) :
    a.agreementWithMunicipalCouncil := h.2.2.2.1

theorem section126_assignment_must_be_consistent_with_enabling_act
    (a : ProvincialFunctionAssignment) (h : a.valid) :
    a.consistentWithEnablingAct := h.2.2.2.2.1

theorem section126_assignment_takes_effect_on_premier_proclamation
    (a : ProvincialFunctionAssignment) (h : a.valid) :
    a.proclaimedByPremier := h.2.2.2.2.2

/-- A valid section 126 assignment: an Executive Council member assigns
an Act-based function to a Municipal Council by agreement, consistently
with the enabling Act, taking effect on the Premier's proclamation. -/
def section126_valid_municipal_assignment : ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember := True
  recipientIsMunicipalCouncil := True
  functionConferredByParliamentaryOrProvincialAct := True
  agreementWithMunicipalCouncil := True
  consistentWithEnablingAct := True
  proclaimedByPremier := True

theorem section126_valid_municipal_assignment_is_valid :
    section126_valid_municipal_assignment.valid := by
  simp [ProvincialFunctionAssignment.valid,
    section126_valid_municipal_assignment]

/-- Section 126 does not empower a Premier or another actor acting alone
to make the MEC's assignment decision. -/
def section126_assignment_by_non_mec : ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember := False
  recipientIsMunicipalCouncil := True
  functionConferredByParliamentaryOrProvincialAct := True
  agreementWithMunicipalCouncil := True
  consistentWithEnablingAct := True
  proclaimedByPremier := True

theorem section126_assignment_by_non_mec_is_invalid :
    ¬ section126_assignment_by_non_mec.valid := by
  simp [ProvincialFunctionAssignment.valid,
    section126_assignment_by_non_mec]

/-- Section 126's recipient is a Municipal Council, not a provincial
department or another sphere's executive office. -/
def section126_assignment_to_non_municipal_recipient : ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember := True
  recipientIsMunicipalCouncil := False
  functionConferredByParliamentaryOrProvincialAct := True
  agreementWithMunicipalCouncil := True
  consistentWithEnablingAct := True
  proclaimedByPremier := True

theorem section126_assignment_to_non_municipal_recipient_is_invalid :
    ¬ section126_assignment_to_non_municipal_recipient.valid := by
  simp [ProvincialFunctionAssignment.valid,
    section126_assignment_to_non_municipal_recipient]

/-- The assignment must be supported by an agreement with the Municipal
Council; a proclamation cannot substitute for that agreement. -/
def section126_assignment_without_agreement : ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember := True
  recipientIsMunicipalCouncil := True
  functionConferredByParliamentaryOrProvincialAct := True
  agreementWithMunicipalCouncil := False
  consistentWithEnablingAct := True
  proclaimedByPremier := True

theorem section126_assignment_without_agreement_is_invalid :
    ¬ section126_assignment_without_agreement.valid := by
  simp [ProvincialFunctionAssignment.valid,
    section126_assignment_without_agreement]

/-- An otherwise agreed assignment does not take effect without
proclamation by the Premier. -/
def section126_assignment_without_premier_proclamation : ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember := True
  recipientIsMunicipalCouncil := True
  functionConferredByParliamentaryOrProvincialAct := True
  agreementWithMunicipalCouncil := True
  consistentWithEnablingAct := True
  proclaimedByPremier := False

theorem section126_assignment_without_premier_proclamation_is_invalid :
    ¬ section126_assignment_without_premier_proclamation.valid := by
  simp [ProvincialFunctionAssignment.valid,
    section126_assignment_without_premier_proclamation]

/-- An assignment cannot create a function that is not conferred by an Act
of Parliament or a provincial Act. -/
def section126_assignment_without_enabling_act : ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember := True
  recipientIsMunicipalCouncil := True
  functionConferredByParliamentaryOrProvincialAct := False
  agreementWithMunicipalCouncil := True
  consistentWithEnablingAct := True
  proclaimedByPremier := True

theorem section126_assignment_without_enabling_act_is_invalid :
    ¬ section126_assignment_without_enabling_act.valid := by
  simp [ProvincialFunctionAssignment.valid,
    section126_assignment_without_enabling_act]

/-- A municipal agreement cannot authorise an assignment inconsistent
with the Act that confers the relevant power or function. -/
def section126_assignment_inconsistent_with_enabling_act :
    ProvincialFunctionAssignment where
  assignmentMadeByExecutiveCouncilMember := True
  recipientIsMunicipalCouncil := True
  functionConferredByParliamentaryOrProvincialAct := True
  agreementWithMunicipalCouncil := True
  consistentWithEnablingAct := False
  proclaimedByPremier := True

theorem section126_assignment_inconsistent_with_enabling_act_is_invalid :
    ¬ section126_assignment_inconsistent_with_enabling_act.valid := by
  simp [ProvincialFunctionAssignment.valid,
    section126_assignment_inconsistent_with_enabling_act]

/-- Section 127: Premier's Head-of-Province functions. -/
inductive PremierFunction where
  | assentAndSignProvincialBills
  | referBillToLegislatureForReconsideration
  | referBillToConstitutionalCourt
  | summonExtraordinaryLegislatureSitting
  | appointCommissionOfInquiry
  | callReferendumUnderNationalLegislation
  deriving DecidableEq, Repr

def premierEnumeratedFunctions : List PremierFunction :=
  [ .assentAndSignProvincialBills,
    .referBillToLegislatureForReconsideration,
    .referBillToConstitutionalCourt,
    .summonExtraordinaryLegislatureSitting,
    .appointCommissionOfInquiry,
    .callReferendumUnderNationalLegislation ]

theorem premier_has_six_enumerated_function_classes :
    premierEnumeratedFunctions.length = 6 := by rfl

theorem premier_enumerated_function_classes_are_distinct :
    premierEnumeratedFunctions.Nodup := by decide

/-- Section 127(1) is broader than the six functions enumerated in
subsection (2). This authority type keeps the open constitutional/statutory
power universe distinct from the closed subsection (2) catalogue. -/
inductive PremierFunctionAuthority where
  | enumerated (function : PremierFunction)
  | otherEntrustedFunction
  deriving DecidableEq, Repr

/-- An exercised Premier function must have a constitutional or legislative
source. Only the enumerated referendum function carries the additional
subsection (2)(f) compliance condition. -/
structure PremierFunctionExercise where
  function : PremierFunctionAuthority
  entrustedByConstitutionOrLegislation : Prop
  referendumInAccordanceWithNationalLegislation : Prop

def PremierFunctionExercise.valid (e : PremierFunctionExercise) : Prop :=
  e.entrustedByConstitutionOrLegislation ∧
  (match e.function with
   | .enumerated .callReferendumUnderNationalLegislation =>
      e.referendumInAccordanceWithNationalLegislation
   | _ => True)

theorem section127_premier_function_requires_constitutional_or_legislative_source
    (e : PremierFunctionExercise) (h : e.valid) :
    e.entrustedByConstitutionOrLegislation := h.1

theorem section127_referendum_must_follow_national_legislation
    (e : PremierFunctionExercise) (h : e.valid)
    (hReferendum :
      e.function = .enumerated .callReferendumUnderNationalLegislation) :
    e.referendumInAccordanceWithNationalLegislation := by
  have hRoute := h.2
  rw [hReferendum] at hRoute
  exact hRoute

/-- A referendum exercise with a constitutional/legislative source and
compliance with national legislation is valid. -/
def section127_valid_referendum_exercise : PremierFunctionExercise where
  function := .enumerated .callReferendumUnderNationalLegislation
  entrustedByConstitutionOrLegislation := True
  referendumInAccordanceWithNationalLegislation := True

theorem section127_valid_referendum_exercise_is_valid :
    section127_valid_referendum_exercise.valid := by
  simp [PremierFunctionExercise.valid,
    section127_valid_referendum_exercise]

/-- A Premier cannot exercise a referendum power contrary to the
national legislation governing the referendum. -/
def section127_referendum_contrary_to_national_legislation :
    PremierFunctionExercise where
  function := .enumerated .callReferendumUnderNationalLegislation
  entrustedByConstitutionOrLegislation := True
  referendumInAccordanceWithNationalLegislation := False

theorem section127_referendum_contrary_to_national_legislation_is_invalid :
    ¬ section127_referendum_contrary_to_national_legislation.valid := by
  simp [PremierFunctionExercise.valid,
    section127_referendum_contrary_to_national_legislation]

/-- A non-referendum enumerated function is not subject to the distinct
referendum-compliance predicate. -/
def section127_valid_commission_of_inquiry_exercise : PremierFunctionExercise where
  function := .enumerated .appointCommissionOfInquiry
  entrustedByConstitutionOrLegislation := True
  referendumInAccordanceWithNationalLegislation := False

theorem section127_valid_commission_of_inquiry_exercise_is_valid :
    section127_valid_commission_of_inquiry_exercise.valid := by
  simp [PremierFunctionExercise.valid,
    section127_valid_commission_of_inquiry_exercise]

/-- Section 127(1) permits other powers/functions entrusted to the Premier
by the Constitution or legislation; subsection (2)'s six-item list does not
exhaust the wider subsection (1) authority universe. -/
def section127_other_entrusted_function_exercise : PremierFunctionExercise where
  function := .otherEntrustedFunction
  entrustedByConstitutionOrLegislation := True
  referendumInAccordanceWithNationalLegislation := False

theorem section127_other_entrusted_function_exercise_is_valid :
    section127_other_entrusted_function_exercise.valid := by
  simp [PremierFunctionExercise.valid,
    section127_other_entrusted_function_exercise]

/-- A function cannot be exercised without a constitutional or legislative
source merely because it appears in the subsection (2) list. -/
def section127_premier_function_without_source : PremierFunctionExercise where
  function := .enumerated .appointCommissionOfInquiry
  entrustedByConstitutionOrLegislation := False
  referendumInAccordanceWithNationalLegislation := True

theorem section127_premier_function_without_source_is_invalid :
    ¬ section127_premier_function_without_source.valid := by
  simp [PremierFunctionExercise.valid,
    section127_premier_function_without_source]

/-- Every constructor in the closed subsection (2) catalogue is present.
This does not close the wider subsection (1) source universe. -/
theorem section127_premier_function_catalogue_is_exhaustive
    (f : PremierFunction) : f ∈ premierEnumeratedFunctions := by
  cases f <;> simp [premierEnumeratedFunctions]

theorem section127_assent_and_signing_is_enumerated :
    PremierFunction.assentAndSignProvincialBills ∈ premierEnumeratedFunctions := by
  simp [premierEnumeratedFunctions]

theorem section127_bill_reconsideration_is_enumerated :
    PremierFunction.referBillToLegislatureForReconsideration ∈ premierEnumeratedFunctions := by
  simp [premierEnumeratedFunctions]

theorem section127_constitutional_court_referral_is_enumerated :
    PremierFunction.referBillToConstitutionalCourt ∈ premierEnumeratedFunctions := by
  simp [premierEnumeratedFunctions]

theorem section127_extraordinary_sitting_is_enumerated :
    PremierFunction.summonExtraordinaryLegislatureSitting ∈ premierEnumeratedFunctions := by
  simp [premierEnumeratedFunctions]

theorem section127_commission_of_inquiry_is_enumerated :
    PremierFunction.appointCommissionOfInquiry ∈ premierEnumeratedFunctions := by
  simp [premierEnumeratedFunctions]

theorem section127_referendum_power_is_enumerated :
    PremierFunction.callReferendumUnderNationalLegislation ∈ premierEnumeratedFunctions := by
  simp [premierEnumeratedFunctions]


/-- Section 130(3)–(4): removal requires two-thirds support and a specified
ground; removal for serious violation or misconduct carries the additional
benefit and public-office disqualification consequences. -/
inductive PremierRemovalGround where
  | seriousViolationOfConstitutionOrLaw
  | seriousMisconduct
  | inabilityToPerformFunctions
  deriving DecidableEq, Repr

/-- Section 130(1): the Premier's term is bounded by assumption of
office and ends on vacancy or assumption by the next elected Premier. -/
structure PremierTermBoundary where
  beginsOnAssumptionOfOffice : Prop
  endsOnVacancyOrSuccessorAssumption : Prop

def PremierTermBoundary.valid (t : PremierTermBoundary) : Prop :=
  t.beginsOnAssumptionOfOffice ∧ t.endsOnVacancyOrSuccessorAssumption

theorem section130_term_begins_on_assumption
    (t : PremierTermBoundary) (h : t.valid) :
    t.beginsOnAssumptionOfOffice := h.1

theorem section130_term_ends_on_vacancy_or_successor_assumption
    (t : PremierTermBoundary) (h : t.valid) :
    t.endsOnVacancyOrSuccessorAssumption := h.2

/-- Section 130(2): the cap is two terms; a partial interval after a
vacancy election is not counted as a term. -/
structure PremierTermLimit where
  fullTermsHeld : Nat
  termsCounted : Nat
  electedToFillVacancy : Prop
  vacancyPeriodCountedAsTerm : Bool

/-- The counted Premier-term total is reconciled to completed full terms
plus a partial vacancy period only if that interval is counted; section
130(2) prohibits counting that partial interval when filling a vacancy. -/
def PremierTermLimit.valid (t : PremierTermLimit) : Prop :=
  t.termsCounted =
    t.fullTermsHeld + (if t.vacancyPeriodCountedAsTerm then 1 else 0) ∧
  t.termsCounted ≤ 2 ∧
  (t.electedToFillVacancy → t.vacancyPeriodCountedAsTerm = false)

theorem section130_term_count_is_reconciled_to_full_and_partial_periods
    (t : PremierTermLimit) (h : t.valid) :
    t.termsCounted =
      t.fullTermsHeld + (if t.vacancyPeriodCountedAsTerm then 1 else 0) :=
  h.1

theorem section130_no_more_than_two_terms
    (t : PremierTermLimit) (h : t.valid) :
    t.termsCounted ≤ 2 := h.2.1

theorem section130_vacancy_period_is_not_a_term
    (t : PremierTermLimit) (h : t.valid)
    (hVacancy : t.electedToFillVacancy) :
    t.vacancyPeriodCountedAsTerm = false := h.2.2 hVacancy

/-- Two full Premier terms plus the excluded vacancy-filling interval
still amount to two counted terms. -/
def section130_two_terms_plus_vacancy_period : PremierTermLimit where
  fullTermsHeld := 2
  termsCounted := 2
  electedToFillVacancy := True
  vacancyPeriodCountedAsTerm := false

theorem section130_two_terms_plus_vacancy_period_is_valid :
    section130_two_terms_plus_vacancy_period.valid := by
  simp [PremierTermLimit.valid,
    section130_two_terms_plus_vacancy_period]

/-- Three full Premier terms exceed the constitutional maximum. -/
def section130_three_full_terms : PremierTermLimit where
  fullTermsHeld := 3
  termsCounted := 3
  electedToFillVacancy := False
  vacancyPeriodCountedAsTerm := false

theorem section130_three_full_terms_is_invalid :
    ¬ section130_three_full_terms.valid := by
  simp [PremierTermLimit.valid, section130_three_full_terms]

/-- Counting the partial vacancy-filling period as a term is invalid even
where the resulting total would otherwise be two. -/
def section130_vacancy_period_wrongly_counted : PremierTermLimit where
  fullTermsHeld := 1
  termsCounted := 2
  electedToFillVacancy := True
  vacancyPeriodCountedAsTerm := true

theorem section130_vacancy_period_wrongly_counted_is_invalid :
    ¬ section130_vacancy_period_wrongly_counted.valid := by
  simp [PremierTermLimit.valid,
    section130_vacancy_period_wrongly_counted]

/-- A term total that cannot be reconciled to the full terms and any
counted partial period is not a coherent term-count record. -/
def section130_unreconciled_term_total : PremierTermLimit where
  fullTermsHeld := 2
  termsCounted := 1
  electedToFillVacancy := False
  vacancyPeriodCountedAsTerm := false

theorem section130_unreconciled_term_total_is_invalid :
    ¬ section130_unreconciled_term_total.valid := by
  simp [PremierTermLimit.valid,
    section130_unreconciled_term_total]

/-- Section 130(3): removal is effected by a provincial-legislature
resolution, supported by at least two thirds, and only on an enumerated
constitutional ground. -/
structure PremierRemovalResolution where
  totalLegislatureMembers : Nat
  votesForRemoval : Nat
  resolutionAdopted : Prop
  removalOccurs : Prop
  ground : PremierRemovalGround

def PremierRemovalResolution.valid (r : PremierRemovalResolution) : Prop :=
  0 < r.totalLegislatureMembers ∧
  r.votesForRemoval ≤ r.totalLegislatureMembers ∧
  (r.removalOccurs →
    r.resolutionAdopted ∧
    r.votesForRemoval * 3 ≥ r.totalLegislatureMembers * 2)

theorem section130_removal_requires_legislature_resolution
    (r : PremierRemovalResolution) (h : r.valid)
    (hRemoved : r.removalOccurs) :
    r.resolutionAdopted := (h.2.2 hRemoved).1

theorem section130_removal_requires_two_thirds_support
    (r : PremierRemovalResolution) (h : r.valid)
    (hRemoved : r.removalOccurs) :
    r.votesForRemoval * 3 ≥ r.totalLegislatureMembers * 2 :=
  (h.2.2 hRemoved).2

theorem section130_removal_ground_is_constitutional_violation_misconduct_or_inability
    (r : PremierRemovalResolution) :
    r.ground = .seriousViolationOfConstitutionOrLaw ∨
    r.ground = .seriousMisconduct ∨
    r.ground = .inabilityToPerformFunctions := by
  cases hGround : r.ground <;> simp

/-- The closed grounds catalogue in section 130(3)(a)–(c). -/
def permittedPremierRemovalGrounds : List PremierRemovalGround :=
  [.seriousViolationOfConstitutionOrLaw, .seriousMisconduct,
   .inabilityToPerformFunctions]

theorem section130_removal_ground_catalogue_is_exhaustive
    (g : PremierRemovalGround) : g ∈ permittedPremierRemovalGrounds := by
  cases g <;> simp [permittedPremierRemovalGrounds]

/-- Exactly two-thirds support, an adopted resolution and an authorised
ground satisfy the subsection (3) removal threshold. -/
def section130_removal_at_exactly_two_thirds : PremierRemovalResolution where
  totalLegislatureMembers := 30
  votesForRemoval := 20
  resolutionAdopted := True
  removalOccurs := True
  ground := .seriousViolationOfConstitutionOrLaw

theorem section130_removal_at_exactly_two_thirds_is_valid :
    section130_removal_at_exactly_two_thirds.valid := by
  simp [PremierRemovalResolution.valid, section130_removal_at_exactly_two_thirds]


theorem section130_serious_violation_ground_is_enumerated :
    PremierRemovalGround.seriousViolationOfConstitutionOrLaw ∈
      permittedPremierRemovalGrounds := by
  simp [permittedPremierRemovalGrounds]

theorem section130_serious_misconduct_ground_is_enumerated :
    PremierRemovalGround.seriousMisconduct ∈ permittedPremierRemovalGrounds := by
  simp [permittedPremierRemovalGrounds]

theorem section130_inability_ground_is_enumerated :
    PremierRemovalGround.inabilityToPerformFunctions ∈
      permittedPremierRemovalGrounds := by
  simp [permittedPremierRemovalGrounds]

/-- Section 130(4) consequences are attached directly to the
subsection (3) removal resolution, rather than duplicating its vote count,
adoption status or ground. -/
structure PremierRemovalConsequences where
  resolution : PremierRemovalResolution
  receivesBenefitsOfOffice : Prop
  servesInPublicOffice : Prop

def PremierRemovalConsequences.valid
    (r : PremierRemovalConsequences) : Prop :=
  r.resolution.valid ∧
  (r.resolution.removalOccurs →
    (match r.resolution.ground with
    | .seriousViolationOfConstitutionOrLaw | .seriousMisconduct =>
        ¬ r.receivesBenefitsOfOffice ∧ ¬ r.servesInPublicOffice
    | .inabilityToPerformFunctions => True))

theorem section130_consequence_requires_adopted_resolution
    (r : PremierRemovalConsequences) (h : r.valid)
    (hRemoved : r.resolution.removalOccurs) :
    r.resolution.resolutionAdopted :=
  section130_removal_requires_legislature_resolution r.resolution h.1 hRemoved

/-- Section 130(4): the benefit and public-office bars attach to removals
on serious-violation or serious-misconduct grounds, not the inability ground. -/
theorem section130_serious_violation_or_misconduct_removal_bars_benefits_and_public_office
    (r : PremierRemovalConsequences) (h : r.valid)
    (hRemoved : r.resolution.removalOccurs)
    (hGround : r.resolution.ground = .seriousViolationOfConstitutionOrLaw ∨
      r.resolution.ground = .seriousMisconduct) :
    ¬ r.receivesBenefitsOfOffice ∧ ¬ r.servesInPublicOffice := by
  have hBars := h.2 hRemoved
  rcases hGround with hViolation | hMisconduct
  · simpa [hViolation] using hBars
  · simpa [hMisconduct] using hBars

theorem section130_consequence_model_requires_two_thirds_only_when_removed
    (r : PremierRemovalConsequences) (h : r.valid)
    (hRemoved : r.resolution.removalOccurs) :
    r.resolution.votesForRemoval * 3 ≥
      r.resolution.totalLegislatureMembers * 2 :=
  section130_removal_requires_two_thirds_support r.resolution h.1 hRemoved

/-- A failed or abandoned removal vote does not itself trigger the
section 130(4) benefit and public-office bars. -/
def section130_no_removal_below_two_thirds_is_valid :
    PremierRemovalConsequences where
  resolution := {
    totalLegislatureMembers := 10
    votesForRemoval := 1
    resolutionAdopted := False
    removalOccurs := False
    ground := .inabilityToPerformFunctions
  }
  receivesBenefitsOfOffice := True
  servesInPublicOffice := True

theorem section130_no_removal_below_two_thirds_is_valid_proof :
    section130_no_removal_below_two_thirds_is_valid.valid := by
  simp [PremierRemovalConsequences.valid,
    section130_no_removal_below_two_thirds_is_valid,
    PremierRemovalResolution.valid]

/-- An actual serious-misconduct removal at exactly two-thirds support
requires an adopted resolution and triggers both subsection (4) bars. -/
def section130_valid_serious_misconduct_removal_consequences :
    PremierRemovalConsequences where
  resolution := {
    totalLegislatureMembers := 30
    votesForRemoval := 20
    resolutionAdopted := True
    removalOccurs := True
    ground := .seriousMisconduct
  }
  receivesBenefitsOfOffice := False
  servesInPublicOffice := False

theorem section130_valid_serious_misconduct_removal_consequences_is_valid :
    section130_valid_serious_misconduct_removal_consequences.valid := by
  simp [PremierRemovalConsequences.valid,
    section130_valid_serious_misconduct_removal_consequences,
    PremierRemovalResolution.valid]

/-- Inability is a distinct subsection (3)(c) ground and does not trigger
the subsection (4) bars applicable to paragraphs (a) and (b). -/
def section130_inability_removal_retains_benefits_and_public_office :
    PremierRemovalConsequences where
  resolution := {
    totalLegislatureMembers := 30
    votesForRemoval := 20
    resolutionAdopted := True
    removalOccurs := True
    ground := .inabilityToPerformFunctions
  }
  receivesBenefitsOfOffice := True
  servesInPublicOffice := True

theorem section130_inability_removal_retains_benefits_and_public_office_is_valid :
    section130_inability_removal_retains_benefits_and_public_office.valid := by
  simp [PremierRemovalConsequences.valid,
    section130_inability_removal_retains_benefits_and_public_office,
    PremierRemovalResolution.valid]

/-- The consequence model rejects an asserted removal without an adopted
subsection (3) resolution. -/
def section130_removal_without_adopted_resolution : PremierRemovalConsequences where
  resolution := {
    totalLegislatureMembers := 30
    votesForRemoval := 20
    resolutionAdopted := False
    removalOccurs := True
    ground := .seriousMisconduct
  }
  receivesBenefitsOfOffice := False
  servesInPublicOffice := False

theorem section130_removal_without_adopted_resolution_is_invalid :
    ¬ section130_removal_without_adopted_resolution.valid := by
  simp [PremierRemovalConsequences.valid,
    section130_removal_without_adopted_resolution,
    PremierRemovalResolution.valid]

/-- An actual serious-misconduct removal cannot retain either prohibited
benefit or public-office eligibility. -/
def section130_serious_misconduct_removal_with_benefits : PremierRemovalConsequences where
  resolution := {
    totalLegislatureMembers := 30
    votesForRemoval := 20
    resolutionAdopted := True
    removalOccurs := True
    ground := .seriousMisconduct
  }
  receivesBenefitsOfOffice := True
  servesInPublicOffice := True

theorem section130_serious_misconduct_removal_with_benefits_is_invalid :
    ¬ section130_serious_misconduct_removal_with_benefits.valid := by
  simp [PremierRemovalConsequences.valid,
    section130_serious_misconduct_removal_with_benefits,
    PremierRemovalResolution.valid]

/-- An actual removal cannot occur on a vote below the constitutional
two-thirds threshold, even if the section 130(4) consequences are otherwise
satisfied. -/
def section130_removal_below_two_thirds_is_invalid :
    PremierRemovalConsequences where
  resolution := {
    totalLegislatureMembers := 10
    votesForRemoval := 1
    resolutionAdopted := True
    removalOccurs := True
    ground := .seriousMisconduct
  }
  receivesBenefitsOfOffice := False
  servesInPublicOffice := False

theorem section130_removal_below_two_thirds_is_invalid_proof :
    ¬ section130_removal_below_two_thirds_is_invalid.valid := by
  simp [PremierRemovalConsequences.valid,
    section130_removal_below_two_thirds_is_invalid,
    PremierRemovalResolution.valid]

/-- Section 131: Acting Premier succession and oath conditions. -/
inductive ActingPremierSource where
  | premierDesignatedExecutiveCouncilMember
  | executiveCouncilDesignatedMember
  | speakerPendingLegislatureDesignation
  deriving DecidableEq, Repr

structure ActingPremierSuccession where
  premierAbsent : Prop
  premierUnableToFulfilDuties : Prop
  premierOfficeVacant : Prop
  source : ActingPremierSource
  premierDesignationMade : Prop
  premierDesignatedMemberIsExecutiveCouncilMember : Prop
  premierDesignatedMemberAvailable : Prop
  councilDesignationMadeByOtherMembers : Prop
  councilDesignatedMemberIsExecutiveCouncilMember : Prop
  councilDesignatedMemberAvailable : Prop
  premierDesignatedMemberUnavailable : Prop
  councilDesignatedMemberUnavailable : Prop
  designationCompliesWithProvincialLaw : Prop
  legislatureDesignatedAnotherMember : Prop
  speakerContinuesActing : Prop
  hasPremierResponsibilitiesPowersAndFunctions : Prop
  assumesFunctions : Prop
  oathTakenBeforeAssumption : Prop
  schedule2OathEvent : Option Schedule2OathEvent := none

def ActingPremierSuccession.sourceValid
    (a : ActingPremierSuccession) : Prop :=
  match a.source with
  | .premierDesignatedExecutiveCouncilMember =>
      a.premierDesignationMade ∧
        a.premierDesignatedMemberIsExecutiveCouncilMember ∧
        a.premierDesignatedMemberAvailable
  | .executiveCouncilDesignatedMember =>
      a.premierDesignatedMemberUnavailable ∧
        a.councilDesignationMadeByOtherMembers ∧
        a.councilDesignatedMemberIsExecutiveCouncilMember ∧
        a.councilDesignatedMemberAvailable
  | .speakerPendingLegislatureDesignation =>
      a.premierDesignatedMemberUnavailable ∧
        a.councilDesignatedMemberUnavailable ∧
        (a.legislatureDesignatedAnotherMember → ¬ a.speakerContinuesActing) ∧
        (¬ a.legislatureDesignatedAnotherMember → a.speakerContinuesActing)

def ActingPremierSuccession.valid
    (a : ActingPremierSuccession) : Prop :=
  (a.premierAbsent ∨ a.premierUnableToFulfilDuties ∨
    a.premierOfficeVacant) ∧
  a.designationCompliesWithProvincialLaw ∧
  a.sourceValid ∧
  a.hasPremierResponsibilitiesPowersAndFunctions ∧
  (a.assumesFunctions →
    (a.oathTakenBeforeAssumption ∧
      ∃ event, a.schedule2OathEvent = some event ∧
        event.office = .premierOrActingPremierOrProvincialExecutiveCouncilMember ∧
        event.valid))

/-- A Schedule 2 oath event for a provincial Executive Council member.
The event uses the executive-office commitment, ordinary Chief Justice/
designated-judge administration and the oath/affirmation form rules. -/
def section135_valid_mec_schedule2_oath_event : Schedule2OathEvent where
  office := .premierOrActingPremierOrProvincialExecutiveCouncilMember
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

theorem section135_valid_mec_schedule2_oath_event_is_valid :
    section135_valid_mec_schedule2_oath_event.valid := by
  simp [Schedule2OathEvent.valid, Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid, section135_valid_mec_schedule2_oath_event]

/-- Schedule 2's solemn-affirmation form is also available to a
provincial Executive Council member; the office category is unchanged. -/
def section135_valid_mec_schedule2_affirmation_event : Schedule2OathEvent :=
  section129_valid_premier_schedule2_affirmation_event

theorem section135_valid_mec_schedule2_affirmation_event_is_valid :
    section135_valid_mec_schedule2_affirmation_event.office =
      .premierOrActingPremierOrProvincialExecutiveCouncilMember ∧
    section135_valid_mec_schedule2_affirmation_event.valid := by
  exact ⟨rfl, section129_valid_premier_schedule2_affirmation_event_is_valid⟩

/-- One appointed Member of a provincial Executive Council. The
legislature-membership and appointment conditions attach to each actual
member. A commenced MEC's Schedule 2 oath is bound to an actual event record,
not merely an unverified Boolean assertion. -/
structure ProvincialMECAppointment where
  isMemberOfProvincialLegislature : Prop
  appointedByPremier : Prop
  responsibleForAssignedFunctions : Prop
  individuallyAccountableToLegislature : Prop
  hasBegunPerformingFunctions : Prop
  hasTakenSchedule2OathOrAffirmation : Prop
  schedule2OathEvent : Option Schedule2OathEvent := none
  powersAndFunctionsAssignedByPremier : Prop := True
  compliesWithNationalEthicsCode : Prop := True
  undertakesNoOtherPaidWork : Prop := True
  doesNotActInconsistentlyWithOffice : Prop := True
  doesNotExposeToConflictOfInterestRisk : Prop := True
  doesNotUsePositionForImproperBenefit : Prop := True
  doesNotUseEntrustedInformationForImproperBenefit : Prop := True
  id : Nat := 0

def ProvincialMECAppointment.governanceValid
    (m : ProvincialMECAppointment) : Prop :=
  m.powersAndFunctionsAssignedByPremier ∧
  m.compliesWithNationalEthicsCode ∧
  m.undertakesNoOtherPaidWork ∧
  m.doesNotActInconsistentlyWithOffice ∧
  m.doesNotExposeToConflictOfInterestRisk ∧
  m.doesNotUsePositionForImproperBenefit ∧
  m.doesNotUseEntrustedInformationForImproperBenefit

/-- Positional convenience constructor for the six legacy MEC facts;
all additional per-member governance fields receive explicit valid defaults. -/
def mkProvincialMECAppointment
    (isLegislator appointed responsible accountable begun oathTaken : Prop) :
    ProvincialMECAppointment where
  isMemberOfProvincialLegislature := isLegislator
  appointedByPremier := appointed
  responsibleForAssignedFunctions := responsible
  individuallyAccountableToLegislature := accountable
  hasBegunPerformingFunctions := begun
  hasTakenSchedule2OathOrAffirmation := oathTaken
  schedule2OathEvent := some section135_valid_mec_schedule2_oath_event
  powersAndFunctionsAssignedByPremier := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

/-- Build a list of MEC records with distinct stable identities. -/
def provincialMECsWithIds
    (base : ProvincialMECAppointment) (ids : List Nat) :
    List ProvincialMECAppointment :=
  ids.map fun id => { base with id := id }

/-- The standard council witnesses use consecutive, distinct MEC identities. -/
def provincialMECsWithCount
    (base : ProvincialMECAppointment) : Nat → List ProvincialMECAppointment
  | 0 => []
  | count + 1 =>
      { base with id := count } :: provincialMECsWithCount base count

def section135_valid_mec_appointment : ProvincialMECAppointment where
  isMemberOfProvincialLegislature := True
  appointedByPremier := True
  responsibleForAssignedFunctions := True
  individuallyAccountableToLegislature := True
  hasBegunPerformingFunctions := True
  hasTakenSchedule2OathOrAffirmation := True
  schedule2OathEvent := some section135_valid_mec_schedule2_oath_event
  powersAndFunctionsAssignedByPremier := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

/-- Sections 132–136: Executive Council membership, assignment,
accountability, continuity, oath and ethics. The member roster excludes the
Premier; its length is the constitutional MEC count. -/
structure ProvincialExecutiveCouncilGovernance where
  members : List ProvincialMECAppointment
  powersAndFunctionsAssignedByPremier : Prop
  premierMayDismissMembers : Prop
  collectivelyAccountableToLegislature : Prop
  actsInAccordanceWithConstitution : Prop
  provincialConstitutionHasBeenPassed : Prop
  actsInAccordanceWithProvincialConstitution : Prop
  fullAndRegularReports : Prop
  provincialLegislatureElectionHeld : Prop
  newlyElectedPremierHasAssumedOffice : Prop
  executiveCouncilContinues : Prop
  nationalEthicsCodePrescribedByNationalLegislation : Prop
  compliesWithNationalEthicsCode : Prop
  undertakesNoOtherPaidWork : Prop
  doesNotActInconsistentlyWithOffice : Prop
  doesNotExposeToConflictOfInterestRisk : Prop
  doesNotUsePositionForImproperBenefit : Prop
  doesNotUseEntrustedInformationForImproperBenefit : Prop

def ProvincialExecutiveCouncilGovernance.valid
    (c : ProvincialExecutiveCouncilGovernance) : Prop :=
  5 ≤ c.members.length ∧ c.members.length ≤ 10 ∧
  (∀ member ∈ c.members,
    member.isMemberOfProvincialLegislature ∧ member.appointedByPremier ∧
    member.responsibleForAssignedFunctions ∧
    member.individuallyAccountableToLegislature ∧
    (member.hasBegunPerformingFunctions →
      (member.hasTakenSchedule2OathOrAffirmation ∧
       ∃ event, member.schedule2OathEvent = some event ∧
         event.office = .premierOrActingPremierOrProvincialExecutiveCouncilMember ∧
         event.valid)) ∧
    member.governanceValid) ∧
  c.powersAndFunctionsAssignedByPremier ∧ c.premierMayDismissMembers ∧
  c.collectivelyAccountableToLegislature ∧
  c.actsInAccordanceWithConstitution ∧
  (c.provincialConstitutionHasBeenPassed →
    c.actsInAccordanceWithProvincialConstitution) ∧
  c.fullAndRegularReports ∧
  ((c.provincialLegislatureElectionHeld ∧
      ¬ c.newlyElectedPremierHasAssumedOffice) →
    c.executiveCouncilContinues) ∧
  c.nationalEthicsCodePrescribedByNationalLegislation ∧
  c.compliesWithNationalEthicsCode ∧
  c.undertakesNoOtherPaidWork ∧
  c.doesNotActInconsistentlyWithOffice ∧
  c.doesNotExposeToConflictOfInterestRisk ∧
  c.doesNotUsePositionForImproperBenefit ∧
  c.doesNotUseEntrustedInformationForImproperBenefit ∧
  (c.members.map (fun member => member.id)).Nodup

/-- Section 131: the Acting Premier hierarchy is conditional on absence,
inability or vacancy, and preserves the statutory order of designation. -/
theorem section131_acting_premier_requires_absence_inability_or_vacancy
    (a : ActingPremierSuccession) (h : a.valid) :
    a.premierAbsent ∨ a.premierUnableToFulfilDuties ∨ a.premierOfficeVacant :=
  h.1

theorem section131_premier_designation_is_required_for_first_tier
    (a : ActingPremierSuccession) (h : a.valid)
    (hSource : a.source = .premierDesignatedExecutiveCouncilMember) :
    a.premierDesignationMade ∧
    a.premierDesignatedMemberIsExecutiveCouncilMember ∧
    a.premierDesignatedMemberAvailable := by
  have hValid : a.sourceValid := h.2.2.1
  simpa [ActingPremierSuccession.sourceValid, hSource] using hValid

theorem section131_second_tier_requires_first_tier_unavailable_and_valid_council_designee
    (a : ActingPremierSuccession) (h : a.valid)
    (hSource : a.source = .executiveCouncilDesignatedMember) :
    a.premierDesignatedMemberUnavailable ∧
    a.councilDesignationMadeByOtherMembers ∧
    a.councilDesignatedMemberIsExecutiveCouncilMember ∧
    a.councilDesignatedMemberAvailable := by
  have hValid : a.sourceValid := h.2.2.1
  simpa [ActingPremierSuccession.sourceValid, hSource] using hValid

theorem section131_speaker_tier_requires_both_designation_tiers_unavailable
    (a : ActingPremierSuccession) (h : a.valid)
    (hSource : a.source = .speakerPendingLegislatureDesignation) :
    a.premierDesignatedMemberUnavailable ∧
      a.councilDesignatedMemberUnavailable := by
  have hValid : a.premierDesignatedMemberUnavailable ∧
      a.councilDesignatedMemberUnavailable ∧
      (a.legislatureDesignatedAnotherMember → ¬ a.speakerContinuesActing) ∧
      (¬ a.legislatureDesignatedAnotherMember → a.speakerContinuesActing) := by
    simpa [ActingPremierSuccession.sourceValid, hSource] using
      (show a.sourceValid from h.2.2.1)
  exact ⟨hValid.1, hValid.2.1⟩

theorem section131_speaker_acts_until_legislature_designates_successor
    (a : ActingPremierSuccession) (h : a.valid)
    (hSource : a.source = .speakerPendingLegislatureDesignation)
    (hNoDesignation : ¬ a.legislatureDesignatedAnotherMember) :
    a.speakerContinuesActing := by
  have hValid : a.premierDesignatedMemberUnavailable ∧
      a.councilDesignatedMemberUnavailable ∧
      (a.legislatureDesignatedAnotherMember → ¬ a.speakerContinuesActing) ∧
      (¬ a.legislatureDesignatedAnotherMember → a.speakerContinuesActing) := by
    simpa [ActingPremierSuccession.sourceValid, hSource] using
      (show a.sourceValid from h.2.2.1)
  exact hValid.2.2.2 hNoDesignation

theorem section131_speaker_ceases_when_legislature_designates_successor
    (a : ActingPremierSuccession) (h : a.valid)
    (hSource : a.source = .speakerPendingLegislatureDesignation)
    (hDesignation : a.legislatureDesignatedAnotherMember) :
    ¬ a.speakerContinuesActing := by
  have hValid : a.premierDesignatedMemberUnavailable ∧
      a.councilDesignatedMemberUnavailable ∧
      (a.legislatureDesignatedAnotherMember → ¬ a.speakerContinuesActing) ∧
      (¬ a.legislatureDesignatedAnotherMember → a.speakerContinuesActing) := by
    simpa [ActingPremierSuccession.sourceValid, hSource] using
      (show a.sourceValid from h.2.2.1)
  exact hValid.2.2.1 hDesignation

theorem section131_acting_premier_has_full_premier_powers
    (a : ActingPremierSuccession) (h : a.valid) :
    a.hasPremierResponsibilitiesPowersAndFunctions :=
  h.2.2.2.1

theorem section131_oath_precedes_assumption_of_functions
    (a : ActingPremierSuccession) (h : a.valid)
    (hAssumes : a.assumesFunctions) :
    a.oathTakenBeforeAssumption :=
  (h.2.2.2.2 hAssumes).1

theorem section131_schedule2_oath_or_affirmation_event_is_valid_before_assumption
    (a : ActingPremierSuccession) (h : a.valid)
    (hAssumes : a.assumesFunctions) :
    ∃ event, a.schedule2OathEvent = some event ∧
      event.office = .premierOrActingPremierOrProvincialExecutiveCouncilMember ∧
      event.valid :=
  (h.2.2.2.2 hAssumes).2

/-- A valid first-tier Acting Premier: the Premier has designated an
available member of the Executive Council, and the designation complies
with provincial law. -/
def section131_valid_first_tier_acting_premier : ActingPremierSuccession where
  premierAbsent := True
  premierUnableToFulfilDuties := False
  premierOfficeVacant := False
  source := .premierDesignatedExecutiveCouncilMember
  premierDesignationMade := True
  premierDesignatedMemberIsExecutiveCouncilMember := True
  premierDesignatedMemberAvailable := True
  councilDesignationMadeByOtherMembers := False
  councilDesignatedMemberIsExecutiveCouncilMember := False
  councilDesignatedMemberAvailable := False
  premierDesignatedMemberUnavailable := False
  councilDesignatedMemberUnavailable := False
  designationCompliesWithProvincialLaw := True
  legislatureDesignatedAnotherMember := False
  speakerContinuesActing := False
  hasPremierResponsibilitiesPowersAndFunctions := True
  assumesFunctions := True
  oathTakenBeforeAssumption := True
  schedule2OathEvent := some section129_valid_premier_schedule2_oath_event

theorem section131_valid_first_tier_acting_premier_is_valid :
    section131_valid_first_tier_acting_premier.valid := by
  refine ⟨Or.inl True.intro, True.intro, ?_, True.intro, ?_⟩
  · simp [ActingPremierSuccession.sourceValid,
      section131_valid_first_tier_acting_premier]
  · intro _
    refine ⟨True.intro, ?_⟩
    refine ⟨section129_valid_premier_schedule2_oath_event, rfl, ?_, ?_⟩
    · simp [section129_valid_premier_schedule2_oath_event]
    · exact section129_valid_premier_schedule2_oath_event_is_valid

/-- The solemn-affirmation alternative is also valid for an Acting
Premier; section 131(3) does not force the oath form. -/
def section131_valid_first_tier_acting_premier_by_affirmation :
    ActingPremierSuccession :=
  { section131_valid_first_tier_acting_premier with
    schedule2OathEvent := some section129_valid_premier_schedule2_affirmation_event }

theorem section131_valid_first_tier_acting_premier_by_affirmation_is_valid :
    section131_valid_first_tier_acting_premier_by_affirmation.valid := by
  refine ⟨Or.inl True.intro, True.intro, ?_, True.intro, ?_⟩
  · simp [ActingPremierSuccession.sourceValid,
      section131_valid_first_tier_acting_premier_by_affirmation,
      section131_valid_first_tier_acting_premier]
  · intro _
    refine ⟨True.intro, ?_⟩
    refine ⟨section129_valid_premier_schedule2_affirmation_event, rfl, ?_, ?_⟩
    · simp [section129_valid_premier_schedule2_affirmation_event,
        section129_valid_premier_schedule2_oath_event]
    · exact section129_valid_premier_schedule2_affirmation_event_is_valid

/-- Assuming the Premier's functions without a Schedule 2 event is
invalid even if the succession tier itself is otherwise valid. -/
def section131_assumes_without_schedule2_event : ActingPremierSuccession :=
  { section131_valid_first_tier_acting_premier with schedule2OathEvent := none }

theorem section131_assumes_without_schedule2_event_is_invalid :
    ¬ section131_assumes_without_schedule2_event.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_assumes_without_schedule2_event,
    section131_valid_first_tier_acting_premier]

/-- A valid Schedule 2 event for a Minister does not satisfy the Acting
Premier's distinct office-category requirement. -/
def section131_assumes_with_wrong_schedule2_office : ActingPremierSuccession :=
  { section131_valid_first_tier_acting_premier with
    schedule2OathEvent := some section129_mismatched_minister_oath_event }

theorem section131_assumes_with_wrong_schedule2_office_is_invalid :
    ¬ section131_assumes_with_wrong_schedule2_office.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_assumes_with_wrong_schedule2_office,
    section131_valid_first_tier_acting_premier,
    section129_mismatched_minister_oath_event]


/-- The second tier is valid only after the Premier-designated member is
unavailable and the other Executive Council members designate an available
Executive Council member. -/
def section131_valid_second_tier_acting_premier : ActingPremierSuccession where
  premierAbsent := False
  premierUnableToFulfilDuties := True
  premierOfficeVacant := False
  source := .executiveCouncilDesignatedMember
  premierDesignationMade := False
  premierDesignatedMemberIsExecutiveCouncilMember := False
  premierDesignatedMemberAvailable := False
  councilDesignationMadeByOtherMembers := True
  councilDesignatedMemberIsExecutiveCouncilMember := True
  councilDesignatedMemberAvailable := True
  premierDesignatedMemberUnavailable := True
  councilDesignatedMemberUnavailable := False
  designationCompliesWithProvincialLaw := True
  legislatureDesignatedAnotherMember := False
  speakerContinuesActing := False
  hasPremierResponsibilitiesPowersAndFunctions := True
  assumesFunctions := False
  oathTakenBeforeAssumption := False

theorem section131_valid_second_tier_acting_premier_is_valid :
    section131_valid_second_tier_acting_premier.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_valid_second_tier_acting_premier]

/-- The Speaker's residual tier is valid only after both Executive Council
designation tiers are unavailable. -/
def section131_valid_speaker_tier_acting_premier : ActingPremierSuccession where
  premierAbsent := False
  premierUnableToFulfilDuties := False
  premierOfficeVacant := True
  source := .speakerPendingLegislatureDesignation
  premierDesignationMade := False
  premierDesignatedMemberIsExecutiveCouncilMember := False
  premierDesignatedMemberAvailable := False
  councilDesignationMadeByOtherMembers := False
  councilDesignatedMemberIsExecutiveCouncilMember := False
  councilDesignatedMemberAvailable := False
  premierDesignatedMemberUnavailable := True
  councilDesignatedMemberUnavailable := True
  designationCompliesWithProvincialLaw := True
  legislatureDesignatedAnotherMember := False
  speakerContinuesActing := True
  hasPremierResponsibilitiesPowersAndFunctions := True
  assumesFunctions := False
  oathTakenBeforeAssumption := False

theorem section131_valid_speaker_tier_acting_premier_is_valid :
    section131_valid_speaker_tier_acting_premier.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_valid_speaker_tier_acting_premier]

/-- The Speaker stops acting once the legislature designates another
member; continuing beyond that point is invalid. -/
def section131_speaker_continues_after_successor_designated :
    ActingPremierSuccession :=
  { section131_valid_speaker_tier_acting_premier with
    legislatureDesignatedAnotherMember := True
    speakerContinuesActing := True }

theorem section131_speaker_continues_after_successor_designated_is_invalid :
    ¬ section131_speaker_continues_after_successor_designated.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_speaker_continues_after_successor_designated,
    section131_valid_speaker_tier_acting_premier]


/-- A designation cannot place a non-Executive-Council member in the
first-tier Acting Premier position. -/
def section131_first_tier_non_council_designee :
    ActingPremierSuccession where
  premierAbsent := True
  premierUnableToFulfilDuties := False
  premierOfficeVacant := False
  source := .premierDesignatedExecutiveCouncilMember
  premierDesignationMade := True
  premierDesignatedMemberIsExecutiveCouncilMember := False
  premierDesignatedMemberAvailable := True
  councilDesignationMadeByOtherMembers := False
  councilDesignatedMemberIsExecutiveCouncilMember := False
  councilDesignatedMemberAvailable := False
  premierDesignatedMemberUnavailable := False
  councilDesignatedMemberUnavailable := False
  designationCompliesWithProvincialLaw := True
  legislatureDesignatedAnotherMember := False
  speakerContinuesActing := False
  hasPremierResponsibilitiesPowersAndFunctions := True
  assumesFunctions := False
  oathTakenBeforeAssumption := False

theorem section131_first_tier_non_council_designee_is_invalid :
    ¬ section131_first_tier_non_council_designee.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_first_tier_non_council_designee]

/-- The Executive Council cannot bypass an available Premier-designated
first-tier member by activating the second tier. -/
def section131_second_tier_while_first_tier_available :
    ActingPremierSuccession where
  premierAbsent := True
  premierUnableToFulfilDuties := False
  premierOfficeVacant := False
  source := .executiveCouncilDesignatedMember
  premierDesignationMade := True
  premierDesignatedMemberIsExecutiveCouncilMember := True
  premierDesignatedMemberAvailable := True
  councilDesignationMadeByOtherMembers := True
  councilDesignatedMemberIsExecutiveCouncilMember := True
  councilDesignatedMemberAvailable := True
  premierDesignatedMemberUnavailable := False
  councilDesignatedMemberUnavailable := False
  designationCompliesWithProvincialLaw := True
  legislatureDesignatedAnotherMember := False
  speakerContinuesActing := False
  hasPremierResponsibilitiesPowersAndFunctions := True
  assumesFunctions := False
  oathTakenBeforeAssumption := False

theorem section131_second_tier_while_first_tier_available_is_invalid :
    ¬ section131_second_tier_while_first_tier_available.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_second_tier_while_first_tier_available]

/-- The Speaker's residual tier cannot displace an available Executive
Council designee from the second tier. -/
def section131_speaker_while_second_tier_available :
    ActingPremierSuccession where
  premierAbsent := True
  premierUnableToFulfilDuties := False
  premierOfficeVacant := False
  source := .speakerPendingLegislatureDesignation
  premierDesignationMade := True
  premierDesignatedMemberIsExecutiveCouncilMember := True
  premierDesignatedMemberAvailable := False
  councilDesignationMadeByOtherMembers := True
  councilDesignatedMemberIsExecutiveCouncilMember := True
  councilDesignatedMemberAvailable := True
  premierDesignatedMemberUnavailable := True
  councilDesignatedMemberUnavailable := False
  designationCompliesWithProvincialLaw := True
  legislatureDesignatedAnotherMember := False
  speakerContinuesActing := True
  hasPremierResponsibilitiesPowersAndFunctions := True
  assumesFunctions := False
  oathTakenBeforeAssumption := False

theorem section131_speaker_while_second_tier_available_is_invalid :
    ¬ section131_speaker_while_second_tier_available.valid := by
  simp [ActingPremierSuccession.valid, ActingPremierSuccession.sourceValid,
    section131_speaker_while_second_tier_available]

/-- Sections 132–136: clause-specific theorem anchors for Executive Council
composition, delegated responsibility, accountability, continuity, oath
and the statutory ethics restrictions. -/
theorem section132_executive_council_has_five_to_ten_mecs
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    5 ≤ c.members.length ∧ c.members.length ≤ 10 := by
  exact ⟨h.1, h.2.1⟩

theorem section132_executive_council_members_have_distinct_identities
    (c : ProvincialExecutiveCouncilGovernance) (h : c.valid) :
    (c.members.map (fun member => member.id)).Nodup := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hDistinct⟩
  exact hDistinct

theorem section132_each_mec_is_a_legislature_member_and_premier_appointed
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) (member : ProvincialMECAppointment)
    (hMember : member ∈ c.members) :
    member.isMemberOfProvincialLegislature ∧ member.appointedByPremier := by
  have hMemberValid := h.2.2.1 member hMember
  exact ⟨hMemberValid.1, hMemberValid.2.1⟩

/-- Five MECs is the inclusive lower boundary under section 132(1). -/
def section132_five_mec_council : ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount section135_valid_mec_appointment 5
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section132_five_mec_council_is_valid :
    section132_five_mec_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section132_five_mec_council]

/-- Ten MECs is the inclusive upper boundary under section 132(1). -/
def section132_ten_mec_council : ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount section135_valid_mec_appointment 10
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section132_ten_mec_council_is_valid :
    section132_ten_mec_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section132_ten_mec_council]

/-- Four MECs are insufficient, even if every listed member otherwise
satisfies the appointment and legislature-membership requirements. -/
def section132_four_mec_council : ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 4
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section132_four_mec_council_is_invalid :
    ¬ section132_four_mec_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section132_four_mec_council]

/-- Eleven MECs exceed the upper boundary under section 132(1). -/
def section132_eleven_mec_council : ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 11
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section132_eleven_mec_council_is_invalid :
    ¬ section132_eleven_mec_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section132_eleven_mec_council]

/-- Five records do not constitute five MECs if they all carry the same
stable identity. -/
def section132_duplicate_mec_identity_council :
    ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    members := List.replicate 5 section135_valid_mec_appointment }

theorem section132_duplicate_mec_identity_council_is_invalid :
    ¬ section132_duplicate_mec_identity_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    ProvincialMECAppointment.governanceValid,
    section132_duplicate_mec_identity_council,
    section132_five_mec_council,
    provincialMECsWithCount, provincialMECsWithIds]

/-- A council of the correct size is still invalid if one appointed MEC
is not a member of the provincial legislature. -/
def section132_non_legislator_mec_council : ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 4 ++ provincialMECsWithIds (mkProvincialMECAppointment False True True True True True) [4]
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section132_non_legislator_mec_council_is_invalid :
    ¬ section132_non_legislator_mec_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section132_non_legislator_mec_council]

/-- A council of the correct size is invalid if a listed MEC was not
appointed by the Premier. -/
def section132_unappointed_mec_council : ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 4 ++ provincialMECsWithIds (mkProvincialMECAppointment True False True True True True) [4]
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section132_unappointed_mec_council_is_invalid :
    ¬ section132_unappointed_mec_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section132_unappointed_mec_council]

/-- Section 133(1): a MEC's assigned executive responsibilities attach
to that MEC individually; an aggregate council assertion cannot excuse one
member's failure to be responsible for the assigned functions. -/
def section133_member_not_responsible_council : ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 4 ++ provincialMECsWithIds (mkProvincialMECAppointment True True False True True True) [4]
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section133_member_not_responsible_council_is_invalid :
    ¬ section133_member_not_responsible_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section133_member_not_responsible_council]

/-- Section 133(2): individual accountability is checked for each MEC,
separately from the Executive Council's collective accountability. -/
def section133_member_not_individually_accountable_council :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 4 ++ provincialMECsWithIds (mkProvincialMECAppointment True True True False True True) [4]
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section133_member_not_individually_accountable_council_is_invalid :
    ¬ section133_member_not_individually_accountable_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section133_member_not_individually_accountable_council]

/-- Section 133(3)(a): the provincial-constitution limb is conditional on
a provincial constitution having been passed. -/
def section133_no_provincial_constitution_council :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 5
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := False
  actsInAccordanceWithProvincialConstitution := False
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section133_no_provincial_constitution_council_is_valid :
    section133_no_provincial_constitution_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section133_no_provincial_constitution_council]

/-- Section 133(3)(b): full and regular reporting is an independent
obligation; constitutional compliance cannot substitute for missing reports. -/
def section133_council_without_full_regular_reports :
    ProvincialExecutiveCouncilGovernance :=
  { section133_no_provincial_constitution_council with
    fullAndRegularReports := False }

theorem section133_council_without_full_regular_reports_is_invalid :
    ¬ section133_council_without_full_regular_reports.valid := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, hReports, _, _, _, _, _, _, _, _, _⟩
  change False at hReports
  exact hReports

/-- Where a provincial constitution has been passed, failure to act in
accordance with it invalidates the section 133 governance model. -/
def section133_passed_provincial_constitution_but_noncompliant_council :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 5
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := False
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section133_passed_provincial_constitution_but_noncompliant_council_is_invalid :
    ¬ section133_passed_provincial_constitution_but_noncompliant_council.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section133_passed_provincial_constitution_but_noncompliant_council]

/-- Section 134: the outgoing Executive Council remains competent
through the transition after an election until the newly elected Premier
assumes office. -/
def section134_transition_council_remains_competent :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 5
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := True
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := True
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section134_transition_council_remains_competent_is_valid :
    section134_transition_council_remains_competent.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section134_transition_council_remains_competent]

/-- Once the newly elected Premier has assumed office, section 134 no
longer requires the outgoing Executive Council to continue. -/
def section134_new_premier_assumed_outgoing_council_ended :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 5
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := True
  newlyElectedPremierHasAssumedOffice := True
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section134_new_premier_assumed_outgoing_council_ended_is_valid :
    section134_new_premier_assumed_outgoing_council_ended.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section134_new_premier_assumed_outgoing_council_ended]

/-- An outgoing Executive Council cannot cease functioning in the
post-election interval before the newly elected Premier assumes office. -/
def section134_transition_council_wrongly_ceases :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 5
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := True
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section134_transition_council_wrongly_ceases_is_invalid :
    ¬ section134_transition_council_wrongly_ceases.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section134_transition_council_wrongly_ceases]

/-- A MEC who has not yet begun performing functions need not already
have taken the section 135 oath. -/
def section135_mec_not_yet_started_functions :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True False False) 5
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section135_mec_not_yet_started_functions_is_valid :
    section135_mec_not_yet_started_functions.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section135_mec_not_yet_started_functions]

/-- A MEC who begins performing functions without first taking the
Schedule 2 oath or affirmation violates section 135. -/
def section135_mec_begins_without_oath :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount (mkProvincialMECAppointment True True True True True True) 4 ++
    provincialMECsWithIds (mkProvincialMECAppointment True True True True True False) [4]
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section135_mec_begins_without_oath_is_invalid :
    ¬ section135_mec_begins_without_oath.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section135_mec_begins_without_oath]

/-- A council-wide assertion that the Premier assigns functions cannot
cure a roster entry for which no powers or functions were assigned. -/
def section132_one_mec_without_assigned_functions :
    ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    members := provincialMECsWithCount section135_valid_mec_appointment 4 ++
      provincialMECsWithIds { section135_valid_mec_appointment with
        powersAndFunctionsAssignedByPremier := False } [4] }

theorem section132_one_mec_without_assigned_functions_is_invalid :
    ¬ section132_one_mec_without_assigned_functions.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    ProvincialMECAppointment.governanceValid,
    section132_one_mec_without_assigned_functions,
    section132_five_mec_council,
    section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid]

theorem section132_premier_assigns_functions_and_may_dismiss
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.powersAndFunctionsAssignedByPremier ∧ c.premierMayDismissMembers := by
  rcases h with ⟨_, _, _, hAssigned, hDismiss, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hAssigned, hDismiss⟩

theorem section133_each_member_responsible_for_assigned_functions
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) (member : ProvincialMECAppointment)
    (hMember : member ∈ c.members) :
    member.responsibleForAssignedFunctions :=
  (h.2.2.1 member hMember).2.2.1

theorem section133_each_member_individually_accountable
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) (member : ProvincialMECAppointment)
    (hMember : member ∈ c.members) :
    member.individuallyAccountableToLegislature :=
  (h.2.2.1 member hMember).2.2.2.1

theorem section132_each_mec_has_premier_assigned_powers_and_functions
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) (member : ProvincialMECAppointment)
    (hMember : member ∈ c.members) :
    member.powersAndFunctionsAssignedByPremier :=
  (h.2.2.1 member hMember).2.2.2.2.2.1

theorem section136_each_mec_must_observe_individual_ethics_restrictions
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) (member : ProvincialMECAppointment)
    (hMember : member ∈ c.members) :
    member.compliesWithNationalEthicsCode ∧
    member.undertakesNoOtherPaidWork ∧
    member.doesNotActInconsistentlyWithOffice ∧
    member.doesNotExposeToConflictOfInterestRisk ∧
    member.doesNotUsePositionForImproperBenefit ∧
    member.doesNotUseEntrustedInformationForImproperBenefit := by
  have hMemberGovernance := (h.2.2.1 member hMember).2.2.2.2.2
  exact ⟨hMemberGovernance.2.1, hMemberGovernance.2.2.1,
    hMemberGovernance.2.2.2.1, hMemberGovernance.2.2.2.2.1,
    hMemberGovernance.2.2.2.2.2.1, hMemberGovernance.2.2.2.2.2.2⟩

theorem section133_collective_accountability
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.collectivelyAccountableToLegislature := by
  rcases h with ⟨_, _, _, _, _, hAccountable, _, _, _, _, _, _, _, _⟩
  exact hAccountable

theorem section133_constitutional_compliance_and_regular_reports
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.actsInAccordanceWithConstitution ∧
      (c.provincialConstitutionHasBeenPassed →
        c.actsInAccordanceWithProvincialConstitution) ∧
      c.fullAndRegularReports := by
  rcases h with ⟨_, _, _, _, _, _, hConstitution, hProvincial, hReports, _, _, _, _, _⟩
  exact ⟨hConstitution, hProvincial, hReports⟩

theorem section134_executive_council_continues_during_transition
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid)
    (hElection : c.provincialLegislatureElectionHeld)
    (hNoNewPremier : ¬ c.newlyElectedPremierHasAssumedOffice) :
    c.executiveCouncilContinues := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hContinuity, _, _, _, _⟩
  exact hContinuity ⟨hElection, hNoNewPremier⟩

theorem section135_each_mec_must_take_oath_before_performing_functions
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) (member : ProvincialMECAppointment)
    (hMember : member ∈ c.members)
    (hBegun : member.hasBegunPerformingFunctions) :
    member.hasTakenSchedule2OathOrAffirmation :=
  ((h.2.2.1 member hMember).2.2.2.2.1 hBegun).1

theorem section135_each_started_mec_has_a_valid_office_matched_schedule2_event
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) (member : ProvincialMECAppointment)
    (hMember : member ∈ c.members)
    (hBegun : member.hasBegunPerformingFunctions) :
    ∃ event, member.schedule2OathEvent = some event ∧
      event.office = .premierOrActingPremierOrProvincialExecutiveCouncilMember ∧
      event.valid :=
  ((h.2.2.1 member hMember).2.2.2.2.1 hBegun).2

/-- A Schedule 2 oath with an impermissible administering authority
is not a valid MEC oath event. -/
def section135_mec_oath_event_wrong_authority : Schedule2OathEvent :=
  { section135_valid_mec_schedule2_oath_event with
    administeringAuthority := .nationalLegislation }

theorem section135_mec_oath_event_wrong_authority_is_invalid :
    ¬ section135_mec_oath_event_wrong_authority.valid := by
  simp [Schedule2OathEvent.valid,
    section135_mec_oath_event_wrong_authority,
    section135_valid_mec_schedule2_oath_event,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid]

/-- A MEC cannot satisfy section 135 by relying on an oath event that
uses the wrong administering authority, even if the Boolean record says
that an oath was taken. -/
def section135_mec_begins_after_invalid_oath_event :
    ProvincialExecutiveCouncilGovernance where
  members := provincialMECsWithCount section135_valid_mec_appointment 4 ++
    provincialMECsWithIds { section135_valid_mec_appointment with
      schedule2OathEvent := some section135_mec_oath_event_wrong_authority } [4]
  powersAndFunctionsAssignedByPremier := True
  premierMayDismissMembers := True
  collectivelyAccountableToLegislature := True
  actsInAccordanceWithConstitution := True
  provincialConstitutionHasBeenPassed := True
  actsInAccordanceWithProvincialConstitution := True
  fullAndRegularReports := True
  provincialLegislatureElectionHeld := False
  newlyElectedPremierHasAssumedOffice := False
  executiveCouncilContinues := False
  nationalEthicsCodePrescribedByNationalLegislation := True
  compliesWithNationalEthicsCode := True
  undertakesNoOtherPaidWork := True
  doesNotActInconsistentlyWithOffice := True
  doesNotExposeToConflictOfInterestRisk := True
  doesNotUsePositionForImproperBenefit := True
  doesNotUseEntrustedInformationForImproperBenefit := True

theorem section135_mec_begins_after_invalid_oath_event_is_invalid :
    ¬ section135_mec_begins_after_invalid_oath_event.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section135_mec_begins_after_invalid_oath_event,
    section135_valid_mec_appointment,
    section135_mec_oath_event_wrong_authority,
    section135_valid_mec_schedule2_oath_event,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid]

theorem section136_national_ethics_code_must_be_prescribed_by_legislation
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.nationalEthicsCodePrescribedByNationalLegislation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hPrescribed, _, _, _, _, _, _⟩
  exact hPrescribed

theorem section136_members_must_comply_with_national_ethics_code
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.compliesWithNationalEthicsCode := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hEthics, _, _, _, _, _⟩
  exact hEthics

theorem section136_members_may_not_undertake_other_paid_work
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.undertakesNoOtherPaidWork := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hPaidWork, _, _, _, _⟩
  exact hPaidWork

theorem section136_members_must_not_act_inconsistently_with_office
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.doesNotActInconsistentlyWithOffice := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hInconsistent, _, _, _⟩
  exact hInconsistent

theorem section136_members_must_not_expose_themselves_to_conflict_risk
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.doesNotExposeToConflictOfInterestRisk := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hConflict, _, _⟩
  exact hConflict

theorem section136_members_must_not_misuse_position_for_improper_benefit
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.doesNotUsePositionForImproperBenefit := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hPosition, _⟩
  exact hPosition

theorem section136_members_must_not_misuse_entrusted_information_for_improper_benefit
    (c : ProvincialExecutiveCouncilGovernance)
    (h : c.valid) :
    c.doesNotUseEntrustedInformationForImproperBenefit := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hInformation⟩
  exact hInformation.1

/-- A council cannot satisfy section 136(1) merely by claiming to
follow an ethics code: the code must itself be prescribed by national
legislation. -/
def section136_ethics_code_not_legislated : ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    nationalEthicsCodePrescribedByNationalLegislation := False }

theorem section136_ethics_code_not_legislated_is_invalid :
    ¬ section136_ethics_code_not_legislated.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section136_ethics_code_not_legislated, section132_five_mec_council]

/-- Section 136(2)(a): any other paid work by a MEC is prohibited. -/
def section136_mec_undertakes_other_paid_work : ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with undertakesNoOtherPaidWork := False }

theorem section136_mec_undertakes_other_paid_work_is_invalid :
    ¬ section136_mec_undertakes_other_paid_work.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section136_mec_undertakes_other_paid_work, section132_five_mec_council]

/-- The ethics prohibitions apply to each MEC, not merely to an
aggregate council-level status. -/
def section136_one_mec_undertakes_other_paid_work :
    ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    members := provincialMECsWithCount section135_valid_mec_appointment 4 ++
      provincialMECsWithIds { section135_valid_mec_appointment with
        undertakesNoOtherPaidWork := False } [4] }

theorem section136_one_mec_undertakes_other_paid_work_is_invalid :
    ¬ section136_one_mec_undertakes_other_paid_work.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    ProvincialMECAppointment.governanceValid,
    section136_one_mec_undertakes_other_paid_work,
    section132_five_mec_council,
    section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid]

/-- Section 136(2)(b): conduct inconsistent with the MEC's office is
prohibited. -/
def section136_mec_acts_inconsistently_with_office :
    ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    doesNotActInconsistentlyWithOffice := False }

theorem section136_mec_acts_inconsistently_with_office_is_invalid :
    ¬ section136_mec_acts_inconsistently_with_office.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section136_mec_acts_inconsistently_with_office,
    section132_five_mec_council]

/-- Section 136(2)(b): exposing oneself to a situation involving a risk
of conflict between official responsibilities and private interests is
separately prohibited. -/
def section136_mec_exposes_conflict_risk :
    ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    doesNotExposeToConflictOfInterestRisk := False }

theorem section136_mec_exposes_conflict_risk_is_invalid :
    ¬ section136_mec_exposes_conflict_risk.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section136_mec_exposes_conflict_risk, section132_five_mec_council]

/-- Section 136(2)(c): misuse of the MEC's position for self-enrichment
or improper benefit to another person is prohibited. -/
def section136_mec_misuses_position_for_benefit :
    ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    doesNotUsePositionForImproperBenefit := False }

theorem section136_mec_misuses_position_for_benefit_is_invalid :
    ¬ section136_mec_misuses_position_for_benefit.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section136_mec_misuses_position_for_benefit,
    section132_five_mec_council]

/-- Section 136(2)(c): misuse of information entrusted to the MEC for
self-enrichment or improper benefit to another person is independently
prohibited. -/
def section136_mec_misuses_entrusted_information :
    ProvincialExecutiveCouncilGovernance :=
  { section132_five_mec_council with
    doesNotUseEntrustedInformationForImproperBenefit := False }

theorem section136_mec_misuses_entrusted_information_is_invalid :
    ¬ section136_mec_misuses_entrusted_information.valid := by
  simp [ProvincialExecutiveCouncilGovernance.valid,
    ProvincialMECAppointment.governanceValid,
    Schedule2OathEvent.valid,
    Schedule2OathCommitment.matchesOffice,
    Schedule2OathCommitment.compliant,
    ExecutiveOfficeOathCommitment.compliant,
    Schedule2Invocation.valid,
    section135_valid_mec_schedule2_oath_event,
    provincialMECsWithCount, provincialMECsWithIds,
    mkProvincialMECAppointment, section135_valid_mec_appointment,
    section135_valid_mec_schedule2_oath_event_is_valid,
    section136_mec_misuses_entrusted_information,
    section132_five_mec_council]

/-- Sections 137–138: distinguish proclamation-based transfer from
temporary assignment triggered by absence or inability. -/
structure ProvincialExecutiveFunctionTransfer where
  executiveCouncilMECs : List Nat
  sourceMEC : Nat
  recipientMEC : Nat
  transferredByPremierProclamation : Prop
  administrationOfLegislationEntrustedToAnotherMEC : Prop
  powerOrFunctionConferredByLegislationEntrustedToAnotherMEC : Prop

def ProvincialExecutiveFunctionTransfer.valid
    (t : ProvincialExecutiveFunctionTransfer) : Prop :=
  t.transferredByPremierProclamation ∧
  (t.administrationOfLegislationEntrustedToAnotherMEC ∨
    t.powerOrFunctionConferredByLegislationEntrustedToAnotherMEC) ∧
  t.sourceMEC ∈ t.executiveCouncilMECs ∧
  t.recipientMEC ∈ t.executiveCouncilMECs ∧
  t.sourceMEC ≠ t.recipientMEC

structure ProvincialTemporaryFunctionAssignment where
  executiveCouncilMECs : List Nat
  sourceMEC : Nat
  recipientMEC : Nat
  otherMECAbsent : Prop
  otherMECUnableToAct : Prop
  functionBelongsToOtherMEC : Prop
  assignedToMEC : Prop

def ProvincialTemporaryFunctionAssignment.valid
    (a : ProvincialTemporaryFunctionAssignment) : Prop :=
  (a.otherMECAbsent ∨ a.otherMECUnableToAct) ∧
  a.functionBelongsToOtherMEC ∧ a.assignedToMEC ∧
  a.sourceMEC ∈ a.executiveCouncilMECs ∧
  a.recipientMEC ∈ a.executiveCouncilMECs ∧
  a.sourceMEC ≠ a.recipientMEC

/-- Section 139(2): continuation of a subsection (1)(b) intervention
is conditional on the Minister's 28-day approval window, the NCOP's
180-day approval window, and regular Council review while the intervention
continues. -/
structure ProvincialInterventionContinuation where
  daysSinceInterventionStarted : Nat
  interventionContinues : Prop
  ministerDisapprovedWithin28Days : Prop
  ministerApprovalObtained : Prop
  ncopDisapprovedWithin180Days : Prop
  ncopApprovalObtained : Prop
  councilReviewsInterventionRegularly : Prop
  councilHasPowerToRecommendMeasures : Prop

def ProvincialInterventionContinuation.valid
    (c : ProvincialInterventionContinuation) : Prop :=
  c.interventionContinues →
    ¬ c.ministerDisapprovedWithin28Days ∧
    (c.daysSinceInterventionStarted < 28 ∨ c.ministerApprovalObtained) ∧
    ¬ c.ncopDisapprovedWithin180Days ∧
    (c.daysSinceInterventionStarted < 180 ∨ c.ncopApprovalObtained) ∧
    c.councilReviewsInterventionRegularly ∧
    c.councilHasPowerToRecommendMeasures

/-- Section 139 intervention jurisdiction is tied to an executive
obligation sourced in the Constitution or legislation. -/
inductive Section139MunicipalObligationSource
  | constitution
  | legislation
  deriving DecidableEq, Repr

/-- Section 139: the intervention routes have different triggers, mandatory
steps, notice periods and termination safeguards. -/
structure ProvincialLocalGovernmentIntervention where
  obligationSource : Section139MunicipalObligationSource := .constitution
  municipalityFailsExecutiveObligation : Prop
  directiveIssued : Prop
  directiveDescribesFailureAndRequiredSteps : Prop
  responsibilityAssumed : Prop
  maintainsEssentialNationalStandards : Prop
  meetsEstablishedMinimumServiceStandards : Prop
  preventsUnreasonablePrejudiceToAnotherMunicipality : Prop
  preventsUnreasonablePrejudiceToProvinceAsWhole : Prop
  maintainsEconomicUnity : Prop
  dissolvesCouncilUnderExceptionalCircumstances : Prop
  administratorAppointedUntilNewCouncil : Prop
  writtenNoticeForSubsection1b : Prop
  noticeToMinisterAndLegislatureAndNCOPWithinDays : Nat
  writtenNoticeToCabinetMemberResponsibleForLocalGovernment : Prop
  writtenNoticeToRelevantProvincialLegislature : Prop
  writtenNoticeToNCOP : Prop
  noticeToCabinetMemberWithinDays : Nat
  noticeToProvincialLegislatureWithinDays : Nat
  noticeToNCOPWithinDays : Nat
  subsection2Continuation : ProvincialInterventionContinuation
  dissolutionNoticeImmediatelySubmitted : Prop
  dissolutionNoticeIsWritten : Prop := False
  dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment : Prop
  dissolutionNoticeToRelevantProvincialLegislature : Prop
  dissolutionNoticeToNCOP : Prop
  dissolutionNoticeReceivedByMunicipalCouncil : Prop := False
  /-- Elapsed days measured from the Municipal Council's receipt of the
  dissolution notice, the express statutory clock in section 139(3)(b). -/
  daysFromMunicipalCouncilReceiptUntilDissolutionEffective : Nat := 14
  dissolutionSetAsideWithin14Days : Prop
  setAsideByResponsibleCabinetMember : Prop := False
  setAsideByMunicipalCouncil : Prop := False
  budgetOrRevenueApprovalFailure : Prop
  mandatoryBudgetIntervention : Prop
  /-- Appropriate steps must be taken to secure approval; actual approval is a separate outcome. -/
  appropriateBudgetInterventionStepsTaken : Prop := True
  budgetOrRevenueMeasuresApproved : Prop
  budgetInterventionDissolvesCouncil : Prop
  budgetInterventionAdministratorUntilNewCouncil : Prop
  temporaryBudgetOrRevenueMeasuresApproved : Prop
  temporaryBudgetOrRevenueMeasuresProvideForContinuedFunctioning : Prop := False
  financialAffairsCrisis : Prop := False
  seriousOrPersistentMaterialBreach : Prop := False
  breachConcernsBasicServicesOrFinancialCommitments : Prop := False
  municipalityAdmitsInabilityToMeetObligations : Prop
  admittedInabilityConcernsBasicServicesOrFinancialCommitments : Prop := False
  recoveryPlanImposed : Prop
  recoveryPlanAimsToSecureBasicServicesOrFinancialCommitments : Prop := False
  recoveryPlanPreparedUnderNationalLaw : Prop
  recoveryPlanBindsOnlyToExtentNecessary : Prop
  councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures : Prop
  municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan : Prop
  councilDissolvedForRecoveryPlan : Prop
  recoveryPlanAdministratorUntilNewCouncil : Prop
  recoveryPlanTemporaryBudgetOrRevenueOrOtherMeasuresApproved : Prop
  recoveryPlanMeasuresProvideForContinuedMunicipalFunctioning : Prop := False
  provincialExecutiveAssumesRecoveryImplementation : Prop
  recoveryImplementationLimitedToMunicipalInabilityOrNonImplementation : Prop
  subsection4Or5NoticeWithinSevenDays : Prop
  subsection4Or5WrittenNotice : Prop := False
  subsection4Or5NoticeToCabinetMemberWithinSevenDays : Prop
  subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays : Prop
  subsection4Or5NoticeToNCOPWithinSevenDays : Prop
  subsection4Or5NoticeToCabinetMemberDays : Nat := 0
  subsection4Or5NoticeToProvincialLegislatureDays : Nat := 0
  subsection4Or5NoticeToNCOPDays : Nat := 0
  provincialExecutiveCannotOrDoesNotOrInadequatelyExercisesPowers : Prop
  nationalExecutiveMustInterveneIfProvinceFails : Prop
  nationalExecutiveUsesSubsection4Or5Route : Prop
  interventionStepsAreAppropriate : Prop
  assumedResponsibilityLimitedToExtentNecessary : Prop
  exceptionalCircumstancesWarrantDissolution : Prop
  dissolutionTakesEffect : Prop

/-- Section 139(5) has two distinct recovery-plan triggers. The financial
crisis route is conjunctive: a crisis in municipal financial affairs must
result in a serious or persistent material breach concerning basic services
or financial commitments. The admission route has its own subject-matter
limitation. -/
def Section139RecoveryPlanTrigger
    (i : ProvincialLocalGovernmentIntervention) : Prop :=
  (i.financialAffairsCrisis ∧
    i.seriousOrPersistentMaterialBreach ∧
    i.breachConcernsBasicServicesOrFinancialCommitments) ∨
  (i.municipalityAdmitsInabilityToMeetObligations ∧
    i.admittedInabilityConcernsBasicServicesOrFinancialCommitments)

def ProvincialLocalGovernmentIntervention.valid
    (i : ProvincialLocalGovernmentIntervention) : Prop :=
  ((i.directiveIssued ∨ i.responsibilityAssumed ∨
      i.dissolvesCouncilUnderExceptionalCircumstances ∨
      i.budgetOrRevenueApprovalFailure) →
    i.municipalityFailsExecutiveObligation) ∧
  (i.directiveIssued → i.directiveDescribesFailureAndRequiredSteps) ∧
  (i.responsibilityAssumed →
    (i.maintainsEssentialNationalStandards ∨
      i.meetsEstablishedMinimumServiceStandards ∨
      i.preventsUnreasonablePrejudiceToAnotherMunicipality ∨
      i.preventsUnreasonablePrejudiceToProvinceAsWhole ∨
      i.maintainsEconomicUnity)) ∧
  (i.dissolvesCouncilUnderExceptionalCircumstances →
    i.administratorAppointedUntilNewCouncil) ∧
  (i.responsibilityAssumed →
    i.writtenNoticeForSubsection1b ∧
    i.noticeToMinisterAndLegislatureAndNCOPWithinDays ≤ 14 ∧
    i.writtenNoticeToCabinetMemberResponsibleForLocalGovernment ∧
    i.writtenNoticeToRelevantProvincialLegislature ∧
    i.writtenNoticeToNCOP ∧
    i.noticeToCabinetMemberWithinDays ≤ 14 ∧
    i.noticeToProvincialLegislatureWithinDays ≤ 14 ∧
    i.noticeToNCOPWithinDays ≤ 14 ∧
    i.subsection2Continuation.valid) ∧
  (i.dissolvesCouncilUnderExceptionalCircumstances →
    i.dissolutionNoticeImmediatelySubmitted ∧
    i.dissolutionNoticeIsWritten ∧
    i.dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment ∧
    i.dissolutionNoticeToRelevantProvincialLegislature ∧
    i.dissolutionNoticeToNCOP ∧
    i.dissolutionNoticeReceivedByMunicipalCouncil ∧
    i.exceptionalCircumstancesWarrantDissolution ∧
    (i.dissolutionSetAsideWithin14Days ↔
      (i.setAsideByResponsibleCabinetMember ∨ i.setAsideByMunicipalCouncil)) ∧
    (i.dissolutionSetAsideWithin14Days → ¬ i.dissolutionTakesEffect) ∧
    (¬ i.dissolutionSetAsideWithin14Days →
      i.dissolutionTakesEffect ∧
      i.daysFromMunicipalCouncilReceiptUntilDissolutionEffective = 14)) ∧
  (i.budgetOrRevenueApprovalFailure →
    i.mandatoryBudgetIntervention ∧ i.appropriateBudgetInterventionStepsTaken ∧
    (i.budgetInterventionDissolvesCouncil →
      i.budgetInterventionAdministratorUntilNewCouncil ∧
      i.temporaryBudgetOrRevenueMeasuresApproved ∧
      i.temporaryBudgetOrRevenueMeasuresProvideForContinuedFunctioning)) ∧
  ((Section139RecoveryPlanTrigger i) →
    i.recoveryPlanImposed ∧
    i.recoveryPlanAimsToSecureBasicServicesOrFinancialCommitments ∧
    i.recoveryPlanPreparedUnderNationalLaw ∧
    i.recoveryPlanBindsOnlyToExtentNecessary) ∧
  ((i.councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures →
      i.councilDissolvedForRecoveryPlan ∧
      i.recoveryPlanAdministratorUntilNewCouncil ∧
      i.recoveryPlanTemporaryBudgetOrRevenueOrOtherMeasuresApproved ∧
      i.recoveryPlanMeasuresProvideForContinuedMunicipalFunctioning) ∧
    ((¬ i.councilDissolvedForRecoveryPlan ∧
      i.municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan) →
      i.provincialExecutiveAssumesRecoveryImplementation ∧
      i.recoveryImplementationLimitedToMunicipalInabilityOrNonImplementation)) ∧
  ((i.budgetOrRevenueApprovalFailure ∨
    Section139RecoveryPlanTrigger i) →
    i.subsection4Or5NoticeWithinSevenDays ∧
    i.subsection4Or5WrittenNotice ∧
    i.subsection4Or5NoticeToCabinetMemberWithinSevenDays ∧
    i.subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays ∧
    i.subsection4Or5NoticeToNCOPWithinSevenDays ∧
    i.subsection4Or5NoticeToCabinetMemberDays ≤ 7 ∧
    i.subsection4Or5NoticeToProvincialLegislatureDays ≤ 7 ∧
    i.subsection4Or5NoticeToNCOPDays ≤ 7) ∧
  ((i.budgetOrRevenueApprovalFailure ∨
    Section139RecoveryPlanTrigger i) ∧
    i.provincialExecutiveCannotOrDoesNotOrInadequatelyExercisesPowers →
    (i.nationalExecutiveMustInterveneIfProvinceFails ∧
      i.nationalExecutiveUsesSubsection4Or5Route)) ∧
  ((i.directiveIssued ∨ i.responsibilityAssumed ∨
    i.dissolvesCouncilUnderExceptionalCircumstances) →
    i.interventionStepsAreAppropriate) ∧
  (i.responsibilityAssumed →
    i.assumedResponsibilityLimitedToExtentNecessary)

/-- An empty intervention record is valid when no intervention route is
invoked. It provides a neutral base for testing conditional safeguards. -/
def section139_no_intervention : ProvincialLocalGovernmentIntervention where
  municipalityFailsExecutiveObligation := False
  directiveIssued := False
  directiveDescribesFailureAndRequiredSteps := False
  responsibilityAssumed := False
  maintainsEssentialNationalStandards := False
  meetsEstablishedMinimumServiceStandards := False
  preventsUnreasonablePrejudiceToAnotherMunicipality := False
  preventsUnreasonablePrejudiceToProvinceAsWhole := False
  maintainsEconomicUnity := False
  dissolvesCouncilUnderExceptionalCircumstances := False
  administratorAppointedUntilNewCouncil := False
  writtenNoticeForSubsection1b := False
  noticeToMinisterAndLegislatureAndNCOPWithinDays := 0
  writtenNoticeToCabinetMemberResponsibleForLocalGovernment := False
  writtenNoticeToRelevantProvincialLegislature := False
  writtenNoticeToNCOP := False
  noticeToCabinetMemberWithinDays := 0
  noticeToProvincialLegislatureWithinDays := 0
  noticeToNCOPWithinDays := 0
  subsection2Continuation := {
    daysSinceInterventionStarted := 0
    interventionContinues := False
    ministerDisapprovedWithin28Days := False
    ministerApprovalObtained := False
    ncopDisapprovedWithin180Days := False
    ncopApprovalObtained := False
    councilReviewsInterventionRegularly := False
    councilHasPowerToRecommendMeasures := True
  }
  dissolutionNoticeImmediatelySubmitted := False
  dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment := False
  dissolutionNoticeToRelevantProvincialLegislature := False
  dissolutionNoticeToNCOP := False
  daysFromMunicipalCouncilReceiptUntilDissolutionEffective := 0
  dissolutionSetAsideWithin14Days := False
  budgetOrRevenueApprovalFailure := False
  mandatoryBudgetIntervention := False
  budgetOrRevenueMeasuresApproved := False
  budgetInterventionDissolvesCouncil := False
  budgetInterventionAdministratorUntilNewCouncil := False
  temporaryBudgetOrRevenueMeasuresApproved := False
  financialAffairsCrisis := False
  seriousOrPersistentMaterialBreach := False
  breachConcernsBasicServicesOrFinancialCommitments := False
  admittedInabilityConcernsBasicServicesOrFinancialCommitments := False
  municipalityAdmitsInabilityToMeetObligations := False
  recoveryPlanImposed := False
  recoveryPlanPreparedUnderNationalLaw := False
  recoveryPlanBindsOnlyToExtentNecessary := False
  councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures := False
  municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan := False
  councilDissolvedForRecoveryPlan := False
  recoveryPlanAdministratorUntilNewCouncil := False
  recoveryPlanTemporaryBudgetOrRevenueOrOtherMeasuresApproved := False
  provincialExecutiveAssumesRecoveryImplementation := False
  recoveryImplementationLimitedToMunicipalInabilityOrNonImplementation := False
  subsection4Or5NoticeWithinSevenDays := False
  subsection4Or5NoticeToCabinetMemberWithinSevenDays := False
  subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays := False
  subsection4Or5NoticeToNCOPWithinSevenDays := False
  provincialExecutiveCannotOrDoesNotOrInadequatelyExercisesPowers := False
  nationalExecutiveMustInterveneIfProvinceFails := False
  nationalExecutiveUsesSubsection4Or5Route := False
  interventionStepsAreAppropriate := False
  assumedResponsibilityLimitedToExtentNecessary := False
  exceptionalCircumstancesWarrantDissolution := False
  dissolutionTakesEffect := False

theorem section139_no_intervention_is_valid :
    section139_no_intervention.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- Section 139(4): the provincial executive must secure approval
of the budget or necessary revenue measures, but dissolution is one
available intervention route rather than an automatic condition in every
budget intervention. -/
def section139_budget_failure_without_dissolution :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with
    municipalityFailsExecutiveObligation := True
    budgetOrRevenueApprovalFailure := True
    mandatoryBudgetIntervention := True
    budgetOrRevenueMeasuresApproved := True
    budgetInterventionDissolvesCouncil := False
    budgetInterventionAdministratorUntilNewCouncil := False
    temporaryBudgetOrRevenueMeasuresApproved := False
    subsection4Or5NoticeWithinSevenDays := True
    subsection4Or5WrittenNotice := True
    subsection4Or5NoticeToCabinetMemberWithinSevenDays := True
    subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays := True
    subsection4Or5NoticeToNCOPWithinSevenDays := True }

theorem section139_budget_failure_without_dissolution_is_valid :
    section139_budget_failure_without_dissolution.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_budget_failure_without_dissolution,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

theorem section139_4_budget_intervention_without_dissolution :
    ¬ section139_budget_failure_without_dissolution.budgetInterventionDissolvesCouncil := by
  simp [section139_budget_failure_without_dissolution]

theorem section139_4_budget_failure_does_not_itself_require_dissolution :
    section139_budget_failure_without_dissolution.valid ∧
    ¬ section139_budget_failure_without_dissolution.budgetInterventionDissolvesCouncil :=
  ⟨section139_budget_failure_without_dissolution_is_valid,
    section139_4_budget_intervention_without_dissolution⟩

/-- Dissolution may be set aside within the constitutional 14-day period;
in that case the dissolution does not take effect. -/
def section139_dissolution_set_aside_within_14_days :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with
    municipalityFailsExecutiveObligation := True
    dissolvesCouncilUnderExceptionalCircumstances := True
    administratorAppointedUntilNewCouncil := True
    dissolutionNoticeImmediatelySubmitted := True
    dissolutionNoticeIsWritten := True
    dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment := True
    dissolutionNoticeToRelevantProvincialLegislature := True
    dissolutionNoticeToNCOP := True
    dissolutionNoticeReceivedByMunicipalCouncil := True
    daysFromMunicipalCouncilReceiptUntilDissolutionEffective := 14
    dissolutionSetAsideWithin14Days := True
    setAsideByResponsibleCabinetMember := True
    exceptionalCircumstancesWarrantDissolution := True
    interventionStepsAreAppropriate := True
    dissolutionTakesEffect := False }

theorem section139_dissolution_set_aside_within_14_days_is_valid :
    section139_dissolution_set_aside_within_14_days.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_set_aside_within_14_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- If the dissolution is not set aside, it takes effect after 14 days. -/
def section139_dissolution_not_set_aside :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with
    municipalityFailsExecutiveObligation := True
    dissolvesCouncilUnderExceptionalCircumstances := True
    administratorAppointedUntilNewCouncil := True
    dissolutionNoticeImmediatelySubmitted := True
    dissolutionNoticeIsWritten := True
    dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment := True
    dissolutionNoticeToRelevantProvincialLegislature := True
    dissolutionNoticeToNCOP := True
    dissolutionNoticeReceivedByMunicipalCouncil := True
    daysFromMunicipalCouncilReceiptUntilDissolutionEffective := 14
    dissolutionSetAsideWithin14Days := False
    exceptionalCircumstancesWarrantDissolution := True
    interventionStepsAreAppropriate := True
    dissolutionTakesEffect := True }

theorem section139_dissolution_not_set_aside_is_valid :
    section139_dissolution_not_set_aside.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_not_set_aside,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- The Municipal Council is independently authorised to set aside a
subsection (1)(c) dissolution within the 14-day period. -/
def section139_dissolution_set_aside_by_municipal_council :
    ProvincialLocalGovernmentIntervention :=
  { section139_dissolution_set_aside_within_14_days with
    setAsideByResponsibleCabinetMember := False
    setAsideByMunicipalCouncil := True }

theorem section139_dissolution_set_aside_by_municipal_council_is_valid :
    section139_dissolution_set_aside_by_municipal_council.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_set_aside_by_municipal_council,
    section139_dissolution_set_aside_within_14_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- Exceptional circumstances are a necessary condition for the
subsection (1)(c) dissolution route. -/
def section139_dissolution_without_exceptional_circumstances :
    ProvincialLocalGovernmentIntervention :=
  { section139_dissolution_not_set_aside with
    exceptionalCircumstancesWarrantDissolution := False }

theorem section139_dissolution_without_exceptional_circumstances_is_invalid :
    ¬ section139_dissolution_without_exceptional_circumstances.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_without_exceptional_circumstances,
    section139_dissolution_not_set_aside,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]


/-- Dissolution cannot take effect before the full 14 days have elapsed
from Municipal Council receipt. -/
def section139_dissolution_effective_after_thirteen_days :
    ProvincialLocalGovernmentIntervention :=
  { section139_dissolution_not_set_aside with
    daysFromMunicipalCouncilReceiptUntilDissolutionEffective := 13 }

theorem section139_dissolution_effective_after_thirteen_days_is_invalid :
    ¬ section139_dissolution_effective_after_thirteen_days.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_effective_after_thirteen_days,
    section139_dissolution_not_set_aside,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- The model's dissolution-effect boundary is exactly 14 days, not a
later discretionary interval. -/
def section139_dissolution_effective_after_fifteen_days :
    ProvincialLocalGovernmentIntervention :=
  { section139_dissolution_not_set_aside with
    daysFromMunicipalCouncilReceiptUntilDissolutionEffective := 15 }

theorem section139_dissolution_effective_after_fifteen_days_is_invalid :
    ¬ section139_dissolution_effective_after_fifteen_days.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_effective_after_fifteen_days,
    section139_dissolution_not_set_aside,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- A set-aside flag without either constitutionally authorised actor
cannot prevent dissolution from taking effect. -/
def section139_dissolution_set_aside_by_unauthorised_actor :
    ProvincialLocalGovernmentIntervention :=
  { section139_dissolution_set_aside_within_14_days with
    setAsideByResponsibleCabinetMember := False
    setAsideByMunicipalCouncil := False }

theorem section139_dissolution_set_aside_by_unauthorised_actor_is_invalid :
    ¬ section139_dissolution_set_aside_by_unauthorised_actor.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_set_aside_by_unauthorised_actor,
    section139_dissolution_set_aside_within_14_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]




/- A timely Ministerial disapproval terminates a continuing
subsection (1)(b) intervention. -/
/-- At day 27, the subsection (1)(b) intervention may continue while
the Minister's 28-day approval period has not expired, even if approval
has not yet been obtained. -/
def section139_continues_before_28_day_deadline : ProvincialInterventionContinuation where
  daysSinceInterventionStarted := 27
  interventionContinues := True
  ministerDisapprovedWithin28Days := False
  ministerApprovalObtained := False
  ncopDisapprovedWithin180Days := False
  ncopApprovalObtained := False
  councilReviewsInterventionRegularly := True
  councilHasPowerToRecommendMeasures := True

theorem section139_continues_before_28_day_deadline_is_valid :
    section139_continues_before_28_day_deadline.valid := by
  simp [ProvincialInterventionContinuation.valid,
    section139_continues_before_28_day_deadline]

/-- A disapproved intervention may remain as a historical record after
it has ended; termination does not erase its history. -/
def section139_ended_after_minister_disapproval : ProvincialInterventionContinuation where
  daysSinceInterventionStarted := 20
  interventionContinues := False
  ministerDisapprovedWithin28Days := True
  ministerApprovalObtained := False
  ncopDisapprovedWithin180Days := False
  ncopApprovalObtained := False
  councilReviewsInterventionRegularly := False
  councilHasPowerToRecommendMeasures := True

theorem section139_ended_after_minister_disapproval_is_valid :
    section139_ended_after_minister_disapproval.valid := by
  simp [ProvincialInterventionContinuation.valid,
    section139_ended_after_minister_disapproval]

/-- A continuing intervention cannot pass the end of the 28-day period
without Ministerial approval. -/
def section139_continues_after_28_days_without_approval :
    ProvincialInterventionContinuation where
  daysSinceInterventionStarted := 28
  interventionContinues := True
  ministerDisapprovedWithin28Days := False
  ministerApprovalObtained := False
  ncopDisapprovedWithin180Days := False
  ncopApprovalObtained := False
  councilReviewsInterventionRegularly := True
  councilHasPowerToRecommendMeasures := True

theorem section139_continues_after_28_days_without_approval_is_invalid :
    ¬ section139_continues_after_28_days_without_approval.valid := by
  simp [ProvincialInterventionContinuation.valid,
    section139_continues_after_28_days_without_approval]

/-- A continuing intervention must end upon timely NCOP disapproval,
even before the 180-day approval deadline. -/
def section139_continues_after_ncop_disapproval :
    ProvincialInterventionContinuation where
  daysSinceInterventionStarted := 150
  interventionContinues := True
  ministerDisapprovedWithin28Days := False
  ministerApprovalObtained := True
  ncopDisapprovedWithin180Days := True
  ncopApprovalObtained := False
  councilReviewsInterventionRegularly := True
  councilHasPowerToRecommendMeasures := True

theorem section139_continues_after_ncop_disapproval_is_invalid :
    ¬ section139_continues_after_ncop_disapproval.valid := by
  simp [ProvincialInterventionContinuation.valid,
    section139_continues_after_ncop_disapproval]

/-- A continuing intervention cannot pass day 180 without NCOP approval. -/
def section139_continues_after_180_days_without_ncop_approval :
    ProvincialInterventionContinuation where
  daysSinceInterventionStarted := 180
  interventionContinues := True
  ministerDisapprovedWithin28Days := False
  ministerApprovalObtained := True
  ncopDisapprovedWithin180Days := False
  ncopApprovalObtained := False
  councilReviewsInterventionRegularly := True
  councilHasPowerToRecommendMeasures := True

theorem section139_continues_after_180_days_without_ncop_approval_is_invalid :
    ¬ section139_continues_after_180_days_without_ncop_approval.valid := by
  simp [ProvincialInterventionContinuation.valid,
    section139_continues_after_180_days_without_ncop_approval]

/-- At day 28, Ministerial approval permits continuation while the
separate 180-day NCOP period is still running. -/
def section139_minister_approved_before_ncop_deadline :
    ProvincialInterventionContinuation where
  daysSinceInterventionStarted := 28
  interventionContinues := True
  ministerDisapprovedWithin28Days := False
  ministerApprovalObtained := True
  ncopDisapprovedWithin180Days := False
  ncopApprovalObtained := False
  councilReviewsInterventionRegularly := True
  councilHasPowerToRecommendMeasures := True

theorem section139_minister_approved_before_ncop_deadline_is_valid :
    section139_minister_approved_before_ncop_deadline.valid := by
  simp [ProvincialInterventionContinuation.valid,
    section139_minister_approved_before_ncop_deadline]

/-- At the inclusive 180-day boundary, NCOP approval permits the
subsection (1)(b) intervention to continue. -/
def section139_ncop_approved_at_180_days : ProvincialInterventionContinuation where
  daysSinceInterventionStarted := 180
  interventionContinues := True
  ministerDisapprovedWithin28Days := False
  ministerApprovalObtained := True
  ncopDisapprovedWithin180Days := False
  ncopApprovalObtained := True
  councilReviewsInterventionRegularly := True
  councilHasPowerToRecommendMeasures := True

theorem section139_ncop_approved_at_180_days_is_valid :
    section139_ncop_approved_at_180_days.valid := by
  simp [ProvincialInterventionContinuation.valid,
    section139_ncop_approved_at_180_days]


theorem section139_intervention_must_end_after_minister_disapproval
    (c : ProvincialInterventionContinuation) (h : c.valid)
    (hDisapproval : c.ministerDisapprovedWithin28Days) :
    ¬ c.interventionContinues := by
  intro hContinues
  exact (h hContinues).1 hDisapproval

/-- A continuing intervention requires Ministerial approval by the end
of the 28-day period. -/
theorem section139_continuation_after_28_days_requires_minister_approval
    (c : ProvincialInterventionContinuation) (h : c.valid)
    (hContinues : c.interventionContinues)
    (hDeadline : 28 ≤ c.daysSinceInterventionStarted) :
    c.ministerApprovalObtained := by
  rcases h hContinues with ⟨_, hApproval, _, _, _, _⟩
  rcases hApproval with hBefore | hApproved
  · omega
  · exact hApproved

/-- A timely NCOP disapproval terminates a continuing subsection (1)(b)
intervention. -/
theorem section139_intervention_must_end_after_ncop_disapproval
    (c : ProvincialInterventionContinuation) (h : c.valid)
    (hDisapproval : c.ncopDisapprovedWithin180Days) :
    ¬ c.interventionContinues := by
  intro hContinues
  exact (h hContinues).2.2.1 hDisapproval

/-- A continuing intervention requires NCOP approval by the end of the
180-day period. -/
theorem section139_continuation_after_180_days_requires_ncop_approval
    (c : ProvincialInterventionContinuation) (h : c.valid)
    (hContinues : c.interventionContinues)
    (hDeadline : 180 ≤ c.daysSinceInterventionStarted) :
    c.ncopApprovalObtained := by
  rcases h hContinues with ⟨_, _, _, hApproval, _, _⟩
  rcases hApproval with hBefore | hApproved
  · omega
  · exact hApproved

/-- Regular Council review is required only while the intervention
continues; an intervention may validly remain on record after it ends. -/
theorem section139_council_reviews_while_intervention_continues
    (c : ProvincialInterventionContinuation) (h : c.valid)
    (hContinues : c.interventionContinues) :
    c.councilReviewsInterventionRegularly :=
  (h hContinues).2.2.2.2.1

/-- Sections 137–138: theorem anchors preserve the distinct transfer
and temporary-assignment mechanisms. -/
theorem section137_transfer_requires_premier_proclamation
    (t : ProvincialExecutiveFunctionTransfer) (h : t.valid) :
    t.transferredByPremierProclamation := h.1

theorem section137_transfer_covers_administration_or_legislative_function
    (t : ProvincialExecutiveFunctionTransfer) (h : t.valid) :
    t.administrationOfLegislationEntrustedToAnotherMEC ∨
      t.powerOrFunctionConferredByLegislationEntrustedToAnotherMEC := h.2.1

theorem section137_transfer_both_actors_are_executive_council_members
    (t : ProvincialExecutiveFunctionTransfer) (h : t.valid) :
    t.sourceMEC ∈ t.executiveCouncilMECs ∧
    t.recipientMEC ∈ t.executiveCouncilMECs :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem section137_transfer_must_be_to_another_mec
    (t : ProvincialExecutiveFunctionTransfer) (h : t.valid) :
    t.sourceMEC ≠ t.recipientMEC := h.2.2.2.2

theorem section138_temporary_assignment_requires_absence_or_inability
    (a : ProvincialTemporaryFunctionAssignment) (h : a.valid) :
    a.otherMECAbsent ∨ a.otherMECUnableToAct := h.1

theorem section138_temporary_assignment_is_of_another_mecs_function
    (a : ProvincialTemporaryFunctionAssignment) (h : a.valid) :
    a.functionBelongsToOtherMEC := h.2.1

theorem section138_temporary_assignment_is_to_an_mec
    (a : ProvincialTemporaryFunctionAssignment) (h : a.valid) :
    a.assignedToMEC := h.2.2.1

theorem section138_temporary_assignment_both_actors_are_executive_council_members
    (a : ProvincialTemporaryFunctionAssignment) (h : a.valid) :
    a.sourceMEC ∈ a.executiveCouncilMECs ∧
    a.recipientMEC ∈ a.executiveCouncilMECs :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

theorem section138_temporary_assignment_is_to_a_different_mec
    (a : ProvincialTemporaryFunctionAssignment) (h : a.valid) :
    a.sourceMEC ≠ a.recipientMEC := h.2.2.2.2.2

/-- Section 137: a Premier proclamation may transfer the administration
of legislation entrusted to one MEC to a different MEC. -/
def section137_valid_administration_transfer : ProvincialExecutiveFunctionTransfer where
  executiveCouncilMECs := [1, 2]
  sourceMEC := 1
  recipientMEC := 2
  transferredByPremierProclamation := True
  administrationOfLegislationEntrustedToAnotherMEC := True
  powerOrFunctionConferredByLegislationEntrustedToAnotherMEC := False

theorem section137_valid_administration_transfer_is_valid :
    section137_valid_administration_transfer.valid := by
  simp [ProvincialExecutiveFunctionTransfer.valid,
    section137_valid_administration_transfer]

/-- Section 137 also permits transfer of a legislative power or function
entrusted to a different MEC. -/
def section137_valid_power_transfer : ProvincialExecutiveFunctionTransfer where
  executiveCouncilMECs := [3, 4]
  sourceMEC := 3
  recipientMEC := 4
  transferredByPremierProclamation := True
  administrationOfLegislationEntrustedToAnotherMEC := False
  powerOrFunctionConferredByLegislationEntrustedToAnotherMEC := True

theorem section137_valid_power_transfer_is_valid :
    section137_valid_power_transfer.valid := by
  simp [ProvincialExecutiveFunctionTransfer.valid,
    section137_valid_power_transfer]

/-- A proclamation cannot transfer a function to the same MEC to whom
the function was already entrusted. -/
def section137_transfer_to_same_mec : ProvincialExecutiveFunctionTransfer where
  executiveCouncilMECs := [5]
  sourceMEC := 5
  recipientMEC := 5
  transferredByPremierProclamation := True
  administrationOfLegislationEntrustedToAnotherMEC := True
  powerOrFunctionConferredByLegislationEntrustedToAnotherMEC := False

theorem section137_transfer_to_same_mec_is_invalid :
    ¬ section137_transfer_to_same_mec.valid := by
  simp [ProvincialExecutiveFunctionTransfer.valid,
    section137_transfer_to_same_mec]

/-- Section 137 does not permit the transfer route without the Premier's
proclamation. -/
def section137_transfer_without_proclamation : ProvincialExecutiveFunctionTransfer where
  executiveCouncilMECs := [1, 2]
  sourceMEC := 1
  recipientMEC := 2
  transferredByPremierProclamation := False
  administrationOfLegislationEntrustedToAnotherMEC := True
  powerOrFunctionConferredByLegislationEntrustedToAnotherMEC := False

theorem section137_transfer_without_proclamation_is_invalid :
    ¬ section137_transfer_without_proclamation.valid := by
  simp [ProvincialExecutiveFunctionTransfer.valid,
    section137_transfer_without_proclamation]

/-- A Premier proclamation cannot transfer a function to a recipient
who is not a member of the provincial Executive Council. -/
def section137_transfer_to_nonmember : ProvincialExecutiveFunctionTransfer where
  executiveCouncilMECs := [1]
  sourceMEC := 1
  recipientMEC := 2
  transferredByPremierProclamation := True
  administrationOfLegislationEntrustedToAnotherMEC := True
  powerOrFunctionConferredByLegislationEntrustedToAnotherMEC := False

theorem section137_transfer_to_nonmember_is_invalid :
    ¬ section137_transfer_to_nonmember.valid := by
  simp [ProvincialExecutiveFunctionTransfer.valid,
    section137_transfer_to_nonmember]

/-- Section 138: a different MEC may temporarily exercise a function
where its holder is absent. -/
def section138_valid_absence_assignment : ProvincialTemporaryFunctionAssignment where
  executiveCouncilMECs := [1, 2]
  sourceMEC := 1
  recipientMEC := 2
  otherMECAbsent := True
  otherMECUnableToAct := False
  functionBelongsToOtherMEC := True
  assignedToMEC := True

theorem section138_valid_absence_assignment_is_valid :
    section138_valid_absence_assignment.valid := by
  simp [ProvincialTemporaryFunctionAssignment.valid,
    section138_valid_absence_assignment]

/-- Section 138 also permits temporary assignment where the function's
holder is unable to act. -/
def section138_valid_inability_assignment : ProvincialTemporaryFunctionAssignment where
  executiveCouncilMECs := [3, 4]
  sourceMEC := 3
  recipientMEC := 4
  otherMECAbsent := False
  otherMECUnableToAct := True
  functionBelongsToOtherMEC := True
  assignedToMEC := True

theorem section138_valid_inability_assignment_is_valid :
    section138_valid_inability_assignment.valid := by
  simp [ProvincialTemporaryFunctionAssignment.valid,
    section138_valid_inability_assignment]

/-- Section 138 cannot be used to assign a member's function back to that
same member as a supposed temporary substitute. -/
def section138_assignment_to_same_mec : ProvincialTemporaryFunctionAssignment where
  executiveCouncilMECs := [7]
  sourceMEC := 7
  recipientMEC := 7
  otherMECAbsent := True
  otherMECUnableToAct := False
  functionBelongsToOtherMEC := True
  assignedToMEC := True

theorem section138_assignment_to_same_mec_is_invalid :
    ¬ section138_assignment_to_same_mec.valid := by
  simp [ProvincialTemporaryFunctionAssignment.valid,
    section138_assignment_to_same_mec]

/-- Section 138 cannot be invoked where the function does not belong to
the allegedly absent or unable MEC. -/
def section138_assignment_of_unrelated_function :
    ProvincialTemporaryFunctionAssignment where
  executiveCouncilMECs := [1, 2]
  sourceMEC := 1
  recipientMEC := 2
  otherMECAbsent := True
  otherMECUnableToAct := False
  functionBelongsToOtherMEC := False
  assignedToMEC := True

theorem section138_assignment_of_unrelated_function_is_invalid :
    ¬ section138_assignment_of_unrelated_function.valid := by
  simp [ProvincialTemporaryFunctionAssignment.valid,
    section138_assignment_of_unrelated_function]

/-- Section 138 cannot assign a function to a recipient who is not
a member of the provincial Executive Council. -/
def section138_assignment_to_nonmember :
    ProvincialTemporaryFunctionAssignment where
  executiveCouncilMECs := [1]
  sourceMEC := 1
  recipientMEC := 2
  otherMECAbsent := True
  otherMECUnableToAct := False
  functionBelongsToOtherMEC := True
  assignedToMEC := True

theorem section138_assignment_to_nonmember_is_invalid :
    ¬ section138_assignment_to_nonmember.valid := by
  simp [ProvincialTemporaryFunctionAssignment.valid,
    section138_assignment_to_nonmember]

/-- Section 139: explicit proof anchors for distinct intervention pathways
and their notice, review, termination and recovery-plan safeguards. -/
theorem section139_intervention_requires_municipal_executive_failure
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hInterventionRoute : i.directiveIssued ∨ i.responsibilityAssumed ∨
      i.dissolvesCouncilUnderExceptionalCircumstances ∨
      i.budgetOrRevenueApprovalFailure) :
    i.municipalityFailsExecutiveObligation :=
  h.1 hInterventionRoute

theorem section139_directive_must_describe_failure_and_required_steps
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDirective : i.directiveIssued) :
    i.directiveDescribesFailureAndRequiredSteps := h.2.1 hDirective

theorem section139_assumed_responsibility_requires_constitutional_purpose
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hAssume : i.responsibilityAssumed) :
    i.maintainsEssentialNationalStandards ∨
    i.meetsEstablishedMinimumServiceStandards ∨
    i.preventsUnreasonablePrejudiceToAnotherMunicipality ∨
    i.preventsUnreasonablePrejudiceToProvinceAsWhole ∨
    i.maintainsEconomicUnity := by
  rcases h with ⟨_, _, hPurpose, _, _, _, _, _, _, _, _, _, _⟩
  exact hPurpose hAssume

theorem section139_assumed_responsibility_requires_written_notice_within_14_days
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hAssume : i.responsibilityAssumed) :
    i.writtenNoticeForSubsection1b ∧
    i.noticeToMinisterAndLegislatureAndNCOPWithinDays ≤ 14 ∧
    i.writtenNoticeToCabinetMemberResponsibleForLocalGovernment ∧
    i.writtenNoticeToRelevantProvincialLegislature ∧
    i.writtenNoticeToNCOP ∧
    i.noticeToCabinetMemberWithinDays ≤ 14 ∧
    i.noticeToProvincialLegislatureWithinDays ≤ 14 ∧
    i.noticeToNCOPWithinDays ≤ 14 := by
  rcases h with ⟨_, _, _, _, hNotice, _, _, _, _, _, _, _, _⟩
  rcases hNotice hAssume with
    ⟨hWritten, hDays, hCabinet, hLegislature, hNCOP,
      hCabinetDays, hLegislatureDays, hNCOPDays, _⟩
  exact ⟨hWritten, hDays, hCabinet, hLegislature, hNCOP,
    hCabinetDays, hLegislatureDays, hNCOPDays⟩

theorem section139_2_notice_requires_all_three_recipients
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hAssume : i.responsibilityAssumed) :
    i.writtenNoticeToCabinetMemberResponsibleForLocalGovernment ∧
    i.writtenNoticeToRelevantProvincialLegislature ∧
    i.writtenNoticeToNCOP := by
  rcases section139_assumed_responsibility_requires_written_notice_within_14_days
    i h hAssume with ⟨_, _, hCabinet, hLegislature, hNCOP, _, _, _⟩
  exact ⟨hCabinet, hLegislature, hNCOP⟩

/-- All three subsection (2) recipients may be notified on day 14. -/
def section139_2_notice_exactly_fourteen_days :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with
    municipalityFailsExecutiveObligation := True
    responsibilityAssumed := True
    maintainsEconomicUnity := True
    assumedResponsibilityLimitedToExtentNecessary := True
    writtenNoticeForSubsection1b := True
    noticeToMinisterAndLegislatureAndNCOPWithinDays := 14
    writtenNoticeToCabinetMemberResponsibleForLocalGovernment := True
    writtenNoticeToRelevantProvincialLegislature := True
    writtenNoticeToNCOP := True
    noticeToCabinetMemberWithinDays := 14
    noticeToProvincialLegislatureWithinDays := 14
    noticeToNCOPWithinDays := 14
    subsection2Continuation := {
      daysSinceInterventionStarted := 27
      interventionContinues := True
      ministerDisapprovedWithin28Days := False
      ministerApprovalObtained := False
      ncopDisapprovedWithin180Days := False
      ncopApprovalObtained := False
      councilReviewsInterventionRegularly := True
      councilHasPowerToRecommendMeasures := True
    }
    interventionStepsAreAppropriate := True }

theorem section139_2_notice_exactly_fourteen_days_is_valid :
    section139_2_notice_exactly_fourteen_days.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_2_notice_exactly_fourteen_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- The first subsection (1)(b) purpose: maintaining essential national
standards. -/
def section139_assumption_for_essential_national_standards :
    ProvincialLocalGovernmentIntervention :=
  { section139_2_notice_exactly_fourteen_days with
    maintainsEconomicUnity := False
    maintainsEssentialNationalStandards := True }

theorem section139_assumption_for_essential_national_standards_is_valid :
    section139_assumption_for_essential_national_standards.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_assumption_for_essential_national_standards,
    section139_2_notice_exactly_fourteen_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- The alternative subsection (1)(b) purpose: meeting established
minimum standards for rendering services. -/
def section139_assumption_for_minimum_service_standards :
    ProvincialLocalGovernmentIntervention :=
  { section139_2_notice_exactly_fourteen_days with
    maintainsEconomicUnity := False
    meetsEstablishedMinimumServiceStandards := True }

theorem section139_assumption_for_minimum_service_standards_is_valid :
    section139_assumption_for_minimum_service_standards.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_assumption_for_minimum_service_standards,
    section139_2_notice_exactly_fourteen_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- The subsection (1)(b) prejudice-prevention purpose may protect another
municipality or the province as a whole. -/
def section139_assumption_to_prevent_unreasonable_prejudice :
    ProvincialLocalGovernmentIntervention :=
  { section139_2_notice_exactly_fourteen_days with
    maintainsEconomicUnity := False
    preventsUnreasonablePrejudiceToAnotherMunicipality := True }

theorem section139_assumption_to_prevent_unreasonable_prejudice_is_valid :
    section139_assumption_to_prevent_unreasonable_prejudice.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_assumption_to_prevent_unreasonable_prejudice,
    section139_2_notice_exactly_fourteen_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- The second prejudice-prevention alternative protects the province
as a whole, independently of the interests of another municipality. -/
def section139_assumption_to_prevent_prejudice_to_province :
    ProvincialLocalGovernmentIntervention :=
  { section139_2_notice_exactly_fourteen_days with
    maintainsEconomicUnity := False
    preventsUnreasonablePrejudiceToProvinceAsWhole := True }

theorem section139_assumption_to_prevent_prejudice_to_province_is_valid :
    section139_assumption_to_prevent_prejudice_to_province.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_assumption_to_prevent_prejudice_to_province,
    section139_2_notice_exactly_fourteen_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]


/-- Assuming responsibility without any of the listed constitutional
purposes is not a valid subsection (1)(b) intervention. -/
def section139_assumption_without_constitutional_purpose :
    ProvincialLocalGovernmentIntervention :=
  { section139_2_notice_exactly_fourteen_days with
    maintainsEconomicUnity := False }

theorem section139_assumption_without_constitutional_purpose_is_invalid :
    ¬ section139_assumption_without_constitutional_purpose.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_assumption_without_constitutional_purpose,
    section139_2_notice_exactly_fourteen_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]


/-- A single recipient notified on day 15 breaches subsection (2)'s
14-day deadline even when the other recipients are notified on time. -/
def section139_2_notice_fifteen_days_to_ncop :
    ProvincialLocalGovernmentIntervention :=
  { section139_2_notice_exactly_fourteen_days with
    noticeToNCOPWithinDays := 15 }

theorem section139_2_notice_fifteen_days_to_ncop_is_invalid :
    ¬ section139_2_notice_fifteen_days_to_ncop.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_2_notice_fifteen_days_to_ncop,
    section139_2_notice_exactly_fourteen_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

theorem section139_2_notice_deadline_is_fourteen_days
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hAssume : i.responsibilityAssumed) :
    i.noticeToCabinetMemberWithinDays ≤ 14 ∧
    i.noticeToProvincialLegislatureWithinDays ≤ 14 ∧
    i.noticeToNCOPWithinDays ≤ 14 := by
  rcases section139_assumed_responsibility_requires_written_notice_within_14_days
    i h hAssume with ⟨_, _, _, _, _, hCabinet, hLegislature, hNCOP⟩
  exact ⟨hCabinet, hLegislature, hNCOP⟩

theorem section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances) :
    i.dissolutionNoticeImmediatelySubmitted ∧
    i.dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment ∧
    i.dissolutionNoticeToRelevantProvincialLegislature ∧
    i.dissolutionNoticeToNCOP ∧
    i.dissolutionNoticeReceivedByMunicipalCouncil ∧
    i.exceptionalCircumstancesWarrantDissolution ∧
    (i.dissolutionSetAsideWithin14Days ↔
      (i.setAsideByResponsibleCabinetMember ∨ i.setAsideByMunicipalCouncil)) ∧
    (i.dissolutionSetAsideWithin14Days → ¬ i.dissolutionTakesEffect) ∧
    (¬ i.dissolutionSetAsideWithin14Days →
      i.dissolutionTakesEffect ∧ i.daysFromMunicipalCouncilReceiptUntilDissolutionEffective = 14) := by
  rcases h with ⟨_, _, _, _, _, hNotice, _, _, _, _, _, _, _⟩
  rcases hNotice hDissolve with
    ⟨hImmediate, _, hCabinet, hLegislature, hNCOP, hReceipt,
      hExceptional, hActors, hSetAside, hEffect⟩
  exact ⟨hImmediate, hCabinet, hLegislature, hNCOP, hReceipt,
    hExceptional, hActors, hSetAside, hEffect⟩

/-- Stable amendment-baseline theorem name retained for source-marker
traceability. The conclusion now includes the constitutionally correct
set-aside branch rather than asserting unconditional dissolution. -/
theorem section139_dissolution_requires_immediate_notice_and_14_day_period
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances) :
    i.dissolutionNoticeImmediatelySubmitted ∧
    i.dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment ∧
    i.dissolutionNoticeToRelevantProvincialLegislature ∧
    i.dissolutionNoticeToNCOP ∧
    i.dissolutionNoticeReceivedByMunicipalCouncil ∧
    i.exceptionalCircumstancesWarrantDissolution ∧
    (i.dissolutionSetAsideWithin14Days ↔
      (i.setAsideByResponsibleCabinetMember ∨ i.setAsideByMunicipalCouncil)) ∧
    (i.dissolutionSetAsideWithin14Days → ¬ i.dissolutionTakesEffect) ∧
    (¬ i.dissolutionSetAsideWithin14Days →
      i.dissolutionTakesEffect ∧ i.daysFromMunicipalCouncilReceiptUntilDissolutionEffective = 14) :=
  section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
    i h hDissolve

/-- The Municipal Council's receipt of the dissolution notice is an
express precondition to the subsection (3)(b) 14-day effectiveness clock. -/
theorem section139_3_effectiveness_clock_requires_municipal_council_receipt
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances) :
    i.dissolutionNoticeReceivedByMunicipalCouncil := by
  rcases section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
    i h hDissolve with ⟨_, _, _, _, hReceipt, _, _, _, _⟩
  exact hReceipt

/-- The subsection (3)(a) dissolution notice must be written. -/
theorem section139_3_dissolution_notice_must_be_written
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances) :
    i.dissolutionNoticeIsWritten := by
  rcases h with ⟨_, _, _, _, _, hDissolution, _, _, _, _, _, _, _⟩
  rcases hDissolution hDissolve with ⟨_, hWritten, _, _, _, _, _, _, _, _⟩
  exact hWritten

theorem section139_3_dissolution_requires_immediate_written_notice_to_all_recipients
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances) :
    i.dissolutionNoticeImmediatelySubmitted ∧
    i.dissolutionNoticeToCabinetMemberResponsibleForLocalGovernment ∧
    i.dissolutionNoticeToRelevantProvincialLegislature ∧
    i.dissolutionNoticeToNCOP := by
  rcases section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
    i h hDissolve with ⟨hImmediate, hCabinet, hLegislature, hNCOP, _, _, _, _, _⟩
  exact ⟨hImmediate, hCabinet, hLegislature, hNCOP⟩

/-- The 14-day dissolution clock is measured from the Municipal Council's
receipt of the notice, not from the provincial executive's submission. -/
theorem section139_3_dissolution_clock_runs_from_municipal_council_receipt
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances)
    (hNotSetAside : ¬ i.dissolutionSetAsideWithin14Days) :
    i.daysFromMunicipalCouncilReceiptUntilDissolutionEffective = 14 := by
  have hDissolution :=
    section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
      i h hDissolve
  rcases hDissolution with ⟨_, _, _, _, _, _, _, _, hEffect⟩
  exact (hEffect hNotSetAside).2

/-- A set-aside is effective only when made by one of the two actors
identified in section 139(3)(b). -/
theorem section139_3_set_aside_requires_authorised_actor
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances)
    (hSetAside : i.dissolutionSetAsideWithin14Days) :
    i.setAsideByResponsibleCabinetMember ∨ i.setAsideByMunicipalCouncil := by
  rcases section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
    i h hDissolve with ⟨_, _, _, _, _, _, hActors, _, _⟩
  exact hActors.mp hSetAside

theorem section139_3_set_aside_prevents_dissolution_taking_effect
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances)
    (hSetAside : i.dissolutionSetAsideWithin14Days) :
    ¬ i.dissolutionTakesEffect := by
  rcases section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
    i h hDissolve with ⟨_, _, _, _, _, _, _, hSetAsideRule, _⟩
  exact hSetAsideRule hSetAside

theorem section139_3_dissolution_effective_only_after_fourteen_days_and_no_set_aside
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hDissolve : i.dissolvesCouncilUnderExceptionalCircumstances)
    (hNotSetAside : ¬ i.dissolutionSetAsideWithin14Days) :
    i.dissolutionTakesEffect ∧ i.daysFromMunicipalCouncilReceiptUntilDissolutionEffective = 14 := by
  rcases section139_dissolution_requires_immediate_notice_and_conditional_14_day_effect
    i h hDissolve with ⟨_, _, _, _, _, _, _, _, hEffectRule⟩
  exact hEffectRule hNotSetAside

theorem section139_budget_failure_requires_mandatory_intervention
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hBudget : i.budgetOrRevenueApprovalFailure) :
    i.mandatoryBudgetIntervention ∧
    i.appropriateBudgetInterventionStepsTaken ∧
    (i.budgetInterventionDissolvesCouncil →
      i.budgetInterventionAdministratorUntilNewCouncil ∧
      i.temporaryBudgetOrRevenueMeasuresApproved) := by
  rcases h with ⟨_, _, _, _, _, _, hBudgetRule, _, _, _, _, _, _⟩
  rcases hBudgetRule hBudget with ⟨hMandatory, hSteps, hDissolution⟩
  exact ⟨hMandatory, hSteps, fun hDissolves =>
    ⟨(hDissolution hDissolves).1, (hDissolution hDissolves).2.1⟩⟩

theorem section139_municipal_obligation_source_is_constitution_or_legislation
    (i : ProvincialLocalGovernmentIntervention) :
    i.obligationSource = .constitution ∨ i.obligationSource = .legislation := by
  cases i.obligationSource <;> simp

/-- Section 139(4) requires appropriate intervention steps, not a guarantee
that the Council will in fact approve the budget or revenue measure. -/
def section139_budget_failure_without_appropriate_steps :
    ProvincialLocalGovernmentIntervention :=
  { section139_budget_failure_without_dissolution with
    appropriateBudgetInterventionStepsTaken := False
    budgetOrRevenueMeasuresApproved := False }

theorem section139_budget_failure_without_appropriate_steps_is_invalid :
    ¬ section139_budget_failure_without_appropriate_steps.valid := by
  intro h
  have hSteps :=
    (section139_budget_failure_requires_mandatory_intervention
      section139_budget_failure_without_appropriate_steps h True.intro).2.1
  change False at hSteps
  exact hSteps

/-- The subsection (4) dissolution branch is valid when it includes
the administrator and temporary budget/revenue measures. -/
def section139_4_budget_intervention_with_dissolution :
    ProvincialLocalGovernmentIntervention :=
  { section139_budget_failure_without_dissolution with
    budgetInterventionDissolvesCouncil := True
    budgetInterventionAdministratorUntilNewCouncil := True
    temporaryBudgetOrRevenueMeasuresApproved := True
    temporaryBudgetOrRevenueMeasuresProvideForContinuedFunctioning := True }

theorem section139_4_budget_intervention_with_dissolution_is_valid :
    section139_4_budget_intervention_with_dissolution.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_4_budget_intervention_with_dissolution,
    section139_budget_failure_without_dissolution,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- The subsection (4) temporary budget/revenue measures must provide
for the continued functioning of the municipality. -/
theorem section139_4_temporary_measures_must_provide_for_continued_functioning
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hBudget : i.budgetOrRevenueApprovalFailure)
    (hDissolves : i.budgetInterventionDissolvesCouncil) :
    i.temporaryBudgetOrRevenueMeasuresProvideForContinuedFunctioning := by
  rcases h with ⟨_, _, _, _, _, _, hBudgetRule, _, _, _, _, _, _⟩
  exact ((hBudgetRule hBudget).2.2 hDissolves).2.2

theorem section139_4_dissolution_requires_administrator_and_temporary_measures
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hBudget : i.budgetOrRevenueApprovalFailure)
    (hDissolves : i.budgetInterventionDissolvesCouncil) :
    i.budgetInterventionAdministratorUntilNewCouncil ∧
    i.temporaryBudgetOrRevenueMeasuresApproved :=
  (section139_budget_failure_requires_mandatory_intervention
    i h hBudget).2.2 hDissolves

/-- The financial-crisis branch is conjunctive and the admitted-inability
branch is independently subject to the basic-services/financial-commitments
scope. -/
theorem section139_recovery_plan_trigger_preserves_both_constitutional_routes
    (i : ProvincialLocalGovernmentIntervention)
    (h : Section139RecoveryPlanTrigger i) :
    (i.financialAffairsCrisis ∧ i.seriousOrPersistentMaterialBreach ∧
      i.breachConcernsBasicServicesOrFinancialCommitments) ∨
    (i.municipalityAdmitsInabilityToMeetObligations ∧
      i.admittedInabilityConcernsBasicServicesOrFinancialCommitments) := h

/-- A financial crisis alone is insufficient without the serious or
persistent material breach required by section 139(5)(a). -/
def section139_financial_crisis_without_material_breach :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with financialAffairsCrisis := True }

theorem section139_financial_crisis_without_material_breach_is_not_trigger :
    ¬ Section139RecoveryPlanTrigger
      section139_financial_crisis_without_material_breach := by
  change ¬ ((True ∧ False ∧ False) ∨ (False ∧ False))
  simp

/-- An admission of inability unrelated to basic services or financial
commitments does not satisfy the second section 139(5)(a) route. -/
def section139_admitted_inability_outside_constitutional_subject :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with
    municipalityAdmitsInabilityToMeetObligations := True }

theorem section139_admitted_inability_outside_constitutional_subject_is_not_trigger :
    ¬ Section139RecoveryPlanTrigger
      section139_admitted_inability_outside_constitutional_subject := by
  change ¬ ((False ∧ False ∧ False) ∨ (True ∧ False))
  simp

/-- The admission route is a separate positive trigger and carries the same
recovery-plan and seven-day notice consequences. -/
def section139_admitted_inability_recovery_plan :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with
    municipalityAdmitsInabilityToMeetObligations := True
    admittedInabilityConcernsBasicServicesOrFinancialCommitments := True
    recoveryPlanImposed := True
    recoveryPlanAimsToSecureBasicServicesOrFinancialCommitments := True
    recoveryPlanPreparedUnderNationalLaw := True
    recoveryPlanBindsOnlyToExtentNecessary := True
    subsection4Or5NoticeWithinSevenDays := True
    subsection4Or5WrittenNotice := True
    subsection4Or5NoticeToCabinetMemberWithinSevenDays := True
    subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays := True
    subsection4Or5NoticeToNCOPWithinSevenDays := True
    subsection4Or5NoticeToCabinetMemberDays := 7
    subsection4Or5NoticeToProvincialLegislatureDays := 7
    subsection4Or5NoticeToNCOPDays := 7 }

theorem section139_admitted_inability_recovery_plan_is_valid :
    section139_admitted_inability_recovery_plan.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_admitted_inability_recovery_plan,
    section139_no_intervention, ProvincialInterventionContinuation.valid]

theorem section139_financial_crisis_or_admitted_inability_requires_recovery_plan
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hCrisis : Section139RecoveryPlanTrigger i) :
    i.recoveryPlanImposed ∧ i.recoveryPlanPreparedUnderNationalLaw ∧
      i.recoveryPlanBindsOnlyToExtentNecessary := by
  rcases h with ⟨_, _, _, _, _, _, _, hCrisisRule, _, _, _, _, _⟩
  rcases hCrisisRule hCrisis with ⟨hImposed, _, hPrepared, hBound⟩
  exact ⟨hImposed, hPrepared, hBound⟩

/-- Section 139(5)(a): the recovery plan must aim to secure the
municipality's ability to meet basic-services or financial-commitments
obligations. -/
theorem section139_recovery_plan_must_have_constitutional_aim
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : Section139RecoveryPlanTrigger i) :
    i.recoveryPlanAimsToSecureBasicServicesOrFinancialCommitments := by
  rcases h with ⟨_, _, _, _, _, _, _, hRecoveryPlan, _, _, _, _, _⟩
  exact (hRecoveryPlan hTrigger).2.1

theorem section139_recovery_plan_dissolution_requires_follow_on_measures
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : i.councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures) :
    i.councilDissolvedForRecoveryPlan ∧
      i.recoveryPlanAdministratorUntilNewCouncil ∧
      i.recoveryPlanTemporaryBudgetOrRevenueOrOtherMeasuresApproved := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hRecoveryRules, _, _, _, _⟩
  rcases hRecoveryRules.1 hTrigger with
    ⟨hDissolved, hAdministrator, hMeasures, _⟩
  exact ⟨hDissolved, hAdministrator, hMeasures⟩

/-- Section 139(5)(c) cannot be used as an alternative to the
mandatory dissolution route where the Council cannot or does not approve
legislative measures necessary to give effect to the recovery plan. -/
theorem section139_subsection5c_cannot_replace_mandatory_dissolution
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : i.councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures)
    (hNotDissolved : ¬ i.councilDissolvedForRecoveryPlan) : False := by
  exact hNotDissolved
    (section139_recovery_plan_dissolution_requires_follow_on_measures
      i h hTrigger).1

/-- All three Section 139(6) notices may be submitted on the inclusive
seventh-day boundary. -/
def section139_subsection4or5_notice_exactly_seven_days :
    ProvincialLocalGovernmentIntervention :=
  { section139_no_intervention with
    financialAffairsCrisis := True
    seriousOrPersistentMaterialBreach := True
    breachConcernsBasicServicesOrFinancialCommitments := True
    recoveryPlanImposed := True
    recoveryPlanAimsToSecureBasicServicesOrFinancialCommitments := True
    recoveryPlanPreparedUnderNationalLaw := True
    recoveryPlanBindsOnlyToExtentNecessary := True
    subsection4Or5NoticeWithinSevenDays := True
    subsection4Or5WrittenNotice := True
    subsection4Or5NoticeToCabinetMemberWithinSevenDays := True
    subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays := True
    subsection4Or5NoticeToNCOPWithinSevenDays := True
    subsection4Or5NoticeToCabinetMemberDays := 7
    subsection4Or5NoticeToProvincialLegislatureDays := 7
    subsection4Or5NoticeToNCOPDays := 7 }

theorem section139_subsection4or5_notice_exactly_seven_days_is_valid :
    section139_subsection4or5_notice_exactly_seven_days.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]


/-- When necessary recovery legislation is not approved, the Council
is dissolved and the complete administrator/temporary-measures package
is present. -/
def section139_recovery_plan_dissolution_package :
    ProvincialLocalGovernmentIntervention :=
  { section139_subsection4or5_notice_exactly_seven_days with
    councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures := True
    councilDissolvedForRecoveryPlan := True
    recoveryPlanAdministratorUntilNewCouncil := True
    recoveryPlanTemporaryBudgetOrRevenueOrOtherMeasuresApproved := True
    recoveryPlanMeasuresProvideForContinuedMunicipalFunctioning := True }

theorem section139_recovery_plan_dissolution_package_is_valid :
    section139_recovery_plan_dissolution_package.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_recovery_plan_dissolution_package,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid]

/-- Where the Council is not dissolved but the municipality cannot or
does not implement the recovery plan, the provincial executive assumes
implementation only to the stated extent. -/
def section139_recovery_plan_implementation_assumption :
    ProvincialLocalGovernmentIntervention :=
  { section139_subsection4or5_notice_exactly_seven_days with
    municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan := True
    councilDissolvedForRecoveryPlan := False
    provincialExecutiveAssumesRecoveryImplementation := True
    recoveryImplementationLimitedToMunicipalInabilityOrNonImplementation := True }

theorem section139_recovery_plan_implementation_assumption_is_valid :
    section139_recovery_plan_implementation_assumption.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_recovery_plan_implementation_assumption,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid]

/-- A failure by the provincial executive on a subsection (4)/(5) route
requires national substitution using the same route. -/
def section139_national_substitution_after_provincial_failure :
    ProvincialLocalGovernmentIntervention :=
  { section139_subsection4or5_notice_exactly_seven_days with
    provincialExecutiveCannotOrDoesNotOrInadequatelyExercisesPowers := True
    nationalExecutiveMustInterveneIfProvinceFails := True
    nationalExecutiveUsesSubsection4Or5Route := True }

theorem section139_national_substitution_after_provincial_failure_is_valid :
    section139_national_substitution_after_provincial_failure.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_national_substitution_after_provincial_failure,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid]

/-- Subsection (3) requires a written dissolution notice. -/
def section139_dissolution_notice_not_written :
    ProvincialLocalGovernmentIntervention :=
  { section139_dissolution_set_aside_within_14_days with
    dissolutionNoticeIsWritten := False }

theorem section139_dissolution_notice_not_written_is_invalid :
    ¬ section139_dissolution_notice_not_written.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_dissolution_notice_not_written,
    section139_dissolution_set_aside_within_14_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

/-- Subsection (6) requires written notice, not merely timely notice. -/
def section139_subsection4or5_notice_not_written :
    ProvincialLocalGovernmentIntervention :=
  { section139_subsection4or5_notice_exactly_seven_days with
    subsection4Or5WrittenNotice := False }

theorem section139_subsection4or5_notice_not_written_is_invalid :
    ¬ section139_subsection4or5_notice_not_written.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_subsection4or5_notice_not_written,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid]

/-- A recovery plan must aim to secure the municipality's ability to meet
its basic-services or financial-commitments obligations. -/
def section139_recovery_plan_without_constitutional_aim :
    ProvincialLocalGovernmentIntervention :=
  { section139_subsection4or5_notice_exactly_seven_days with
    recoveryPlanAimsToSecureBasicServicesOrFinancialCommitments := False }

theorem section139_recovery_plan_without_constitutional_aim_is_invalid :
    ¬ section139_recovery_plan_without_constitutional_aim.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_recovery_plan_without_constitutional_aim,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid]

/-- Subsection (4) temporary measures must provide for the municipality's
continued functioning when the Council is dissolved. -/
def section139_4_temporary_measures_without_continuity_purpose :
    ProvincialLocalGovernmentIntervention :=
  { section139_4_budget_intervention_with_dissolution with
    temporaryBudgetOrRevenueMeasuresProvideForContinuedFunctioning := False }

theorem section139_4_temporary_measures_without_continuity_purpose_is_invalid :
    ¬ section139_4_temporary_measures_without_continuity_purpose.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_4_temporary_measures_without_continuity_purpose,
    section139_4_budget_intervention_with_dissolution,
    section139_budget_failure_without_dissolution,
    section139_no_intervention, ProvincialInterventionContinuation.valid]

/-- Recovery-plan temporary/other measures must provide for continued
municipal functioning. -/
def section139_recovery_plan_measures_without_continuity_purpose :
    ProvincialLocalGovernmentIntervention :=
  { section139_recovery_plan_dissolution_package with
    recoveryPlanMeasuresProvideForContinuedMunicipalFunctioning := False }

theorem section139_recovery_plan_measures_without_continuity_purpose_is_invalid :
    ¬ section139_recovery_plan_measures_without_continuity_purpose.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    Section139RecoveryPlanTrigger,
    section139_recovery_plan_measures_without_continuity_purpose,
    section139_recovery_plan_dissolution_package,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid]


/-- Section 139(5)(b): the temporary budget/revenue/other measures
approved after dissolution must provide for continued municipal functioning. -/
theorem section139_recovery_plan_measures_must_provide_for_continued_functioning
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : i.councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures) :
    i.recoveryPlanMeasuresProvideForContinuedMunicipalFunctioning := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hRecoveryRules, _, _, _, _⟩
  exact (hRecoveryRules.1 hTrigger).2.2.2

/-- Section 139(5)(c): the non-dissolution implementation route requires
provincial assumption of implementation and preserves the constitutional
limit to the municipality's inability or failure to implement the plan. -/
theorem section139_recovery_implementation_preserves_extent_limit
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hNotDissolved : ¬ i.councilDissolvedForRecoveryPlan)
    (hImplementationFailure :
      i.municipalityCannotOrDoesNotOtherwiseImplementRecoveryPlan) :
    i.provincialExecutiveAssumesRecoveryImplementation ∧
      i.recoveryImplementationLimitedToMunicipalInabilityOrNonImplementation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hRecoveryRules, _, _, _, _⟩
  exact hRecoveryRules.2 ⟨hNotDissolved, hImplementationFailure⟩

theorem section139_recovery_plan_requires_notice_within_seven_days
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : i.budgetOrRevenueApprovalFailure ∨
      Section139RecoveryPlanTrigger i) :
    i.subsection4Or5NoticeWithinSevenDays ∧
    i.subsection4Or5NoticeToCabinetMemberWithinSevenDays ∧
    i.subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays ∧
    i.subsection4Or5NoticeToNCOPWithinSevenDays ∧
    i.subsection4Or5NoticeToCabinetMemberDays ≤ 7 ∧
    i.subsection4Or5NoticeToProvincialLegislatureDays ≤ 7 ∧
    i.subsection4Or5NoticeToNCOPDays ≤ 7 := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hNotice, _, _, _⟩
  rcases hNotice hTrigger with
    ⟨hWithin, _, hCabinet, hLegislature, hNCOP,
      hCabinetDays, hLegislatureDays, hNCOPDays⟩
  exact ⟨hWithin, hCabinet, hLegislature, hNCOP,
    hCabinetDays, hLegislatureDays, hNCOPDays⟩

/-- Section 139(6) requires the subsection (4)/(5) notice to be written. -/
theorem section139_6_notice_must_be_written
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : i.budgetOrRevenueApprovalFailure ∨ Section139RecoveryPlanTrigger i) :
    i.subsection4Or5WrittenNotice := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hNotice, _, _, _⟩
  exact (hNotice hTrigger).2.1

theorem section139_6_notice_deadlines_are_at_most_seven_days
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : i.budgetOrRevenueApprovalFailure ∨
      Section139RecoveryPlanTrigger i) :
    i.subsection4Or5NoticeToCabinetMemberDays ≤ 7 ∧
    i.subsection4Or5NoticeToProvincialLegislatureDays ≤ 7 ∧
    i.subsection4Or5NoticeToNCOPDays ≤ 7 :=
  (section139_recovery_plan_requires_notice_within_seven_days
    i h hTrigger).2.2.2.2

theorem section139_6_financial_intervention_notice_requires_all_recipients
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hTrigger : i.budgetOrRevenueApprovalFailure ∨
      Section139RecoveryPlanTrigger i) :
    i.subsection4Or5NoticeToCabinetMemberWithinSevenDays ∧
    i.subsection4Or5NoticeToRelevantProvincialLegislatureWithinSevenDays ∧
    i.subsection4Or5NoticeToNCOPWithinSevenDays := by
  have hNotice := section139_recovery_plan_requires_notice_within_seven_days
    i h hTrigger
  exact ⟨hNotice.2.1, hNotice.2.2.1, hNotice.2.2.2.1⟩


/-- An eight-day notice to any one of the three recipients breaches the
Section 139(6) deadline even if the other recipients are notified on time. -/
def section139_subsection4or5_notice_eight_days_to_ncop :
    ProvincialLocalGovernmentIntervention :=
  { section139_subsection4or5_notice_exactly_seven_days with
    subsection4Or5NoticeToNCOPDays := 8 }

theorem section139_subsection4or5_notice_eight_days_to_ncop_is_invalid :
    ¬ section139_subsection4or5_notice_eight_days_to_ncop.valid := by
  simp [ProvincialLocalGovernmentIntervention.valid,
    section139_subsection4or5_notice_eight_days_to_ncop,
    section139_subsection4or5_notice_exactly_seven_days,
    section139_no_intervention, ProvincialInterventionContinuation.valid,
    Section139RecoveryPlanTrigger]

theorem section139_national_executive_must_intervene_if_province_fails
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hProvincialFailure :
      (i.budgetOrRevenueApprovalFailure ∨
        Section139RecoveryPlanTrigger i) ∧
      i.provincialExecutiveCannotOrDoesNotOrInadequatelyExercisesPowers) :
    i.nationalExecutiveMustInterveneIfProvinceFails := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hNational, _, _⟩
  exact (hNational hProvincialFailure).1

theorem section139_7_provincial_failure_requires_national_substitution
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hProvincialFailure :
      (i.budgetOrRevenueApprovalFailure ∨
        Section139RecoveryPlanTrigger i) ∧
      i.provincialExecutiveCannotOrDoesNotOrInadequatelyExercisesPowers) :
    i.nationalExecutiveMustInterveneIfProvinceFails :=
  section139_national_executive_must_intervene_if_province_fails
    i h hProvincialFailure

theorem section139_7_national_substitution_uses_subsection4or5
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hProvincialFailure :
      (i.budgetOrRevenueApprovalFailure ∨
        Section139RecoveryPlanTrigger i) ∧
      i.provincialExecutiveCannotOrDoesNotOrInadequatelyExercisesPowers) :
    i.nationalExecutiveUsesSubsection4Or5Route := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hNational, _, _⟩
  exact (hNational hProvincialFailure).2

theorem section139_intervention_steps_must_be_appropriate
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hInterventionRoute : i.directiveIssued ∨ i.responsibilityAssumed ∨
      i.dissolvesCouncilUnderExceptionalCircumstances) :
    i.interventionStepsAreAppropriate := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hAppropriate, _⟩
  exact hAppropriate hInterventionRoute

theorem section139_assumed_responsibility_limited_to_extent_necessary
    (i : ProvincialLocalGovernmentIntervention) (h : i.valid)
    (hAssume : i.responsibilityAssumed) :
    i.assumedResponsibilityLimitedToExtentNecessary := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hExtent⟩
  exact hExtent hAssume

inductive Section139RegulationSubject where
  | implementationOfSection
  | processesEstablishedBySection
  deriving DecidableEq, Repr

def section139_8_regulationSubjects : List Section139RegulationSubject :=
  [.implementationOfSection, .processesEstablishedBySection]

theorem section139_8_has_two_regulation_subjects :
    section139_8_regulationSubjects.length = 2 := by rfl

/-- Section 139(8) is permissive: national legislation may regulate the
implementation of the section, including the processes it establishes.
Neither permission is turned into a duty to enact regulations. -/
structure NationalSection139ImplementationPower where
  mayRegulateImplementation : Prop
  mayRegulateProcessesEstablishedBySection : Prop

def NationalSection139ImplementationPower.valid
    (p : NationalSection139ImplementationPower) : Prop :=
  p.mayRegulateImplementation ∧
  p.mayRegulateProcessesEstablishedBySection

theorem section139_8_national_legislation_may_regulate_implementation
    (p : NationalSection139ImplementationPower) (h : p.valid) :
    p.mayRegulateImplementation := h.1

theorem section139_8_national_legislation_may_regulate_established_processes
    (p : NationalSection139ImplementationPower) (h : p.valid) :
    p.mayRegulateProcessesEstablishedBySection := h.2

/-- Section 140: written decisions, countersignature, accessibility and
conditional legislative tabling/approval. -/
structure ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation : Prop
  decisionHasLegalConsequences : Prop
  decisionInWriting : Prop
  concernsFunctionAssignedToOtherMEC : Prop
  countersignedByAssignedMEC : Prop
  subordinateInstrumentsExist : Prop
  subordinateInstrumentsPubliclyAccessible : Prop
  legislationSpecifiesTabling : Prop
  instrumentsTabledAsRequired : Prop
  legislationSpecifiesApproval : Prop
  instrumentsApprovedAsRequired : Prop

def ProvincialExecutiveDecision.valid
    (d : ProvincialExecutiveDecision) : Prop :=
  ((d.decisionTakenInTermsOfLegislation ∨ d.decisionHasLegalConsequences) →
    d.decisionInWriting) ∧
  ((d.decisionInWriting ∧ d.concernsFunctionAssignedToOtherMEC) →
    d.countersignedByAssignedMEC) ∧
  (d.subordinateInstrumentsExist →
    d.subordinateInstrumentsPubliclyAccessible) ∧
  (d.subordinateInstrumentsExist ∧ d.legislationSpecifiesTabling →
    d.instrumentsTabledAsRequired) ∧
  (d.subordinateInstrumentsExist ∧ d.legislationSpecifiesApproval →
    d.instrumentsApprovedAsRequired)

/-- Section 141: a value represents a passed no-confidence motion supported
by a strict majority of all provincial legislature members. Its exclusive
target determines the distinct Council or Premier consequence. -/
structure ProvincialNoConfidenceMotion where
  votesFor : Nat
  totalMembers : Nat
  excludesPremier : Prop
  targetsPremier : Prop
  premierReconstitutesExecutiveCouncil : Prop
  premierAndCouncilResign : Prop

def ProvincialNoConfidenceMotion.valid
    (m : ProvincialNoConfidenceMotion) : Prop :=
  (0 < m.totalMembers ∧
    m.votesFor ≤ m.totalMembers ∧
    m.votesFor * 2 > m.totalMembers) ∧
  (m.excludesPremier ∨ m.targetsPremier) ∧
  (¬ m.excludesPremier ∨ ¬ m.targetsPremier) ∧
  (m.excludesPremier → m.premierReconstitutesExecutiveCouncil) ∧
  (m.targetsPremier → m.premierAndCouncilResign)


/-- Sections 140–141: direct theorem anchors for written decisions,
public accessibility, conditional legislative control and no-confidence. -/
theorem section140_decisions_with_legal_effect_must_be_written
    (d : ProvincialExecutiveDecision) (h : d.valid)
    (hTrigger : d.decisionTakenInTermsOfLegislation ∨
      d.decisionHasLegalConsequences) :
    d.decisionInWriting := h.1 hTrigger

theorem section140_decisions_taken_under_legislation_must_be_written
    (d : ProvincialExecutiveDecision) (h : d.valid)
    (hLegislation : d.decisionTakenInTermsOfLegislation) :
    d.decisionInWriting :=
  section140_decisions_with_legal_effect_must_be_written d h (Or.inl hLegislation)

theorem section140_decisions_with_legal_consequences_must_be_written
    (d : ProvincialExecutiveDecision) (h : d.valid)
    (hConsequences : d.decisionHasLegalConsequences) :
    d.decisionInWriting :=
  section140_decisions_with_legal_effect_must_be_written d h (Or.inr hConsequences)

theorem section140_written_assigned_function_decisions_require_countersignature
    (d : ProvincialExecutiveDecision) (h : d.valid)
    (hWritten : d.decisionInWriting)
    (hAssigned : d.concernsFunctionAssignedToOtherMEC) :
    d.countersignedByAssignedMEC := h.2.1 ⟨hWritten, hAssigned⟩

theorem section140_subordinate_instruments_must_be_publicly_accessible
    (d : ProvincialExecutiveDecision) (h : d.valid)
    (hExists : d.subordinateInstrumentsExist) :
    d.subordinateInstrumentsPubliclyAccessible := h.2.2.1 hExists

theorem section140_tabling_is_required_when_legislation_specifies
    (d : ProvincialExecutiveDecision) (h : d.valid)
    (hExists : d.subordinateInstrumentsExist)
    (hSpecified : d.legislationSpecifiesTabling) :
    d.instrumentsTabledAsRequired := h.2.2.2.1 ⟨hExists, hSpecified⟩

theorem section140_approval_is_required_when_legislation_specifies
    (d : ProvincialExecutiveDecision) (h : d.valid)
    (hExists : d.subordinateInstrumentsExist)
    (hSpecified : d.legislationSpecifiesApproval) :
    d.instrumentsApprovedAsRequired := h.2.2.2.2 ⟨hExists, hSpecified⟩

/-- Section 140(3)–(4): where no subordinate instrument exists, the
accessibility, tabling and approval duties do not apply to a nonexistent
instrument. -/
def section140_no_subordinate_instrument : ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := False
  decisionHasLegalConsequences := False
  decisionInWriting := False
  concernsFunctionAssignedToOtherMEC := False
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := True
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := True
  instrumentsApprovedAsRequired := False

theorem section140_no_subordinate_instrument_is_valid :
    section140_no_subordinate_instrument.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_no_subordinate_instrument]

/-- An existing subordinate instrument that is not publicly accessible
violates section 140(3). -/
def section140_existing_instrument_not_accessible : ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := False
  decisionHasLegalConsequences := False
  decisionInWriting := False
  concernsFunctionAssignedToOtherMEC := False
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := True
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := False
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := False
  instrumentsApprovedAsRequired := False

theorem section140_existing_instrument_not_accessible_is_invalid :
    ¬ section140_existing_instrument_not_accessible.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_existing_instrument_not_accessible]

/-- A public subordinate instrument is valid when any provincial-law
tabling and approval requirements are met. -/
def section140_valid_public_instrument_with_legislative_controls :
    ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := False
  decisionHasLegalConsequences := False
  decisionInWriting := False
  concernsFunctionAssignedToOtherMEC := False
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := True
  subordinateInstrumentsPubliclyAccessible := True
  legislationSpecifiesTabling := True
  instrumentsTabledAsRequired := True
  legislationSpecifiesApproval := True
  instrumentsApprovedAsRequired := True

theorem section140_valid_public_instrument_with_legislative_controls_is_valid :
    section140_valid_public_instrument_with_legislative_controls.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_valid_public_instrument_with_legislative_controls]

/-- Where provincial legislation requires tabling, failure to table the
existing instrument is invalid. -/
def section140_instrument_not_tabled_when_required :
    ProvincialExecutiveDecision :=
  { section140_valid_public_instrument_with_legislative_controls with
    instrumentsTabledAsRequired := False }

theorem section140_instrument_not_tabled_when_required_is_invalid :
    ¬ section140_instrument_not_tabled_when_required.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_instrument_not_tabled_when_required,
    section140_valid_public_instrument_with_legislative_controls]

/-- Where provincial legislation requires approval, failure to obtain
approval for the existing instrument is invalid. -/
def section140_instrument_not_approved_when_required :
    ProvincialExecutiveDecision :=
  { section140_valid_public_instrument_with_legislative_controls with
    instrumentsApprovedAsRequired := False }

theorem section140_instrument_not_approved_when_required_is_invalid :
    ¬ section140_instrument_not_approved_when_required.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_instrument_not_approved_when_required,
    section140_valid_public_instrument_with_legislative_controls]

/-- A decision taken under legislation must be written even if it is
assumed to have no separate legal consequences. -/
def section140_unwritten_legislative_decision : ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := True
  decisionHasLegalConsequences := False
  decisionInWriting := False
  concernsFunctionAssignedToOtherMEC := False
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := False
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := False
  instrumentsApprovedAsRequired := False

theorem section140_unwritten_legislative_decision_is_invalid :
    ¬ section140_unwritten_legislative_decision.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_unwritten_legislative_decision]

/-- A decision with legal consequences must be written even when it
was not taken under legislation. -/
def section140_unwritten_legal_consequence_decision :
    ProvincialExecutiveDecision :=
  { section140_unwritten_legislative_decision with
    decisionTakenInTermsOfLegislation := False
    decisionHasLegalConsequences := True }

theorem section140_unwritten_legal_consequence_decision_is_invalid :
    ¬ section140_unwritten_legal_consequence_decision.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_unwritten_legal_consequence_decision,
    section140_unwritten_legislative_decision]
/-- A decision taken under legislation is valid when it is in writing. -/
def section140_written_legislative_decision : ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := True
  decisionHasLegalConsequences := False
  decisionInWriting := True
  concernsFunctionAssignedToOtherMEC := False
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := False
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := False
  instrumentsApprovedAsRequired := False

theorem section140_written_legislative_decision_is_valid :
    section140_written_legislative_decision.valid := by
  simp [ProvincialExecutiveDecision.valid, section140_written_legislative_decision]

/-- A decision with legal consequences is valid when it is in writing,
even where it was not taken under legislation. -/
def section140_written_legal_consequence_decision : ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := False
  decisionHasLegalConsequences := True
  decisionInWriting := True
  concernsFunctionAssignedToOtherMEC := False
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := False
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := False
  instrumentsApprovedAsRequired := False

theorem section140_written_legal_consequence_decision_is_valid :
    section140_written_legal_consequence_decision.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_written_legal_consequence_decision]


/-- A decision concerning a function assigned to another MEC requires
that MEC's countersignature. -/
def section140_uncountersigned_assigned_function_decision :
    ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := False
  decisionHasLegalConsequences := False
  decisionInWriting := True
  concernsFunctionAssignedToOtherMEC := True
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := False
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := False
  instrumentsApprovedAsRequired := False

theorem section140_uncountersigned_assigned_function_decision_is_invalid :
    ¬ section140_uncountersigned_assigned_function_decision.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_uncountersigned_assigned_function_decision]
/-- A written decision concerning another MEC's assigned function
is valid when that MEC countersigns it. -/
def section140_written_assigned_function_decision_with_countersignature :
    ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := True
  decisionHasLegalConsequences := False
  decisionInWriting := True
  concernsFunctionAssignedToOtherMEC := True
  countersignedByAssignedMEC := True
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := False
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := False
  instrumentsApprovedAsRequired := False

theorem section140_written_assigned_function_decision_with_countersignature_is_valid :
    section140_written_assigned_function_decision_with_countersignature.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_written_assigned_function_decision_with_countersignature]

/-- An untriggered, unwritten decision is not subject to the countersignature
rule merely because it concerns a function assigned to another MEC. -/
def section140_unwritten_untriggered_assigned_function_decision :
    ProvincialExecutiveDecision where
  decisionTakenInTermsOfLegislation := False
  decisionHasLegalConsequences := False
  decisionInWriting := False
  concernsFunctionAssignedToOtherMEC := True
  countersignedByAssignedMEC := False
  subordinateInstrumentsExist := False
  subordinateInstrumentsPubliclyAccessible := False
  legislationSpecifiesTabling := False
  instrumentsTabledAsRequired := False
  legislationSpecifiesApproval := False
  instrumentsApprovedAsRequired := False

theorem section140_unwritten_untriggered_assigned_function_decision_is_valid :
    section140_unwritten_untriggered_assigned_function_decision.valid := by
  simp [ProvincialExecutiveDecision.valid,
    section140_unwritten_untriggered_assigned_function_decision]


theorem section141_no_confidence_requires_majority_of_all_members
    (m : ProvincialNoConfidenceMotion) (h : m.valid) :
    m.votesFor * 2 > m.totalMembers := h.1.2.2

theorem section141_no_confidence_requires_nonempty_legislature_and_bounded_votes
    (m : ProvincialNoConfidenceMotion) (h : m.valid) :
    0 < m.totalMembers ∧ m.votesFor ≤ m.totalMembers :=
  ⟨h.1.1, h.1.2.1⟩

/-- Empty membership cannot produce a valid no-confidence vote, even
though a bare strict-majority inequality would admit 0 > 0 as false and
could otherwise leave the denominator unconstrained. -/
def section141_empty_legislature_no_confidence :
    ProvincialNoConfidenceMotion where
  votesFor := 0
  totalMembers := 0
  excludesPremier := True
  targetsPremier := False
  premierReconstitutesExecutiveCouncil := True
  premierAndCouncilResign := False

theorem section141_empty_legislature_no_confidence_is_invalid :
    ¬ section141_empty_legislature_no_confidence.valid := by
  simp [ProvincialNoConfidenceMotion.valid,
    section141_empty_legislature_no_confidence]

/-- Exactly half the full membership is not a majority. -/
def section141_half_membership_vote : ProvincialNoConfidenceMotion where
  votesFor := 5
  totalMembers := 10
  excludesPremier := True
  targetsPremier := False
  premierReconstitutesExecutiveCouncil := True
  premierAndCouncilResign := False

theorem section141_half_membership_vote_is_invalid :
    ¬ section141_half_membership_vote.valid := by
  simp [ProvincialNoConfidenceMotion.valid,
    section141_half_membership_vote]

/-- Six of ten members is the smallest strict majority in a ten-member
legislature and validly triggers Council reconstitution. -/
def section141_minimum_majority_vote : ProvincialNoConfidenceMotion where
  votesFor := 6
  totalMembers := 10
  excludesPremier := True
  targetsPremier := False
  premierReconstitutesExecutiveCouncil := True
  premierAndCouncilResign := False

theorem section141_minimum_majority_vote_is_valid :
    section141_minimum_majority_vote.valid := by
  simp [ProvincialNoConfidenceMotion.valid,
    section141_minimum_majority_vote]

/-- Six of ten members also suffices for a motion of no confidence in the
Premier; the Premier and every other Executive Council member must resign. -/
def section141_minimum_majority_premier_no_confidence :
    ProvincialNoConfidenceMotion where
  votesFor := 6
  totalMembers := 10
  excludesPremier := False
  targetsPremier := True
  premierReconstitutesExecutiveCouncil := False
  premierAndCouncilResign := True

theorem section141_minimum_majority_premier_no_confidence_is_valid :
    section141_minimum_majority_premier_no_confidence.valid := by
  simp [ProvincialNoConfidenceMotion.valid,
    section141_minimum_majority_premier_no_confidence]

/-- A Premier-targeted motion cannot be satisfied merely by reconstituting
the Council; the Premier and all other members must resign. -/
def section141_premier_no_confidence_without_full_resignation :
    ProvincialNoConfidenceMotion where
  votesFor := 6
  totalMembers := 10
  excludesPremier := False
  targetsPremier := True
  premierReconstitutesExecutiveCouncil := True
  premierAndCouncilResign := False

theorem section141_premier_no_confidence_without_full_resignation_is_invalid :
    ¬ section141_premier_no_confidence_without_full_resignation.valid := by
  simp [ProvincialNoConfidenceMotion.valid,
    section141_premier_no_confidence_without_full_resignation]


theorem section141_no_confidence_motion_has_exactly_one_constitutional_target
    (m : ProvincialNoConfidenceMotion) (h : m.valid) :
    (m.excludesPremier ∨ m.targetsPremier) ∧
      (¬ m.excludesPremier ∨ ¬ m.targetsPremier) :=
  ⟨h.2.1, h.2.2.1⟩

theorem section141_council_only_no_confidence_requires_reconstitution
    (m : ProvincialNoConfidenceMotion) (h : m.valid)
    (hCouncilOnly : m.excludesPremier) :
    m.premierReconstitutesExecutiveCouncil := h.2.2.2.1 hCouncilOnly

theorem section141_premier_no_confidence_requires_premier_and_council_resignation
    (m : ProvincialNoConfidenceMotion) (h : m.valid)
    (hPremier : m.targetsPremier) :
    m.premierAndCouncilResign := h.2.2.2.2 hPremier

/-- A motion with no constitutional target is not a section 141 motion. -/
def section141_no_confidence_without_target : ProvincialNoConfidenceMotion where
  votesFor := 6
  totalMembers := 10
  excludesPremier := False
  targetsPremier := False
  premierReconstitutesExecutiveCouncil := False
  premierAndCouncilResign := False

theorem section141_no_confidence_without_target_is_invalid :
    ¬ section141_no_confidence_without_target.valid := by
  simp [ProvincialNoConfidenceMotion.valid,
    section141_no_confidence_without_target]

/-- The two distinct section 141 consequences cannot be collapsed into one
motion targeting both the Premier and the Executive Council excluding the
Premier. -/
def section141_no_confidence_with_both_targets : ProvincialNoConfidenceMotion where
  votesFor := 6
  totalMembers := 10
  excludesPremier := True
  targetsPremier := True
  premierReconstitutesExecutiveCouncil := True
  premierAndCouncilResign := True

theorem section141_no_confidence_with_both_targets_is_invalid :
    ¬ section141_no_confidence_with_both_targets.valid := by
  simp [ProvincialNoConfidenceMotion.valid,
    section141_no_confidence_with_both_targets]

/-- Sections 142–145: adoption, permissible content, certification,
assent, publication and custody of a provincial constitution. -/
inductive ProvincialConstitutionInstrument
  | originalConstitution
  | constitutionalAmendment
  deriving DecidableEq, Repr

/-- Shared passage and commencement lifecycle for a new provincial constitution
or an amendment to an existing provincial constitution. -/
structure ProvincialConstitutionProcedure where
  instrumentKind : ProvincialConstitutionInstrument
  votesFor : Nat
  totalLegislatureMembers : Nat
  textSubmittedBySpeakerToConstitutionalCourt : Prop
  consistentWithNationalConstitution : Prop
  mayVaryProvincialStructuresAndProcedures : Prop
  mayProvideForTraditionalMonarch : Prop
  section1ValuesRespected : Prop
  chapter3Respected : Prop
  withinSchedules4And5Competence : Prop
  withinOtherConstitutionalPowers : Prop
  courtCertifiesPassedInAccordanceWithSection142 : Prop
  courtCertifiesWholeTextCompliesWithSection143 : Prop
  premierAssentsAndSigns : Prop
  publishedInNationalGovernmentGazette : Prop
  commencementOnPublicationOrLaterConstitutionalDate : Prop
  signedTextConclusiveEvidence : Prop
  signedTextEntrustedToConstitutionalCourt : Prop
  publicationDay : Nat
  constitutionSpecifiedEffectiveDay : Option Nat
  actualEffectiveDay : Nat

def ProvincialConstitutionProcedure.valid
    (p : ProvincialConstitutionProcedure) : Prop :=
  (0 < p.totalLegislatureMembers ∧
    p.votesFor ≤ p.totalLegislatureMembers ∧
    p.votesFor * 3 ≥ p.totalLegislatureMembers * 2) ∧
  p.textSubmittedBySpeakerToConstitutionalCourt ∧
  p.consistentWithNationalConstitution ∧
  ((p.mayVaryProvincialStructuresAndProcedures ∨
    p.mayProvideForTraditionalMonarch) →
    p.section1ValuesRespected ∧
    p.chapter3Respected ∧
    p.withinSchedules4And5Competence ∧
    p.withinOtherConstitutionalPowers) ∧
  p.courtCertifiesPassedInAccordanceWithSection142 ∧
  p.courtCertifiesWholeTextCompliesWithSection143 ∧
  p.premierAssentsAndSigns ∧ p.publishedInNationalGovernmentGazette ∧
  p.commencementOnPublicationOrLaterConstitutionalDate ∧
  p.signedTextConclusiveEvidence ∧
  (p.publishedInNationalGovernmentGazette →
    p.signedTextEntrustedToConstitutionalCourt) ∧
  (p.publishedInNationalGovernmentGazette →
    p.actualEffectiveDay =
      (p.constitutionSpecifiedEffectiveDay.getD p.publicationDay)) ∧
  (p.constitutionSpecifiedEffectiveDay = some
      (p.constitutionSpecifiedEffectiveDay.getD p.publicationDay) →
    p.publicationDay ≤
      (p.constitutionSpecifiedEffectiveDay.getD p.publicationDay))

/-- Sections 144(2) and 145: certification is a necessary gate, but
not by itself the point at which the provincial constitution takes effect.
Assent/signature, Gazette publication and the applicable commencement date
remain distinct subsequent conditions. -/
def ProvincialConstitutionProcedure.lawHasTakenEffect
    (p : ProvincialConstitutionProcedure) : Prop :=
  p.courtCertifiesPassedInAccordanceWithSection142 ∧
  p.courtCertifiesWholeTextCompliesWithSection143 ∧
  p.premierAssentsAndSigns ∧
  p.publishedInNationalGovernmentGazette ∧
  p.commencementOnPublicationOrLaterConstitutionalDate ∧
  p.actualEffectiveDay =
    (p.constitutionSpecifiedEffectiveDay.getD p.publicationDay)

theorem section144_145_effect_requires_both_constitutional_court_certifications
    (p : ProvincialConstitutionProcedure)
    (h : p.lawHasTakenEffect) :
    p.courtCertifiesPassedInAccordanceWithSection142 ∧
      p.courtCertifiesWholeTextCompliesWithSection143 :=
  ⟨h.1, h.2.1⟩

theorem section145_effect_requires_premier_assent_publication_and_commencement
    (p : ProvincialConstitutionProcedure)
    (h : p.lawHasTakenEffect) :
    p.premierAssentsAndSigns ∧
      p.publishedInNationalGovernmentGazette ∧
      p.commencementOnPublicationOrLaterConstitutionalDate :=
  ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩

theorem section145_effective_date_matches_publication_or_later_specified_date
    (p : ProvincialConstitutionProcedure)
    (h : p.lawHasTakenEffect) :
    p.actualEffectiveDay =
      (p.constitutionSpecifiedEffectiveDay.getD p.publicationDay) :=
  h.2.2.2.2.2

theorem section145_later_commencement_date_cannot_precede_publication
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hPublished : p.publishedInNationalGovernmentGazette)
    (hSpecified : ∃ specifiedDay,
      p.constitutionSpecifiedEffectiveDay = some specifiedDay) :
    p.publicationDay ≤
      (p.constitutionSpecifiedEffectiveDay.getD p.publicationDay) := by
  rcases hSpecified with ⟨specifiedDay, hDate⟩
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hLater⟩
  have hOption :
      p.constitutionSpecifiedEffectiveDay =
        some (p.constitutionSpecifiedEffectiveDay.getD p.publicationDay) := by
    simp [hDate]
  exact hLater hOption

/-- A text certified under section 144(2)(a) but not under 144(2)(b)
cannot pass the certification gate or take effect. -/
def section144_only_section142_certified :
    ProvincialConstitutionProcedure where
  instrumentKind := .originalConstitution
  votesFor := 2
  totalLegislatureMembers := 3
  textSubmittedBySpeakerToConstitutionalCourt := True
  consistentWithNationalConstitution := True
  mayVaryProvincialStructuresAndProcedures := False
  mayProvideForTraditionalMonarch := False
  section1ValuesRespected := True
  chapter3Respected := True
  withinSchedules4And5Competence := True
  withinOtherConstitutionalPowers := True
  courtCertifiesPassedInAccordanceWithSection142 := True
  courtCertifiesWholeTextCompliesWithSection143 := False
  premierAssentsAndSigns := True
  publishedInNationalGovernmentGazette := True
  commencementOnPublicationOrLaterConstitutionalDate := True
  signedTextConclusiveEvidence := True
  signedTextEntrustedToConstitutionalCourt := True
  publicationDay := 100
  constitutionSpecifiedEffectiveDay := none
  actualEffectiveDay := 100

theorem section144_missing_second_certification_prevents_effect :
    ¬ section144_only_section142_certified.lawHasTakenEffect := by
  simp [ProvincialConstitutionProcedure.lawHasTakenEffect,
    section144_only_section142_certified]

/-- Even a fully certified and signed provincial constitution has not
taken effect before Gazette publication. -/
def section145_certified_but_unpublished :
    ProvincialConstitutionProcedure where
  instrumentKind := .originalConstitution
  votesFor := 2
  totalLegislatureMembers := 3
  textSubmittedBySpeakerToConstitutionalCourt := True
  consistentWithNationalConstitution := True
  mayVaryProvincialStructuresAndProcedures := False
  mayProvideForTraditionalMonarch := False
  section1ValuesRespected := True
  chapter3Respected := True
  withinSchedules4And5Competence := True
  withinOtherConstitutionalPowers := True
  courtCertifiesPassedInAccordanceWithSection142 := True
  courtCertifiesWholeTextCompliesWithSection143 := True
  premierAssentsAndSigns := True
  publishedInNationalGovernmentGazette := False
  commencementOnPublicationOrLaterConstitutionalDate := False
  signedTextConclusiveEvidence := True
  signedTextEntrustedToConstitutionalCourt := False
  publicationDay := 100
  constitutionSpecifiedEffectiveDay := none
  actualEffectiveDay := 100

theorem section145_nonpublication_prevents_effect :
    ¬ section145_certified_but_unpublished.lawHasTakenEffect := by
  simp [ProvincialConstitutionProcedure.lawHasTakenEffect,
    section145_certified_but_unpublished]

/-- Publication-day commencement applies when the provincial constitution
does not specify a later date. -/
def section145_publication_default_commencement :
    ProvincialConstitutionProcedure :=
  { section145_certified_but_unpublished with
    publishedInNationalGovernmentGazette := True
    commencementOnPublicationOrLaterConstitutionalDate := True
    signedTextEntrustedToConstitutionalCourt := True
    publicationDay := 100
    constitutionSpecifiedEffectiveDay := none
    actualEffectiveDay := 100 }

theorem section145_publication_default_commencement_is_valid_and_effective :
    section145_publication_default_commencement.valid ∧
    section145_publication_default_commencement.lawHasTakenEffect := by
  constructor
  · simp [ProvincialConstitutionProcedure.valid,
      section145_publication_default_commencement,
      section145_certified_but_unpublished]
  · simp [ProvincialConstitutionProcedure.lawHasTakenEffect,
      section145_publication_default_commencement,
      section145_certified_but_unpublished]

/-- A later date expressly specified by the provincial constitution
displaces the publication-day default. -/
def section145_later_specified_commencement :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    constitutionSpecifiedEffectiveDay := some 120
    actualEffectiveDay := 120 }

theorem section145_later_specified_commencement_is_valid_and_effective :
    section145_later_specified_commencement.valid ∧
    section145_later_specified_commencement.lawHasTakenEffect := by
  constructor
  · simp [ProvincialConstitutionProcedure.valid,
      section145_later_specified_commencement,
      section145_publication_default_commencement,
      section145_certified_but_unpublished]
  · simp [ProvincialConstitutionProcedure.lawHasTakenEffect,
      section145_later_specified_commencement,
      section145_publication_default_commencement,
      section145_certified_but_unpublished]

/-- The model rejects an effective date inconsistent with the publication
default or the later date specified by the provincial constitution. -/
def section145_wrong_effective_date :
    ProvincialConstitutionProcedure :=
  { section145_later_specified_commencement with
    actualEffectiveDay := 121 }

theorem section145_wrong_effective_date_is_invalid :
    ¬ section145_wrong_effective_date.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section145_wrong_effective_date,
    section145_later_specified_commencement,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Exact two-thirds adoption by a non-empty legislature is a valid
Section 142 threshold boundary. -/
def section142_exact_two_thirds_adoption :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    votesFor := 6
    totalLegislatureMembers := 9 }

theorem section142_exact_two_thirds_adoption_is_valid :
    section142_exact_two_thirds_adoption.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- The same two-thirds adoption route is available when the instrument
amends an existing provincial constitution. -/
def section142_amendment_exact_two_thirds_adoption :
    ProvincialConstitutionProcedure :=
  { section142_exact_two_thirds_adoption with
    instrumentKind := .constitutionalAmendment }

theorem section142_amendment_exact_two_thirds_adoption_is_valid :
    section142_amendment_exact_two_thirds_adoption.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section142_amendment_exact_two_thirds_adoption,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- The shared procedure is explicitly typed for either a new provincial
constitution or a constitutional amendment. -/
theorem section142_instrument_kind_is_constitution_or_amendment
    (p : ProvincialConstitutionProcedure) :
    p.instrumentKind = .originalConstitution ∨
      p.instrumentKind = .constitutionalAmendment := by
  cases p.instrumentKind <;> simp

/-- One vote below the two-thirds threshold is insufficient. -/
def section142_below_two_thirds_adoption :
    ProvincialConstitutionProcedure :=
  { section142_exact_two_thirds_adoption with votesFor := 5 }

theorem section142_below_two_thirds_adoption_is_invalid :
    ¬ section142_below_two_thirds_adoption.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section142_below_two_thirds_adoption,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- A provincial constitution inconsistent with the national Constitution
is invalid even if the other procedural gates are satisfied. -/
def section143_inconsistent_with_national_constitution :
    ProvincialConstitutionProcedure :=
  { section142_exact_two_thirds_adoption with
    consistentWithNationalConstitution := False }

theorem section143_inconsistent_with_national_constitution_is_invalid :
    ¬ section143_inconsistent_with_national_constitution.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section143_inconsistent_with_national_constitution,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Alternative provincial structures cannot confer competence beyond
Schedules 4 and 5. -/
def section143_alternative_structure_outside_competence :
    ProvincialConstitutionProcedure :=
  { section142_exact_two_thirds_adoption with
    mayVaryProvincialStructuresAndProcedures := True
    withinSchedules4And5Competence := False }

theorem section143_alternative_structure_outside_competence_is_invalid :
    ¬ section143_alternative_structure_outside_competence.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section143_alternative_structure_outside_competence,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- A provincial constitution may vary provincial structures and procedures
within the express constitutional limits. -/
def section143_alternative_structures_within_limits :
    ProvincialConstitutionProcedure :=
  { section142_exact_two_thirds_adoption with
    mayVaryProvincialStructuresAndProcedures := True
    section1ValuesRespected := True
    chapter3Respected := True
    withinSchedules4And5Competence := True
    withinOtherConstitutionalPowers := True }

theorem section143_alternative_structures_within_limits_is_valid :
    section143_alternative_structures_within_limits.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section143_alternative_structures_within_limits,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- A provincial constitution may provide for a traditional monarch where
applicable, subject to the same values and competence limits. -/
def section143_traditional_monarch_within_limits :
    ProvincialConstitutionProcedure :=
  { section142_exact_two_thirds_adoption with
    mayProvideForTraditionalMonarch := True
    section1ValuesRespected := True
    chapter3Respected := True
    withinSchedules4And5Competence := True
    withinOtherConstitutionalPowers := True }

theorem section143_traditional_monarch_within_limits_is_valid :
    section143_traditional_monarch_within_limits.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section143_traditional_monarch_within_limits,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Each permitted alternative-content branch activates the same mandatory
values and competence constraints. -/
theorem section143_alternative_structure_requires_values_and_competence
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hStructure : p.mayVaryProvincialStructuresAndProcedures) :
    p.section1ValuesRespected ∧
      p.chapter3Respected ∧
      p.withinSchedules4And5Competence ∧
      p.withinOtherConstitutionalPowers := by
  rcases h with ⟨_, _, _, hContent, _, _, _, _, _, _, _, _, _⟩
  exact hContent (Or.inl hStructure)

theorem section143_traditional_monarch_requires_values_and_competence
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hMonarch : p.mayProvideForTraditionalMonarch) :
    p.section1ValuesRespected ∧
      p.chapter3Respected ∧
      p.withinSchedules4And5Competence ∧
      p.withinOtherConstitutionalPowers := by
  rcases h with ⟨_, _, _, hContent, _, _, _, _, _, _, _, _, _⟩
  exact hContent (Or.inr hMonarch)

theorem section143_alternative_content_requires_section1_values
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hAlternative : p.mayVaryProvincialStructuresAndProcedures ∨
      p.mayProvideForTraditionalMonarch) :
    p.section1ValuesRespected := by
  rcases h with ⟨_, _, _, hContent, _, _, _, _, _, _, _, _, _⟩
  exact (hContent hAlternative).1

theorem section143_alternative_content_requires_chapter3
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hAlternative : p.mayVaryProvincialStructuresAndProcedures ∨
      p.mayProvideForTraditionalMonarch) :
    p.chapter3Respected := by
  rcases h with ⟨_, _, _, hContent, _, _, _, _, _, _, _, _, _⟩
  exact (hContent hAlternative).2.1

theorem section143_alternative_content_requires_schedules4_and5_competence
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hAlternative : p.mayVaryProvincialStructuresAndProcedures ∨
      p.mayProvideForTraditionalMonarch) :
    p.withinSchedules4And5Competence := by
  rcases h with ⟨_, _, _, hContent, _, _, _, _, _, _, _, _, _⟩
  exact (hContent hAlternative).2.2.1

theorem section143_alternative_content_requires_other_constitutional_powers
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hAlternative : p.mayVaryProvincialStructuresAndProcedures ∨
      p.mayProvideForTraditionalMonarch) :
    p.withinOtherConstitutionalPowers := by
  rcases h with ⟨_, _, _, hContent, _, _, _, _, _, _, _, _, _⟩
  exact (hContent hAlternative).2.2.2

/-- Alternative content cannot disregard the section 1 values and Chapter 3. -/
def section143_alternative_content_violates_section1_values :
    ProvincialConstitutionProcedure :=
  { section143_alternative_structures_within_limits with
    section1ValuesRespected := False
    chapter3Respected := True }

theorem section143_alternative_content_violates_section1_values_is_invalid :
    ¬ section143_alternative_content_violates_section1_values.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section143_alternative_content_violates_section1_values,
    section143_alternative_structures_within_limits,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Alternative content cannot disregard Chapter 3 independently of the
section 1 values requirement. -/
def section143_alternative_content_violates_chapter3 :
    ProvincialConstitutionProcedure :=
  { section143_alternative_structures_within_limits with
    section1ValuesRespected := True
    chapter3Respected := False }

theorem section143_alternative_content_violates_chapter3_is_invalid :
    ¬ section143_alternative_content_violates_chapter3.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section143_alternative_content_violates_chapter3,
    section143_alternative_structures_within_limits,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Alternative content cannot confer powers outside the province's other
constitutional powers, independently of the Schedules 4 and 5 limit. -/
def section143_alternative_content_outside_other_constitutional_powers :
    ProvincialConstitutionProcedure :=
  { section143_alternative_structures_within_limits with
    withinOtherConstitutionalPowers := False }

theorem section143_alternative_content_outside_other_constitutional_powers_is_invalid :
    ¬ section143_alternative_content_outside_other_constitutional_powers.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section143_alternative_content_outside_other_constitutional_powers,
    section143_alternative_structures_within_limits,
    section142_exact_two_thirds_adoption,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Sections 142–145: direct clause-level proof anchors for the provincial
constitution adoption, content, certification, assent and publication path. -/
theorem section142_provincial_constitution_requires_two_thirds
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.votesFor * 3 ≥ p.totalLegislatureMembers * 2 := by
  rcases h with ⟨hNumbers, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hNumbers.2.2

theorem section142_provincial_constitution_requires_nonempty_legislature_and_bounded_votes
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    0 < p.totalLegislatureMembers ∧
      p.votesFor ≤ p.totalLegislatureMembers :=
  ⟨h.1.1, h.1.2.1⟩

/-- A two-thirds inequality alone is vacuously satisfied by a zero-member
legislature. The constitutional adoption model excludes that artefact. -/
def section142_empty_legislature_procedure :
    ProvincialConstitutionProcedure where
  instrumentKind := .constitutionalAmendment
  votesFor := 0
  totalLegislatureMembers := 0
  textSubmittedBySpeakerToConstitutionalCourt := False
  consistentWithNationalConstitution := False
  mayVaryProvincialStructuresAndProcedures := False
  mayProvideForTraditionalMonarch := False
  section1ValuesRespected := False
  chapter3Respected := False
  withinSchedules4And5Competence := False
  withinOtherConstitutionalPowers := False
  courtCertifiesPassedInAccordanceWithSection142 := False
  courtCertifiesWholeTextCompliesWithSection143 := False
  premierAssentsAndSigns := False
  publishedInNationalGovernmentGazette := False
  commencementOnPublicationOrLaterConstitutionalDate := False
  signedTextConclusiveEvidence := False
  signedTextEntrustedToConstitutionalCourt := False
  publicationDay := 0
  constitutionSpecifiedEffectiveDay := none
  actualEffectiveDay := 0

theorem section142_empty_legislature_procedure_is_invalid :
    ¬ section142_empty_legislature_procedure.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section142_empty_legislature_procedure]


theorem section143_provincial_constitution_must_be_consistent_with_national_constitution
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.consistentWithNationalConstitution := by
  rcases h with ⟨_, _, hConsistent, _, _, _, _, _, _, _, _, _, _⟩
  exact hConsistent

theorem section143_permitted_alternative_content_must_respect_values_and_competence
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hIncluded : p.mayVaryProvincialStructuresAndProcedures ∨
      p.mayProvideForTraditionalMonarch) :
    p.section1ValuesRespected ∧
      p.chapter3Respected ∧
      p.withinSchedules4And5Competence ∧
      p.withinOtherConstitutionalPowers := by
  rcases h with ⟨_, _, _, hContent, _, _, _, _, _, _, _, _, _⟩
  exact hContent hIncluded

theorem section144_speaker_must_submit_text_for_certification
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.textSubmittedBySpeakerToConstitutionalCourt := by
  rcases h with ⟨_, hSubmitted, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hSubmitted

theorem section144_certification_requires_section142_procedure
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.courtCertifiesPassedInAccordanceWithSection142 := by
  rcases h with ⟨_, _, _, _, hCertified142, _, _, _, _, _, _, _, _⟩
  exact hCertified142

theorem section144_certification_requires_section143_compliance
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.courtCertifiesWholeTextCompliesWithSection143 := by
  rcases h with ⟨_, _, _, _, _, hCertified143, _, _, _, _, _, _, _⟩
  exact hCertified143

theorem section145_certified_text_requires_premier_assent_and_signature
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.premierAssentsAndSigns := by
  rcases h with ⟨_, _, _, _, _, _, hAssent, _, _, _, _, _, _⟩
  exact hAssent

theorem section145_signed_text_must_be_published_in_national_gazette
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.publishedInNationalGovernmentGazette := by
  rcases h with ⟨_, _, _, _, _, _, _, hPublished, _, _, _, _, _⟩
  exact hPublished

theorem section145_commencement_is_publication_or_later_constitutional_date
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.commencementOnPublicationOrLaterConstitutionalDate := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hCommencement, _, _, _, _⟩
  exact hCommencement

theorem section145_signed_text_is_conclusive_evidence
    (p : ProvincialConstitutionProcedure) (h : p.valid) :
    p.signedTextConclusiveEvidence := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hEvidence, _, _, _⟩
  exact hEvidence

theorem section145_published_signed_text_must_be_entrusted_for_safekeeping
    (p : ProvincialConstitutionProcedure) (h : p.valid)
    (hPublished : p.publishedInNationalGovernmentGazette) :
    p.signedTextEntrustedToConstitutionalCourt := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hCustody, _, _⟩
  exact hCustody hPublished

/-- Premier assent and signature are independently mandatory after
Constitutional Court certification. -/
def section145_no_premier_assent_or_signature :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    premierAssentsAndSigns := False }

theorem section145_no_premier_assent_or_signature_is_invalid :
    ¬ section145_no_premier_assent_or_signature.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section145_no_premier_assent_or_signature,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Publication without the constitutionally required commencement
condition does not make the provincial constitution effective. -/
def section145_publication_without_commencement :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    commencementOnPublicationOrLaterConstitutionalDate := False }

theorem section145_publication_without_commencement_is_invalid :
    ¬ section145_publication_without_commencement.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section145_publication_without_commencement,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- A later commencement date cannot be earlier than Gazette publication. -/
def section145_later_date_before_publication :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    constitutionSpecifiedEffectiveDay := some 99
    actualEffectiveDay := 99 }

theorem section145_later_date_before_publication_is_invalid :
    ¬ section145_later_date_before_publication.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section145_later_date_before_publication,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- The signed text's conclusive evidentiary status is mandatory. -/
def section145_signed_text_not_conclusive :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    signedTextConclusiveEvidence := False }

theorem section145_signed_text_not_conclusive_is_invalid :
    ¬ section145_signed_text_not_conclusive.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section145_signed_text_not_conclusive,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- After Gazette publication, the signed text must be entrusted to the
Constitutional Court for safekeeping. -/
def section145_published_text_not_entrusted :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    signedTextEntrustedToConstitutionalCourt := False }

theorem section145_published_text_not_entrusted_is_invalid :
    ¬ section145_published_text_not_entrusted.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section145_published_text_not_entrusted,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- The Speaker's submission is a mandatory procedural step after the
provincial legislature has passed or amended the text. -/
def section144_speaker_fails_to_submit :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    textSubmittedBySpeakerToConstitutionalCourt := False }

theorem section144_speaker_fails_to_submit_is_invalid :
    ¬ section144_speaker_fails_to_submit.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section144_speaker_fails_to_submit,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

/-- Certification of section 143 compliance alone cannot substitute for
certification that the text was passed in accordance with section 142. -/
def section144_only_section143_certified :
    ProvincialConstitutionProcedure :=
  { section145_publication_default_commencement with
    courtCertifiesPassedInAccordanceWithSection142 := False
    courtCertifiesWholeTextCompliesWithSection143 := True }

theorem section144_missing_first_certification_prevents_effect :
    ¬ section144_only_section143_certified.lawHasTakenEffect := by
  simp [ProvincialConstitutionProcedure.lawHasTakenEffect,
    section144_only_section143_certified,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

theorem section144_missing_first_certification_is_invalid :
    ¬ section144_only_section143_certified.valid := by
  simp [ProvincialConstitutionProcedure.valid,
    section144_only_section143_certified,
    section145_publication_default_commencement,
    section145_certified_but_unpublished]

theorem section144_effect_requires_section142_and_section143_certification
    (p : ProvincialConstitutionProcedure)
    (h : p.lawHasTakenEffect) :
    p.courtCertifiesPassedInAccordanceWithSection142 ∧
      p.courtCertifiesWholeTextCompliesWithSection143 :=
  section144_145_effect_requires_both_constitutional_court_certifications p h


/-- Section 146: the full Schedule 4 conflict test. Each ground is
represented independently; the three uniformity/necessity grounds in
subsection (2) are distinct from the unreasonable-provincial-action ground
in subsection (3). The three protected provincial interests are typed
separately. -/
inductive ProvincialInterestType
  | economic
  | health
  | security
  deriving DecidableEq, Repr

theorem section146_subsection3_interest_catalogue_is_exhaustive
    (i : ProvincialInterestType) :
    i = .economic ∨ i = .health ∨ i = .security := by
  cases i <;> simp

/-- Closed list of the three instruments by which national uniformity may
be provided under section 146(2)(b). -/
inductive NationalUniformityInstrument
  | normsAndStandards
  | frameworks
  | nationalPolicies
  deriving DecidableEq, Repr

theorem section146_uniformity_instrument_catalogue_is_exhaustive
    (i : NationalUniformityInstrument) :
    i = .normsAndStandards ∨ i = .frameworks ∨ i = .nationalPolicies := by
  cases i <;> simp

structure NationalProvincialConflictTest where
  schedule4FunctionalArea : Prop
  nationalLawAppliesUniformlyCountrywide : Prop
  provincialIndividualRegulationIneffective : Prop
  nationalUniformityRequired : Prop
  uniformityInstrument : Option NationalUniformityInstrument
  necessaryForNationalSecurity : Prop
  necessaryForEconomicUnity : Prop
  necessaryToProtectCommonMarketMobility : Prop
  necessaryToPromoteCrossBoundaryEconomicActivity : Prop
  necessaryToPromoteEqualOpportunityOrServiceAccess : Prop
  necessaryToProtectEnvironment : Prop
  aimedAtPreventingUnreasonableProvincialAction : Prop
  provincialInterestPrejudiced : Option ProvincialInterestType
  prejudiceAffectsAnotherProvinceOrCountry : Prop
  provincialActionImpairsNationalEconomicPolicy : Prop
  isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct : Prop
  ncopApprovalObtained : Prop
  lawReferredToNCOP : Prop
  ncopDecisionReached : Prop
  daysAfterFirstSittingFollowingReferral : Nat
  ncopDecisionRejected : Prop
  rejectionReasonsForwarded : Prop
  rejectionReasonsForwardedToReferringAuthority : Prop
  daysToForwardReasonsAfterRejection : Nat
  necessityDisputeConcernsSubsection2cPurpose : Prop
  necessityDisputeComesBeforeCourt : Prop
  courtGivesDueRegardToNCOPApprovalOrRejection : Prop

def NationalProvincialConflictTest.subsection2cPurposeApplies
    (c : NationalProvincialConflictTest) : Prop :=
  c.necessaryForNationalSecurity ∨
  c.necessaryForEconomicUnity ∨
  c.necessaryToProtectCommonMarketMobility ∨
  c.necessaryToPromoteCrossBoundaryEconomicActivity ∨
  c.necessaryToPromoteEqualOpportunityOrServiceAccess ∨
  c.necessaryToProtectEnvironment

def NationalProvincialConflictTest.subsection2GroundApplies
    (c : NationalProvincialConflictTest) : Prop :=
  c.nationalLawAppliesUniformlyCountrywide ∧
  (c.provincialIndividualRegulationIneffective ∨
    (c.nationalUniformityRequired ∧ c.uniformityInstrument.isSome) ∨
    c.subsection2cPurposeApplies)

def NationalProvincialConflictTest.subsection3GroundApplies
    (c : NationalProvincialConflictTest) : Prop :=
  c.aimedAtPreventingUnreasonableProvincialAction ∧
  ((c.provincialInterestPrejudiced.isSome ∧
      c.prejudiceAffectsAnotherProvinceOrCountry) ∨
    c.provincialActionImpairsNationalEconomicPolicy)

def NationalProvincialConflictTest.precedenceGroundApplies
    (c : NationalProvincialConflictTest) : Prop :=
  c.schedule4FunctionalArea ∧
  (c.subsection2GroundApplies ∨ c.subsection3GroundApplies)

/-- Section 146(6) concerns delegated legislation made under an Act of
Parliament or a provincial Act, not the primary Acts themselves. The NCOP
approval condition is therefore conditional on the instrument being
delegated legislation. -/
def NationalProvincialConflictTest.ncopApprovalCondition
    (c : NationalProvincialConflictTest) : Prop :=
  c.lawReferredToNCOP ∧
    (c.ncopApprovalObtained ∨
      (¬ c.ncopDecisionReached ∧
        c.daysAfterFirstSittingFollowingReferral ≥ 30))

def NationalProvincialConflictTest.nationalLawPrevails
    (c : NationalProvincialConflictTest) : Prop :=
  c.precedenceGroundApplies ∧
  (¬ c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct ∨
    c.ncopApprovalCondition)

/-- Section 146(5): provincial legislation prevails when neither
subsection (2) nor subsection (3) applies. This is deliberately not defined
as the negation of national precedence: subsection (6)'s NCOP-approval
condition can prevent a national law from prevailing even where a substantive
subsection (2) or (3) ground applies. -/
def NationalProvincialConflictTest.provincialLawPrevails
    (c : NationalProvincialConflictTest) : Prop :=
  c.schedule4FunctionalArea ∧
    ¬ c.subsection2GroundApplies ∧
    ¬ c.subsection3GroundApplies

/-- A substantive national-precedence ground exists, but an Act-based law
has not obtained NCOP approval and the deemed-approval period has not run.
The text does not permit us to infer either national precedence or the
subsection (5) provincial-precedence rule from that combination alone. -/
def NationalProvincialConflictTest.noPrecedenceEstablished
    (c : NationalProvincialConflictTest) : Prop :=
  c.schedule4FunctionalArea ∧
    (c.subsection2GroundApplies ∨ c.subsection3GroundApplies) ∧
    c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct ∧
    ¬ c.ncopApprovalCondition

def NationalProvincialConflictTest.rejectionReasonsTimely
    (c : NationalProvincialConflictTest) : Prop :=
  (c.lawReferredToNCOP ∧ c.ncopDecisionRejected) →
    c.rejectionReasonsForwarded ∧
      c.rejectionReasonsForwardedToReferringAuthority ∧
      c.daysToForwardReasonsAfterRejection ≤ 30

def NationalProvincialConflictTest.necessityDisputeProperlyConsidered
    (c : NationalProvincialConflictTest) : Prop :=
  (c.necessityDisputeConcernsSubsection2cPurpose ∧
    c.necessityDisputeComesBeforeCourt) →
    c.courtGivesDueRegardToNCOPApprovalOrRejection

theorem section146_subsection2_requires_schedule4_and_national_uniformity
    (c : NationalProvincialConflictTest)
    (hSchedule4 : c.schedule4FunctionalArea)
    (h : c.subsection2GroundApplies) :
    c.schedule4FunctionalArea ∧ c.nationalLawAppliesUniformlyCountrywide := by
  exact ⟨hSchedule4, h.1⟩

theorem section146_subsection2a_requires_individual_provincial_ineffectiveness
    (c : NationalProvincialConflictTest)
    (hSchedule4 : c.schedule4FunctionalArea)
    (h : c.subsection2GroundApplies)
    (hGround : c.provincialIndividualRegulationIneffective) :
    c.precedenceGroundApplies := by
  exact ⟨hSchedule4, Or.inl ⟨h.1, Or.inl hGround⟩⟩

theorem section146_subsection2b_requires_uniformity_and_national_instrument
    (c : NationalProvincialConflictTest)
    (hSchedule4 : c.schedule4FunctionalArea)
    (h : c.subsection2GroundApplies)
    (hGround : c.nationalUniformityRequired)
    (hInstrument : c.uniformityInstrument.isSome) :
    c.precedenceGroundApplies := by
  exact ⟨hSchedule4,
    Or.inl ⟨h.1, Or.inr (Or.inl ⟨hGround, hInstrument⟩)⟩⟩


theorem section146_subsection2c_lists_six_national_purposes
    (c : NationalProvincialConflictTest) :
    c.subsection2cPurposeApplies =
      (c.necessaryForNationalSecurity ∨
       c.necessaryForEconomicUnity ∨
       c.necessaryToProtectCommonMarketMobility ∨
       c.necessaryToPromoteCrossBoundaryEconomicActivity ∨
       c.necessaryToPromoteEqualOpportunityOrServiceAccess ∨
       c.necessaryToProtectEnvironment) := rfl

theorem section146_subsection2c_includes_national_security
    (c : NationalProvincialConflictTest)
    (h : c.necessaryForNationalSecurity) :
    c.subsection2cPurposeApplies := by
  simp [NationalProvincialConflictTest.subsection2cPurposeApplies, h]

theorem section146_subsection2c_includes_economic_unity
    (c : NationalProvincialConflictTest)
    (h : c.necessaryForEconomicUnity) :
    c.subsection2cPurposeApplies := by
  simp [NationalProvincialConflictTest.subsection2cPurposeApplies, h]

theorem section146_subsection2c_includes_common_market_mobility
    (c : NationalProvincialConflictTest)
    (h : c.necessaryToProtectCommonMarketMobility) :
    c.subsection2cPurposeApplies := by
  simp [NationalProvincialConflictTest.subsection2cPurposeApplies, h]

theorem section146_subsection2c_includes_cross_boundary_economic_activity
    (c : NationalProvincialConflictTest)
    (h : c.necessaryToPromoteCrossBoundaryEconomicActivity) :
    c.subsection2cPurposeApplies := by
  simp [NationalProvincialConflictTest.subsection2cPurposeApplies, h]

theorem section146_subsection2c_includes_equal_opportunity_or_service_access
    (c : NationalProvincialConflictTest)
    (h : c.necessaryToPromoteEqualOpportunityOrServiceAccess) :
    c.subsection2cPurposeApplies := by
  simp [NationalProvincialConflictTest.subsection2cPurposeApplies, h]

theorem section146_subsection2c_includes_environmental_protection
    (c : NationalProvincialConflictTest)
    (h : c.necessaryToProtectEnvironment) :
    c.subsection2cPurposeApplies := by
  simp [NationalProvincialConflictTest.subsection2cPurposeApplies, h]

theorem section146_subsection3_requires_unreasonable_action_and_listed_harm
    (c : NationalProvincialConflictTest)
    (h : c.subsection3GroundApplies) :
    c.aimedAtPreventingUnreasonableProvincialAction ∧
      ((c.provincialInterestPrejudiced.isSome ∧
        c.prejudiceAffectsAnotherProvinceOrCountry) ∨
       c.provincialActionImpairsNationalEconomicPolicy) := h

theorem section146_subsection3_prejudice_must_affect_another_province_or_country
    (c : NationalProvincialConflictTest)
    (h : c.subsection3GroundApplies)
    (hNoPolicyImpairment : ¬ c.provincialActionImpairsNationalEconomicPolicy) :
    c.prejudiceAffectsAnotherProvinceOrCountry := by
  rcases h.2 with hPrejudice | hPolicy
  · exact hPrejudice.2
  · exact False.elim (hNoPolicyImpairment hPolicy)

/-- Primary legislation is not made subject to the subsection (6) NCOP
approval gate merely because it is an Act of Parliament or a provincial Act.
The gate is for delegated legislation made under such an Act. -/
theorem section146_primary_act_not_subject_to_subsection6_gate
    (c : NationalProvincialConflictTest)
    (hNotDelegated : ¬ c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct) :
    c.nationalLawPrevails ↔ c.precedenceGroundApplies := by
  simp [NationalProvincialConflictTest.nationalLawPrevails,
    hNotDelegated]

/-- For primary national legislation (as opposed to delegated legislation
made under an Act), section 146(6)'s NCOP approval gate is inapplicable.
The ordinary subsection (2)/(3) precedence grounds therefore determine
whether the national law prevails. -/
theorem section146_primary_national_act_not_subject_to_subsection6_gate
    (c : NationalProvincialConflictTest)
    (hNotDelegated :
      ¬ c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct) :
    c.nationalLawPrevails ↔ c.precedenceGroundApplies := by
  simp [NationalProvincialConflictTest.nationalLawPrevails,
    hNotDelegated]

/-- The same subsection (6) limitation applies to primary provincial Acts:
their precedence under subsection (5) is not conditional on NCOP approval
merely because they are Acts. -/
theorem section146_primary_provincial_act_not_subject_to_subsection6_gate
    (c : NationalProvincialConflictTest) :
    c.provincialLawPrevails ↔
      (c.schedule4FunctionalArea ∧
        ¬ c.subsection2GroundApplies ∧
        ¬ c.subsection3GroundApplies) := by
  rfl

theorem section146_ncop_approval_condition_requires_referral
    (c : NationalProvincialConflictTest)
    (h : c.ncopApprovalCondition) :
    c.lawReferredToNCOP := h.1

theorem section146_ncop_deemed_approval_after_thirty_days_without_decision
    (c : NationalProvincialConflictTest)
    (h : c.ncopApprovalCondition)
    (_hNoDecision : ¬ c.ncopDecisionReached)
    (hNoApproval : ¬ c.ncopApprovalObtained) :
    c.daysAfterFirstSittingFollowingReferral ≥ 30 := by
  rcases h.2 with hApproved | hDeemed
  · exact False.elim (hNoApproval hApproved)
  · exact hDeemed.2

theorem section146_rejection_reasons_must_be_forwarded
    (c : NationalProvincialConflictTest)
    (hReferred : c.lawReferredToNCOP)
    (hRejected : c.ncopDecisionRejected)
    (h : c.rejectionReasonsTimely) :
    c.rejectionReasonsForwarded :=
  (h ⟨hReferred, hRejected⟩).1

theorem section146_rejection_reasons_must_be_forwarded_to_referring_authority
    (c : NationalProvincialConflictTest)
    (hReferred : c.lawReferredToNCOP)
    (hRejected : c.ncopDecisionRejected)
    (h : c.rejectionReasonsTimely) :
    c.rejectionReasonsForwardedToReferringAuthority :=
  (h ⟨hReferred, hRejected⟩).2.1

theorem section146_rejection_reasons_due_within_thirty_days
    (c : NationalProvincialConflictTest)
    (hReferred : c.lawReferredToNCOP)
    (hRejected : c.ncopDecisionRejected)
    (h : c.rejectionReasonsTimely) :
    c.daysToForwardReasonsAfterRejection ≤ 30 :=
  (h ⟨hReferred, hRejected⟩).2.2

theorem section146_court_gives_due_regard_to_ncop_on_subsection2c_dispute
    (c : NationalProvincialConflictTest)
    (h : c.necessityDisputeProperlyConsidered)
    (hDispute : c.necessityDisputeConcernsSubsection2cPurpose ∧
      c.necessityDisputeComesBeforeCourt) :
    c.courtGivesDueRegardToNCOPApprovalOrRejection := h hDispute

/-- Section 146(2)–(3): national legislation prevails over Schedule 4
provincial legislation only on the listed national-interest/coordination
grounds. -/
inductive NationalLegislationPrecedenceGround where
  | provincialIndividualRegulationIneffective
  | nationalUniformityAndNormsFrameworksOrPoliciesRequired
  | nationalSecurity
  | economicUnity
  | commonMarketMobility
  | crossBoundaryEconomicActivity
  | equalOpportunityOrAccessToGovernmentServices
  | environmentalProtection
  | unreasonableProvincialPrejudiceToOtherProvinceOrCountry
  | impedesNationalEconomicPolicy
  deriving DecidableEq, Repr

structure LegislativeConflict where
  schedule4FunctionalArea : Prop
  nationalLegislationAppliesUniformly : Prop
  ground : NationalLegislationPrecedenceGround
  provincialIndividualRegulationIneffective : Prop
  uniformityInstrument : Option NationalUniformityInstrument
  necessaryForNationalSecurity : Prop
  necessaryForEconomicUnity : Prop
  necessaryToProtectCommonMarketMobility : Prop
  necessaryToPromoteCrossBoundaryEconomicActivity : Prop
  necessaryToPromoteEqualOpportunityOrServiceAccess : Prop
  necessaryToProtectEnvironment : Prop
  aimedAtPreventingUnreasonableProvincialAction : Prop
  provincialInterestPrejudiced : Option ProvincialInterestType
  prejudiceAffectsAnotherProvinceOrCountry : Prop
  provincialActionImpairsNationalEconomicPolicy : Prop
  ncopDecisionReached : Prop
  ncopApprovalObtained : Prop
  lawReferredToNCOP : Prop
  ncopDecisionRejected : Prop
  ncopReasonsForwarded : Prop
  ncopReasonsForwardedToReferringAuthority : Prop
  daysSinceFirstNCOPSitting : Nat
  ncopReasonsIfRejectedForwardedWithinDays : Nat
  isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct : Prop
  courtMustResolveNecessityDispute : Prop
  courtGivesDueRegardToNCOPDecision : Prop

def LegislativeConflict.groundApplies
    (c : LegislativeConflict) : Prop :=
  match c.ground with
  | .provincialIndividualRegulationIneffective =>
      c.provincialIndividualRegulationIneffective
  | .nationalUniformityAndNormsFrameworksOrPoliciesRequired =>
      c.uniformityInstrument.isSome
  | .nationalSecurity => c.necessaryForNationalSecurity
  | .economicUnity => c.necessaryForEconomicUnity
  | .commonMarketMobility => c.necessaryToProtectCommonMarketMobility
  | .crossBoundaryEconomicActivity => c.necessaryToPromoteCrossBoundaryEconomicActivity
  | .equalOpportunityOrAccessToGovernmentServices =>
      c.necessaryToPromoteEqualOpportunityOrServiceAccess
  | .environmentalProtection => c.necessaryToProtectEnvironment
  | .unreasonableProvincialPrejudiceToOtherProvinceOrCountry =>
      c.provincialInterestPrejudiced.isSome
  | .impedesNationalEconomicPolicy => c.provincialActionImpairsNationalEconomicPolicy

/-- Section 146(6) concerns delegated legislation made under an Act of
Parliament or a provincial Act, not the primary Acts themselves. The NCOP
approval condition is therefore conditional on the instrument being
delegated legislation. -/
def LegislativeConflict.ncopApprovalCondition
    (c : LegislativeConflict) : Prop :=
  c.lawReferredToNCOP ∧
    (c.ncopApprovalObtained ∨
      (¬ c.ncopDecisionReached ∧ c.daysSinceFirstNCOPSitting ≥ 30))

def LegislativeConflict.subsection2GroundApplies
    (c : LegislativeConflict) : Prop :=
  c.schedule4FunctionalArea ∧
  c.nationalLegislationAppliesUniformly ∧
  c.groundApplies ∧
  (match c.ground with
   | .provincialIndividualRegulationIneffective
   | .nationalUniformityAndNormsFrameworksOrPoliciesRequired
   | .nationalSecurity
   | .economicUnity
   | .commonMarketMobility
   | .crossBoundaryEconomicActivity
   | .equalOpportunityOrAccessToGovernmentServices
   | .environmentalProtection => True
   | .unreasonableProvincialPrejudiceToOtherProvinceOrCountry
   | .impedesNationalEconomicPolicy => False)


/-- A subsection 2(b) ground in the parallel finite-ground model requires
one of the three enumerated uniformity instruments. -/
theorem section146_legislative_conflict_subsection2b_requires_enumerated_instrument
    (c : LegislativeConflict) (h : c.subsection2GroundApplies)
    (hGround : c.ground = .nationalUniformityAndNormsFrameworksOrPoliciesRequired) :
    c.uniformityInstrument.isSome := by
  have hInstrument := h.2.2.1
  simpa [LegislativeConflict.groundApplies, hGround] using hInstrument

def LegislativeConflict.subsection3GroundApplies
    (c : LegislativeConflict) : Prop :=
  c.schedule4FunctionalArea ∧
  c.aimedAtPreventingUnreasonableProvincialAction ∧
  ((c.ground = .unreasonableProvincialPrejudiceToOtherProvinceOrCountry ∧
      c.provincialInterestPrejudiced.isSome ∧
      c.prejudiceAffectsAnotherProvinceOrCountry) ∨
    (c.ground = .impedesNationalEconomicPolicy ∧
      c.provincialActionImpairsNationalEconomicPolicy))

theorem section146_3_legislative_conflict_requires_unreasonable_action_purpose
    (c : LegislativeConflict) (h : c.subsection3GroundApplies) :
    c.aimedAtPreventingUnreasonableProvincialAction := h.2.1

theorem section146_3_legislative_conflict_prejudice_must_affect_another_province_or_country
    (c : LegislativeConflict) (h : c.subsection3GroundApplies)
    (hNoPolicyImpairment : ¬ c.provincialActionImpairsNationalEconomicPolicy) :
    c.prejudiceAffectsAnotherProvinceOrCountry := by
  rcases h.2.2 with hPrejudice | hPolicy
  · exact hPrejudice.2.2
  · exact False.elim (hNoPolicyImpairment hPolicy.2)

theorem section146_3_legislative_conflict_requires_listed_provincial_harm
    (c : LegislativeConflict) (h : c.subsection3GroundApplies) :
    c.provincialInterestPrejudiced.isSome ∨
      c.provincialActionImpairsNationalEconomicPolicy := by
  rcases h.2.2 with hPrejudice | hPolicy
  · exact Or.inl hPrejudice.2.1
  · exact Or.inr hPolicy.2

def LegislativeConflict.nationalLawPrevails
    (c : LegislativeConflict) : Prop :=
  (c.subsection2GroundApplies ∨ c.subsection3GroundApplies) ∧
  (¬ c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct ∨
    c.ncopApprovalCondition)

def LegislativeConflict.rejectionReasonsTimely
    (c : LegislativeConflict) : Prop :=
  (c.lawReferredToNCOP ∧ c.ncopDecisionRejected) →
    c.ncopReasonsForwarded ∧
      c.ncopReasonsForwardedToReferringAuthority ∧
      c.ncopReasonsIfRejectedForwardedWithinDays ≤ 30

def LegislativeConflict.necessityDisputeProperlyConsidered
    (c : LegislativeConflict) : Prop :=
  c.courtMustResolveNecessityDispute →
    c.courtGivesDueRegardToNCOPDecision

/-- Section 146(5) is keyed to the absence of both subsection (2) and
subsection (3) substantive grounds. Section 146(6)'s NCOP approval condition
is a condition on national legislation that would otherwise prevail under
subsection (2) or (3); it does not impose an approval gate on provincial
legislation prevailing under subsection (5). -/
def LegislativeConflict.provincialLawPrevails
    (c : LegislativeConflict) : Prop :=
  c.schedule4FunctionalArea ∧
    ¬ c.subsection2GroundApplies ∧
    ¬ c.subsection3GroundApplies

theorem section146_provincial_precedence_depends_only_on_absence_of_subsection2_and3_grounds
    (c : LegislativeConflict) :
    c.provincialLawPrevails ↔
      (c.schedule4FunctionalArea ∧
        ¬ c.subsection2GroundApplies ∧
        ¬ c.subsection3GroundApplies) := by
  rfl

def LegislativeConflict.noPrecedenceEstablished
    (c : LegislativeConflict) : Prop :=
  c.schedule4FunctionalArea ∧
    (c.subsection2GroundApplies ∨ c.subsection3GroundApplies) ∧
    c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct ∧
    ¬ c.ncopApprovalCondition

theorem section146_delegated_national_law_without_ncop_approval_establishes_no_precedence
    (c : LegislativeConflict) (h : c.noPrecedenceEstablished) :
    ¬ c.nationalLawPrevails ∧ ¬ c.provincialLawPrevails := by
  constructor
  · intro hNational
    rcases hNational.2 with hNotActBased | hApproved
    · exact False.elim (hNotActBased h.2.2.1)
    · exact False.elim (h.2.2.2 hApproved)
  · intro hProvincial
    rcases h.2.1 with hSub2 | hSub3
    · exact hProvincial.2.1 hSub2
    · exact hProvincial.2.2 hSub3

theorem section146_6_act_based_law_precedence_requires_ncop_approval
    (c : LegislativeConflict)
    (h : c.nationalLawPrevails)
    (hActBased : c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct) :
    c.ncopApprovalCondition := by
  rcases h.2 with hNotActBased | hApproved
  · exact False.elim (hNotActBased hActBased)
  · exact hApproved

theorem section146_6_act_based_national_law_precedence_requires_ncop_approval
    (c : LegislativeConflict)
    (h : c.nationalLawPrevails)
    (hActBased : c.isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct) :
    c.ncopApprovalCondition :=
  section146_6_act_based_law_precedence_requires_ncop_approval
    c h hActBased

theorem section146_legislative_conflict_requires_schedule4_scope
    (c : LegislativeConflict)
    (h : c.nationalLawPrevails ∨ c.provincialLawPrevails) :
    c.schedule4FunctionalArea := by
  rcases h with hNational | hProvincial
  · rcases hNational with ⟨hGround, _⟩
    rcases hGround with hSubsection2 | hSubsection3
    · exact hSubsection2.1
    · exact hSubsection3.1
  · exact hProvincial.1

/-- Sections 148–150 close Chapter 6's conflict-resolution sequence:
unresolved conflict, temporary inoperability and conflict-avoiding
interpretation are conditional judicial rules. Section 149 is deliberately
neutral as to which level's legislation prevails. -/
structure ConflictResolutionPrinciples where
  disputeConcerningConflict : Prop
  disputeCannotBeResolvedByCourt : Prop
  nationalLawPrevailsWhenUnresolved : Prop
  courtHasDeterminedWhichLawPrevails : Prop
  otherLegislationInvalidated : Prop
  conflictRemains : Prop
  otherLegislationInoperative : Prop
  reasonableConflictAvoidingInterpretationAvailable : Prop
  courtChoosesConflictAvoidingInterpretation : Prop

def ConflictResolutionPrinciples.compliant
    (p : ConflictResolutionPrinciples) : Prop :=
  (p.disputeConcerningConflict ∧
    p.disputeCannotBeResolvedByCourt →
    p.nationalLawPrevailsWhenUnresolved) ∧
  (p.courtHasDeterminedWhichLawPrevails →
    ¬ p.otherLegislationInvalidated ∧
    (p.conflictRemains → p.otherLegislationInoperative)) ∧
  (p.otherLegislationInoperative →
    p.conflictRemains ∧ p.courtHasDeterminedWhichLawPrevails) ∧
  (p.reasonableConflictAvoidingInterpretationAvailable →
    p.courtChoosesConflictAvoidingInterpretation)

theorem section148_unresolved_conflict_gives_precedence_to_national_law
    (p : ConflictResolutionPrinciples) (h : p.compliant)
    (hConflictDispute : p.disputeConcerningConflict)
    (hUnresolved : p.disputeCannotBeResolvedByCourt) :
    p.nationalLawPrevailsWhenUnresolved :=
  h.1 ⟨hConflictDispute, hUnresolved⟩

/-- Section 148 does not create national precedence merely because some
unrelated dispute cannot be resolved by a court; the dispute must concern
a conflict between the relevant national and provincial laws or constitution. -/
def section148_unrelated_unresolvable_dispute :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := True
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := False
  otherLegislationInvalidated := False
  conflictRemains := False
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section148_unrelated_unresolvable_dispute_is_compliant :
    section148_unrelated_unresolvable_dispute.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section148_unrelated_unresolvable_dispute]

theorem section149_precedence_does_not_invalidate_other_legislation
    (p : ConflictResolutionPrinciples) (h : p.compliant)
    (hDecision : p.courtHasDeterminedWhichLawPrevails) :
    ¬ p.otherLegislationInvalidated := (h.2.1 hDecision).1

theorem section149_precedence_makes_other_legislation_inoperative_while_conflict_remains
    (p : ConflictResolutionPrinciples) (h : p.compliant)
    (hDecision : p.courtHasDeterminedWhichLawPrevails)
    (hConflict : p.conflictRemains) :
    p.otherLegislationInoperative :=
  (h.2.1 hDecision).2 hConflict

theorem section149_other_legislation_inoperative_only_while_conflict_remains
    (p : ConflictResolutionPrinciples) (h : p.compliant)
    (hInoperative : p.otherLegislationInoperative) :
    p.conflictRemains ∧ p.courtHasDeterminedWhichLawPrevails :=
  h.2.2.1 hInoperative

theorem section150_court_prefers_reasonable_conflict_avoiding_interpretation
    (p : ConflictResolutionPrinciples) (h : p.compliant)
    (hReasonable : p.reasonableConflictAvoidingInterpretationAvailable) :
    p.courtChoosesConflictAvoidingInterpretation := h.2.2.2 hReasonable

/-- A qualifying unresolved conflict dispute activates Section 148 national
law precedence. -/
def section148_unresolved_conflict_dispute :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := True
  disputeCannotBeResolvedByCourt := True
  nationalLawPrevailsWhenUnresolved := True
  courtHasDeterminedWhichLawPrevails := False
  otherLegislationInvalidated := False
  conflictRemains := False
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section148_unresolved_conflict_dispute_is_compliant :
    section148_unresolved_conflict_dispute.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section148_unresolved_conflict_dispute]

/-- A conflict dispute that the court can resolve does not activate the
Section 148 unresolved-dispute precedence rule. -/
def section148_conflict_dispute_resolvable :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := True
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := False
  otherLegislationInvalidated := False
  conflictRemains := False
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section148_conflict_dispute_resolvable_is_compliant :
    section148_conflict_dispute_resolvable.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section148_conflict_dispute_resolvable]

/-- A judicial precedence determination leaves the displaced legislation
valid but inoperative for as long as the conflict remains. -/
def section149_precedence_with_continuing_conflict :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := True
  otherLegislationInvalidated := False
  conflictRemains := True
  otherLegislationInoperative := True
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section149_precedence_with_continuing_conflict_is_compliant :
    section149_precedence_with_continuing_conflict.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section149_precedence_with_continuing_conflict]

/-- A precedence decision cannot invalidate the other legislation. -/
def section149_precedence_invalidates_other_legislation :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := True
  otherLegislationInvalidated := True
  conflictRemains := False
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section149_precedence_invalidates_other_legislation_is_invalid :
    ¬ section149_precedence_invalidates_other_legislation.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section149_precedence_invalidates_other_legislation]

/-- Inoperability cannot continue after the conflict has ceased. -/
def section149_inoperability_after_conflict_ends :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := True
  otherLegislationInvalidated := False
  conflictRemains := False
  otherLegislationInoperative := True
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section149_inoperability_after_conflict_ends_is_invalid :
    ¬ section149_inoperability_after_conflict_ends.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section149_inoperability_after_conflict_ends]

/-- If the conflict remains after a judicial precedence determination, the
other legislation must be inoperative. -/
def section149_conflict_remains_but_other_not_inoperative :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := True
  otherLegislationInvalidated := False
  conflictRemains := True
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section149_conflict_remains_but_other_not_inoperative_is_invalid :
    ¬ section149_conflict_remains_but_other_not_inoperative.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section149_conflict_remains_but_other_not_inoperative]

/-- If a reasonable conflict-avoiding interpretation is available, the
court must choose it. -/
def section150_reasonable_conflict_avoiding_interpretation :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := False
  otherLegislationInvalidated := False
  conflictRemains := False
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := True
  courtChoosesConflictAvoidingInterpretation := True

theorem section150_reasonable_conflict_avoiding_interpretation_is_compliant :
    section150_reasonable_conflict_avoiding_interpretation.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section150_reasonable_conflict_avoiding_interpretation]

/-- Section 150 does not require the court to choose a conflict-avoiding
interpretation when no reasonable such interpretation is available. -/
def section150_no_reasonable_conflict_avoiding_interpretation :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := False
  otherLegislationInvalidated := False
  conflictRemains := False
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := False
  courtChoosesConflictAvoidingInterpretation := False

theorem section150_no_reasonable_conflict_avoiding_interpretation_is_compliant :
    section150_no_reasonable_conflict_avoiding_interpretation.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section150_no_reasonable_conflict_avoiding_interpretation]

/-- A court cannot choose a conflict-producing interpretation where a
reasonable conflict-avoiding interpretation is available. -/
def section150_court_does_not_choose_reasonable_interpretation :
    ConflictResolutionPrinciples where
  disputeConcerningConflict := False
  disputeCannotBeResolvedByCourt := False
  nationalLawPrevailsWhenUnresolved := False
  courtHasDeterminedWhichLawPrevails := False
  otherLegislationInvalidated := False
  conflictRemains := False
  otherLegislationInoperative := False
  reasonableConflictAvoidingInterpretationAvailable := True
  courtChoosesConflictAvoidingInterpretation := False

theorem section150_court_does_not_choose_reasonable_interpretation_is_invalid :
    ¬ section150_court_does_not_choose_reasonable_interpretation.compliant := by
  simp [ConflictResolutionPrinciples.compliant,
    section150_court_does_not_choose_reasonable_interpretation]



/-- Section 147: separate priority rules for conflicts with provincial
constitutions and for Schedule 5 matters affected by section 44(2). -/
structure OtherNationalProvincialConflict where
  conflictWithProvincialConstitution : Prop
  constitutionSpecificallyRequiresOrEnvisagesNationalLegislation : Prop
  nationalInterventionUnderSection44_2 : Prop
  matterWithinSchedule4 : Prop
  matterWithinSchedule5 : Prop
  section146ConditionsSatisfied : Prop
  nationalLegislationPrevailsOverConstitution : Prop
  section146AppliedToProvincialConstitutionConflict : Prop
  section44_2NationalLawPrevailsOverSchedule5ProvincialLaw : Prop

def OtherNationalProvincialConflict.valid
    (c : OtherNationalProvincialConflict) : Prop :=
  (c.conflictWithProvincialConstitution ∧
    c.constitutionSpecificallyRequiresOrEnvisagesNationalLegislation →
    c.nationalLegislationPrevailsOverConstitution) ∧
  (c.conflictWithProvincialConstitution ∧
    c.nationalInterventionUnderSection44_2 →
    c.nationalLegislationPrevailsOverConstitution) ∧
  (c.conflictWithProvincialConstitution ∧ c.matterWithinSchedule4 →
    c.section146ConditionsSatisfied ∧
    c.section146AppliedToProvincialConstitutionConflict) ∧
  (c.matterWithinSchedule5 ∧ c.nationalInterventionUnderSection44_2 →
    c.section44_2NationalLawPrevailsOverSchedule5ProvincialLaw)

theorem section147_provincial_constitution_yields_to_required_national_law
    (c : OtherNationalProvincialConflict) (h : c.valid)
    (hConflict : c.conflictWithProvincialConstitution)
    (hRequired : c.constitutionSpecificallyRequiresOrEnvisagesNationalLegislation) :
    c.nationalLegislationPrevailsOverConstitution := h.1 ⟨hConflict, hRequired⟩

theorem section147_section44_2_intervention_yields_to_national_law
    (c : OtherNationalProvincialConflict) (h : c.valid)
    (hConflict : c.conflictWithProvincialConstitution)
    (hIntervention : c.nationalInterventionUnderSection44_2) :
    c.nationalLegislationPrevailsOverConstitution := h.2.1 ⟨hConflict, hIntervention⟩

theorem section147_schedule4_constitutional_conflict_requires_section146_conditions
    (c : OtherNationalProvincialConflict) (h : c.valid)
    (hConflict : c.conflictWithProvincialConstitution)
    (hSchedule4 : c.matterWithinSchedule4) :
    c.section146ConditionsSatisfied :=
  (h.2.2.1 ⟨hConflict, hSchedule4⟩).1

theorem section147_schedule4_constitutional_conflict_applies_section146
    (c : OtherNationalProvincialConflict) (h : c.valid)
    (hConflict : c.conflictWithProvincialConstitution)
    (hSchedule4 : c.matterWithinSchedule4) :
    c.section146AppliedToProvincialConstitutionConflict :=
  (h.2.2.1 ⟨hConflict, hSchedule4⟩).2

/-- A Schedule 4 conflict with a provincial constitution cannot be marked
as an application of section 146 while its conditions are declared
unsatisfied. -/
def section147_schedule4_conflict_without_section146_conditions :
    OtherNationalProvincialConflict where
  conflictWithProvincialConstitution := True
  constitutionSpecificallyRequiresOrEnvisagesNationalLegislation := False
  nationalInterventionUnderSection44_2 := False
  matterWithinSchedule4 := True
  matterWithinSchedule5 := False
  section146ConditionsSatisfied := False
  nationalLegislationPrevailsOverConstitution := False
  section146AppliedToProvincialConstitutionConflict := False
  section44_2NationalLawPrevailsOverSchedule5ProvincialLaw := False

theorem section147_schedule4_conflict_without_section146_conditions_is_invalid :
    ¬ section147_schedule4_conflict_without_section146_conditions.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_schedule4_conflict_without_section146_conditions]

theorem section147_section44_2_schedule5_conflict_yields_to_national_law
    (c : OtherNationalProvincialConflict) (h : c.valid)
    (hSchedule5 : c.matterWithinSchedule5)
    (hIntervention : c.nationalInterventionUnderSection44_2) :
    c.section44_2NationalLawPrevailsOverSchedule5ProvincialLaw :=
  h.2.2.2 ⟨hSchedule5, hIntervention⟩

/-- A neutral baseline keeps the four Section 147 priority routes independent. -/
def section147_conflict_base : OtherNationalProvincialConflict where
  conflictWithProvincialConstitution := False
  constitutionSpecificallyRequiresOrEnvisagesNationalLegislation := False
  nationalInterventionUnderSection44_2 := False
  matterWithinSchedule4 := False
  matterWithinSchedule5 := False
  section146ConditionsSatisfied := False
  nationalLegislationPrevailsOverConstitution := False
  section146AppliedToProvincialConstitutionConflict := False
  section44_2NationalLawPrevailsOverSchedule5ProvincialLaw := False

/-- National legislation prevails over the affected provincial-constitution
provision where the Constitution specifically requires or envisages it. -/
def section147_required_national_legislation_prevails :
    OtherNationalProvincialConflict :=
  { section147_conflict_base with
    conflictWithProvincialConstitution := True
    constitutionSpecificallyRequiresOrEnvisagesNationalLegislation := True
    nationalLegislationPrevailsOverConstitution := True }

theorem section147_required_national_legislation_prevails_is_valid :
    section147_required_national_legislation_prevails.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_required_national_legislation_prevails,
    section147_conflict_base]

/-- Section 44(2) intervention is a separate basis for national legislation
to prevail over a conflicting provincial-constitution provision. -/
def section147_section44_2_intervention_prevails :
    OtherNationalProvincialConflict :=
  { section147_conflict_base with
    conflictWithProvincialConstitution := True
    nationalInterventionUnderSection44_2 := True
    nationalLegislationPrevailsOverConstitution := True }

theorem section147_section44_2_intervention_prevails_is_valid :
    section147_section44_2_intervention_prevails.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_section44_2_intervention_prevails,
    section147_conflict_base]

/-- A Schedule 4 conflict with a provincial constitution must satisfy and
apply the Section 146 test. -/
def section147_schedule4_conflict_with_section146_satisfied :
    OtherNationalProvincialConflict :=
  { section147_conflict_base with
    conflictWithProvincialConstitution := True
    matterWithinSchedule4 := True
    section146ConditionsSatisfied := True
    section146AppliedToProvincialConstitutionConflict := True }

theorem section147_schedule4_conflict_with_section146_satisfied_is_valid :
    section147_schedule4_conflict_with_section146_satisfied.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_schedule4_conflict_with_section146_satisfied,
    section147_conflict_base]

/-- Section 44(2) national legislation prevails over provincial legislation
in a Schedule 5 functional area. -/
def section147_section44_2_schedule5_conflict_prevails :
    OtherNationalProvincialConflict :=
  { section147_conflict_base with
    nationalInterventionUnderSection44_2 := True
    matterWithinSchedule5 := True
    section44_2NationalLawPrevailsOverSchedule5ProvincialLaw := True }

theorem section147_section44_2_schedule5_conflict_prevails_is_valid :
    section147_section44_2_schedule5_conflict_prevails.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_section44_2_schedule5_conflict_prevails,
    section147_conflict_base]

/-- Schedule 5 status alone does not activate the Section 147(2) priority;
the national measure must be enacted under section 44(2). -/
def section147_schedule5_conflict_without_section44_2 :
    OtherNationalProvincialConflict :=
  { section147_conflict_base with
    matterWithinSchedule5 := True
    section44_2NationalLawPrevailsOverSchedule5ProvincialLaw := False }

theorem section147_schedule5_conflict_without_section44_2_is_valid :
    section147_schedule5_conflict_without_section44_2.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_schedule5_conflict_without_section44_2,
    section147_conflict_base]

/-- A constitutionally required national measure cannot be denied priority
in a conflict with a provincial constitution. -/
def section147_required_national_legislation_denied_priority :
    OtherNationalProvincialConflict :=
  { section147_required_national_legislation_prevails with
    nationalLegislationPrevailsOverConstitution := False }

theorem section147_required_national_legislation_denied_priority_is_invalid :
    ¬ section147_required_national_legislation_denied_priority.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_required_national_legislation_denied_priority,
    section147_required_national_legislation_prevails,
    section147_conflict_base]

/-- A Schedule 4 conflict must not be treated as Section 146-compliant
unless the section 146 conditions are satisfied and the test is applied. -/
def section147_schedule4_section146_not_applied :
    OtherNationalProvincialConflict :=
  { section147_schedule4_conflict_with_section146_satisfied with
    section146AppliedToProvincialConstitutionConflict := False }

theorem section147_schedule4_section146_not_applied_is_invalid :
    ¬ section147_schedule4_section146_not_applied.valid := by
  simp [OtherNationalProvincialConflict.valid,
    section147_schedule4_section146_not_applied,
    section147_schedule4_conflict_with_section146_satisfied,
    section147_conflict_base]


/-! ## Provincial legislature procedure and safeguards (sections 106–124) -/


/-- Section 103(2): provincial geographical areas are the sum of the
areas indicated on the maps identified by the Notice listed in Schedule 1A.
The map corpus is a source dependency, not reconstructed geometry. -/
structure ProvincialGeographicalArea where
  areaComprisesSumOfSchedule1ANoticeMapAreas : Prop

def ProvincialGeographicalArea.valid
    (a : ProvincialGeographicalArea) : Prop :=
  a.areaComprisesSumOfSchedule1ANoticeMapAreas

/-- Section 103(3)(a): when a constitutional amendment re-determines a
province's geographical area, an Act of Parliament may provide measures
regulating the legal, practical and other consequences within a reasonable
time. The permissive legislative power is not converted into a duty to
enact such an Act. -/
structure ProvincialBoundaryRedetermination where
  geographicalAreaRedeterminedByConstitutionalAmendment : Prop
  actProvidesForConsequenceMeasures : Prop
  measuresRegulateLegalConsequences : Prop
  measuresRegulatePracticalConsequences : Prop
  measuresRegulateOtherConsequences : Prop
  measuresRegulateConsequencesWithinReasonableTime : Prop
  implementingActEnacted : Prop
  implementingActImplemented : Prop
  implementingActEnactedBeforeAmendmentTakesEffect : Prop
  implementingActImplementedBeforeAmendmentTakesEffect : Prop
  amendmentHasTakenEffect : Prop
  transferInTermsOfImplementingAct : Prop
  transfersProvincialFunctions : Prop
  transfersProvincialAssets : Prop
  transfersProvincialRights : Prop
  transfersProvincialObligations : Prop
  transfersProvincialDuties : Prop
  transfersProvincialLiabilities : Prop

def ProvincialBoundaryRedetermination.hasTransfer
    (r : ProvincialBoundaryRedetermination) : Prop :=
  r.transfersProvincialFunctions ∨ r.transfersProvincialAssets ∨
  r.transfersProvincialRights ∨ r.transfersProvincialObligations ∨
  r.transfersProvincialDuties ∨ r.transfersProvincialLiabilities

def ProvincialBoundaryRedetermination.valid
    (r : ProvincialBoundaryRedetermination) : Prop :=
  (r.geographicalAreaRedeterminedByConstitutionalAmendment →
    (r.actProvidesForConsequenceMeasures →
      (r.measuresRegulateLegalConsequences ∧
       r.measuresRegulatePracticalConsequences ∧
       r.measuresRegulateOtherConsequences ∧
       r.measuresRegulateConsequencesWithinReasonableTime))) ∧
  (r.implementingActEnactedBeforeAmendmentTakesEffect →
    (r.geographicalAreaRedeterminedByConstitutionalAmendment ∧
      r.actProvidesForConsequenceMeasures ∧ r.implementingActEnacted)) ∧
  (r.implementingActImplementedBeforeAmendmentTakesEffect →
    (r.geographicalAreaRedeterminedByConstitutionalAmendment ∧
      r.actProvidesForConsequenceMeasures ∧
      r.implementingActEnactedBeforeAmendmentTakesEffect ∧
      r.implementingActEnacted ∧ r.implementingActImplemented)) ∧
  (r.hasTransfer →
    (r.geographicalAreaRedeterminedByConstitutionalAmendment ∧
      r.actProvidesForConsequenceMeasures ∧
      r.implementingActEnacted ∧ r.implementingActImplemented ∧
      r.transferInTermsOfImplementingAct ∧
      r.amendmentHasTakenEffect))

theorem section103_nine_constitutional_provinces :
    provinces.length = 9 := by rfl

theorem section103_geographical_area_uses_schedule1a_maps
    (a : ProvincialGeographicalArea) (h : a.valid) :
    a.areaComprisesSumOfSchedule1ANoticeMapAreas := h

theorem section103_consequence_measures_preserve_all_express_categories
    (r : ProvincialBoundaryRedetermination)
    (h : r.valid)
    (hRedetermined : r.geographicalAreaRedeterminedByConstitutionalAmendment)
    (hAct : r.actProvidesForConsequenceMeasures) :
    r.measuresRegulateLegalConsequences ∧
    r.measuresRegulatePracticalConsequences ∧
    r.measuresRegulateOtherConsequences ∧
    r.measuresRegulateConsequencesWithinReasonableTime :=
  (h.1 hRedetermined) hAct

theorem section103_transfer_waits_for_amendment
    (r : ProvincialBoundaryRedetermination)
    (h : r.valid)
    (hTransfer : r.hasTransfer) :
    r.geographicalAreaRedeterminedByConstitutionalAmendment ∧
      r.actProvidesForConsequenceMeasures ∧
      r.implementingActEnacted ∧ r.implementingActImplemented ∧
      r.transferInTermsOfImplementingAct ∧
      r.amendmentHasTakenEffect :=
  h.2.2.2 hTransfer

/-- Section 103(3)(b): the implementing Act may be enacted and implemented
before the constitutional amendment takes effect, provided that no
provincial assets, functions, rights, obligations, duties or liabilities
are transferred until the amendment is effective. -/
def section103_advance_implementing_act_before_amendment :
    ProvincialBoundaryRedetermination where
  geographicalAreaRedeterminedByConstitutionalAmendment := True
  actProvidesForConsequenceMeasures := True
  measuresRegulateLegalConsequences := True
  measuresRegulatePracticalConsequences := True
  measuresRegulateOtherConsequences := True
  measuresRegulateConsequencesWithinReasonableTime := True
  implementingActEnacted := True
  implementingActImplemented := True
  implementingActEnactedBeforeAmendmentTakesEffect := True
  implementingActImplementedBeforeAmendmentTakesEffect := True
  amendmentHasTakenEffect := False
  transferInTermsOfImplementingAct := False
  transfersProvincialFunctions := False
  transfersProvincialAssets := False
  transfersProvincialRights := False
  transfersProvincialObligations := False
  transfersProvincialDuties := False
  transfersProvincialLiabilities := False

theorem section103_advance_implementing_act_is_permitted :
    section103_advance_implementing_act_before_amendment.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_advance_implementing_act_before_amendment]

/-- Countermodel: a transfer of provincial functions before the
constitutional amendment takes effect is invalid, even if made under the
implementing Act. -/
def section103_transfer_before_amendment_effect :
    ProvincialBoundaryRedetermination where
  geographicalAreaRedeterminedByConstitutionalAmendment := True
  actProvidesForConsequenceMeasures := True
  measuresRegulateLegalConsequences := True
  measuresRegulatePracticalConsequences := True
  measuresRegulateOtherConsequences := True
  measuresRegulateConsequencesWithinReasonableTime := True
  implementingActEnacted := True
  implementingActImplemented := True
  implementingActEnactedBeforeAmendmentTakesEffect := True
  implementingActImplementedBeforeAmendmentTakesEffect := True
  amendmentHasTakenEffect := False
  transferInTermsOfImplementingAct := True
  transfersProvincialFunctions := True
  transfersProvincialAssets := False
  transfersProvincialRights := False
  transfersProvincialObligations := False
  transfersProvincialDuties := False
  transfersProvincialLiabilities := False

theorem section103_transfer_before_amendment_effect_is_invalid :
    ¬ section103_transfer_before_amendment_effect.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_transfer_before_amendment_effect]

/-- Countermodel: provincial transfers must be made in terms of the
implementing Act, not merely after the constitutional amendment takes
effect. -/
def section103_transfer_outside_implementing_act :
    ProvincialBoundaryRedetermination where
  geographicalAreaRedeterminedByConstitutionalAmendment := True
  actProvidesForConsequenceMeasures := True
  measuresRegulateLegalConsequences := True
  measuresRegulatePracticalConsequences := True
  measuresRegulateOtherConsequences := True
  measuresRegulateConsequencesWithinReasonableTime := True
  implementingActEnacted := True
  implementingActImplemented := True
  implementingActEnactedBeforeAmendmentTakesEffect := False
  implementingActImplementedBeforeAmendmentTakesEffect := False
  amendmentHasTakenEffect := True
  transferInTermsOfImplementingAct := False
  transfersProvincialFunctions := True
  transfersProvincialAssets := False
  transfersProvincialRights := False
  transfersProvincialObligations := False
  transfersProvincialDuties := False
  transfersProvincialLiabilities := False

theorem section103_transfer_outside_implementing_act_is_invalid :
    ¬ section103_transfer_outside_implementing_act.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_transfer_outside_implementing_act]

theorem section103_provinces_are_distinct : provinces.Nodup := by
  decide

theorem section103_provinces_match_constitutional_order :
    provinces =
      [ .easternCape, .freeState, .gauteng, .kwaZuluNatal, .limpopo
      , .mpumalanga, .northernCape, .northWest, .westernCape ] := by
  rfl

/-- The measures Act power is permissive; redetermination alone does not
compel Parliament to enact an Act. -/
def section103_no_consequence_measures_act :
    ProvincialBoundaryRedetermination where
  geographicalAreaRedeterminedByConstitutionalAmendment := True
  actProvidesForConsequenceMeasures := False
  measuresRegulateLegalConsequences := False
  measuresRegulatePracticalConsequences := False
  measuresRegulateOtherConsequences := False
  measuresRegulateConsequencesWithinReasonableTime := False
  implementingActEnacted := False
  implementingActImplemented := False
  implementingActEnactedBeforeAmendmentTakesEffect := False
  implementingActImplementedBeforeAmendmentTakesEffect := False
  amendmentHasTakenEffect := True
  transferInTermsOfImplementingAct := False
  transfersProvincialFunctions := False
  transfersProvincialAssets := False
  transfersProvincialRights := False
  transfersProvincialObligations := False
  transfersProvincialDuties := False
  transfersProvincialLiabilities := False

theorem section103_no_consequence_measures_act_is_permitted :
    section103_no_consequence_measures_act.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_no_consequence_measures_act]

def section103_all_transfers_after_amendment :
    ProvincialBoundaryRedetermination where
  geographicalAreaRedeterminedByConstitutionalAmendment := True
  actProvidesForConsequenceMeasures := True
  measuresRegulateLegalConsequences := True
  measuresRegulatePracticalConsequences := True
  measuresRegulateOtherConsequences := True
  measuresRegulateConsequencesWithinReasonableTime := True
  implementingActEnacted := True
  implementingActImplemented := True
  implementingActEnactedBeforeAmendmentTakesEffect := False
  implementingActImplementedBeforeAmendmentTakesEffect := False
  amendmentHasTakenEffect := True
  transferInTermsOfImplementingAct := True
  transfersProvincialFunctions := True
  transfersProvincialAssets := True
  transfersProvincialRights := True
  transfersProvincialObligations := True
  transfersProvincialDuties := True
  transfersProvincialLiabilities := True

theorem section103_all_transfers_after_amendment_are_valid :
    section103_all_transfers_after_amendment.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_all_transfers_after_amendment]

def section103_transfer_without_enacted_act :
    ProvincialBoundaryRedetermination :=
  { section103_all_transfers_after_amendment with implementingActEnacted := False }

theorem section103_transfer_without_enacted_act_is_invalid :
    ¬ section103_transfer_without_enacted_act.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_transfer_without_enacted_act,
    section103_all_transfers_after_amendment]

def section103_transfer_without_implemented_act :
    ProvincialBoundaryRedetermination :=
  { section103_all_transfers_after_amendment with implementingActImplemented := False }

theorem section103_transfer_without_implemented_act_is_invalid :
    ¬ section103_transfer_without_implemented_act.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_transfer_without_implemented_act,
    section103_all_transfers_after_amendment]

def section103_transfer_without_redetermination :
    ProvincialBoundaryRedetermination :=
  { section103_all_transfers_after_amendment with geographicalAreaRedeterminedByConstitutionalAmendment := False }

theorem section103_transfer_without_redetermination_is_invalid :
    ¬ section103_transfer_without_redetermination.valid := by
  simp [ProvincialBoundaryRedetermination.valid,
    ProvincialBoundaryRedetermination.hasTransfer,
    section103_transfer_without_redetermination,
    section103_all_transfers_after_amendment]

/-- The Twelfth Amendment had split commencement. Section 103(3), including
the advance enactment/implementation authority in paragraph (b), took effect
on publication; the substituted provincial list, map-based areas and the
remainder of the Act commenced on 1 March 2006. Dates use YYYYMMDD. -/
structure TwelfthAmendmentCommencement where
  section103Subsections1And2EffectiveDate : Nat
  section103Subsection3EffectiveDate : Nat
  remainderOfActEffectiveDate : Nat

def TwelfthAmendmentCommencement.valid
    (c : TwelfthAmendmentCommencement) : Prop :=
  c.section103Subsections1And2EffectiveDate = 20060301 ∧
  c.section103Subsection3EffectiveDate = 20051223 ∧
  c.remainderOfActEffectiveDate = 20060301

theorem twelfth_amendment_preserves_split_commencement
    (c : TwelfthAmendmentCommencement) (h : c.valid) :
    c.section103Subsections1And2EffectiveDate = 20060301 ∧
    c.section103Subsection3EffectiveDate = 20051223 ∧
    c.remainderOfActEffectiveDate = 20060301 := h

/--
A source-faithful refinement of the criminal disqualification in
Constitution section 106(1)(e). The numeric sentence length is kept explicit
so that the strict "more than 12 months" boundary is machine-checkable.
The appeal-finality gate models the rule that a person is not regarded as
having been sentenced until an appeal is determined or the appeal period
expires. The five-year tail begins only after completion of the sentence.
-/
structure Section106CriminalRecord where
  convictionAfterSectionTookEffect : Prop
  sentenceMonths : Nat
  sentenceHasOptionOfFine : Prop
  conductIsDomesticOrEquivalentForeign : Prop
  appealDeterminedOrTimeExpired : Prop
  sentenceCompleted : Prop
  yearsSinceSentenceCompleted : Nat

def Section106CriminalRecord.disqualified
    (r : Section106CriminalRecord) : Prop :=
  r.convictionAfterSectionTookEffect ∧
  r.sentenceMonths > 12 ∧
  ¬ r.sentenceHasOptionOfFine ∧
  r.conductIsDomesticOrEquivalentForeign ∧
  r.appealDeterminedOrTimeExpired ∧
  ¬ (r.sentenceCompleted ∧ r.yearsSinceSentenceCompleted ≥ 5)

def section106_criminal_record_base : Section106CriminalRecord where
  convictionAfterSectionTookEffect := True
  sentenceMonths := 13
  sentenceHasOptionOfFine := False
  conductIsDomesticOrEquivalentForeign := True
  appealDeterminedOrTimeExpired := True
  sentenceCompleted := True
  yearsSinceSentenceCompleted := 4

theorem section106_thirteen_month_sentence_is_within_disqualification :
    section106_criminal_record_base.disqualified := by
  simp [Section106CriminalRecord.disqualified, section106_criminal_record_base]

def section106_exactly_twelve_months : Section106CriminalRecord :=
  { section106_criminal_record_base with sentenceMonths := 12 }

theorem section106_twelve_month_sentence_is_not_more_than_twelve :
    ¬ section106_exactly_twelve_months.disqualified := by
  simp [Section106CriminalRecord.disqualified, section106_exactly_twelve_months, section106_criminal_record_base]

def section106_appeal_pending : Section106CriminalRecord :=
  { section106_criminal_record_base with
    appealDeterminedOrTimeExpired := False }

theorem section106_pending_appeal_precludes_sentence_disqualification :
    ¬ section106_appeal_pending.disqualified := by
  simp [Section106CriminalRecord.disqualified, section106_appeal_pending, section106_criminal_record_base]

def section106_fine_option_available : Section106CriminalRecord :=
  { section106_criminal_record_base with sentenceHasOptionOfFine := True }

theorem section106_fine_option_precludes_sentence_disqualification :
    ¬ section106_fine_option_available.disqualified := by
  simp [Section106CriminalRecord.disqualified, section106_fine_option_available, section106_criminal_record_base]

def section106_disqualification_ends_at_five_years :
    Section106CriminalRecord :=
  { section106_criminal_record_base with yearsSinceSentenceCompleted := 5 }

theorem section106_five_year_boundary_ends_disqualification :
    ¬ section106_disqualification_ends_at_five_years.disqualified := by
  simp [Section106CriminalRecord.disqualified, section106_disqualification_ends_at_five_years, section106_criminal_record_base]

/-- Section 106(1): eligibility begins with citizenship and qualification
to vote for the National Assembly (not qualification to be an Assembly
member). Each exclusion is represented separately, including both limbs of
the paid-state-service trigger, its two exceptions, the three incompatible
memberships, and the temporal and procedural elements of the criminal
disqualification. -/
structure ProvincialLegislatureMembership where
  citizenAndQualifiedToVoteForNationalAssembly : Prop
  appointedByState : Prop
  inServiceOfState : Prop
  remuneratedForStateAppointmentOrService : Prop
  premierOrExecutiveCouncilMember : Prop
  compatibleOfficeFunctions : Prop
  compatibleOfficeDeclaredByNationalLegislation : Prop
  nationalAssemblyMember : Prop
  permanentNCOPDelegate : Prop
  municipalCouncillor : Prop
  unrehabilitatedInsolvent : Prop
  declaredOfUnsoundMindByCourtOfRepublic : Prop
  convictedAfterSectionTookEffect : Prop
  sentenceExceeds12Months : Prop
  sentenceWithoutOptionOfFine : Prop
  offenceCommittedInRepublicOrEquivalentForeignConduct : Prop
  appealOrAppealPeriodConcluded : Prop
  sentenceCompleted : Prop
  yearsSinceSentenceCompleted : Nat
  candidateSatisfiesNationalLegislativeLimitsAndConditions : Prop
  ceasesToBeEligible : Prop
  absentWithoutPermission : Prop
  legislatureRulesPrescribeLossForAbsence : Prop
  ceasesMembershipOfNominatingParty : Prop
  membershipLost : Prop
  vacancyExists : Prop
  vacancyFilledUnderNationalLegislation : Prop

/-- The detailed numeric criminal-record model is not a parallel,
disconnected predicate: this projection maps the existing membership model
onto it exactly. A Boolean "more than 12 months" input is represented by the
least satisfying integer (13) or the greatest non-satisfying integer (12),
which preserves the strict constitutional boundary. -/
noncomputable def ProvincialLegislatureMembership.criminalRecord
    (m : ProvincialLegislatureMembership) : Section106CriminalRecord := by
  classical
  exact
    { convictionAfterSectionTookEffect := m.convictedAfterSectionTookEffect
      sentenceMonths := if m.sentenceExceeds12Months then 13 else 12
      sentenceHasOptionOfFine := ¬ m.sentenceWithoutOptionOfFine
      conductIsDomesticOrEquivalentForeign :=
        m.offenceCommittedInRepublicOrEquivalentForeignConduct
      appealDeterminedOrTimeExpired := m.appealOrAppealPeriodConcluded
      sentenceCompleted := m.sentenceCompleted
      yearsSinceSentenceCompleted := m.yearsSinceSentenceCompleted }

/-- Integrated eligibility consumes the numeric criminal-record rule directly;
there is one canonical predicate, not two separately maintained formulas. -/
def ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply
    (m : ProvincialLegislatureMembership) : Prop :=
  ¬ m.criminalRecord.disqualified

theorem section106_numeric_criminal_model_refines_integrated_eligibility
    (m : ProvincialLegislatureMembership) :
    m.criminalDisqualificationDoesNotApply ↔
      ¬ m.criminalRecord.disqualified := by
  rfl

def ProvincialLegislatureMembership.eligible
    (m : ProvincialLegislatureMembership) : Prop :=
  m.citizenAndQualifiedToVoteForNationalAssembly ∧
  (¬ ((m.appointedByState ∨ m.inServiceOfState) ∧
       m.remuneratedForStateAppointmentOrService) ∨
    m.premierOrExecutiveCouncilMember ∨
    (m.compatibleOfficeFunctions ∧
     m.compatibleOfficeDeclaredByNationalLegislation)) ∧
  ¬ (m.nationalAssemblyMember ∨ m.permanentNCOPDelegate ∨
      m.municipalCouncillor) ∧
  ¬ m.unrehabilitatedInsolvent ∧
  ¬ m.declaredOfUnsoundMindByCourtOfRepublic ∧
  m.criminalDisqualificationDoesNotApply

/-- Section 106(2): the candidacy exception applies to the exclusions in
subsection (1)(a) and (b), not to the insolvency, court-declaration or
criminal exclusions in (1)(c)–(e). Any national-legislation limits or
conditions remain operative. -/
def ProvincialLegislatureMembership.mayStandAsCandidate
    (m : ProvincialLegislatureMembership) : Prop :=
  m.eligible ∨
    (m.citizenAndQualifiedToVoteForNationalAssembly ∧
     ¬ m.unrehabilitatedInsolvent ∧
     ¬ m.declaredOfUnsoundMindByCourtOfRepublic ∧
     m.criminalDisqualificationDoesNotApply ∧
     m.candidateSatisfiesNationalLegislativeLimitsAndConditions)

def ProvincialLegislatureMembership.lossGrounds
    (m : ProvincialLegislatureMembership) : Prop :=
  m.ceasesToBeEligible ∨
  (m.absentWithoutPermission ∧
   m.legislatureRulesPrescribeLossForAbsence) ∨
  m.ceasesMembershipOfNominatingParty

/-- The listed subsection (3) grounds entail loss of membership. The
absence ground is conditional on the legislature's rules and orders
prescribing loss for the relevant circumstances. -/
def ProvincialLegislatureMembership.lossRuleValid
    (m : ProvincialLegislatureMembership) : Prop :=
  m.membershipLost ↔ m.lossGrounds

/-- Section 106(4): a vacancy, when it exists, must be filled under national
legislation. The model does not invent the statutory filling mechanism. -/
def ProvincialLegislatureMembership.vacancyRuleValid
    (m : ProvincialLegislatureMembership) : Prop :=
  m.vacancyExists → m.vacancyFilledUnderNationalLegislation

theorem section106_eligibility_requires_national_assembly_voter_qualification
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    m.citizenAndQualifiedToVoteForNationalAssembly := h.1

theorem section106_paid_state_service_requires_an_express_exception
    (m : ProvincialLegislatureMembership)
    (h : m.eligible)
    (hPaid : (m.appointedByState ∨ m.inServiceOfState) ∧
      m.remuneratedForStateAppointmentOrService) :
    m.premierOrExecutiveCouncilMember ∨
      (m.compatibleOfficeFunctions ∧
       m.compatibleOfficeDeclaredByNationalLegislation) := by
  rcases h.2.1 with hNoPaid | hException
  · exact (hNoPaid hPaid).elim
  · exact hException

theorem section106_incompatible_legislative_memberships_are_excluded
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    ¬ (m.nationalAssemblyMember ∨ m.permanentNCOPDelegate ∨
        m.municipalCouncillor) := h.2.2.1

theorem section106_unrehabilitated_insolvency_is_disqualifying
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    ¬ m.unrehabilitatedInsolvent := h.2.2.2.1

theorem section106_court_declaration_is_disqualifying
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    ¬ m.declaredOfUnsoundMindByCourtOfRepublic := h.2.2.2.2.1

theorem section106_criminal_disqualification_preserves_appeal_and_five_year_rule
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    m.criminalDisqualificationDoesNotApply := h.2.2.2.2.2

theorem section106_candidate_exception_remains_subject_to_national_conditions
    (m : ProvincialLegislatureMembership)
    (h : m.mayStandAsCandidate)
    (hNotEligible : ¬ m.eligible) :
    m.candidateSatisfiesNationalLegislativeLimitsAndConditions := by
  rcases h with hEligible | hException
  · exact (hNotEligible hEligible).elim
  · exact hException.2.2.2.2

theorem section106_enumerated_membership_loss_grounds_are_sufficient
    (m : ProvincialLegislatureMembership)
    (h : m.lossRuleValid)
    (hGround : m.lossGrounds) :
    m.membershipLost := h.mpr hGround

/-- Section 106(3) is exhaustive: membership may not be terminated
without one of the three constitutionally listed grounds. -/
theorem section106_membership_loss_requires_listed_ground
    (m : ProvincialLegislatureMembership)
    (h : m.lossRuleValid)
    (hLost : m.membershipLost) :
    m.lossGrounds := h.mp hLost

/-- Countermodel: a legislature cannot terminate membership when the
member remains eligible, has no disqualifying absence, and remains a member
of the nominating party. -/
def section106_membership_lost_without_listed_ground :
    ProvincialLegislatureMembership where
  citizenAndQualifiedToVoteForNationalAssembly := True
  appointedByState := False
  inServiceOfState := False
  remuneratedForStateAppointmentOrService := False
  premierOrExecutiveCouncilMember := False
  compatibleOfficeFunctions := False
  compatibleOfficeDeclaredByNationalLegislation := False
  nationalAssemblyMember := False
  permanentNCOPDelegate := False
  municipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  sentenceExceeds12Months := False
  sentenceWithoutOptionOfFine := False
  offenceCommittedInRepublicOrEquivalentForeignConduct := False
  appealOrAppealPeriodConcluded := False
  sentenceCompleted := False
  yearsSinceSentenceCompleted := 0
  candidateSatisfiesNationalLegislativeLimitsAndConditions := True
  ceasesToBeEligible := False
  absentWithoutPermission := False
  legislatureRulesPrescribeLossForAbsence := False
  ceasesMembershipOfNominatingParty := False
  membershipLost := True
  vacancyExists := False
  vacancyFilledUnderNationalLegislation := False

theorem section106_membership_loss_without_ground_is_invalid :
    ¬ section106_membership_lost_without_listed_ground.lossRuleValid := by
  simp [ProvincialLegislatureMembership.lossRuleValid,
    ProvincialLegislatureMembership.lossGrounds,
    section106_membership_lost_without_listed_ground]

theorem section106_absence_loss_requires_legislative_rule
    (m : ProvincialLegislatureMembership)
    (h : m.lossGrounds)
    (hNotCeasedEligibility : ¬ m.ceasesToBeEligible)
    (hParty : ¬ m.ceasesMembershipOfNominatingParty) :
    m.legislatureRulesPrescribeLossForAbsence := by
  rcases h with hEligibility | hAbsence | hPartyLoss
  · exact (hNotCeasedEligibility hEligibility).elim
  · exact hAbsence.2
  · exact (hParty hPartyLoss).elim

theorem section106_vacancy_must_be_filled_under_national_legislation
    (m : ProvincialLegislatureMembership)
    (h : m.vacancyRuleValid)
    (hVacancy : m.vacancyExists) :
    m.vacancyFilledUnderNationalLegislation := h hVacancy

/-- A compliant witness for the ordinary eligibility route: the person
is a qualified citizen and none of the listed disqualifying statuses applies. -/
def section106_ordinary_eligible_witness :
    ProvincialLegislatureMembership where
  citizenAndQualifiedToVoteForNationalAssembly := True
  appointedByState := False
  inServiceOfState := False
  remuneratedForStateAppointmentOrService := False
  premierOrExecutiveCouncilMember := False
  compatibleOfficeFunctions := False
  compatibleOfficeDeclaredByNationalLegislation := False
  nationalAssemblyMember := False
  permanentNCOPDelegate := False
  municipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  sentenceExceeds12Months := False
  sentenceWithoutOptionOfFine := False
  offenceCommittedInRepublicOrEquivalentForeignConduct := False
  appealOrAppealPeriodConcluded := False
  sentenceCompleted := False
  yearsSinceSentenceCompleted := 0
  candidateSatisfiesNationalLegislativeLimitsAndConditions := True
  ceasesToBeEligible := False
  absentWithoutPermission := False
  legislatureRulesPrescribeLossForAbsence := False
  ceasesMembershipOfNominatingParty := False
  membershipLost := False
  vacancyExists := False
  vacancyFilledUnderNationalLegislation := True

theorem section106_ordinary_eligible_witness_is_eligible :
    section106_ordinary_eligible_witness.eligible := by
  simp [ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_ordinary_eligible_witness]

/-- Countermodel: paid State employment without either constitutional
exception disqualifies an otherwise qualified citizen. -/
def section106_paid_state_service_without_exception :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    appointedByState := True
    remuneratedForStateAppointmentOrService := True }

theorem section106_paid_state_service_without_exception_is_invalid :
    ¬ section106_paid_state_service_without_exception.eligible := by
  simp [ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_paid_state_service_without_exception,
    section106_ordinary_eligible_witness]

/-- The Premier/Executive Council exception applies even where the
officeholder is remunerated for State appointment or service. -/
def section106_premier_paid_state_service_exception :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    appointedByState := True
    remuneratedForStateAppointmentOrService := True
    premierOrExecutiveCouncilMember := True }

theorem section106_premier_paid_state_service_exception_is_eligible :
    section106_premier_paid_state_service_exception.eligible := by
  simp [ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_premier_paid_state_service_exception,
    section106_ordinary_eligible_witness]

/-- The second paid-State-service exception requires both compatible
functions and a declaration of compatibility by national legislation. -/
def section106_compatible_office_bearer_exception :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    inServiceOfState := True
    remuneratedForStateAppointmentOrService := True
    compatibleOfficeFunctions := True
    compatibleOfficeDeclaredByNationalLegislation := True }

theorem section106_compatible_office_bearer_exception_is_eligible :
    section106_compatible_office_bearer_exception.eligible := by
  simp [ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_compatible_office_bearer_exception,
    section106_ordinary_eligible_witness]

theorem section106_national_assembly_membership_is_incompatible
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    ¬ m.nationalAssemblyMember := by
  intro hMember
  exact h.2.2.1 (Or.inl hMember)

theorem section106_permanent_ncop_delegation_is_incompatible
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    ¬ m.permanentNCOPDelegate := by
  intro hDelegate
  exact h.2.2.1 (Or.inr (Or.inl hDelegate))

theorem section106_municipal_council_membership_is_incompatible
    (m : ProvincialLegislatureMembership) (h : m.eligible) :
    ¬ m.municipalCouncillor := by
  intro hCouncillor
  exact h.2.2.1 (Or.inr (Or.inr hCouncillor))

/-- The candidacy exception permits a person disqualified only by the
paid-State-service limb to stand, subject to national-law conditions. -/
theorem section106_paid_state_service_candidate_exception_is_permitted :
    section106_paid_state_service_without_exception.mayStandAsCandidate := by
  simp [ProvincialLegislatureMembership.mayStandAsCandidate,
    section106_paid_state_service_without_exception_is_invalid,
    section106_paid_state_service_without_exception,
    section106_ordinary_eligible_witness,
    ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified]

/-- The candidacy exception does not cure an independent insolvency
disqualification under subsection (1)(c). -/
def section106_insolvent_candidate_countermodel :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    unrehabilitatedInsolvent := True }

theorem section106_unrehabilitated_insolvent_cannot_use_candidate_exception :
    ¬ section106_insolvent_candidate_countermodel.mayStandAsCandidate := by
  simp [ProvincialLegislatureMembership.mayStandAsCandidate,
    ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_insolvent_candidate_countermodel,
    section106_ordinary_eligible_witness]

/-- A court declaration of unsound mind is not within the limited
subsection (2) candidacy exception, which only relaxes the paid-State-service
and incompatible-office exclusions. -/
def section106_unsound_mind_candidate_countermodel :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    declaredOfUnsoundMindByCourtOfRepublic := True }

theorem section106_unsound_mind_precludes_candidate_exception :
    ¬ section106_unsound_mind_candidate_countermodel.mayStandAsCandidate := by
  simp [ProvincialLegislatureMembership.mayStandAsCandidate,
    ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_unsound_mind_candidate_countermodel,
    section106_ordinary_eligible_witness]

/-- Active criminal disqualification: all offence/sentence triggers are
present, appeal finality has occurred, and fewer than five years have passed
since completion of the sentence. -/
def section106_active_criminal_disqualification :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    convictedAfterSectionTookEffect := True
    sentenceExceeds12Months := True
    sentenceWithoutOptionOfFine := True
    offenceCommittedInRepublicOrEquivalentForeignConduct := True
    appealOrAppealPeriodConcluded := True
    sentenceCompleted := True
    yearsSinceSentenceCompleted := 4 }

theorem section106_active_criminal_disqualification_is_excluded :
    ¬ section106_active_criminal_disqualification.eligible := by
  simp [ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_active_criminal_disqualification,
    section106_ordinary_eligible_witness]

/-- At the five-year boundary after sentence completion, the subsection
(1)(e) disqualification has ended. -/
def section106_criminal_disqualification_expired_at_five_years :
    ProvincialLegislatureMembership :=
  { section106_active_criminal_disqualification with
    yearsSinceSentenceCompleted := 5 }

theorem section106_criminal_disqualification_expires_at_five_years :
    section106_criminal_disqualification_expired_at_five_years.eligible := by
  simp [ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_criminal_disqualification_expired_at_five_years,
    section106_active_criminal_disqualification,
    section106_ordinary_eligible_witness]

/-- A candidate who remains within the five-year criminal
disqualification cannot use subsection (2) to bypass subsection (1)(e). -/
theorem section106_criminally_disqualified_cannot_stand_as_candidate :
    ¬ section106_active_criminal_disqualification.mayStandAsCandidate := by
  simp [ProvincialLegislatureMembership.mayStandAsCandidate,
    ProvincialLegislatureMembership.eligible,
    ProvincialLegislatureMembership.criminalDisqualificationDoesNotApply,
    ProvincialLegislatureMembership.criminalRecord,
    Section106CriminalRecord.disqualified,
    section106_active_criminal_disqualification,
    section106_ordinary_eligible_witness]

/-- Each named subsection (3) ground independently belongs to the
membership-loss disjunction. -/
theorem section106_ceasing_eligibility_is_loss_ground
    (m : ProvincialLegislatureMembership) (h : m.ceasesToBeEligible) :
    m.lossGrounds := Or.inl h

theorem section106_absence_with_prescribed_rule_is_loss_ground
    (m : ProvincialLegislatureMembership)
    (hAbsent : m.absentWithoutPermission)
    (hRule : m.legislatureRulesPrescribeLossForAbsence) :
    m.lossGrounds := Or.inr (Or.inl ⟨hAbsent, hRule⟩)

theorem section106_leaving_nominating_party_is_loss_ground
    (m : ProvincialLegislatureMembership)
    (hParty : m.ceasesMembershipOfNominatingParty) :
    m.lossGrounds := Or.inr (Or.inr hParty)

/-- Positive witness: unauthorised absence causes membership loss only
where the legislature's rules prescribe that consequence. -/
def section106_absence_loss_with_prescribed_rule :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    absentWithoutPermission := True
    legislatureRulesPrescribeLossForAbsence := True
    membershipLost := True }

theorem section106_absence_loss_with_rule_is_valid :
    section106_absence_loss_with_prescribed_rule.lossRuleValid := by
  simp [ProvincialLegislatureMembership.lossRuleValid,
    ProvincialLegislatureMembership.lossGrounds,
    section106_absence_loss_with_prescribed_rule,
    section106_ordinary_eligible_witness]

/-- A vacancy without the required national-legislation filling route
violates subsection (4). -/
def section106_vacancy_without_national_legislation :
    ProvincialLegislatureMembership :=
  { section106_ordinary_eligible_witness with
    vacancyExists := True
    vacancyFilledUnderNationalLegislation := False }

theorem section106_vacancy_without_national_legislation_is_invalid :
    ¬ section106_vacancy_without_national_legislation.vacancyRuleValid := by
  simp [ProvincialLegislatureMembership.vacancyRuleValid,
    section106_vacancy_without_national_legislation,
    section106_ordinary_eligible_witness]

/-- Section 107: a provincial legislator may begin legislative
functions only after completing the Schedule 2 oath or solemn affirmation.
The event is bound to Schedule 2's legislative-member office category, its
office-specific commitments, invocation form and administering authority;
the model does not invent a separate provincial oath text. -/
structure ProvincialLegislatorOath where
  beginsLegislativeFunctions : Prop
  oathOrAffirmationCompleted : Prop
  completedBeforeBeginningFunctions : Prop
  schedule2Event : Schedule2OathEvent

def ProvincialLegislatorOath.valid (o : ProvincialLegislatorOath) : Prop :=
  o.beginsLegislativeFunctions →
    (o.oathOrAffirmationCompleted ∧
     o.completedBeforeBeginningFunctions ∧
     o.schedule2Event.valid ∧
     o.schedule2Event.office =
       .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator)

theorem section107_functions_require_prior_constitutional_oath
    (o : ProvincialLegislatorOath)
    (h : o.valid)
    (hBegins : o.beginsLegislativeFunctions) :
    o.oathOrAffirmationCompleted ∧
    o.completedBeforeBeginningFunctions ∧
    o.schedule2Event.valid ∧
    o.schedule2Event.office =
      .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator :=
  h hBegins

theorem section107_schedule2_commitment_must_match_legislative_office
    (o : ProvincialLegislatorOath)
    (h : o.valid)
    (hBegins : o.beginsLegislativeFunctions) :
    o.schedule2Event.commitment.matchesOffice o.schedule2Event.office ∧
    o.schedule2Event.commitment.compliant := by
  rcases h hBegins with ⟨_, _, hEvent, _⟩
  exact ⟨hEvent.1, hEvent.2.1⟩

theorem section107_schedule2_event_requires_both_constitutional_commitments
    (o : ProvincialLegislatorOath)
    (h : o.valid)
    (hBegins : o.beginsLegislativeFunctions) :
    o.schedule2Event.commitment.compliant := by
  exact (section107_schedule2_commitment_must_match_legislative_office
    o h hBegins).2

/-- Section 108: five-year term, Premier election proclamation and its
90-day deadline, the express before/after-term timing permission, the
President's distinct repeat-election triggers and deadline anchors, and
the legislature's caretaker competence through the day before polling. -/
structure ProvincialLegislatureElectionCycle where
  termYears : Nat
  dissolutionOrTermExpiry : Prop
  premierCallsAndSetsElectionDatesByProclamation : Prop
  daysUntilElection : Nat
  premierMayIssueProclamationBeforeOrAfterTermExpiry : Prop
  electionResultNotDeclaredWithinSection190Period : Prop
  daysFromExpiryOfSection190PeriodToRepeatElection : Nat
  electionSetAsideByCourt : Prop
  daysFromCourtSetAsideToRepeatElection : Nat
  presidentCallsAndSetsAnotherElectionByProclamation : Prop
  legislatureRemainsCompetentFromDissolutionOrTermExpiry : Prop
  competenceContinuesUntilDayBeforeFirstPolling : Prop

def ProvincialLegislatureElectionCycle.valid
    (e : ProvincialLegislatureElectionCycle) : Prop :=
  e.termYears = 5 ∧
  (e.dissolutionOrTermExpiry →
    e.premierCallsAndSetsElectionDatesByProclamation ∧
    e.daysUntilElection ≤ 90) ∧
  e.premierMayIssueProclamationBeforeOrAfterTermExpiry ∧
  ((e.electionResultNotDeclaredWithinSection190Period ∨
    e.electionSetAsideByCourt) →
    (e.presidentCallsAndSetsAnotherElectionByProclamation ∧
     (e.electionResultNotDeclaredWithinSection190Period →
       e.daysFromExpiryOfSection190PeriodToRepeatElection ≤ 90) ∧
     (e.electionSetAsideByCourt →
       e.daysFromCourtSetAsideToRepeatElection ≤ 90))) ∧
  (e.dissolutionOrTermExpiry →
    e.legislatureRemainsCompetentFromDissolutionOrTermExpiry ∧
    e.competenceContinuesUntilDayBeforeFirstPolling)

theorem section108_provincial_legislature_term_is_five_years
    (e : ProvincialLegislatureElectionCycle) (h : e.valid) :
    e.termYears = 5 := h.1

theorem section108_premier_must_call_election_within_90_days
    (e : ProvincialLegislatureElectionCycle)
    (h : e.valid)
    (hTrigger : e.dissolutionOrTermExpiry) :
    e.premierCallsAndSetsElectionDatesByProclamation ∧
    e.daysUntilElection ≤ 90 := by
  exact h.2.1 hTrigger

theorem section108_premier_proclamation_may_precede_or_follow_term_expiry
    (e : ProvincialLegislatureElectionCycle) (h : e.valid) :
    e.premierMayIssueProclamationBeforeOrAfterTermExpiry := h.2.2.1

theorem section108_presidential_repeat_election_preserves_both_trigger_deadlines
    (e : ProvincialLegislatureElectionCycle)
    (h : e.valid)
    (hTrigger : e.electionResultNotDeclaredWithinSection190Period ∨
      e.electionSetAsideByCourt) :
    e.presidentCallsAndSetsAnotherElectionByProclamation ∧
    (e.electionResultNotDeclaredWithinSection190Period →
      e.daysFromExpiryOfSection190PeriodToRepeatElection ≤ 90) ∧
    (e.electionSetAsideByCourt →
      e.daysFromCourtSetAsideToRepeatElection ≤ 90) :=
  h.2.2.2.1 hTrigger

theorem section108_caretaker_competence_runs_until_day_before_polling
    (e : ProvincialLegislatureElectionCycle)
    (h : e.valid)
    (hTrigger : e.dissolutionOrTermExpiry) :
    e.legislatureRemainsCompetentFromDissolutionOrTermExpiry ∧
    e.competenceContinuesUntilDayBeforeFirstPolling :=
  h.2.2.2.2 hTrigger

/-- Boundary witness: the Premier's election deadline permits day 90. -/
def section108_premier_deadline_boundary : ProvincialLegislatureElectionCycle where
  termYears := 5
  dissolutionOrTermExpiry := True
  premierCallsAndSetsElectionDatesByProclamation := True
  daysUntilElection := 90
  premierMayIssueProclamationBeforeOrAfterTermExpiry := True
  electionResultNotDeclaredWithinSection190Period := False
  daysFromExpiryOfSection190PeriodToRepeatElection := 0
  electionSetAsideByCourt := False
  daysFromCourtSetAsideToRepeatElection := 0
  presidentCallsAndSetsAnotherElectionByProclamation := False
  legislatureRemainsCompetentFromDissolutionOrTermExpiry := True
  competenceContinuesUntilDayBeforeFirstPolling := True

theorem section108_ninetieth_day_is_within_premier_deadline :
    section108_premier_deadline_boundary.valid := by
  simp [ProvincialLegislatureElectionCycle.valid,
    section108_premier_deadline_boundary]

/-- Negative witness: day 91 exceeds the Premier's constitutional deadline. -/
def section108_premier_deadline_exceeded : ProvincialLegislatureElectionCycle :=
  { section108_premier_deadline_boundary with daysUntilElection := 91 }

theorem section108_ninety_first_day_exceeds_premier_deadline :
    ¬ section108_premier_deadline_exceeded.valid := by
  simp [ProvincialLegislatureElectionCycle.valid,
    section108_premier_deadline_exceeded,
    section108_premier_deadline_boundary]

/-- The two presidential repeat-election clocks are independent. A court
setting aside an election starts its own clock; it does not imply expiry of
the Section 190 result period. -/
def section108_court_set_aside_only : ProvincialLegislatureElectionCycle where
  termYears := 5
  dissolutionOrTermExpiry := False
  premierCallsAndSetsElectionDatesByProclamation := False
  daysUntilElection := 0
  premierMayIssueProclamationBeforeOrAfterTermExpiry := True
  electionResultNotDeclaredWithinSection190Period := False
  daysFromExpiryOfSection190PeriodToRepeatElection := 0
  electionSetAsideByCourt := True
  daysFromCourtSetAsideToRepeatElection := 90
  presidentCallsAndSetsAnotherElectionByProclamation := True
  legislatureRemainsCompetentFromDissolutionOrTermExpiry := False
  competenceContinuesUntilDayBeforeFirstPolling := False

theorem section108_court_set_aside_uses_its_own_ninety_day_clock :
    section108_court_set_aside_only.valid ∧
    ¬ section108_court_set_aside_only.electionResultNotDeclaredWithinSection190Period := by
  simp [ProvincialLegislatureElectionCycle.valid,
    section108_court_set_aside_only]

/-- Section 109: the Premier's mandatory dissolution duty is equivalent
to the conjunction of a legislature resolution, a strict majority of the
full membership, and at least three elapsed years. The Acting Premier's
separate duty begins only after a Premier-office vacancy remains unfilled
for the full 30-day period. -/
structure ProvincialLegislatureDissolution where
  legislatureResolutionToDissolve : Prop
  votesFor : Nat
  totalMembers : Nat
  yearsSinceElection : Nat
  premierMustDissolve : Prop
  vacancyInPremierOffice : Prop
  daysSincePremierVacancy : Nat
  newPremierElectedWithin30Days : Prop
  actingPremierMustDissolve : Prop

def ProvincialLegislatureDissolution.valid
    (d : ProvincialLegislatureDissolution) : Prop :=
  0 < d.totalMembers ∧
  d.votesFor ≤ d.totalMembers ∧
  (d.premierMustDissolve ↔
    (d.legislatureResolutionToDissolve ∧
     d.votesFor * 2 > d.totalMembers ∧
     d.yearsSinceElection ≥ 3)) ∧
  (d.actingPremierMustDissolve ↔
    (d.vacancyInPremierOffice ∧
     d.daysSincePremierVacancy ≥ 30 ∧
     ¬ d.newPremierElectedWithin30Days))

theorem section109_premier_must_dissolve_after_majority_and_three_years
    (d : ProvincialLegislatureDissolution)
    (h : d.valid)
    (hMustDissolve : d.premierMustDissolve) :
    d.legislatureResolutionToDissolve ∧
    d.votesFor * 2 > d.totalMembers ∧
    d.yearsSinceElection ≥ 3 :=
  h.2.2.1.mp hMustDissolve

theorem section109_premier_must_dissolve_when_all_conditions_are_met
    (d : ProvincialLegislatureDissolution)
    (h : d.valid)
    (hResolution : d.legislatureResolutionToDissolve)
    (hMajority : d.votesFor * 2 > d.totalMembers)
    (hThreeYears : d.yearsSinceElection ≥ 3) :
    d.premierMustDissolve :=
  h.2.2.1.mpr ⟨hResolution, hMajority, hThreeYears⟩

theorem section109_acting_premier_must_dissolve_after_vacancy_and_30_day_failure
    (d : ProvincialLegislatureDissolution)
    (h : d.valid)
    (hMustDissolve : d.actingPremierMustDissolve) :
    d.vacancyInPremierOffice ∧
    d.daysSincePremierVacancy ≥ 30 ∧
    ¬ d.newPremierElectedWithin30Days :=
  h.2.2.2.mp hMustDissolve

theorem section109_acting_premier_must_dissolve_when_30_day_period_expires
    (d : ProvincialLegislatureDissolution)
    (h : d.valid)
    (hVacancy : d.vacancyInPremierOffice)
    (hThirtyDays : d.daysSincePremierVacancy ≥ 30)
    (hNoElection : ¬ d.newPremierElectedWithin30Days) :
    d.actingPremierMustDissolve :=
  h.2.2.2.mpr ⟨hVacancy, hThirtyDays, hNoElection⟩

/-- Exactly half of the full legislature is not a majority, even when the
three-year condition and dissolution resolution are present. -/
def section109_exact_half_vote_is_not_a_majority :
    ProvincialLegislatureDissolution where
  legislatureResolutionToDissolve := True
  votesFor := 5
  totalMembers := 10
  yearsSinceElection := 3
  premierMustDissolve := False
  vacancyInPremierOffice := False
  daysSincePremierVacancy := 0
  newPremierElectedWithin30Days := False
  actingPremierMustDissolve := False

theorem section109_exact_half_vote_does_not_trigger_dissolution :
    section109_exact_half_vote_is_not_a_majority.valid ∧
    ¬ section109_exact_half_vote_is_not_a_majority.premierMustDissolve := by
  constructor
  · simp [ProvincialLegislatureDissolution.valid,
      section109_exact_half_vote_is_not_a_majority]
  · simp [section109_exact_half_vote_is_not_a_majority]

/-- A vacancy that has existed for only 29 days has not yet reached the
constitutional 30-day failure trigger. -/
def section109_vacancy_at_day_29 :
    ProvincialLegislatureDissolution where
  legislatureResolutionToDissolve := False
  votesFor := 0
  totalMembers := 1
  yearsSinceElection := 0
  premierMustDissolve := False
  vacancyInPremierOffice := True
  daysSincePremierVacancy := 29
  newPremierElectedWithin30Days := False
  actingPremierMustDissolve := False

theorem section109_day_29_does_not_trigger_acting_premier_dissolution :
    section109_vacancy_at_day_29.valid ∧
    ¬ section109_vacancy_at_day_29.actingPremierMustDissolve := by
  constructor
  · simp [ProvincialLegislatureDissolution.valid,
      section109_vacancy_at_day_29]
  · simp [section109_vacancy_at_day_29]

/-- At day 30, a vacancy still unfilled within the constitutional period
activates the Acting Premier's mandatory dissolution duty. -/
def section109_vacancy_at_day_30 :
    ProvincialLegislatureDissolution where
  legislatureResolutionToDissolve := False
  votesFor := 0
  totalMembers := 1
  yearsSinceElection := 0
  premierMustDissolve := False
  vacancyInPremierOffice := True
  daysSincePremierVacancy := 30
  newPremierElectedWithin30Days := False
  actingPremierMustDissolve := True

theorem section109_day_30_failure_triggers_acting_premier_dissolution :
    section109_vacancy_at_day_30.valid ∧
    section109_vacancy_at_day_30.actingPremierMustDissolve := by
  constructor
  · simp [ProvincialLegislatureDissolution.valid,
      section109_vacancy_at_day_30]
  · simp [section109_vacancy_at_day_30]

/-- Sections 110–111: first sitting, ordinary and extraordinary sittings,
Speaker/Deputy Speaker elections, presiding authority, Schedule 3 procedure,
removal quorum and additional presiding officers. The removal threshold is
a majority of the legislature's full membership present, not a majority of
those who happen to attend. -/
structure ProvincialLegislatureSittings where
  firstSittingAfterElection : Prop
  daysAfterElectionResult : Nat
  firstSittingTimeAndDateDeterminedByJudgeDesignatedByChiefJustice : Prop
  legislatureMayDetermineTimeAndDurationOfOtherSittings : Prop
  legislatureMayDetermineRecessPeriods : Prop
  premierMaySummonExtraordinarySitting : Prop
  premierMaySummonAtAnyTime : Prop
  extraordinarySittingConductsSpecialBusiness : Prop
  legislatureMayDetermineOrdinarySittingPlace : Prop
  firstSittingAfterElectionOrVacancyToFill : Prop
  speakerAndDeputyElectedFromMembers : Prop
  judgeDesignatedByChiefJusticePresidesOverSpeakerElection : Prop
  speakerPresidesOverDeputySpeakerElection : Prop
  schedule3PartAProcedureApplied : Prop
  legislatureMayRemoveSpeakerOrDeputyByResolution : Prop
  removalResolutionAdopted : Prop
  totalMembers : Nat
  membersPresentWhenRemovalResolutionAdopted : Nat
  legislatureMayElectOtherPresidingOfficersUnderRulesAndOrders : Prop
  otherPresidingOfficersElectedFromMembers : Prop

def ProvincialLegislatureSittings.valid
    (s : ProvincialLegislatureSittings) : Prop :=
  (s.firstSittingAfterElection →
    s.daysAfterElectionResult ≤ 14 ∧
    s.firstSittingTimeAndDateDeterminedByJudgeDesignatedByChiefJustice) ∧
  s.legislatureMayDetermineTimeAndDurationOfOtherSittings ∧
  s.legislatureMayDetermineRecessPeriods ∧
  s.premierMaySummonExtraordinarySitting ∧
  s.premierMaySummonAtAnyTime ∧
  s.extraordinarySittingConductsSpecialBusiness ∧
  s.legislatureMayDetermineOrdinarySittingPlace ∧
  (s.firstSittingAfterElectionOrVacancyToFill →
    s.speakerAndDeputyElectedFromMembers) ∧
  s.judgeDesignatedByChiefJusticePresidesOverSpeakerElection ∧
  s.speakerPresidesOverDeputySpeakerElection ∧
  s.schedule3PartAProcedureApplied ∧
  s.legislatureMayRemoveSpeakerOrDeputyByResolution ∧
  (s.removalResolutionAdopted →
    0 < s.totalMembers ∧
    s.membersPresentWhenRemovalResolutionAdopted ≤ s.totalMembers ∧
    s.membersPresentWhenRemovalResolutionAdopted * 2 > s.totalMembers) ∧
  s.legislatureMayElectOtherPresidingOfficersUnderRulesAndOrders ∧
  s.otherPresidingOfficersElectedFromMembers

theorem section110_first_sitting_within_14_days_under_designated_judge
    (s : ProvincialLegislatureSittings)
    (h : s.valid)
    (hFirstSitting : s.firstSittingAfterElection) :
    s.daysAfterElectionResult ≤ 14 ∧
    s.firstSittingTimeAndDateDeterminedByJudgeDesignatedByChiefJustice :=
  h.1 hFirstSitting

theorem section110_legislature_controls_other_sittings_and_recess_periods
    (s : ProvincialLegislatureSittings) (h : s.valid) :
    s.legislatureMayDetermineTimeAndDurationOfOtherSittings ∧
    s.legislatureMayDetermineRecessPeriods := by
  rcases h with ⟨_, hOtherSittings, hRecess, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hOtherSittings, hRecess⟩

theorem section110_premier_may_summon_extraordinary_sitting_at_any_time
    (s : ProvincialLegislatureSittings) (h : s.valid) :
    s.premierMaySummonExtraordinarySitting ∧
    s.premierMaySummonAtAnyTime ∧
    s.extraordinarySittingConductsSpecialBusiness := by
  rcases h with ⟨_, _, _, hSummon, hAnyTime, hSpecial, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hSummon, hAnyTime, hSpecial⟩

theorem section110_legislature_may_determine_ordinary_sitting_place
    (s : ProvincialLegislatureSittings) (h : s.valid) :
    s.legislatureMayDetermineOrdinarySittingPlace := by
  rcases h with ⟨_, _, _, _, _, _, hPlace, _, _, _, _, _, _, _, _⟩
  exact hPlace

theorem section111_speaker_and_deputy_must_be_elected_when_required
    (s : ProvincialLegislatureSittings)
    (h : s.valid)
    (hElectionRequired : s.firstSittingAfterElectionOrVacancyToFill) :
    s.speakerAndDeputyElectedFromMembers :=
  by
    rcases h with ⟨_, _, _, _, _, _, _, hElection, _, _, _, _, _, _, _⟩
    exact hElection hElectionRequired

theorem section111_presiding_authority_and_schedule3_procedure
    (s : ProvincialLegislatureSittings) (h : s.valid) :
    s.judgeDesignatedByChiefJusticePresidesOverSpeakerElection ∧
    s.speakerPresidesOverDeputySpeakerElection ∧
    s.schedule3PartAProcedureApplied := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hJudge, hSpeaker, hSchedule, _, _, _, _⟩
  exact ⟨hJudge, hSpeaker, hSchedule⟩

theorem section111_removal_resolution_requires_valid_full_membership_quorum
    (s : ProvincialLegislatureSittings)
    (h : s.valid)
    (hResolution : s.removalResolutionAdopted) :
    0 < s.totalMembers ∧
    s.membersPresentWhenRemovalResolutionAdopted ≤ s.totalMembers ∧
    s.membersPresentWhenRemovalResolutionAdopted * 2 > s.totalMembers := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hRemovalQuorum, _, _⟩
  exact hRemovalQuorum hResolution

/-- Exactly half of the legislature's full membership present is not a
majority and cannot satisfy the removal-resolution quorum. -/
def section111_exact_half_removal_quorum :
    ProvincialLegislatureSittings where
  firstSittingAfterElection := False
  daysAfterElectionResult := 0
  firstSittingTimeAndDateDeterminedByJudgeDesignatedByChiefJustice := True
  legislatureMayDetermineTimeAndDurationOfOtherSittings := True
  legislatureMayDetermineRecessPeriods := True
  premierMaySummonExtraordinarySitting := True
  premierMaySummonAtAnyTime := True
  extraordinarySittingConductsSpecialBusiness := True
  legislatureMayDetermineOrdinarySittingPlace := True
  firstSittingAfterElectionOrVacancyToFill := False
  speakerAndDeputyElectedFromMembers := True
  judgeDesignatedByChiefJusticePresidesOverSpeakerElection := True
  speakerPresidesOverDeputySpeakerElection := True
  schedule3PartAProcedureApplied := True
  legislatureMayRemoveSpeakerOrDeputyByResolution := True
  removalResolutionAdopted := True
  totalMembers := 10
  membersPresentWhenRemovalResolutionAdopted := 5
  legislatureMayElectOtherPresidingOfficersUnderRulesAndOrders := True
  otherPresidingOfficersElectedFromMembers := True

theorem section111_exact_half_is_not_a_valid_removal_quorum :
    ¬ section111_exact_half_removal_quorum.valid := by
  simp [ProvincialLegislatureSittings.valid,
    section111_exact_half_removal_quorum]

/-- The fourteenth day is within the first-sitting deadline. -/
def section110_first_sitting_on_day_14 : ProvincialLegislatureSittings :=
  { section111_exact_half_removal_quorum with
    firstSittingAfterElection := True
    daysAfterElectionResult := 14
    removalResolutionAdopted := False }

theorem section110_first_sitting_on_day_14_is_valid :
    section110_first_sitting_on_day_14.valid := by
  simp [ProvincialLegislatureSittings.valid,
    section110_first_sitting_on_day_14,
    section111_exact_half_removal_quorum]

/-- The fifteenth day is outside the first-sitting deadline. -/
def section110_first_sitting_on_day_15 : ProvincialLegislatureSittings :=
  { section110_first_sitting_on_day_14 with daysAfterElectionResult := 15 }

theorem section110_first_sitting_on_day_15_is_invalid :
    ¬ section110_first_sitting_on_day_15.valid := by
  simp [ProvincialLegislatureSittings.valid,
    section110_first_sitting_on_day_15,
    section110_first_sitting_on_day_14,
    section111_exact_half_removal_quorum]

theorem section111_other_presiding_officers_may_be_elected_under_rules
    (s : ProvincialLegislatureSittings) (h : s.valid) :
    s.legislatureMayElectOtherPresidingOfficersUnderRulesAndOrders ∧
    s.otherPresidingOfficersElectedFromMembers := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hMayElect, hMembers⟩
  exact ⟨hMayElect, hMembers⟩

/-- Section 112: quorum and ordinary decision rules apply subject to
constitutional exceptions. A Bill or amendment requires a strict majority
of the full membership present; another question requires at least one
third. VotesFor/votesAgainst record the votes before the presiding member's
deciding vote, whose direction is represented separately. The presiding
member's ordinary deliberative vote and the two-thirds exception are also
kept distinct. -/
structure ProvincialLegislatureDecision where
  totalMembers : Nat
  membersPresent : Nat
  isBillOrBillAmendment : Prop
  isOtherQuestion : Prop
  constitutionProvidesOtherwise : Prop
  votesFor : Nat
  votesAgainst : Nat
  presidingMember : Prop
  presidingMemberCastsDecidingVote : Prop
  presidingMemberCastsDecidingVoteFor : Prop
  presidingMemberCastsDecidingVoteAgainst : Prop
  presidingMemberHasNoDeliberativeVoteExceptWhenTwoThirdsRequired : Prop
  questionRequiresTwoThirdsOfLegislature : Prop
  presidingMemberMayCastDeliberativeVote : Prop
  presidingMemberCastsDeliberativeVote : Prop

def ProvincialLegislatureDecision.majorityOfVotesCast
    (d : ProvincialLegislatureDecision) : Prop :=
  d.votesFor > d.votesAgainst ∨
  d.votesAgainst > d.votesFor ∨
  (d.votesFor = d.votesAgainst ∧
    (d.presidingMemberCastsDecidingVoteFor ∨
     d.presidingMemberCastsDecidingVoteAgainst))

def ProvincialLegislatureDecision.valid
    (d : ProvincialLegislatureDecision) : Prop :=
  (¬ d.constitutionProvidesOtherwise →
    ((d.isBillOrBillAmendment →
        d.membersPresent * 2 > d.totalMembers) ∧
     (d.isOtherQuestion →
        d.membersPresent * 3 ≥ d.totalMembers) ∧
     d.majorityOfVotesCast)) ∧
  (d.votesFor = d.votesAgainst →
    d.presidingMember ∧ d.presidingMemberCastsDecidingVote) ∧
  (d.presidingMemberCastsDecidingVote →
    d.presidingMember ∧ d.votesFor = d.votesAgainst ∧
    (d.presidingMemberCastsDecidingVoteFor ∨
     d.presidingMemberCastsDecidingVoteAgainst)) ∧
  (d.presidingMemberCastsDecidingVoteFor →
    d.presidingMemberCastsDecidingVote) ∧
  (d.presidingMemberCastsDecidingVoteAgainst →
    d.presidingMemberCastsDecidingVote) ∧
  ¬ (d.presidingMemberCastsDecidingVoteFor ∧
     d.presidingMemberCastsDecidingVoteAgainst) ∧
  d.presidingMemberHasNoDeliberativeVoteExceptWhenTwoThirdsRequired ∧
  (d.questionRequiresTwoThirdsOfLegislature →
    d.presidingMemberMayCastDeliberativeVote) ∧
  (d.presidingMemberMayCastDeliberativeVote →
    d.presidingMember ∧ d.questionRequiresTwoThirdsOfLegislature) ∧
  (d.presidingMemberCastsDeliberativeVote →
    d.presidingMember ∧ d.questionRequiresTwoThirdsOfLegislature) ∧
  (0 < d.totalMembers ∧
   d.membersPresent ≤ d.totalMembers ∧
   d.votesFor + d.votesAgainst ≤ d.membersPresent)

theorem section112_counts_are_bounded_by_full_membership_and_attendance
    (d : ProvincialLegislatureDecision) (h : d.valid) :
    0 < d.totalMembers ∧
    d.membersPresent ≤ d.totalMembers ∧
    d.votesFor + d.votesAgainst ≤ d.membersPresent :=
  h.2.2.2.2.2.2.2.2.2.2

theorem section112_bill_quorum_requires_strict_majority
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hNoException : ¬ d.constitutionProvidesOtherwise)
    (hBill : d.isBillOrBillAmendment) :
    d.membersPresent * 2 > d.totalMembers := by
  rcases h.1 hNoException with ⟨hBillRule, _, _⟩
  exact hBillRule hBill

theorem section112_bill_quorum_rejects_exactly_half
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hNoException : ¬ d.constitutionProvidesOtherwise)
    (hBill : d.isBillOrBillAmendment)
    (hHalf : d.membersPresent * 2 = d.totalMembers) :
    False := by
  have hStrict := section112_bill_quorum_requires_strict_majority
    d h hNoException hBill
  omega

theorem section112_other_question_quorum_requires_one_third
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hNoException : ¬ d.constitutionProvidesOtherwise)
    (hOther : d.isOtherQuestion) :
    d.membersPresent * 3 ≥ d.totalMembers := by
  rcases h.1 hNoException with ⟨_, hOtherRule, _⟩
  exact hOtherRule hOther

/-- Exactly one third rounded upward is sufficient for an ordinary
non-Bill question: 34 of 100 members are present and all vote counts are
bounded by attendance. -/
def section112_other_question_at_one_third_boundary :
    ProvincialLegislatureDecision where
  totalMembers := 100
  membersPresent := 34
  isBillOrBillAmendment := False
  isOtherQuestion := True
  constitutionProvidesOtherwise := False
  votesFor := 18
  votesAgainst := 16
  presidingMember := True
  presidingMemberCastsDecidingVote := False
  presidingMemberCastsDecidingVoteFor := False
  presidingMemberCastsDecidingVoteAgainst := False
  presidingMemberHasNoDeliberativeVoteExceptWhenTwoThirdsRequired := True
  questionRequiresTwoThirdsOfLegislature := False
  presidingMemberMayCastDeliberativeVote := False
  presidingMemberCastsDeliberativeVote := False

theorem section112_one_third_boundary_is_valid :
    section112_other_question_at_one_third_boundary.valid := by
  simp [ProvincialLegislatureDecision.valid,
    ProvincialLegislatureDecision.majorityOfVotesCast,
    section112_other_question_at_one_third_boundary]

/-- 33 of 100 is below one third and cannot satisfy the ordinary quorum. -/
def section112_other_question_below_one_third :
    ProvincialLegislatureDecision :=
  { section112_other_question_at_one_third_boundary with
    membersPresent := 33
    votesAgainst := 15 }

theorem section112_below_one_third_is_invalid :
    ¬ section112_other_question_below_one_third.valid := by
  simp [ProvincialLegislatureDecision.valid,
    ProvincialLegislatureDecision.majorityOfVotesCast,
    section112_other_question_below_one_third,
    section112_other_question_at_one_third_boundary]

theorem section112_questions_decided_by_majority_of_votes_cast
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hNoException : ¬ d.constitutionProvidesOtherwise) :
    d.majorityOfVotesCast := by
  rcases h.1 hNoException with ⟨_, _, hMajority⟩
  exact hMajority

theorem section112_equal_votes_require_presiding_deciding_vote
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hEqual : d.votesFor = d.votesAgainst) :
    d.presidingMember ∧ d.presidingMemberCastsDecidingVote :=
  h.2.1 hEqual

theorem section112_deciding_vote_must_choose_one_side
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hCasts : d.presidingMemberCastsDecidingVote) :
    d.presidingMemberCastsDecidingVoteFor ∨
    d.presidingMemberCastsDecidingVoteAgainst :=
  (h.2.2.1 hCasts).2.2

theorem section112_deciding_vote_is_only_used_on_equal_votes
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hCasts : d.presidingMemberCastsDecidingVote) :
    d.votesFor = d.votesAgainst :=
  (h.2.2.1 hCasts).2.1

theorem section112_presiding_member_has_no_ordinary_deliberative_vote
    (d : ProvincialLegislatureDecision) (h : d.valid) :
    d.presidingMemberHasNoDeliberativeVoteExceptWhenTwoThirdsRequired :=
  h.2.2.2.2.2.2.1

theorem section112_two_thirds_question_permits_deliberative_vote
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hTwoThirds : d.questionRequiresTwoThirdsOfLegislature) :
    d.presidingMemberMayCastDeliberativeVote := by
  rcases h with ⟨_, _, _, _, _, _, _, hMayWhenTwoThirds, _, _, _⟩
  exact hMayWhenTwoThirds hTwoThirds

theorem section112_deliberative_vote_is_limited_to_two_thirds_question
    (d : ProvincialLegislatureDecision)
    (h : d.valid)
    (hCasts : d.presidingMemberCastsDeliberativeVote) :
    d.presidingMember ∧ d.questionRequiresTwoThirdsOfLegislature :=
  h.2.2.2.2.2.2.2.2.2.1 hCasts

/-- Section 113: permanent NCOP delegates have separate attendance
and speaking permissions in the provincial legislature and its committees.
The prohibition on voting applies in both forums. The legislature's power
to require attendance likewise retains the two express forum alternatives. -/
structure PermanentDelegateParticipation where
  mayAttendProvincialLegislature : Prop
  mayAttendProvincialLegislatureCommittees : Prop
  maySpeakInProvincialLegislature : Prop
  maySpeakInProvincialLegislatureCommittees : Prop
  mayVoteInProvincialLegislature : Prop
  mayVoteInProvincialLegislatureCommittees : Prop
  legislatureMayRequireAttendanceAtLegislature : Prop
  legislatureMayRequireAttendanceAtCommittees : Prop

def PermanentDelegateParticipation.valid
    (p : PermanentDelegateParticipation) : Prop :=
  p.mayAttendProvincialLegislature ∧
  p.mayAttendProvincialLegislatureCommittees ∧
  p.maySpeakInProvincialLegislature ∧
  p.maySpeakInProvincialLegislatureCommittees ∧
  ¬ p.mayVoteInProvincialLegislature ∧
  ¬ p.mayVoteInProvincialLegislatureCommittees ∧
  p.legislatureMayRequireAttendanceAtLegislature ∧
  p.legislatureMayRequireAttendanceAtCommittees

theorem section113_permanent_delegates_may_attend_and_speak_but_not_vote
    (p : PermanentDelegateParticipation) (h : p.valid) :
    p.mayAttendProvincialLegislature ∧
    p.mayAttendProvincialLegislatureCommittees ∧
    p.maySpeakInProvincialLegislature ∧
    p.maySpeakInProvincialLegislatureCommittees ∧
    ¬ p.mayVoteInProvincialLegislature ∧
    ¬ p.mayVoteInProvincialLegislatureCommittees := by
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1,
    h.2.2.2.2.1, h.2.2.2.2.2.1⟩

theorem section113_legislature_may_require_delegate_attendance
    (p : PermanentDelegateParticipation) (h : p.valid) :
    p.legislatureMayRequireAttendanceAtLegislature ∧
    p.legislatureMayRequireAttendanceAtCommittees :=
  ⟨h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

/-- Sections 114–115: provincial legislative powers, mandatory
accountability/oversight duties, and the separate powers of the legislature
and its committees to summon for evidence or documents, require reports,
compel compliance under provincial authority, and receive public input. -/
structure ProvincialLegislatureOversight where
  mayConsiderPassAmendOrRejectBills : Prop
  mayInitiateOrPrepareNonMoneyLegislation : Prop
  mustProvideExecutiveAccountabilityMechanisms : Prop
  mustMaintainOversightOfProvincialExecutiveAuthorityAndImplementation : Prop
  mustMaintainOversightOfProvincialOrgansOfState : Prop
  legislatureOrAnyCommitteeMayExerciseSection115Powers : Prop
  maySummonAnyPersonToGiveEvidenceOnOathOrAffirmation : Prop
  maySummonAnyPersonToProduceDocuments : Prop
  mayRequireAnyPersonOrProvincialInstitutionToReport : Prop
  mayCompelComplianceWithSummonsOrReportRequirement : Prop
  compulsionIsActuallyExercised : Prop
  compulsionHasProvincialLegislationOrRulesAndOrdersAuthority : Prop
  compulsionTargetIsPersonOrInstitution : Prop
  compulsionTargetIsSummonsOrReportRequirement : Prop
  mayReceivePetitionsFromInterestedPersonsOrInstitutions : Prop
  mayReceiveRepresentationsFromInterestedPersonsOrInstitutions : Prop
  mayReceiveSubmissionsFromInterestedPersonsOrInstitutions : Prop

def ProvincialLegislatureOversight.valid
    (o : ProvincialLegislatureOversight) : Prop :=
  o.mayConsiderPassAmendOrRejectBills ∧
  o.mayInitiateOrPrepareNonMoneyLegislation ∧
  o.mustProvideExecutiveAccountabilityMechanisms ∧
  o.mustMaintainOversightOfProvincialExecutiveAuthorityAndImplementation ∧
  o.mustMaintainOversightOfProvincialOrgansOfState ∧
  o.legislatureOrAnyCommitteeMayExerciseSection115Powers ∧
  o.maySummonAnyPersonToGiveEvidenceOnOathOrAffirmation ∧
  o.maySummonAnyPersonToProduceDocuments ∧
  o.mayRequireAnyPersonOrProvincialInstitutionToReport ∧
  o.mayCompelComplianceWithSummonsOrReportRequirement ∧
  (o.compulsionIsActuallyExercised →
    (o.compulsionHasProvincialLegislationOrRulesAndOrdersAuthority ∧
     o.compulsionTargetIsPersonOrInstitution ∧
     o.compulsionTargetIsSummonsOrReportRequirement)) ∧
  o.mayReceivePetitionsFromInterestedPersonsOrInstitutions ∧
  o.mayReceiveRepresentationsFromInterestedPersonsOrInstitutions ∧
  o.mayReceiveSubmissionsFromInterestedPersonsOrInstitutions

theorem section114_legislature_may_consider_pass_amend_or_reject_bills
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mayConsiderPassAmendOrRejectBills := h.1

theorem section114_legislature_may_initiate_or_prepare_non_money_legislation
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mayInitiateOrPrepareNonMoneyLegislation := h.2.1

theorem section114_must_provide_executive_accountability_mechanisms
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mustProvideExecutiveAccountabilityMechanisms := h.2.2.1

theorem section114_oversight_covers_executive_authority_and_implementation
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mustMaintainOversightOfProvincialExecutiveAuthorityAndImplementation :=
  h.2.2.2.1

theorem section114_oversight_covers_provincial_organs_of_state
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mustMaintainOversightOfProvincialOrgansOfState :=
  h.2.2.2.2.1

theorem section115_legislature_and_committees_may_summon_for_evidence_or_documents
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.legislatureOrAnyCommitteeMayExerciseSection115Powers ∧
    o.maySummonAnyPersonToGiveEvidenceOnOathOrAffirmation ∧
    o.maySummonAnyPersonToProduceDocuments := by
  exact ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1⟩

theorem section115_may_require_reports_from_persons_or_provincial_institutions
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mayRequireAnyPersonOrProvincialInstitutionToReport :=
  h.2.2.2.2.2.2.2.2.1

theorem section115_actual_compulsion_requires_provincial_authority_and_permitted_target
    (o : ProvincialLegislatureOversight) (h : o.valid)
    (hExercise : o.compulsionIsActuallyExercised) :
    o.compulsionHasProvincialLegislationOrRulesAndOrdersAuthority ∧
    o.compulsionTargetIsPersonOrInstitution ∧
    o.compulsionTargetIsSummonsOrReportRequirement :=
  h.2.2.2.2.2.2.2.2.2.2.1 hExercise

theorem section115_may_compel_compliance_under_limited_authority
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mayCompelComplianceWithSummonsOrReportRequirement ∧
    (o.compulsionIsActuallyExercised →
      (o.compulsionHasProvincialLegislationOrRulesAndOrdersAuthority ∧
       o.compulsionTargetIsPersonOrInstitution ∧
       o.compulsionTargetIsSummonsOrReportRequirement)) :=
  ⟨h.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2.1⟩

theorem section115_may_receive_interested_persons_submissions
    (o : ProvincialLegislatureOversight) (h : o.valid) :
    o.mayReceivePetitionsFromInterestedPersonsOrInstitutions ∧
    o.mayReceiveRepresentationsFromInterestedPersonsOrInstitutions ∧
    o.mayReceiveSubmissionsFromInterestedPersonsOrInstitutions :=
  ⟨h.2.2.2.2.2.2.2.2.2.2.2.1,
   h.2.2.2.2.2.2.2.2.2.2.2.2.1,
   h.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-- Section 116: the legislature's procedural autonomy remains subject
to the Constitution. Its business rules must give due regard to each
enumerated democratic/open-government consideration. Committee structure,
minority participation, proportional party assistance and opposition
recognition remain separate mandatory rule-making subjects. -/
structure ProvincialLegislatureInternalArrangements where
  internalArrangementsAndRulesSubjectToConstitution : Prop
  internalRulesConformToConstitution : Prop
  mayDetermineAndControlInternalArrangementsProceedingsAndProcedures : Prop
  mayMakeRulesAndOrdersConcerningBusiness : Prop
  rulesGiveDueRegardToRepresentativeDemocracy : Prop
  rulesGiveDueRegardToParticipatoryDemocracy : Prop
  rulesGiveDueRegardToAccountability : Prop
  rulesGiveDueRegardToTransparency : Prop
  rulesGiveDueRegardToPublicInvolvement : Prop
  committeeEstablishmentProvidedFor : Prop
  committeeCompositionProvidedFor : Prop
  committeePowersProvidedFor : Prop
  committeeFunctionsProvidedFor : Prop
  committeeProceduresProvidedFor : Prop
  committeeDurationProvidedFor : Prop
  minorityPartyParticipationInLegislatureProceedingsProvidedFor : Prop
  minorityPartyParticipationInCommitteeProceedingsProvidedFor : Prop
  minorityPartyParticipationConsistentWithDemocracy : Prop
  financialAssistanceToEachPartyInProportionToRepresentation : Prop
  administrativeAssistanceToEachPartyInProportionToRepresentation : Prop
  assistanceEnablesPartyAndLeaderToPerformFunctionsEffectively : Prop
  largestOppositionPartyLeaderRecognisedAsLeaderOfOpposition : Prop

def ProvincialLegislatureInternalArrangements.valid
    (p : ProvincialLegislatureInternalArrangements) : Prop :=
  p.internalArrangementsAndRulesSubjectToConstitution ∧
  p.internalRulesConformToConstitution ∧
  p.mayDetermineAndControlInternalArrangementsProceedingsAndProcedures ∧
  p.mayMakeRulesAndOrdersConcerningBusiness ∧
  p.rulesGiveDueRegardToRepresentativeDemocracy ∧
  p.rulesGiveDueRegardToParticipatoryDemocracy ∧
  p.rulesGiveDueRegardToAccountability ∧
  p.rulesGiveDueRegardToTransparency ∧
  p.rulesGiveDueRegardToPublicInvolvement ∧
  p.committeeEstablishmentProvidedFor ∧
  p.committeeCompositionProvidedFor ∧
  p.committeePowersProvidedFor ∧
  p.committeeFunctionsProvidedFor ∧
  p.committeeProceduresProvidedFor ∧
  p.committeeDurationProvidedFor ∧
  p.minorityPartyParticipationInLegislatureProceedingsProvidedFor ∧
  p.minorityPartyParticipationInCommitteeProceedingsProvidedFor ∧
  p.minorityPartyParticipationConsistentWithDemocracy ∧
  p.financialAssistanceToEachPartyInProportionToRepresentation ∧
  p.administrativeAssistanceToEachPartyInProportionToRepresentation ∧
  p.assistanceEnablesPartyAndLeaderToPerformFunctionsEffectively ∧
  p.largestOppositionPartyLeaderRecognisedAsLeaderOfOpposition

theorem section116_internal_arrangements_and_rules_remain_subject_to_constitution
    (p : ProvincialLegislatureInternalArrangements) (h : p.valid) :
    p.internalArrangementsAndRulesSubjectToConstitution ∧
    p.internalRulesConformToConstitution :=
  ⟨h.1, h.2.1⟩

theorem section116_legislature_may_control_internal_arrangements_and_rules
    (p : ProvincialLegislatureInternalArrangements) (h : p.valid) :
    p.mayDetermineAndControlInternalArrangementsProceedingsAndProcedures ∧
    p.mayMakeRulesAndOrdersConcerningBusiness := by
  rcases h with ⟨_, _, hControl, hRules, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hControl, hRules⟩

theorem section116_rules_must_give_due_regard_to_democracy_accountability_and_openness
    (p : ProvincialLegislatureInternalArrangements) (h : p.valid) :
    p.rulesGiveDueRegardToRepresentativeDemocracy ∧
    p.rulesGiveDueRegardToParticipatoryDemocracy ∧
    p.rulesGiveDueRegardToAccountability ∧
    p.rulesGiveDueRegardToTransparency ∧
    p.rulesGiveDueRegardToPublicInvolvement := by
  rcases h with ⟨_, _, _, _, hRepresentative, hParticipatory, hAccountability,
    hTransparency, hPublic, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hRepresentative, hParticipatory, hAccountability, hTransparency, hPublic⟩

theorem section116_rules_must_provide_for_all_committee_attributes
    (p : ProvincialLegislatureInternalArrangements) (h : p.valid) :
    p.committeeEstablishmentProvidedFor ∧
    p.committeeCompositionProvidedFor ∧
    p.committeePowersProvidedFor ∧
    p.committeeFunctionsProvidedFor ∧
    p.committeeProceduresProvidedFor ∧
    p.committeeDurationProvidedFor := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hEstablishment, hComposition,
    hPowers, hFunctions, hProcedures, hDuration, _, _, _, _, _, _, _⟩
  exact ⟨hEstablishment, hComposition, hPowers, hFunctions, hProcedures, hDuration⟩

theorem section116_minority_parties_must_be_enabled_to_participate
    (p : ProvincialLegislatureInternalArrangements) (h : p.valid) :
    p.minorityPartyParticipationInLegislatureProceedingsProvidedFor ∧
    p.minorityPartyParticipationInCommitteeProceedingsProvidedFor ∧
    p.minorityPartyParticipationConsistentWithDemocracy := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hLegislature,
    hCommittees, hDemocratic, _, _, _, _⟩
  exact ⟨hLegislature, hCommittees, hDemocratic⟩

theorem section116_each_represented_party_must_receive_proportional_support
    (p : ProvincialLegislatureInternalArrangements) (h : p.valid) :
    p.financialAssistanceToEachPartyInProportionToRepresentation ∧
    p.administrativeAssistanceToEachPartyInProportionToRepresentation ∧
    p.assistanceEnablesPartyAndLeaderToPerformFunctionsEffectively := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hFinancial, hAdministrative, hEffective, _⟩
  exact ⟨hFinancial, hAdministrative, hEffective⟩

theorem section116_largest_opposition_party_leader_is_recognised
    (p : ProvincialLegislatureInternalArrangements) (h : p.valid) :
    p.largestOppositionPartyLeaderRecognisedAsLeaderOfOpposition := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hLeader⟩
  exact hLeader

/-- Section 117: speech and immunity protections for provincial
legislators and permanent NCOP delegates. The three forms of protected
legislative material are kept distinct, as are the liabilities excluded,
the derivative-disclosure extension, additional national-law privileges,
and the direct remuneration charge. -/
structure ProvincialLegislaturePrivilege where
  immunityAppliesToMembersAndPermanentDelegates : Prop
  membersAndPermanentDelegatesHaveFreedomOfSpeechSubjectToRules : Prop
  noCivilOrCriminalProceedingsForProtectedLegislativeMaterial : Prop
  noArrestForProtectedLegislativeMaterial : Prop
  noImprisonmentForProtectedLegislativeMaterial : Prop
  noDamagesForProtectedLegislativeMaterial : Prop
  immunityCoversThingsSaidInLegislatureOrCommittees : Prop
  immunityCoversThingsProducedBeforeLegislatureOrCommittees : Prop
  immunityCoversThingsSubmittedToLegislatureOrCommittees : Prop
  immunityCoversThingsRevealedAsResultOfProtectedMaterial : Prop
  otherPrivilegesAndImmunitiesMayBePrescribedByNationalLegislation : Prop
  salariesAllowancesAndBenefitsDirectChargeProvincialRevenueFund : Prop

def ProvincialLegislaturePrivilege.valid
    (p : ProvincialLegislaturePrivilege) : Prop :=
  p.immunityAppliesToMembersAndPermanentDelegates ∧
  p.membersAndPermanentDelegatesHaveFreedomOfSpeechSubjectToRules ∧
  p.noCivilOrCriminalProceedingsForProtectedLegislativeMaterial ∧
  p.noArrestForProtectedLegislativeMaterial ∧
  p.noImprisonmentForProtectedLegislativeMaterial ∧
  p.noDamagesForProtectedLegislativeMaterial ∧
  p.immunityCoversThingsSaidInLegislatureOrCommittees ∧
  p.immunityCoversThingsProducedBeforeLegislatureOrCommittees ∧
  p.immunityCoversThingsSubmittedToLegislatureOrCommittees ∧
  p.immunityCoversThingsRevealedAsResultOfProtectedMaterial ∧
  p.otherPrivilegesAndImmunitiesMayBePrescribedByNationalLegislation ∧
  p.salariesAllowancesAndBenefitsDirectChargeProvincialRevenueFund

theorem section117_immunity_applies_to_members_and_permanent_delegates
    (p : ProvincialLegislaturePrivilege) (h : p.valid) :
    p.immunityAppliesToMembersAndPermanentDelegates := h.1

theorem section117_members_and_permanent_delegates_have_protected_speech
    (p : ProvincialLegislaturePrivilege) (h : p.valid) :
    p.membersAndPermanentDelegatesHaveFreedomOfSpeechSubjectToRules := h.2.1

theorem section117_immunity_covers_enumerated_liabilities_and_material
    (p : ProvincialLegislaturePrivilege) (h : p.valid) :
    p.immunityAppliesToMembersAndPermanentDelegates ∧
    p.noCivilOrCriminalProceedingsForProtectedLegislativeMaterial ∧
    p.noArrestForProtectedLegislativeMaterial ∧
    p.noImprisonmentForProtectedLegislativeMaterial ∧
    p.noDamagesForProtectedLegislativeMaterial ∧
    p.immunityCoversThingsSaidInLegislatureOrCommittees ∧
    p.immunityCoversThingsProducedBeforeLegislatureOrCommittees ∧
    p.immunityCoversThingsSubmittedToLegislatureOrCommittees ∧
    p.immunityCoversThingsRevealedAsResultOfProtectedMaterial := by
  rcases h with ⟨hPersons, _, hProceedings, hArrest, hImprisonment,
    hDamages, hSaid, hProduced, hSubmitted, hRevealed, _, _⟩
  exact ⟨hPersons, hProceedings, hArrest, hImprisonment, hDamages,
    hSaid, hProduced, hSubmitted, hRevealed⟩

theorem section117_other_privileges_may_be_prescribed_by_national_law
    (p : ProvincialLegislaturePrivilege) (h : p.valid) :
    p.otherPrivilegesAndImmunitiesMayBePrescribedByNationalLegislation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hOtherPrivileges, _⟩
  exact hOtherPrivileges

theorem section117_member_remuneration_is_direct_charge_on_provincial_revenue
    (p : ProvincialLegislaturePrivilege) (h : p.valid) :
    p.salariesAllowancesAndBenefitsDirectChargeProvincialRevenueFund := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hDirectCharge⟩
  exact hDirectCharge

/-- Section 118(1): legislative and committee sittings are open to
the public, including the media, subject to the specified reasonable
access/security measures. Committee exclusion is a separate, justified
exception. -/
structure ProvincialLegislaturePublicAccess where
  legislatureAndCommitteeSittingsOpenToPublicIncludingMedia : Prop
  reasonableMeasuresMayRegulatePublicAndMediaAccess : Prop
  reasonableMeasuresMayProvideForSearchingAnyPerson : Prop
  reasonableMeasuresMayProvideForRefusalOfEntryWhereAppropriate : Prop
  reasonableMeasuresMayProvideForRemovalWhereAppropriate : Prop
  publicIncludingMediaExcludedFromCommitteeSitting : Prop
  committeePublicExclusionReasonable : Prop
  committeePublicExclusionJustifiedInOpenAndDemocraticSociety : Prop

def ProvincialLegislaturePublicAccess.valid
    (p : ProvincialLegislaturePublicAccess) : Prop :=
  p.legislatureAndCommitteeSittingsOpenToPublicIncludingMedia ∧
  p.reasonableMeasuresMayRegulatePublicAndMediaAccess ∧
  p.reasonableMeasuresMayProvideForSearchingAnyPerson ∧
  p.reasonableMeasuresMayProvideForRefusalOfEntryWhereAppropriate ∧
  p.reasonableMeasuresMayProvideForRemovalWhereAppropriate ∧
  (¬ p.publicIncludingMediaExcludedFromCommitteeSitting ∨
    (p.committeePublicExclusionReasonable ∧
     p.committeePublicExclusionJustifiedInOpenAndDemocraticSociety))

theorem section118_legislative_business_and_sittings_must_be_open_to_public
    (p : ProvincialLegislaturePublicAccess) (h : p.valid) :
    p.legislatureAndCommitteeSittingsOpenToPublicIncludingMedia := h.1

theorem section118_reasonable_access_and_security_measures_are_permitted
    (p : ProvincialLegislaturePublicAccess) (h : p.valid) :
    p.reasonableMeasuresMayRegulatePublicAndMediaAccess ∧
    p.reasonableMeasuresMayProvideForSearchingAnyPerson ∧
    p.reasonableMeasuresMayProvideForRefusalOfEntryWhereAppropriate ∧
    p.reasonableMeasuresMayProvideForRemovalWhereAppropriate := by
  rcases h with ⟨_, hAccess, hSearch, hRefusal, hRemoval, _⟩
  exact ⟨hAccess, hSearch, hRefusal, hRemoval⟩

theorem section118_committee_public_exclusion_requires_justification
    (p : ProvincialLegislaturePublicAccess) (h : p.valid) :
    ¬ p.publicIncludingMediaExcludedFromCommitteeSitting ∨
      (p.committeePublicExclusionReasonable ∧
       p.committeePublicExclusionJustifiedInOpenAndDemocraticSociety) :=
  h.2.2.2.2.2

/-- Section 118(2): the legislature must facilitate public involvement in
its legislative and other processes and those of its committees. -/
structure ProvincialLegislaturePublicInvolvement where
  facilitatesPublicInvolvementInLegislativeAndOtherProcesses : Prop

def ProvincialLegislaturePublicInvolvement.valid
    (p : ProvincialLegislaturePublicInvolvement) : Prop :=
  p.facilitatesPublicInvolvementInLegislativeAndOtherProcesses

theorem section118_legislature_must_facilitate_public_involvement
    (p : ProvincialLegislaturePublicInvolvement) (h : p.valid) :
    p.facilitatesPublicInvolvementInLegislativeAndOtherProcesses := h

/-- Section 118(2), as interpreted in Doctors for Life: when the legislature
has a public-involvement facilitation duty, it must provide a meaningful
opportunity and measures enabling the public to use that opportunity.
This judicial procedural floor is kept distinct from the enacted sentence. -/
structure DoctorsForLifePublicParticipation where
  meaningfulOpportunityProvided : Prop
  measuresEnableUseOfOpportunity : Prop

def DoctorsForLifePublicParticipation.valid
    (p : ProvincialLegislaturePublicInvolvement)
    (d : DoctorsForLifePublicParticipation) : Prop :=
  p.facilitatesPublicInvolvementInLegislativeAndOtherProcesses →
    (d.meaningfulOpportunityProvided ∧ d.measuresEnableUseOfOpportunity)

theorem doctors_for_life_provincial_legislature_requires_meaningful_opportunity
    (p : ProvincialLegislaturePublicInvolvement)
    (d : DoctorsForLifePublicParticipation)
    (hPublicInvolvement : p.valid)
    (hDoctrine : d.valid p) :
    d.meaningfulOpportunityProvided ∧ d.measuresEnableUseOfOpportunity :=
  hDoctrine hPublicInvolvement

/-- Aggregate Chapter 6 openness, privilege and public-access model. -/
structure ProvincialLegislatureOpennessAndPrivilege where
  internalArrangements : ProvincialLegislatureInternalArrangements
  privilege : ProvincialLegislaturePrivilege
  publicAccess : ProvincialLegislaturePublicAccess
  publicInvolvement : ProvincialLegislaturePublicInvolvement

def ProvincialLegislatureOpennessAndPrivilege.valid
    (p : ProvincialLegislatureOpennessAndPrivilege) : Prop :=
  p.internalArrangements.valid ∧
  p.privilege.valid ∧
  p.publicAccess.valid ∧
  p.publicInvolvement.valid

/-! ## Sections 119–120: clause-specific provincial Bill controls

The earlier section-level models above are retained for compatibility. These
refinements separate the general introducer class from the money-Bill
restriction, and distinguish the four classification grounds from the
closed ancillary-matter list in section 120(2).
-/

/-- Section 119(1): the exhaustive classes of persons/bodies permitted to
introduce a provincial Bill. -/
inductive ProvincialBillIntroducer where
  | executiveCouncilMember
  | legislatureCommittee
  | legislatureMember
  deriving DecidableEq, Repr

/-- Section 119(1): only the Executive Council member responsible for
provincial financial matters may introduce a money Bill. -/
structure ProvincialBillIntroductionEligibility where
  introducer : ProvincialBillIntroducer
  isMoneyBill : Prop
  introducedByFinanceMEC : Prop

def ProvincialBillIntroductionEligibility.valid
    (b : ProvincialBillIntroductionEligibility) : Prop :=
  b.isMoneyBill →
    (b.introducer = .executiveCouncilMember ∧ b.introducedByFinanceMEC)

theorem section119_only_enumerated_introducers_are_permitted
    (b : ProvincialBillIntroductionEligibility) :
    b.introducer = .executiveCouncilMember ∨
    b.introducer = .legislatureCommittee ∨
    b.introducer = .legislatureMember := by
  cases b.introducer <;> simp

theorem section119_money_bill_requires_finance_mec
    (b : ProvincialBillIntroductionEligibility)
    (h : b.valid) (hMoney : b.isMoneyBill) :
    b.introducer = .executiveCouncilMember ∧ b.introducedByFinanceMEC :=
  h hMoney

/-- The finance-MEC restriction is not silently imposed on non-money Bills. -/
def section119_nonmoney_bill_by_legislature_member :
    ProvincialBillIntroductionEligibility where
  introducer := .legislatureMember
  isMoneyBill := False
  introducedByFinanceMEC := False

theorem section119_nonmoney_bill_need_not_be_introduced_by_finance_mec :
    section119_nonmoney_bill_by_legislature_member.valid ∧
    section119_nonmoney_bill_by_legislature_member.introducer =
      .legislatureMember := by
  constructor
  · simp [ProvincialBillIntroductionEligibility.valid,
      section119_nonmoney_bill_by_legislature_member]
  · rfl

/-- A money Bill introduced by a committee is an explicit invalid case. -/
def section119_money_bill_by_committee :
    ProvincialBillIntroductionEligibility where
  introducer := .legislatureCommittee
  isMoneyBill := True
  introducedByFinanceMEC := False

theorem section119_committee_cannot_introduce_money_bill :
    ¬ section119_money_bill_by_committee.valid := by
  simp [ProvincialBillIntroductionEligibility.valid,
    section119_money_bill_by_committee]

/-- Section 120(1): the four independent textual grounds for classifying a
provincial Bill as a money Bill. -/
structure ProvincialMoneyBillClassification where
  appropriatesMoney : Prop
  imposesProvincialTaxLevyDutyOrSurcharge : Prop
  abolishesReducesOrGrantsExemptionFromProvincialTax : Prop
  authorisesDirectChargeAgainstProvincialRevenueFund : Prop

def ProvincialMoneyBillClassification.isMoneyBill
    (b : ProvincialMoneyBillClassification) : Prop :=
  b.appropriatesMoney ∨
  b.imposesProvincialTaxLevyDutyOrSurcharge ∨
  b.abolishesReducesOrGrantsExemptionFromProvincialTax ∨
  b.authorisesDirectChargeAgainstProvincialRevenueFund

theorem section120_money_bill_classification_has_four_express_grounds
    (b : ProvincialMoneyBillClassification) :
    b.isMoneyBill =
      (b.appropriatesMoney ∨
       b.imposesProvincialTaxLevyDutyOrSurcharge ∨
       b.abolishesReducesOrGrantsExemptionFromProvincialTax ∨
       b.authorisesDirectChargeAgainstProvincialRevenueFund) := by
  rfl

/-- Section 120(2): the four permitted ancillary matter classes form a
closed catalogue. The enum is intentionally closed; it does not decide
whether a real provision is legally incidental or within a tax category. -/
inductive ProvincialMoneyBillAncillaryMatter where
  | subordinateMatterIncidentalToAppropriation
  | impositionAbolitionOrReductionOfProvincialTax
  | exemptionFromProvincialTax
  | authorisationOfDirectChargeAgainstProvincialRevenueFund
  deriving DecidableEq, Repr

def permittedProvincialMoneyBillAncillaryMatters :
    List ProvincialMoneyBillAncillaryMatter :=
  [ .subordinateMatterIncidentalToAppropriation
  , .impositionAbolitionOrReductionOfProvincialTax
  , .exemptionFromProvincialTax
  , .authorisationOfDirectChargeAgainstProvincialRevenueFund ]

theorem section120_ancillary_matter_catalogue_is_closed_and_complete :
    permittedProvincialMoneyBillAncillaryMatters.length = 4 ∧
    permittedProvincialMoneyBillAncillaryMatters.Nodup := by
  constructor <;> decide

/-- The Bill's ancillary items are explicitly represented as a list. No
matter outside the closed catalogue may be included, and the separate
provincial-Act amendment procedure remains mandatory. -/
structure ProvincialMoneyBillScopeAndProcedure where
  moneyBill : ProvincialMoneyBillClassification
  ancillaryMatters : List ProvincialMoneyBillAncillaryMatter
  otherMatterIncluded : Prop
  provincialActProvidesAmendmentProcedure : Prop

def ProvincialMoneyBillScopeAndProcedure.valid
    (b : ProvincialMoneyBillScopeAndProcedure) : Prop :=
  b.moneyBill.isMoneyBill ∧
  b.ancillaryMatters ⊆ permittedProvincialMoneyBillAncillaryMatters ∧
  ¬ b.otherMatterIncluded ∧
  b.provincialActProvidesAmendmentProcedure

theorem section120_money_bill_must_be_confined_to_permitted_matter
    (b : ProvincialMoneyBillScopeAndProcedure) (h : b.valid) :
    b.moneyBill.isMoneyBill ∧
    b.ancillaryMatters ⊆ permittedProvincialMoneyBillAncillaryMatters ∧
    ¬ b.otherMatterIncluded := by
  exact ⟨h.1, h.2.1, h.2.2.1⟩

theorem section120_each_ancillary_matter_must_be_in_closed_catalogue
    (b : ProvincialMoneyBillScopeAndProcedure) (h : b.valid)
    (matter : ProvincialMoneyBillAncillaryMatter)
    (hIncluded : matter ∈ b.ancillaryMatters) :
    matter ∈ permittedProvincialMoneyBillAncillaryMatters :=
  h.2.1 hIncluded

theorem section120_provincial_act_must_provide_amendment_procedure
    (b : ProvincialMoneyBillScopeAndProcedure) (h : b.valid) :
    b.provincialActProvidesAmendmentProcedure := h.2.2.2

/-- Section 120(1.1): an appropriation is independently sufficient
to classify a provincial Bill as a money Bill. -/
def section120_appropriation_money_bill : ProvincialMoneyBillClassification where
  appropriatesMoney := True
  imposesProvincialTaxLevyDutyOrSurcharge := False
  abolishesReducesOrGrantsExemptionFromProvincialTax := False
  authorisesDirectChargeAgainstProvincialRevenueFund := False

theorem section120_appropriation_is_money_bill :
    section120_appropriation_money_bill.isMoneyBill := by
  simp [ProvincialMoneyBillClassification.isMoneyBill,
    section120_appropriation_money_bill]

/-- Section 120(1.2): imposing a provincial tax, levy, duty or surcharge
is an independent money-Bill ground. -/
def section120_tax_imposition_money_bill : ProvincialMoneyBillClassification where
  appropriatesMoney := False
  imposesProvincialTaxLevyDutyOrSurcharge := True
  abolishesReducesOrGrantsExemptionFromProvincialTax := False
  authorisesDirectChargeAgainstProvincialRevenueFund := False

theorem section120_tax_imposition_is_money_bill :
    section120_tax_imposition_money_bill.isMoneyBill := by
  simp [ProvincialMoneyBillClassification.isMoneyBill,
    section120_tax_imposition_money_bill]

/-- Section 120(1.3): abolition, reduction or exemption is a distinct
money-Bill ground. -/
def section120_tax_reduction_or_exemption_money_bill :
    ProvincialMoneyBillClassification where
  appropriatesMoney := False
  imposesProvincialTaxLevyDutyOrSurcharge := False
  abolishesReducesOrGrantsExemptionFromProvincialTax := True
  authorisesDirectChargeAgainstProvincialRevenueFund := False

theorem section120_tax_reduction_or_exemption_is_money_bill :
    section120_tax_reduction_or_exemption_money_bill.isMoneyBill := by
  simp [ProvincialMoneyBillClassification.isMoneyBill,
    section120_tax_reduction_or_exemption_money_bill]

/-- Section 120(1.4): authorising a direct charge against the Provincial
Revenue Fund is the fourth independent money-Bill ground. -/
def section120_direct_charge_money_bill : ProvincialMoneyBillClassification where
  appropriatesMoney := False
  imposesProvincialTaxLevyDutyOrSurcharge := False
  abolishesReducesOrGrantsExemptionFromProvincialTax := False
  authorisesDirectChargeAgainstProvincialRevenueFund := True

theorem section120_direct_charge_is_money_bill :
    section120_direct_charge_money_bill.isMoneyBill := by
  simp [ProvincialMoneyBillClassification.isMoneyBill,
    section120_direct_charge_money_bill]

/-- A Bill meeting none of the four enumerated grounds is not a money
Bill under the Section 120(1) classification. -/
def section120_no_ground_non_money_bill : ProvincialMoneyBillClassification where
  appropriatesMoney := False
  imposesProvincialTaxLevyDutyOrSurcharge := False
  abolishesReducesOrGrantsExemptionFromProvincialTax := False
  authorisesDirectChargeAgainstProvincialRevenueFund := False

theorem section120_no_ground_is_not_money_bill :
    ¬ section120_no_ground_non_money_bill.isMoneyBill := by
  simp [ProvincialMoneyBillClassification.isMoneyBill,
    section120_no_ground_non_money_bill]

/-- Each of the four Section 120(2) ancillary categories is present in the
closed catalogue. -/
theorem section120_subordinate_appropriation_is_permitted_ancillary :
    ProvincialMoneyBillAncillaryMatter.subordinateMatterIncidentalToAppropriation ∈
      permittedProvincialMoneyBillAncillaryMatters := by
  decide

theorem section120_tax_change_is_permitted_ancillary :
    ProvincialMoneyBillAncillaryMatter.impositionAbolitionOrReductionOfProvincialTax ∈
      permittedProvincialMoneyBillAncillaryMatters := by
  decide

theorem section120_tax_exemption_is_permitted_ancillary :
    ProvincialMoneyBillAncillaryMatter.exemptionFromProvincialTax ∈
      permittedProvincialMoneyBillAncillaryMatters := by
  decide

theorem section120_direct_charge_is_permitted_ancillary :
    ProvincialMoneyBillAncillaryMatter.authorisationOfDirectChargeAgainstProvincialRevenueFund ∈
      permittedProvincialMoneyBillAncillaryMatters := by
  decide

/-- A fully compliant Section 120 scope witness: one enumerated money-Bill
ground, only catalogue-listed ancillary matters, no other matter, and the
mandatory provincial-Act amendment procedure. -/
def section120_compliant_money_bill_scope : ProvincialMoneyBillScopeAndProcedure where
  moneyBill := section120_appropriation_money_bill
  ancillaryMatters := permittedProvincialMoneyBillAncillaryMatters
  otherMatterIncluded := False
  provincialActProvidesAmendmentProcedure := True

theorem section120_compliant_money_bill_scope_is_valid :
    section120_compliant_money_bill_scope.valid := by
  unfold ProvincialMoneyBillScopeAndProcedure.valid
  constructor
  · exact section120_appropriation_is_money_bill
  · constructor
    · intro matter hIncluded
      exact hIncluded
    · constructor
      · simp [section120_compliant_money_bill_scope]
      · trivial

/-- A money Bill containing a non-ancillary other matter is invalid. -/
def section120_scope_with_other_matter : ProvincialMoneyBillScopeAndProcedure where
  moneyBill := section120_appropriation_money_bill
  ancillaryMatters := permittedProvincialMoneyBillAncillaryMatters
  otherMatterIncluded := True
  provincialActProvidesAmendmentProcedure := True

theorem section120_other_matter_is_forbidden :
    ¬ section120_scope_with_other_matter.valid := by
  intro hValid
  exact hValid.2.2.1 trivial

/-- A provincial Act that omits the required money-Bill amendment procedure
does not satisfy Section 120(3). -/
def section120_scope_without_amendment_procedure :
    ProvincialMoneyBillScopeAndProcedure where
  moneyBill := section120_appropriation_money_bill
  ancillaryMatters := permittedProvincialMoneyBillAncillaryMatters
  otherMatterIncluded := False
  provincialActProvidesAmendmentProcedure := False

theorem section120_amendment_procedure_is_mandatory :
    ¬ section120_scope_without_amendment_procedure.valid := by
  intro hValid
  exact hValid.2.2.2

/-! ## Sections 121–124: clause-specific assent, challenge, publication and custody

These refinements expose the decision points and numerical/time conditions
directly. They model constitutional rules, not whether a real-world Premier,
legislature or court has satisfied them.
-/

/-- Section 121: the constitutionally available Premier decision at each
stage of the provincial Bill assent sequence. -/
inductive ProvincialPremierBillDecision where
  | assentAndSign
  | returnForReconsideration
  | referToConstitutionalCourt
  deriving DecidableEq, Repr

structure ProvincialBillReconsideration where
  hasConstitutionalityReservations : Prop
  initialDecision : ProvincialPremierBillDecision
  reservationsFullyAccommodated : Prop
  reconsiderationDecision : ProvincialPremierBillDecision
  courtHasFoundBillConstitutional : Prop
  postCourtDecision : ProvincialPremierBillDecision

def ProvincialBillReconsideration.valid
    (b : ProvincialBillReconsideration) : Prop :=
  (b.hasConstitutionalityReservations →
    (b.initialDecision = .assentAndSign ∨
     b.initialDecision = .returnForReconsideration)) ∧
  (¬ b.hasConstitutionalityReservations →
    b.initialDecision = .assentAndSign) ∧
  (b.initialDecision = .returnForReconsideration →
    (b.reservationsFullyAccommodated →
      b.reconsiderationDecision = .assentAndSign) ∧
    (¬ b.reservationsFullyAccommodated →
      (b.reconsiderationDecision = .assentAndSign ∨
       b.reconsiderationDecision = .referToConstitutionalCourt))) ∧
  (b.reconsiderationDecision = .referToConstitutionalCourt ∧
    b.courtHasFoundBillConstitutional →
      b.postCourtDecision = .assentAndSign)

theorem section121_reservations_require_assent_or_reconsideration
    (b : ProvincialBillReconsideration) (h : b.valid)
    (hReservations : b.hasConstitutionalityReservations) :
    b.initialDecision = .assentAndSign ∨
      b.initialDecision = .returnForReconsideration :=
  h.1 hReservations

theorem section121_no_reservations_require_assent_and_signature
    (b : ProvincialBillReconsideration) (h : b.valid)
    (hNoReservations : ¬ b.hasConstitutionalityReservations) :
    b.initialDecision = .assentAndSign :=
  h.2.1 hNoReservations

theorem section121_accommodated_reservations_require_assent
    (b : ProvincialBillReconsideration) (h : b.valid)
    (hReturned : b.initialDecision = .returnForReconsideration)
    (hAccommodated : b.reservationsFullyAccommodated) :
    b.reconsiderationDecision = .assentAndSign :=
  (h.2.2.1 hReturned).1 hAccommodated

theorem section121_unaccommodated_reservations_allow_assent_or_court_referral
    (b : ProvincialBillReconsideration) (h : b.valid)
    (hReturned : b.initialDecision = .returnForReconsideration)
    (hNotAccommodated : ¬ b.reservationsFullyAccommodated) :
    b.reconsiderationDecision = .assentAndSign ∨
      b.reconsiderationDecision = .referToConstitutionalCourt :=
  (h.2.2.1 hReturned).2 hNotAccommodated

theorem section121_constitutional_court_finding_requires_assent
    (b : ProvincialBillReconsideration) (h : b.valid)
    (hReferral : b.reconsiderationDecision = .referToConstitutionalCourt)
    (hConstitutional : b.courtHasFoundBillConstitutional) :
    b.postCourtDecision = .assentAndSign :=
  h.2.2.2 ⟨hReferral, hConstitutional⟩

/-- Section 122(1): an application may seek invalidity of all or part
of a provincial Act on the ground that it is unconstitutional. -/
inductive ProvincialActChallengeScope where
  | wholeAct
  | partOfAct
  deriving DecidableEq, Repr

/-- Section 122(1)–(2): application purpose, applicant status, support
threshold and filing window are all represented as distinct conditions. -/
structure ProvincialActChallengeEligibility where
  applicationSeeksDeclarationOfInvalidity : Prop
  groundIsUnconstitutionality : Prop
  scope : ProvincialActChallengeScope
  applicantsAreLegislatureMembers : Prop
  applicants : Nat
  totalLegislatureMembers : Nat
  daysAfterPremierAssent : Nat

def ProvincialActChallengeEligibility.eligible
    (c : ProvincialActChallengeEligibility) : Prop :=
  c.applicationSeeksDeclarationOfInvalidity ∧
  c.groundIsUnconstitutionality ∧
  c.applicantsAreLegislatureMembers ∧
  0 < c.totalLegislatureMembers ∧
  c.applicants ≤ c.totalLegislatureMembers ∧
  c.applicants * 5 ≥ c.totalLegislatureMembers ∧
  c.daysAfterPremierAssent ≤ 30

theorem section122_application_must_seek_invalidity_for_unconstitutionality
    (c : ProvincialActChallengeEligibility) (h : c.eligible) :
    c.applicationSeeksDeclarationOfInvalidity ∧
    c.groundIsUnconstitutionality :=
  ⟨h.1, h.2.1⟩

theorem section122_eligibility_requires_member_applicants
    (c : ProvincialActChallengeEligibility) (h : c.eligible) :
    c.applicantsAreLegislatureMembers := h.2.2.1

theorem section122_eligibility_requires_positive_membership_and_valid_applicant_count
    (c : ProvincialActChallengeEligibility) (h : c.eligible) :
    0 < c.totalLegislatureMembers ∧
    c.applicants ≤ c.totalLegislatureMembers :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

theorem section122_eligibility_requires_at_least_twenty_percent
    (c : ProvincialActChallengeEligibility) (h : c.eligible) :
    c.applicants * 5 ≥ c.totalLegislatureMembers := h.2.2.2.2.2.1

theorem section122_eligibility_requires_thirty_day_filing
    (c : ProvincialActChallengeEligibility) (h : c.eligible) :
    c.daysAfterPremierAssent ≤ 30 := h.2.2.2.2.2.2

/-- At the 20% threshold, an application on day 30 is eligible. -/
def section122_twenty_percent_on_day_30 :
    ProvincialActChallengeEligibility where
  applicationSeeksDeclarationOfInvalidity := True
  groundIsUnconstitutionality := True
  scope := .wholeAct
  applicantsAreLegislatureMembers := True
  applicants := 20
  totalLegislatureMembers := 100
  daysAfterPremierAssent := 30

theorem section122_twenty_percent_on_day_30_is_eligible :
    section122_twenty_percent_on_day_30.eligible := by
  simp [ProvincialActChallengeEligibility.eligible,
    section122_twenty_percent_on_day_30]

/-- Nineteen percent does not meet the minimum support threshold. -/
def section122_nineteen_percent_on_day_30 :
    ProvincialActChallengeEligibility where
  applicationSeeksDeclarationOfInvalidity := True
  groundIsUnconstitutionality := True
  scope := .partOfAct
  applicantsAreLegislatureMembers := True
  applicants := 19
  totalLegislatureMembers := 100
  daysAfterPremierAssent := 30

theorem section122_nineteen_percent_is_ineligible :
    ¬ section122_nineteen_percent_on_day_30.eligible := by
  simp [ProvincialActChallengeEligibility.eligible,
    section122_nineteen_percent_on_day_30]

/-- Day 31 is outside the filing window even where the support threshold is
met. -/
def section122_twenty_percent_on_day_31 :
    ProvincialActChallengeEligibility where
  applicationSeeksDeclarationOfInvalidity := True
  groundIsUnconstitutionality := True
  scope := .wholeAct
  applicantsAreLegislatureMembers := True
  applicants := 20
  totalLegislatureMembers := 100
  daysAfterPremierAssent := 31

theorem section122_day_31_is_ineligible :
    ¬ section122_twenty_percent_on_day_31.eligible := by
  simp [ProvincialActChallengeEligibility.eligible,
    section122_twenty_percent_on_day_31]

/-- Section 122(3)–(4): the Court's powers are discretionary. The model
separates availability of the power from its actual exercise and records
the distinct preconditions for interim suspension and costs. -/
structure ProvincialActChallengeDiscretion where
  interestsOfJusticeRequireSuspension : Prop
  reasonableProspectOfSuccess : Prop
  courtMayOrderSuspension : Prop
  courtOrdersSuspension : Prop
  applicationUnsuccessful : Prop
  applicationHadNoReasonableProspect : Prop
  courtMayOrderCostsAgainstApplicants : Prop
  courtOrdersCostsAgainstApplicants : Prop

def ProvincialActChallengeDiscretion.valid
    (c : ProvincialActChallengeDiscretion) : Prop :=
  ((c.interestsOfJusticeRequireSuspension ∧ c.reasonableProspectOfSuccess) →
    c.courtMayOrderSuspension) ∧
  (c.courtOrdersSuspension →
    (c.interestsOfJusticeRequireSuspension ∧ c.reasonableProspectOfSuccess)) ∧
  ((c.applicationUnsuccessful ∧ c.applicationHadNoReasonableProspect) →
    c.courtMayOrderCostsAgainstApplicants) ∧
  (c.courtOrdersCostsAgainstApplicants →
    (c.applicationUnsuccessful ∧ c.applicationHadNoReasonableProspect))

theorem section122_interim_suspension_power_available_when_both_conditions_met
    (c : ProvincialActChallengeDiscretion) (h : c.valid)
    (hInterests : c.interestsOfJusticeRequireSuspension)
    (hProspect : c.reasonableProspectOfSuccess) :
    c.courtMayOrderSuspension :=
  h.1 ⟨hInterests, hProspect⟩

theorem section122_interim_suspension_order_requires_both_conditions
    (c : ProvincialActChallengeDiscretion) (h : c.valid)
    (hOrder : c.courtOrdersSuspension) :
    c.interestsOfJusticeRequireSuspension ∧ c.reasonableProspectOfSuccess :=
  h.2.1 hOrder

theorem section122_costs_power_available_only_after_unsuccessful_application_without_reasonable_prospect
    (c : ProvincialActChallengeDiscretion) (h : c.valid)
    (hUnsuccessful : c.applicationUnsuccessful)
    (hNoProspect : c.applicationHadNoReasonableProspect) :
    c.courtMayOrderCostsAgainstApplicants :=
  h.2.2.1 ⟨hUnsuccessful, hNoProspect⟩

theorem section122_costs_order_requires_unsuccessful_application_without_reasonable_prospect
    (c : ProvincialActChallengeDiscretion) (h : c.valid)
    (hOrder : c.courtOrdersCostsAgainstApplicants) :
    c.applicationUnsuccessful ∧ c.applicationHadNoReasonableProspect :=
  h.2.2.2 hOrder

/-- Section 123: a Bill passed by the provincial legislature becomes
a provincial Act when the Premier assents to and signs it. The Act must be
published promptly and takes effect on publication unless it specifies
another effective date. Dates are abstract ordered day numbers. -/
structure ProvincialActCommencement where
  billPassedByProvincialLegislature : Prop
  premierAssentedAndSigned : Prop
  becomesProvincialAct : Prop
  publishedPromptly : Prop
  publicationDay : Nat
  actSpecifiedEffectiveDay : Option Nat
  actualEffectiveDay : Nat

def ProvincialActCommencement.valid (a : ProvincialActCommencement) : Prop :=
  (a.becomesProvincialAct ↔
    (a.billPassedByProvincialLegislature ∧ a.premierAssentedAndSigned)) ∧
  (a.becomesProvincialAct → a.publishedPromptly) ∧
  (a.becomesProvincialAct →
    a.actualEffectiveDay =
      (a.actSpecifiedEffectiveDay.getD a.publicationDay))

theorem section123_assented_and_signed_bill_becomes_provincial_act
    (a : ProvincialActCommencement) (h : a.valid)
    (hPassed : a.billPassedByProvincialLegislature)
    (hAssented : a.premierAssentedAndSigned) :
    a.becomesProvincialAct :=
  h.1.mpr ⟨hPassed, hAssented⟩

theorem section123_provincial_act_must_be_published_promptly
    (a : ProvincialActCommencement) (h : a.valid)
    (hAct : a.becomesProvincialAct) :
    a.publishedPromptly :=
  h.2.1 hAct

theorem section123_effective_day_is_publication_or_act_specified_date
    (a : ProvincialActCommencement) (h : a.valid)
    (hAct : a.becomesProvincialAct) :
    a.actualEffectiveDay =
      (a.actSpecifiedEffectiveDay.getD a.publicationDay) :=
  h.2.2 hAct

/-- Without an Act-specified date, commencement defaults to publication. -/
def section123_publication_default_commencement :
    ProvincialActCommencement where
  billPassedByProvincialLegislature := True
  premierAssentedAndSigned := True
  becomesProvincialAct := True
  publishedPromptly := True
  publicationDay := 100
  actSpecifiedEffectiveDay := none
  actualEffectiveDay := 100

theorem section123_default_commencement_is_publication_day :
    section123_publication_default_commencement.valid ∧
    section123_publication_default_commencement.actualEffectiveDay = 100 := by
  constructor
  · simp [ProvincialActCommencement.valid,
      section123_publication_default_commencement]
  · rfl

/-- An Act-specified date displaces the publication-day default. -/
def section123_act_specified_commencement :
    ProvincialActCommencement where
  billPassedByProvincialLegislature := True
  premierAssentedAndSigned := True
  becomesProvincialAct := True
  publishedPromptly := True
  publicationDay := 100
  actSpecifiedEffectiveDay := some 120
  actualEffectiveDay := 120

theorem section123_act_specified_date_controls_commencement :
    section123_act_specified_commencement.valid ∧
    section123_act_specified_commencement.actualEffectiveDay = 120 := by
  constructor
  · simp [ProvincialActCommencement.valid,
      section123_act_specified_commencement]
  · rfl

/-- Section 124: evidentiary status and post-publication custody are
separate obligations attached to the signed copy of the provincial Act. -/
structure ProvincialActSignedCopy where
  signedCopyExists : Prop
  signedCopyIsConclusiveEvidence : Prop
  publicationHasOccurred : Prop
  entrustedToConstitutionalCourt : Prop

def ProvincialActSignedCopy.valid (a : ProvincialActSignedCopy) : Prop :=
  a.signedCopyExists ∧ a.signedCopyIsConclusiveEvidence ∧
  (a.publicationHasOccurred → a.entrustedToConstitutionalCourt)

theorem section124_signed_copy_is_conclusive_evidence
    (a : ProvincialActSignedCopy) (h : a.valid) :
    a.signedCopyIsConclusiveEvidence := h.2.1

theorem section124_published_signed_copy_must_be_entrusted
    (a : ProvincialActSignedCopy) (h : a.valid)
    (hPublished : a.publicationHasOccurred) :
    a.entrustedToConstitutionalCourt := h.2.2 hPublished


end SouthAfricaConstitution.Provinces


namespace SouthAfricaConstitution.Provinces

theorem section146_5_provincial_law_prevails_only_when_subsections_2_and_3_do_not_apply
    (c : NationalProvincialConflictTest)
    (h : c.provincialLawPrevails) :
    c.schedule4FunctionalArea ∧
      ¬ c.subsection2GroundApplies ∧
      ¬ c.subsection3GroundApplies :=
  ⟨h.1, h.2.1, h.2.2⟩

/-- An Act-based national law with an established section 146(2) ground
but no NCOP approval and no deemed approval does not automatically confer
provincial precedence under subsection (5). -/
def section146_act_law_ground_without_ncop_approval :
    NationalProvincialConflictTest where
  schedule4FunctionalArea := True
  nationalLawAppliesUniformlyCountrywide := True
  provincialIndividualRegulationIneffective := True
  nationalUniformityRequired := False
  uniformityInstrument := none
  necessaryForNationalSecurity := False
  necessaryForEconomicUnity := False
  necessaryToProtectCommonMarketMobility := False
  necessaryToPromoteCrossBoundaryEconomicActivity := False
  necessaryToPromoteEqualOpportunityOrServiceAccess := False
  necessaryToProtectEnvironment := False
  aimedAtPreventingUnreasonableProvincialAction := False
  provincialInterestPrejudiced := none
  prejudiceAffectsAnotherProvinceOrCountry := False
  provincialActionImpairsNationalEconomicPolicy := False
  isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct := True
  ncopApprovalObtained := False
  lawReferredToNCOP := True
  ncopDecisionReached := True
  daysAfterFirstSittingFollowingReferral := 0
  ncopDecisionRejected := True
  rejectionReasonsForwarded := False
  rejectionReasonsForwardedToReferringAuthority := False
  daysToForwardReasonsAfterRejection := 0
  necessityDisputeConcernsSubsection2cPurpose := False
  necessityDisputeComesBeforeCourt := False
  courtGivesDueRegardToNCOPApprovalOrRejection := False

theorem section146_subsection2_individual_provincial_ineffectiveness_is_ground :
    section146_act_law_ground_without_ncop_approval.subsection2GroundApplies := by
  simp [NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    section146_act_law_ground_without_ncop_approval]

theorem section146_missing_ncop_approval_is_not_itself_provincial_precedence :
    section146_act_law_ground_without_ncop_approval.precedenceGroundApplies ∧
    ¬ section146_act_law_ground_without_ncop_approval.ncopApprovalCondition ∧
    ¬ section146_act_law_ground_without_ncop_approval.nationalLawPrevails ∧
    ¬ section146_act_law_ground_without_ncop_approval.provincialLawPrevails ∧
    section146_act_law_ground_without_ncop_approval.noPrecedenceEstablished := by
  simp [section146_act_law_ground_without_ncop_approval,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection3GroundApplies,
    NationalProvincialConflictTest.precedenceGroundApplies,
    NationalProvincialConflictTest.ncopApprovalCondition,
    NationalProvincialConflictTest.nationalLawPrevails,
    NationalProvincialConflictTest.provincialLawPrevails,
    NationalProvincialConflictTest.noPrecedenceEstablished]

/-- Each of the three subsection 3(a) protected-interest categories is a
separate typed witness for the prejudice route. -/
def section146_subsection3_economic_prejudice :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    aimedAtPreventingUnreasonableProvincialAction := True
    provincialInterestPrejudiced := some .economic
    prejudiceAffectsAnotherProvinceOrCountry := True }

theorem section146_subsection3_economic_prejudice_is_ground :
    section146_subsection3_economic_prejudice.subsection3GroundApplies := by
  simp [NationalProvincialConflictTest.subsection3GroundApplies,
    section146_subsection3_economic_prejudice,
    section146_act_law_ground_without_ncop_approval]

def section146_subsection3_health_prejudice :
    NationalProvincialConflictTest :=
  { section146_subsection3_economic_prejudice with
    provincialInterestPrejudiced := some .health }

theorem section146_subsection3_health_prejudice_is_ground :
    section146_subsection3_health_prejudice.subsection3GroundApplies := by
  simp [NationalProvincialConflictTest.subsection3GroundApplies,
    section146_subsection3_health_prejudice,
    section146_subsection3_economic_prejudice,
    section146_act_law_ground_without_ncop_approval]

def section146_subsection3_security_prejudice :
    NationalProvincialConflictTest :=
  { section146_subsection3_economic_prejudice with
    provincialInterestPrejudiced := some .security }

theorem section146_subsection3_security_prejudice_is_ground :
    section146_subsection3_security_prejudice.subsection3GroundApplies := by
  simp [NationalProvincialConflictTest.subsection3GroundApplies,
    section146_subsection3_security_prejudice,
    section146_subsection3_economic_prejudice,
    section146_act_law_ground_without_ncop_approval]

/-- Prejudice confined to the acting province does not satisfy subsection
3(a), even if the affected interest is economic, health or security. -/
def section146_subsection3_prejudice_confined_to_acting_province :
    NationalProvincialConflictTest :=
  { section146_subsection3_economic_prejudice with
    prejudiceAffectsAnotherProvinceOrCountry := False }

theorem section146_subsection3_prejudice_confined_to_acting_province_is_not_ground :
    ¬ section146_subsection3_prejudice_confined_to_acting_province.subsection3GroundApplies := by
  simp [NationalProvincialConflictTest.subsection3GroundApplies,
    section146_subsection3_prejudice_confined_to_acting_province,
    section146_subsection3_economic_prejudice,
    section146_act_law_ground_without_ncop_approval]

/-- Impairment of national economic policy is the distinct subsection
3(b) route, independently of the subsection 3(a) prejudice route. -/
def section146_subsection3_impedes_national_economic_policy :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    aimedAtPreventingUnreasonableProvincialAction := True
    provincialActionImpairsNationalEconomicPolicy := True }

theorem section146_subsection3_impedes_national_economic_policy_is_ground :
    section146_subsection3_impedes_national_economic_policy.subsection3GroundApplies := by
  simp [NationalProvincialConflictTest.subsection3GroundApplies,
    section146_subsection3_impedes_national_economic_policy,
    section146_act_law_ground_without_ncop_approval]

theorem section146_subsection3_prejudice_requires_unreasonable_action_purpose
    (c : NationalProvincialConflictTest)
    (h : c.subsection3GroundApplies) :
    c.aimedAtPreventingUnreasonableProvincialAction := h.1



/-- A 30-day period cannot create deemed NCOP approval for a law that was
never referred to the Council. -/
def section146_unreferred_law_after_thirty_days :
    NationalProvincialConflictTest where
  schedule4FunctionalArea := True
  nationalLawAppliesUniformlyCountrywide := True
  provincialIndividualRegulationIneffective := True
  nationalUniformityRequired := False
  uniformityInstrument := none
  necessaryForNationalSecurity := False
  necessaryForEconomicUnity := False
  necessaryToProtectCommonMarketMobility := False
  necessaryToPromoteCrossBoundaryEconomicActivity := False
  necessaryToPromoteEqualOpportunityOrServiceAccess := False
  necessaryToProtectEnvironment := False
  aimedAtPreventingUnreasonableProvincialAction := False
  provincialInterestPrejudiced := none
  prejudiceAffectsAnotherProvinceOrCountry := False
  provincialActionImpairsNationalEconomicPolicy := False
  isDelegatedLegislationMadeUnderActOfParliamentOrProvincialAct := True
  ncopApprovalObtained := False
  lawReferredToNCOP := False
  ncopDecisionReached := False
  daysAfterFirstSittingFollowingReferral := 30
  ncopDecisionRejected := False
  rejectionReasonsForwarded := False
  rejectionReasonsForwardedToReferringAuthority := False
  daysToForwardReasonsAfterRejection := 0
  necessityDisputeConcernsSubsection2cPurpose := False
  necessityDisputeComesBeforeCourt := False
  courtGivesDueRegardToNCOPApprovalOrRejection := False

theorem section146_no_referral_no_deemed_approval :
    ¬ section146_unreferred_law_after_thirty_days.ncopApprovalCondition := by
  simp [section146_unreferred_law_after_thirty_days,
    NationalProvincialConflictTest.ncopApprovalCondition]

/-- Each permitted subsection 2(b) instrument is represented as a distinct
member of the closed national-uniformity instrument catalogue. -/
def section146_uniformity_by_norms_and_standards :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    provincialIndividualRegulationIneffective := False
    nationalUniformityRequired := True
    uniformityInstrument := some .normsAndStandards }

theorem section146_uniformity_by_norms_and_standards_is_ground :
    section146_uniformity_by_norms_and_standards.subsection2GroundApplies := by
  simp [NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    section146_uniformity_by_norms_and_standards,
    section146_act_law_ground_without_ncop_approval]

def section146_uniformity_by_frameworks :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    provincialIndividualRegulationIneffective := False
    nationalUniformityRequired := True
    uniformityInstrument := some .frameworks }

theorem section146_uniformity_by_frameworks_is_ground :
    section146_uniformity_by_frameworks.subsection2GroundApplies := by
  simp [NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    section146_uniformity_by_frameworks,
    section146_act_law_ground_without_ncop_approval]

def section146_uniformity_by_national_policies :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    provincialIndividualRegulationIneffective := False
    nationalUniformityRequired := True
    uniformityInstrument := some .nationalPolicies }

theorem section146_uniformity_by_national_policies_is_ground :
    section146_uniformity_by_national_policies.subsection2GroundApplies := by
  simp [NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    section146_uniformity_by_national_policies,
    section146_act_law_ground_without_ncop_approval]

def section146_uniformity_required_without_enumerated_instrument :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    provincialIndividualRegulationIneffective := False
    nationalUniformityRequired := True
    uniformityInstrument := none }

theorem section146_uniformity_required_without_enumerated_instrument_is_not_ground :
    ¬ section146_uniformity_required_without_enumerated_instrument.subsection2GroundApplies := by
  simp [NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    section146_uniformity_required_without_enumerated_instrument,
    section146_act_law_ground_without_ncop_approval]

/-- Deemed approval applies at the inclusive thirty-day boundary after
referral when the Council has not reached a decision. -/
def section146_ncop_no_decision_at_day_30 :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    ncopDecisionReached := False
    daysAfterFirstSittingFollowingReferral := 30 }

theorem section146_ncop_no_decision_at_day_30_is_deemed_approved :
    section146_ncop_no_decision_at_day_30.ncopApprovalCondition := by
  simp [NationalProvincialConflictTest.ncopApprovalCondition,
    section146_ncop_no_decision_at_day_30,
    section146_act_law_ground_without_ncop_approval]

/-- Twenty-nine days without a decision is not yet deemed approval. -/
def section146_ncop_no_decision_at_day_29 :
    NationalProvincialConflictTest :=
  { section146_ncop_no_decision_at_day_30 with
    daysAfterFirstSittingFollowingReferral := 29 }

theorem section146_ncop_no_decision_at_day_29_is_not_deemed_approved :
    ¬ section146_ncop_no_decision_at_day_29.ncopApprovalCondition := by
  simp [NationalProvincialConflictTest.ncopApprovalCondition,
    section146_ncop_no_decision_at_day_29,
    section146_ncop_no_decision_at_day_30,
    section146_act_law_ground_without_ncop_approval]

/-- Reasons forwarded to the referring authority on day thirty satisfy
subsection (8)'s inclusive deadline. -/
def section146_rejection_reasons_to_referrer_on_day_30 :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    rejectionReasonsForwarded := True
    rejectionReasonsForwardedToReferringAuthority := True
    daysToForwardReasonsAfterRejection := 30 }

theorem section146_rejection_reasons_to_referrer_on_day_30_are_timely :
    section146_rejection_reasons_to_referrer_on_day_30.rejectionReasonsTimely := by
  simp [NationalProvincialConflictTest.rejectionReasonsTimely,
    section146_rejection_reasons_to_referrer_on_day_30,
    section146_act_law_ground_without_ncop_approval]

/-- Forwarding on day thirty-one misses subsection (8)'s deadline. -/
def section146_rejection_reasons_to_referrer_on_day_31 :
    NationalProvincialConflictTest :=
  { section146_rejection_reasons_to_referrer_on_day_30 with
    daysToForwardReasonsAfterRejection := 31 }

theorem section146_rejection_reasons_to_referrer_on_day_31_are_not_timely :
    ¬ section146_rejection_reasons_to_referrer_on_day_31.rejectionReasonsTimely := by
  simp [NationalProvincialConflictTest.rejectionReasonsTimely,
    section146_rejection_reasons_to_referrer_on_day_31,
    section146_rejection_reasons_to_referrer_on_day_30,
    section146_act_law_ground_without_ncop_approval]

/-- Sending reasons somewhere other than the authority that referred the
law does not satisfy subsection (8), even when the forwarding date is timely. -/
def section146_rejection_reasons_sent_to_wrong_authority :
    NationalProvincialConflictTest :=
  { section146_rejection_reasons_to_referrer_on_day_30 with
    rejectionReasonsForwarded := True
    rejectionReasonsForwardedToReferringAuthority := False
    daysToForwardReasonsAfterRejection := 10 }

theorem section146_rejection_reasons_sent_to_wrong_authority_are_not_timely :
    ¬ section146_rejection_reasons_sent_to_wrong_authority.rejectionReasonsTimely := by
  simp [NationalProvincialConflictTest.rejectionReasonsTimely,
    section146_rejection_reasons_sent_to_wrong_authority,
    section146_rejection_reasons_to_referrer_on_day_30,
    section146_act_law_ground_without_ncop_approval]

/-- A timely number of days alone cannot replace the duty to forward
reasons to the referring authority. -/
def section146_rejection_reasons_timely_number_without_forwarding :
    NationalProvincialConflictTest :=
  { section146_rejection_reasons_to_referrer_on_day_30 with
    rejectionReasonsForwarded := False
    rejectionReasonsForwardedToReferringAuthority := False }

theorem section146_rejection_reasons_timely_number_without_forwarding_is_invalid :
    ¬ section146_rejection_reasons_timely_number_without_forwarding.rejectionReasonsTimely := by
  simp [NationalProvincialConflictTest.rejectionReasonsTimely,
    section146_rejection_reasons_timely_number_without_forwarding,
    section146_rejection_reasons_to_referrer_on_day_30,
    section146_act_law_ground_without_ncop_approval]

/-- Actual NCOP approval after referral satisfies the subsection (6)/(7)
approval condition without relying on deemed approval. -/
def section146_ncop_actual_approval_after_referral :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    ncopApprovalObtained := True }

theorem section146_ncop_actual_approval_after_referral_is_approval_condition :
    section146_ncop_actual_approval_after_referral.ncopApprovalCondition := by
  simp [NationalProvincialConflictTest.ncopApprovalCondition,
    section146_ncop_actual_approval_after_referral,
    section146_act_law_ground_without_ncop_approval]

/-- Where neither subsection (2) nor subsection (3) applies within Schedule 4,
provincial legislation prevails under subsection (5). -/
def section146_no_national_precedence_ground :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    nationalLawAppliesUniformlyCountrywide := False
    provincialIndividualRegulationIneffective := False
    nationalUniformityRequired := False
    uniformityInstrument := none
    necessaryForNationalSecurity := False
    necessaryForEconomicUnity := False
    necessaryToProtectCommonMarketMobility := False
    necessaryToPromoteCrossBoundaryEconomicActivity := False
    necessaryToPromoteEqualOpportunityOrServiceAccess := False
    necessaryToProtectEnvironment := False
    aimedAtPreventingUnreasonableProvincialAction := False
    provincialInterestPrejudiced := none
    prejudiceAffectsAnotherProvinceOrCountry := False
    provincialActionImpairsNationalEconomicPolicy := False }

theorem section146_no_national_precedence_ground_gives_provincial_precedence :
    section146_no_national_precedence_ground.provincialLawPrevails := by
  simp [NationalProvincialConflictTest.provincialLawPrevails,
    NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    NationalProvincialConflictTest.subsection3GroundApplies,
    section146_no_national_precedence_ground,
    section146_act_law_ground_without_ncop_approval]

/-- A subsection (2) ground cannot create national precedence outside a
Schedule 4 functional area. -/
def section146_national_ground_outside_schedule4 :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    schedule4FunctionalArea := False }

theorem section146_national_ground_outside_schedule4_is_not_precedence :
    ¬ section146_national_ground_outside_schedule4.precedenceGroundApplies := by
  simp [NationalProvincialConflictTest.precedenceGroundApplies,
    NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    NationalProvincialConflictTest.subsection3GroundApplies,
    section146_national_ground_outside_schedule4,
    section146_act_law_ground_without_ncop_approval]

/-- A listed subsection (2) ground does not suffice when the national law
does not apply uniformly throughout the country. -/
def section146_subsection2_ground_without_national_uniformity :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    nationalLawAppliesUniformlyCountrywide := False }

theorem section146_subsection2_ground_without_national_uniformity_is_invalid :
    ¬ section146_subsection2_ground_without_national_uniformity.subsection2GroundApplies := by
  simp [NationalProvincialConflictTest.subsection2GroundApplies,
    NationalProvincialConflictTest.subsection2cPurposeApplies,
    section146_subsection2_ground_without_national_uniformity,
    section146_act_law_ground_without_ncop_approval]

/-- Listed prejudice cannot support subsection (3) unless the national law
is aimed at preventing unreasonable provincial action. -/
def section146_subsection3_harm_without_unreasonable_action :
    NationalProvincialConflictTest :=
  { section146_subsection3_economic_prejudice with
    aimedAtPreventingUnreasonableProvincialAction := False }

theorem section146_subsection3_harm_without_unreasonable_action_is_invalid :
    ¬ section146_subsection3_harm_without_unreasonable_action.subsection3GroundApplies := by
  simp [NationalProvincialConflictTest.subsection3GroundApplies,
    section146_subsection3_harm_without_unreasonable_action,
    section146_subsection3_economic_prejudice,
    section146_act_law_ground_without_ncop_approval]

/-- A court resolving a subsection (2)(c) necessity dispute must give due
regard to the NCOP's approval or rejection. -/
def section146_necessity_dispute_due_regard :
    NationalProvincialConflictTest :=
  { section146_act_law_ground_without_ncop_approval with
    necessityDisputeConcernsSubsection2cPurpose := True
    necessityDisputeComesBeforeCourt := True
    courtGivesDueRegardToNCOPApprovalOrRejection := True }

theorem section146_necessity_dispute_due_regard_is_compliant :
    section146_necessity_dispute_due_regard.necessityDisputeProperlyConsidered := by
  simp [NationalProvincialConflictTest.necessityDisputeProperlyConsidered,
    section146_necessity_dispute_due_regard,
    section146_act_law_ground_without_ncop_approval]

def section146_necessity_dispute_without_due_regard :
    NationalProvincialConflictTest :=
  { section146_necessity_dispute_due_regard with
    courtGivesDueRegardToNCOPApprovalOrRejection := False }

theorem section146_necessity_dispute_without_due_regard_is_noncompliant :
    ¬ section146_necessity_dispute_without_due_regard.necessityDisputeProperlyConsidered := by
  simp [NationalProvincialConflictTest.necessityDisputeProperlyConsidered,
    section146_necessity_dispute_without_due_regard,
    section146_necessity_dispute_due_regard,
    section146_act_law_ground_without_ncop_approval]

theorem section146_rejection_reasons_forwarding_is_not_satisfied_by_a_timely_number_alone :
    ¬ section146_rejection_reasons_timely_number_without_forwarding.rejectionReasonsTimely := by
  simp [NationalProvincialConflictTest.rejectionReasonsTimely,
    section146_rejection_reasons_timely_number_without_forwarding,
    section146_rejection_reasons_to_referrer_on_day_30,
    section146_act_law_ground_without_ncop_approval]

theorem section146_legislative_conflict_rejection_reasons_must_be_forwarded
    (c : LegislativeConflict) (h : c.rejectionReasonsTimely)
    (hReferred : c.lawReferredToNCOP)
    (hRejected : c.ncopDecisionRejected) :
    c.ncopReasonsForwarded :=
  (h ⟨hReferred, hRejected⟩).1

theorem section146_legislative_conflict_rejection_reasons_must_be_forwarded_to_referring_authority
    (c : LegislativeConflict) (h : c.rejectionReasonsTimely)
    (hReferred : c.lawReferredToNCOP)
    (hRejected : c.ncopDecisionRejected) :
    c.ncopReasonsForwardedToReferringAuthority :=
  (h ⟨hReferred, hRejected⟩).2.1

theorem section146_legislative_conflict_rejection_reasons_must_be_forwarded_within_thirty_days
    (c : LegislativeConflict) (h : c.rejectionReasonsTimely)
    (hReferred : c.lawReferredToNCOP)
    (hRejected : c.ncopDecisionRejected) :
    c.ncopReasonsIfRejectedForwardedWithinDays ≤ 30 :=
  (h ⟨hReferred, hRejected⟩).2.2

end SouthAfricaConstitution.Provinces
