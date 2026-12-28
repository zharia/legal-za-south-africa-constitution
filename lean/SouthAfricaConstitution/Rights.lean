import Lean

/-!
# Chapter 2: Bill of Rights — structural model

This module formalises the architecture of Chapter 2 without pretending that
a catalogue entry settles the meaning or scope of a right. Detailed right
content and contested interpretive rules remain separately auditable.
-/

namespace SouthAfricaConstitution.Rights

/-- The principal rights-bearing classes expressly used in Chapter 2. -/
inductive Holder where
  | everyone
  | person
  | citizen
  | child
  | worker
  | detainedPerson
  | arrestedPerson
  | accusedPerson
  | memberOfCulturalReligiousOrLinguisticCommunity
  | juristicPerson
  deriving DecidableEq, Repr

/-- Section 7(1): the Bill of Rights is the cornerstone of democracy,
affirms the democratic values of dignity, equality and freedom, and enshrines
the rights of all people in the country. -/
structure BillOfRightsFoundingStatus where
  cornerstoneOfDemocracy : Prop
  affirmsDignityEqualityAndFreedom : Prop
  rightsOfAllPeopleEnshrined : Prop

def BillOfRightsFoundingStatus.valid
    (b : BillOfRightsFoundingStatus) : Prop :=
  b.cornerstoneOfDemocracy ∧ b.affirmsDignityEqualityAndFreedom ∧
  b.rightsOfAllPeopleEnshrined


/-- The three democratic values expressly affirmed by section 7(1). This
catalogue is distinct from the broader fourteen-value catalogue in section 1. -/
inductive Section7DemocraticValue where
  | humanDignity
  | equality
  | freedom
  deriving DecidableEq, Repr

def section7DemocraticValues : List Section7DemocraticValue :=
  [ .humanDignity, .equality, .freedom ]

theorem section7_1_affirms_three_distinct_democratic_values :
    section7DemocraticValues.length = 3 ∧
    section7DemocraticValues.Nodup := by
  exact ⟨by rfl, by decide⟩

/-- Section 7(1)'s rights-bearing scope is universal as to persons in the
Republic. The relation records that rights are enshrined for a person without
incorrectly asserting that every individual holds every right in Chapter 2;
right-specific eligibility remains represented by the individual provisions. -/
structure Section7UniversalRightsEnshrinement (Person : Type) where
  withinRepublic : Person → Prop
  rightsEnshrinedForPerson : Person → Prop
  allPeopleInRepublicAreCovered :
    ∀ person, withinRepublic person → rightsEnshrinedForPerson person

theorem section7_1_enshrines_rights_for_every_person_in_republic
    {Person : Type} (scope : Section7UniversalRightsEnshrinement Person)
    (person : Person) (inside : scope.withinRepublic person) :
    scope.rightsEnshrinedForPerson person :=
  scope.allPeopleInRepublicAreCovered person inside

/-- The four distinct state obligations imposed by section 7(2). Respect
is a negative duty; protect, promote and fulfil are positive duties. The
application and content of each obligation remain right- and context-specific. -/
/- Ontology: `ZA-CONST:Duty`. -/
inductive StateDuty where
  | respect
  | protect
  | promote
  | fulfil
  deriving DecidableEq, Repr

def section7StateDuties : List StateDuty :=
  [ .respect, .protect, .promote, .fulfil ]

theorem section7_has_four_distinct_duties :
    section7StateDuties.length = 4 := by rfl

/-- Section 7(2)'s four verbs are an exact, duplicate-free enumeration;
none is collapsed into another duty. -/
theorem section7_four_duties_are_exact_and_distinct :
    section7StateDuties.length = 4 ∧ section7StateDuties.Nodup := by
  decide

/-- The source-ordered duty catalogue is exactly respect, protect, promote,
and fulfil; the order is retained for traceability to the enacted sentence. -/
theorem section7_duty_catalogue_preserves_source_order :
    section7StateDuties =
      [.respect, .protect, .promote, .fulfil] := by
  rfl

/- Section 7(2) enumerates four distinct duty verbs. The model preserves
their separate identity and source order without assigning additional
positive/negative classifications not stated in the constitutional text. -/

/-! ## Section 7(2): duty-specific discharge criteria -/

/--
The four section 7(2) duties require distinct inquiries. These fields are
deliberately propositions rather than pre-filled conclusions: an assessment
must establish the relevant proposition from the constitutional text, context
and evidence. The record does not presume that all four duties
are engaged for every right.
-/
structure Section7DutyContent where
  respectCriterion : Prop
  protectCriterion : Prop
  promoteCriterion : Prop
  fulfilCriterion : Prop

/-- The corresponding criterion is an opaque input; the Constitution names the four duties but does not define their detailed tests. -/
def Section7DutyContent.dischargeCriterion
    (c : Section7DutyContent) : StateDuty → Prop
  | .respect => c.respectCriterion
  | .protect => c.protectCriterion
  | .promote => c.promoteCriterion
  | .fulfil => c.fulfilCriterion

theorem section7_respect_uses_its_own_textual_criterion
    (c : Section7DutyContent) :
    c.dischargeCriterion .respect =
      c.respectCriterion := by rfl

theorem section7_protect_uses_its_own_textual_criterion
    (c : Section7DutyContent) :
    c.dischargeCriterion .protect =
      c.protectCriterion := by rfl

theorem section7_promote_uses_its_own_textual_criterion
    (c : Section7DutyContent) :
    c.dischargeCriterion .promote =
      c.promoteCriterion := by rfl

theorem section7_fulfil_uses_its_own_textual_criterion
    (c : Section7DutyContent) :
    c.dischargeCriterion .fulfil =
      c.fulfilCriterion := by rfl



/-- Public and private duty-bearing actors recognised by section 8. -/
inductive DutyBearer where
  | state
  | legislature
  | executive
  | judiciary
  | organOfState
  | naturalPerson
  | juristicPerson
  | court
  deriving DecidableEq, Repr

/-- The principal right-bearing provisions in sections 9–35. -/
/- Ontology: `ZA-CONST:Right`. -/
inductive Right where
  | equality
  | humanDignity
  | life
  | freedomAndSecurityOfPerson
  | slaveryServitudeForcedLabour
  | privacy
  | religionBeliefOpinion
  | expression
  | assemblyDemonstrationPicketPetition
  | association
  | politicalRights
  | citizenship
  | movementAndResidence
  | tradeOccupationProfession
  | labourRelations
  | environment
  | property
  | housing
  | healthFoodWaterSocialSecurity
  | children
  | education
  | languageAndCulture
  | culturalReligiousLinguisticCommunities
  | accessToInformation
  | justAdministrativeAction
  | accessToCourts
  | arrestedDetainedAccusedPersons
  deriving DecidableEq, Repr

/-! ## Express implementation duties within the Bill of Rights -/

/- Ontology: `ZA-CONST:Right; ZA-CONST:Duty; ZA-CONST:LegalNorm; ZA-CONST:FormalModel; ZA-CONST:Proof`. -/

/-- The constitutional form of an express implementation duty. These
forms preserve the qualifications written into the relevant provision;
they are not interchangeable generic duties. -/
inductive ExpressImplementationForm where
  | nationalLegislationMustBeEnacted
  | reasonableLegislativeAndOtherMeasures
  | reasonableLegislativeAndOtherMeasuresWithinAvailableResources
  | parliamentMustEnactLegislation
  | reasonableMeasuresForProgressiveAvailabilityAndAccessibility
  | mustConsiderReasonableEducationalAlternatives
  | nationalLegislationWithReviewAndReasonsFrameworkMustBeEnacted
  deriving DecidableEq, Repr

/-- An express implementation duty attached to a particular right and
source provision. This inventory records textual duties, not their
contextual application or factual discharge. -/
structure ExpressRightImplementationDuty where
  right : Right
  sourceCitation : String
  form : ExpressImplementationForm
  deriving DecidableEq, Repr

/-- Mandatory implementation provisions identified in the English
constitutional source: ss 9(4), 24(b), 25(5), 25(9), 26(2),
27(2), 29(1)(b)–(2), 32(2) and 33(3). -/
def expressRightImplementationDuties : List ExpressRightImplementationDuty :=
  [ ⟨.equality, "9(4)", .nationalLegislationMustBeEnacted⟩
  , ⟨.environment, "24(b)", .reasonableLegislativeAndOtherMeasures⟩
  , ⟨.property, "25(5)", .reasonableLegislativeAndOtherMeasuresWithinAvailableResources⟩
  , ⟨.property, "25(9)", .parliamentMustEnactLegislation⟩
  , ⟨.housing, "26(2)", .reasonableLegislativeAndOtherMeasuresWithinAvailableResources⟩
  , ⟨.healthFoodWaterSocialSecurity, "27(2)", .reasonableLegislativeAndOtherMeasuresWithinAvailableResources⟩
  , ⟨.education, "29(1)(b)", .reasonableMeasuresForProgressiveAvailabilityAndAccessibility⟩
  , ⟨.education, "29(2)", .mustConsiderReasonableEducationalAlternatives⟩
  , ⟨.accessToInformation, "32(2)", .nationalLegislationMustBeEnacted⟩
  , ⟨.justAdministrativeAction, "33(3)", .nationalLegislationWithReviewAndReasonsFrameworkMustBeEnacted⟩
  ]

theorem section7_explicit_implementation_duty_inventory_has_ten_entries :
    expressRightImplementationDuties.length = 10 := by rfl

theorem section7_explicit_implementation_duty_inventory_has_no_duplicates :
    expressRightImplementationDuties.Nodup := by decide

theorem section9_four_requires_anti_discrimination_legislation :
    ⟨.equality, "9(4)", .nationalLegislationMustBeEnacted⟩ ∈
      expressRightImplementationDuties := by decide

theorem section24_b_requires_environmental_measures :
    ⟨.environment, "24(b)", .reasonableLegislativeAndOtherMeasures⟩ ∈
      expressRightImplementationDuties := by decide

theorem section25_five_requires_land_access_measures :
    ⟨.property, "25(5)", .reasonableLegislativeAndOtherMeasuresWithinAvailableResources⟩ ∈
      expressRightImplementationDuties := by decide

theorem section25_nine_requires_parliamentary_legislation :
    ⟨.property, "25(9)", .parliamentMustEnactLegislation⟩ ∈
      expressRightImplementationDuties := by decide

theorem section26_two_requires_housing_measures :
    ⟨.housing, "26(2)", .reasonableLegislativeAndOtherMeasuresWithinAvailableResources⟩ ∈
      expressRightImplementationDuties := by decide

theorem section27_two_requires_social_rights_measures :
    ⟨.healthFoodWaterSocialSecurity, "27(2)", .reasonableLegislativeAndOtherMeasuresWithinAvailableResources⟩ ∈
      expressRightImplementationDuties := by decide

theorem section29_one_b_requires_progressive_further_education_measures :
    ⟨.education, "29(1)(b)", .reasonableMeasuresForProgressiveAvailabilityAndAccessibility⟩ ∈
      expressRightImplementationDuties := by decide

theorem section29_two_requires_consideration_of_reasonable_educational_alternatives :
    ⟨.education, "29(2)", .mustConsiderReasonableEducationalAlternatives⟩ ∈
      expressRightImplementationDuties := by decide

theorem section32_two_requires_access_to_information_legislation :
    ⟨.accessToInformation, "32(2)", .nationalLegislationMustBeEnacted⟩ ∈
      expressRightImplementationDuties := by decide

theorem section33_three_requires_administrative_justice_legislation :
    ⟨.justAdministrativeAction, "33(3)", .nationalLegislationWithReviewAndReasonsFrameworkMustBeEnacted⟩ ∈
      expressRightImplementationDuties := by decide

/-- Sections 23(5) and 23(6) authorise, but do not compel, the enactment
of the specified labour-relations legislation. They are kept outside the
mandatory implementation-duty inventory. -/
inductive PermissiveRightLegislativePower where
  | collectiveBargainingRegulation
  | unionSecurityArrangements
  deriving DecidableEq, Repr

def permissiveRightLegislativePowers : List PermissiveRightLegislativePower :=
  [ .collectiveBargainingRegulation, .unionSecurityArrangements ]

theorem section23_legislative_options_are_two_distinct_powers :
    permissiveRightLegislativePowers.length = 2 ∧
    permissiveRightLegislativePowers.Nodup := by decide

/--
An evidence-inference record for a right/duty pair. Context-specific engagement and
the evidential premise are explicit inputs, not conclusions of this structure.
The field records whether this duty is engaged in the assessment context; it
does not classify the duty as categorically absent from the right.
The evidence-soundness field states what follows if that premise is accepted;
it does not establish the truth of the evidence, decide applicability, or
find that the State has discharged or breached a constitutional duty.
-/
structure Section7DutyEvidenceAssessment where
  right : Right
  duty : StateDuty
  content : Section7DutyContent
  contextualDutyEngaged : Prop
  evidenceSupportsCriterion : Prop
  evidenceEntailsDutyCriterion :
    contextualDutyEngaged →
    evidenceSupportsCriterion →
    content.dischargeCriterion duty

/-- A duty-specific evidential inference is sound only after both contextual
engagement of that duty and evidential support for its own criterion have been
established. Evidence alone cannot make a duty applicable. -/
theorem section7_applicable_duty_evidence_supports_its_own_criterion
    (r : Section7DutyEvidenceAssessment) :
    r.contextualDutyEngaged →
      r.evidenceSupportsCriterion →
      r.content.dischargeCriterion r.duty := by
  intro hApplicable hEvidence
  exact r.evidenceEntailsDutyCriterion hApplicable hEvidence


def allBillOfRights : List Right :=
  [ .equality, .humanDignity, .life, .freedomAndSecurityOfPerson
  , .slaveryServitudeForcedLabour, .privacy, .religionBeliefOpinion
  , .expression, .assemblyDemonstrationPicketPetition, .association
  , .politicalRights, .citizenship, .movementAndResidence
  , .tradeOccupationProfession, .labourRelations, .environment, .property
  , .housing, .healthFoodWaterSocialSecurity, .children, .education
  , .languageAndCulture, .culturalReligiousLinguisticCommunities
  , .accessToInformation, .justAdministrativeAction, .accessToCourts
  , .arrestedDetainedAccusedPersons ]

theorem bill_of_rights_has_27_principal_rights :
    allBillOfRights.length = 27 := by rfl

theorem all_bill_of_rights_entries_are_distinct :
    allBillOfRights.Nodup := by decide

/-- A section 7(2) assessment must carry traceable legal authority,
case-specific evidence and an articulated reason. Non-empty text is a
recording requirement, not proof that the source or conclusion is correct. -/
structure RightDutyAssessmentBasis where
  legalAuthority : String
  factualEvidence : String
  reasoning : String

def RightDutyAssessmentBasis.recorded
    (b : RightDutyAssessmentBasis) : Prop :=
  b.legalAuthority ≠ "" ∧ b.factualEvidence ≠ "" ∧ b.reasoning ≠ ""

/-- Section 7(2) assessment is contextual: the legal applicability of each
duty to each right is an explicit interpretive premise, never silently
assumed. Once applicable, the corresponding state duty must be discharged. -/
structure RightDutyAssessment where
  right : Right
  duty : StateDuty
  applicableInThisLegalAndFactualContext : Prop
  stateHasDischargedDuty : Prop
  basis : RightDutyAssessmentBasis

def RightDutyAssessment.compliant
    (a : RightDutyAssessment) : Prop :=
  a.basis.recorded ∧
  (a.applicableInThisLegalAndFactualContext →
    a.stateHasDischargedDuty)

/-- Negative consistency check: once a section 7(2) duty is legally
applicable, an assessment cannot be compliant if the state has not
discharged that duty. -/
theorem section7_no_compliance_if_applicable_duty_undischarged
    (a : RightDutyAssessment)
    (hApplicable : a.applicableInThisLegalAndFactualContext)
    (hUndischarged : ¬ a.stateHasDischargedDuty) :
    ¬ a.compliant := by
  intro hCompliant
  exact hUndischarged (hCompliant.2 hApplicable)

/-- A complete section 7(2) audit accounts for all 108 right/duty pairs.
This is a coverage requirement, not a claim that all four duties apply
identically or simultaneously to every right in every factual setting. -/
def allSection7RightDutyPairs : List (Right × StateDuty) :=
  allBillOfRights.flatMap (fun (r : Right) =>
    section7StateDuties.map (fun (d : StateDuty) => (r, d)))

theorem section7_right_duty_matrix_has_108_cells :
    allSection7RightDutyPairs.length = 108 := by
  simp [allSection7RightDutyPairs, allBillOfRights, section7StateDuties]

theorem section7_right_duty_pairs_are_distinct :
    allSection7RightDutyPairs.Nodup := by decide

structure Section7DutyMatrix where
  assessments : List RightDutyAssessment

def Section7DutyMatrix.complete
    (m : Section7DutyMatrix) : Prop :=
  (∀ r, r ∈ allBillOfRights →
    ∀ d, d ∈ section7StateDuties →
      ∃ a, a ∈ m.assessments ∧ a.right = r ∧ a.duty = d) ∧
  (∀ (a : RightDutyAssessment), a ∈ m.assessments →
    a.right ∈ allBillOfRights ∧ a.duty ∈ section7StateDuties) ∧
  (m.assessments.map (fun a => (a.right, a.duty))).Nodup ∧
  m.assessments.length = allSection7RightDutyPairs.length ∧
  (∀ (a : RightDutyAssessment), a ∈ m.assessments → a.compliant)

theorem completeSection7MatrixHasExactly108UniqueAssessments
    (m : Section7DutyMatrix)
    (h : m.complete) :
    m.assessments.length = 108 ∧
      (m.assessments.map (fun a => (a.right, a.duty))).Nodup := by
  exact ⟨h.2.2.2.1.trans (by
    simp [allSection7RightDutyPairs, allBillOfRights, section7StateDuties]),
    h.2.2.1⟩

/-- The constitutional rule itself is total over all 27 principal rights and
four State duties. Each pair carries its own context/evidence assessment;
the framework does not assert that every duty is engaged for every right.
The assessment data are explicit external inputs, while the conditional
inference rule is part of the source-bounded formalisation. -/
structure Section7DutyFramework where
  assessmentFor : Right → StateDuty → Section7DutyEvidenceAssessment
  assessmentsPreserveTheirRightAndDuty :
    ∀ right, right ∈ allBillOfRights →
      ∀ duty, duty ∈ section7StateDuties →
        (assessmentFor right duty).right = right ∧
        (assessmentFor right duty).duty = duty

/-- For each of the 108 right/duty pairs, a duty-specific conclusion follows
only when that duty is contextually engaged and evidence supports its own
criterion. No duty is inferred merely from the existence of a right. -/
theorem section7_framework_derives_only_contextually_engaged_supported_duties
    (f : Section7DutyFramework)
    (right : Right) (hRight : right ∈ allBillOfRights)
    (duty : StateDuty) (hDuty : duty ∈ section7StateDuties)
    (hEngaged : (f.assessmentFor right duty).contextualDutyEngaged)
    (hEvidence : (f.assessmentFor right duty).evidenceSupportsCriterion) :
    (f.assessmentFor right duty).content.dischargeCriterion duty := by
  let assessment := f.assessmentFor right duty
  have hPair := f.assessmentsPreserveTheirRightAndDuty right hRight duty hDuty
  have hCriterion :=
    section7_applicable_duty_evidence_supports_its_own_criterion
      assessment hEngaged hEvidence
  change assessment.content.dischargeCriterion assessment.duty at hCriterion
  rw [hPair.2] at hCriterion
  exact hCriterion

/-- The 108-pair domain is retained as a total right/duty input space; it
does not mean all 108 contextual duties are simultaneously engaged. -/
theorem section7_framework_domain_has_108_pairs :
    allSection7RightDutyPairs.length = 108 :=
  section7_right_duty_matrix_has_108_cells

/-- Evidence in support of a criterion, without contextual engagement, is
insufficient to infer that the duty applies or is discharged. -/
def section7_evidence_without_contextual_engagement : Section7DutyEvidenceAssessment where
  right := .equality
  duty := .respect
  content :=
    { respectCriterion := False
      protectCriterion := False
      promoteCriterion := False
      fulfilCriterion := False }
  contextualDutyEngaged := False
  evidenceSupportsCriterion := True
  evidenceEntailsDutyCriterion := by
    intro hEngaged
    cases hEngaged

theorem section7_evidence_alone_does_not_entail_duty_criterion :
    section7_evidence_without_contextual_engagement.evidenceSupportsCriterion ∧
    ¬ section7_evidence_without_contextual_engagement.contextualDutyEngaged ∧
    ¬ section7_evidence_without_contextual_engagement.content.dischargeCriterion
      section7_evidence_without_contextual_engagement.duty := by
  change True ∧ ¬ False ∧ ¬ False
  exact ⟨True.intro, by intro h; exact h, by intro h; exact h⟩


/-- Link a right to its principal constitutional section. -/
def sectionOf : Right → Nat
  | .equality => 9
  | .humanDignity => 10
  | .life => 11
  | .freedomAndSecurityOfPerson => 12
  | .slaveryServitudeForcedLabour => 13
  | .privacy => 14
  | .religionBeliefOpinion => 15
  | .expression => 16
  | .assemblyDemonstrationPicketPetition => 17
  | .association => 18
  | .politicalRights => 19
  | .citizenship => 20
  | .movementAndResidence => 21
  | .tradeOccupationProfession => 22
  | .labourRelations => 23
  | .environment => 24
  | .property => 25
  | .housing => 26
  | .healthFoodWaterSocialSecurity => 27
  | .children => 28
  | .education => 29
  | .languageAndCulture => 30
  | .culturalReligiousLinguisticCommunities => 31
  | .accessToInformation => 32
  | .justAdministrativeAction => 33
  | .accessToCourts => 34
  | .arrestedDetainedAccusedPersons => 35

/-- The right catalogue is complete for the main rights in sections 9–35. -/
def catalogue : List Right :=
  [ .equality, .humanDignity, .life, .freedomAndSecurityOfPerson
  , .slaveryServitudeForcedLabour, .privacy, .religionBeliefOpinion
  , .expression, .assemblyDemonstrationPicketPetition, .association
  , .politicalRights, .citizenship, .movementAndResidence, .tradeOccupationProfession
  , .labourRelations, .environment, .property, .housing
  , .healthFoodWaterSocialSecurity, .children, .education
  , .languageAndCulture, .culturalReligiousLinguisticCommunities
  , .accessToInformation, .justAdministrativeAction, .accessToCourts
  , .arrestedDetainedAccusedPersons
  ]

theorem catalogue_has_27_entries : catalogue.length = 27 := by rfl

/-- Section 8(2) applies to private natural and juristic persons. The
type deliberately excludes the State and its organs, which are already bound
under section 8(1); it does not imply that every private person is bound in
every matter or to the same extent. -/
inductive Section8PrivateDutyBearer where
  | naturalPerson
  | juristicPerson
  deriving DecidableEq, Repr

def section8PrivateDutyBearers : List Section8PrivateDutyBearer :=
  [ .naturalPerson, .juristicPerson ]

theorem section8_private_duty_bearer_catalogue_has_two_distinct_entries :
    section8PrivateDutyBearers.length = 2 ∧
    section8PrivateDutyBearers.Nodup := by decide

theorem section8_every_private_duty_bearer_is_listed
    (bearer : Section8PrivateDutyBearer) :
    bearer ∈ section8PrivateDutyBearers := by
  cases bearer <;> simp [section8PrivateDutyBearers]

/-- A section 8(2) applicability determination is contextual, not automatic. -/
structure HorizontalApplication where
  right : Right
  holder : Holder
  dutyBearer : Section8PrivateDutyBearer
  natureOfRightConsidered : Prop
  natureOfDutyConsidered : Prop
  applicable : Prop

/-- Section 8(1)–(2): all law is bound by the Bill of Rights; private
persons and juristic persons are bound to the extent that a right is
applicable, with the nature of the right and duty taken into account. -/
def HorizontalApplication.compliant
    (a : HorizontalApplication) : Prop :=
  a.natureOfRightConsidered ∧ a.natureOfDutyConsidered


/-! ## Section 8(3)–(4): court application/development and juristic-person entitlement -/

/-- The court's section 8(3)(a) response for a particular legal extent.
Applying existing common law and developing it are distinct routes. -/
inductive Section8CommonLawResponse where
  | applyExistingCommonLaw
  | developCommonLaw
  deriving DecidableEq, Repr

/--
Section 8(3)(a) is extent-sensitive: where legislation does not give effect
to a Bill of Rights right, a court must apply existing common law or, if
necessary, develop it. This record keeps legislative coverage and the
court's response separate at each supplied extent; it does not decide what
the legally correct unit of extent is in a concrete dispute.
-/
structure Section8CommonLawRemedy (Extent : Type) where
  legislationGivesEffect : Extent → Prop
  commonLawResponse : Extent → Option Section8CommonLawResponse
  responseWhereLegislationInsufficient :
    ∀ extent, ¬ legislationGivesEffect extent →
      (commonLawResponse extent).isSome

def Section8CommonLawRemedy.satisfiesSection8ThreeA
    {Extent : Type} (r : Section8CommonLawRemedy Extent) : Prop :=
  ∀ extent, ¬ r.legislationGivesEffect extent →
    r.commonLawResponse extent ≠ none

theorem section8_three_a_requires_a_common_law_route_where_legislation_is_insufficient
    {Extent : Type} (r : Section8CommonLawRemedy Extent)
    (h : r.satisfiesSection8ThreeA) (extent : Extent)
    (hInsufficient : ¬ r.legislationGivesEffect extent) :
    r.commonLawResponse extent ≠ none :=
  h extent hInsufficient

theorem section8_three_a_sufficient_legislation_can_leave_common_law_untouched :
    ∃ r : Section8CommonLawRemedy Unit,
      r.legislationGivesEffect () ∧ r.commonLawResponse () = none := by
  refine ⟨{
    legislationGivesEffect := fun _ => True
    commonLawResponse := fun _ => none
    responseWhereLegislationInsufficient := by
      intro _ hInsufficient
      exact False.elim (hInsufficient trivial)
  }, ?_, rfl⟩
  trivial

/--
Section 8(3)(b) permits (rather than compels) development of common-law
rules that limit a right, subject to section 36(1). The validity of the
limitation is an explicit premise and is not inferred from the fact that a
court has developed a rule.
-/
structure Section8LimitingCommonLawDevelopment where
  courtDevelopsLimitingRule : Prop
  limitationCompliesWithSection36One : Prop

def Section8LimitingCommonLawDevelopment.authorised
    (d : Section8LimitingCommonLawDevelopment) : Prop :=
  d.courtDevelopsLimitingRule ∧ d.limitationCompliesWithSection36One

theorem section8_three_b_limiting_development_requires_section36
    (d : Section8LimitingCommonLawDevelopment)
    (h : d.authorised) :
    d.limitationCompliesWithSection36One :=
  h.2

theorem section8_three_b_no_authorised_limiting_development_without_section36
    (d : Section8LimitingCommonLawDevelopment)
    (hNotCompliant : ¬ d.limitationCompliesWithSection36One) :
    ¬ d.authorised := by
  intro h
  exact hNotCompliant h.2

/-- The section 8(3) lead-in is a court-application trigger: paragraphs
(a) and (b) govern when a court applies a Bill of Rights provision to a
natural or juristic person under section 8(2). The right and private actor
are typed inputs; the trigger does not make every right horizontally
applicable. -/
structure Section8ThreeApplication (Extent : Type) where
  right : Right
  holder : Holder
  dutyBearer : Section8PrivateDutyBearer
  courtAppliesBillOfRightsProvision : Prop
  applicationIsUnderSection8Two : Prop
  commonLawRemedy : Section8CommonLawRemedy Extent
  limitingDevelopment : Section8LimitingCommonLawDevelopment

def Section8ThreeApplication.triggered
    {Extent : Type} (a : Section8ThreeApplication Extent) : Prop :=
  a.courtAppliesBillOfRightsProvision ∧ a.applicationIsUnderSection8Two

/-- Once the lead-in trigger is met, paragraph (a)'s mandatory response
where legislation is insufficient applies. Paragraph (b) remains a
permission: if the court elects to develop a limiting rule, that limitation
must comply with section 36(1). -/
def Section8ThreeApplication.compliant
    {Extent : Type} (a : Section8ThreeApplication Extent) : Prop :=
  a.triggered →
    a.commonLawRemedy.satisfiesSection8ThreeA ∧
    (a.limitingDevelopment.courtDevelopsLimitingRule →
      a.limitingDevelopment.limitationCompliesWithSection36One)

theorem section8_three_trigger_requires_court_and_section8_two_application
    {Extent : Type} (a : Section8ThreeApplication Extent)
    (h : a.triggered) :
    a.courtAppliesBillOfRightsProvision ∧
    a.applicationIsUnderSection8Two := h

theorem section8_three_trigger_activates_mandatory_common_law_route
    {Extent : Type} (a : Section8ThreeApplication Extent)
    (hCompliant : a.compliant) (hTriggered : a.triggered)
    (extent : Extent) (hInsufficient : ¬ a.commonLawRemedy.legislationGivesEffect extent) :
    a.commonLawRemedy.commonLawResponse extent ≠ none := by
  exact section8_three_a_requires_a_common_law_route_where_legislation_is_insufficient
    (a.commonLawRemedy) (hCompliant hTriggered).1 extent hInsufficient

/-- A triggered section 8(3) application may comply without the court
exercising paragraph (b)'s permissive power to develop a limiting rule. -/
def section8_three_trigger_without_limiting_development :
    Section8ThreeApplication Unit where
  right := .equality
  holder := .everyone
  dutyBearer := .naturalPerson
  courtAppliesBillOfRightsProvision := True
  applicationIsUnderSection8Two := True
  commonLawRemedy :=
    { legislationGivesEffect := fun _ => True
      commonLawResponse := fun _ => none
      responseWhereLegislationInsufficient := by
        intro _ hInsufficient
        exact False.elim (hInsufficient True.intro) }
  limitingDevelopment :=
    { courtDevelopsLimitingRule := False
      limitationCompliesWithSection36One := False }

theorem section8_three_b_power_is_permissive_not_compulsory :
    section8_three_trigger_without_limiting_development.triggered ∧
    section8_three_trigger_without_limiting_development.compliant ∧
    ¬ section8_three_trigger_without_limiting_development.limitingDevelopment.courtDevelopsLimitingRule := by
  refine ⟨⟨True.intro, True.intro⟩, ?_, ?_⟩
  · intro _
    constructor
    · intro _ hInsufficient
      exact False.elim (hInsufficient True.intro)
    · intro hDevelops
      exact hDevelops
  · exact fun hDevelops => hDevelops

/--
Section 8(4) makes a juristic person's entitlement depend on both the nature
of the right and the nature of that juristic person. This is a contextual
extent rule, not a blanket grant or denial of every right to every entity.
-/
structure Section8JuristicPersonEntitlement where
  natureOfRightRequiresEntitlement : Prop
  natureOfJuristicPersonRequiresEntitlement : Prop
  entitledToRight : Prop
  entitlementExtentFaithfullyDetermined :
    entitledToRight ↔
      (natureOfRightRequiresEntitlement ∧
       natureOfJuristicPersonRequiresEntitlement)

def Section8JuristicPersonEntitlement.valid
    (e : Section8JuristicPersonEntitlement) : Prop :=
  e.entitledToRight ↔
    (e.natureOfRightRequiresEntitlement ∧
     e.natureOfJuristicPersonRequiresEntitlement)

theorem section8_four_entitlement_requires_both_natures
    (e : Section8JuristicPersonEntitlement)
    (h : e.valid) (hEntitled : e.entitledToRight) :
    e.natureOfRightRequiresEntitlement ∧
      e.natureOfJuristicPersonRequiresEntitlement :=
  h.mp hEntitled

theorem section8_four_no_entitlement_without_right_nature_compatibility
    (e : Section8JuristicPersonEntitlement)
    (hNoCompatibility : ¬ e.natureOfRightRequiresEntitlement)
    (h : e.valid) :
    ¬ e.entitledToRight := by
  intro hEntitled
  exact hNoCompatibility ((h.mp hEntitled).1)

theorem section8_four_no_entitlement_without_entity_nature_compatibility
    (e : Section8JuristicPersonEntitlement)
    (hNoCompatibility : ¬ e.natureOfJuristicPersonRequiresEntitlement)
    (h : e.valid) :
    ¬ e.entitledToRight := by
  intro hEntitled
  exact hNoCompatibility ((h.mp hEntitled).2)

/-- Section 36(1)'s enumerated considerations. -/
inductive LimitationFactor where
  | natureOfRight
  | importanceOfPurpose
  | natureAndExtentOfLimitation
  | relationBetweenLimitationAndPurpose
  | lessRestrictiveMeans
  | otherRelevantFactor (description : String)
  deriving DecidableEq, Repr

/-- The five considerations expressly listed in section 36(1)(a)–(e).
The word "including" leaves room for additional relevant considerations. -/
def section36Factors : List LimitationFactor :=
  [ .natureOfRight, .importanceOfPurpose, .natureAndExtentOfLimitation
  , .relationBetweenLimitationAndPurpose, .lessRestrictiveMeans
  ]

theorem section36_has_five_enumerated_factors :
    section36Factors.length = 5 := by rfl

/-! ## Section 7(3): recognised limitation routes -/

/- Ontology: ZA-CONST:Right; ZA-CONST:LegalNorm; ZA-CONST:FormalModel; ZA-CONST:Proof. -/

