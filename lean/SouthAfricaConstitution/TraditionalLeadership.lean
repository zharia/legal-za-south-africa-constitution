import Lean

/-!
# Chapter 12: Traditional Leaders

The module records constitutional recognition of traditional leadership and
customary law, and the permissive legislative powers concerning local roles
and houses/councils of traditional leaders.
-/

namespace SouthAfricaConstitution.TraditionalLeadership

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:LegalNorm` and `ZA-CONST:Competence`. -/
structure TraditionalLeadershipRecognition where
  institutionStatusAndRoleRecognisedAccordingToCustomaryLaw : Prop
  recognitionSubjectToConstitution : Prop
  traditionalAuthorityObservesSystemOfCustomaryLaw : Prop
  traditionalAuthorityMayFunctionUnderSubsection2 : Prop
  traditionalAuthorityFunctions : Prop
  traditionalAuthoritySubjectToApplicableLegislationAndCustoms : Prop
  applicableLegislationAndCustomsIncludeAmendmentsAndRepeal : Prop

/-- Section 211(1) recognition is distinct from subsection (2)'s
conditional rule: if a traditional authority functions, it does so subject
to applicable legislation and customs, including their amendment or repeal.
The Constitution does not require every recognised authority to function. -/
def TraditionalLeadershipRecognition.compliant
    (r : TraditionalLeadershipRecognition) : Prop :=
  r.institutionStatusAndRoleRecognisedAccordingToCustomaryLaw ∧
  r.recognitionSubjectToConstitution ∧
  (r.traditionalAuthorityMayFunctionUnderSubsection2 →
    r.traditionalAuthorityObservesSystemOfCustomaryLaw ∧
    r.traditionalAuthoritySubjectToApplicableLegislationAndCustoms ∧
    r.applicableLegislationAndCustomsIncludeAmendmentsAndRepeal) ∧
  (r.traditionalAuthorityObservesSystemOfCustomaryLaw ∧
    r.traditionalAuthorityFunctions →
    r.traditionalAuthoritySubjectToApplicableLegislationAndCustoms ∧
    r.applicableLegislationAndCustomsIncludeAmendmentsAndRepeal)

/-- Ontology: `ZA-CONST:LegalNorm`, `ZA-CONST:Procedure` and `ZA-CONST:Interpretation`. Section 211(3): courts apply customary law when applicable, subject to
the Constitution and legislation specifically dealing with customary law. -/
structure CustomaryLawApplication where
  customaryLawApplicable : Prop
  courtAppliesCustomaryLaw : Prop
  consistentWithConstitution : Prop
  compliesWithLegislationSpecificallyDealingWithCustomaryLaw : Prop

def CustomaryLawApplication.compliant
    (a : CustomaryLawApplication) : Prop :=
  a.customaryLawApplicable →
    a.courtAppliesCustomaryLaw ∧
    a.consistentWithConstitution ∧
    a.compliesWithLegislationSpecificallyDealingWithCustomaryLaw

/-- Ontology: `ZA-CONST:Institution` and `ZA-CONST:Competence`. -/
structure TraditionalLeadershipLocalRole where
  nationalLegislationMayProvideLocalInstitutionalRole : Prop
  nationalLegislationActuallyProvidesLocalInstitutionalRole : Prop
  concernsMattersAffectingLocalCommunities : Prop

/-- Section 212(1) is permissive: the Constitution does not require national
legislation to create a local traditional-leadership role. If legislation
does provide one, it must concern matters affecting local communities. -/
def TraditionalLeadershipLocalRole.authorised
    (r : TraditionalLeadershipLocalRole) : Prop :=
  r.nationalLegislationActuallyProvidesLocalInstitutionalRole →
    r.nationalLegislationMayProvideLocalInstitutionalRole ∧
    r.concernsMattersAffectingLocalCommunities

structure TraditionalLeadershipRepresentativeBodies where
  nationalOrProvincialLegislationMayEstablishHouses : Prop
  nationalLegislationMayEstablishCouncil : Prop


inductive TraditionalLeadershipBodyKind where
  | houseOfTraditionalLeaders
  | councilOfTraditionalLeaders
  deriving DecidableEq, Repr

inductive TraditionalLeadershipLegislativeAuthority where
  | nationalOrProvincialLegislation
  | nationalLegislationOnly
  deriving DecidableEq, Repr

structure TraditionalLeadershipBodyEstablishment where
  body : TraditionalLeadershipBodyKind
  authority : TraditionalLeadershipLegislativeAuthority
  dealsWithInstitutionOfTraditionalLeadership : Prop
  dealsWithRoleOfTraditionalLeaders : Prop
  dealsWithCustomaryLaw : Prop
  dealsWithCommunityCustoms : Prop

def TraditionalLeadershipBodyEstablishment.valid
    (b : TraditionalLeadershipBodyEstablishment) : Prop :=
  (b.body = .houseOfTraditionalLeaders →
    b.authority = .nationalOrProvincialLegislation) ∧
  (b.body = .councilOfTraditionalLeaders →
    b.authority = .nationalLegislationOnly) ∧
  (b.dealsWithInstitutionOfTraditionalLeadership ∨
    b.dealsWithRoleOfTraditionalLeaders ∨
    b.dealsWithCustomaryLaw ∨
    b.dealsWithCommunityCustoms)


/-! ## Clause-level proof anchors: Sections 211–212 -/

/-- Section 211(1): the institution, status and role of traditional
leadership are recognised according to customary law, subject to the
Constitution. -/
theorem section211_traditional_leadership_recognition
    (r : TraditionalLeadershipRecognition) (h : r.compliant) :
    r.institutionStatusAndRoleRecognisedAccordingToCustomaryLaw ∧
    r.recognitionSubjectToConstitution ∧
    (r.traditionalAuthorityMayFunctionUnderSubsection2 →
      r.traditionalAuthorityObservesSystemOfCustomaryLaw ∧
      r.traditionalAuthoritySubjectToApplicableLegislationAndCustoms ∧
      r.applicableLegislationAndCustomsIncludeAmendmentsAndRepeal) ∧
    (r.traditionalAuthorityObservesSystemOfCustomaryLaw ∧
      r.traditionalAuthorityFunctions →
      r.traditionalAuthoritySubjectToApplicableLegislationAndCustoms ∧
      r.applicableLegislationAndCustomsIncludeAmendmentsAndRepeal) := h

/-- Section 211(2): applicable legislation and customs include amendments
and repeals; the source's express temporal qualification is retained. -/
theorem section211_customary_authority_temporal_scope
    (r : TraditionalLeadershipRecognition) (h : r.compliant)
    (hObserves : r.traditionalAuthorityObservesSystemOfCustomaryLaw)
    (hFunctions : r.traditionalAuthorityFunctions) :
    r.traditionalAuthoritySubjectToApplicableLegislationAndCustoms ∧
    r.applicableLegislationAndCustomsIncludeAmendmentsAndRepeal :=
  h.2.2.2 ⟨hObserves, hFunctions⟩

/-- Recognition does not compel a traditional authority to function.
Where it does not function, subsection (2)'s operating condition is not
triggered. -/
def section211_recognised_authority_not_currently_functioning :
    TraditionalLeadershipRecognition where
  institutionStatusAndRoleRecognisedAccordingToCustomaryLaw := True
  recognitionSubjectToConstitution := True
  traditionalAuthorityObservesSystemOfCustomaryLaw := True
  traditionalAuthorityMayFunctionUnderSubsection2 := False
  traditionalAuthorityFunctions := False
  traditionalAuthoritySubjectToApplicableLegislationAndCustoms := False
  applicableLegislationAndCustomsIncludeAmendmentsAndRepeal := False

theorem section211_functioning_rule_is_conditional :
    section211_recognised_authority_not_currently_functioning.compliant ∧
    ¬ section211_recognised_authority_not_currently_functioning.traditionalAuthorityFunctions := by
  simp [TraditionalLeadershipRecognition.compliant,
    section211_recognised_authority_not_currently_functioning]

/-- Section 211(2)'s operating condition is specific to an authority
observing a system of customary law. -/
def section211_nonobserving_authority_operates_outside_211_2_condition :
    TraditionalLeadershipRecognition where
  institutionStatusAndRoleRecognisedAccordingToCustomaryLaw := True
  recognitionSubjectToConstitution := True
  traditionalAuthorityObservesSystemOfCustomaryLaw := False
  traditionalAuthorityMayFunctionUnderSubsection2 := False
  traditionalAuthorityFunctions := True
  traditionalAuthoritySubjectToApplicableLegislationAndCustoms := False
  applicableLegislationAndCustomsIncludeAmendmentsAndRepeal := False

theorem section211_subsection_two_condition_is_observance :
    section211_nonobserving_authority_operates_outside_211_2_condition.compliant ∧
    section211_nonobserving_authority_operates_outside_211_2_condition.traditionalAuthorityFunctions ∧
    ¬ section211_nonobserving_authority_operates_outside_211_2_condition.traditionalAuthorityObservesSystemOfCustomaryLaw := by
  simp [TraditionalLeadershipRecognition.compliant,
    section211_nonobserving_authority_operates_outside_211_2_condition]

/-- Section 211(2) is a permission subject to conditions, not a duty to
operate: an authority may refrain from functioning while the constitutional
permission remains available to an observing authority. -/
def section211_observing_authority_not_required_to_function :
    TraditionalLeadershipRecognition where
  institutionStatusAndRoleRecognisedAccordingToCustomaryLaw := True
  recognitionSubjectToConstitution := True
  traditionalAuthorityObservesSystemOfCustomaryLaw := True
  traditionalAuthorityMayFunctionUnderSubsection2 := True
  traditionalAuthorityFunctions := False
  traditionalAuthoritySubjectToApplicableLegislationAndCustoms := True
  applicableLegislationAndCustomsIncludeAmendmentsAndRepeal := True

theorem section211_permission_does_not_compel_operation :
    section211_observing_authority_not_required_to_function.compliant ∧
    section211_observing_authority_not_required_to_function.traditionalAuthorityMayFunctionUnderSubsection2 ∧
    ¬ section211_observing_authority_not_required_to_function.traditionalAuthorityFunctions := by
  simp [TraditionalLeadershipRecognition.compliant,
    section211_observing_authority_not_required_to_function]

/-- Section 211(3): where customary law is applicable, courts apply it
subject to the Constitution and legislation specifically dealing with it. -/
theorem section211_court_application_of_customary_law
    (a : CustomaryLawApplication) (h : a.compliant) :
    a.customaryLawApplicable →
      a.courtAppliesCustomaryLaw ∧
      a.consistentWithConstitution ∧
      a.compliesWithLegislationSpecificallyDealingWithCustomaryLaw := h

/-- Where customary law is applicable, the court applies it within the
Constitutional and specific-legislation limits. -/
def section211_valid_customary_law_application :
    CustomaryLawApplication where
  customaryLawApplicable := True
  courtAppliesCustomaryLaw := True
  consistentWithConstitution := True
  compliesWithLegislationSpecificallyDealingWithCustomaryLaw := True

theorem section211_applicable_customary_law_is_applied :
    section211_valid_customary_law_application.compliant ∧
    section211_valid_customary_law_application.courtAppliesCustomaryLaw := by
  simp [CustomaryLawApplication.compliant,
    section211_valid_customary_law_application]

/-- Where customary law is not applicable, subsection (3) does not itself
create an obligation to apply it. -/
def section211_customary_law_not_applicable :
    CustomaryLawApplication where
  customaryLawApplicable := False
  courtAppliesCustomaryLaw := False
  consistentWithConstitution := True
  compliesWithLegislationSpecificallyDealingWithCustomaryLaw := True

theorem section211_application_duty_has_applicability_trigger :
    section211_customary_law_not_applicable.compliant ∧
    ¬ section211_customary_law_not_applicable.courtAppliesCustomaryLaw := by
  simp [CustomaryLawApplication.compliant,
    section211_customary_law_not_applicable]

def section211_invalid_omission_of_applicable_customary_law :
    CustomaryLawApplication where
  customaryLawApplicable := True
  courtAppliesCustomaryLaw := False
  consistentWithConstitution := True
  compliesWithLegislationSpecificallyDealingWithCustomaryLaw := True

theorem section211_court_cannot_omit_applicable_customary_law :
    ¬ section211_invalid_omission_of_applicable_customary_law.compliant := by
  simp [CustomaryLawApplication.compliant,
    section211_invalid_omission_of_applicable_customary_law]

def section211_invalid_unconstitutional_customary_law_application :
    CustomaryLawApplication where
  customaryLawApplicable := True
  courtAppliesCustomaryLaw := True
  consistentWithConstitution := False
  compliesWithLegislationSpecificallyDealingWithCustomaryLaw := True

theorem section211_customary_law_application_is_constitutionally_bounded :
    ¬ section211_invalid_unconstitutional_customary_law_application.compliant := by
  simp [CustomaryLawApplication.compliant,
    section211_invalid_unconstitutional_customary_law_application]

/-- Section 212(1): national legislation may provide a local institutional
role for traditional leadership on matters affecting local communities. -/
theorem section212_local_traditional_leadership_role
    (r : TraditionalLeadershipLocalRole) (h : r.authorised)
    (hProvided : r.nationalLegislationActuallyProvidesLocalInstitutionalRole) :
    r.nationalLegislationMayProvideLocalInstitutionalRole ∧
    r.concernsMattersAffectingLocalCommunities :=
  h hProvided

/-- No local institutional role is constitutionally compulsory under
section 212(1); national legislation may choose not to provide one. -/
def section212_no_local_role_created :
    TraditionalLeadershipLocalRole where
  nationalLegislationMayProvideLocalInstitutionalRole := True
  nationalLegislationActuallyProvidesLocalInstitutionalRole := False
  concernsMattersAffectingLocalCommunities := False

theorem section212_local_role_is_permissive_not_mandatory :
    section212_no_local_role_created.authorised ∧
    ¬ section212_no_local_role_created.nationalLegislationActuallyProvidesLocalInstitutionalRole := by
  simp [TraditionalLeadershipLocalRole.authorised,
    section212_no_local_role_created]

def section212_valid_local_role :
    TraditionalLeadershipLocalRole where
  nationalLegislationMayProvideLocalInstitutionalRole := True
  nationalLegislationActuallyProvidesLocalInstitutionalRole := True
  concernsMattersAffectingLocalCommunities := True

theorem section212_actual_local_role_is_within_permission :
    section212_valid_local_role.authorised ∧
    section212_valid_local_role.nationalLegislationActuallyProvidesLocalInstitutionalRole →
    section212_valid_local_role.concernsMattersAffectingLocalCommunities := by
  simp [TraditionalLeadershipLocalRole.authorised,
    section212_valid_local_role]

def section212_invalid_local_role_outside_community_matters :
    TraditionalLeadershipLocalRole where
  nationalLegislationMayProvideLocalInstitutionalRole := True
  nationalLegislationActuallyProvidesLocalInstitutionalRole := True
  concernsMattersAffectingLocalCommunities := False

theorem section212_actual_local_role_must_affect_local_communities :
    ¬ section212_invalid_local_role_outside_community_matters.authorised := by
  simp [TraditionalLeadershipLocalRole.authorised,
    section212_invalid_local_role_outside_community_matters]

/-- Section 212(2)(a): houses may be established by national or provincial
legislation for the specified traditional-leadership/customary-law matters. -/
theorem section212_house_establishment_authority
    (b : TraditionalLeadershipBodyEstablishment)
    (h : b.valid) (isHouse : b.body = .houseOfTraditionalLeaders) :
    b.authority = .nationalOrProvincialLegislation := h.1 isHouse

/-- Section 212(2)(b): a council of traditional leaders may be established
only by national legislation for the specified subject matters. -/
theorem section212_council_establishment_authority
    (b : TraditionalLeadershipBodyEstablishment)
    (h : b.valid) (isCouncil : b.body = .councilOfTraditionalLeaders) :
    b.authority = .nationalLegislationOnly := h.2.1 isCouncil

/-- Section 212(2): each permitted representative body is directed to
traditional leadership, customary law or the customs of relevant communities. -/
theorem section212_representative_body_subject_matter
    (b : TraditionalLeadershipBodyEstablishment) (h : b.valid) :
    (b.dealsWithInstitutionOfTraditionalLeadership ∨
      b.dealsWithRoleOfTraditionalLeaders ∨
      b.dealsWithCustomaryLaw ∨
      b.dealsWithCommunityCustoms) := h.2.2

def section212_valid_provincial_house :
    TraditionalLeadershipBodyEstablishment where
  body := .houseOfTraditionalLeaders
  authority := .nationalOrProvincialLegislation
  dealsWithInstitutionOfTraditionalLeadership := False
  dealsWithRoleOfTraditionalLeaders := True
  dealsWithCustomaryLaw := False
  dealsWithCommunityCustoms := False

theorem section212_house_may_be_established_by_provincial_law :
    section212_valid_provincial_house.valid := by
  simp [TraditionalLeadershipBodyEstablishment.valid,
    section212_valid_provincial_house]

def section212_valid_national_council :
    TraditionalLeadershipBodyEstablishment where
  body := .councilOfTraditionalLeaders
  authority := .nationalLegislationOnly
  dealsWithInstitutionOfTraditionalLeadership := False
  dealsWithRoleOfTraditionalLeaders := False
  dealsWithCustomaryLaw := True
  dealsWithCommunityCustoms := False

theorem section212_council_may_be_established_by_national_law :
    section212_valid_national_council.valid := by
  simp [TraditionalLeadershipBodyEstablishment.valid,
    section212_valid_national_council]

def section212_invalid_provincial_council :
    TraditionalLeadershipBodyEstablishment where
  body := .councilOfTraditionalLeaders
  authority := .nationalOrProvincialLegislation
  dealsWithInstitutionOfTraditionalLeadership := True
  dealsWithRoleOfTraditionalLeaders := False
  dealsWithCustomaryLaw := False
  dealsWithCommunityCustoms := False

theorem section212_council_cannot_be_established_by_provincial_law_alone :
    ¬ section212_invalid_provincial_council.valid := by
  simp [TraditionalLeadershipBodyEstablishment.valid,
    section212_invalid_provincial_council]

def section212_invalid_house_without_constitutional_subject :
    TraditionalLeadershipBodyEstablishment where
  body := .houseOfTraditionalLeaders
  authority := .nationalOrProvincialLegislation
  dealsWithInstitutionOfTraditionalLeadership := False
  dealsWithRoleOfTraditionalLeaders := False
  dealsWithCustomaryLaw := False
  dealsWithCommunityCustoms := False

theorem section212_body_requires_specified_subject_matter :
    ¬ section212_invalid_house_without_constitutional_subject.valid := by
  simp [TraditionalLeadershipBodyEstablishment.valid,
    section212_invalid_house_without_constitutional_subject]


end SouthAfricaConstitution.TraditionalLeadership