/-- Section 7(3) recognises limitations contained in or referred to in
section 36, and limitations contained elsewhere in the Bill of Rights.
The second constructor identifies a different Chapter 2 provision; it does
not treat every provision as a limitation or decide whether a limitation
applies to a particular right. -/
inductive Section7LimitationRoute where
  | section36
  | elsewhereInBillOfRights (sectionNumber : Nat)
  deriving DecidableEq, Repr

/-- A provision described as "elsewhere in the Bill" must be a Chapter 2
provision other than section 36. Chapter 2 spans sections 7–39. -/
def Section7LimitationRoute.valid : Section7LimitationRoute → Prop
  | .section36 => True
  | .elsewhereInBillOfRights sectionNumber =>
      7 ≤ sectionNumber ∧ sectionNumber ≤ 39 ∧ sectionNumber ≠ 36

/-- A reference records the right and source route for a limitation. It
does not assert that the limitation is constitutionally justified or
factually engaged. Those questions remain governed by the source provision,
section 36 where applicable, interpretation and evidence. -/
structure BillOfRightsLimitationReference where
  right : Right
  route : Section7LimitationRoute
  limitationIsContainedOrReferredTo : Prop

def BillOfRightsLimitationReference.valid
    (r : BillOfRightsLimitationReference) : Prop :=
  r.route.valid ∧ r.limitationIsContainedOrReferredTo

theorem section7_3_reference_has_a_recognised_source
    (r : BillOfRightsLimitationReference)
    (h : r.valid) :
    r.route.valid :=
  h.1

theorem section7_3_other_route_identifies_another_bill_section
    (sectionNumber : Nat)
    (h : (Section7LimitationRoute.elsewhereInBillOfRights sectionNumber).valid) :
    7 ≤ sectionNumber ∧ sectionNumber ≤ 39 ∧ sectionNumber ≠ 36 :=
  h

theorem section7_3_section36_is_a_distinct_route :
    Section7LimitationRoute.section36 ≠
      Section7LimitationRoute.elsewhereInBillOfRights 36 := by
  decide



/--
A section 36 assessment identifies which listed and additional factors are
relevant in the particular case. Only relevant factors must be taken into
account; the Constitution does not turn every listed factor into a mandatory
independent hurdle in every limitation case.
-/
structure LimitationAssessment where
  lawOfGeneralApplication : Prop
  openAndDemocraticSociety : Prop
  basedOnHumanDignityEqualityAndFreedom : Prop
  reasonableAndJustifiable : Prop
  relevantFactors : List LimitationFactor
  factorsTakenIntoAccount : List LimitationFactor
  relevanceAssessmentComplete : Prop

def LimitationAssessment.permitted (a : LimitationAssessment) : Prop :=
  a.lawOfGeneralApplication ∧
  a.openAndDemocraticSociety ∧
  a.basedOnHumanDignityEqualityAndFreedom ∧
  a.reasonableAndJustifiable ∧
  a.relevanceAssessmentComplete ∧
  (∀ factor, factor ∈ a.relevantFactors → factor ∈ a.factorsTakenIntoAccount)

/-- Section 36(1)(a)–(e): each of the five constitutionally enumerated
considerations must be taken into account whenever it is relevant to the
particular limitation. Relevance is case-specific; the theorem does not
convert every listed factor into an automatic hurdle. -/
theorem section36_1_every_relevant_enumerated_factor_is_considered
    (a : LimitationAssessment) (h : a.permitted) :
    ∀ factor, factor ∈ section36Factors →
      factor ∈ a.relevantFactors →
        factor ∈ a.factorsTakenIntoAccount := by
  intro factor _ hRelevant
  exact h.2.2.2.2.2 factor hRelevant

/-- Negative consistency check: a section 36(1) justification cannot be
valid when the limitation is not imposed by a law of general application. -/
theorem section36_no_justification_without_law_of_general_application
    (a : LimitationAssessment)
    (hNoGeneralLaw : ¬ a.lawOfGeneralApplication) :
    ¬ a.permitted := by
  intro hPermitted
  exact hNoGeneralLaw hPermitted.1

/-- A relevant factor cannot be omitted from a valid section 36 assessment. -/
theorem section36_no_justification_when_a_relevant_factor_is_omitted
    (a : LimitationAssessment)
    (factor : LimitationFactor)
    (hRelevant : factor ∈ a.relevantFactors)
    (hOmitted : factor ∉ a.factorsTakenIntoAccount) :
    ¬ a.permitted := by
  intro hPermitted
  exact hOmitted (hPermitted.2.2.2.2.2 factor hRelevant)

/-- A relevant nature-of-right factor must be taken into account. -/
theorem section36_1_a_nature_of_right_is_considered_when_relevant
    (a : LimitationAssessment) (h : a.permitted)
    (hRelevant : LimitationFactor.natureOfRight ∈ a.relevantFactors) :
    LimitationFactor.natureOfRight ∈ a.factorsTakenIntoAccount :=
  h.2.2.2.2.2 .natureOfRight hRelevant

/-- A relevant importance-of-purpose factor must be taken into account. -/
theorem section36_1_b_importance_of_purpose_is_considered_when_relevant
    (a : LimitationAssessment) (h : a.permitted)
    (hRelevant : LimitationFactor.importanceOfPurpose ∈ a.relevantFactors) :
    LimitationFactor.importanceOfPurpose ∈ a.factorsTakenIntoAccount :=
  h.2.2.2.2.2 .importanceOfPurpose hRelevant

/-- A relevant nature-and-extent factor must be taken into account. -/
theorem section36_1_c_nature_and_extent_is_considered_when_relevant
    (a : LimitationAssessment) (h : a.permitted)
    (hRelevant : LimitationFactor.natureAndExtentOfLimitation ∈ a.relevantFactors) :
    LimitationFactor.natureAndExtentOfLimitation ∈ a.factorsTakenIntoAccount :=
  h.2.2.2.2.2 .natureAndExtentOfLimitation hRelevant

/-- A relevant relation-between-limitation-and-purpose factor must be
taken into account. -/
theorem section36_1_d_relation_to_purpose_is_considered_when_relevant
    (a : LimitationAssessment) (h : a.permitted)
    (hRelevant : LimitationFactor.relationBetweenLimitationAndPurpose ∈ a.relevantFactors) :
    LimitationFactor.relationBetweenLimitationAndPurpose ∈ a.factorsTakenIntoAccount :=
  h.2.2.2.2.2 .relationBetweenLimitationAndPurpose hRelevant

/-- A relevant less-restrictive-means factor must be taken into account. -/
theorem section36_1_e_less_restrictive_means_is_considered_when_relevant
    (a : LimitationAssessment) (h : a.permitted)
    (hRelevant : LimitationFactor.lessRestrictiveMeans ∈ a.relevantFactors) :
    LimitationFactor.lessRestrictiveMeans ∈ a.factorsTakenIntoAccount :=
  h.2.2.2.2.2 .lessRestrictiveMeans hRelevant

/-- A reusable negative witness: any factor selected as relevant but omitted
from the assessment makes that assessment non-compliant. -/
def section36_omitted_relevant_factor_countermodel
    (factor : LimitationFactor) : LimitationAssessment where
  lawOfGeneralApplication := True
  openAndDemocraticSociety := True
  basedOnHumanDignityEqualityAndFreedom := True
  reasonableAndJustifiable := True
  relevantFactors := [factor]
  factorsTakenIntoAccount := []
  relevanceAssessmentComplete := True

theorem section36_relevant_factor_omission_is_not_permitted
    (factor : LimitationFactor) :
    ¬ (section36_omitted_relevant_factor_countermodel factor).permitted := by
  intro h
  have hIncluded := h.2.2.2.2.2 factor (by simp [
    section36_omitted_relevant_factor_countermodel])
  simpa [section36_omitted_relevant_factor_countermodel] using hIncluded

/-- The listed factors are not five automatic hurdles: a listed factor
assessed as irrelevant need not appear among the factors taken into account. -/
theorem section36_irrelevant_listed_factor_need_not_be_taken_into_account :
    ∃ a : LimitationAssessment,
      a.permitted ∧
      LimitationFactor.natureOfRight ∉ a.relevantFactors ∧
      LimitationFactor.natureOfRight ∉ a.factorsTakenIntoAccount := by
  refine ⟨{
    lawOfGeneralApplication := True
    openAndDemocraticSociety := True
    basedOnHumanDignityEqualityAndFreedom := True
    reasonableAndJustifiable := True
    relevantFactors := [.importanceOfPurpose]
    factorsTakenIntoAccount := [.importanceOfPurpose]
    relevanceAssessmentComplete := True
  }, ?_, ?_, ?_⟩
  · exact ⟨trivial, trivial, trivial, trivial, trivial, by simp⟩
  · simp
  · simp

/-- Section 36(2): absent an authorised limitation, no right may be limited. -/
structure LimitationRule where
  assessment : LimitationAssessment
  constitutionProvidesOtherAuthority : Prop

def LimitationRule.permitted (r : LimitationRule) : Prop :=
  r.assessment.permitted ∨ r.constitutionProvidesOtherAuthority

/-- Section 36(2): a law may not limit a Bill of Rights right unless the
limitation is justified under subsection (1) or another constitutional
provision authorises it. This makes the residual prohibition explicit. -/
theorem section36_2_no_limitation_without_authorised_route
    (r : LimitationRule)
    (hNoSection36Justification : ¬ r.assessment.permitted)
    (hNoOtherConstitutionalAuthority : ¬ r.constitutionProvidesOtherAuthority) :
    ¬ r.permitted := by
  intro hPermitted
  rcases hPermitted with hSection36 | hOtherAuthority
  · exact hNoSection36Justification hSection36
  · exact hNoOtherConstitutionalAuthority hOtherAuthority

/-- Section 36 applies to a particular limitation of a particular Bill of
Rights entitlement. The assessment is conditional on a law actually limiting
that right; an alternative constitutional authorisation is a distinct route
and remains an explicit legal input rather than an inferred fact. -/
structure Section36RightLimitation where
  right : Right
  lawLimitsRight : Prop
  assessment : LimitationAssessment
  anotherConstitutionalProvisionAuthorisesLimitation : Prop

def Section36RightLimitation.constitutionallyPermitted
    (c : Section36RightLimitation) : Prop :=
  c.lawLimitsRight →
    (c.assessment.permitted ∨
      c.anotherConstitutionalProvisionAuthorisesLimitation)

/-- A law that does not limit the identified right does not trigger the
section 36 justification requirement for that case. -/
theorem section36_no_limitation_no_justification_trigger
    (c : Section36RightLimitation)
    (hNoLimitation : ¬ c.lawLimitsRight) :
    c.constitutionallyPermitted := by
  intro hLimitation
  exact False.elim (hNoLimitation hLimitation)

/-- If a law does limit a right, at least one of the two constitutional
authorisation routes must be established. -/
theorem section36_limited_right_requires_authorised_route
    (c : Section36RightLimitation)
    (h : c.constitutionallyPermitted)
    (hLimitation : c.lawLimitsRight) :
    c.assessment.permitted ∨
      c.anotherConstitutionalProvisionAuthorisesLimitation :=
  h hLimitation

/-- Countermodel: a law that limits a right but has neither a valid section
36 justification nor another constitutional authorisation is impermissible. -/
def section36_unauthorised_right_limitation_countermodel :
    Section36RightLimitation where
  right := .humanDignity
  lawLimitsRight := True
  assessment :=
    { lawOfGeneralApplication := False
      openAndDemocraticSociety := False
      basedOnHumanDignityEqualityAndFreedom := False
      reasonableAndJustifiable := False
      relevantFactors := []
      factorsTakenIntoAccount := []
      relevanceAssessmentComplete := False }
  anotherConstitutionalProvisionAuthorisesLimitation := False

theorem section36_unauthorised_right_limitation_is_not_permitted :
    ¬ section36_unauthorised_right_limitation_countermodel.constitutionallyPermitted := by
  intro h
  have hRoutes := h True.intro
  rcases hRoutes with hSection36 | hOther
  · have hNoLaw :
        ¬ section36_unauthorised_right_limitation_countermodel.assessment.lawOfGeneralApplication := by
      simp [section36_unauthorised_right_limitation_countermodel]
    exact section36_no_justification_without_law_of_general_application
      section36_unauthorised_right_limitation_countermodel.assessment
      hNoLaw hSection36
  · exact hOther

/-- Universal section 36 scope: every actual law that limits an
identified Bill of Rights right must establish either a valid subsection
(1) justification or another constitutional authorisation. -/
structure Section36UniversalLimitationCases (Case : Type) where
  isActualLimitation : Case → Prop
  limitationFor : Case → Section36RightLimitation

def Section36UniversalLimitationCases.compliant
    {Case : Type} (c : Section36UniversalLimitationCases Case) : Prop :=
  ∀ case, c.isActualLimitation case →
    (c.limitationFor case).constitutionallyPermitted

theorem section36_every_actual_limitation_has_authorised_route
    {Case : Type} (c : Section36UniversalLimitationCases Case)
    (h : c.compliant) (case : Case) (ha : c.isActualLimitation case)
    (hl : (c.limitationFor case).lawLimitsRight) :
    (c.limitationFor case).assessment.permitted ∨
      (c.limitationFor case).anotherConstitutionalProvisionAuthorisesLimitation :=
  (h case ha) hl

def section36_unauthorised_actual_limitation_countermodel :
    Section36UniversalLimitationCases Unit where
  isActualLimitation := fun _ => True
  limitationFor := fun _ => section36_unauthorised_right_limitation_countermodel

theorem section36_every_actual_limitation_requires_authorisation :
    ¬ section36_unauthorised_actual_limitation_countermodel.compliant := by
  intro h
  have hCase := h () True.intro
  exact section36_unauthorised_right_limitation_is_not_permitted hCase

theorem section36_factor_inventory_is_duplicate_free :
    section36Factors.Nodup := by decide

theorem section36_every_named_factor_is_listed :
    ∀ factor, factor ∈ section36Factors →
      factor = .natureOfRight ∨ factor = .importanceOfPurpose ∨
      factor = .natureAndExtentOfLimitation ∨
      factor = .relationBetweenLimitationAndPurpose ∨
      factor = .lessRestrictiveMeans := by
  intro factor hMember
  simp [section36Factors] at hMember
  rcases hMember with h | h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))

/-- The open-ended "including" language is represented by a sixth
constructor for additional relevant factors, rather than a closed five-item
universe. -/
theorem section36_additional_relevant_factor_is_representable
    (description : String) :
    LimitationFactor.otherRelevantFactor description ∉ section36Factors := by
  simp [section36Factors]

/-- The five standing categories in section 38( a )–( e ). -/
inductive StandingBasis where
  | ownInterest
  | onBehalfOfPersonUnableToAct
  | memberOrInterestOfGroupOrClass
  | publicInterest
  | associationInInterestOfMembers
  deriving DecidableEq, Repr

def section38StandingBases : List StandingBasis :=
  [ .ownInterest, .onBehalfOfPersonUnableToAct
  , .memberOrInterestOfGroupOrClass, .publicInterest
  , .associationInInterestOfMembers
  ]

theorem section38_has_five_standing_bases :
    section38StandingBases.length = 5 := by rfl

theorem section38_standing_bases_are_distinct :
    section38StandingBases.Nodup := by decide

theorem section38_every_standing_basis_is_listed :
    ∀ basis : StandingBasis, basis ∈ section38StandingBases := by
  intro basis
  cases basis <;> simp [section38StandingBases]

/-- Section 38: a person with one of the five enumerated standing bases may
approach a competent court alleging that a Bill of Rights right is infringed
or threatened. -/
structure Section38EnforcementClaim where
  allegedInfringementOrThreat : Prop
  standingBasis : StandingBasis
  standingBasisEstablished : Prop
  competentCourtAvailable : Prop

def Section38EnforcementClaim.mayApproachCourt
    (c : Section38EnforcementClaim) : Prop :=
  c.allegedInfringementOrThreat ∧ c.standingBasisEstablished ∧
    c.competentCourtAvailable

theorem section38_no_approach_without_established_standing
    (c : Section38EnforcementClaim)
    (hNoStanding : ¬ c.standingBasisEstablished) :
    ¬ c.mayApproachCourt := by
  intro h
  exact hNoStanding h.2.1

/-- Section 38(a)–(e): each enumerated standing basis is tied to its
corresponding factual capacity. A category label alone is not proof that
the actor satisfies that category. -/
structure Section38StandingFacts (Actor : Type) where
  actsInOwnInterest : Actor → Prop
  actsForPersonUnableToAct : Actor → Prop
  memberOrInterestedInGroupOrClass : Actor → Prop
  actsInPublicInterest : Actor → Prop
  associationActsInMembersInterest : Actor → Prop

def Section38StandingFacts.establishes
    {Actor : Type} (facts : Section38StandingFacts Actor)
    (basis : StandingBasis) (actor : Actor) : Prop :=
  match basis with
  | .ownInterest => facts.actsInOwnInterest actor
  | .onBehalfOfPersonUnableToAct => facts.actsForPersonUnableToAct actor
  | .memberOrInterestOfGroupOrClass =>
      facts.memberOrInterestedInGroupOrClass actor
  | .publicInterest => facts.actsInPublicInterest actor
  | .associationInInterestOfMembers =>
      facts.associationActsInMembersInterest actor

theorem section38_each_standing_basis_uses_its_corresponding_capacity
    {Actor : Type} (facts : Section38StandingFacts Actor)
    (basis : StandingBasis) (actor : Actor) :
    facts.establishes basis actor =
      match basis with
      | .ownInterest => facts.actsInOwnInterest actor
      | .onBehalfOfPersonUnableToAct => facts.actsForPersonUnableToAct actor
      | .memberOrInterestOfGroupOrClass =>
          facts.memberOrInterestedInGroupOrClass actor
      | .publicInterest => facts.actsInPublicInterest actor
      | .associationInInterestOfMembers =>
          facts.associationActsInMembersInterest actor := by
  cases basis <;> rfl


/-- A grounded section 38 claim carries the actor and the facts that satisfy
the selected standing basis. A bare enum value is not itself standing. -/
structure Section38GroundedEnforcementClaim (Actor : Type) where
  actor : Actor
  facts : Section38StandingFacts Actor
  allegedInfringementOrThreat : Prop
  standingBasis : StandingBasis
  competentCourtAvailable : Prop

def Section38GroundedEnforcementClaim.mayApproachCourt
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor) : Prop :=
  claim.allegedInfringementOrThreat ∧
    claim.facts.establishes claim.standingBasis claim.actor ∧
    claim.competentCourtAvailable

theorem section38_grounded_claim_requires_its_standing_facts
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor)
    (h : claim.mayApproachCourt) :
    claim.facts.establishes claim.standingBasis claim.actor :=
  h.2.1

theorem section38_no_grounded_claim_without_standing_facts
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor)
    (hNoStanding :
      ¬ claim.facts.establishes claim.standingBasis claim.actor) :
    ¬ claim.mayApproachCourt := by
  intro h
  exact hNoStanding h.2.1

/-- Positive boundary witness: each of the five enumerated standing bases
can support an approach where the corresponding capacity fact, alleged
infringement/threat and competent-court route are all established. This
witness does not decide whether those facts are met in a real case. -/
def section38_satisfied_standing_basis_boundary_witness
    (basis : StandingBasis) : Section38GroundedEnforcementClaim Unit where
  actor := ()
  facts := {
    actsInOwnInterest := fun _ => True
    actsForPersonUnableToAct := fun _ => True
    memberOrInterestedInGroupOrClass := fun _ => True
    actsInPublicInterest := fun _ => True
    associationActsInMembersInterest := fun _ => True
  }
  allegedInfringementOrThreat := True
  standingBasis := basis
  competentCourtAvailable := True

theorem section38_each_standing_basis_can_support_approach_when_established
    (basis : StandingBasis) :
    (section38_satisfied_standing_basis_boundary_witness basis).mayApproachCourt := by
  cases basis <;> simp [
    Section38GroundedEnforcementClaim.mayApproachCourt,
    Section38StandingFacts.establishes,
    section38_satisfied_standing_basis_boundary_witness
  ]

/-- A reusable negative witness: a claimant with no factual capacity for
the selected standing basis cannot approach the court under section 38. -/
def section38_missing_standing_fact_countermodel
    (basis : StandingBasis) : Section38GroundedEnforcementClaim Unit where
  actor := ()
  facts := {
    actsInOwnInterest := fun _ => False
    actsForPersonUnableToAct := fun _ => False
    memberOrInterestedInGroupOrClass := fun _ => False
    actsInPublicInterest := fun _ => False
    associationActsInMembersInterest := fun _ => False
  }
  allegedInfringementOrThreat := True
  standingBasis := basis
  competentCourtAvailable := True

theorem section38_no_approach_when_selected_capacity_is_absent
    (basis : StandingBasis) :
    ¬ (section38_missing_standing_fact_countermodel basis).mayApproachCourt := by
  intro h
  have hStanding := h.2.1
  cases basis <;> simp [
    Section38GroundedEnforcementClaim.mayApproachCourt,
    Section38StandingFacts.establishes,
    section38_missing_standing_fact_countermodel
  ] at hStanding

theorem section38_1_a_own_interest_claim_requires_own_interest_fact
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor)
    (h : claim.mayApproachCourt)
    (hBasis : claim.standingBasis = .ownInterest) :
    claim.facts.actsInOwnInterest claim.actor := by
  simpa [hBasis, Section38StandingFacts.establishes] using h.2.1

theorem section38_1_b_representative_claim_requires_inability_fact
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor)
    (h : claim.mayApproachCourt)
    (hBasis : claim.standingBasis = .onBehalfOfPersonUnableToAct) :
    claim.facts.actsForPersonUnableToAct claim.actor := by
  simpa [hBasis, Section38StandingFacts.establishes] using h.2.1

theorem section38_1_c_group_or_class_claim_requires_capacity_fact
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor)
    (h : claim.mayApproachCourt)
    (hBasis : claim.standingBasis = .memberOrInterestOfGroupOrClass) :
    claim.facts.memberOrInterestedInGroupOrClass claim.actor := by
  simpa [hBasis, Section38StandingFacts.establishes] using h.2.1

theorem section38_1_d_public_interest_claim_requires_public_interest_fact
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor)
    (h : claim.mayApproachCourt)
    (hBasis : claim.standingBasis = .publicInterest) :
    claim.facts.actsInPublicInterest claim.actor := by
  simpa [hBasis, Section38StandingFacts.establishes] using h.2.1

theorem section38_1_e_association_claim_requires_members_interest_fact
    {Actor : Type} (claim : Section38GroundedEnforcementClaim Actor)
    (h : claim.mayApproachCourt)
    (hBasis : claim.standingBasis = .associationInInterestOfMembers) :
    claim.facts.associationActsInMembersInterest claim.actor := by
  simpa [hBasis, Section38StandingFacts.establishes] using h.2.1

theorem section38_1_a_missing_own_interest_fact_blocks_approach :
    ¬ (section38_missing_standing_fact_countermodel .ownInterest).mayApproachCourt :=
  section38_no_approach_when_selected_capacity_is_absent .ownInterest

theorem section38_1_b_missing_representative_capacity_blocks_approach :
    ¬ (section38_missing_standing_fact_countermodel .onBehalfOfPersonUnableToAct).mayApproachCourt :=
  section38_no_approach_when_selected_capacity_is_absent .onBehalfOfPersonUnableToAct

theorem section38_1_c_missing_group_or_class_capacity_blocks_approach :
    ¬ (section38_missing_standing_fact_countermodel .memberOrInterestOfGroupOrClass).mayApproachCourt :=
  section38_no_approach_when_selected_capacity_is_absent .memberOrInterestOfGroupOrClass

theorem section38_1_d_missing_public_interest_fact_blocks_approach :
    ¬ (section38_missing_standing_fact_countermodel .publicInterest).mayApproachCourt :=
  section38_no_approach_when_selected_capacity_is_absent .publicInterest

theorem section38_1_e_missing_association_members_interest_blocks_approach :
    ¬ (section38_missing_standing_fact_countermodel .associationInInterestOfMembers).mayApproachCourt :=
  section38_no_approach_when_selected_capacity_is_absent .associationInInterestOfMembers

/-- Section 38's remedial language is permissive: appropriate relief may
include a declaration of rights; it does not require a declaration in every
case. -/
structure Section38RemedialPower where
  appropriateReliefMayBeGranted : Prop
  declarationOfRightsMayBeGranted : Prop
  declarationOfRightsIsIncludedInAppropriateRelief :
    declarationOfRightsMayBeGranted → appropriateReliefMayBeGranted

/-- Section 38 makes appropriate relief available; a declaration of
rights is one permissive example, not a mandatory component of every remedy. -/
def Section38RemedialPower.withinSection38
    (r : Section38RemedialPower) : Prop :=
  r.appropriateReliefMayBeGranted

def Section38RemedialPower.declarationOfRightsAvailable
    (r : Section38RemedialPower) : Prop :=
  r.declarationOfRightsMayBeGranted

theorem section38_declaration_of_rights_is_a_form_of_appropriate_relief
    (r : Section38RemedialPower)
    (hDeclaration : r.declarationOfRightsAvailable) :
    r.withinSection38 :=
  r.declarationOfRightsIsIncludedInAppropriateRelief hDeclaration

theorem section38_declaration_of_rights_is_permissive :
    ∃ r : Section38RemedialPower,
      r.withinSection38 ∧ ¬ r.declarationOfRightsAvailable := by
  refine ⟨{
    appropriateReliefMayBeGranted := True
    declarationOfRightsMayBeGranted := False
    declarationOfRightsIsIncludedInAppropriateRelief := by
      intro hDeclaration
      exact False.elim hDeclaration
  }, ?_, ?_⟩
  · trivial
  · simp [Section38RemedialPower.declarationOfRightsAvailable]

/-- Section 38 permits a court to grant appropriate relief, including a
declaration of rights. Other forms remain an open category rather than a
list supplied by external judgments. -/
inductive AppropriateReliefForm where
  | declarationOfRights
  | otherAppropriateRelief
  deriving DecidableEq, Repr

/-- The Constitution's own Section 38 trigger and remedial power. The
appropriateness of a remedy is left as an explicit constitutional assessment;
no judicial test is imported. -/
structure Section38RemedyAssessment where
  allegedInfringementOrThreat : Prop
  form : AppropriateReliefForm
  withinSection38AppropriateReliefPower : Prop

def Section38RemedyAssessment.appropriate
    (r : Section38RemedyAssessment) : Prop :=
  r.allegedInfringementOrThreat → r.withinSection38AppropriateReliefPower

theorem section38_appropriate_relief_requires_alleged_infringement_or_threat
    (r : Section38RemedyAssessment)
    (h : r.appropriate)
    (hAllegation : r.allegedInfringementOrThreat) :
    r.withinSection38AppropriateReliefPower :=
  h hAllegation

/-- A grounded Section 38 enforcement case connects the constitutional
standing route to a remedy assessment for the same alleged infringement. -/
structure Section38GroundedEnforcementCase (Actor : Type) where
  claim : Section38GroundedEnforcementClaim Actor
  remedy : Section38RemedyAssessment
  remedyAssessesSameAllegation :
    remedy.allegedInfringementOrThreat = claim.allegedInfringementOrThreat

def Section38GroundedEnforcementCase.compliant
    {Actor : Type} (c : Section38GroundedEnforcementCase Actor) : Prop :=
  c.claim.mayApproachCourt ∧ c.remedy.appropriate

theorem section38_integrated_case_requires_grounded_standing
    {Actor : Type} (c : Section38GroundedEnforcementCase Actor)
    (h : c.compliant) :
    c.claim.facts.establishes c.claim.standingBasis c.claim.actor :=
  h.1.2.1

theorem section38_integrated_case_requires_competent_court
    {Actor : Type} (c : Section38GroundedEnforcementCase Actor)
    (h : c.compliant) :
    c.claim.competentCourtAvailable :=
  h.1.2.2

theorem section38_integrated_case_aligns_remedy_with_claim
    {Actor : Type} (c : Section38GroundedEnforcementCase Actor)
    (_h : c.compliant) :
    c.remedy.allegedInfringementOrThreat =
      c.claim.allegedInfringementOrThreat :=
  c.remedyAssessesSameAllegation

theorem section38_integrated_case_requires_appropriate_relief
    {Actor : Type} (c : Section38GroundedEnforcementCase Actor)
    (h : c.compliant) :
    c.remedy.appropriate :=
  h.2

/-! ## Section 39: interpretation and preservation of rights -/

/-- Mandatory and permissive interpretive instructions in section 39(1). -/
inductive InterpretationInstruction where
  | promoteUnderlyingValues
  | considerInternationalLaw
  | mayConsiderForeignLaw
  deriving DecidableEq, Repr

def section39Instructions : List InterpretationInstruction :=
  [ .promoteUnderlyingValues, .considerInternationalLaw, .mayConsiderForeignLaw ]

theorem section39_has_three_instructions :
    section39Instructions.length = 3 := by rfl

theorem section39_instructions_are_distinct :
    section39Instructions.Nodup := by decide

theorem section39_every_interpretive_instruction_is_listed :
    ∀ instruction : InterpretationInstruction,
      instruction ∈ section39Instructions := by
  intro instruction
  cases instruction <;> simp [section39Instructions]

/-- The three values expressly named in section 39(1)(a). -/
inductive Section39FoundingValue where
  | humanDignity
  | equality
  | freedom
  deriving DecidableEq, Repr

def section39FoundingValues : List Section39FoundingValue :=
  [ .humanDignity, .equality, .freedom ]

theorem section39_every_founding_value_is_listed :
    ∀ value : Section39FoundingValue, value ∈ section39FoundingValues := by
  intro value
  cases value <;> simp [section39FoundingValues]

theorem section39_founding_values_are_distinct :
    section39FoundingValues.Nodup := by decide

/-- Section 39(1): a court, tribunal or forum must promote the named values
and consider international law; foreign law is permissive, not mandatory. -/
structure Section39Interpretation where
  openAndDemocraticSocietyPromoted : Prop
  humanDignityPromoted : Prop
  equalityPromoted : Prop
  freedomPromoted : Prop
  internationalLawConsidered : Prop
  foreignLawConsidered : Prop

def Section39Interpretation.dischargeMandatoryDuties
    (i : Section39Interpretation) : Prop :=
  i.openAndDemocraticSocietyPromoted ∧ i.humanDignityPromoted ∧
  i.equalityPromoted ∧ i.freedomPromoted ∧ i.internationalLawConsidered


/-- Section 39(1): the mandatory interpretive duties attach to every court,
tribunal and forum when interpreting the Bill of Rights. Foreign-law
consideration remains a separate permissive power. -/
structure Section39UniversalInterpretationDuties (DecisionMaker : Type) where
  isCourtTribunalOrForum : DecisionMaker → Prop
  interpretingBillOfRights : DecisionMaker → Prop
  promotesOpenAndDemocraticSocietyValues : DecisionMaker → Prop
  promotesHumanDignity : DecisionMaker → Prop
  promotesEquality : DecisionMaker → Prop
  promotesFreedom : DecisionMaker → Prop
  considersInternationalLaw : DecisionMaker → Prop
  considersForeignLaw : DecisionMaker → Prop
  mandatoryDutiesForEveryInterpreter :
    ∀ decisionMaker, isCourtTribunalOrForum decisionMaker →
      interpretingBillOfRights decisionMaker →
      promotesOpenAndDemocraticSocietyValues decisionMaker ∧
      promotesHumanDignity decisionMaker ∧
      promotesEquality decisionMaker ∧ promotesFreedom decisionMaker ∧
      considersInternationalLaw decisionMaker

theorem section39_every_interpreter_has_mandatory_duties
    {DecisionMaker : Type}
    (duties : Section39UniversalInterpretationDuties DecisionMaker)
    (decisionMaker : DecisionMaker)
    (hInterpreter : duties.isCourtTribunalOrForum decisionMaker)
    (hTask : duties.interpretingBillOfRights decisionMaker) :
    duties.promotesOpenAndDemocraticSocietyValues decisionMaker ∧
      duties.promotesHumanDignity decisionMaker ∧
      duties.promotesEquality decisionMaker ∧
      duties.promotesFreedom decisionMaker ∧
      duties.considersInternationalLaw decisionMaker :=
  duties.mandatoryDutiesForEveryInterpreter decisionMaker hInterpreter hTask


/-- Foreign law is permissive under section 39(1)(c): all mandatory
section 39(1)(a)–(b) duties can be discharged without considering foreign law. -/
theorem section39_foreign_law_consideration_is_permissive :
    ∃ i : Section39Interpretation,
      i.dischargeMandatoryDuties ∧ ¬ i.foreignLawConsidered := by
  refine ⟨{
    openAndDemocraticSocietyPromoted := True
    humanDignityPromoted := True
    equalityPromoted := True
    freedomPromoted := True
    internationalLawConsidered := True
    foreignLawConsidered := False
  }, ?_, ?_⟩
  · simp [Section39Interpretation.dischargeMandatoryDuties]
  · simp

/-- Negative witnesses keep each of the three founding-value duties
independently necessary under section 39(1)(a). -/
def section39_1_a_missing_dignity_countermodel : Section39Interpretation where
  openAndDemocraticSocietyPromoted := True
  humanDignityPromoted := False
  equalityPromoted := True
  freedomPromoted := True
  internationalLawConsidered := True
  foreignLawConsidered := False

def section39_1_a_missing_equality_countermodel : Section39Interpretation where
  openAndDemocraticSocietyPromoted := True
  humanDignityPromoted := True
  equalityPromoted := False
  freedomPromoted := True
  internationalLawConsidered := True
  foreignLawConsidered := False

def section39_1_a_missing_freedom_countermodel : Section39Interpretation where
  openAndDemocraticSocietyPromoted := True
  humanDignityPromoted := True
  equalityPromoted := True
  freedomPromoted := False
  internationalLawConsidered := True
  foreignLawConsidered := False

theorem section39_1_a_dignity_is_required :
    ¬ section39_1_a_missing_dignity_countermodel.dischargeMandatoryDuties := by
  simp [Section39Interpretation.dischargeMandatoryDuties,
    section39_1_a_missing_dignity_countermodel]

theorem section39_1_a_equality_is_required :
    ¬ section39_1_a_missing_equality_countermodel.dischargeMandatoryDuties := by
  simp [Section39Interpretation.dischargeMandatoryDuties,
    section39_1_a_missing_equality_countermodel]

theorem section39_1_a_freedom_is_required :
    ¬ section39_1_a_missing_freedom_countermodel.dischargeMandatoryDuties := by
  simp [Section39Interpretation.dischargeMandatoryDuties,
    section39_1_a_missing_freedom_countermodel]

/-- International law is an independent mandatory limb of section
39(1)(b), not a substitute for the three founding-value duties. -/
def section39_1_b_missing_international_law_countermodel :
    Section39Interpretation where
  openAndDemocraticSocietyPromoted := True
  humanDignityPromoted := True
  equalityPromoted := True
  freedomPromoted := True
  internationalLawConsidered := False
  foreignLawConsidered := True

theorem section39_1_b_international_law_is_required :
    ¬ section39_1_b_missing_international_law_countermodel.dischargeMandatoryDuties := by
  simp [Section39Interpretation.dischargeMandatoryDuties,
    section39_1_b_missing_international_law_countermodel]

/-- Section 39(2): when interpreting legislation or developing common or
customary law, the decision-maker must promote the spirit, purport and
objects of the Bill of Rights. -/
inductive Section39Task where
  | interpretingLegislation
  | developingCommonLaw
  | developingCustomaryLaw
  deriving DecidableEq, Repr

def section39DevelopmentTasks : List Section39Task :=
  [ .interpretingLegislation, .developingCommonLaw, .developingCustomaryLaw ]

theorem section39_every_development_task_is_listed :
    ∀ task : Section39Task, task ∈ section39DevelopmentTasks := by
  intro task
  cases task <;> simp [section39DevelopmentTasks]

theorem section39_development_tasks_are_distinct :
    section39DevelopmentTasks.Nodup := by decide

structure Section39Development where
  task : Section39Task
  spiritPromoted : Prop
  purportPromoted : Prop
  objectsPromoted : Prop

def Section39Development.discharge
    (d : Section39Development) : Prop :=
  d.spiritPromoted ∧ d.purportPromoted ∧ d.objectsPromoted

theorem section39_development_requires_spirit_purport_and_objects
    (d : Section39Development)
    (h : d.discharge) :
    d.spiritPromoted ∧ d.purportPromoted ∧ d.objectsPromoted :=
  h


/-- Section 39(2): when a court, tribunal or forum performs one of the
three enumerated interpretive/development tasks, it must promote all three
aspects of the Bill of Rights. -/
structure Section39UniversalDevelopmentDuties (DecisionMaker : Type) where
  isCourtTribunalOrForum : DecisionMaker → Prop
  performsTask : DecisionMaker → Section39Task → Prop
  promotesSpirit : DecisionMaker → Section39Task → Prop
  promotesPurport : DecisionMaker → Section39Task → Prop
  promotesObjects : DecisionMaker → Section39Task → Prop
  everyRelevantTaskPromotesAllThree :
    ∀ decisionMaker task,
      isCourtTribunalOrForum decisionMaker →
      performsTask decisionMaker task →
      promotesSpirit decisionMaker task ∧
      promotesPurport decisionMaker task ∧
      promotesObjects decisionMaker task

theorem section39_every_relevant_development_task_promotes_all_three
    {DecisionMaker : Type}
    (duties : Section39UniversalDevelopmentDuties DecisionMaker)
    (decisionMaker : DecisionMaker) (task : Section39Task)
    (hInterpreter : duties.isCourtTribunalOrForum decisionMaker)
    (hTask : duties.performsTask decisionMaker task) :
    duties.promotesSpirit decisionMaker task ∧
      duties.promotesPurport decisionMaker task ∧
      duties.promotesObjects decisionMaker task :=
  duties.everyRelevantTaskPromotesAllThree
    decisionMaker task hInterpreter hTask


/-- Independent negative witnesses ensure that none of the three
section 39(2) objectives can be omitted from a development task. -/
def section39_2_missing_spirit_countermodel : Section39Development where
  task := .interpretingLegislation
  spiritPromoted := False
  purportPromoted := True
  objectsPromoted := True

def section39_2_missing_purport_countermodel : Section39Development where
  task := .developingCommonLaw
  spiritPromoted := True
  purportPromoted := False
  objectsPromoted := True

def section39_2_missing_objects_countermodel : Section39Development where
  task := .developingCustomaryLaw
  spiritPromoted := True
  purportPromoted := True
  objectsPromoted := False

theorem section39_2_spirit_is_required :
    ¬ section39_2_missing_spirit_countermodel.discharge := by
  simp [Section39Development.discharge, section39_2_missing_spirit_countermodel]

theorem section39_2_purport_is_required :
    ¬ section39_2_missing_purport_countermodel.discharge := by
  simp [Section39Development.discharge, section39_2_missing_purport_countermodel]

theorem section39_2_objects_are_required :
    ¬ section39_2_missing_objects_countermodel.discharge := by
  simp [Section39Development.discharge, section39_2_missing_objects_countermodel]

/-- Section 39(3): other rights and freedoms are preserved only to the
extent that they are consistent with the Bill of Rights. -/
inductive AdditionalRightSource where
  | commonLaw
  | customaryLaw
  | legislation
  deriving DecidableEq, Repr

def section39AdditionalRightSources : List AdditionalRightSource :=
  [ .commonLaw, .customaryLaw, .legislation ]

theorem section39_every_additional_right_source_is_listed :
    ∀ source : AdditionalRightSource,
      source ∈ section39AdditionalRightSources := by
  intro source
  cases source <;> simp [section39AdditionalRightSources]

theorem section39_additional_right_sources_are_distinct :
    section39AdditionalRightSources.Nodup := by decide

structure AdditionalRight where
  source : AdditionalRightSource
  recognisedOrConferred : Prop
  consistentWithBillOfRights : Prop

def AdditionalRight.preserved (r : AdditionalRight) : Prop :=
  r.recognisedOrConferred ∧ r.consistentWithBillOfRights

theorem section39_additional_right_requires_consistency
    (r : AdditionalRight) (h : r.preserved) :
    r.consistentWithBillOfRights := h.2

/-- Section 39(3)'s "to the extent" qualification is represented at the
level of portions of an additional right. A recognised right may have
preservable portions and portions inconsistent with the Bill; the model
does not collapse the whole right into one all-or-nothing consistency flag. -/
structure Section39ExtentPreservation (Extent : Type) where
  source : AdditionalRightSource
  recognisedOrConferred : Prop
  consistentWithBill : Extent → Prop
  preservedToExtent : Extent → Prop
  onlyConsistentExtentsArePreserved :
    ∀ extent, preservedToExtent extent → consistentWithBill extent

theorem section39_preservation_is_extent_limited
    {Extent : Type} (r : Section39ExtentPreservation Extent)
    (extent : Extent) (hPreserved : r.preservedToExtent extent) :
    r.consistentWithBill extent :=
  r.onlyConsistentExtentsArePreserved extent hPreserved

/-- Mixed case: an additional right recognised by common law has one
consistent portion that is preserved and another inconsistent portion that
is not. This demonstrates the source's extent-sensitive rather than
all-or-nothing qualification. -/
def section39_mixed_extent_preservation_countermodel :
    Section39ExtentPreservation Bool where
  source := .commonLaw
  recognisedOrConferred := True
  consistentWithBill := fun extent => extent = true
  preservedToExtent := fun extent => extent = true
  onlyConsistentExtentsArePreserved := by
    intro extent hPreserved
    exact hPreserved

theorem section39_consistent_portion_can_be_preserved :
    section39_mixed_extent_preservation_countermodel.preservedToExtent true ∧
      section39_mixed_extent_preservation_countermodel.consistentWithBill true := by
  exact ⟨rfl, rfl⟩

theorem section39_inconsistent_portion_is_not_preserved :
    ¬ section39_mixed_extent_preservation_countermodel.preservedToExtent false ∧
      ¬ section39_mixed_extent_preservation_countermodel.consistentWithBill false := by
  simp [section39_mixed_extent_preservation_countermodel]


/-- Equality grounds expressly enumerated in section 9(3). -/
inductive EqualityGround where
  | race
  | gender
  | sex
  | pregnancy
  | maritalStatus
  | ethnicOrSocialOrigin
  | colour
  | sexualOrientation
  | age
  | disability
  | religion
  | conscience
  | belief
  | culture
  | language
  | birth
  deriving DecidableEq, Repr

def section9Grounds : List EqualityGround :=
  [ .race, .gender, .sex, .pregnancy, .maritalStatus, .ethnicOrSocialOrigin
  , .colour, .sexualOrientation, .age, .disability, .religion, .conscience
  , .belief, .culture, .language, .birth
  ]

theorem section9_has_sixteen_listed_grounds :
    section9Grounds.length = 16 := by rfl

/-- Section 12(1): principal protections of freedom and security of the person. -/
inductive PersonalSecurityProtection where
  | freedomFromViolenceFromPublicOrPrivateSources
  | noArbitraryDeprivationOfFreedom
  | noDetentionWithoutTrial
  | freedomFromTorture
  | freedomFromCruelInhumanOrDegradingTreatment
  deriving DecidableEq, Repr

def section12Protections : List PersonalSecurityProtection :=
  [ .freedomFromViolenceFromPublicOrPrivateSources
  , .noArbitraryDeprivationOfFreedom, .noDetentionWithoutTrial
  , .freedomFromTorture, .freedomFromCruelInhumanOrDegradingTreatment
  ]

theorem section12_has_five_principal_protections :
    section12Protections.length = 5 := by rfl

/-- Section 29 distinguishes basic education from further education. -/
inductive EducationGuarantee where
  | basicEducationEveryone
  | furtherEducationProgressivelyAccessible
  | languageOfChoiceWhereReasonablyPracticable
  | independentEducationalInstitutionsSubjectToConditions
  deriving DecidableEq, Repr

/-- Distinct textual modes for the section 29 education guarantees. -/
inductive EducationRealisationMode where
  | immediatelyRealisable
  | progressiveAvailabilityAndAccessibility
  | reasonablePracticability
  | conditionalIndependentInstitution
  deriving DecidableEq, Repr

def EducationGuarantee.realisationMode : EducationGuarantee → EducationRealisationMode
  | .basicEducationEveryone => .immediatelyRealisable
  | .furtherEducationProgressivelyAccessible => .progressiveAvailabilityAndAccessibility
  | .languageOfChoiceWhereReasonablyPracticable => .reasonablePracticability
  | .independentEducationalInstitutionsSubjectToConditions => .conditionalIndependentInstitution

theorem section29_basic_education_is_immediately_realisable :
    EducationGuarantee.realisationMode .basicEducationEveryone =
      .immediatelyRealisable := by rfl

theorem section29_further_education_is_progressively_available_and_accessible :
    EducationGuarantee.realisationMode .furtherEducationProgressivelyAccessible =
      .progressiveAvailabilityAndAccessibility := by rfl

/-
The former case-law-derived private-school duty overlay has been excluded from
the constitutional formalisation. Section 29 is represented from its enacted
constitutional text; external judgments are not a source for this model.
-/

/-- The two section 29(1) guarantees are not collapsed into one. -/
def section29CoreGuarantees : List EducationGuarantee :=
  [ .basicEducationEveryone, .furtherEducationProgressivelyAccessible ]

theorem section29_has_two_core_guarantees :
    section29CoreGuarantees.length = 2 := by rfl

/-- The initial duration cap in section 37(2)(b), before an extension. -/
def initialEmergencyMaximumDays : Nat := 21

theorem initial_emergency_cap_is_21_days :
    initialEmergencyMaximumDays = 21 := by rfl

/-- Threat categories enumerated in section 37(1)(a). -/
inductive EmergencyThreat where
  | war
  | invasion
  | generalInsurrection
  | disorder
  | naturalDisaster
  | otherPublicEmergency
  deriving DecidableEq, Repr

def emergencyThreatCategories : List EmergencyThreat :=
  [ .war, .invasion, .generalInsurrection, .disorder
  , .naturalDisaster, .otherPublicEmergency ]

theorem emergency_threat_catalogue_has_six_distinct_categories :
    emergencyThreatCategories.length = 6 ∧
      emergencyThreatCategories.Nodup := by
  exact ⟨by rfl, by decide⟩

theorem every_emergency_threat_category_is_listed :
    ∀ category : EmergencyThreat,
      category ∈ emergencyThreatCategories := by
  intro category
  cases category <;> simp [emergencyThreatCategories]

/-- Section 37(1): threat, statutory authority and necessity are cumulative. -/
structure EmergencyDeclaration where
  authorisedByActOfParliament : Prop
  threatCategory : EmergencyThreat
  nationLifeThreatenedBy : EmergencyThreat → Prop
  necessaryToRestorePeaceAndOrder : Prop
  effectiveProspectively : Prop
  durationDays : Nat

/-- Section 37(1)–(2): statutory authority, a qualifying national threat,
necessity, prospective operation and the initial 21-day maximum are
cumulative requirements. Extensions are modelled separately below. -/
def EmergencyDeclaration.valid (e : EmergencyDeclaration) : Prop :=
  e.authorisedByActOfParliament ∧
  e.nationLifeThreatenedBy e.threatCategory ∧
  e.necessaryToRestorePeaceAndOrder ∧ e.effectiveProspectively ∧
  0 < e.durationDays ∧ e.durationDays ≤ initialEmergencyMaximumDays

theorem valid_emergency_declaration_has_qualifying_threat
    (e : EmergencyDeclaration) (h : e.valid) :
    e.nationLifeThreatenedBy e.threatCategory := h.2.1

theorem valid_emergency_declaration_requires_necessity
    (e : EmergencyDeclaration) (h : e.valid) :
    e.necessaryToRestorePeaceAndOrder := h.2.2.1

theorem valid_emergency_declaration_is_prospective
    (e : EmergencyDeclaration) (h : e.valid) :
    e.effectiveProspectively := h.2.2.2.1

theorem valid_initial_emergency_within_21_days
    (e : EmergencyDeclaration) (h : e.valid) :
    e.durationDays ≤ 21 := by
  exact h.2.2.2.2.2

/-- Extensions are limited to three months at a time. -/
def maximumEmergencyExtensionMonths : Nat := 3

/-- Section 37(2)(b): first and later extensions have different vote thresholds. -/
structure EmergencyExtension where
  underlyingDeclaration : EmergencyDeclaration
  isFirstExtension : Bool
  votesFor : Nat
  totalMembers : Nat
  publicDebateHeld : Prop
  durationMonths : Nat
  adoptedByNationalAssemblyResolution : Prop

def EmergencyExtension.valid (e : EmergencyExtension) : Prop :=
  e.underlyingDeclaration.valid ∧
  e.publicDebateHeld ∧
  0 < e.durationMonths ∧
  e.durationMonths ≤ maximumEmergencyExtensionMonths ∧
  0 < e.totalMembers ∧
  e.votesFor ≤ e.totalMembers ∧
  (if e.isFirstExtension then
    e.votesFor * 2 > e.totalMembers
  else
    e.votesFor * 100 ≥ e.totalMembers * 60) ∧
  e.adoptedByNationalAssemblyResolution

theorem valid_emergency_extension_follows_valid_declaration
    (e : EmergencyExtension) (h : e.valid) :
    e.underlyingDeclaration.valid := h.1

theorem valid_emergency_extension_has_public_debate
    (e : EmergencyExtension) (h : e.valid) : e.publicDebateHeld := h.2.1

theorem valid_emergency_extension_at_most_three_months
    (e : EmergencyExtension) (h : e.valid) :
    e.durationMonths ≤ 3 := h.2.2.2.1

theorem valid_emergency_extension_is_national_assembly_resolution
    (e : EmergencyExtension) (h : e.valid) :
    e.adoptedByNationalAssemblyResolution :=
  h.2.2.2.2.2.2.2

/-- Section 37(2): every consequential emergency measure is prospective
and may operate for no more than 21 days from declaration unless a valid
National Assembly extension covers the measure. The extension's own
duration and voting requirements are checked by EmergencyExtension.valid. -/
structure Section37EmergencyMeasureTemporalScope (Measure : Type) where
  isConsequentialMeasure : Measure → Prop
  effectiveProspectively : Measure → Prop
  effectiveFromDayAfterDeclaration : Measure → Nat
  effectiveUntilDayAfterDeclaration : Measure → Nat
  coveredByValidAssemblyExtension : Measure → Prop

def Section37EmergencyMeasureTemporalScope.compliant
    {Measure : Type} (s : Section37EmergencyMeasureTemporalScope Measure) : Prop :=
  ∀ measure, s.isConsequentialMeasure measure →
    s.effectiveProspectively measure ∧
    s.effectiveFromDayAfterDeclaration measure <
      s.effectiveUntilDayAfterDeclaration measure ∧
    (s.effectiveUntilDayAfterDeclaration measure ≤ 21 ∨
      s.coveredByValidAssemblyExtension measure)

theorem section37_2_every_consequential_measure_is_prospective_and_time_limited
    {Measure : Type} (s : Section37EmergencyMeasureTemporalScope Measure)
    (h : s.compliant) (measure : Measure) (hm : s.isConsequentialMeasure measure) :
    s.effectiveProspectively measure ∧
    s.effectiveFromDayAfterDeclaration measure <
      s.effectiveUntilDayAfterDeclaration measure ∧
    (s.effectiveUntilDayAfterDeclaration measure ≤ 21 ∨
      s.coveredByValidAssemblyExtension measure) :=
  h measure hm

def section37_2_retrospective_measure_countermodel :
    Section37EmergencyMeasureTemporalScope Unit where
  isConsequentialMeasure := fun _ => True
  effectiveProspectively := fun _ => False
  effectiveFromDayAfterDeclaration := fun _ => 0
  effectiveUntilDayAfterDeclaration := fun _ => 10
  coveredByValidAssemblyExtension := fun _ => False

theorem section37_2_retrospective_consequential_measure_is_invalid :
    ¬ section37_2_retrospective_measure_countermodel.compliant := by
  simp [Section37EmergencyMeasureTemporalScope.compliant,
    section37_2_retrospective_measure_countermodel]

def section37_2_over_21_days_without_extension_countermodel :
    Section37EmergencyMeasureTemporalScope Unit where
  isConsequentialMeasure := fun _ => True
  effectiveProspectively := fun _ => True
  effectiveFromDayAfterDeclaration := fun _ => 0
  effectiveUntilDayAfterDeclaration := fun _ => 22
  coveredByValidAssemblyExtension := fun _ => False

theorem section37_2_measure_over_21_days_requires_extension :
    ¬ section37_2_over_21_days_without_extension_countermodel.compliant := by
  simp [Section37EmergencyMeasureTemporalScope.compliant,
    section37_2_over_21_days_without_extension_countermodel]

/-- Universal section 37(1) scope: every actual declaration of a state
of emergency must satisfy the statutory authority, qualifying national
threat, necessity, prospectivity and initial duration requirements. -/
structure Section37UniversalEmergencyDeclarations (Event : Type) where
  isActualDeclaration : Event → Prop
  declarationFor : Event → EmergencyDeclaration

def Section37UniversalEmergencyDeclarations.compliant
    {Event : Type}
    (d : Section37UniversalEmergencyDeclarations Event) : Prop :=
  ∀ event, d.isActualDeclaration event →
    (d.declarationFor event).valid

theorem section37_1_every_actual_declaration_meets_all_conditions
    {Event : Type}
    (d : Section37UniversalEmergencyDeclarations Event)
    (h : d.compliant) (event : Event) (ha : d.isActualDeclaration event) :
    (d.declarationFor event).valid :=
  h event ha

def section37_1_unauthorised_declaration_countermodel :
    Section37UniversalEmergencyDeclarations Unit where
  isActualDeclaration := fun _ => True
  declarationFor := fun _ =>
    { authorisedByActOfParliament := False
      threatCategory := .war
      nationLifeThreatenedBy := fun _ => True
      necessaryToRestorePeaceAndOrder := True
      effectiveProspectively := True
      durationDays := 10 }

theorem section37_1_every_declaration_requires_parliamentary_act :
    ¬ section37_1_unauthorised_declaration_countermodel.compliant := by
  simp [Section37UniversalEmergencyDeclarations.compliant,
    EmergencyDeclaration.valid,
    section37_1_unauthorised_declaration_countermodel]

/-- Section 37(2)(a): every actual declaration must operate prospectively. -/
theorem section37_2_a_every_actual_declaration_is_prospective
    {Event : Type}
    (d : Section37UniversalEmergencyDeclarations Event)
    (h : d.compliant) (event : Event) (ha : d.isActualDeclaration event) :
    (d.declarationFor event).effectiveProspectively :=
  valid_emergency_declaration_is_prospective _ (h event ha)

/-- Section 37(2)(b): every actual declaration is initially limited to
21 days; extensions are separately governed by the Assembly rules. -/
theorem section37_2_b_every_actual_declaration_is_within_21_days
    {Event : Type}
    (d : Section37UniversalEmergencyDeclarations Event)
    (h : d.compliant) (event : Event) (ha : d.isActualDeclaration event) :
    (d.declarationFor event).durationDays ≤ 21 :=
  valid_initial_emergency_within_21_days _ (h event ha)

def section37_2_retrospective_declaration_countermodel :
    Section37UniversalEmergencyDeclarations Unit where
  isActualDeclaration := fun _ => True
  declarationFor := fun _ =>
    { authorisedByActOfParliament := True
      threatCategory := .war
      nationLifeThreatenedBy := fun _ => True
      necessaryToRestorePeaceAndOrder := True
      effectiveProspectively := False
      durationDays := 10 }

theorem section37_2_retrospective_declaration_is_invalid :
    ¬ section37_2_retrospective_declaration_countermodel.compliant := by
  simp [Section37UniversalEmergencyDeclarations.compliant,
    EmergencyDeclaration.valid,
    section37_2_retrospective_declaration_countermodel]

def section37_2_over_21_day_declaration_countermodel :
    Section37UniversalEmergencyDeclarations Unit where
  isActualDeclaration := fun _ => True
  declarationFor := fun _ =>
    { authorisedByActOfParliament := True
      threatCategory := .war
      nationLifeThreatenedBy := fun _ => True
      necessaryToRestorePeaceAndOrder := True
      effectiveProspectively := True
      durationDays := 22 }

theorem section37_2_over_21_day_declaration_is_invalid :
    ¬ section37_2_over_21_day_declaration_countermodel.compliant := by
  simp [Section37UniversalEmergencyDeclarations.compliant,
    EmergencyDeclaration.valid, initialEmergencyMaximumDays,
    section37_2_over_21_day_declaration_countermodel]

theorem section37_2_a_every_consequential_measure_is_prospective
    {Measure : Type} (s : Section37EmergencyMeasureTemporalScope Measure)
    (h : s.compliant) (measure : Measure)
    (hm : s.isConsequentialMeasure measure) :
    s.effectiveProspectively measure :=
  (h measure hm).1

theorem section37_2_b_every_consequential_measure_has_duration_or_extension_coverage
    {Measure : Type} (s : Section37EmergencyMeasureTemporalScope Measure)
    (h : s.compliant) (measure : Measure)
    (hm : s.isConsequentialMeasure measure) :
    s.effectiveFromDayAfterDeclaration measure <
      s.effectiveUntilDayAfterDeclaration measure ∧
    (s.effectiveUntilDayAfterDeclaration measure ≤ 21 ∨
      s.coveredByValidAssemblyExtension measure) :=
  (h measure hm).2

/-- A declaration must connect the selected statutory threat category to
an actual threat to the life of the nation; a free-standing threat Boolean
cannot satisfy section 37(1)(a). -/
theorem section37_1_every_actual_declaration_has_qualifying_threat
    {Event : Type}
    (d : Section37UniversalEmergencyDeclarations Event)
    (h : d.compliant) (event : Event) (ha : d.isActualDeclaration event) :
    (d.declarationFor event).nationLifeThreatenedBy
      (d.declarationFor event).threatCategory :=
  valid_emergency_declaration_has_qualifying_threat _ (h event ha)

/-- Every actual declaration must independently satisfy the necessity
condition in section 37(1)(b). -/
theorem section37_1_every_actual_declaration_is_necessary
    {Event : Type}
    (d : Section37UniversalEmergencyDeclarations Event)
    (h : d.compliant) (event : Event) (ha : d.isActualDeclaration event) :
    (d.declarationFor event).necessaryToRestorePeaceAndOrder :=
  valid_emergency_declaration_requires_necessity _ (h event ha)

def section37_1_unqualified_threat_countermodel :
    Section37UniversalEmergencyDeclarations Unit where
  isActualDeclaration := fun _ => True
  declarationFor := fun _ =>
    { authorisedByActOfParliament := True
      threatCategory := .war
      nationLifeThreatenedBy := fun _ => False
      necessaryToRestorePeaceAndOrder := True
      effectiveProspectively := True
      durationDays := 10 }

theorem section37_1_declaration_without_qualifying_national_threat_is_invalid :
    ¬ section37_1_unqualified_threat_countermodel.compliant := by
  simp [Section37UniversalEmergencyDeclarations.compliant,
    EmergencyDeclaration.valid,
    section37_1_unqualified_threat_countermodel]

def section37_1_unnecessary_declaration_countermodel :
    Section37UniversalEmergencyDeclarations Unit where
  isActualDeclaration := fun _ => True
  declarationFor := fun _ =>
    { authorisedByActOfParliament := True
      threatCategory := .war
      nationLifeThreatenedBy := fun _ => True
      necessaryToRestorePeaceAndOrder := False
      effectiveProspectively := True
      durationDays := 10 }

theorem section37_1_declaration_without_necessity_is_invalid :
    ¬ section37_1_unnecessary_declaration_countermodel.compliant := by
  simp [Section37UniversalEmergencyDeclarations.compliant,
    EmergencyDeclaration.valid,
    section37_1_unnecessary_declaration_countermodel]

/-- Universal section 37(2)(b) scope: every actual Assembly extension
must satisfy the duration, debate, resolution and voting requirements. -/
structure Section37UniversalEmergencyExtensions (Event : Type) where
  isActualExtension : Event → Prop
  extensionFor : Event → EmergencyExtension

def Section37UniversalEmergencyExtensions.compliant
    {Event : Type}
    (e : Section37UniversalEmergencyExtensions Event) : Prop :=
  ∀ event, e.isActualExtension event →
    (e.extensionFor event).valid

theorem section37_2_every_actual_extension_meets_all_conditions
    {Event : Type}
    (e : Section37UniversalEmergencyExtensions Event)
    (h : e.compliant) (event : Event) (he : e.isActualExtension event) :
    (e.extensionFor event).valid :=
  h event he

def section37_2_first_extension_without_majority_countermodel :
    Section37UniversalEmergencyExtensions Unit where
  isActualExtension := fun _ => True
  extensionFor := fun _ =>
    { underlyingDeclaration :=
        { authorisedByActOfParliament := True
          threatCategory := .war
          nationLifeThreatenedBy := fun _ => True
          necessaryToRestorePeaceAndOrder := True
          effectiveProspectively := True
          durationDays := 21 }
      isFirstExtension := True
      votesFor := 50
      totalMembers := 100
      publicDebateHeld := True
      durationMonths := 3
      adoptedByNationalAssemblyResolution := True }

theorem section37_2_first_extension_requires_majority_vote :
    ¬ section37_2_first_extension_without_majority_countermodel.compliant := by
  simp [Section37UniversalEmergencyExtensions.compliant,
    EmergencyExtension.valid, EmergencyDeclaration.valid,
    section37_2_first_extension_without_majority_countermodel]

/-- Section 37(3): the validity of each emergency measure is judicially reviewable. -/
inductive ReviewableEmergencyMatter where
  | declaration
  | extension
  | legislationOrExecutiveAction
  deriving DecidableEq, Repr

/-- Section 37(3): a competent court may determine the validity of each
listed emergency matter. This records the review route without asserting
that a challenge will succeed. -/
structure EmergencyJudicialReview where
  courtIsCompetent : Prop
  matter : ReviewableEmergencyMatter
  courtMayDetermineValidity : Prop

def EmergencyJudicialReview.withinSection37Three
    (r : EmergencyJudicialReview) : Prop :=
  r.courtIsCompetent ∧ r.courtMayDetermineValidity

/-- Universal section 37(3) jurisdiction: every competent court may
determine the validity of each of the three enumerated emergency matters. -/
structure Section37UniversalEmergencyJudicialReview (Court : Type) where
  isCompetentCourt : Court → Prop
  mayDetermineValidity : Court → ReviewableEmergencyMatter → Prop

def Section37UniversalEmergencyJudicialReview.compliant
    {Court : Type}
    (r : Section37UniversalEmergencyJudicialReview Court) : Prop :=
  ∀ court matter, r.isCompetentCourt court →
    r.mayDetermineValidity court matter

theorem section37_3_every_competent_court_may_review_each_emergency_matter
    {Court : Type}
    (r : Section37UniversalEmergencyJudicialReview Court)
    (h : r.compliant) (court : Court) (matter : ReviewableEmergencyMatter)
    (hc : r.isCompetentCourt court) :
    r.mayDetermineValidity court matter :=
  h court matter hc

def section37_3_competent_court_denied_extension_review_countermodel :
    Section37UniversalEmergencyJudicialReview Unit where
  isCompetentCourt := fun _ => True
  mayDetermineValidity := fun _ matter =>
    matter ≠ .extension

theorem section37_3_competent_court_may_review_extension :
    ¬ section37_3_competent_court_denied_extension_review_countermodel.compliant := by
  intro h
  have hCanReview := h () .extension True.intro
  exact hCanReview rfl

/-- Clause 37(3)(a): every competent court may determine the validity of
the declaration itself. -/
theorem section37_3_a_every_competent_court_may_review_declaration
    {Court : Type}
    (r : Section37UniversalEmergencyJudicialReview Court)
    (h : r.compliant) (court : Court) (hc : r.isCompetentCourt court) :
    r.mayDetermineValidity court .declaration :=
  h court .declaration hc

/-- Clause 37(3)(b): every competent court may determine the validity of
an extension of the declaration. -/
theorem section37_3_b_every_competent_court_may_review_extension
    {Court : Type}
    (r : Section37UniversalEmergencyJudicialReview Court)
    (h : r.compliant) (court : Court) (hc : r.isCompetentCourt court) :
    r.mayDetermineValidity court .extension :=
  h court .extension hc

/-- Clause 37(3)(c): every competent court may determine the validity of
consequential legislation or other action. -/
theorem section37_3_c_every_competent_court_may_review_legislation_or_action
    {Court : Type}
    (r : Section37UniversalEmergencyJudicialReview Court)
    (h : r.compliant) (court : Court) (hc : r.isCompetentCourt court) :
    r.mayDetermineValidity court .legislationOrExecutiveAction :=
  h court .legislationOrExecutiveAction hc

/-- A reusable negative witness for omission of any one of the three
enumerated emergency-review matter classes. -/
def section37_3_denied_matter_review_countermodel
    (deniedMatter : ReviewableEmergencyMatter) :
    Section37UniversalEmergencyJudicialReview Unit where
  isCompetentCourt := fun _ => True
  mayDetermineValidity := fun _ matter => matter ≠ deniedMatter

theorem section37_3_each_matter_class_must_be_reviewable
    (matter : ReviewableEmergencyMatter) :
    ¬ (section37_3_denied_matter_review_countermodel matter).compliant := by
  intro h
  have hReview := h () matter True.intro
  exact hReview rfl

theorem section37_3_a_declaration_review_is_required :
    ¬ (section37_3_denied_matter_review_countermodel .declaration).compliant :=
  section37_3_each_matter_class_must_be_reviewable .declaration

theorem section37_3_b_extension_review_is_required :
    ¬ (section37_3_denied_matter_review_countermodel .extension).compliant :=
  section37_3_each_matter_class_must_be_reviewable .extension

theorem section37_3_c_legislation_or_action_review_is_required :
    ¬ (section37_3_denied_matter_review_countermodel .legislationOrExecutiveAction).compliant :=
  section37_3_each_matter_class_must_be_reviewable .legislationOrExecutiveAction

/-- Conditions for derogation legislation under section 37(4)–(5). -/
structure EmergencyDerogation where
  strictlyRequiredByEmergency : Prop
  consistentWithApplicableInternationalLaw : Prop
  conformsToNonDerogationProhibitions : Prop
  publishedInGazetteAsSoonAsReasonablyPossible : Prop
  noIndemnityForUnlawfulActs : Prop
  noDerogationFromSection37 : Prop
  noDerogationFromProtectedNonDerogablePortions : Prop

def EmergencyDerogation.permitted (d : EmergencyDerogation) : Prop :=
  d.strictlyRequiredByEmergency ∧
  d.consistentWithApplicableInternationalLaw ∧
  d.conformsToNonDerogationProhibitions ∧
  d.publishedInGazetteAsSoonAsReasonablyPossible ∧
  d.noIndemnityForUnlawfulActs ∧
  d.noDerogationFromSection37 ∧
  d.noDerogationFromProtectedNonDerogablePortions

/-- Universal section 37(4)–(5) rules for every emergency-related
instrument. Subsection (4) applies to consequential legislation that
derogates from the Bill of Rights; subsection (5) applies to authorising Acts,
consequential legislation and consequential other action. -/
structure Section37EmergencyInstrumentRules (Instrument : Type) where
  authorisingAct : Instrument → Prop
  consequentialLegislation : Instrument → Prop
  consequentialOtherAction : Instrument → Prop
  derogatesFromBillOfRights : Instrument → Prop
  strictlyRequiredByEmergency : Instrument → Prop
  consistentWithApplicableInternationalLaw : Instrument → Prop
  conformsToSubsectionFive : Instrument → Prop
  publishedInGazetteAsSoonAsReasonablyPossible : Instrument → Prop
  permitsIndemnityForUnlawfulAct : Instrument → Prop
  permitsDerogationFromSection37 : Instrument → Prop
  permitsDerogationFromProtectedNonDerogableExtent : Instrument → Prop

def Section37EmergencyInstrumentRules.compliant
    {Instrument : Type}
    (r : Section37EmergencyInstrumentRules Instrument) : Prop :=
  (∀ instrument,
    (r.consequentialLegislation instrument ∧
      r.derogatesFromBillOfRights instrument) →
        r.strictlyRequiredByEmergency instrument ∧
        r.consistentWithApplicableInternationalLaw instrument ∧
        r.conformsToSubsectionFive instrument ∧
        r.publishedInGazetteAsSoonAsReasonablyPossible instrument) ∧
  (∀ instrument,
    (r.authorisingAct instrument ∨
      r.consequentialLegislation instrument ∨
      r.consequentialOtherAction instrument) →
        ¬ r.permitsIndemnityForUnlawfulAct instrument ∧
        ¬ r.permitsDerogationFromSection37 instrument ∧
        ¬ r.permitsDerogationFromProtectedNonDerogableExtent instrument)

theorem section37_4_every_derogating_consequential_law_meets_all_conditions
    {Instrument : Type}
    (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hlaw : r.consequentialLegislation instrument)
    (hderogates : r.derogatesFromBillOfRights instrument) :
    r.strictlyRequiredByEmergency instrument ∧
      r.consistentWithApplicableInternationalLaw instrument ∧
      r.conformsToSubsectionFive instrument ∧
      r.publishedInGazetteAsSoonAsReasonablyPossible instrument :=
  h.1 instrument ⟨hlaw, hderogates⟩

theorem section37_5_every_emergency_instrument_respects_all_prohibitions
    {Instrument : Type}
    (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hinScope : r.authorisingAct instrument ∨
      r.consequentialLegislation instrument ∨
      r.consequentialOtherAction instrument) :
    ¬ r.permitsIndemnityForUnlawfulAct instrument ∧
      ¬ r.permitsDerogationFromSection37 instrument ∧
      ¬ r.permitsDerogationFromProtectedNonDerogableExtent instrument :=
  h.2 instrument hinScope

/-- Section 37(4)(a): each derogating consequential law must be strictly
required by the emergency. -/
theorem section37_4_a_each_derogating_law_is_strictly_required
    {Instrument : Type} (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hlaw : r.consequentialLegislation instrument)
    (hderogates : r.derogatesFromBillOfRights instrument) :
    r.strictlyRequiredByEmergency instrument :=
  (h.1 instrument ⟨hlaw, hderogates⟩).1

/-- Section 37(4)(b)(i): each derogating consequential law must be
consistent with applicable international law. -/
theorem section37_4_b_i_each_derogating_law_is_internationally_consistent
    {Instrument : Type} (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hlaw : r.consequentialLegislation instrument)
    (hderogates : r.derogatesFromBillOfRights instrument) :
    r.consistentWithApplicableInternationalLaw instrument :=
  (h.1 instrument ⟨hlaw, hderogates⟩).2.1

/-- Section 37(4)(b)(ii): each derogating consequential law must conform
to the prohibitions in subsection (5). -/
theorem section37_4_b_ii_each_derogating_law_conforms_to_subsection_five
    {Instrument : Type} (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hlaw : r.consequentialLegislation instrument)
    (hderogates : r.derogatesFromBillOfRights instrument) :
    r.conformsToSubsectionFive instrument :=
  (h.1 instrument ⟨hlaw, hderogates⟩).2.2.1

/-- Section 37(4)(b)(iii): each derogating consequential law must be
published in the Gazette as soon as reasonably possible. -/
theorem section37_4_b_iii_each_derogating_law_is_published_promptly
    {Instrument : Type} (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hlaw : r.consequentialLegislation instrument)
    (hderogates : r.derogatesFromBillOfRights instrument) :
    r.publishedInGazetteAsSoonAsReasonablyPossible instrument :=
  (h.1 instrument ⟨hlaw, hderogates⟩).2.2.2

/-- Section 37(5)(a): every in-scope emergency instrument must prohibit
indemnity for unlawful acts. -/
theorem section37_5_a_every_in_scope_instrument_prohibits_indemnity
    {Instrument : Type} (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hinScope : r.authorisingAct instrument ∨
      r.consequentialLegislation instrument ∨
      r.consequentialOtherAction instrument) :
    ¬ r.permitsIndemnityForUnlawfulAct instrument :=
  (h.2 instrument hinScope).1

/-- Section 37(5)(b): every in-scope emergency instrument must prohibit
derogation from section 37 itself. -/
theorem section37_5_b_every_in_scope_instrument_prohibits_derogation_from_section37
    {Instrument : Type} (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hinScope : r.authorisingAct instrument ∨
      r.consequentialLegislation instrument ∨
      r.consequentialOtherAction instrument) :
    ¬ r.permitsDerogationFromSection37 instrument :=
  (h.2 instrument hinScope).2.1

/-- Section 37(5)(c): every in-scope emergency instrument must prohibit
derogation from the protected non-derogable extents. -/
theorem section37_5_c_every_in_scope_instrument_prohibits_protected_extent_derogation
    {Instrument : Type} (r : Section37EmergencyInstrumentRules Instrument)
    (h : r.compliant) (instrument : Instrument)
    (hinScope : r.authorisingAct instrument ∨
      r.consequentialLegislation instrument ∨
      r.consequentialOtherAction instrument) :
    ¬ r.permitsDerogationFromProtectedNonDerogableExtent instrument :=
  (h.2 instrument hinScope).2.2

def section37_4_missing_strict_necessity_countermodel :
    Section37EmergencyInstrumentRules Unit where
  authorisingAct := fun _ => False
  consequentialLegislation := fun _ => True
  consequentialOtherAction := fun _ => False
  derogatesFromBillOfRights := fun _ => True
  strictlyRequiredByEmergency := fun _ => False
  consistentWithApplicableInternationalLaw := fun _ => True
  conformsToSubsectionFive := fun _ => True
  publishedInGazetteAsSoonAsReasonablyPossible := fun _ => True
  permitsIndemnityForUnlawfulAct := fun _ => False
  permitsDerogationFromSection37 := fun _ => False
  permitsDerogationFromProtectedNonDerogableExtent := fun _ => False

theorem section37_4_strict_necessity_is_mandatory :
    ¬ section37_4_missing_strict_necessity_countermodel.compliant := by
  simp [Section37EmergencyInstrumentRules.compliant,
    section37_4_missing_strict_necessity_countermodel]

def section37_4_missing_international_law_countermodel :
    Section37EmergencyInstrumentRules Unit where
  authorisingAct := fun _ => False
  consequentialLegislation := fun _ => True
  consequentialOtherAction := fun _ => False
  derogatesFromBillOfRights := fun _ => True
  strictlyRequiredByEmergency := fun _ => True
  consistentWithApplicableInternationalLaw := fun _ => False
  conformsToSubsectionFive := fun _ => True
  publishedInGazetteAsSoonAsReasonablyPossible := fun _ => True
  permitsIndemnityForUnlawfulAct := fun _ => False
  permitsDerogationFromSection37 := fun _ => False
  permitsDerogationFromProtectedNonDerogableExtent := fun _ => False

theorem section37_4_b_i_international_law_consistency_is_mandatory :
    ¬ section37_4_missing_international_law_countermodel.compliant := by
  simp [Section37EmergencyInstrumentRules.compliant,
    section37_4_missing_international_law_countermodel]

def section37_4_missing_subsection_five_conformity_countermodel :
    Section37EmergencyInstrumentRules Unit where
  authorisingAct := fun _ => False
  consequentialLegislation := fun _ => True
  consequentialOtherAction := fun _ => False
  derogatesFromBillOfRights := fun _ => True
  strictlyRequiredByEmergency := fun _ => True
  consistentWithApplicableInternationalLaw := fun _ => True
  conformsToSubsectionFive := fun _ => False
  publishedInGazetteAsSoonAsReasonablyPossible := fun _ => True
  permitsIndemnityForUnlawfulAct := fun _ => False
  permitsDerogationFromSection37 := fun _ => False
  permitsDerogationFromProtectedNonDerogableExtent := fun _ => False

theorem section37_4_b_ii_subsection_five_conformity_is_mandatory :
    ¬ section37_4_missing_subsection_five_conformity_countermodel.compliant := by
  simp [Section37EmergencyInstrumentRules.compliant,
    section37_4_missing_subsection_five_conformity_countermodel]

def section37_4_missing_gazette_publication_countermodel :
    Section37EmergencyInstrumentRules Unit where
  authorisingAct := fun _ => False
  consequentialLegislation := fun _ => True
  consequentialOtherAction := fun _ => False
  derogatesFromBillOfRights := fun _ => True
  strictlyRequiredByEmergency := fun _ => True
  consistentWithApplicableInternationalLaw := fun _ => True
  conformsToSubsectionFive := fun _ => True
  publishedInGazetteAsSoonAsReasonablyPossible := fun _ => False
  permitsIndemnityForUnlawfulAct := fun _ => False
  permitsDerogationFromSection37 := fun _ => False
  permitsDerogationFromProtectedNonDerogableExtent := fun _ => False

theorem section37_4_b_iii_gazette_publication_is_mandatory :
    ¬ section37_4_missing_gazette_publication_countermodel.compliant := by
  simp [Section37EmergencyInstrumentRules.compliant,
    section37_4_missing_gazette_publication_countermodel]

def section37_5_indemnity_authorisation_countermodel :
    Section37EmergencyInstrumentRules Unit where
  authorisingAct := fun _ => True
  consequentialLegislation := fun _ => False
  consequentialOtherAction := fun _ => False
  derogatesFromBillOfRights := fun _ => False
  strictlyRequiredByEmergency := fun _ => True
  consistentWithApplicableInternationalLaw := fun _ => True
  conformsToSubsectionFive := fun _ => True
  publishedInGazetteAsSoonAsReasonablyPossible := fun _ => True
  permitsIndemnityForUnlawfulAct := fun _ => True
  permitsDerogationFromSection37 := fun _ => False
  permitsDerogationFromProtectedNonDerogableExtent := fun _ => False

theorem section37_5_indemnity_for_unlawful_acts_is_prohibited :
    ¬ section37_5_indemnity_authorisation_countermodel.compliant := by
  simp [Section37EmergencyInstrumentRules.compliant,
    section37_5_indemnity_authorisation_countermodel]

def section37_5_section37_derogation_countermodel :
    Section37EmergencyInstrumentRules Unit where
  authorisingAct := fun _ => False
  consequentialLegislation := fun _ => True
  consequentialOtherAction := fun _ => False
  derogatesFromBillOfRights := fun _ => False
  strictlyRequiredByEmergency := fun _ => True
  consistentWithApplicableInternationalLaw := fun _ => True
  conformsToSubsectionFive := fun _ => True
  publishedInGazetteAsSoonAsReasonablyPossible := fun _ => True
  permitsIndemnityForUnlawfulAct := fun _ => False
  permitsDerogationFromSection37 := fun _ => True
  permitsDerogationFromProtectedNonDerogableExtent := fun _ => False

theorem section37_5_derogation_from_section37_is_prohibited :
    ¬ section37_5_section37_derogation_countermodel.compliant := by
  simp [Section37EmergencyInstrumentRules.compliant,
    section37_5_section37_derogation_countermodel]

def section37_5_protected_extent_derogation_countermodel :
    Section37EmergencyInstrumentRules Unit where
  authorisingAct := fun _ => False
  consequentialLegislation := fun _ => False
  consequentialOtherAction := fun _ => True
  derogatesFromBillOfRights := fun _ => False
  strictlyRequiredByEmergency := fun _ => True
  consistentWithApplicableInternationalLaw := fun _ => True
  conformsToSubsectionFive := fun _ => True
  publishedInGazetteAsSoonAsReasonablyPossible := fun _ => True
  permitsIndemnityForUnlawfulAct := fun _ => False
  permitsDerogationFromSection37 := fun _ => False
  permitsDerogationFromProtectedNonDerogableExtent := fun _ => True

theorem section37_5_derogation_from_protected_extents_is_prohibited :
    ¬ section37_5_protected_extent_derogation_countermodel.compliant := by
  simp [Section37EmergencyInstrumentRules.compliant,
    section37_5_protected_extent_derogation_countermodel]

theorem emergency_extension_maximum_is_three_months :
    maximumEmergencyExtensionMonths = 3 := by rfl

/-- The seven rows in the section 37(5) table. -/
inductive NonDerogableProvision where
  | section9Equality
  | section10HumanDignity
  | section11Life
  | section12FreedomAndSecurity
  | section13SlaveryAndServitude
  | section28Children
  | section35ArrestedDetainedAndAccused
  deriving DecidableEq, Repr

def nonDerogableProvisions : List NonDerogableProvision :=
  [ .section9Equality, .section10HumanDignity, .section11Life
  , .section12FreedomAndSecurity, .section13SlaveryAndServitude
  , .section28Children, .section35ArrestedDetainedAndAccused
  ]

theorem non_derogable_table_has_seven_entries :
    nonDerogableProvisions.length = 7 := by rfl

theorem non_derogable_table_entries_are_distinct :
    nonDerogableProvisions.Nodup := by decide

/-- Exact protected extents transcribed from the section 37(5) table.
These are portions of rights, not declarations that every subsection is
non-derogable. -/
inductive NonDerogableExtent where
  | equalityUnfairDiscriminationOnRaceColourEthnicSocialOriginSexReligionLanguage
  | dignityEntireSection10
  | lifeEntireSection11
  | section12Subsection1ParagraphD
  | section12Subsection1ParagraphE
  | section12Subsection2ParagraphC
  | section13Slavery
  | section13Servitude
  | section28Subsection1ParagraphD
  | section28Subsection1ParagraphE
  | section28Subsection1ParagraphGSubparagraphI
  | section28Subsection1ParagraphGSubparagraphII
  | section28Subsection1ParagraphIForChildren15AndYounger
  | section35Subsection1ParagraphA
  | section35Subsection1ParagraphB
  | section35Subsection1ParagraphC
  | section35Subsection2ParagraphD
  | section35Subsection3ParagraphsAThroughOExceptD
  | section35Subsection4
  | section35Subsection5UnfairTrialEvidenceExclusion
  deriving DecidableEq, Repr
def section37ProtectedExtents : List NonDerogableExtent :=
  [ .equalityUnfairDiscriminationOnRaceColourEthnicSocialOriginSexReligionLanguage
  , .dignityEntireSection10, .lifeEntireSection11
  , .section12Subsection1ParagraphD, .section12Subsection1ParagraphE
  , .section12Subsection2ParagraphC, .section13Slavery, .section13Servitude
  , .section28Subsection1ParagraphD, .section28Subsection1ParagraphE
  , .section28Subsection1ParagraphGSubparagraphI
  , .section28Subsection1ParagraphGSubparagraphII
  , .section28Subsection1ParagraphIForChildren15AndYounger
  , .section35Subsection1ParagraphA, .section35Subsection1ParagraphB
  , .section35Subsection1ParagraphC, .section35Subsection2ParagraphD
  , .section35Subsection3ParagraphsAThroughOExceptD, .section35Subsection4
  , .section35Subsection5UnfairTrialEvidenceExclusion
  ]

/-- Section 37(5) protects the whole of section 11 from derogation. -/
theorem section11_entire_right_is_listed_as_non_derogable :
    NonDerogableExtent.lifeEntireSection11 ∈ section37ProtectedExtents := by
  decide


theorem section37_has_twenty_protected_extents :
    section37ProtectedExtents.length = 20 := by rfl

theorem section37_protected_extents_are_distinct :
    section37ProtectedExtents.Nodup := by decide

/-! ## Sections 37(6)–(8): emergency detention safeguards -/

/-- Procedural safeguards applicable to detention without trial resulting
from an emergency derogation under section 37(6). -/
structure EmergencyDetentionSafeguards where
  adultFamilyMemberOrFriendContactedAsSoonAsReasonablyPossible : Prop
  gazetteNoticePublishedWithinDays : Nat
  detaineeNameAndPlacePublished : Prop
  emergencyMeasureIdentifiedInNotice : Prop
  detaineeMayChooseMedicalPractitioner : Prop
  medicalVisitsAllowedAtReasonableTimes : Prop
  detaineeMayChooseLegalRepresentative : Prop
  legalVisitsAllowedAtReasonableTimes : Prop
  initialCourtReviewWithinDays : Nat
  initialCourtReviewAsSoonAsReasonablyPossible : Prop
  courtReleasesUnlessContinuedDetentionNecessary : Prop
  detaineeMayAppearPersonally : Prop
  detaineeMayBeRepresentedAtReview : Prop
  detaineeMayMakeRepresentations : Prop
  writtenReasonsPresentedByState : Prop
  writtenReasonsCopyGivenToDetaineeAtLeastDaysBeforeReview : Nat

def EmergencyDetentionSafeguards.valid
    (s : EmergencyDetentionSafeguards) : Prop :=
  s.adultFamilyMemberOrFriendContactedAsSoonAsReasonablyPossible ∧
  s.gazetteNoticePublishedWithinDays ≤ 5 ∧
  s.detaineeNameAndPlacePublished ∧
  s.emergencyMeasureIdentifiedInNotice ∧
  s.detaineeMayChooseMedicalPractitioner ∧
  s.medicalVisitsAllowedAtReasonableTimes ∧
  s.detaineeMayChooseLegalRepresentative ∧
  s.legalVisitsAllowedAtReasonableTimes ∧
  s.initialCourtReviewWithinDays ≤ 10 ∧
  s.initialCourtReviewAsSoonAsReasonablyPossible ∧
  s.courtReleasesUnlessContinuedDetentionNecessary ∧
  s.detaineeMayAppearPersonally ∧
  s.detaineeMayBeRepresentedAtReview ∧
  s.detaineeMayMakeRepresentations ∧
  s.writtenReasonsPresentedByState ∧
  s.writtenReasonsCopyGivenToDetaineeAtLeastDaysBeforeReview ≥ 2

/-- The eight section 37(6) safeguards attach conditionally to a person
detained without trial in consequence of an emergency derogation. The
trigger is not inferred merely from detention or from a state of emergency. -/
structure EmergencyDetentionCase where
  detainedWithoutTrialInConsequenceOfEmergencyDerogation : Prop
  safeguards : EmergencyDetentionSafeguards

def EmergencyDetentionCase.compliant (c : EmergencyDetentionCase) : Prop :=
  c.detainedWithoutTrialInConsequenceOfEmergencyDerogation →
    c.safeguards.valid

/-- A person outside the section 37(6) trigger does not acquire the
subsection's special eight-safeguard condition merely by being detained. -/
theorem section37_6_safeguards_are_triggered_by_qualifying_detention
    (c : EmergencyDetentionCase)
    (h : c.compliant)
    (hQualifying : c.detainedWithoutTrialInConsequenceOfEmergencyDerogation) :
    c.safeguards.valid :=
  h hQualifying

theorem section37_6_no_qualifying_detention_no_special_trigger
    (c : EmergencyDetentionCase)
    (hNoTrigger : ¬ c.detainedWithoutTrialInConsequenceOfEmergencyDerogation) :
    c.compliant := by
  intro hTrigger
  exact False.elim (hNoTrigger hTrigger)

/-- Universal section 37(6) scope: every person whose detention satisfies
the subsection's trigger must receive all eight safeguards. -/
structure Section37UniversalEmergencyDetentionSafeguards (Person : Type) where
  detainedWithoutTrialInConsequenceOfEmergencyDerogation : Person → Prop
  safeguards : Person → EmergencyDetentionSafeguards
  everyQualifyingDetaineeReceivesSafeguards :
    ∀ person,
      detainedWithoutTrialInConsequenceOfEmergencyDerogation person →
        (safeguards person).valid

theorem section37_6_every_qualifying_detainee_receives_all_safeguards
    {Person : Type}
    (framework : Section37UniversalEmergencyDetentionSafeguards Person)
    (person : Person)
    (hQualifying :
      framework.detainedWithoutTrialInConsequenceOfEmergencyDerogation person) :
    (framework.safeguards person).valid :=
  framework.everyQualifyingDetaineeReceivesSafeguards person hQualifying

/-- Clause-specific projections from the universal section 37(6)
safeguard package. -/
theorem section37_6_a_qualifying_detainee_has_prompt_family_or_friend_contact
    (s : EmergencyDetentionSafeguards) (h : s.valid) :
    s.adultFamilyMemberOrFriendContactedAsSoonAsReasonablyPossible := by
  rcases h with ⟨ha, hb, hc, hd, he, hf, hg, hh, hi, hj, hk, hl, hm, hn, ho, hp⟩
  exact ha

theorem section37_6_b_qualifying_detainee_has_timely_complete_gazette_notice
    (s : EmergencyDetentionSafeguards) (h : s.valid) :
    s.gazetteNoticePublishedWithinDays ≤ 5 ∧
      s.detaineeNameAndPlacePublished ∧ s.emergencyMeasureIdentifiedInNotice := by
  rcases h with ⟨ha, hb, hc, hd, he, hf, hg, hh, hi, hj, hk, hl, hm, hn, ho, hp⟩
  exact ⟨hb, hc, hd⟩

theorem section37_6_c_qualifying_detainee_may_choose_and_see_medical_practitioner
    (s : EmergencyDetentionSafeguards) (h : s.valid) :
    s.detaineeMayChooseMedicalPractitioner ∧
      s.medicalVisitsAllowedAtReasonableTimes := by
  rcases h with ⟨ha, hb, hc, hd, he, hf, hg, hh, hi, hj, hk, hl, hm, hn, ho, hp⟩
  exact ⟨he, hf⟩

theorem section37_6_d_qualifying_detainee_may_choose_and_see_legal_representative
    (s : EmergencyDetentionSafeguards) (h : s.valid) :
    s.detaineeMayChooseLegalRepresentative ∧
      s.legalVisitsAllowedAtReasonableTimes := by
  rcases h with ⟨ha, hb, hc, hd, he, hf, hg, hh, hi, hj, hk, hl, hm, hn, ho, hp⟩
  exact ⟨hg, hh⟩

theorem section37_6_e_initial_review_is_timely_and_release_is_presumptive
    (s : EmergencyDetentionSafeguards) (h : s.valid) :
    s.initialCourtReviewWithinDays ≤ 10 ∧
      s.initialCourtReviewAsSoonAsReasonablyPossible ∧
      s.courtReleasesUnlessContinuedDetentionNecessary := by
  rcases h with ⟨ha, hb, hc, hd, he, hf, hg, hh, hi, hj, hk, hl, hm, hn, ho, hp⟩
  exact ⟨hi, hj, hk⟩

theorem section37_6_g_detainee_may_appear_be_represented_and_make_representations
    (s : EmergencyDetentionSafeguards) (h : s.valid) :
    s.detaineeMayAppearPersonally ∧
      s.detaineeMayBeRepresentedAtReview ∧ s.detaineeMayMakeRepresentations := by
  rcases h with ⟨ha, hb, hc, hd, he, hf, hg, hh, hi, hj, hk, hl, hm, hn, ho, hp⟩
  exact ⟨hl, hm, hn⟩

theorem section37_6_h_state_presents_written_reasons_and_serves_them_two_days_early
    (s : EmergencyDetentionSafeguards) (h : s.valid) :
    s.writtenReasonsPresentedByState ∧
      s.writtenReasonsCopyGivenToDetaineeAtLeastDaysBeforeReview ≥ 2 := by
  rcases h with ⟨ha, hb, hc, hd, he, hf, hg, hh, hi, hj, hk, hl, hm, hn, ho, hp⟩
  exact ⟨ho, hp⟩

/-- Countermodel: a qualifying emergency detainee whose Gazette notice is
late does not satisfy the cumulative subsection (6) safeguards. -/
def section37_6_late_notice_countermodel : EmergencyDetentionCase where
  detainedWithoutTrialInConsequenceOfEmergencyDerogation := True
  safeguards :=
    { adultFamilyMemberOrFriendContactedAsSoonAsReasonablyPossible := True
      gazetteNoticePublishedWithinDays := 6
      detaineeNameAndPlacePublished := True
      emergencyMeasureIdentifiedInNotice := True
      detaineeMayChooseMedicalPractitioner := True
      medicalVisitsAllowedAtReasonableTimes := True
      detaineeMayChooseLegalRepresentative := True
      legalVisitsAllowedAtReasonableTimes := True
      initialCourtReviewWithinDays := 10
      initialCourtReviewAsSoonAsReasonablyPossible := True
      courtReleasesUnlessContinuedDetentionNecessary := True
      detaineeMayAppearPersonally := True
      detaineeMayBeRepresentedAtReview := True
      detaineeMayMakeRepresentations := True
      writtenReasonsPresentedByState := True
      writtenReasonsCopyGivenToDetaineeAtLeastDaysBeforeReview := 2 }

theorem section37_6_late_notice_is_noncompliant :
    ¬ section37_6_late_notice_countermodel.compliant := by
  intro h
  have hValid := h True.intro
  simp [EmergencyDetentionSafeguards.valid,
    section37_6_late_notice_countermodel] at hValid

/-- A further review may be sought once ten days have elapsed since the
previous review; release remains mandatory unless continued detention is
still necessary to restore peace and order. -/
structure RepeatedEmergencyDetentionReview where
  daysSincePreviousReview : Nat
  detaineeMayApplyForFurtherReview : Prop
  courtReleasesUnlessStillNecessary : Prop
  detaineeMayAppearPersonally : Prop
  detaineeMayBeRepresentedByLegalPractitioner : Prop
  detaineeMayMakeRepresentations : Prop
  stateProvidesWrittenReasons : Prop
  writtenReasonsCopyGivenToDetaineeAtLeastDaysBeforeReview : Nat

def RepeatedEmergencyDetentionReview.valid
    (r : RepeatedEmergencyDetentionReview) : Prop :=
  r.daysSincePreviousReview ≥ 10 ∧
  r.detaineeMayApplyForFurtherReview ∧
  r.courtReleasesUnlessStillNecessary ∧
  r.detaineeMayAppearPersonally ∧
  r.detaineeMayBeRepresentedByLegalPractitioner ∧
  r.detaineeMayMakeRepresentations ∧
  r.stateProvidesWrittenReasons ∧
  r.writtenReasonsCopyGivenToDetaineeAtLeastDaysBeforeReview ≥ 2

theorem valid_repeated_emergency_review_preserves_application_right
    (r : RepeatedEmergencyDetentionReview)
    (h : r.valid) :
    r.detaineeMayApplyForFurtherReview :=
  h.2.1

/-- Section 37(6)(f): every qualifying detainee whose previous
review is at least ten days past must be able to apply for a further review.
The full review record preserves the release, participation and written-
reasons safeguards applicable to that review. -/
structure Section37UniversalRepeatedEmergencyDetentionReview (Person : Type) where
  furtherReviewPeriodReached : Person → Prop
  reviewFor : Person → RepeatedEmergencyDetentionReview

def Section37UniversalRepeatedEmergencyDetentionReview.compliant
    {Person : Type}
    (framework : Section37UniversalRepeatedEmergencyDetentionReview Person) : Prop :=
  ∀ person, framework.furtherReviewPeriodReached person →
    (framework.reviewFor person).valid

theorem section37_6_f_every_eligible_detainee_has_further_review
    {Person : Type}
    (framework : Section37UniversalRepeatedEmergencyDetentionReview Person)
    (h : framework.compliant) (person : Person)
    (hEligible : framework.furtherReviewPeriodReached person) :
    (framework.reviewFor person).valid :=
  h person hEligible

def section37_6_f_denied_further_review_countermodel :
    Section37UniversalRepeatedEmergencyDetentionReview Unit where
  furtherReviewPeriodReached := fun _ => True
  reviewFor := fun _ =>
    { daysSincePreviousReview := 10
      detaineeMayApplyForFurtherReview := False
      courtReleasesUnlessStillNecessary := True
      detaineeMayAppearPersonally := True
      detaineeMayBeRepresentedByLegalPractitioner := True
      detaineeMayMakeRepresentations := True
      stateProvidesWrittenReasons := True
      writtenReasonsCopyGivenToDetaineeAtLeastDaysBeforeReview := 2 }

theorem section37_6_f_further_review_access_is_required :
    ¬ section37_6_f_denied_further_review_countermodel.compliant := by
  intro h
  have hValid := h () True.intro
  simp [Section37UniversalRepeatedEmergencyDetentionReview.compliant,
    RepeatedEmergencyDetentionReview.valid,
    section37_6_f_denied_further_review_countermodel] at hValid

/-- Section 37(7): release bars re-detention on the same grounds unless a
court is first shown good cause. -/
structure EmergencyRedetention where
  releasedByCourt : Prop
  sameGrounds : Prop
  priorCourtFindingOfGoodCause : Prop

def EmergencyRedetention.permitted (r : EmergencyRedetention) : Prop :=
  r.releasedByCourt ∧ r.sameGrounds → r.priorCourtFindingOfGoodCause

/-- Universal section 37(7) prohibition: for every person released
by a court, re-detention on the same grounds requires the State first to
show good cause to a court. -/
structure Section37UniversalEmergencyRedetention (Event : Type) where
  releasedByCourt : Event → Prop
  sameGrounds : Event → Prop
  priorCourtFindingOfGoodCause : Event → Prop

def Section37UniversalEmergencyRedetention.compliant
    {Event : Type}
    (r : Section37UniversalEmergencyRedetention Event) : Prop :=
  ∀ event, r.releasedByCourt event ∧ r.sameGrounds event →
    r.priorCourtFindingOfGoodCause event

theorem section37_7_every_same_ground_redetention_requires_prior_good_cause
    {Event : Type}
    (r : Section37UniversalEmergencyRedetention Event)
    (h : r.compliant) (event : Event)
    (hReleased : r.releasedByCourt event) (hSameGrounds : r.sameGrounds event) :
    r.priorCourtFindingOfGoodCause event :=
  h event ⟨hReleased, hSameGrounds⟩

def section37_7_same_ground_redetention_without_good_cause_countermodel :
    Section37UniversalEmergencyRedetention Unit where
  releasedByCourt := fun _ => True
  sameGrounds := fun _ => True
  priorCourtFindingOfGoodCause := fun _ => False

theorem section37_7_same_ground_redetention_requires_good_cause :
    ¬ section37_7_same_ground_redetention_without_good_cause_countermodel.compliant := by
  simp [Section37UniversalEmergencyRedetention.compliant,
    section37_7_same_ground_redetention_without_good_cause_countermodel]

/-- Section 37(8) substitutes applicable international humanitarian-law
standards for the section 37(6) and (7) safeguards only for a non-citizen
detained as a consequence of an international armed conflict. -/
structure InternationalConflictDetention where
  isNotSouthAfricanCitizen : Prop
  detainedInConsequenceOfInternationalArmedConflict : Prop
  compliesWithApplicableInternationalHumanitarianLaw : Prop

/-- Section 37(8)'s scope condition is distinct from the separate
requirement to comply with applicable international humanitarian law. -/
def InternationalConflictDetention.exceptionApplies
    (d : InternationalConflictDetention) : Prop :=
  d.isNotSouthAfricanCitizen ∧
  d.detainedInConsequenceOfInternationalArmedConflict

def InternationalConflictDetention.compliantWithSection37Eight
    (d : InternationalConflictDetention) : Prop :=
  d.exceptionApplies → d.compliesWithApplicableInternationalHumanitarianLaw

/-- Integrated section 37(6)–(8) regime. The international-armed-conflict
exception displaces the subsection (6)–(7) safeguards only when both textual
conditions are met; in that case the Republic must comply with the
international humanitarian-law standards binding on it. -/
structure Section37DetentionRegime where
  isNotSouthAfricanCitizen : Prop
  detainedInConsequenceOfInternationalArmedConflict : Prop
  safeguardsUnderSubsectionsSixAndSevenCompliedWith : Prop
  applicableInternationalHumanitarianLawCompliedWith : Prop

def Section37DetentionRegime.exceptionApplies
    (r : Section37DetentionRegime) : Prop :=
  r.isNotSouthAfricanCitizen ∧
    r.detainedInConsequenceOfInternationalArmedConflict

def Section37DetentionRegime.compliant
    (r : Section37DetentionRegime) : Prop :=
  (r.exceptionApplies →
    r.applicableInternationalHumanitarianLawCompliedWith) ∧
  (¬ r.exceptionApplies →
    r.safeguardsUnderSubsectionsSixAndSevenCompliedWith)

theorem section37_8_exception_requires_binding_ihl_compliance
    (r : Section37DetentionRegime) (h : r.compliant)
    (hException : r.exceptionApplies) :
    r.applicableInternationalHumanitarianLawCompliedWith :=
  h.1 hException

theorem section37_8_nonqualifying_person_remains_under_six_and_seven
    (r : Section37DetentionRegime) (h : r.compliant)
    (hNoException : ¬ r.exceptionApplies) :
    r.safeguardsUnderSubsectionsSixAndSevenCompliedWith :=
  h.2 hNoException

theorem section37_8_non_citizen_alone_does_not_trigger_exception :
    ∃ r : Section37DetentionRegime,
      r.isNotSouthAfricanCitizen ∧
      ¬ r.detainedInConsequenceOfInternationalArmedConflict ∧
      ¬ r.exceptionApplies := by
  exact ⟨
    { isNotSouthAfricanCitizen := True
      detainedInConsequenceOfInternationalArmedConflict := False
      safeguardsUnderSubsectionsSixAndSevenCompliedWith := True
      applicableInternationalHumanitarianLawCompliedWith := True },
    True.intro, id, by simp [Section37DetentionRegime.exceptionApplies]⟩

theorem section37_8_conflict_alone_does_not_trigger_exception :
    ∃ r : Section37DetentionRegime,
      r.detainedInConsequenceOfInternationalArmedConflict ∧
      ¬ r.isNotSouthAfricanCitizen ∧
      ¬ r.exceptionApplies := by
  exact ⟨
    { isNotSouthAfricanCitizen := False
      detainedInConsequenceOfInternationalArmedConflict := True
      safeguardsUnderSubsectionsSixAndSevenCompliedWith := True
      applicableInternationalHumanitarianLawCompliedWith := True },
    True.intro, id, by simp [Section37DetentionRegime.exceptionApplies]⟩

theorem section37EightExceptionDoesNotDependOnCompliance
    (d : InternationalConflictDetention)
    (h : d.exceptionApplies) :
    d.isNotSouthAfricanCitizen ∧
      d.detainedInConsequenceOfInternationalArmedConflict :=
  h


/-! ## Detailed equality, dignity, life, privacy, religion and expression rules -/

/-- Section 9(1): the three express equality guarantees are separately
represented. Each remains a distinct proposition; no limb is inferred from
either of the others. -/
structure EqualityBeforeLaw where
  equalBeforeLaw : Prop
  equalProtectionOfLaw : Prop
  equalBenefitOfLaw : Prop

def EqualityBeforeLaw.guaranteed (e : EqualityBeforeLaw) : Prop :=
  e.equalBeforeLaw ∧ e.equalProtectionOfLaw ∧ e.equalBenefitOfLaw

/-- Section 9(1) universal scope: each person is the holder of all three
distinct guarantees. Their substantive interpretation remains a legal input. -/
structure Section9UniversalEquality (Person : Type) where
  equalBeforeLaw : Person → Prop
  equalProtectionOfLaw : Person → Prop
  equalBenefitOfLaw : Person → Prop
  everyPersonEqualBeforeLaw :
    ∀ person, equalBeforeLaw person
  everyPersonReceivesEqualProtection :
    ∀ person, equalProtectionOfLaw person
  everyPersonReceivesEqualBenefit :
    ∀ person, equalBenefitOfLaw person

theorem section9_1_every_person_equal_before_law
    {Person : Type} (e : Section9UniversalEquality Person)
    (person : Person) : e.equalBeforeLaw person :=
  e.everyPersonEqualBeforeLaw person

theorem section9_1_every_person_has_equal_protection
    {Person : Type} (e : Section9UniversalEquality Person)
    (person : Person) : e.equalProtectionOfLaw person :=
  e.everyPersonReceivesEqualProtection person

theorem section9_1_every_person_has_equal_benefit
    {Person : Type} (e : Section9UniversalEquality Person)
    (person : Person) : e.equalBenefitOfLaw person :=
  e.everyPersonReceivesEqualBenefit person

theorem section9_1_guarantees_three_distinct_limb_types
    (e : EqualityBeforeLaw) :
    e.guaranteed ↔
      (e.equalBeforeLaw ∧ e.equalProtectionOfLaw ∧ e.equalBenefitOfLaw) :=
  Iff.rfl

/-- Each Section 9(1) limb can hold while either of the other two does not.
This guards against accidental substitution of one guarantee for another. -/
theorem section9_1_equal_before_law_does_not_entail_other_limbs :
    ∃ e : EqualityBeforeLaw,
      e.equalBeforeLaw ∧ ¬ e.equalProtectionOfLaw ∧
        ¬ e.equalBenefitOfLaw := by
  exact ⟨⟨True, False, False⟩, True.intro, id, id⟩

theorem section9_1_equal_protection_does_not_entail_other_limbs :
    ∃ e : EqualityBeforeLaw,
      e.equalProtectionOfLaw ∧ ¬ e.equalBeforeLaw ∧
        ¬ e.equalBenefitOfLaw := by
  exact ⟨⟨False, True, False⟩, True.intro, id, id⟩

theorem section9_1_equal_benefit_does_not_entail_other_limbs :
    ∃ e : EqualityBeforeLaw,
      e.equalBenefitOfLaw ∧ ¬ e.equalBeforeLaw ∧
        ¬ e.equalProtectionOfLaw := by
  exact ⟨⟨False, False, True⟩, True.intro, id, id⟩

/-- Section 9(2) states that full and equal enjoyment of all rights and
freedoms is included in equality's content. This is a normative inclusion,
not a finding that any person in fact enjoys a right fully or equally. -/
structure Section9FullEqualEnjoyment (Person RightOrFreedom : Type) where
  equalityIncludesFullAndEqualEnjoyment : Person → RightOrFreedom → Prop
  everyPersonAndRightIncluded :
    ∀ person rightOrFreedom,
      equalityIncludesFullAndEqualEnjoyment person rightOrFreedom
  actuallyEnjoyedFullyAndEqually : Person → RightOrFreedom → Prop

theorem section9_2_full_and_equal_enjoyment_is_part_of_equality
    {Person RightOrFreedom : Type}
    (e : Section9FullEqualEnjoyment Person RightOrFreedom)
    (person : Person) (rightOrFreedom : RightOrFreedom) :
    e.equalityIncludesFullAndEqualEnjoyment person rightOrFreedom :=
  e.everyPersonAndRightIncluded person rightOrFreedom

/-- The normative inclusion in equality does not assert that the enjoyment
is already achieved in fact. -/
theorem section9_2_inclusion_does_not_assert_actual_enjoyment :
    ∃ e : Section9FullEqualEnjoyment Unit Unit,
      e.equalityIncludesFullAndEqualEnjoyment () () ∧
        ¬ e.actuallyEnjoyedFullyAndEqually () () := by
  refine ⟨{
    equalityIncludesFullAndEqualEnjoyment := fun _ _ => True
    everyPersonAndRightIncluded := by intro _ _; trivial
    actuallyEnjoyedFullyAndEqually := fun _ _ => False
  }, ?_⟩
  exact ⟨True.intro, id⟩

/-- Section 9(2) distinguishes an individual beneficiary from a category
of persons. A category is represented by a non-empty set of persons. -/
inductive EqualityAdvancementBeneficiary (Person : Type) where
  | person (beneficiary : Person)
  | categoryOfPersons (members : Person → Prop)
      (nonempty : ∃ person, members person)

def EqualityAdvancementBeneficiary.contains
    {Person : Type} :
    EqualityAdvancementBeneficiary Person → Person → Prop
  | EqualityAdvancementBeneficiary.person beneficiary, candidate =>
      candidate = beneficiary
  | EqualityAdvancementBeneficiary.categoryOfPersons members _, candidate =>
      members candidate

inductive EqualityAdvancementMeasureForm where
  | legislative
  | otherMeasure
  deriving DecidableEq, Repr

/-- Section 9(2)'s remedial-measure limb. The selected beneficiary is an
individual or a non-empty category; every member of the target must be
disadvantaged by unfair discrimination and be within the measure's design
to protect or advance. The form is explicitly legislative or other. -/
structure EqualityAdvancementMeasure (Person : Type) where
  beneficiary : EqualityAdvancementBeneficiary Person
  form : EqualityAdvancementMeasureForm
  disadvantagedByUnfairDiscrimination : Person → Prop
  designedToProtectOrAdvance : Person → Prop
  mayBeTaken : Prop
  qualifyingMeasureIsPermitted :
    (∀ person, beneficiary.contains person →
      disadvantagedByUnfairDiscrimination person ∧
        designedToProtectOrAdvance person) → mayBeTaken
  actuallyTaken : Prop

def EqualityAdvancementMeasure.authorised
    {Person : Type} (m : EqualityAdvancementMeasure Person) : Prop :=
  ∀ person, m.beneficiary.contains person →
    m.disadvantagedByUnfairDiscrimination person ∧
      m.designedToProtectOrAdvance person

/-- Section 9(2)'s permissive modal conclusion is distinct from the
qualification criteria. A qualifying measure is constitutionally permitted;
actual adoption remains a separate proposition. -/
theorem section9_2_qualifying_measure_may_be_taken
    {Person : Type} (m : EqualityAdvancementMeasure Person)
    (hQualifies : m.authorised) :
    m.mayBeTaken :=
  m.qualifyingMeasureIsPermitted hQualifies

theorem section9_2_measure_requires_disadvantage_from_unfair_discrimination
    {Person : Type} (m : EqualityAdvancementMeasure Person)
    (person : Person)
    (hBeneficiary : m.beneficiary.contains person)
    (hAuthorised : m.authorised) :
    m.disadvantagedByUnfairDiscrimination person :=
  (hAuthorised person hBeneficiary).1

theorem section9_2_measure_design_must_cover_beneficiary
    {Person : Type} (m : EqualityAdvancementMeasure Person)
    (person : Person)
    (hBeneficiary : m.beneficiary.contains person)
    (hAuthorised : m.authorised) :
    m.designedToProtectOrAdvance person :=
  (hAuthorised person hBeneficiary).2

/-- A qualifying measure may be taken without being compulsory: this
witness is authorised but has not in fact been adopted. -/
theorem section9_2_permission_does_not_require_adoption :
    ∃ m : EqualityAdvancementMeasure Unit,
      m.authorised ∧ m.mayBeTaken ∧ ¬ m.actuallyTaken := by
  refine ⟨{
    beneficiary := .person ()
    form := .legislative
    disadvantagedByUnfairDiscrimination := fun _ => True
    designedToProtectOrAdvance := fun _ => True
    mayBeTaken := True
    qualifyingMeasureIsPermitted := fun _ => True.intro
    actuallyTaken := False
  }, ?_⟩
  exact ⟨by intro person h; exact ⟨True.intro, True.intro⟩,
    True.intro, id⟩

/-- The beneficiary-kind distinction is operative: a person beneficiary
contains only that person, whereas a category may contain multiple members. -/
theorem section9_2_category_beneficiary_can_contain_multiple_persons :
    ∃ b : EqualityAdvancementBeneficiary Bool,
      b.contains true ∧ b.contains false := by
  refine ⟨.categoryOfPersons (fun _ => True) ⟨true, True.intro⟩, ?_, ?_⟩
  · change True
    trivial
  · change True
    trivial

theorem section9_2_individual_beneficiary_contains_only_named_person
    {Person : Type} (beneficiary candidate : Person) :
    (EqualityAdvancementBeneficiary.person beneficiary).contains candidate
      ↔ candidate = beneficiary := by
  rfl

/-! ## Section 9 — constitutional text model

The following structures encode only the express wording of section 9.
Open-textured questions such as whether a ground qualifies under subsection
(3), whether discrimination is unfair, and whether fairness is established
remain explicit inputs. No judgment-derived test is imported.
-/

/-- Section 9(3) includes the enumerated grounds and permits other grounds. -/
inductive DiscriminationGround where
  | listed (ground : EqualityGround)
  | otherGround (description : String)
  deriving DecidableEq, Repr

/-- Section 9(3) and (4) expressly cover direct and indirect discrimination. -/
inductive Section9DiscriminationMode where
  | direct
  | indirect
  deriving DecidableEq, Repr

/-- Section 9(3): the State may not unfairly discriminate directly or
indirectly against anyone on one or more grounds. The unfairness and
ground-qualification questions are inputs, not imported judicial tests. -/
structure Section9ThreeStateClaim (Person : Type) where
  target : Person
  grounds : List DiscriminationGround
  mode : Section9DiscriminationMode
  stateDiscriminatesAgainstTarget : Prop
  discriminationOccurred : Prop
  unfairDiscrimination : Prop

def Section9ThreeStateClaim.prohibited
    {Person : Type} (c : Section9ThreeStateClaim Person) : Prop :=
  c.stateDiscriminatesAgainstTarget ∧
  c.grounds ≠ [] ∧
  c.discriminationOccurred ∧
  c.unfairDiscrimination

theorem section9_3_state_prohibition_requires_state_discrimination
    {Person : Type} (c : Section9ThreeStateClaim Person)
    (h : c.prohibited) :
    c.stateDiscriminatesAgainstTarget :=
  h.1

theorem section9_3_state_prohibition_requires_one_or_more_grounds
    {Person : Type} (c : Section9ThreeStateClaim Person)
    (h : c.prohibited) :
    c.grounds ≠ [] :=
  h.2.1

theorem section9_3_state_prohibition_requires_unfair_discrimination
    {Person : Type} (c : Section9ThreeStateClaim Person)
    (h : c.prohibited) :
    c.discriminationOccurred ∧ c.unfairDiscrimination :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- Section 9(4): no person may unfairly discriminate directly or
indirectly against anyone on one or more grounds in subsection (3). -/
structure Section9FourPersonClaim (Person : Type) where
  discriminator : Person
  target : Person
  grounds : List DiscriminationGround
  mode : Section9DiscriminationMode
  discriminationOccurred : Prop
  unfairDiscrimination : Prop

def Section9FourPersonClaim.prohibited
    {Person : Type} (c : Section9FourPersonClaim Person) : Prop :=
  c.grounds ≠ [] ∧ c.discriminationOccurred ∧ c.unfairDiscrimination

theorem section9_4_person_prohibition_requires_one_or_more_grounds
    {Person : Type} (c : Section9FourPersonClaim Person)
    (h : c.prohibited) :
    c.grounds ≠ [] :=
  h.1

theorem section9_4_person_prohibition_requires_unfair_discrimination
    {Person : Type} (c : Section9FourPersonClaim Person)
    (h : c.prohibited) :
    c.discriminationOccurred ∧ c.unfairDiscrimination :=
  ⟨h.2.1, h.2.2⟩

/-- Section 9(5): discrimination on one or more subsection (3) listed
grounds is presumed unfair unless fairness is established. -/
structure Section9FiveListedGroundAssessment where
  grounds : List EqualityGround
  discriminationOccurred : Prop
  fairnessEstablished : Prop

def Section9FiveListedGroundAssessment.presumptionApplies
    (a : Section9FiveListedGroundAssessment) : Prop :=
  a.grounds ≠ [] ∧ a.discriminationOccurred

def Section9FiveListedGroundAssessment.unfairnessPresumed
    (a : Section9FiveListedGroundAssessment) : Prop :=
  a.presumptionApplies ∧ ¬ a.fairnessEstablished

theorem section9_5_presumption_requires_listed_ground_discrimination
    (a : Section9FiveListedGroundAssessment)
    (h : a.presumptionApplies) :
    a.grounds ≠ [] ∧ a.discriminationOccurred :=
  h

theorem section9_5_established_fairness_rebuts_presumption
    (a : Section9FiveListedGroundAssessment)
    (hFair : a.fairnessEstablished) :
    ¬ a.unfairnessPresumed := by
  intro h
  exact h.2 hFair

/-- Section 9(4) requires national legislation for the purpose of
preventing or prohibiting unfair discrimination. This models only that
constitutional enactment duty; it does not model any such legislation. -/
structure EqualityLegislationDuty where
  nationalLegislationEnacted : Prop
  legislationIsDirectedToPreventOrProhibitUnfairDiscrimination : Prop

def EqualityLegislationDuty.legislativeDutyRepresented
    (d : EqualityLegislationDuty) : Prop :=
  d.nationalLegislationEnacted ∧
  d.legislationIsDirectedToPreventOrProhibitUnfairDiscrimination

theorem section9_4_legislative_duty_requires_enactment
    (d : EqualityLegislationDuty)
    (h : d.legislativeDutyRepresented) :
    d.nationalLegislationEnacted :=
  h.1

theorem section9_4_legislation_has_anti_discrimination_purpose
    (d : EqualityLegislationDuty)
    (h : d.legislativeDutyRepresented) :
    d.legislationIsDirectedToPreventOrProhibitUnfairDiscrimination :=
  h.2

/-- Section 10 protects inherent dignity and requires respect and protection. -/
structure DignityGuarantee where
  inherentDignityRecognised : Prop
  dignityRespected : Prop
  dignityProtected : Prop

def DignityGuarantee.satisfied (d : DignityGuarantee) : Prop :=
  d.inherentDignityRecognised ∧ d.dignityRespected ∧ d.dignityProtected


/-- Section 10 gives everyone an inherent dignity and two separately stated
rights: to have that dignity respected and to have it protected. The universal
predicates are kept distinct; this record does not collapse respect into
protection or treat inherent dignity as something conferred by the State. -/
structure Section10DignityGuarantee (Person : Type) where
  inherentDignity : Person → Prop
  rightToRespect : Person → Prop
  rightToProtection : Person → Prop
  everyoneHasInherentDignity : ∀ person, inherentDignity person
  everyoneHasRightToRespect : ∀ person, rightToRespect person
  everyoneHasRightToProtection : ∀ person, rightToProtection person

theorem section10_everyone_has_inherent_dignity
    (g : Section10DignityGuarantee Person) :
    ∀ person, g.inherentDignity person :=
  g.everyoneHasInherentDignity

theorem section10_everyone_has_right_to_respect
    (g : Section10DignityGuarantee Person) :
    ∀ person, g.rightToRespect person :=
  g.everyoneHasRightToRespect

theorem section10_everyone_has_right_to_protection
    (g : Section10DignityGuarantee Person) :
    ∀ person, g.rightToProtection person :=
  g.everyoneHasRightToProtection

theorem section10_respect_and_protection_are_separate_entitlements
    (g : Section10DignityGuarantee Person) :
    (∀ person, g.rightToRespect person) ∧
    (∀ person, g.rightToProtection person) :=
  ⟨g.everyoneHasRightToRespect, g.everyoneHasRightToProtection⟩

/-- The compact dignity record is a per-person view of the universal model,
not an independent source of dignity propositions. -/
def Section10DignityGuarantee.atPerson
    (g : Section10DignityGuarantee Person) (person : Person) :
    DignityGuarantee :=
  { inherentDignityRecognised := g.inherentDignity person
    dignityRespected := g.rightToRespect person
    dignityProtected := g.rightToProtection person }

theorem section10_universal_model_instantiates_compact_person_record
    (g : Section10DignityGuarantee Person) (person : Person) :
    (g.atPerson person).satisfied := by
  exact ⟨g.everyoneHasInherentDignity person,
    g.everyoneHasRightToRespect person,
    g.everyoneHasRightToProtection person⟩

/-- Section 11: everyone has the right to life. -/
structure LifeGuarantee where
  everyoneHasRightToLife : Prop

def LifeGuarantee.satisfied (l : LifeGuarantee) : Prop :=
  l.everyoneHasRightToLife

/-- Section 11: universal personal scope of the right to life. The
predicate records the entitlement held by each person; it does not equate
the existence of the right with a guarantee of survival or a factual
finding about State conduct. -/
structure Section11UniversalLifeRight (Person : Type) where
  rightToLife : Person → Prop
  everyoneHasRightToLife : ∀ person, rightToLife person

theorem section11_every_person_has_right_to_life
    {Person : Type} (life : Section11UniversalLifeRight Person)
    (person : Person) : life.rightToLife person :=
  life.everyoneHasRightToLife person

/-- The compact life record is a per-person view of the universal
entitlement, not an independent guarantee of survival. -/
def Section11UniversalLifeRight.atPerson
    {Person : Type} (life : Section11UniversalLifeRight Person)
    (person : Person) : LifeGuarantee :=
  { everyoneHasRightToLife := life.rightToLife person }

theorem section11_universal_model_instantiates_compact_person_record
    {Person : Type} (life : Section11UniversalLifeRight Person)
    (person : Person) :
    (life.atPerson person).satisfied :=
  life.everyoneHasRightToLife person

/-- Section 14's four express inclusions within the right to privacy. -/
inductive PrivacyProtection where
  | personOrHomeNotSearched
  | propertyNotSearched
  | possessionsNotSeized
  | communicationsPrivacyNotInfringed
  deriving DecidableEq, Repr

def section14Protections : List PrivacyProtection :=
  [ .personOrHomeNotSearched, .propertyNotSearched
  , .possessionsNotSeized, .communicationsPrivacyNotInfringed ]

theorem section14_has_four_listed_privacy_protections :
    section14Protections.length = 4 := by rfl

theorem section14_privacy_catalogue_is_duplicate_free :
    section14Protections.Nodup := by
  decide

theorem section14_every_privacy_constructor_is_listed :
    ∀ protection : PrivacyProtection, protection ∈ section14Protections := by
  intro protection
  cases protection <;> simp [section14Protections]

/-- The umbrella right expressly named in section 14. -/
inductive Section14UmbrellaRight where
  | privacy
  deriving DecidableEq, Repr

/-- Each listed section 14 protection is structurally included in the
umbrella right to privacy; this does not make the list exhaustive. -/
def PrivacyProtection.parentRight
    (_protection : PrivacyProtection) : Section14UmbrellaRight :=
  .privacy

theorem section14_all_listed_protections_belong_to_privacy :
    ∀ protection ∈ section14Protections,
      protection.parentRight = .privacy := by
  intro protection _membership
  cases protection <;> rfl

/-- The four listed privacy interests. This conjunction records completeness
of the catalogue; an individual privacy dispute may concern only one of them. -/
structure PrivacyGuarantees where
  personOrHomeNotSearched : Prop
  propertyNotSearched : Prop
  possessionsNotSeized : Prop
  communicationsPrivacyNotInfringed : Prop

def PrivacyGuarantees.complete (p : PrivacyGuarantees) : Prop :=
  p.personOrHomeNotSearched ∧ p.propertyNotSearched ∧
  p.possessionsNotSeized ∧ p.communicationsPrivacyNotInfringed


/-- Section 14's four express protections are separate universal
entitlements. Their person-indexed predicates preserve the source's
"everyone" scope without assuming that an interference with one privacy
interest necessarily interferes with the others. -/
structure Section14UniversalPrivacyRight (Person : Type) where
  personOrHomeNotSearched : Person → Prop
  propertyNotSearched : Person → Prop
  possessionsNotSeized : Person → Prop
  communicationsPrivacyNotInfringed : Person → Prop
  everyoneHasPersonOrHomeProtection :
    ∀ person, personOrHomeNotSearched person
  everyoneHasPropertySearchProtection :
    ∀ person, propertyNotSearched person
  everyoneHasPossessionsProtection :
    ∀ person, possessionsNotSeized person
  everyoneHasCommunicationsProtection :
    ∀ person, communicationsPrivacyNotInfringed person

def Section14UniversalPrivacyRight.atPerson
    {Person : Type} (r : Section14UniversalPrivacyRight Person)
    (person : Person) : PrivacyGuarantees :=
  { personOrHomeNotSearched := r.personOrHomeNotSearched person
    propertyNotSearched := r.propertyNotSearched person
    possessionsNotSeized := r.possessionsNotSeized person
    communicationsPrivacyNotInfringed :=
      r.communicationsPrivacyNotInfringed person }

theorem section14_every_person_has_all_four_listed_protections
    {Person : Type} (r : Section14UniversalPrivacyRight Person)
    (person : Person) :
    (r.atPerson person).complete := by
  exact ⟨r.everyoneHasPersonOrHomeProtection person,
    r.everyoneHasPropertySearchProtection person,
    r.everyoneHasPossessionsProtection person,
    r.everyoneHasCommunicationsProtection person⟩

theorem section14_person_or_home_protection_is_universal
    {Person : Type} (r : Section14UniversalPrivacyRight Person) :
    ∀ person, r.personOrHomeNotSearched person :=
  r.everyoneHasPersonOrHomeProtection

theorem section14_property_protection_is_universal
    {Person : Type} (r : Section14UniversalPrivacyRight Person) :
    ∀ person, r.propertyNotSearched person :=
  r.everyoneHasPropertySearchProtection

theorem section14_possessions_protection_is_universal
    {Person : Type} (r : Section14UniversalPrivacyRight Person) :
    ∀ person, r.possessionsNotSeized person :=
  r.everyoneHasPossessionsProtection

theorem section14_communications_protection_is_universal
    {Person : Type} (r : Section14UniversalPrivacyRight Person) :
    ∀ person, r.communicationsPrivacyNotInfringed person :=
  r.everyoneHasCommunicationsProtection

/-- The four listed protections are not logical substitutes for one
another. This witness shows that the person/home protection can hold while
the other three remain false; corresponding predicates are independent
assessment limbs, not interchangeable descriptions. -/
theorem section14_person_or_home_protection_does_not_entail_other_limbs :
    ∃ p : PrivacyGuarantees,
      p.personOrHomeNotSearched ∧
      ¬ p.propertyNotSearched ∧
      ¬ p.possessionsNotSeized ∧
      ¬ p.communicationsPrivacyNotInfringed := by
  exact ⟨⟨True, False, False, False⟩, trivial, id, id, id⟩

theorem section14_property_protection_does_not_entail_other_limbs :
    ∃ p : PrivacyGuarantees,
      p.propertyNotSearched ∧
      ¬ p.personOrHomeNotSearched ∧
      ¬ p.possessionsNotSeized ∧
      ¬ p.communicationsPrivacyNotInfringed := by
  exact ⟨⟨False, True, False, False⟩, trivial, id, id, id⟩

theorem section14_possessions_protection_does_not_entail_other_limbs :
    ∃ p : PrivacyGuarantees,
      p.possessionsNotSeized ∧
      ¬ p.personOrHomeNotSearched ∧
      ¬ p.propertyNotSearched ∧
      ¬ p.communicationsPrivacyNotInfringed := by
  exact ⟨⟨False, False, True, False⟩, trivial, id, id, id⟩

theorem section14_communications_protection_does_not_entail_other_limbs :
    ∃ p : PrivacyGuarantees,
      p.communicationsPrivacyNotInfringed ∧
      ¬ p.personOrHomeNotSearched ∧
      ¬ p.propertyNotSearched ∧
      ¬ p.possessionsNotSeized := by
  exact ⟨⟨False, False, False, True⟩, trivial, id, id, id⟩


/-! ## Section 14: privacy interference and constitutional limitation

The existence of a privacy interference is kept distinct from its
constitutional justification. The model requires a legal basis and a
separate section 36 assessment; it does not presume that every search,
seizure or communications interference is unlawful, nor that statutory
authority alone makes it constitutional. -/

/-- A structured assessment of an alleged section 14 privacy interference.
The existence and scope of the interference, its legal authority, and
section 36 justification are independent inputs. -/
structure Section14PrivacyInterferenceAssessment where
  interferenceWithProtectedPrivacyInterest : Prop
  authorisedByLaw : Prop
  section36Assessment : LimitationAssessment

def Section14PrivacyInterferenceAssessment.constitutionallyJustified
    (a : Section14PrivacyInterferenceAssessment) : Prop :=
  ¬ a.interferenceWithProtectedPrivacyInterest ∨
    (a.authorisedByLaw ∧
      LimitationAssessment.permitted a.section36Assessment)

theorem section14_interference_requires_legal_authority_and_section36
    (a : Section14PrivacyInterferenceAssessment)
    (hInterference : a.interferenceWithProtectedPrivacyInterest)
    (hJustified : a.constitutionallyJustified) :
    a.authorisedByLaw ∧
      LimitationAssessment.permitted a.section36Assessment := by
  exact hJustified.resolve_left (fun hNoInterference => hNoInterference hInterference)

/-- A legal authorisation, standing alone, is insufficient to establish
that a privacy interference is constitutionally justified. -/
theorem section14_legal_authority_alone_does_not_justify_interference :
    ∃ a : Section14PrivacyInterferenceAssessment,
      a.interferenceWithProtectedPrivacyInterest ∧
      a.authorisedByLaw ∧
      ¬ a.constitutionallyJustified := by
  let a : Section14PrivacyInterferenceAssessment :=
    { interferenceWithProtectedPrivacyInterest := True
      authorisedByLaw := True
      section36Assessment :=
        { lawOfGeneralApplication := False
          openAndDemocraticSociety := False
          basedOnHumanDignityEqualityAndFreedom := False
          reasonableAndJustifiable := False
          relevantFactors := []
          factorsTakenIntoAccount := []
          relevanceAssessmentComplete := False } }
  refine ⟨a, trivial, trivial, ?_⟩
  simp [Section14PrivacyInterferenceAssessment.constitutionallyJustified,
    LimitationAssessment.permitted, a]

/-- No privacy interference is inferred merely from the existence of a
search, seizure or processing event: the protected-interest interference
predicate remains an explicit legal and factual assessment input. -/
theorem section14_no_interference_means_no_limitation_justification_required
    (a : Section14PrivacyInterferenceAssessment)
    (hNoInterference : ¬ a.interferenceWithProtectedPrivacyInterest) :
    a.constitutionallyJustified := Or.inl hNoInterference

/-- Section 15(2): state or state-aided institutional religious observances
are conditional on rules, equitable conduct and free, voluntary attendance. -/
structure InstitutionalReligiousObservance where
  appropriatePublicAuthorityRulesFollowed : Prop
  conductedOnEquitableBasis : Prop
  attendanceFreeAndVoluntary : Prop

def InstitutionalReligiousObservance.permitted
    (o : InstitutionalReligiousObservance) : Prop :=
  o.appropriatePublicAuthorityRulesFollowed ∧
  o.conductedOnEquitableBasis ∧ o.attendanceFreeAndVoluntary

/-- Section 16(2): the right in section 16(1) does not extend to these
three narrowly described categories. -/
inductive ExpressionExclusion where
  | propagandaForWar
  | incitementOfImminentViolence
  | advocacyOfSpecifiedHatredConstitutingIncitementToHarm
  deriving DecidableEq, Repr

def section16ExpressionExclusions : List ExpressionExclusion :=
  [ .propagandaForWar, .incitementOfImminentViolence
  , .advocacyOfSpecifiedHatredConstitutingIncitementToHarm ]

theorem section16_has_three_expression_exclusions :
    section16ExpressionExclusions.length = 3 := by rfl

theorem section16_expression_exclusions_are_duplicate_free :
    section16ExpressionExclusions.Nodup := by
  decide

theorem section16_every_expression_exclusion_is_listed
    (exclusion : ExpressionExclusion) :
    exclusion ∈ section16ExpressionExclusions := by
  cases exclusion <;> simp [section16ExpressionExclusions]

/-- The third exclusion requires both a listed ground and incitement to harm. -/
inductive HatredGround where
  | race
  | ethnicity
  | gender
  | religion
  deriving DecidableEq, Repr

def section16HatredGrounds : List HatredGround :=
  [ .race, .ethnicity, .gender, .religion ]

theorem section16_has_four_hatred_grounds :
    section16HatredGrounds.length = 4 := by rfl

theorem section16_hatred_grounds_are_duplicate_free :
    section16HatredGrounds.Nodup := by
  decide

theorem section16_every_hatred_ground_is_listed
    (ground : HatredGround) :
    ground ∈ section16HatredGrounds := by
  cases ground <;> simp [section16HatredGrounds]

structure HatredAdvocacy where
  ground : HatredGround
  constitutesIncitementToCauseHarm : Prop

def HatredAdvocacy.withinSection16Exclusion
    (h : HatredAdvocacy) : Prop :=
  h.ground ∈ section16HatredGrounds ∧
  h.constitutesIncitementToCauseHarm

theorem section16_hate_exclusion_requires_listed_ground_and_harm_incitation
    (h : HatredAdvocacy) (excluded : h.withinSection16Exclusion) :
    h.ground ∈ section16HatredGrounds ∧
    h.constitutesIncitementToCauseHarm :=
  excluded

theorem section16_each_hatred_ground_is_one_of_the_four_listed
    (ground : HatredGround) :
    ground ∈ section16HatredGrounds :=
  section16_every_hatred_ground_is_listed ground


/-! ## Section 16(1) and section 36: expression-right limitation route

The section 16(2) categories above delimit the protection conferred by
section 16(1); they are not recast as section 36 limitations. Separately,
where a prima facie interference with expression protected by section 16(1)
is established, the general section 36 assessment is required. -/

structure Section16ExpressionLimitationAssessment where
  primaFacieExpressionInterference : Prop
  section36Assessment : LimitationAssessment

def Section16ExpressionLimitationAssessment.constitutionallyPermitted
    (a : Section16ExpressionLimitationAssessment) : Prop :=
  ¬ a.primaFacieExpressionInterference ∨
    LimitationAssessment.permitted a.section36Assessment

theorem section16_expression_interference_requires_section36_justification
    (a : Section16ExpressionLimitationAssessment)
    (hPermitted : a.constitutionallyPermitted)
    (hInterference : a.primaFacieExpressionInterference) :
    LimitationAssessment.permitted a.section36Assessment := by
  rcases hPermitted with hNoInterference | hJustified
  · exact False.elim (hNoInterference hInterference)
  · exact hJustified

theorem section16_no_expression_interference_needs_no_section36_justification
    (a : Section16ExpressionLimitationAssessment)
    (hNoInterference : ¬ a.primaFacieExpressionInterference) :
    a.constitutionallyPermitted :=
  Or.inl hNoInterference


/-! ## Sections 7(3) and 8(1): scope and institutional binding -/

/-- Section 7(3): Bill of Rights limitations may arise under section 36 or
elsewhere in the Bill; the model does not assume section 36 is exhaustive. -/
inductive RightsLimitationSource where
  | section36
  | anotherProvisionOfTheBill
  deriving DecidableEq, Repr

/-- Section 8(1) binds all law and names four separately stated public
institutional references. The labels are distinct in the text; this does not
assert that their real-world membership is mutually exclusive. -/
inductive Section8StateInstitution where
  | legislature
  | executive
  | judiciary
  | organOfState
  deriving DecidableEq, Repr

def section8BoundInstitutions : List Section8StateInstitution :=
  [ .legislature, .executive, .judiciary, .organOfState ]

theorem section8_binds_four_institutional_classes :
    section8BoundInstitutions.length = 4 := by rfl


theorem section8_four_named_institutional_references_are_distinct :
    section8BoundInstitutions.Nodup := by decide

theorem section8_every_named_institutional_reference_is_listed
    (institution : Section8StateInstitution) :
    institution ∈ section8BoundInstitutions := by
  cases institution <;> simp [section8BoundInstitutions]

/-- Section 8(1): for an arbitrary domain of laws, the model requires the
Bill of Rights to apply to every law and to bind each of the four
institutional classes expressly named by the text. The law domain and
institutional facts are abstract inputs; this does not decide whether a
particular instrument is law or whether a particular body is an organ of state. -/
structure Section8GeneralApplication (Law : Type) where
  billOfRightsAppliesToLaw : Law → Prop
  everyLawIsSubjectToBillOfRights :
    ∀ law, billOfRightsAppliesToLaw law
  institutionBound : Section8StateInstitution → Prop
  everyListedInstitutionIsBound :
    ∀ institution, institution ∈ section8BoundInstitutions →
      institutionBound institution

theorem section8_1_applies_to_every_law
    {Law : Type} (application : Section8GeneralApplication Law)
    (law : Law) :
    application.billOfRightsAppliesToLaw law :=
  application.everyLawIsSubjectToBillOfRights law

theorem section8_1_binds_each_named_institution
    {Law : Type} (application : Section8GeneralApplication Law)
    (institution : Section8StateInstitution)
    (listed : institution ∈ section8BoundInstitutions) :
    application.institutionBound institution :=
  application.everyListedInstitutionIsBound institution listed


/-! ## Section 8(3)–(4): horizontal application and juristic persons -/

/-- Section 8(3)(a): legislation may give effect to a right only in
particular respects. The model therefore indexes the statutory and common-law
routes by an abstract extent instead of using one global yes/no proposition. -/
structure CommonLawRightsDevelopment (Extent : Type) where
  legislationGivesEffectToRight : Extent → Prop
  courtAppliesCommonLaw : Extent → Prop
  developmentNecessary : Extent → Prop
  courtDevelopsCommonLaw : Extent → Prop
  commonLawRuleGivesEffectToRight : Extent → Prop

/-- At each extent, either legislation gives effect to the right, or the
court's common-law route must give effect to it by application or, where
necessary, development. -/
def CommonLawRightsDevelopment.discharge
    {Extent : Type} (d : CommonLawRightsDevelopment Extent) : Prop :=
  ∀ extent,
    d.legislationGivesEffectToRight extent ∨
    (¬ d.legislationGivesEffectToRight extent ∧
      d.commonLawRuleGivesEffectToRight extent ∧
      ((d.developmentNecessary extent ∧ d.courtDevelopsCommonLaw extent) ∨
        (¬ d.developmentNecessary extent ∧ d.courtAppliesCommonLaw extent)))

theorem common_law_development_cannot_replace_effective_legislation
    {Extent : Type} (d : CommonLawRightsDevelopment Extent)
    (extent : Extent)
    (h : d.discharge)
    (hNoLegislation : ¬ d.legislationGivesEffectToRight extent) :
    d.commonLawRuleGivesEffectToRight extent ∧
      ((d.developmentNecessary extent ∧ d.courtDevelopsCommonLaw extent) ∨
        (¬ d.developmentNecessary extent ∧ d.courtAppliesCommonLaw extent)) := by
  rcases h extent with hLegislation | hCommonLaw
  · exact False.elim (hNoLegislation hLegislation)
  · exact ⟨hCommonLaw.2.1, hCommonLaw.2.2⟩

/-- Where legislation does not give effect and common-law development is
necessary, section 8(3)(a)'s conditional route requires development rather
than mere application of an inadequate existing rule. -/
theorem section8_three_a_development_required_when_necessary
    {Extent : Type} (d : CommonLawRightsDevelopment Extent)
    (extent : Extent)
    (h : d.discharge)
    (hNoLegislation : ¬ d.legislationGivesEffectToRight extent)
    (hNecessary : d.developmentNecessary extent) :
    d.courtDevelopsCommonLaw extent := by
  rcases h extent with hLegislation | hCommonLaw
  · exact False.elim (hNoLegislation hLegislation)
  · exact hCommonLaw.2.2.elim
      (fun hDevelop => hDevelop.2)
      (fun hApply => False.elim (hApply.1 hNecessary))

/-- Where legislation does not give effect but development is not necessary,
the section 8(3)(a) route is application of the existing common law. -/
theorem section8_three_a_existing_common_law_applied_when_sufficient
    {Extent : Type} (d : CommonLawRightsDevelopment Extent)
    (extent : Extent)
    (h : d.discharge)
    (hNoLegislation : ¬ d.legislationGivesEffectToRight extent)
    (hNotNecessary : ¬ d.developmentNecessary extent) :
    d.courtAppliesCommonLaw extent := by
  rcases h extent with hLegislation | hCommonLaw
  · exact False.elim (hNoLegislation hLegislation)
  · exact hCommonLaw.2.2.elim
      (fun hDevelop => False.elim (hNotNecessary hDevelop.1))
      (fun hApply => hApply.2)

/-- Section 8(3)(b): common-law development that limits a right is
permissible only where the limitation complies with section 36(1). -/
structure CommonLawLimitingDevelopment where
  commonLawRuleLimitsRight : Prop
  section36AssessmentPermitsLimitation : Prop

def CommonLawLimitingDevelopment.permitted
    (d : CommonLawLimitingDevelopment) : Prop :=
  d.commonLawRuleLimitsRight → d.section36AssessmentPermitsLimitation

/-- A common-law development that limits a right is not permitted
without a section 36(1)-compliant limitation assessment. -/
theorem section8_three_b_generic_limiting_development_requires_section36
    (d : CommonLawLimitingDevelopment)
    (hLimits : d.commonLawRuleLimitsRight)
    (hNotPermitted : ¬ d.section36AssessmentPermitsLimitation) :
    ¬ d.permitted := by
  intro h
  exact hNotPermitted (h hLimits)

/-- Section 8(4): an asserted extent of juristic-person entitlement
must be justified by the nature of the right and the nature of the entity.
The compatibility predicates are evaluative inputs, not inferred facts. -/
structure JuristicPersonEntitlement where
  entitlementClaimed : Prop
  extentCompatibleWithNatureOfRight : Prop
  extentCompatibleWithNatureOfJuristicPerson : Prop

def JuristicPersonEntitlement.withinSection8
    (e : JuristicPersonEntitlement) : Prop :=
  e.entitlementClaimed →
    (e.extentCompatibleWithNatureOfRight ∧
      e.extentCompatibleWithNatureOfJuristicPerson)

/-- A juristic-person entitlement claim is not justified if either
the nature of the right or the nature of the entity is incompatible with
the claimed extent. -/
theorem section8_four_no_entitlement_without_both_compatibilities
    (e : JuristicPersonEntitlement)
    (hClaim : e.entitlementClaimed)
    (hNotRightCompatible : ¬ e.extentCompatibleWithNatureOfRight) :
    ¬ e.withinSection8 := by
  intro hWithin
  exact hNotRightCompatible (hWithin hClaim).1

theorem section8_four_no_entitlement_without_entity_compatibility
    (e : JuristicPersonEntitlement)
    (hClaim : e.entitlementClaimed)
    (hNotEntityCompatible : ¬ e.extentCompatibleWithNatureOfJuristicPerson) :
    ¬ e.withinSection8 := by
  intro hWithin
  exact hNotEntityCompatible (hWithin hClaim).2

theorem juristic_person_entitlement_requires_both_compatibilities
    (e : JuristicPersonEntitlement)
    (h : e.withinSection8)
    (hClaim : e.entitlementClaimed) :
    e.extentCompatibleWithNatureOfRight ∧
      e.extentCompatibleWithNatureOfJuristicPerson :=
  h hClaim


/-! ## Section 8(2): bounded horizontal duty and extent of application -/

/-- A contextual section 8(2) determination for a private duty-bearer. -/
structure HorizontalDutyAssessment where
  right : Right
  holder : Holder
  dutyBearer : Section8PrivateDutyBearer
  natureOfRightConsidered : Prop
  natureOfDutyConsidered : Prop
  applicableToIdentifiedExtent : Prop
  dutyImposedToIdentifiedExtent : Prop

/-- A private duty may be imposed only to the extent that the right is
applicable, after considering the nature of the right and of the duty. -/
def HorizontalDutyAssessment.compliant
    (a : HorizontalDutyAssessment) : Prop :=
  a.natureOfRightConsidered ∧
  a.natureOfDutyConsidered ∧
  (a.dutyImposedToIdentifiedExtent → a.applicableToIdentifiedExtent)

/-- A private duty cannot be imposed beyond the extent of applicability. -/
theorem section8_two_private_duty_confined_to_applicable_extent
    (a : HorizontalDutyAssessment)
    (h : a.compliant) :
    a.dutyImposedToIdentifiedExtent →
      a.applicableToIdentifiedExtent :=
  h.2.2

/-- If the right is not applicable to the identified extent, section 8(2)
does not support imposing a private duty to that extent. -/
theorem section8_two_no_private_duty_outside_applicable_extent
    (a : HorizontalDutyAssessment)
    (h : a.compliant)
    (hNotApplicable : ¬ a.applicableToIdentifiedExtent) :
    ¬ a.dutyImposedToIdentifiedExtent := by
  intro hDuty
  exact hNotApplicable (h.2.2 hDuty)

/-- The full section 8(2) rule over an abstract domain of legal extents.
For each extent the assessment must consider the nature of the right and
the nature of the duty imposed by it. A private duty may be imposed only
within the extent in which the provision is applicable. The extent domain
is abstract: it may represent a legally relevant aspect, relationship or
factual context without presupposing a universal unit of application. -/
structure Section8HorizontalApplicationFramework (Extent : Type) where
  right : Right
  holder : Holder
  dutyBearer : Section8PrivateDutyBearer
  natureOfRightConsidered : Extent → Prop
  natureOfDutyConsidered : Extent → Prop
  applicableToExtent : Extent → Prop
  dutyImposedToExtent : Extent → Prop

def Section8HorizontalApplicationFramework.compliant
    {Extent : Type} (a : Section8HorizontalApplicationFramework Extent) : Prop :=
  ∀ extent : Extent,
    a.natureOfRightConsidered extent ∧
    a.natureOfDutyConsidered extent ∧
    (a.dutyImposedToExtent extent → a.applicableToExtent extent)

/-- The two mandatory section 8(2) interpretive factors are preserved for
every assessed extent. -/
theorem section8_two_every_extent_considers_both_natures
    {Extent : Type} (a : Section8HorizontalApplicationFramework Extent)
    (h : a.compliant) (extent : Extent) :
    a.natureOfRightConsidered extent ∧
    a.natureOfDutyConsidered extent :=
  ⟨(h extent).1, (h extent).2.1⟩

/-- A duty cannot be imposed on a private person beyond the extent to which
the right provision is applicable. -/
theorem section8_two_duty_is_confined_to_applicable_extent
    {Extent : Type} (a : Section8HorizontalApplicationFramework Extent)
    (h : a.compliant) (extent : Extent) :
    a.dutyImposedToExtent extent → a.applicableToExtent extent :=
  (h extent).2.2

/-- Non-applicability at an extent excludes imposing the private duty at
that extent. -/
theorem section8_two_nonapplicable_extent_has_no_private_duty
    {Extent : Type} (a : Section8HorizontalApplicationFramework Extent)
    (h : a.compliant) (extent : Extent)
    (hNotApplicable : ¬ a.applicableToExtent extent) :
    ¬ a.dutyImposedToExtent extent := by
  intro hDuty
  exact hNotApplicable ((h extent).2.2 hDuty)

/-- A private duty imposed outside the applicable extent violates section
8(2), even if the two interpretive factors have been considered. -/
def section8_two_duty_outside_applicable_extent : Section8HorizontalApplicationFramework Bool where
  right := .equality
  holder := .everyone
  dutyBearer := .naturalPerson
  natureOfRightConsidered := fun _ => True
  natureOfDutyConsidered := fun _ => True
  applicableToExtent := fun extent => extent = false
  dutyImposedToExtent := fun _ => True

theorem section8_two_rejects_duty_beyond_applicable_extent :
    ¬ section8_two_duty_outside_applicable_extent.compliant := by
  intro h
  have hOutside := (h true).2.2
  have hImpossible : true = false := hOutside True.intro
  cases hImpossible

/-- Section 8(2) permits a context in which a private person is not bound:
the right is not applicable to that extent and no duty is imposed there. -/
def section8_two_nonapplicable_context : Section8HorizontalApplicationFramework Bool where
  right := .equality
  holder := .everyone
  dutyBearer := .naturalPerson
  natureOfRightConsidered := fun _ => True
  natureOfDutyConsidered := fun _ => True
  applicableToExtent := fun extent => extent = false
  dutyImposedToExtent := fun extent => extent = false

theorem section8_two_nonapplicable_context_is_compliant :
    section8_two_nonapplicable_context.compliant := by
  intro extent
  cases extent <;> simp [section8_two_nonapplicable_context]


-- Section 9(5)'s listed-ground presumption is represented from the constitutional text below.

/-! ## Section 9: subsection architecture and cross-subsection boundaries -/

/-- The five subsections of section 9 are distinct textual components. Their
catalogue is a structural index: it does not imply that the legal tests in
one subsection can be substituted for those in another. -/
inductive Section9Subsection where
  | equalityBeforeLaw
  | fullEqualEnjoymentAndAdvancement
  | stateNonDiscrimination
  | personNonDiscriminationAndLegislation
  | listedGroundPresumption
  deriving DecidableEq, Repr

def section9Subsections : List Section9Subsection :=
  [ .equalityBeforeLaw
  , .fullEqualEnjoymentAndAdvancement
  , .stateNonDiscrimination
  , .personNonDiscriminationAndLegislation
  , .listedGroundPresumption
  ]

theorem section9_has_five_distinct_subsections :
    section9Subsections.length = 5 ∧ section9Subsections.Nodup := by
  exact ⟨by rfl, by decide⟩

theorem section9_every_subsection_is_catalogued :
    ∀ subsection : Section9Subsection,
      subsection ∈ section9Subsections := by
  intro subsection
  cases subsection <;> simp [section9Subsections]

/-- Section 9(3) and 9(4) have different textual addressees. This type
records the two routes without treating the categories as a complete
classification of every real-world actor or deciding whether a particular
public entity falls within a legal definition of "the State" or "person". -/
inductive Section9ProhibitionRoute where
  | stateRoute
  | personRoute
  deriving DecidableEq, Repr

/-- The State prohibition in subsection (3) and the person prohibition in
subsection (4) are separate legal routes. Subsection (4)'s legislative
command is deliberately excluded from this actor-route catalogue and is
modelled independently by EqualityLegislationDuty. -/
def Section9ProhibitionRoute.subsection :
    Section9ProhibitionRoute → Section9Subsection
  | .stateRoute => .stateNonDiscrimination
  | .personRoute => .personNonDiscriminationAndLegislation

theorem section9_three_and_four_have_distinct_prohibition_routes :
    Section9ProhibitionRoute.subsection .stateRoute ≠
      Section9ProhibitionRoute.subsection .personRoute := by
  decide

/-- A person-route rule supplies a person-to-person discrimination
claim for the two actors named by the constitutional prohibition. -/
structure Section9FourPersonRule (Person : Type) where
  claimBetween : Person → Person → Section9FourPersonClaim Person
  claimPartiesMatch :
    ∀ discriminator target,
      (claimBetween discriminator target).discriminator = discriminator ∧
      (claimBetween discriminator target).target = target

/-- The subsection (4) prohibition and its national-legislation command
are independent components: the former is a person-indexed prohibition;
the latter is an enactment obligation and is not conditional on a
particular discrimination claim being supplied to the model. -/
structure Section9FourCompositeObligation (Person : Type) where
  prohibition : Section9FourPersonRule Person
  legislation : EqualityLegislationDuty

def Section9FourCompositeObligation.legislativeComponent
    {Person : Type} (o : Section9FourCompositeObligation Person) : Prop :=
  o.legislation.legislativeDutyRepresented

theorem section9_four_legislative_component_is_separate
    {Person : Type} (o : Section9FourCompositeObligation Person)
    (h : o.legislativeComponent) :
    o.legislation.nationalLegislationEnacted :=
  h.1

/-- A separation witness: the formal inputs permit a person-level
prohibition claim while the separate enactment obligation is false. This
proves that the former does not logically entail the latter; it is not a
claim that the Republic has failed to enact the required legislation. -/
def section9FourSeparationWitness :
    Section9FourCompositeObligation Unit :=
  { prohibition :=
      { claimBetween := fun discriminator target =>
          { discriminator := discriminator
            target := target
            grounds := [.listed .race]
            mode := .direct
            discriminationOccurred := True
            unfairDiscrimination := True }
        claimPartiesMatch := by
          intro discriminator target
          exact ⟨rfl, rfl⟩ }
    legislation :=
      { nationalLegislationEnacted := False
        legislationIsDirectedToPreventOrProhibitUnfairDiscrimination := False } }

theorem section9_four_person_prohibition_does_not_entail_legislative_component :
    (section9FourSeparationWitness.prohibition.claimBetween () ()).prohibited ∧
    ¬ section9FourSeparationWitness.legislativeComponent := by
  constructor
  · simp [Section9FourPersonClaim.prohibited, section9FourSeparationWitness, Section9FourPersonRule.claimBetween]
  · intro h
    exact h.1

/-- The sixteen grounds expressly enumerated in subsection (3). Because
the constitutional text says "including", this is a catalogue of named
grounds, not an exhaustive universe of every ground that may be legally
recognised. -/
theorem section9_listed_ground_catalogue_is_duplicate_free :
    section9Grounds.Nodup := by
  decide

theorem section9_every_listed_ground_constructor_is_catalogued :
    ∀ ground : EqualityGround, ground ∈ section9Grounds := by
  intro ground
  cases ground <;> simp [section9Grounds]

theorem section9_listed_ground_catalogue_has_sixteen_entries :
    section9Grounds.length = 16 := by
  rfl


/-! ## Section 9 — source-only boundary

Actor-specific and fact-specific claims are not assigned additional tests
from judicial decisions. The section 9 structures above expose the
constitutional text's State/person routes, direct/indirect modes, grounds,
unfairness input and listed-ground presumption without importing case law.
-/

/-! ## Section 17: assembly, demonstration, picket and petition

The constitutional sentence gives everyone the right to four separately
identified activities, subject to the shared textual conditions that the
activity be peaceful and unarmed. The model does not infer that an activity
which fails either condition is automatically prohibited under every other
law; it only withholds this particular section 17 entitlement predicate.
-/

/-- The four activities expressly named in section 17. -/
inductive Section17Activity where
  | assemble
  | demonstrate
  | picket
  | presentPetitions
  deriving DecidableEq, Repr

def section17Activities : List Section17Activity :=
  [.assemble, .demonstrate, .picket, .presentPetitions]

theorem section17_four_activities_are_distinct_and_source_ordered :
    section17Activities =
      [.assemble, .demonstrate, .picket, .presentPetitions] ∧
    section17Activities.length = 4 ∧ section17Activities.Nodup := by
  exact ⟨rfl, by rfl, by decide⟩

/-- A section 17 claim records the common conditions separately from the
activity and the universal holder. -/
structure Section17AssemblyRight (Person : Type) where
  entitlement : Person → Section17Activity → Prop
  peaceful : Person → Section17Activity → Prop
  unarmed : Person → Section17Activity → Prop
  everyoneHasConditionalEntitlement :
    ∀ person activity,
      peaceful person activity →
      unarmed person activity →
      entitlement person activity

theorem section17_entitlement_requires_peaceful_and_unarmed_conditions
    {Person : Type} (r : Section17AssemblyRight Person)
    (person : Person) (activity : Section17Activity)
    (hPeaceful : r.peaceful person activity)
    (hUnarmed : r.unarmed person activity) :
    r.entitlement person activity :=
  r.everyoneHasConditionalEntitlement person activity hPeaceful hUnarmed

theorem section17_every_activity_is_in_the_constitutional_catalogue
    (activity : Section17Activity) :
    activity ∈ section17Activities := by
  cases activity <;> simp [section17Activities]

/-- The entitlement is not unconditional: the model admits a peaceful
activity for which the unarmed condition is not established, without
deriving the section 17 entitlement. -/
theorem section17_unarmed_condition_is_not_redundant :
    ∃ r : Section17AssemblyRight Unit,
      r.peaceful () .assemble ∧
      ¬ r.unarmed () .assemble ∧
      ¬ r.entitlement () .assemble := by
  refine ⟨{
    entitlement := fun _ _ => False
    peaceful := fun _ _ => True
    unarmed := fun _ _ => False
    everyoneHasConditionalEntitlement := by
      intro person activity hPeaceful hUnarmed
      exact False.elim hUnarmed
  }, ?_⟩
  constructor
  · trivial
  constructor
  · intro h
    exact h
  · intro h
    exact h


/-- The peaceful condition is independently operative; the right is not
modelled as an unconditional entitlement merely because an activity is
unarmed. -/
theorem section17_peaceful_condition_is_not_redundant :
    ∃ r : Section17AssemblyRight Unit,
      r.unarmed () .demonstrate ∧
      ¬ r.peaceful () .demonstrate ∧
      ¬ r.entitlement () .demonstrate := by
  refine ⟨{
    entitlement := fun _ _ => False
    peaceful := fun _ _ => False
    unarmed := fun _ _ => True
    everyoneHasConditionalEntitlement := by
      intro person activity hPeaceful hUnarmed
      exact False.elim hPeaceful
  }, ?_⟩
  constructor
  · trivial
  constructor
  · trivial
  · intro h
    exact h


end SouthAfricaConstitution.Rights


/-! ## Section 18: freedom of association

Section 18 states the right universally: everyone has freedom of association.
The source-level model keeps the holder universal and the association
parameter explicit. It does not silently add a closed list of association
types, a compelled-membership rule, or a complete account of permissible
statutory regulation; those require separate doctrinal and source analysis.
-/

/-- The section 18 freedom, indexed by persons and the association with
which they may choose to associate. -/
structure Section18AssociationFreedom (Person Association : Type) where
  mayAssociate : Person → Association → Prop
  everyoneHasFreedomOfAssociation : ∀ person association,
    mayAssociate person association

theorem section18_everyone_has_association_freedom
    {Person Association : Type} (r : Section18AssociationFreedom Person Association)
    (person : Person) (association : Association) :
    r.mayAssociate person association :=
  r.everyoneHasFreedomOfAssociation person association


/-! ## Section 19: political rights

Section 19 distinguishes (1) political-choice freedoms held by every citizen,
(2) every citizen's entitlement to free, fair and regular elections for each
constitutionally established legislative body, and (3) voting and candidacy
rights held by every adult citizen. The model keeps those holder classes and
right-components separate.
-/

inductive Section19PoliticalChoice where
  | formPoliticalParty
  | participateInPoliticalPartyActivities
  | recruitMembersForPoliticalParty
  | campaignForPoliticalPartyOrCause
  deriving DecidableEq, Repr

def section19PoliticalChoices : List Section19PoliticalChoice :=
  [ .formPoliticalParty, .participateInPoliticalPartyActivities
  , .recruitMembersForPoliticalParty, .campaignForPoliticalPartyOrCause ]

theorem section19_political_choices_are_four_distinct_source_ordered_rights :
    section19PoliticalChoices =
      [ .formPoliticalParty, .participateInPoliticalPartyActivities
      , .recruitMembersForPoliticalParty, .campaignForPoliticalPartyOrCause ] ∧
    section19PoliticalChoices.length = 4 ∧ section19PoliticalChoices.Nodup := by
  exact ⟨rfl, by rfl, by decide⟩

theorem section19_every_political_choice_is_catalogued
    (choice : Section19PoliticalChoice) :
    choice ∈ section19PoliticalChoices := by
  cases choice <;> simp [section19PoliticalChoices]

/-- Clause-specific political-rights structure. Citizen and adult-citizen
status are explicit predicates; every adult citizen must also be a citizen.
The model does not decide who qualifies for either status under citizenship
or electoral legislation. -/
structure Section19PoliticalRights (Person LegislativeBody : Type) where
  isCitizen : Person → Prop
  isAdultCitizen : Person → Prop
  everyAdultCitizenIsACitizen : ∀ person, isAdultCitizen person → isCitizen person
  politicalChoice : Person → Section19PoliticalChoice → Prop
  citizenHasEveryPoliticalChoice : ∀ person,
    isCitizen person → ∀ choice, politicalChoice person choice
  electionEntitlement : Person → LegislativeBody → Prop
  electionIsFree : LegislativeBody → Prop
  electionIsFair : LegislativeBody → Prop
  electionIsRegular : LegislativeBody → Prop
  everyCitizenHasElectionEntitlement : ∀ person body,
    isCitizen person → electionEntitlement person body
  everyConstitutionalLegislativeBodyHasFreeFairRegularElections : ∀ body,
    electionIsFree body ∧ electionIsFair body ∧ electionIsRegular body
  mayVote : Person → LegislativeBody → Prop
  voteIsSecret : Person → LegislativeBody → Prop
  mayStandForPublicOffice : Person → LegislativeBody → Prop
  isElected : Person → LegislativeBody → Prop
  mayHoldPublicOffice : Person → LegislativeBody → Prop
  everyAdultCitizenHasVotingAndCandidacyRights : ∀ person body,
    isAdultCitizen person → mayVote person body ∧
      voteIsSecret person body ∧ mayStandForPublicOffice person body
  everyAdultCitizenElectedToOfficeMayHoldIt : ∀ person body,
    isAdultCitizen person → isElected person body →
      mayHoldPublicOffice person body

theorem section19_citizen_has_each_political_choice
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (choice : Section19PoliticalChoice)
    (hCitizen : r.isCitizen person) :
    r.politicalChoice person choice :=
  r.citizenHasEveryPoliticalChoice person hCitizen choice

theorem section19_every_citizen_has_election_entitlement
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hCitizen : r.isCitizen person) :
    r.electionEntitlement person body :=
  r.everyCitizenHasElectionEntitlement person body hCitizen

theorem section19_every_citizen_has_free_fair_regular_election_entitlement
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hCitizen : r.isCitizen person) :
    r.electionEntitlement person body ∧
    r.electionIsFree body ∧ r.electionIsFair body ∧ r.electionIsRegular body := by
  exact ⟨r.everyCitizenHasElectionEntitlement person body hCitizen,
    (r.everyConstitutionalLegislativeBodyHasFreeFairRegularElections body).1,
    (r.everyConstitutionalLegislativeBodyHasFreeFairRegularElections body).2.1,
    (r.everyConstitutionalLegislativeBodyHasFreeFairRegularElections body).2.2⟩

theorem section19_adult_citizen_status_entails_citizenship
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (hAdultCitizen : r.isAdultCitizen person) :
    r.isCitizen person :=
  r.everyAdultCitizenIsACitizen person hAdultCitizen

theorem section19_adult_citizen_has_vote_and_secret_ballot
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hAdultCitizen : r.isAdultCitizen person) :
    r.mayVote person body ∧ r.voteIsSecret person body :=
  ⟨(r.everyAdultCitizenHasVotingAndCandidacyRights person body hAdultCitizen).1,
   (r.everyAdultCitizenHasVotingAndCandidacyRights person body hAdultCitizen).2.1⟩

theorem section19_adult_citizen_may_stand_for_public_office
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hAdultCitizen : r.isAdultCitizen person) :
    r.mayStandForPublicOffice person body :=
  (r.everyAdultCitizenHasVotingAndCandidacyRights person body hAdultCitizen).2.2

theorem section19_adult_citizen_has_vote_secret_ballot_and_candidacy
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hAdultCitizen : r.isAdultCitizen person) :
    r.mayVote person body ∧ r.voteIsSecret person body ∧
      r.mayStandForPublicOffice person body :=
  r.everyAdultCitizenHasVotingAndCandidacyRights person body hAdultCitizen

theorem section19_every_constitutional_legislative_body_has_free_fair_regular_elections
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (body : LegislativeBody) :
    r.electionIsFree body ∧ r.electionIsFair body ∧ r.electionIsRegular body :=
  r.everyConstitutionalLegislativeBodyHasFreeFairRegularElections body

theorem section19_candidate_may_hold_office_if_elected
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (body : LegislativeBody)
    (hAdultCitizen : r.isAdultCitizen person)
    (hElected : r.isElected person body) :
    r.mayHoldPublicOffice person body :=
  r.everyAdultCitizenElectedToOfficeMayHoldIt person body hAdultCitizen hElected


/-! ## Section 20: citizenship

Section 20 is a prohibition directed at deprivation of the status of
citizenship. The model distinguishes existing citizenship from the prohibited
act of deprivation; it does not define acquisition, loss by other routes,
renunciation, or the statutory meaning of deprivation.
-/

/-- The section 20 prohibition, indexed by persons who already hold
citizenship. -/
structure Section20CitizenshipProtection (Person : Type) where
  isCitizen : Person → Prop
  deprivationOfCitizenship : Person → Prop
  noCitizenIsDeprived : ∀ person,
    isCitizen person → ¬ deprivationOfCitizenship person

theorem section20_no_citizen_may_be_deprived
    {Person : Type} (r : Section20CitizenshipProtection Person)
    (person : Person) (hCitizen : r.isCitizen person) :
    ¬ r.deprivationOfCitizenship person :=
  r.noCitizenIsDeprived person hCitizen


/-! ## Section 21: freedom of movement and residence

Section 21 separates rights held by everyone (movement and departure) from
rights expressly reserved to citizens (entry, remaining, residence within the
Republic, and a passport). These holder distinctions are preserved rather
than flattened into one universal entitlement.
-/

inductive Section21Right where
  | freedomOfMovement
  | leaveRepublic
  | enterRepublic
  | remainInRepublic
  | resideAnywhereInRepublic
  | passport
  deriving DecidableEq, Repr

def section21Rights : List Section21Right :=
  [.freedomOfMovement, .leaveRepublic, .enterRepublic,
   .remainInRepublic, .resideAnywhereInRepublic, .passport]

/-- The two holder classes and six enumerated guarantees in section 21. -/
structure Section21MovementRights (Person : Type) where
  isCitizen : Person → Prop
  mayMove : Person → Prop
  mayLeaveRepublic : Person → Prop
  mayEnterRepublic : Person → Prop
  mayRemainInRepublic : Person → Prop
  mayResideAnywhereInRepublic : Person → Prop
  hasRightToPassport : Person → Prop
  everyoneMayMove : ∀ person, mayMove person
  everyoneMayLeaveRepublic : ∀ person, mayLeaveRepublic person
  everyCitizenMayEnterRemainAndReside : ∀ person,
    isCitizen person → mayEnterRepublic person ∧
      mayRemainInRepublic person ∧ mayResideAnywhereInRepublic person
  everyCitizenHasPassportRight : ∀ person,
    isCitizen person → hasRightToPassport person

theorem section21_six_right_components_are_distinct_and_source_ordered :
    section21Rights =
      [.freedomOfMovement, .leaveRepublic, .enterRepublic,
       .remainInRepublic, .resideAnywhereInRepublic, .passport] ∧
    section21Rights.length = 6 ∧ section21Rights.Nodup := by
  exact ⟨rfl, by rfl, by decide⟩

theorem section21_every_person_has_movement_and_departure_rights
    {Person : Type} (r : Section21MovementRights Person) (person : Person) :
    r.mayMove person ∧ r.mayLeaveRepublic person :=
  ⟨r.everyoneMayMove person, r.everyoneMayLeaveRepublic person⟩

theorem section21_every_citizen_has_entry_residence_and_passport_rights
    {Person : Type} (r : Section21MovementRights Person) (person : Person)
    (hCitizen : r.isCitizen person) :
    r.mayEnterRepublic person ∧ r.mayRemainInRepublic person ∧
      r.mayResideAnywhereInRepublic person ∧ r.hasRightToPassport person := by
  obtain ⟨hEnter, hRemain, hReside⟩ :=
    r.everyCitizenMayEnterRemainAndReside person hCitizen
  exact ⟨hEnter, hRemain, hReside, r.everyCitizenHasPassportRight person hCitizen⟩

theorem section21_everyone_has_freedom_of_movement
    {Person : Type} (r : Section21MovementRights Person) (person : Person) :
    r.mayMove person :=
  r.everyoneMayMove person

theorem section21_everyone_may_leave_the_republic
    {Person : Type} (r : Section21MovementRights Person) (person : Person) :
    r.mayLeaveRepublic person :=
  r.everyoneMayLeaveRepublic person

theorem section21_every_citizen_may_enter_the_republic
    {Person : Type} (r : Section21MovementRights Person) (person : Person)
    (hCitizen : r.isCitizen person) :
    r.mayEnterRepublic person :=
  (r.everyCitizenMayEnterRemainAndReside person hCitizen).1

theorem section21_every_citizen_may_remain_in_the_republic
    {Person : Type} (r : Section21MovementRights Person) (person : Person)
    (hCitizen : r.isCitizen person) :
    r.mayRemainInRepublic person :=
  (r.everyCitizenMayEnterRemainAndReside person hCitizen).2.1

theorem section21_every_citizen_may_reside_anywhere_in_the_republic
    {Person : Type} (r : Section21MovementRights Person) (person : Person)
    (hCitizen : r.isCitizen person) :
    r.mayResideAnywhereInRepublic person :=
  (r.everyCitizenMayEnterRemainAndReside person hCitizen).2.2

theorem section21_every_citizen_has_right_to_a_passport
    {Person : Type} (r : Section21MovementRights Person) (person : Person)
    (hCitizen : r.isCitizen person) :
    r.hasRightToPassport person :=
  r.everyCitizenHasPassportRight person hCitizen


/-! ## Section 22: freedom of trade, occupation and profession

Section 22 protects a citizen's free choice of trade, occupation or profession
while separately acknowledging that the practice of the chosen activity may
be regulated by law. Choice and practice are not collapsed into an absolute
immunity from regulation.
-/

inductive Section22VocationKind where
  | trade
  | occupation
  | profession
  deriving DecidableEq, Repr

/-- The open vocation parameter avoids imposing a closed constitutional list. -/
structure Section22VocationalFreedom (Person Vocation : Type) where
  isCitizen : Person → Prop
  vocationKind : Vocation → Section22VocationKind
  mayChooseFreely : Person → Vocation → Prop
  practiceMayBeRegulatedByLaw : Vocation → Prop
  everyCitizenMayChooseFreely : ∀ person vocation,
    isCitizen person → mayChooseFreely person vocation

theorem section22_three_vocation_kinds_are_distinct :
    Section22VocationKind.trade ≠ .occupation ∧
    Section22VocationKind.occupation ≠ .profession ∧
    Section22VocationKind.trade ≠ .profession := by
  decide

theorem section22_every_citizen_may_choose_any_vocation_freely
    {Person Vocation : Type} (r : Section22VocationalFreedom Person Vocation)
    (person : Person) (vocation : Vocation)
    (hCitizen : r.isCitizen person) :
    r.mayChooseFreely person vocation :=
  r.everyCitizenMayChooseFreely person vocation hCitizen


/-! ## Section 29(2): language of instruction and reasonable alternatives

This is confined to the Constitution's own language-choice entitlement and
the express State inquiry. It does not import the content of education
legislation, policy or case-law doctrine.
-/

/-- The State's section 29(2) inquiry includes all reasonable educational
alternatives, single-medium institutions, equitable access, practicability
and the need to redress past racial discrimination. -/
structure Section29ReasonableAlternativesAssessment where
  allReasonableEducationalAlternativesConsidered : Prop
  singleMediumInstitutionsIncluded : Prop
  equitableAccessConsidered : Prop
  practicabilityConsidered : Prop
  needToRedressPastRacialDiscriminationConsidered : Prop

def Section29ReasonableAlternativesAssessment.constitutionallyComplete
    (a : Section29ReasonableAlternativesAssessment) : Prop :=
  a.allReasonableEducationalAlternativesConsidered ∧
  a.singleMediumInstitutionsIncluded ∧
  a.equitableAccessConsidered ∧
  a.practicabilityConsidered ∧
  a.needToRedressPastRacialDiscriminationConsidered

/-- Person-indexed language entitlement under section 29(2), conditional on
an official-language choice at a public educational institution where
education in that language is reasonably practicable. -/
structure Section29UniversalPublicEducationLanguageEntitlement
    (Person Institution Language : Type) where
  isOfficialLanguage : Language → Prop
  isPublicEducationalInstitution : Institution → Prop
  choosesOfficialLanguage : Person → Language → Prop
  languageEducationReasonablyPracticable : Institution → Language → Prop
  hasRightToReceiveEducationInChosenOfficialLanguage :
    Person → Institution → Language → Prop
  alternativesAssessment : Institution → Section29ReasonableAlternativesAssessment
  everyoneHasQualifiedLanguageRight :
    ∀ person institution language,
      isOfficialLanguage language →
      isPublicEducationalInstitution institution →
      choosesOfficialLanguage person language →
      languageEducationReasonablyPracticable institution language →
      hasRightToReceiveEducationInChosenOfficialLanguage person institution language
  stateConsidersAllReasonableAlternatives :
    ∀ institution, isPublicEducationalInstitution institution →
      (alternativesAssessment institution).constitutionallyComplete

theorem section29_2_everyone_has_language_choice_right_when_reasonably_practicable
    {Person Institution Language : Type}
    (r : Section29UniversalPublicEducationLanguageEntitlement Person Institution Language)
    (person : Person) (institution : Institution) (language : Language)
    (hOfficial : r.isOfficialLanguage language)
    (hPublic : r.isPublicEducationalInstitution institution)
    (hChoice : r.choosesOfficialLanguage person language)
    (hPracticable : r.languageEducationReasonablyPracticable institution language) :
    r.hasRightToReceiveEducationInChosenOfficialLanguage person institution language :=
  r.everyoneHasQualifiedLanguageRight person institution language hOfficial hPublic hChoice hPracticable


/-! ## Sections 12–16: text-only rights models

These records preserve the express holders, enumerated entitlements,
prohibitions, conditions and exceptions in the Constitution. Interpretive
meaning and factual application remain open; no external doctrine is imported.
-/

/-- Section 12(1): the five freedom-and-security entitlements. -/
structure Section12FreedomAndSecurity (Person : Type) where
  right : Person → Prop
  noArbitraryOrUnjustifiedDeprivation : Person → Prop
  noDetentionWithoutTrial : Person → Prop
  freedomFromPublicOrPrivateViolence : Person → Prop
  noTorture : Person → Prop
  noCruelInhumanOrDegradingTreatmentOrPunishment : Person → Prop
  everyoneHasRight : ∀ p, right p
  includesFive : ∀ p, right p →
    noArbitraryOrUnjustifiedDeprivation p ∧ noDetentionWithoutTrial p ∧
    freedomFromPublicOrPrivateViolence p ∧ noTorture p ∧
    noCruelInhumanOrDegradingTreatmentOrPunishment p

theorem section12_1_everyone_has_freedom_and_security
    {P : Type} (r : Section12FreedomAndSecurity P) (p : P) : r.right p :=
  r.everyoneHasRight p

theorem section12_1_includes_five_enumerated_entitlements
    {P : Type} (r : Section12FreedomAndSecurity P) (p : P) (h : r.right p) :
    r.noArbitraryOrUnjustifiedDeprivation p ∧ r.noDetentionWithoutTrial p ∧
    r.freedomFromPublicOrPrivateViolence p ∧ r.noTorture p ∧
    r.noCruelInhumanOrDegradingTreatmentOrPunishment p := r.includesFive p h

/-- Section 12(2): bodily and psychological integrity's three inclusions. -/
structure Section12Integrity (Person : Type) where
  right : Person → Prop
  decisionsConcerningReproduction : Person → Prop
  securityInAndControlOverBody : Person → Prop
  noMedicalOrScientificExperimentWithoutInformedConsent : Person → Prop
  everyoneHasRight : ∀ p, right p
  includesThree : ∀ p, right p →
    decisionsConcerningReproduction p ∧ securityInAndControlOverBody p ∧
    noMedicalOrScientificExperimentWithoutInformedConsent p

theorem section12_2_everyone_has_integrity_right
    {P : Type} (r : Section12Integrity P) (p : P) : r.right p := r.everyoneHasRight p

theorem section12_2_includes_three_enumerated_entitlements
    {P : Type} (r : Section12Integrity P) (p : P) (h : r.right p) :
    r.decisionsConcerningReproduction p ∧ r.securityInAndControlOverBody p ∧
    r.noMedicalOrScientificExperimentWithoutInformedConsent p := r.includesThree p h

/-- Section 13: no person may be subjected to any of the three listed forms. -/
structure Section13Prohibition (Person : Type) where
  slavery : Person → Prop
  servitude : Person → Prop
  forcedLabour : Person → Prop
  universalProhibition : ∀ p, ¬ slavery p ∧ ¬ servitude p ∧ ¬ forcedLabour p

theorem section13_no_slavery_servitude_or_forced_labour
    {P : Type} (r : Section13Prohibition P) (p : P) :
    ¬ r.slavery p ∧ ¬ r.servitude p ∧ ¬ r.forcedLabour p :=
  r.universalProhibition p

/-- Section 14: privacy's four enumerated protections. -/
structure Section14Privacy (Person : Type) where
  right : Person → Prop
  personOrHomeSearch : Person → Prop
  propertySearch : Person → Prop
  seizureOfPossessions : Person → Prop
  communicationsPrivacyInfringement : Person → Prop
  everyoneHasRight : ∀ p, right p
  includesFour : ∀ p, right p →
    ¬ personOrHomeSearch p ∧ ¬ propertySearch p ∧
    ¬ seizureOfPossessions p ∧ ¬ communicationsPrivacyInfringement p

theorem section14_everyone_has_privacy_right
    {P : Type} (r : Section14Privacy P) (p : P) : r.right p := r.everyoneHasRight p

theorem section14_privacy_includes_four_protections
    {P : Type} (r : Section14Privacy P) (p : P) (h : r.right p) :
    ¬ r.personOrHomeSearch p ∧ ¬ r.propertySearch p ∧
    ¬ r.seizureOfPossessions p ∧ ¬ r.communicationsPrivacyInfringement p :=
  r.includesFour p h

/-- Section 15(1): all five named freedoms are separately retained. -/
structure Section15Freedoms (Person : Type) where
  conscience : Person → Prop
  religion : Person → Prop
  thought : Person → Prop
  belief : Person → Prop
  opinion : Person → Prop
  everyoneHasAllFive : ∀ p, conscience p ∧ religion p ∧ thought p ∧ belief p ∧ opinion p

theorem section15_1_everyone_has_five_named_freedoms
    {P : Type} (r : Section15Freedoms P) (p : P) :
    r.conscience p ∧ r.religion p ∧ r.thought p ∧ r.belief p ∧ r.opinion p :=
  r.everyoneHasAllFive p

/-- Section 15(2): the three cumulative conditions for observances at State
or State-aided institutions. -/
structure Section15Observances (Institution : Type) where
  stateOrStateAided : Institution → Prop
  observanceConducted : Institution → Prop
  followsAppropriatePublicAuthorityRules : Institution → Prop
  equitableBasis : Institution → Prop
  attendanceFreeAndVoluntary : Institution → Prop
  conditions : ∀ i, stateOrStateAided i → observanceConducted i →
    followsAppropriatePublicAuthorityRules i ∧ equitableBasis i ∧ attendanceFreeAndVoluntary i

theorem section15_2_observances_have_three_cumulative_conditions
    {I : Type} (r : Section15Observances I) (i : I)
    (hI : r.stateOrStateAided i) (hO : r.observanceConducted i) :
    r.followsAppropriatePublicAuthorityRules i ∧ r.equitableBasis i ∧
    r.attendanceFreeAndVoluntary i := r.conditions i hI hO

inductive Section15RecognitionCategory where
  | marriagesUnderTraditionOrReligiousPersonalOrFamilyLaw
  | personalOrFamilyLawSystemsUnderTraditionOrReligion
  deriving DecidableEq, Repr

def section15RecognitionCategories : List Section15RecognitionCategory :=
  [.marriagesUnderTraditionOrReligiousPersonalOrFamilyLaw,
   .personalOrFamilyLawSystemsUnderTraditionOrReligion]

theorem section15_3a_two_recognition_categories_are_distinct :
    section15RecognitionCategories.length = 2 ∧ section15RecognitionCategories.Nodup := by
  exact ⟨by rfl, by decide⟩

/-- Section 15(3)(b): constitutional consistency is required of recognition
under paragraph (a); the contents of any legislation remain outside scope. -/
structure Section15RecognitionConsistency (Recognition : Type) where
  recognisedUnderParagraphA : Recognition → Prop
  consistentWithSection15 : Recognition → Prop
  consistentWithOtherConstitutionalProvisions : Recognition → Prop
  consistency : ∀ x, recognisedUnderParagraphA x →
    consistentWithSection15 x ∧ consistentWithOtherConstitutionalProvisions x

theorem section15_3b_recognition_is_constitutionally_constrained
    {R : Type} (r : Section15RecognitionConsistency R) (x : R)
    (h : r.recognisedUnderParagraphA x) :
    r.consistentWithSection15 x ∧ r.consistentWithOtherConstitutionalProvisions x :=
  r.consistency x h

/-- Section 16(1): the four express inclusions within freedom of expression. -/
structure Section16Expression (Person : Type) where
  right : Person → Prop
  pressAndOtherMedia : Person → Prop
  receiveOrImpartInformationOrIdeas : Person → Prop
  artisticCreativity : Person → Prop
  academicFreedomAndScientificResearch : Person → Prop
  everyoneHasRight : ∀ p, right p
  includesFour : ∀ p, right p →
    pressAndOtherMedia p ∧ receiveOrImpartInformationOrIdeas p ∧
    artisticCreativity p ∧ academicFreedomAndScientificResearch p

theorem section16_1_everyone_has_expression_right
    {P : Type} (r : Section16Expression P) (p : P) : r.right p := r.everyoneHasRight p

theorem section16_1_expression_includes_four_freedoms
    {P : Type} (r : Section16Expression P) (p : P) (h : r.right p) :
    r.pressAndOtherMedia p ∧ r.receiveOrImpartInformationOrIdeas p ∧
    r.artisticCreativity p ∧ r.academicFreedomAndScientificResearch p :=
  r.includesFour p h

/-- Section 16(2): the right does not extend to propaganda for war,
incitement of imminent violence, or advocacy of hatred on the listed grounds
that constitutes incitement to cause harm. -/
structure Section16Exclusions (Expression : Type) where
  propagandaForWar : Expression → Prop
  incitementOfImminentViolence : Expression → Prop
  advocacyOfHatredOnListedGrounds : Expression → Prop
  constitutesIncitementToCauseHarm : Expression → Prop
  excludedFromSection16_1Right : ∀ e,
    propagandaForWar e ∨ incitementOfImminentViolence e ∨
    (advocacyOfHatredOnListedGrounds e ∧ constitutesIncitementToCauseHarm e)

theorem section16_2_three_constitutional_exclusions
    {E : Type} (r : Section16Exclusions E) (e : E) :
    r.propagandaForWar e ∨ r.incitementOfImminentViolence e ∨
    (r.advocacyOfHatredOnListedGrounds e ∧ r.constitutesIncitementToCauseHarm e) :=
  r.excludedFromSection16_1Right e


/-! ## Sections 23–28: labour, environmental, property and social rights

These models preserve the express constitutional holders, conditions and
qualifications. External circumstances remain inputs; statutory references
are opaque constitutional conditions, not invitations to model other Acts.
-/

/-- Section 23: distinct holders and enumerated labour-relations rights. -/
structure Section23LabourRelations
    (Person Union EmployersOrganisation Federation : Type) where
  isWorker : Person → Prop
  isEmployer : Person → Prop
  isTradeUnion : Union → Prop
  isEmployersOrganisation : EmployersOrganisation → Prop
  fairLabourPractices : Person → Prop
  formOrJoinTradeUnion : Person → Union → Prop
  participateInTradeUnionActivities : Person → Union → Prop
  strike : Person → Prop
  formOrJoinEmployersOrganisation : Person → EmployersOrganisation → Prop
  participateInEmployersOrganisationActivities : Person → EmployersOrganisation → Prop
  determineUnionAdministrationProgrammesActivities : Union → Prop
  organiseUnion : Union → Prop
  formOrJoinFederation : Union → Federation → Prop
  determineOrganisationAdministrationProgrammesActivities : EmployersOrganisation → Prop
  organiseEmployersOrganisation : EmployersOrganisation → Prop
  formOrJoinOrganisationFederation : EmployersOrganisation → Federation → Prop
  unionCollectiveBargaining : Union → Prop
  organisationCollectiveBargaining : EmployersOrganisation → Prop
  employerCollectiveBargaining : Person → Prop
  everyoneHasFairLabourPractices : ∀ p, fairLabourPractices p
  everyWorkerHasThreeRights : ∀ p, isWorker p →
    (∃ u, formOrJoinTradeUnion p u) ∧
    (∃ u, participateInTradeUnionActivities p u) ∧ strike p
  everyEmployerHasTwoRights : ∀ p, isEmployer p →
    (∃ o, formOrJoinEmployersOrganisation p o) ∧
    (∃ o, participateInEmployersOrganisationActivities p o)
  everyTradeUnionHasThreeRights : ∀ u, isTradeUnion u →
    determineUnionAdministrationProgrammesActivities u ∧ organiseUnion u ∧
    (∃ f, formOrJoinFederation u f)
  everyEmployersOrganisationHasThreeRights : ∀ o, isEmployersOrganisation o →
    determineOrganisationAdministrationProgrammesActivities o ∧
    organiseEmployersOrganisation o ∧ (∃ f, formOrJoinOrganisationFederation o f)
  everyNamedCollectiveBargainingHolderHasRight :
    (∀ u, isTradeUnion u → unionCollectiveBargaining u) ∧
    (∀ o, isEmployersOrganisation o → organisationCollectiveBargaining o) ∧
    (∀ p, isEmployer p → employerCollectiveBargaining p)
  collectiveBargainingMayBeRegulatedByNationalLegislation : Prop
  thatLegislationLimitsAChapterRight : Prop
  anyChapterRightLimitationByThatLegislationCompliesWithSection36_1 : Prop
  collectiveBargainingLimitationRequiresSection36_1 :
    thatLegislationLimitsAChapterRight →
    anyChapterRightLimitationByThatLegislationCompliesWithSection36_1
  unionSecurityArrangementsInCollectiveAgreementsMayBeRecognisedByNationalLegislation : Prop
  thatRecognitionLimitsAChapterRight : Prop
  anyChapterRightLimitationByThatRecognitionCompliesWithSection36_1 : Prop
  unionSecurityLimitationRequiresSection36_1 :
    thatRecognitionLimitsAChapterRight →
    anyChapterRightLimitationByThatRecognitionCompliesWithSection36_1

theorem section23_everyone_has_fair_labour_practices_right
    {P U O F : Type} (r : Section23LabourRelations P U O F) (p : P) :
    r.fairLabourPractices p := r.everyoneHasFairLabourPractices p

theorem section23_every_worker_has_three_enumerated_rights
    {P U O F : Type} (r : Section23LabourRelations P U O F) (p : P)
    (h : r.isWorker p) :
    (∃ u, r.formOrJoinTradeUnion p u) ∧
    (∃ u, r.participateInTradeUnionActivities p u) ∧ r.strike p :=
  r.everyWorkerHasThreeRights p h

theorem section23_every_employer_has_two_organisation_rights
    {P U O F : Type} (r : Section23LabourRelations P U O F) (p : P)
    (h : r.isEmployer p) :
    (∃ o, r.formOrJoinEmployersOrganisation p o) ∧
    (∃ o, r.participateInEmployersOrganisationActivities p o) :=
  r.everyEmployerHasTwoRights p h

theorem section23_collective_bargaining_rights_have_three_holder_routes
    {P U O F : Type} (r : Section23LabourRelations P U O F) :
    (∀ u, r.isTradeUnion u → r.unionCollectiveBargaining u) ∧
    (∀ o, r.isEmployersOrganisation o → r.organisationCollectiveBargaining o) ∧
    (∀ p, r.isEmployer p → r.employerCollectiveBargaining p) :=
  r.everyNamedCollectiveBargainingHolderHasRight

/-- Section 24: the universal non-harmful-environment entitlement and the
separate intergenerational protection/measure duty. -/
structure Section24EnvironmentalRight (Person : Type) where
  environmentNotHarmfulToHealthOrWellbeing : Person → Prop
  environmentProtectedForPresentAndFutureGenerations : Person → Prop
  reasonableLegislativeAndOtherMeasures : Prop
  measuresPreventPollutionAndEcologicalDegradation : Prop
  measuresPromoteConservation : Prop
  measuresSecureEcologicallySustainableDevelopmentAndResourceUse : Prop
  measuresPromoteJustifiableEconomicAndSocialDevelopment : Prop
  everyoneHasBothEnvironmentalRights : ∀ p,
    environmentNotHarmfulToHealthOrWellbeing p ∧
    environmentProtectedForPresentAndFutureGenerations p
  protectionDutyHasAllTextualMeasureConditions :
    reasonableLegislativeAndOtherMeasures →
    measuresPreventPollutionAndEcologicalDegradation ∧
    measuresPromoteConservation ∧
    measuresSecureEcologicallySustainableDevelopmentAndResourceUse ∧
    measuresPromoteJustifiableEconomicAndSocialDevelopment

theorem section24_everyone_has_both_environmental_rights
    {P : Type} (r : Section24EnvironmentalRight P) (p : P) :
    r.environmentNotHarmfulToHealthOrWellbeing p ∧
    r.environmentProtectedForPresentAndFutureGenerations p :=
  r.everyoneHasBothEnvironmentalRights p

theorem section24_protection_measures_preserve_all_four_source_conditions
    {P : Type} (r : Section24EnvironmentalRight P)
    (h : r.reasonableLegislativeAndOtherMeasures) :
    r.measuresPreventPollutionAndEcologicalDegradation ∧
    r.measuresPromoteConservation ∧
    r.measuresSecureEcologicallySustainableDevelopmentAndResourceUse ∧
    r.measuresPromoteJustifiableEconomicAndSocialDevelopment :=
  r.protectionDutyHasAllTextualMeasureConditions h

/-- Section 25(1)–(2): deprivation and expropriation are separate routes;
compensation and public-purpose conditions are not conflated. -/
structure Section25PropertyProtection (Property Event : Type) where
  deprivation : Event → Property → Prop
  expropriation : Event → Property → Prop
  lawOfGeneralApplication : Event → Prop
  lawPermitsArbitraryDeprivation : Event → Property → Prop
  publicPurposeOrPublicInterest : Event → Property → Prop
  compensationProvided : Event → Property → Prop
  compensationAmountTimeAndMannerAgreedOrCourtDetermined : Event → Property → Prop
  noDeprivationOutsideGeneralLaw : ∀ e p, deprivation e p → lawOfGeneralApplication e
  noLawPermitsArbitraryDeprivation : ∀ e p, ¬ lawPermitsArbitraryDeprivation e p
  expropriationHasGeneralLawAndPurpose : ∀ e p, expropriation e p →
    lawOfGeneralApplication e ∧ publicPurposeOrPublicInterest e p
  expropriationHasCompensationRoute : ∀ e p, expropriation e p →
    compensationProvided e p ∧ compensationAmountTimeAndMannerAgreedOrCourtDetermined e p

theorem section25_1_deprivation_requires_general_law_and_may_not_be_arbitrary
    {P E : Type} (r : Section25PropertyProtection P E) (e : E) (p : P)
    (h : r.deprivation e p) :
    r.lawOfGeneralApplication e ∧ ¬ r.lawPermitsArbitraryDeprivation e p :=
  ⟨r.noDeprivationOutsideGeneralLaw e p h, r.noLawPermitsArbitraryDeprivation e p⟩

theorem section25_2_expropriation_requires_purpose_and_compensation_route
    {P E : Type} (r : Section25PropertyProtection P E) (e : E) (p : P)
    (h : r.expropriation e p) :
    r.lawOfGeneralApplication e ∧ r.publicPurposeOrPublicInterest e p ∧
    r.compensationProvided e p ∧
    r.compensationAmountTimeAndMannerAgreedOrCourtDetermined e p := by
  obtain ⟨hlaw, hpurpose⟩ := r.expropriationHasGeneralLawAndPurpose e p h
  obtain ⟨hcomp, hroute⟩ := r.expropriationHasCompensationRoute e p h
  exact ⟨hlaw, hpurpose, hcomp, hroute⟩

/-- Section 25(3): the five named compensation circumstances are an
exact source-ordered catalogue. Other relevant circumstances remain
representable; the Constitution does not require every named factor to be
decisive in every case. -/
inductive Section25CompensationCircumstance where
  | currentUse
  | acquisitionAndUseHistory
  | marketValue
  | directStateInvestmentAndSubsidy
  | purposeOfExpropriation
  deriving DecidableEq, Repr

def section25CompensationCircumstances : List Section25CompensationCircumstance :=
  [.currentUse, .acquisitionAndUseHistory, .marketValue,
   .directStateInvestmentAndSubsidy, .purposeOfExpropriation]

theorem section25_3_five_compensation_circumstances_are_distinct_and_source_ordered :
    section25CompensationCircumstances.length = 5 ∧
    section25CompensationCircumstances.Nodup := by
  exact ⟨by rfl, by decide⟩

structure Section25CompensationAssessment (Property : Type) where
  relevantCircumstance : Property → Section25CompensationCircumstance → Prop
  consideredCircumstance : Property → Section25CompensationCircumstance → Prop
  otherRelevantCircumstancesRemainRepresentable : Property → Prop
  justAndEquitable : Property → Prop
  equitableBalanceBetweenPublicAndAffectedInterests : Property → Prop
  everyRelevantNamedCircumstanceIsConsidered : ∀ p c,
    relevantCircumstance p c → consideredCircumstance p c

/-- Section 25(4): the Constitution's own explanations of public interest
and property are kept as separate propositions. -/
structure Section25Definitions where
  publicInterestIncludesLandReformAndEquitableNaturalResourceAccess : Prop
  propertyIsNotLimitedToLand : Prop

/-- Section 25(5): the State's land-access measures are qualified by
reasonableness and available resources. -/
structure Section25LandAccessDuty where
  citizensGainEquitableAccessToLand : Prop
  reasonableLegislativeAndOtherMeasures : Prop
  withinAvailableResources : Prop
  measuresFosterEnablingConditions :
    reasonableLegislativeAndOtherMeasures → withinAvailableResources →
    citizensGainEquitableAccessToLand

theorem section25_5_land_access_duty_retains_both_qualifications
    (r : Section25LandAccessDuty) (hMeasures : r.reasonableLegislativeAndOtherMeasures)
    (hResources : r.withinAvailableResources) :
    r.citizensGainEquitableAccessToLand :=
  r.measuresFosterEnablingConditions hMeasures hResources

/-- Section 25(6)–(7): tenure insecurity and qualifying dispossession remain
separate source routes, with the expressly stated statutory-extent qualifier
treated as opaque rather than importing the referenced Act. -/
structure Section25RedressRoutes (PersonOrCommunity Property : Type) where
  qualifyingPersonOrCommunity : PersonOrCommunity → Prop
  tenureLegallyInsecureDueToPastRacialDiscrimination : PersonOrCommunity → Prop
  legallySecureTenureToExtentProvidedByParliamentaryAct : PersonOrCommunity → Prop
  comparableRedressToExtentProvidedByParliamentaryAct : PersonOrCommunity → Prop
  dispossessedAfter19June1913DueToPastRacialDiscrimination : PersonOrCommunity → Property → Prop
  restitutionToExtentProvidedByParliamentaryAct : PersonOrCommunity → Property → Prop
  equitableRedressToExtentProvidedByParliamentaryAct : PersonOrCommunity → Property → Prop
  qualifyingTenureInsecurityHasRemedy : ∀ p,
    qualifyingPersonOrCommunity p →
    tenureLegallyInsecureDueToPastRacialDiscrimination p →
    legallySecureTenureToExtentProvidedByParliamentaryAct p ∨
    comparableRedressToExtentProvidedByParliamentaryAct p
  qualifyingDispossessionHasRemedy : ∀ p property,
    qualifyingPersonOrCommunity p →
    dispossessedAfter19June1913DueToPastRacialDiscrimination p property →
    restitutionToExtentProvidedByParliamentaryAct p property ∨
    equitableRedressToExtentProvidedByParliamentaryAct p property

theorem section25_6_qualifying_tenure_insecurity_has_either_textual_remedy
    {P R : Type} (r : Section25RedressRoutes P R) (p : P)
    (holder : r.qualifyingPersonOrCommunity p)
    (h : r.tenureLegallyInsecureDueToPastRacialDiscrimination p) :
    r.legallySecureTenureToExtentProvidedByParliamentaryAct p ∨
    r.comparableRedressToExtentProvidedByParliamentaryAct p :=
  r.qualifyingTenureInsecurityHasRemedy p holder h

theorem section25_7_qualifying_dispossession_has_either_textual_remedy
    {P R : Type} (r : Section25RedressRoutes P R) (p : P) (property : R)
    (holder : r.qualifyingPersonOrCommunity p)
    (h : r.dispossessedAfter19June1913DueToPastRacialDiscrimination p property) :
    r.restitutionToExtentProvidedByParliamentaryAct p property ∨
    r.equitableRedressToExtentProvidedByParliamentaryAct p property :=
  r.qualifyingDispossessionHasRemedy p property holder h

/-- Section 25(8)–(9): reform measures and the express parliamentary
enactment duty are modelled without importing the content of any Act. -/
structure Section25ReformAndEnactment where
  legislativeAndOtherMeasuresForLandWaterAndRelatedReform : Prop
  redressPastRacialDiscrimination : Prop
  anyDepartureCompliesWithSection36_1 : Prop
  ParliamentEnactsSubsection6Legislation : Prop

/-- Section 26: access to adequate housing, qualified progressive
realisation, and the independent eviction/demolition safeguards. -/
structure Section26Housing (Person Home : Type) where
  accessToAdequateHousing : Person → Prop
  everyoneHasHousingAccessRight : ∀ p, accessToAdequateHousing p
  reasonableLegislativeAndOtherMeasures : Prop
  withinAvailableResources : Prop
  progressiveRealisationOfHousingRight : Prop
  measuresAdvanceProgressiveRealisation :
    reasonableLegislativeAndOtherMeasures → withinAvailableResources →
    progressiveRealisationOfHousingRight
  eviction : Person → Home → Prop
  demolition : Person → Home → Prop
  courtOrderAfterConsideringAllRelevantCircumstances : Person → Home → Prop
  arbitraryEvictionPermittedByLegislation : Person → Home → Prop
  everyEvictionHasRequiredCourtOrder : ∀ p h, eviction p h →
    courtOrderAfterConsideringAllRelevantCircumstances p h
  everyDemolitionHasRequiredCourtOrder : ∀ p h, demolition p h →
    courtOrderAfterConsideringAllRelevantCircumstances p h
  noLegislationPermitsArbitraryEviction : ∀ p h,
    ¬ arbitraryEvictionPermittedByLegislation p h

theorem section26_everyone_has_right_to_access_adequate_housing
    {P H : Type} (r : Section26Housing P H) (p : P) :
    r.accessToAdequateHousing p := r.everyoneHasHousingAccessRight p

theorem section26_eviction_requires_court_order_after_relevant_circumstances
    {P H : Type} (r : Section26Housing P H) (p : P) (h : H)
    (heviction : r.eviction p h) :
    r.courtOrderAfterConsideringAllRelevantCircumstances p h :=
  r.everyEvictionHasRequiredCourtOrder p h heviction

theorem section26_demolition_requires_court_order_after_relevant_circumstances
    {P H : Type} (r : Section26Housing P H) (p : P) (h : H)
    (hdemolition : r.demolition p h) :
    r.courtOrderAfterConsideringAllRelevantCircumstances p h :=
  r.everyDemolitionHasRequiredCourtOrder p h hdemolition

/-- Section 27: three access-right categories, the State's qualified
progressive-realisation duty, and the emergency-treatment prohibition. -/
structure Section27HealthFoodWaterSocialSecurity (Person : Type) where
  accessToHealthCareIncludingReproductiveCare : Person → Prop
  accessToSufficientFoodAndWater : Person → Prop
  accessToSocialSecurity : Person → Prop
  unableToSupportSelfAndDependants : Person → Prop
  appropriateSocialAssistance : Person → Prop
  everyoneHasThreeAccessRights : ∀ p,
    accessToHealthCareIncludingReproductiveCare p ∧
    accessToSufficientFoodAndWater p ∧
    accessToSocialSecurity p
  assistanceCondition : ∀ p, unableToSupportSelfAndDependants p →
    appropriateSocialAssistance p
  reasonableLegislativeAndOtherMeasuresWithinAvailableResources : Prop
  progressiveRealisationOfEachAccessRight : Prop
  measuresAchieveProgressiveRealisation :
    reasonableLegislativeAndOtherMeasuresWithinAvailableResources →
    progressiveRealisationOfEachAccessRight
  emergencyMedicalTreatmentRefused : Person → Prop
  noOneRefusedEmergencyMedicalTreatment : ∀ p, ¬ emergencyMedicalTreatmentRefused p

theorem section27_everyone_has_three_access_rights
    {P : Type} (r : Section27HealthFoodWaterSocialSecurity P) (p : P) :
    r.accessToHealthCareIncludingReproductiveCare p ∧
    r.accessToSufficientFoodAndWater p ∧
    r.accessToSocialSecurity p :=
  r.everyoneHasThreeAccessRights p

theorem section27_no_one_may_be_refused_emergency_medical_treatment
    {P : Type} (r : Section27HealthFoodWaterSocialSecurity P) (p : P) :
    ¬ r.emergencyMedicalTreatmentRefused p :=
  r.noOneRefusedEmergencyMedicalTreatment p

/-- Section 28(1): an explicit catalogue of the child's rights. The
predicates retain the qualifications stated in the text; no additional
child-protection doctrine is presumed. -/
structure Section28ChildRights (Child : Type) where
  isChild : Child → Prop
  under18 : Child → Prop
  childDefinition : ∀ c, isChild c ↔ under18 c
  nameAndNationalityFromBirth : Child → Prop
  familyOrParentalOrAppropriateAlternativeCare : Child → Prop
  basicNutritionShelterBasicHealthAndSocialServices : Child → Prop
  protectedFromMaltreatmentNeglectAbuseOrDegradation : Child → Prop
  protectedFromExploitativeLabour : Child → Prop
  notRequiredOrPermittedToPerformAgeInappropriateWork : Child → Prop
  notRequiredOrPermittedToPerformWorkRiskingWellbeingOrDevelopment : Child → Prop
  detentionOnlyAsLastResort : Child → Prop
  shortestAppropriateDetentionPeriod : Child → Prop
  separatedFromDetainedPersonsOver18 : Child → Prop
  separationFromOver18DetaineesIsInChildBestInterests : Child → Prop
  separationWhenInChildBestInterests : ∀ c, isChild c →
    separationFromOver18DetaineesIsInChildBestInterests c →
    separatedFromDetainedPersonsOver18 c
  detentionTreatmentAndConditionsTakeAccountOfAge : Child → Prop
  substantialInjusticeWouldOtherwiseResultInCivilProceedings : Child → Prop
  assignedByStateAtStateExpenseLegalPractitionerInQualifyingCivilProceedings : Child → Prop
  assignmentOnlyWhenSubstantialInjusticeWouldOtherwiseResult : ∀ c,
    assignedByStateAtStateExpenseLegalPractitionerInQualifyingCivilProceedings c →
    substantialInjusticeWouldOtherwiseResultInCivilProceedings c
  assignmentWhereSubstantialInjusticeWouldOtherwiseResult : ∀ c,
    isChild c → substantialInjusticeWouldOtherwiseResultInCivilProceedings c →
    assignedByStateAtStateExpenseLegalPractitionerInQualifyingCivilProceedings c
  notUsedDirectlyInArmedConflict : Child → Prop
  protectedInTimesOfArmedConflict : Child → Prop
  bestInterestsParamountInEveryMatter : Child → Prop
  everyChildBestInterestsAreParamount : ∀ c, isChild c →
    bestInterestsParamountInEveryMatter c
  everyChildHasAllListedRights : ∀ c, isChild c →
    nameAndNationalityFromBirth c ∧
    familyOrParentalOrAppropriateAlternativeCare c ∧
    basicNutritionShelterBasicHealthAndSocialServices c ∧
    protectedFromMaltreatmentNeglectAbuseOrDegradation c ∧
    protectedFromExploitativeLabour c ∧
    notRequiredOrPermittedToPerformAgeInappropriateWork c ∧
    notRequiredOrPermittedToPerformWorkRiskingWellbeingOrDevelopment c ∧
    detentionOnlyAsLastResort c ∧ shortestAppropriateDetentionPeriod c ∧
    (separationFromOver18DetaineesIsInChildBestInterests c →
      separatedFromDetainedPersonsOver18 c) ∧ detentionTreatmentAndConditionsTakeAccountOfAge c ∧
    (substantialInjusticeWouldOtherwiseResultInCivilProceedings c →
      assignedByStateAtStateExpenseLegalPractitionerInQualifyingCivilProceedings c) ∧
    notUsedDirectlyInArmedConflict c ∧ protectedInTimesOfArmedConflict c

theorem section28_every_child_holds_each_listed_right
    {C : Type} (r : Section28ChildRights C) (c : C) (h : r.isChild c) :
    r.nameAndNationalityFromBirth c ∧
    r.familyOrParentalOrAppropriateAlternativeCare c ∧
    r.basicNutritionShelterBasicHealthAndSocialServices c ∧
    r.protectedFromMaltreatmentNeglectAbuseOrDegradation c ∧
    r.protectedFromExploitativeLabour c ∧
    r.notRequiredOrPermittedToPerformAgeInappropriateWork c ∧
    r.notRequiredOrPermittedToPerformWorkRiskingWellbeingOrDevelopment c ∧
    r.detentionOnlyAsLastResort c ∧ r.shortestAppropriateDetentionPeriod c ∧
    (r.separationFromOver18DetaineesIsInChildBestInterests c →
      r.separatedFromDetainedPersonsOver18 c) ∧ r.detentionTreatmentAndConditionsTakeAccountOfAge c ∧
    (r.substantialInjusticeWouldOtherwiseResultInCivilProceedings c →
      r.assignedByStateAtStateExpenseLegalPractitionerInQualifyingCivilProceedings c) ∧
    r.notUsedDirectlyInArmedConflict c ∧ r.protectedInTimesOfArmedConflict c :=
  r.everyChildHasAllListedRights c h


/-! ## Sections 30–35: language, community, information, administration,
courts and criminal-process rights

The following records encode the Constitution's express right-holders,
conditions and procedural safeguards. They do not define external legislation,
criminal offences, court jurisdiction or evidentiary doctrine.
-/

/-- Section 30: universal language-use and cultural-participation rights,
subject to consistency with the Bill of Rights. -/
structure Section30LanguageAndCulture (Person Language Culture : Type) where
  mayUseLanguage : Person → Language → Prop
  mayParticipateInCulturalLife : Person → Culture → Prop
  exerciseInconsistentWithBillOfRights : Person → Prop
  everyoneMayUseChosenLanguage : ∀ p l, mayUseLanguage p l
  everyoneMayParticipateInChosenCulturalLife : ∀ p c, mayParticipateInCulturalLife p c
  noInconsistentExercise : ∀ p, ¬ exerciseInconsistentWithBillOfRights p

/-- Section 31(1): community-member rights to enjoy/practise/use and to
form/join/maintain associations and other civil-society organs. -/
structure Section31CommunityRights (Person Community Association : Type) where
  belongsToCommunity : Person → Community → Prop
  enjoyCultureWithCommunity : Person → Community → Prop
  practiseReligionWithCommunity : Person → Community → Prop
  useLanguageWithCommunity : Person → Community → Prop
  formJoinMaintainCommunityAssociation : Person → Community → Association → Prop
  formJoinMaintainOtherCivilSocietyOrgan : Person → Community → Association → Prop
  everyCommunityMemberHasCulturalReligiousLinguisticRights : ∀ p c,
    belongsToCommunity p c →
    enjoyCultureWithCommunity p c ∧ practiseReligionWithCommunity p c ∧
    useLanguageWithCommunity p c
  everyCommunityMemberMayAssociate : ∀ p c a,
    belongsToCommunity p c → formJoinMaintainCommunityAssociation p c a
  everyCommunityMemberMayFormJoinMaintainOtherCivilSocietyOrgan : ∀ p c a,
    belongsToCommunity p c → formJoinMaintainOtherCivilSocietyOrgan p c a
  exerciseInconsistentWithBillOfRights : Person → Prop
  noInconsistentExercise : ∀ p, ¬ exerciseInconsistentWithBillOfRights p

/-- Section 32: access to State-held information and rights-related
information held by another person are separate routes. -/
structure Section32AccessToInformation (Person Holder Information Right : Type) where
  heldByState : Information → Prop
  heldByAnotherPerson : Holder → Information → Prop
  requiredForExerciseOrProtectionOfRight : Information → Right → Prop
  hasAccess : Person → Information → Prop
  everyoneHasAccessToStateInformation : ∀ p i, heldByState i → hasAccess p i
  everyoneHasAccessToRightsRelatedPrivateInformation : ∀ p h i r,
    heldByAnotherPerson h i → requiredForExerciseOrProtectionOfRight i r → hasAccess p i
  nationalLegislationMustGiveEffectToRight : Prop
  nationalLegislationMayAlleviateAdministrativeAndFinancialBurden : Prop

theorem section32_everyone_has_access_to_state_held_information
    {P H I R : Type} (r : Section32AccessToInformation P H I R)
    (p : P) (i : I) (h : r.heldByState i) : r.hasAccess p i :=
  r.everyoneHasAccessToStateInformation p i h

theorem section32_rights_related_information_has_separate_access_route
    {P H I R : Type} (r : Section32AccessToInformation P H I R)
    (p : P) (h : H) (i : I) (right : R)
    (hh : r.heldByAnotherPerson h i)
    (hr : r.requiredForExerciseOrProtectionOfRight i right) :
    r.hasAccess p i :=
  r.everyoneHasAccessToRightsRelatedPrivateInformation p h i right hh hr

/-- Section 33: lawful, reasonable and procedurally fair administrative
action; written reasons for adversely affected rights; and three distinct
legislative implementation requirements. -/
structure Section33JustAdministrativeAction (Person : Type) where
  administrativeActionLawful : Person → Prop
  administrativeActionReasonable : Person → Prop
  administrativeActionProcedurallyFair : Person → Prop
  rightsAdverselyAffectedByAdministrativeAction : Person → Prop
  writtenReasonsGiven : Person → Prop
  everyoneHasRightToLawfulReasonableAndFairAction : ∀ p,
    administrativeActionLawful p ∧ administrativeActionReasonable p ∧
    administrativeActionProcedurallyFair p
  adverselyAffectedPersonHasWrittenReasons : ∀ p,
    rightsAdverselyAffectedByAdministrativeAction p → writtenReasonsGiven p
  nationalLegislationMustGiveEffectToBothRights : Prop
  legislationProvidesCourtOrAppropriateTribunalReview : Prop
  legislationImposesStateDutyToGiveEffectToSubsectionsOneAndTwo : Prop
  legislationPromotesEfficientAdministration : Prop

theorem section33_everyone_has_three_administrative_action_guarantees
    {P : Type} (r : Section33JustAdministrativeAction P) (p : P) :
    r.administrativeActionLawful p ∧ r.administrativeActionReasonable p ∧
    r.administrativeActionProcedurallyFair p :=
  r.everyoneHasRightToLawfulReasonableAndFairAction p

theorem section33_adversely_affected_rights_require_written_reasons
    {P : Type} (r : Section33JustAdministrativeAction P) (p : P)
    (h : r.rightsAdverselyAffectedByAdministrativeAction p) :
    r.writtenReasonsGiven p :=
  r.adverselyAffectedPersonHasWrittenReasons p h

/-- Section 34: a law-resolvable dispute is decided in a fair public hearing
before a court or, where appropriate, another independent and impartial
tribunal or forum. -/
structure Section34AccessToCourts (Person Dispute Forum : Type) where
  resolvableByApplicationOfLaw : Dispute → Prop
  fairPublicHearingBeforeCourt : Person → Dispute → Prop
  otherForumIsAppropriate : Forum → Prop
  otherForumIndependentAndImpartial : Forum → Prop
  fairPublicHearingBeforeOtherForum : Person → Dispute → Forum → Prop
  everyLawResolvableDisputeHasPermittedHearingRoute : ∀ p d,
    resolvableByApplicationOfLaw d →
    fairPublicHearingBeforeCourt p d ∨
    ∃ f, otherForumIsAppropriate f ∧ otherForumIndependentAndImpartial f ∧
      fairPublicHearingBeforeOtherForum p d f

theorem section34_every_law_resolvable_dispute_has_fair_public_court_hearing
    {P D F : Type} (r : Section34AccessToCourts P D F) (p : P) (d : D)
    (h : r.resolvableByApplicationOfLaw d) :
    r.fairPublicHearingBeforeCourt p d ∨
    ∃ f, r.otherForumIsAppropriate f ∧ r.otherForumIndependentAndImpartial f ∧
      r.fairPublicHearingBeforeOtherForum p d f :=
  r.everyLawResolvableDisputeHasPermittedHearingRoute p d h

/-- Section 35(1): the six rights of everyone arrested for allegedly
committing an offence, with the alternative court-presentation deadline
represented without importing court calendars or procedural rules. -/
structure Section35ArrestedPersonRights (Person Court : Type) where
  arrestedForAllegedOffence : Person → Prop
  remainSilent : Person → Prop
  promptlyInformedOfRightToSilence : Person → Prop
  promptlyInformedOfConsequencesOfSilence : Person → Prop
  notCompelledToMakeUsableConfessionOrAdmission : Person → Prop
  broughtBeforeCourtWithin48HoursOrFirstCourtDayAfterExpiry : Person → Court → Prop
  firstAppearanceChargedOrReasonGivenOrReleased : Person → Court → Prop
  interestsOfJusticePermitRelease : Person → Prop
  releasedSubjectToReasonableConditions : Person → Prop
  releaseWhenInterestsOfJusticePermit : ∀ p,
    arrestedForAllegedOffence p → interestsOfJusticePermitRelease p →
      releasedSubjectToReasonableConditions p
  everyArrestedPersonHasAllSixRights : ∀ p,
    arrestedForAllegedOffence p →
    remainSilent p ∧ promptlyInformedOfRightToSilence p ∧
    promptlyInformedOfConsequencesOfSilence p ∧
    notCompelledToMakeUsableConfessionOrAdmission p ∧
    (∃ c, broughtBeforeCourtWithin48HoursOrFirstCourtDayAfterExpiry p c) ∧
    (∃ c, firstAppearanceChargedOrReasonGivenOrReleased p c) ∧
    (interestsOfJusticePermitRelease p → releasedSubjectToReasonableConditions p)

theorem section35_1_every_arrested_person_has_six_right_groups
    {P C : Type} (r : Section35ArrestedPersonRights P C) (p : P)
    (h : r.arrestedForAllegedOffence p) :
    r.remainSilent p ∧ r.promptlyInformedOfRightToSilence p ∧
    r.promptlyInformedOfConsequencesOfSilence p ∧
    r.notCompelledToMakeUsableConfessionOrAdmission p ∧
    (∃ c, r.broughtBeforeCourtWithin48HoursOrFirstCourtDayAfterExpiry p c) ∧
    (∃ c, r.firstAppearanceChargedOrReasonGivenOrReleased p c) ∧
    (r.interestsOfJusticePermitRelease p → r.releasedSubjectToReasonableConditions p) :=
  r.everyArrestedPersonHasAllSixRights p h

/-- Section 35(2): the rights of every detained person, including a
sentenced prisoner. -/
structure Section35DetainedPersonRights (Person Court Practitioner Visitor : Type) where
  detainedIncludingSentencedPrisoner : Person → Prop
  promptlyInformedOfReasonForDetention : Person → Prop
  mayChooseAndConsultLegalPractitioner : Person → Practitioner → Prop
  promptlyInformedOfLegalConsultationRight : Person → Prop
  stateAssignsPractitionerIfSubstantialInjusticeOtherwise : Person → Practitioner → Prop
  promptlyInformedOfAssignedPractitionerRight : Person → Prop
  substantialInjusticeWouldOtherwiseResult : Person → Prop
  assignmentIsAvailableWhenSubstantialInjusticeWouldOtherwiseResult :
    ∀ p, detainedIncludingSentencedPrisoner p →
      substantialInjusticeWouldOtherwiseResult p →
      ∃ practitioner, stateAssignsPractitionerIfSubstantialInjusticeOtherwise p practitioner
  mayChallengeLawfulnessInPersonBeforeCourt : Person → Court → Prop
  releaseRequiredForUnlawfulDetention : Person → Prop
  detentionConditionsConsistentWithHumanDignity : Person → Prop
  adequateExerciseAtStateExpense : Person → Prop
  adequateAccommodationAtStateExpense : Person → Prop
  adequateNutritionAtStateExpense : Person → Prop
  readingMaterialAtStateExpense : Person → Prop
  medicalTreatmentAtStateExpense : Person → Prop
  mayCommunicateWithAndBeVisitedBy : Person → Visitor → Prop
  spouseOrPartner : Person → Prop
  nextOfKin : Person → Prop
  chosenReligiousCounsellor : Person → Prop
  chosenMedicalPractitioner : Person → Prop
  unlawfulDetention : Person → Prop
  everyDetainedPersonMayChallengeInPerson : ∀ p,
    detainedIncludingSentencedPrisoner p →
    ∃ court, mayChallengeLawfulnessInPersonBeforeCourt p court
  unlawfulDetentionRequiresRelease : ∀ p, unlawfulDetention p →
    releaseRequiredForUnlawfulDetention p
  everyDetainedPersonHasCoreRights : ∀ p, detainedIncludingSentencedPrisoner p →
    promptlyInformedOfReasonForDetention p ∧
    (∃ practitioner, mayChooseAndConsultLegalPractitioner p practitioner) ∧
    promptlyInformedOfLegalConsultationRight p ∧
    (substantialInjusticeWouldOtherwiseResult p →
      ∃ practitioner, stateAssignsPractitionerIfSubstantialInjusticeOtherwise p practitioner) ∧
    promptlyInformedOfAssignedPractitionerRight p ∧
    (∃ court, mayChallengeLawfulnessInPersonBeforeCourt p court) ∧
    detentionConditionsConsistentWithHumanDignity p ∧
    adequateExerciseAtStateExpense p ∧ adequateAccommodationAtStateExpense p ∧
    adequateNutritionAtStateExpense p ∧ readingMaterialAtStateExpense p ∧
    medicalTreatmentAtStateExpense p ∧ spouseOrPartner p ∧ nextOfKin p ∧
    chosenReligiousCounsellor p ∧ chosenMedicalPractitioner p

theorem section35_2_every_detained_person_has_core_conditions_and_information
    {P C L V : Type} (r : Section35DetainedPersonRights P C L V) (p : P)
    (h : r.detainedIncludingSentencedPrisoner p) :
    r.promptlyInformedOfReasonForDetention p ∧
    (∃ practitioner, r.mayChooseAndConsultLegalPractitioner p practitioner) ∧
    r.promptlyInformedOfLegalConsultationRight p ∧
    (r.substantialInjusticeWouldOtherwiseResult p →
      ∃ practitioner, r.stateAssignsPractitionerIfSubstantialInjusticeOtherwise p practitioner) ∧
    r.promptlyInformedOfAssignedPractitionerRight p ∧
    (∃ court, r.mayChallengeLawfulnessInPersonBeforeCourt p court) ∧
    r.detentionConditionsConsistentWithHumanDignity p ∧
    r.adequateExerciseAtStateExpense p ∧ r.adequateAccommodationAtStateExpense p ∧
    r.adequateNutritionAtStateExpense p ∧ r.readingMaterialAtStateExpense p ∧
    r.medicalTreatmentAtStateExpense p ∧ r.spouseOrPartner p ∧ r.nextOfKin p ∧
    r.chosenReligiousCounsellor p ∧ r.chosenMedicalPractitioner p :=
  r.everyDetainedPersonHasCoreRights p h

/-- Section 35(3): the fair-trial right and its fourteen express inclusions. -/
structure Section35FairTrialRights (Person Court Practitioner Language : Type) where
  accusedPerson : Person → Prop
  rightToFairTrial : Person → Prop
  informedOfChargeWithSufficientDetail : Person → Prop
  adequateTimeAndFacilitiesForDefence : Person → Prop
  publicTrialBeforeOrdinaryCourt : Person → Prop
  trialWithoutUnreasonableDelay : Person → Prop
  presentAtTrial : Person → Prop
  mayChooseAndBeRepresentedByPractitioner : Person → Practitioner → Prop
  practitionerAssignedIfSubstantialInjusticeOtherwise : Person → Practitioner → Prop
  substantialInjusticeWouldOtherwiseResult : Person → Prop
  promptlyInformedOfPractitionerRight : Person → Prop
  presumedInnocentRemainSilentAndNotTestify : Person → Prop
  mayAdduceAndChallengeEvidence : Person → Prop
  notCompelledToGiveSelfIncriminatingEvidence : Person → Prop
  trialInUnderstoodLanguageOrInterpreted : Person → Language → Prop
  noRetrospectiveOffenceAbsentNationalOrInternationalOffence : Person → Prop
  noSecondTrialAfterAcquittalOrConvictionForSameOffence : Person → Prop
  leastSeverePunishmentIfPrescribedPunishmentChanged : Person → Prop
  appealOrReviewByHigherCourt : Person → Court → Prop
  fairTrialIncludesAllListedRights : ∀ p, accusedPerson p →
    rightToFairTrial p ∧ informedOfChargeWithSufficientDetail p ∧
    adequateTimeAndFacilitiesForDefence p ∧ publicTrialBeforeOrdinaryCourt p ∧
    trialWithoutUnreasonableDelay p ∧ presentAtTrial p ∧
    (∃ practitioner, mayChooseAndBeRepresentedByPractitioner p practitioner) ∧
    (substantialInjusticeWouldOtherwiseResult p →
      ∃ practitioner, practitionerAssignedIfSubstantialInjusticeOtherwise p practitioner) ∧
    promptlyInformedOfPractitionerRight p ∧
    presumedInnocentRemainSilentAndNotTestify p ∧ mayAdduceAndChallengeEvidence p ∧
    notCompelledToGiveSelfIncriminatingEvidence p ∧
    (∃ language, trialInUnderstoodLanguageOrInterpreted p language) ∧
    noRetrospectiveOffenceAbsentNationalOrInternationalOffence p ∧
    noSecondTrialAfterAcquittalOrConvictionForSameOffence p ∧
    leastSeverePunishmentIfPrescribedPunishmentChanged p ∧
    (∃ court, appealOrReviewByHigherCourt p court)

theorem section35_3_every_accused_person_has_fair_trial_core
    {P C L G : Type} (r : Section35FairTrialRights P C L G) (p : P)
    (h : r.accusedPerson p) :
    r.rightToFairTrial p ∧ r.informedOfChargeWithSufficientDetail p ∧
    r.adequateTimeAndFacilitiesForDefence p ∧ r.publicTrialBeforeOrdinaryCourt p ∧
    r.trialWithoutUnreasonableDelay p ∧ r.presentAtTrial p ∧
    (∃ practitioner, r.mayChooseAndBeRepresentedByPractitioner p practitioner) ∧
    (r.substantialInjusticeWouldOtherwiseResult p →
      ∃ practitioner, r.practitionerAssignedIfSubstantialInjusticeOtherwise p practitioner) ∧
    r.promptlyInformedOfPractitionerRight p ∧
    r.presumedInnocentRemainSilentAndNotTestify p ∧
    r.mayAdduceAndChallengeEvidence p ∧
    r.notCompelledToGiveSelfIncriminatingEvidence p ∧
    (∃ language, r.trialInUnderstoodLanguageOrInterpreted p language) ∧
    r.noRetrospectiveOffenceAbsentNationalOrInternationalOffence p ∧
    r.noSecondTrialAfterAcquittalOrConvictionForSameOffence p ∧
    r.leastSeverePunishmentIfPrescribedPunishmentChanged p ∧
    (∃ court, r.appealOrReviewByHigherCourt p court) :=
  r.fairTrialIncludesAllListedRights p h

/-- Section 35(4): information required by section 35 must be given in a
language understood by the recipient. -/
structure Section35InformationLanguage (Person Language : Type) where
  informationRequiredBySection35 : Person → Prop
  understandsLanguage : Person → Language → Prop
  informationGivenInLanguage : Person → Language → Prop
  requiredInformationGivenInUnderstoodLanguage : ∀ p,
    informationRequiredBySection35 p →
    ∃ language, understandsLanguage p language ∧ informationGivenInLanguage p language

/-- Section 35(5): rights-violating evidence is excluded when admission
would make the trial unfair or otherwise harm the administration of justice. -/
structure Section35EvidenceExclusion (Evidence : Type) where
  obtainedInViolationOfBillOfRights : Evidence → Prop
  admissionWouldRenderTrialUnfair : Evidence → Prop
  admissionWouldBeDetrimentalToAdministrationOfJustice : Evidence → Prop
  mustBeExcluded : Evidence → Prop
  exclusionWhenEitherConstitutionalConditionHolds : ∀ e,
    obtainedInViolationOfBillOfRights e →
    (admissionWouldRenderTrialUnfair e ∨
     admissionWouldBeDetrimentalToAdministrationOfJustice e) →
    mustBeExcluded e

theorem section35_5_violative_evidence_is_excluded_when_either_condition_holds
    {E : Type} (r : Section35EvidenceExclusion E) (e : E)
    (hViolation : r.obtainedInViolationOfBillOfRights e)
    (hCondition : r.admissionWouldRenderTrialUnfair e ∨
      r.admissionWouldBeDetrimentalToAdministrationOfJustice e) :
    r.mustBeExcluded e :=
  r.exclusionWhenEitherConstitutionalConditionHolds e hViolation hCondition


/-! ## Section 29: education rights and independent institutions

Section 29(2)'s language-choice model above is retained. This additional
record covers the separate basic/further-education guarantees, independent
institution conditions and the non-preclusion of State subsidies.
-/
structure Section29EducationRights (Person Institution : Type) where
  basicEducationIncludingAdultBasicEducation : Person → Prop
  everyoneHasBasicAndAdultBasicEducationRight : ∀ p, basicEducationIncludingAdultBasicEducation p
  furtherEducation : Person → Prop
  everyoneHasFurtherEducationRight : ∀ p, furtherEducation p
  reasonableMeasuresForFurtherEducation : Prop
  furtherEducationProgressivelyAvailableAndAccessible : Prop
  measuresMakeFurtherEducationProgressivelyAvailableAndAccessible :
    reasonableMeasuresForFurtherEducation →
    furtherEducationProgressivelyAvailableAndAccessible
  mayEstablishIndependentInstitutionAtOwnExpense : Person → Institution → Prop
  mayMaintainIndependentInstitutionAtOwnExpense : Person → Institution → Prop
  rightToEstablishAndMaintainQualifyingInstitution : Person → Institution → Prop
  institutionDoesNotDiscriminateOnRace : Institution → Prop
  institutionRegisteredWithState : Institution → Prop
  institutionStandardsNotInferiorToComparablePublicInstitution : Institution → Prop
  independentInstitutionMeetsThreeConditions : ∀ p i,
    mayEstablishIndependentInstitutionAtOwnExpense p i →
    mayMaintainIndependentInstitutionAtOwnExpense p i →
    institutionDoesNotDiscriminateOnRace i ∧ institutionRegisteredWithState i ∧
    institutionStandardsNotInferiorToComparablePublicInstitution i
  qualifyingInstitutionCarriesEstablishAndMaintainRight : ∀ p i,
    institutionDoesNotDiscriminateOnRace i →
    institutionRegisteredWithState i →
    institutionStandardsNotInferiorToComparablePublicInstitution i →
    rightToEstablishAndMaintainQualifyingInstitution p i
  StateSubsidyForIndependentInstitutionNotPrecluded : Institution → Prop

theorem section29_1_everyone_has_basic_and_adult_basic_education
    {P I : Type} (r : Section29EducationRights P I) (p : P) :
    r.basicEducationIncludingAdultBasicEducation p :=
  r.everyoneHasBasicAndAdultBasicEducationRight p

theorem section29_1_further_education_is_progressively_available_and_accessible
    {P I : Type} (r : Section29EducationRights P I)
    (h : r.reasonableMeasuresForFurtherEducation) :
    r.furtherEducationProgressivelyAvailableAndAccessible :=
  r.measuresMakeFurtherEducationProgressivelyAvailableAndAccessible h

theorem section29_3_independent_institutions_have_three_source_conditions
    {P I : Type} (r : Section29EducationRights P I) (p : P) (i : I)
    (hEstablish : r.mayEstablishIndependentInstitutionAtOwnExpense p i)
    (hMaintain : r.mayMaintainIndependentInstitutionAtOwnExpense p i) :
    r.institutionDoesNotDiscriminateOnRace i ∧
    r.institutionRegisteredWithState i ∧
    r.institutionStandardsNotInferiorToComparablePublicInstitution i :=
  r.independentInstitutionMeetsThreeConditions p i hEstablish hMaintain

/-- Section 25(8)–(9): a reform measure is not impeded by section 25, but
any departure from section 25 must follow section 36(1); Parliament has a
separate mandatory enactment duty for subsection (6). -/
structure Section25ReformEnactment where
  stateTakesLandWaterAndRelatedReformMeasures : Prop
  measuresRedressPastRacialDiscrimination : Prop
  section25DoesNotImpedeSuchReformMeasures : Prop
  departureFromSection25 : Prop
  departureCompliesWithSection36_1 : Prop
  departureRequiresSection36Compliance :
    departureFromSection25 → departureCompliesWithSection36_1
  ParliamentMustEnactSubsection6Legislation : Prop

theorem section25_8_departure_requires_section36_1
    (r : Section25ReformEnactment) (h : r.departureFromSection25) :
    r.departureCompliesWithSection36_1 :=
  r.departureRequiresSection36Compliance h

/-- Section 28(2)–(3): the best-interests rule and the under-eighteen
definition are independent of the subsection (1) catalogue. -/
structure Section28BestInterestsAndDefinition (Person : Type) where
  isChild : Person → Prop
  under18 : Person → Prop
  childMeansPersonUnder18 : ∀ p, isChild p ↔ under18 p
  bestInterestsParamountInEveryMatterConcerningChild : Person → Prop
  everyChildBestInterestsAreParamount : ∀ p, isChild p →
    bestInterestsParamountInEveryMatterConcerningChild p

theorem section28_2_best_interests_are_paramount_for_every_child
    {P : Type} (r : Section28BestInterestsAndDefinition P) (p : P)
    (h : r.isChild p) :
    r.bestInterestsParamountInEveryMatterConcerningChild p :=
  r.everyChildBestInterestsAreParamount p h

theorem section28_3_child_definition_is_under_eighteen
    {P : Type} (r : Section28BestInterestsAndDefinition P) (p : P) :
    r.isChild p ↔ r.under18 p :=
  r.childMeansPersonUnder18 p


/-! ## Additional direct projections for clauses with multi-part holders -/

theorem section23_every_employers_organisation_has_three_organisational_rights
    {P U O F : Type} (r : Section23LabourRelations P U O F) (o : O)
    (h : r.isEmployersOrganisation o) :
    r.determineOrganisationAdministrationProgrammesActivities o ∧
    r.organiseEmployersOrganisation o ∧
    (∃ f, r.formOrJoinOrganisationFederation o f) :=
  r.everyEmployersOrganisationHasThreeRights o h

theorem section31_every_community_member_has_three_cultural_religious_linguistic_rights
    {P C A : Type} (r : Section31CommunityRights P C A) (p : P) (c : C)
    (h : r.belongsToCommunity p c) :
    r.enjoyCultureWithCommunity p c ∧
    r.practiseReligionWithCommunity p c ∧
    r.useLanguageWithCommunity p c :=
  r.everyCommunityMemberHasCulturalReligiousLinguisticRights p c h

theorem section31_every_community_member_may_form_join_or_maintain_association
    {P C A : Type} (r : Section31CommunityRights P C A) (p : P) (c : C)
    (a : A) (h : r.belongsToCommunity p c) :
    r.formJoinMaintainCommunityAssociation p c a :=
  r.everyCommunityMemberMayAssociate p c a h

theorem section31_every_community_member_may_form_join_or_maintain_other_civil_society_organ
    {P C A : Type} (r : Section31CommunityRights P C A) (p : P) (c : C)
    (a : A) (h : r.belongsToCommunity p c) :
    r.formJoinMaintainOtherCivilSocietyOrgan p c a :=
  r.everyCommunityMemberMayFormJoinMaintainOtherCivilSocietyOrgan p c a h

theorem section31_no_exercise_inconsistent_with_bill_of_rights
    {P C A : Type} (r : Section31CommunityRights P C A) (p : P) :
    ¬ r.exerciseInconsistentWithBillOfRights p :=
  r.noInconsistentExercise p

theorem section35_4_information_is_given_in_a_language_understood
    {P L : Type} (r : Section35InformationLanguage P L) (p : P)
    (h : r.informationRequiredBySection35 p) :
    ∃ language, r.understandsLanguage p language ∧
      r.informationGivenInLanguage p language :=
  r.requiredInformationGivenInUnderstoodLanguage p h


theorem section23_every_trade_union_has_three_rights
    {P U O F : Type} (r : Section23LabourRelations P U O F) (u : U)
    (h : r.isTradeUnion u) :
    r.determineUnionAdministrationProgrammesActivities u ∧ r.organiseUnion u ∧
    (∃ f, r.formOrJoinFederation u f) :=
  r.everyTradeUnionHasThreeRights u h

theorem section35_1_f_release_when_interests_of_justice_permit
    {P C : Type} (r : Section35ArrestedPersonRights P C) (p : P)
    (hArrested : r.arrestedForAllegedOffence p)
    (hInterests : r.interestsOfJusticePermitRelease p) :
    r.releasedSubjectToReasonableConditions p :=
  r.releaseWhenInterestsOfJusticePermit p hArrested hInterests

theorem section35_2_d_unlawful_detention_requires_release
    {P C L V : Type} (r : Section35DetainedPersonRights P C L V) (p : P)
    (hUnlawful : r.unlawfulDetention p) :
    r.releaseRequiredForUnlawfulDetention p :=
  r.unlawfulDetentionRequiresRelease p hUnlawful


theorem section19_every_citizen_may_participate_in_party_activities
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (hCitizen : r.isCitizen person) :
    r.politicalChoice person .participateInPoliticalPartyActivities :=
  r.citizenHasEveryPoliticalChoice person hCitizen .participateInPoliticalPartyActivities

theorem section19_every_citizen_may_recruit_party_members
    {Person LegislativeBody : Type}
    (r : Section19PoliticalRights Person LegislativeBody)
    (person : Person) (hCitizen : r.isCitizen person) :
    r.politicalChoice person .recruitMembersForPoliticalParty :=
  r.citizenHasEveryPoliticalChoice person hCitizen .recruitMembersForPoliticalParty
