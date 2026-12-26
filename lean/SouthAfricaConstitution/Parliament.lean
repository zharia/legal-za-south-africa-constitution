import Lean

/-!
# Chapter 4: Parliament

The model separates the two Houses, their constitutional roles, the basic
membership constraints, legislative competence and the four principal Bill
routes. Clause-specific voting and participation rules are recorded without
reducing all legislative procedures to one generic passage rule.
-/

namespace SouthAfricaConstitution.Parliament

/-- Ontology: `ZA-CONST:Institution`; the two Houses of Parliament. -/
inductive House where
  | nationalAssembly
  | nationalCouncilOfProvinces
  deriving DecidableEq, Repr

def houses : List House := [ .nationalAssembly, .nationalCouncilOfProvinces ]

theorem parliament_has_two_houses : houses.length = 2 := by rfl

theorem parliament_every_house_is_listed :
    ∀ house : House, house ∈ houses := by
  intro house
  cases house <;> simp [houses]

theorem parliament_houses_are_distinct :
    houses.Nodup := by decide

/-- Section 42(2): each House participates in the legislative process
in the manner prescribed by the Constitution. -/
structure ParliamentLegislativeParticipation where
  nationalAssemblyParticipatesAsConstitutionProvides : Prop
  nationalCouncilOfProvincesParticipatesAsConstitutionProvides : Prop

def ParliamentLegislativeParticipation.valid
    (p : ParliamentLegislativeParticipation) : Prop :=
  p.nationalAssemblyParticipatesAsConstitutionProvides ∧
  p.nationalCouncilOfProvincesParticipatesAsConstitutionProvides

theorem section42_2_requires_national_assembly_participation
    (p : ParliamentLegislativeParticipation)
    (h : p.valid) :
    p.nationalAssemblyParticipatesAsConstitutionProvides := h.1

theorem section42_2_requires_ncop_participation
    (p : ParliamentLegislativeParticipation)
    (h : p.valid) :
    p.nationalCouncilOfProvincesParticipatesAsConstitutionProvides := h.2

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Power` and `ZA-CONST:Competence`. Section 42(3)–(4): the Houses have distinct representational functions. -/
structure NationalAssemblyMandate where
  elected : Prop
  representsPeople : Prop
  ensuresGovernmentByPeopleUnderConstitution : Prop
  choosesPresident : Prop
  providesNationalPublicForum : Prop
  passesLegislation : Prop
  scrutinisesAndOverseesExecutive : Prop

/-- Section 42(3): election, the two representative purposes and each of the
four expressly listed means are represented as distinct propositions. -/
def NationalAssemblyMandate.valid (m : NationalAssemblyMandate) : Prop :=
  m.elected ∧
  m.representsPeople ∧
  m.ensuresGovernmentByPeopleUnderConstitution ∧
  m.choosesPresident ∧
  m.providesNationalPublicForum ∧
  m.passesLegislation ∧
  m.scrutinisesAndOverseesExecutive

theorem section42_3_is_elected
    (m : NationalAssemblyMandate) (h : m.valid) : m.elected := h.1

theorem section42_3_represents_people
    (m : NationalAssemblyMandate) (h : m.valid) :
    m.representsPeople := h.2.1

theorem section42_3_ensures_government_by_people
    (m : NationalAssemblyMandate) (h : m.valid) :
    m.ensuresGovernmentByPeopleUnderConstitution := h.2.2.1

theorem section42_3_chooses_president
    (m : NationalAssemblyMandate) (h : m.valid) :
    m.choosesPresident := h.2.2.2.1

theorem section42_3_provides_national_public_forum
    (m : NationalAssemblyMandate) (h : m.valid) :
    m.providesNationalPublicForum := h.2.2.2.2.1

theorem section42_3_passes_legislation
    (m : NationalAssemblyMandate) (h : m.valid) :
    m.passesLegislation := h.2.2.2.2.2.1

theorem section42_3_scrutinises_and_oversees_executive
    (m : NationalAssemblyMandate) (h : m.valid) :
    m.scrutinisesAndOverseesExecutive := h.2.2.2.2.2.2

/-- Ontology: `ZA-CONST:Institution`, `ZA-CONST:Power` and `ZA-CONST:Competence`.
Section 42(4) uses "mainly" to qualify the two listed means. Keep that
textual qualifier explicit rather than treating the list as exhaustive. -/
inductive NCOPMandateMeansQualifier where
  | mainly
  deriving DecidableEq, Repr

structure NCOPMandate where
  representsProvinces : Prop
  provincialInterestsTakenIntoAccountNationally : Prop
  participatesInNationalLegislativeProcess : Prop
  providesForumOnProvincialIssues : Prop
  listedMeansQualifier : NCOPMandateMeansQualifier

/-- The four express propositions and the non-exhaustive "mainly" qualifier
from section 42(4), kept as distinct components. -/
def NCOPMandate.valid (m : NCOPMandate) : Prop :=
  m.representsProvinces ∧
  m.provincialInterestsTakenIntoAccountNationally ∧
  m.participatesInNationalLegislativeProcess ∧
  m.providesForumOnProvincialIssues ∧
  m.listedMeansQualifier = .mainly

theorem section42_4_represents_provinces
    (m : NCOPMandate) (h : m.valid) :
    m.representsProvinces := h.1

theorem section42_4_provincial_interests_taken_into_account_nationally
    (m : NCOPMandate) (h : m.valid) :
    m.provincialInterestsTakenIntoAccountNationally := h.2.1

theorem section42_4_participates_in_national_legislative_process
    (m : NCOPMandate) (h : m.valid) :
    m.participatesInNationalLegislativeProcess := h.2.2.1

theorem section42_4_provides_forum_on_provincial_issues
    (m : NCOPMandate) (h : m.valid) :
    m.providesForumOnProvincialIssues := h.2.2.2.1

theorem section42_4_listed_means_are_qualified_mainly
    (m : NCOPMandate) (h : m.valid) :
    m.listedMeansQualifier = .mainly := h.2.2.2.2

/-- Ontology: `ZA-CONST:Competence` and `ZA-CONST:Institution`. Section 43: legislative authority is distributed across three spheres. -/
inductive LegislativeSphere where
  | national
  | provincial
  | local
  deriving DecidableEq, Repr

inductive LegislativeInstitution where
  | parliament
  | provincialLegislatures
  | municipalCouncils
  deriving DecidableEq, Repr

def legislativeAuthorityAllocation :
    List (LegislativeSphere × LegislativeInstitution) :=
  [ (.national, .parliament)
  , (.provincial, .provincialLegislatures)
  , (.local, .municipalCouncils) ]

theorem legislative_authority_has_three_spheres :
    legislativeAuthorityAllocation.length = 3 := by rfl

theorem section43_every_sphere_has_its_constitutional_institution :
    ∀ sphere : LegislativeSphere,
      ∃ institution : LegislativeInstitution,
        (sphere, institution) ∈ legislativeAuthorityAllocation := by
  intro sphere
  cases sphere <;> simp [legislativeAuthorityAllocation]

theorem section43_every_legislative_institution_is_allocated :
    ∀ institution : LegislativeInstitution,
      ∃ sphere : LegislativeSphere,
        (sphere, institution) ∈ legislativeAuthorityAllocation := by
  intro institution
  cases institution <;> simp [legislativeAuthorityAllocation]

theorem section43_allocation_pairs_are_duplicate_free :
    legislativeAuthorityAllocation.Nodup := by
  decide

theorem section43_each_sphere_has_exactly_one_legislative_institution :
    ∀ sphere : LegislativeSphere,
      ∃ institution : LegislativeInstitution,
        (sphere, institution) ∈ legislativeAuthorityAllocation ∧
        ∀ other, (sphere, other) ∈ legislativeAuthorityAllocation →
          other = institution := by
  intro sphere
  cases sphere <;> simp [legislativeAuthorityAllocation]

theorem section43_each_institution_is_vested_in_exactly_one_sphere :
    ∀ institution : LegislativeInstitution,
      ∃ sphere : LegislativeSphere,
        (sphere, institution) ∈ legislativeAuthorityAllocation ∧
        ∀ other, (other, institution) ∈ legislativeAuthorityAllocation →
          other = sphere := by
  intro institution
  cases institution <;> simp [legislativeAuthorityAllocation]

/-- Section 43(1)(a)–(c): each sphere's legislative authority is expressly
cross-referenced to its operative competence provision. -/
inductive LegislativeCompetenceReference where
  | section44
  | section104
  | section156
  deriving DecidableEq, Repr

def legislativeAuthorityCrossReferences :
    List (LegislativeSphere × LegislativeCompetenceReference) :=
  [ (.national, .section44)
  , (.provincial, .section104)
  , (.local, .section156) ]

theorem section43_cross_reference_catalogue_has_three_entries :
    legislativeAuthorityCrossReferences.length = 3 := by rfl

theorem section43_national_authority_cross_reference_section44 :
    (LegislativeSphere.national, LegislativeCompetenceReference.section44) ∈
      legislativeAuthorityCrossReferences := by decide

theorem section43_provincial_authority_cross_reference_section104 :
    (LegislativeSphere.provincial, LegislativeCompetenceReference.section104) ∈
      legislativeAuthorityCrossReferences := by decide

theorem section43_local_authority_cross_reference_section156 :
    (LegislativeSphere.local, LegislativeCompetenceReference.section156) ∈
      legislativeAuthorityCrossReferences := by decide

theorem section43_cross_reference_pairs_are_duplicate_free :
    legislativeAuthorityCrossReferences.Nodup := by decide

/-- LEGACY aggregate retained for compatibility only. The operative
Section 46 mapping is split between Section46NationalAssemblyComposition
(subsection (1)) and Section46MembershipDeterminationFormula (subsection
(2)); this older aggregate conflates those duties and omits the express
women-and-men wording, so it must not be used for new source mappings. -/
structure NationalAssemblyElection where
  numberOfMembers : Nat
  electoralSystemPrescribedByNationalLegislation : Prop
  basedOnNationalCommonVotersRoll : Prop
  minimumVotingAge : Nat
  generallyProportionalRepresentation : Prop
  statutoryMembershipFormulaProvided : Prop

def NationalAssemblyElection.valid (e : NationalAssemblyElection) : Prop :=
  350 ≤ e.numberOfMembers ∧ e.numberOfMembers ≤ 400 ∧
  e.electoralSystemPrescribedByNationalLegislation ∧
  e.basedOnNationalCommonVotersRoll ∧
  e.minimumVotingAge = 18 ∧
  e.generallyProportionalRepresentation ∧
  e.statutoryMembershipFormulaProvided


/-- Section 46(1): the Assembly's membership range, the elected women and men,
and each express condition imposed on the electoral system are represented
separately. The age condition concerns the minimum voting age, not a minimum
age for Assembly membership. -/
structure Section46NationalAssemblyComposition where
  numberOfMembers : Nat
  womenAndMenElectedAsMembers : Prop
  electoralSystemPrescribedByNationalLegislation : Prop
  basedOnNationalCommonVotersRoll : Prop
  minimumVotingAge : Nat
  generallyProportionalRepresentation : Prop

def Section46NationalAssemblyComposition.valid
    (c : Section46NationalAssemblyComposition) : Prop :=
  350 ≤ c.numberOfMembers ∧ c.numberOfMembers ≤ 400 ∧
  c.womenAndMenElectedAsMembers ∧
  c.electoralSystemPrescribedByNationalLegislation ∧
  c.basedOnNationalCommonVotersRoll ∧
  c.minimumVotingAge = 18 ∧
  c.generallyProportionalRepresentation

theorem section46_1_membership_minimum_is_350
    (c : Section46NationalAssemblyComposition) (h : c.valid) :
    350 ≤ c.numberOfMembers := h.1

theorem section46_1_membership_maximum_is_400
    (c : Section46NationalAssemblyComposition) (h : c.valid) :
    c.numberOfMembers ≤ 400 := h.2.1

theorem section46_1_women_and_men_elected_as_members
    (c : Section46NationalAssemblyComposition) (h : c.valid) :
    c.womenAndMenElectedAsMembers := h.2.2.1

theorem section46_1_electoral_system_prescribed_by_national_legislation
    (c : Section46NationalAssemblyComposition) (h : c.valid) :
    c.electoralSystemPrescribedByNationalLegislation := h.2.2.2.1

theorem section46_1_electoral_system_based_on_national_common_voters_roll
    (c : Section46NationalAssemblyComposition) (h : c.valid) :
    c.basedOnNationalCommonVotersRoll := h.2.2.2.2.1

theorem section46_1_minimum_voting_age_is_18
    (c : Section46NationalAssemblyComposition) (h : c.valid) :
    c.minimumVotingAge = 18 := h.2.2.2.2.2.1

theorem section46_1_electoral_system_generally_proportional
    (c : Section46NationalAssemblyComposition) (h : c.valid) :
    c.generallyProportionalRepresentation := h.2.2.2.2.2.2

/-- Countermodel: 349 members falls below section 46(1)'s minimum. -/
def section46_below_minimum_countermodel :
    Section46NationalAssemblyComposition where
  numberOfMembers := 349
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := True

theorem section46_below_minimum_is_not_valid :
    ¬ section46_below_minimum_countermodel.valid := by
  intro h
  exact (by decide : ¬ 350 ≤ 349) h.1

/-- Countermodel: 401 members exceeds section 46(1)'s maximum. -/
def section46_above_maximum_countermodel :
    Section46NationalAssemblyComposition where
  numberOfMembers := 401
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := True

theorem section46_above_maximum_is_not_valid :
    ¬ section46_above_maximum_countermodel.valid := by
  intro h
  exact (by decide : ¬ 401 ≤ 400) h.2.1

/-- Section 46(2): an Act of Parliament is required to provide a formula for
determining the number of National Assembly members. -/
structure Section46MembershipDeterminationFormula where
  actOfParliamentProvidesFormula : Prop
  formulaDeterminesNumberOfAssemblyMembers : Prop

def Section46MembershipDeterminationFormula.valid
    (f : Section46MembershipDeterminationFormula) : Prop :=
  f.actOfParliamentProvidesFormula ∧
  f.formulaDeterminesNumberOfAssemblyMembers

theorem section46_2_act_must_provide_membership_formula
    (f : Section46MembershipDeterminationFormula) (h : f.valid) :
    f.actOfParliamentProvidesFormula := h.1

theorem section46_2_formula_determines_assembly_size
    (f : Section46MembershipDeterminationFormula) (h : f.valid) :
    f.formulaDeterminesNumberOfAssemblyMembers := h.2

/-- An operational representation of the statutory formula. Its input type
is deliberately abstract: section 46(2) requires an Act to provide a formula,
but this clause does not prescribe the formula's inputs or calculation. -/
structure Section46OperationalMembershipFormula (Input : Type) where
  enactedByActOfParliament : Prop
  determinesMemberCount : Input → Nat

structure Section46FormulaApplication (Input : Type) where
  formula : Section46OperationalMembershipFormula Input
  input : Input
  composition : Section46NationalAssemblyComposition

def Section46FormulaApplication.compliant
    {Input : Type} (application : Section46FormulaApplication Input) : Prop :=
  application.formula.enactedByActOfParliament ∧
  application.formula.determinesMemberCount application.input =
    application.composition.numberOfMembers ∧
  application.composition.valid

theorem section46_2_applied_formula_determines_actual_membership
    {Input : Type} (application : Section46FormulaApplication Input)
    (h : application.compliant) :
    application.formula.determinesMemberCount application.input =
      application.composition.numberOfMembers :=
  h.2.1

theorem section46_2_applied_formula_preserves_constitutional_membership_range
    {Input : Type} (application : Section46FormulaApplication Input)
    (h : application.compliant) :
    350 ≤ application.formula.determinesMemberCount application.input ∧
      application.formula.determinesMemberCount application.input ≤ 400 := by
  rw [h.2.1]
  exact ⟨h.2.2.1, h.2.2.2.1⟩

/-- Countermodel: an Act-provided formula that returns 401 cannot be treated
as a compliant application to a composition of 400 members. -/
def section46_formula_mismatch_countermodel :
    Section46FormulaApplication Unit where
  formula :=
    { enactedByActOfParliament := True
      determinesMemberCount := fun _ => 401 }
  input := ()
  composition :=
    { numberOfMembers := 400
      womenAndMenElectedAsMembers := True
      electoralSystemPrescribedByNationalLegislation := True
      basedOnNationalCommonVotersRoll := True
      minimumVotingAge := 18
      generallyProportionalRepresentation := True }

theorem section46_formula_mismatch_is_not_compliant :
    ¬ section46_formula_mismatch_countermodel.compliant := by
  intro h
  have hMismatch : 401 = 400 := h.2.1
  exact (by decide : ¬ (401 = 400)) hMismatch


/-!
Section 46 clause-level omission and boundary witnesses. The electoral
formula's content remains abstract because subsection (2) assigns its
definition to an Act of Parliament.
-/

/-- Section 46(1) cannot omit the elected women-and-men membership condition. -/
def section46_1_missing_elected_members_countermodel :
    Section46NationalAssemblyComposition where
  numberOfMembers := 350
  womenAndMenElectedAsMembers := False
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := True

theorem section46_1_elected_membership_is_required :
    ¬ section46_1_missing_elected_members_countermodel.valid := by
  intro h
  exact h.2.2.1

/-- The electoral system must be prescribed by national legislation. -/
def section46_1_missing_prescribed_system_countermodel :
    Section46NationalAssemblyComposition where
  numberOfMembers := 350
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := False
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := True

theorem section46_1_prescribed_system_is_required :
    ¬ section46_1_missing_prescribed_system_countermodel.valid := by
  intro h
  exact h.2.2.2.1

/-- The electoral system must be based on the national common voters roll. -/
def section46_1_wrong_voters_roll_countermodel :
    Section46NationalAssemblyComposition where
  numberOfMembers := 350
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := False
  minimumVotingAge := 18
  generallyProportionalRepresentation := True

theorem section46_1_common_voters_roll_is_required :
    ¬ section46_1_wrong_voters_roll_countermodel.valid := by
  intro h
  exact h.2.2.2.2.1

/-- A voting age other than 18 fails the express subsection (1) condition. -/
def section46_1_wrong_voting_age_countermodel :
    Section46NationalAssemblyComposition where
  numberOfMembers := 350
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 17
  generallyProportionalRepresentation := True

theorem section46_1_minimum_voting_age_must_be_18 :
    ¬ section46_1_wrong_voting_age_countermodel.valid := by
  intro h
  exact (by decide : ¬ 17 = 18) h.2.2.2.2.2.1

/-- The electoral system must result, in general, in proportional
representation. -/
def section46_1_nonproportional_system_countermodel :
    Section46NationalAssemblyComposition where
  numberOfMembers := 350
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := False

theorem section46_1_general_proportionality_is_required :
    ¬ section46_1_nonproportional_system_countermodel.valid := by
  intro h
  exact h.2.2.2.2.2.2

/-- The exact lower membership boundary is permitted. -/
def section46_1_minimum_boundary_witness :
    Section46NationalAssemblyComposition where
  numberOfMembers := 350
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := True

theorem section46_1_minimum_boundary_is_valid :
    section46_1_minimum_boundary_witness.valid := by
  simp [Section46NationalAssemblyComposition.valid, section46_1_minimum_boundary_witness]

/-- The exact upper membership boundary is permitted. -/
def section46_1_maximum_boundary_witness :
    Section46NationalAssemblyComposition where
  numberOfMembers := 400
  womenAndMenElectedAsMembers := True
  electoralSystemPrescribedByNationalLegislation := True
  basedOnNationalCommonVotersRoll := True
  minimumVotingAge := 18
  generallyProportionalRepresentation := True

theorem section46_1_maximum_boundary_is_valid :
    section46_1_maximum_boundary_witness.valid := by
  simp [Section46NationalAssemblyComposition.valid, section46_1_maximum_boundary_witness]

/-- An Act of Parliament cannot be omitted from the section 46(2) formula
requirement. -/
def section46_2_no_act_provided_formula_countermodel :
    Section46MembershipDeterminationFormula where
  actOfParliamentProvidesFormula := False
  formulaDeterminesNumberOfAssemblyMembers := True

theorem section46_2_act_provided_formula_is_required :
    ¬ section46_2_no_act_provided_formula_countermodel.valid := by
  intro h
  exact h.1

/-- A statutory formula that does not determine the Assembly's membership
does not satisfy subsection (2). -/
def section46_2_formula_does_not_determine_membership_countermodel :
    Section46MembershipDeterminationFormula where
  actOfParliamentProvidesFormula := True
  formulaDeterminesNumberOfAssemblyMembers := False

theorem section46_2_formula_must_determine_membership :
    ¬ section46_2_formula_does_not_determine_membership_countermodel.valid := by
  intro h
  exact h.2

/-- Integrated section 46 model: subsection (1)'s composition/electoral
conditions and subsection (2)'s statutory-formula duty remain distinct. -/
structure Section46Complete where
  composition : Section46NationalAssemblyComposition
  membershipFormula : Section46MembershipDeterminationFormula

def Section46Complete.valid (c : Section46Complete) : Prop :=
  c.composition.valid ∧ c.membershipFormula.valid

theorem section46_parent_model_preserves_both_subsections
    (c : Section46Complete) (h : c.valid) :
    c.composition.valid ∧ c.membershipFormula.valid := h

/-- Section 60: each province sends ten NCOP delegates, four special and six
permanent. -/
structure ProvincialDelegation where
  totalDelegates : Nat
  specialDelegates : Nat
  permanentDelegates : Nat
  premierOrDesignatedRepresentativeHeadsDelegation : Prop

def ProvincialDelegation.valid (d : ProvincialDelegation) : Prop :=
  d.totalDelegates = 10 ∧ d.specialDelegates = 4 ∧
  d.permanentDelegates = 6 ∧
  d.totalDelegates = d.specialDelegates + d.permanentDelegates ∧
  d.premierOrDesignatedRepresentativeHeadsDelegation


/-- Section 60(2)(a)(i): the first special-delegate place is held by the
Premier, or, if unavailable, by a provincial-legislature member designated
by the Premier generally or for specified NCOP business. -/
structure Section60SpecialPremierDelegate where
  premierAvailable : Prop
  premierServesAsSpecialDelegate : Prop
  premierUnavailable : Prop
  designatedLegislatureMemberServes : Prop
  designationMadeByPremier : Prop
  designationIsGeneralOrForSpecificNCOPBusiness : Prop

def Section60SpecialPremierDelegate.valid
    (d : Section60SpecialPremierDelegate) : Prop :=
  (d.premierUnavailable ↔ ¬ d.premierAvailable) ∧
  (d.premierAvailable → d.premierServesAsSpecialDelegate) ∧
  (d.premierUnavailable →
    d.designatedLegislatureMemberServes ∧
    d.designationMadeByPremier ∧
    d.designationIsGeneralOrForSpecificNCOPBusiness)

theorem section60_available_premier_holds_special_delegate_place
    (d : Section60SpecialPremierDelegate) (h : d.valid)
    (ha : d.premierAvailable) : d.premierServesAsSpecialDelegate :=
  h.2.1 ha

theorem section60_unavailable_premier_requires_designated_legislature_member
    (d : Section60SpecialPremierDelegate) (h : d.valid)
    (hu : d.premierUnavailable) :
    d.designatedLegislatureMemberServes ∧
      d.designationMadeByPremier ∧
      d.designationIsGeneralOrForSpecificNCOPBusiness :=
  h.2.2 hu

/- Section 60(2)–(3): clause-specific composition of one provincial
NCOP delegation. The fallback for the special-delegate place is deliberately
distinct from the fallback for the person who heads the delegation. -/
/-- The nine constitutionally recognised provinces, used as an
exhaustive index rather than relying on a list whose length alone could
contain duplicate provinces. -/
inductive Section60Province where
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

def section60Provinces : List Section60Province :=
  [ .easternCape, .freeState, .gauteng, .kwaZuluNatal, .limpopo,
    .mpumalanga, .northernCape, .northWest, .westernCape ]

theorem section60_province_catalogue_has_nine :
    section60Provinces.length = 9 := by
  decide

theorem section60_province_catalogue_has_no_duplicates :
    section60Provinces.Nodup := by
  decide

theorem section60_every_constitutional_province_is_indexed
    (province : Section60Province) :
    province ∈ section60Provinces := by
  cases province <;> simp [section60Provinces]

/-- Section 60(2)–(3): one provincial delegation, with distinct rules for
the special-delegate place and for the delegation head. -/
structure Section60ProvincialDelegation where
  province : Section60Province
  totalDelegates : Nat
  specialDelegates : Nat
  permanentDelegates : Nat
  otherSpecialDelegates : Nat
  premierSpecialDelegate : Section60SpecialPremierDelegate
  sixPermanentDelegatesAppointedUnderSection61_2 : Prop
  premierHeadsDelegationWhenAvailable : Prop
  premierAvailable : Prop
  premierUnavailable : Prop
  designatedDelegationMemberHeadsDelegation : Prop
  headDesignationMadeByPremier : Prop

def Section60ProvincialDelegation.valid
    (d : Section60ProvincialDelegation) : Prop :=
  d.totalDelegates = 10 ∧
  d.specialDelegates = 4 ∧
  d.permanentDelegates = 6 ∧
  d.otherSpecialDelegates = 3 ∧
  d.totalDelegates = d.specialDelegates + d.permanentDelegates ∧
  d.premierSpecialDelegate.valid ∧
  d.sixPermanentDelegatesAppointedUnderSection61_2 ∧
  (d.premierUnavailable ↔ ¬ d.premierAvailable) ∧
  (d.premierAvailable → d.premierHeadsDelegationWhenAvailable) ∧
  (d.premierUnavailable →
    d.designatedDelegationMemberHeadsDelegation ∧
    d.headDesignationMadeByPremier)

theorem section60_one_provincial_delegation_has_ten_delegates
    (d : Section60ProvincialDelegation)
    (h : d.valid) : d.totalDelegates = 10 := h.1

theorem section60_four_special_delegates
    (d : Section60ProvincialDelegation)
    (h : d.valid) : d.specialDelegates = 4 := h.2.1

theorem section60_six_permanent_delegates
    (d : Section60ProvincialDelegation)
    (h : d.valid) : d.permanentDelegates = 6 := h.2.2.1

theorem section60_three_other_special_delegates
    (d : Section60ProvincialDelegation)
    (h : d.valid) : d.otherSpecialDelegates = 3 := h.2.2.2.1

theorem section60_permanent_delegates_follow_section61_2
    (d : Section60ProvincialDelegation)
    (h : d.valid) :
    d.sixPermanentDelegatesAppointedUnderSection61_2 :=
  h.2.2.2.2.2.2.1

theorem section60_premier_heads_delegation_when_available
    (d : Section60ProvincialDelegation) (h : d.valid)
    (ha : d.premierAvailable) :
    d.premierHeadsDelegationWhenAvailable := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hh, _⟩
  exact hh ha

theorem section60_unavailable_premier_requires_designated_head
    (d : Section60ProvincialDelegation) (h : d.valid)
    (hu : d.premierUnavailable) :
    d.designatedDelegationMemberHeadsDelegation ∧
      d.headDesignationMadeByPremier := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hh⟩
  exact hh hu

/-- Section 60(1): the NCOP has exactly one ten-member delegation
for each province. A total list length of nine alone would not rule out
duplicate provinces or a missing province, so the model is indexed by the
closed constitutional province type. -/
structure Section60NCOPComposition where
  provincialDelegationFor : Section60Province → Section60ProvincialDelegation

def Section60NCOPComposition.valid
    (c : Section60NCOPComposition) : Prop :=
  ∀ province,
    (c.provincialDelegationFor province).province = province ∧
      (c.provincialDelegationFor province).valid

theorem section60_ncop_has_nine_provincial_delegations
    (c : Section60NCOPComposition)
    (h : c.valid) :
    ∀ province, (c.provincialDelegationFor province).province = province :=
  fun province => (h province).1

/-- Countermodel: assigning the same Eastern Cape delegation to every
province leaves eight provinces without their own delegation. -/
def section60_duplicate_province_assignment_countermodel :
    Section60NCOPComposition where
  provincialDelegationFor := fun _ =>
    { province := .easternCape
      totalDelegates := 10
      specialDelegates := 4
      permanentDelegates := 6
      otherSpecialDelegates := 3
      premierSpecialDelegate :=
        { premierAvailable := True
          premierServesAsSpecialDelegate := True
          premierUnavailable := False
          designatedLegislatureMemberServes := False
          designationMadeByPremier := False
          designationIsGeneralOrForSpecificNCOPBusiness := False }
      sixPermanentDelegatesAppointedUnderSection61_2 := True
      premierHeadsDelegationWhenAvailable := True
      premierAvailable := True
      premierUnavailable := False
      designatedDelegationMemberHeadsDelegation := False
      headDesignationMadeByPremier := False }

theorem section60_duplicate_province_assignment_is_invalid :
    ¬ section60_duplicate_province_assignment_countermodel.valid := by
  intro h
  have hFreeState := (h .freeState).1
  cases hFreeState

/-- A source-bounded positive instance for every province: one Premier
special delegate, three other special delegates, six permanent delegates,
and the Premier heading the delegation. -/
def section60_provincial_delegation_witness
    (province : Section60Province) : Section60ProvincialDelegation where
  province := province
  totalDelegates := 10
  specialDelegates := 4
  permanentDelegates := 6
  otherSpecialDelegates := 3
  premierSpecialDelegate :=
    { premierAvailable := True
      premierServesAsSpecialDelegate := True
      premierUnavailable := False
      designatedLegislatureMemberServes := False
      designationMadeByPremier := False
      designationIsGeneralOrForSpecificNCOPBusiness := False }
  sixPermanentDelegatesAppointedUnderSection61_2 := True
  premierHeadsDelegationWhenAvailable := True
  premierAvailable := True
  premierUnavailable := False
  designatedDelegationMemberHeadsDelegation := False
  headDesignationMadeByPremier := False

theorem section60_provincial_delegation_witness_is_valid
    (province : Section60Province) :
    (section60_provincial_delegation_witness province).valid := by
  simp [Section60ProvincialDelegation.valid,
    Section60SpecialPremierDelegate.valid,
    section60_provincial_delegation_witness]

/-- Positive model of the full NCOP composition: a distinct, compliant
ten-member delegation is assigned to each of the nine provinces. -/
def section60_ncop_composition_witness : Section60NCOPComposition where
  provincialDelegationFor := section60_provincial_delegation_witness

theorem section60_ncop_composition_witness_is_valid :
    section60_ncop_composition_witness.valid := by
  intro province
  constructor
  · rfl
  · exact section60_provincial_delegation_witness_is_valid province

/-- Positive fallback witness: when the Premier is unavailable, the
Premier-designated provincial-legislature member fills the special place
and heads the delegation. -/
def section60_unavailable_premier_delegation_witness :
    Section60ProvincialDelegation where
  province := .gauteng
  totalDelegates := 10
  specialDelegates := 4
  permanentDelegates := 6
  otherSpecialDelegates := 3
  premierSpecialDelegate :=
    { premierAvailable := False
      premierServesAsSpecialDelegate := False
      premierUnavailable := True
      designatedLegislatureMemberServes := True
      designationMadeByPremier := True
      designationIsGeneralOrForSpecificNCOPBusiness := True }
  sixPermanentDelegatesAppointedUnderSection61_2 := True
  premierHeadsDelegationWhenAvailable := False
  premierAvailable := False
  premierUnavailable := True
  designatedDelegationMemberHeadsDelegation := True
  headDesignationMadeByPremier := True

theorem section60_unavailable_premier_delegation_witness_is_valid :
    section60_unavailable_premier_delegation_witness.valid := by
  simp [Section60ProvincialDelegation.valid,
    Section60SpecialPremierDelegate.valid,
    section60_unavailable_premier_delegation_witness]


/-- Section 61(1): parties represented in a provincial legislature have an
entitlement to delegates in that province's NCOP delegation, with the
allocation governed by Schedule 3 Part B. The schedule formula is an explicit
external dependency here; this predicate does not calculate its result. -/
structure Section61PartyDelegateEntitlement where
  partyRepresentedInProvincialLegislature : Prop
  entitlementDeterminedBySchedule3PartB : Prop

def Section61PartyDelegateEntitlement.valid
    (e : Section61PartyDelegateEntitlement) : Prop :=
  e.partyRepresentedInProvincialLegislature →
    e.entitlementDeterminedBySchedule3PartB

/-- Section 61(2)(a): after the provincial election result is declared, the
provincial legislature has 30 days to determine the permanent/special split
under national legislation and appoint permanent delegates in accordance
with party nominations. Paragraph (b) is omitted in the pinned source and is
not reconstructed by this model. -/
structure Section61PostElectionAllocation where
  electionResultDeclared : Prop
  legislatureDeterminesAllocation : Prop
  daysAfterElectionResultDeclared : Nat
  determinationInAccordanceWithNationalLegislation : Prop
  permanentDelegateAppointmentsMade : Prop
  appointmentsFollowPartyNominations : Prop

def Section61PostElectionAllocation.valid
    (a : Section61PostElectionAllocation) : Prop :=
  a.electionResultDeclared →
    a.legislatureDeterminesAllocation ∧
    a.daysAfterElectionResultDeclared ≤ 30 ∧
    a.determinationInAccordanceWithNationalLegislation ∧
    a.permanentDelegateAppointmentsMade ∧
    a.appointmentsFollowPartyNominations

/-- Section 61(2)(a)(i): the allocation decision determines, for each party,
the number of permanent and special delegates under national legislation. -/
structure Section61PartyDelegateSplit where
  nationalLegislationGovernsSplit : Prop
  permanentDelegateNumberDetermined : Prop
  specialDelegateNumberDetermined : Prop

def Section61PartyDelegateSplit.valid
    (s : Section61PartyDelegateSplit) : Prop :=
  s.nationalLegislationGovernsSplit ∧
  s.permanentDelegateNumberDetermined ∧
  s.specialDelegateNumberDetermined

/-- Section 61(2)(a)(ii): permanent appointments follow party nominations. -/
structure Section61PermanentDelegateAppointment where
  partyNominationsMade : Prop
  legislatureAppointsPermanentDelegates : Prop
  appointmentsConformToNominations : Prop

def Section61PermanentDelegateAppointment.valid
    (a : Section61PermanentDelegateAppointment) : Prop :=
  a.partyNominationsMade →
    a.legislatureAppointsPermanentDelegates ∧
    a.appointmentsConformToNominations

/-- Section 61(3): national legislation must secure minority-party
participation in both delegate components consistently with democracy. -/
structure Section61MinorityParticipationLegislation where
  nationalLegislationEnacted : Prop
  minorityParticipationInPermanentComponent : Prop
  minorityParticipationInSpecialComponent : Prop
  participationConsistentWithDemocracy : Prop

def Section61MinorityParticipationLegislation.valid
    (m : Section61MinorityParticipationLegislation) : Prop :=
  m.nationalLegislationEnacted →
    m.minorityParticipationInPermanentComponent ∧
    m.minorityParticipationInSpecialComponent ∧
    m.participationConsistentWithDemocracy

/-- Section 61(4): special delegates are designated as required from time
to time by the provincial legislature, with the concurrence of the Premier
and leaders of parties entitled to special delegates, from among members of
that legislature. -/
structure Section61SpecialDelegateDesignation where
  designationRequiredFromTimeToTime : Prop
  provincialLegislatureDesignates : Prop
  premierConcurs : Prop
  entitledPartyLeadersConcur : Prop
  designeesAreLegislatureMembers : Prop

def Section61SpecialDelegateDesignation.valid
    (d : Section61SpecialDelegateDesignation) : Prop :=
  d.designationRequiredFromTimeToTime →
    d.provincialLegislatureDesignates ∧
    d.premierConcurs ∧
    d.entitledPartyLeadersConcur ∧
    d.designeesAreLegislatureMembers

theorem section61_1_represented_party_entitlement_uses_schedule3_part_b
    (e : Section61PartyDelegateEntitlement) (h : e.valid)
    (represented : e.partyRepresentedInProvincialLegislature) :
    e.entitlementDeterminedBySchedule3PartB := h represented

theorem section61_2a_allocation_is_due_within_30_days
    (a : Section61PostElectionAllocation) (h : a.valid)
    (declared : a.electionResultDeclared) :
    a.daysAfterElectionResultDeclared ≤ 30 := (h declared).2.1

theorem section61_2a_i_split_is_determined_under_national_legislation
    (s : Section61PartyDelegateSplit) (h : s.valid) :
    s.nationalLegislationGovernsSplit := h.1

theorem section61_2a_ii_permanent_appointments_follow_nominations
    (a : Section61PermanentDelegateAppointment) (h : a.valid)
    (nominated : a.partyNominationsMade) :
    a.appointmentsConformToNominations := (h nominated).2

theorem section61_3_legislation_covers_both_delegate_components
    (m : Section61MinorityParticipationLegislation) (h : m.valid)
    (enacted : m.nationalLegislationEnacted) :
    m.minorityParticipationInPermanentComponent ∧
      m.minorityParticipationInSpecialComponent := by
  exact ⟨(h enacted).1, (h enacted).2.1⟩

theorem section61_3_minority_participation_is_democratic
    (m : Section61MinorityParticipationLegislation) (h : m.valid)
    (enacted : m.nationalLegislationEnacted) :
    m.participationConsistentWithDemocracy := (h enacted).2.2

/-- Universal section 61(3) rule: national legislation must secure both
permanent- and special-component participation for every minority party
represented in the provincial legislature, consistently with democracy. -/
structure Section61UniversalMinorityParticipation (Party : Type) where
  nationalLegislationEnacted : Prop
  isMinorityParty : Party → Prop
  representedInProvincialLegislature : Party → Prop
  participatesInPermanentComponent : Party → Prop
  participatesInSpecialComponent : Party → Prop
  participationConsistentWithDemocracy : Party → Prop

def Section61UniversalMinorityParticipation.compliant
    {Party : Type}
    (m : Section61UniversalMinorityParticipation Party) : Prop :=
  m.nationalLegislationEnacted →
    ∀ party, m.isMinorityParty party →
      m.representedInProvincialLegislature party →
        m.participatesInPermanentComponent party ∧
        m.participatesInSpecialComponent party ∧
        m.participationConsistentWithDemocracy party

theorem section61_3_every_represented_minority_party_participates_in_both_components
    {Party : Type}
    (m : Section61UniversalMinorityParticipation Party)
    (h : m.compliant) (enacted : m.nationalLegislationEnacted)
    (party : Party) (minority : m.isMinorityParty party)
    (represented : m.representedInProvincialLegislature party) :
    m.participatesInPermanentComponent party ∧
      m.participatesInSpecialComponent party ∧
      m.participationConsistentWithDemocracy party :=
  h enacted party minority represented

/-- Countermodel: legislation that gives a represented minority party a
permanent place but no special-component participation fails section 61(3). -/
def section61_3_missing_special_component_countermodel :
    Section61UniversalMinorityParticipation Unit where
  nationalLegislationEnacted := True
  isMinorityParty := fun _ => True
  representedInProvincialLegislature := fun _ => True
  participatesInPermanentComponent := fun _ => True
  participatesInSpecialComponent := fun _ => False
  participationConsistentWithDemocracy := fun _ => True

theorem section61_3_omitting_special_component_participation_is_invalid :
    ¬ section61_3_missing_special_component_countermodel.compliant := by
  simp [Section61UniversalMinorityParticipation.compliant,
    section61_3_missing_special_component_countermodel]

theorem section61_4_special_delegate_designation_requires_concurrence
    (d : Section61SpecialDelegateDesignation) (h : d.valid)
    (required : d.designationRequiredFromTimeToTime) :
    d.premierConcurs ∧ d.entitledPartyLeadersConcur := by
  exact ⟨(h required).2.1, (h required).2.2.1⟩

/-- A represented party's entitlement is preserved without inventing the
Schedule 3 Part B allocation formula. -/
def section61_1_party_entitlement_witness : Section61PartyDelegateEntitlement where
  partyRepresentedInProvincialLegislature := True
  entitlementDeterminedBySchedule3PartB := True

theorem section61_1_party_entitlement_witness_is_valid :
    section61_1_party_entitlement_witness.valid := by
  simp [Section61PartyDelegateEntitlement.valid,
    section61_1_party_entitlement_witness]

/-- A non-represented party does not trigger the conditional entitlement
rule in this clause model. -/
def section61_1_unrepresented_party_witness : Section61PartyDelegateEntitlement where
  partyRepresentedInProvincialLegislature := False
  entitlementDeterminedBySchedule3PartB := False

theorem section61_1_unrepresented_party_witness_is_valid :
    section61_1_unrepresented_party_witness.valid := by
  simp [Section61PartyDelegateEntitlement.valid,
    section61_1_unrepresented_party_witness]

/-- Positive deadline boundary: all section 61(2)(a) duties are completed
on the thirtieth day after the provincial election result is declared. -/
def section61_2a_30_day_boundary_witness : Section61PostElectionAllocation where
  electionResultDeclared := True
  legislatureDeterminesAllocation := True
  daysAfterElectionResultDeclared := 30
  determinationInAccordanceWithNationalLegislation := True
  permanentDelegateAppointmentsMade := True
  appointmentsFollowPartyNominations := True

theorem section61_2a_30_day_boundary_is_valid :
    section61_2a_30_day_boundary_witness.valid := by
  simp [Section61PostElectionAllocation.valid,
    section61_2a_30_day_boundary_witness]

/-- Countermodel: the same post-election duties performed on day 31 breach
the express thirty-day deadline. -/
def section61_2a_31_day_countermodel : Section61PostElectionAllocation where
  electionResultDeclared := True
  legislatureDeterminesAllocation := True
  daysAfterElectionResultDeclared := 31
  determinationInAccordanceWithNationalLegislation := True
  permanentDelegateAppointmentsMade := True
  appointmentsFollowPartyNominations := True

theorem section61_2a_31_day_countermodel_is_invalid :
    ¬ section61_2a_31_day_countermodel.valid := by
  simp [Section61PostElectionAllocation.valid,
    section61_2a_31_day_countermodel]

/-- Before an election result is declared, the section 61(2)(a) trigger is
not active. -/
def section61_2a_no_declaration_witness : Section61PostElectionAllocation where
  electionResultDeclared := False
  legislatureDeterminesAllocation := False
  daysAfterElectionResultDeclared := 0
  determinationInAccordanceWithNationalLegislation := False
  permanentDelegateAppointmentsMade := False
  appointmentsFollowPartyNominations := False

theorem section61_2a_no_declaration_does_not_trigger_duties :
    section61_2a_no_declaration_witness.valid := by
  simp [Section61PostElectionAllocation.valid,
    section61_2a_no_declaration_witness]

/-- Positive witness for the national-legislation-governed split of each
party's delegates into permanent and special components. -/
def section61_2a_i_party_split_witness : Section61PartyDelegateSplit where
  nationalLegislationGovernsSplit := True
  permanentDelegateNumberDetermined := True
  specialDelegateNumberDetermined := True

theorem section61_2a_i_party_split_witness_is_valid :
    section61_2a_i_party_split_witness.valid := by
  simp [Section61PartyDelegateSplit.valid,
    section61_2a_i_party_split_witness]

/-- Positive witness: permanent appointments are made in accordance with
the party nominations. -/
def section61_2a_ii_permanent_appointment_witness :
    Section61PermanentDelegateAppointment where
  partyNominationsMade := True
  legislatureAppointsPermanentDelegates := True
  appointmentsConformToNominations := True

theorem section61_2a_ii_permanent_appointment_witness_is_valid :
    section61_2a_ii_permanent_appointment_witness.valid := by
  simp [Section61PermanentDelegateAppointment.valid,
    section61_2a_ii_permanent_appointment_witness]

/-- Countermodel: the legislature cannot treat an appointment that
departs from a party's nominations as compliant. -/
def section61_2a_ii_departure_from_nominations_countermodel :
    Section61PermanentDelegateAppointment where
  partyNominationsMade := True
  legislatureAppointsPermanentDelegates := True
  appointmentsConformToNominations := False

theorem section61_2a_ii_departure_from_nominations_is_invalid :
    ¬ section61_2a_ii_departure_from_nominations_countermodel.valid := by
  simp [Section61PermanentDelegateAppointment.valid,
    section61_2a_ii_departure_from_nominations_countermodel]

/-- Positive witness for national legislation securing minority-party
participation in both delegate components consistently with democracy. -/
def section61_3_minority_participation_legislation_witness :
    Section61MinorityParticipationLegislation where
  nationalLegislationEnacted := True
  minorityParticipationInPermanentComponent := True
  minorityParticipationInSpecialComponent := True
  participationConsistentWithDemocracy := True

theorem section61_3_minority_participation_legislation_witness_is_valid :
    section61_3_minority_participation_legislation_witness.valid := by
  simp [Section61MinorityParticipationLegislation.valid,
    section61_3_minority_participation_legislation_witness]

/-- Positive open-domain witness: every represented minority party is
included in both delegate components under democratic legislation. -/
def section61_3_universal_minority_participation_witness :
    Section61UniversalMinorityParticipation Unit where
  nationalLegislationEnacted := True
  isMinorityParty := fun _ => True
  representedInProvincialLegislature := fun _ => True
  participatesInPermanentComponent := fun _ => True
  participatesInSpecialComponent := fun _ => True
  participationConsistentWithDemocracy := fun _ => True

theorem section61_3_universal_minority_participation_witness_is_compliant :
    section61_3_universal_minority_participation_witness.compliant := by
  intro enacted party minority represented
  exact ⟨True.intro, True.intro, True.intro⟩

/-- Countermodel: universal special-component participation alone does
not cure omission from the permanent component. -/
def section61_3_missing_permanent_component_countermodel :
    Section61UniversalMinorityParticipation Unit where
  nationalLegislationEnacted := True
  isMinorityParty := fun _ => True
  representedInProvincialLegislature := fun _ => True
  participatesInPermanentComponent := fun _ => False
  participatesInSpecialComponent := fun _ => True
  participationConsistentWithDemocracy := fun _ => True

theorem section61_3_omitting_permanent_component_participation_is_invalid :
    ¬ section61_3_missing_permanent_component_countermodel.compliant := by
  simp [Section61UniversalMinorityParticipation.compliant,
    section61_3_missing_permanent_component_countermodel]

/-- Countermodel: participation in both components is insufficient if
the statutory arrangement is not consistent with democracy. -/
def section61_3_undemocratic_participation_countermodel :
    Section61UniversalMinorityParticipation Unit where
  nationalLegislationEnacted := True
  isMinorityParty := fun _ => True
  representedInProvincialLegislature := fun _ => True
  participatesInPermanentComponent := fun _ => True
  participatesInSpecialComponent := fun _ => True
  participationConsistentWithDemocracy := fun _ => False

theorem section61_3_undemocratic_participation_is_invalid :
    ¬ section61_3_undemocratic_participation_countermodel.compliant := by
  simp [Section61UniversalMinorityParticipation.compliant,
    section61_3_undemocratic_participation_countermodel]

/-- Positive witness: when designation is required, the legislature
designates members with both the Premier's and entitled party leaders'
concurrence. -/
def section61_4_special_delegate_designation_witness :
    Section61SpecialDelegateDesignation where
  designationRequiredFromTimeToTime := True
  provincialLegislatureDesignates := True
  premierConcurs := True
  entitledPartyLeadersConcur := True
  designeesAreLegislatureMembers := True

theorem section61_4_special_delegate_designation_witness_is_valid :
    section61_4_special_delegate_designation_witness.valid := by
  simp [Section61SpecialDelegateDesignation.valid,
    section61_4_special_delegate_designation_witness]

/-- If designation is not required at the relevant time, the conditional
section 61(4) duty is not triggered. -/
def section61_4_no_designation_required_witness :
    Section61SpecialDelegateDesignation where
  designationRequiredFromTimeToTime := False
  provincialLegislatureDesignates := False
  premierConcurs := False
  entitledPartyLeadersConcur := False
  designeesAreLegislatureMembers := False

theorem section61_4_no_designation_required_is_valid :
    section61_4_no_designation_required_witness.valid := by
  simp [Section61SpecialDelegateDesignation.valid,
    section61_4_no_designation_required_witness]

/-- Countermodel: designation cannot proceed without the Premier's
concurrence and the concurrence of leaders of entitled parties. -/
def section61_4_missing_party_leader_concurrence_countermodel :
    Section61SpecialDelegateDesignation where
  designationRequiredFromTimeToTime := True
  provincialLegislatureDesignates := True
  premierConcurs := True
  entitledPartyLeadersConcur := False
  designeesAreLegislatureMembers := True

theorem section61_4_missing_party_leader_concurrence_is_invalid :
    ¬ section61_4_missing_party_leader_concurrence_countermodel.valid := by
  simp [Section61SpecialDelegateDesignation.valid,
    section61_4_missing_party_leader_concurrence_countermodel]

/-- Source record for section 61(2)(b): the pinned English corpus
marks the paragraph omitted. This records source state, not operative law. -/
structure Section61ParagraphBSourceRecord where
  sourceMarksParagraphOmitted : Prop
  operativeTextAvailableInPinnedSource : Prop

def Section61ParagraphBSourceRecord.valid
    (r : Section61ParagraphBSourceRecord) : Prop :=
  r.sourceMarksParagraphOmitted ∧ ¬ r.operativeTextAvailableInPinnedSource

theorem section61_2b_pinned_source_records_omission
    (r : Section61ParagraphBSourceRecord) (h : r.valid) :
    r.sourceMarksParagraphOmitted := h.1

/-- Section 62(1): permanent-delegate nomination requires provincial
legislature membership eligibility. -/
structure Section62PermanentDelegateEligibility where
  nominatedAsPermanentDelegate : Prop
  eligibleForProvincialLegislatureMembership : Prop

def Section62PermanentDelegateEligibility.valid
    (e : Section62PermanentDelegateEligibility) : Prop :=
  e.nominatedAsPermanentDelegate →
    e.eligibleForProvincialLegislatureMembership

/-- Section 62(2): appointment of a serving provincial legislator as a
permanent delegate terminates provincial-legislature membership. -/
structure Section62LegislatureMembershipCessation where
  isProvincialLegislatureMember : Prop
  appointedAsPermanentDelegate : Prop
  ceasesProvincialLegislatureMembership : Prop

def Section62LegislatureMembershipCessation.valid
    (c : Section62LegislatureMembershipCessation) : Prop :=
  (c.isProvincialLegislatureMember ∧ c.appointedAsPermanentDelegate) →
    c.ceasesProvincialLegislatureMembership

/-- Section 62(3)(a): term expiry is immediately before the first sitting
of the provincial legislature after its next election. -/
structure Section62PermanentDelegateTerm where
  nextProvincialElectionOccurs : Prop
  firstSittingOfNewLegislatureOccurs : Prop
  termExpiresImmediatelyBeforeFirstSitting : Prop

def Section62PermanentDelegateTerm.valid
    (t : Section62PermanentDelegateTerm) : Prop :=
  (t.nextProvincialElectionOccurs ∧ t.firstSittingOfNewLegislatureOccurs) →
    t.termExpiresImmediatelyBeforeFirstSitting

/-- Section 62(3)(b) is omitted from the current consolidated text.
Its historical Ninth Amendment term-expiry rule is modelled separately below. -/
structure Section62ParagraphBSourceRecord where
  sourceMarksParagraphOmitted : Prop
  operativeTextAvailableInPinnedSource : Prop

def Section62ParagraphBSourceRecord.valid
    (r : Section62ParagraphBSourceRecord) : Prop :=
  r.sourceMarksParagraphOmitted ∧ ¬ r.operativeTextAvailableInPinnedSource

theorem section62_3b_pinned_source_records_omission
    (r : Section62ParagraphBSourceRecord) (h : r.valid) :
    r.sourceMarksParagraphOmitted := h.1


/-! ## Historical Ninth Amendment NCOP delegation recalculation

The Ninth Amendment (Act 21 of 2002, originally gazetted under the title
"Second Amendment Act") supplied a constitutional mechanism for recalculating
a provincial NCOP delegation after specified changes in the composition of
the provincial legislature. The Fourteenth Amendment later removed that
mechanism and its linked delegate-term endpoint. These historical predicates
must not be read as present floor-crossing authority. -/

/-- Section 61(2)(b), as inserted by the Ninth Amendment: the qualifying
provincial-legislature composition changes that triggered a fresh NCOP
delegation allocation. -/
inductive NinthAmendmentProvincialCompositionChangeCause where
  | partyMembershipChange
  | partyMerger
  | partySubdivision
  | partySubdivisionAndMerger

/-- The Ninth Amendment required a recalculation within 30 days of a
qualifying change, using the national-law permanent/special split and party
nominations for permanent-delegate appointments. -/
structure NinthAmendmentNCOPReallocation where
  cause : NinthAmendmentProvincialCompositionChangeCause
  allocationRecalculatedWithin30Days : Prop
  permanentAndSpecialSplitDeterminedUnderNationalLegislation : Prop
  permanentDelegatesAppointedOnPartyNominations : Prop

def NinthAmendmentNCOPReallocation.valid
    (a : NinthAmendmentNCOPReallocation) : Prop :=
  a.allocationRecalculatedWithin30Days ∧
  a.permanentAndSpecialSplitDeterminedUnderNationalLegislation ∧
  a.permanentDelegatesAppointedOnPartyNominations

/-- Section 62(3)(b), as inserted by the Ninth Amendment: the incumbent
permanent delegate's term ended on the day before replacement appointments
under section 61(2)(b)(ii) took effect. -/
structure NinthAmendmentNCOPReplacementDelegateTerm where
  replacementAppointmentUnderSection61_2b_iiTakesEffect : Prop
  incumbentTermExpiresOnPreviousDay : Prop

def NinthAmendmentNCOPReplacementDelegateTerm.valid
    (t : NinthAmendmentNCOPReplacementDelegateTerm) : Prop :=
  t.replacementAppointmentUnderSection61_2b_iiTakesEffect →
    t.incumbentTermExpiresOnPreviousDay

/-- Schedule 3 Part B item 3, as substituted by the Ninth Amendment:
equal competing surpluses were ordinarily resolved by descending votes at
the last provincial election (using combined votes for a merged party).
Where a tied party had arisen from party-membership changes or subdivision
and had not contested that election, the legislature instead had to allocate
the residual delegates consistently with democracy. -/
structure NinthAmendmentNCOPResidualDelegateTieBreak where
  competingSurplusesEqual : Prop
  undistributedDelegatesRemain : Prop
  partiesHaveSameSurplus : Prop
  qualifyingNewPartyWithSameSurplusFormedByMembershipChangeOrSubdivision : Prop
  qualifyingNewPartyDidNotParticipateInLastProvincialElection : Prop
  allocationConsistentWithDemocracy : Prop
  allocationFollowsDescendingLastElectionVoteTotals : Prop
  mergedPartyIsAmongTiedParties : Prop
  mergedPartyUsesCombinedLastElectionVotes : Prop

def NinthAmendmentNCOPResidualDelegateTieBreak.valid
    (t : NinthAmendmentNCOPResidualDelegateTieBreak) : Prop :=
  (t.competingSurplusesEqual ∧ t.undistributedDelegatesRemain) →
    t.partiesHaveSameSurplus ∧
      ((t.qualifyingNewPartyWithSameSurplusFormedByMembershipChangeOrSubdivision ∧
          t.qualifyingNewPartyDidNotParticipateInLastProvincialElection) →
        t.allocationConsistentWithDemocracy) ∧
      (¬ (t.qualifyingNewPartyWithSameSurplusFormedByMembershipChangeOrSubdivision ∧
          t.qualifyingNewPartyDidNotParticipateInLastProvincialElection) →
        t.allocationFollowsDescendingLastElectionVoteTotals) ∧
      (t.mergedPartyIsAmongTiedParties →
        t.mergedPartyUsesCombinedLastElectionVotes)

/-- The Fourteenth Amendment removed the Ninth Amendment's provincial
party-change reallocation paragraph and linked term-expiry endpoint, and
replaced its Schedule 3 Part B item 3. The historical predicates above are
therefore not current constitutional rules. -/
structure NinthAmendmentNCOPRuleLineage where
  section61PartyChangeReallocationRemovedByFourteenthAmendment : Prop
  section62ReplacementAppointmentTermEndpointRemovedByFourteenthAmendment : Prop
  schedule3PartBItem3ReplacedByFourteenthAmendment : Prop
  currentSection61ParagraphBIsOmitted : Prop
  currentSection62ParagraphBIsOmitted : Prop

def NinthAmendmentNCOPRuleLineage.valid
    (l : NinthAmendmentNCOPRuleLineage) : Prop :=
  l.section61PartyChangeReallocationRemovedByFourteenthAmendment ∧
  l.section62ReplacementAppointmentTermEndpointRemovedByFourteenthAmendment ∧
  l.schedule3PartBItem3ReplacedByFourteenthAmendment ∧
  l.currentSection61ParagraphBIsOmitted ∧
  l.currentSection62ParagraphBIsOmitted

theorem ninth_amendment_section61_reallocation_requires_30_day_recalculation
    (a : NinthAmendmentNCOPReallocation) (h : a.valid) :
    a.allocationRecalculatedWithin30Days := h.1

theorem ninth_amendment_section61_reallocation_uses_national_split_and_party_nominations
    (a : NinthAmendmentNCOPReallocation) (h : a.valid) :
    a.permanentAndSpecialSplitDeterminedUnderNationalLegislation ∧
      a.permanentDelegatesAppointedOnPartyNominations :=
  ⟨h.2.1, h.2.2⟩

theorem ninth_amendment_section62_term_ends_before_replacement_appointments
    (t : NinthAmendmentNCOPReplacementDelegateTerm) (h : t.valid)
    (replacementTakesEffect : t.replacementAppointmentUnderSection61_2b_iiTakesEffect) :
    t.incumbentTermExpiresOnPreviousDay := h replacementTakesEffect

theorem ninth_amendment_schedule3_new_party_tie_requires_democratic_allocation
    (t : NinthAmendmentNCOPResidualDelegateTieBreak) (h : t.valid)
    (hEqualSurplus : t.competingSurplusesEqual)
    (hUndistributed : t.undistributedDelegatesRemain)
    (hNewParty : t.qualifyingNewPartyWithSameSurplusFormedByMembershipChangeOrSubdivision)
    (hDidNotContest : t.qualifyingNewPartyDidNotParticipateInLastProvincialElection) :
    t.allocationConsistentWithDemocracy :=
  ((h ⟨hEqualSurplus, hUndistributed⟩).2.1 ⟨hNewParty, hDidNotContest⟩)

theorem ninth_amendment_rule_lineage_is_historical
    (l : NinthAmendmentNCOPRuleLineage) (h : l.valid) :
    l.section61PartyChangeReallocationRemovedByFourteenthAmendment ∧
      l.section62ReplacementAppointmentTermEndpointRemovedByFourteenthAmendment ∧
      l.schedule3PartBItem3ReplacedByFourteenthAmendment ∧
      l.currentSection61ParagraphBIsOmitted ∧
      l.currentSection62ParagraphBIsOmitted := h

/-- The Fourteenth Amendment removed the national/provincial floor-crossing
framework created by the Tenth Amendment. These are historical repeal effects,
not a current permission to change party membership while retaining office. -/
structure FourteenthAmendmentNationalProvincialFloorCrossingRepeal where
  nationalProvincialSchedule6ARepealed : Prop
  section105Schedule6AQualificationRemoved : Prop
  section106Schedule6AExceptionRemoved : Prop
  currentProvincialMembershipLossHasNoSchedule6AException : Prop
  commencementOn17April2009 : Prop

def FourteenthAmendmentNationalProvincialFloorCrossingRepeal.valid
    (r : FourteenthAmendmentNationalProvincialFloorCrossingRepeal) : Prop :=
  r.nationalProvincialSchedule6ARepealed ∧
  r.section105Schedule6AQualificationRemoved ∧
  r.section106Schedule6AExceptionRemoved ∧
  r.currentProvincialMembershipLossHasNoSchedule6AException ∧
  r.commencementOn17April2009

/-- Sections 61(2) and 62(3): the Fourteenth Amendment removed the
party-composition-change recalculation route and its linked delegate-term
endpoint. Allocation is now tied to the declared provincial election result;
the ordinary delegate term ends immediately before the first sitting after
the next provincial election. -/
structure FourteenthAmendmentNCOPPostElectionRule where
  electionResultDeclared : Prop
  allocationDeterminedWithin30Days : Prop
  permanentAndSpecialSplitUsesNationalLegislation : Prop
  permanentAppointmentsFollowPartyNominations : Prop
  partyCompositionChangeAloneDoesNotTriggerReallocation : Prop
  permanentDelegateTermExpiresBeforeFirstSittingAfterNextElection : Prop

def FourteenthAmendmentNCOPPostElectionRule.valid
    (r : FourteenthAmendmentNCOPPostElectionRule) : Prop :=
  (r.electionResultDeclared →
    r.allocationDeterminedWithin30Days ∧
    r.permanentAndSpecialSplitUsesNationalLegislation ∧
    r.permanentAppointmentsFollowPartyNominations) ∧
  r.partyCompositionChangeAloneDoesNotTriggerReallocation ∧
  r.permanentDelegateTermExpiresBeforeFirstSittingAfterNextElection

theorem fourteenth_amendment_ncop_allocation_is_post_election_only
    (r : FourteenthAmendmentNCOPPostElectionRule) (h : r.valid)
    (hElection : r.electionResultDeclared) :
    r.allocationDeterminedWithin30Days ∧
      r.permanentAndSpecialSplitUsesNationalLegislation ∧
      r.permanentAppointmentsFollowPartyNominations :=
  h.1 hElection

theorem fourteenth_amendment_removes_party_change_reallocation
    (r : FourteenthAmendmentNCOPPostElectionRule) (h : r.valid) :
    r.partyCompositionChangeAloneDoesNotTriggerReallocation :=
  h.2.1

theorem fourteenth_amendment_restores_electoral_delegate_term_endpoint
    (r : FourteenthAmendmentNCOPPostElectionRule) (h : r.valid) :
    r.permanentDelegateTermExpiresBeforeFirstSittingAfterNextElection :=
  h.2.2

theorem fourteenth_amendment_repeals_national_provincial_floor_crossing
    (r : FourteenthAmendmentNationalProvincialFloorCrossingRepeal)
    (h : r.valid) :
    r.nationalProvincialSchedule6ARepealed ∧
      r.section105Schedule6AQualificationRemoved ∧
      r.section106Schedule6AExceptionRemoved ∧
      r.currentProvincialMembershipLossHasNoSchedule6AException ∧
      r.commencementOn17April2009 := h

/-! ## Historical Tenth Amendment national/provincial floor-crossing

The Tenth Amendment (Act 2 of 2003) inserted a distinct Schedule 6A for
National Assembly and provincial-legislature members. It also renumbered the
Eighth Amendment's municipal Schedule 6A as Schedule 6B. The national/
provincial Schedule 6A was repealed by the Fourteenth Amendment; the municipal
Schedule 6B was separately repealed by the Fifteenth Amendment. These
historical predicates do not create a present right to cross the floor.
-/

/-- The Tenth Amendment made the composition provisions in sections 46 and
105 subject to its new national/provincial Schedule 6A. -/
structure TenthAmendmentLegislatureComposition where
  section46Or105CompositionSubjectToSchedule6A : Prop

def TenthAmendmentLegislatureComposition.valid
    (c : TenthAmendmentLegislatureComposition) : Prop :=
  c.section46Or105CompositionSubjectToSchedule6A

/-- Sections 47(3)(c) and 106(3)(c), in their Tenth Amendment form, allowed
party departure without loss only where the member changed party in
accordance with the new Schedule 6A. The exception is historical. -/
structure TenthAmendmentMembershipLoss where
  ceasesToBeMemberOfNominatingParty : Prop
  becomesMemberOfAnotherPartyInAccordanceWithSchedule6A : Prop
  membershipLost : Prop
  membershipRetained : Prop

def TenthAmendmentMembershipLoss.valid
    (m : TenthAmendmentMembershipLoss) : Prop :=
  ((m.ceasesToBeMemberOfNominatingParty ∧
    ¬ m.becomesMemberOfAnotherPartyInAccordanceWithSchedule6A) →
      m.membershipLost) ∧
  ((m.ceasesToBeMemberOfNominatingParty ∧
    m.becomesMemberOfAnotherPartyInAccordanceWithSchedule6A) →
      m.membershipRetained)

theorem tenth_amendment_qualifying_party_change_preserves_membership
    (m : TenthAmendmentMembershipLoss) (h : m.valid)
    (hLeaves : m.ceasesToBeMemberOfNominatingParty)
    (hQualifies : m.becomesMemberOfAnotherPartyInAccordanceWithSchedule6A) :
    m.membershipRetained :=
  h.2 ⟨hLeaves, hQualifies⟩

/-- Schedule 6A item 2: a party change was protected only if the member,
alone or together with other members leaving the nominating party in the
same window, represented at least ten per cent of the nominating party's
seats in that legislature. -/
structure TenthAmendmentPartyChangeRetention where
  nominatingPartySeats : Nat
  participatingMembersLeavingDuringWindow : Nat
  memberJoinsDifferentParty : Prop
  newPartyParticipationStatusDoesNotBarRetention : Prop
  newPartyAcceptedMemberInWriting : Prop
  memberNotifiesSpeakerInWriting : Prop
  ordinaryWindowOpen : Prop
  memberActsOnlyOnceInWindow : Prop
  seatAllocatedToNewParty : Prop
  membershipRetained : Prop

def TenthAmendmentPartyChangeRetention.thresholdSatisfied
    (p : TenthAmendmentPartyChangeRetention) : Prop :=
  10 * p.participatingMembersLeavingDuringWindow ≥ p.nominatingPartySeats

def TenthAmendmentPartyChangeRetention.valid
    (p : TenthAmendmentPartyChangeRetention) : Prop :=
  p.memberJoinsDifferentParty ∧
  p.newPartyParticipationStatusDoesNotBarRetention ∧
  p.newPartyAcceptedMemberInWriting ∧
  p.memberNotifiesSpeakerInWriting ∧
  p.ordinaryWindowOpen ∧
  p.memberActsOnlyOnceInWindow ∧
  p.thresholdSatisfied ∧
  p.seatAllocatedToNewParty ∧
  p.membershipRetained

/-- A party-change retention claim necessarily satisfies the ten-per-cent
threshold against the seats held by the nominating party in that legislature. -/
theorem tenth_amendment_party_change_requires_ten_percent
    (p : TenthAmendmentPartyChangeRetention) (h : p.valid) :
    p.thresholdSatisfied := h.2.2.2.2.2.2.1

inductive TenthAmendmentPartyReorganisationKind where
  | merger
  | subdivision
  | subdivisionAndMerger
  deriving DecidableEq, Repr

/-- Schedule 6A item 3: an ordinary merger had no ten-per-cent threshold;
a subdivision, including subdivision followed by merger, did. -/
structure TenthAmendmentPartyReorganisation where
  kind : TenthAmendmentPartyReorganisationKind
  originalPartySeats : Nat
  membersLeavingInSubdivision : Nat
  reorganisationOccurs : Prop
  ordinaryWindowOpen : Prop
  partyActsOnlyOnceInWindow : Prop
  writtenNoticeToSpeaker : Prop
  writtenConfirmationOfMembersAndAcceptance : Prop
  otherPartyParticipationStatusDoesNotBarReorganisation : Prop
  resultingSeatsAllocatedToRepresentedParty : Prop
  membersRemainMembersOfLegislature : Prop

def TenthAmendmentPartyReorganisation.thresholdSatisfied
    (p : TenthAmendmentPartyReorganisation) : Prop :=
  match p.kind with
  | .merger => True
  | .subdivision => 10 * p.membersLeavingInSubdivision ≥ p.originalPartySeats
  | .subdivisionAndMerger =>
      10 * p.membersLeavingInSubdivision ≥ p.originalPartySeats

def TenthAmendmentPartyReorganisation.valid
    (p : TenthAmendmentPartyReorganisation) : Prop :=
  p.reorganisationOccurs ∧
  p.ordinaryWindowOpen ∧
  p.partyActsOnlyOnceInWindow ∧
  p.writtenNoticeToSpeaker ∧
  p.writtenConfirmationOfMembersAndAcceptance ∧
  p.otherPartyParticipationStatusDoesNotBarReorganisation ∧
  p.thresholdSatisfied ∧
  p.resultingSeatsAllocatedToRepresentedParty ∧
  p.membersRemainMembersOfLegislature

/-- The Tenth Amendment's ten-per-cent condition attaches to a subdivision
or subdivision-and-merger, but not to a merger simpliciter. -/
theorem tenth_amendment_reorganisation_threshold_distinguishes_merger
    (p : TenthAmendmentPartyReorganisation) (h : p.valid) :
    p.thresholdSatisfied := h.2.2.2.2.2.2.1

theorem tenth_amendment_merger_is_not_subject_to_ten_percent_threshold
    (p : TenthAmendmentPartyReorganisation)
    (hMerger : p.kind = .merger) :
    p.thresholdSatisfied := by
  simp [TenthAmendmentPartyReorganisation.thresholdSatisfied, hMerger]

/-- Schedule 6A item 4: the ordinary windows were 1–15 September in the
second and fourth 365-day years after the relevant legislature's election. -/
structure TenthAmendmentOrdinaryWindowAndSafeguards where
  septemberFirstToFifteenth : Prop
  yearMeasuredAs365Days : Prop
  secondOrFourthYearAfterLegislatureElection : Prop
  memberPartyChangeAtMostOnce : Prop
  partyReorganisationAtMostOnce : Prop
  memberGivesWrittenNoticeAndPartyAcceptance : Prop
  partyGivesWrittenNoticeAndMemberNamesAndAcceptance : Prop
  partyCannotSuspendOrTerminateMembershipWithoutWrittenConsent : Prop
  partyCannotOtherwiseCauseDisqualificationWithoutWrittenConsent : Prop
  unregisteredPartyTreatedAsPartyForSchedule : Prop
  unregisteredPartyAppliesForRegistrationDuringWindow : Prop
  unregisteredPartyNotRegisteredWithinFourMonthsAfterWindow : Prop
  unregisteredPartyThenCeasesAndSeatsReallocatedUnderLaw : Prop

def TenthAmendmentOrdinaryWindowAndSafeguards.valid
    (w : TenthAmendmentOrdinaryWindowAndSafeguards) : Prop :=
  w.septemberFirstToFifteenth ∧
  w.yearMeasuredAs365Days ∧
  w.secondOrFourthYearAfterLegislatureElection ∧
  w.memberPartyChangeAtMostOnce ∧
  w.partyReorganisationAtMostOnce ∧
  w.memberGivesWrittenNoticeAndPartyAcceptance ∧
  w.partyGivesWrittenNoticeAndMemberNamesAndAcceptance ∧
  w.partyCannotSuspendOrTerminateMembershipWithoutWrittenConsent ∧
  w.partyCannotOtherwiseCauseDisqualificationWithoutWrittenConsent ∧
  (w.unregisteredPartyTreatedAsPartyForSchedule →
    w.unregisteredPartyAppliesForRegistrationDuringWindow ∧
    (w.unregisteredPartyNotRegisteredWithinFourMonthsAfterWindow →
      w.unregisteredPartyThenCeasesAndSeatsReallocatedUnderLaw))

/-- Schedule 6A item 5: a reconstituted legislature's composition continued
after the window; candidate lists and the Speaker's Gazette notice were due
within seven days after expiry. -/
structure TenthAmendmentPostWindowReconstitution where
  legislatureReconstitutedUnderItem2Or3 : Prop
  compositionMaintainedUntilNextElectionOrFurtherReconstitution : Prop
  eachPartySubmitsCandidateListWithinSevenDays : Prop
  speakerPublishesGazetteNoticeWithinSevenDays : Prop
  noticeStatesPartySeatAllocations : Prop
  noticeIdentifiesEachMemberAndParty : Prop

def TenthAmendmentPostWindowReconstitution.valid
    (r : TenthAmendmentPostWindowReconstitution) : Prop :=
  r.legislatureReconstitutedUnderItem2Or3 →
    r.compositionMaintainedUntilNextElectionOrFurtherReconstitution ∧
    r.eachPartySubmitsCandidateListWithinSevenDays ∧
    r.speakerPublishesGazetteNoticeWithinSevenDays ∧
    r.noticeStatesPartySeatAllocations ∧
    r.noticeIdentifiesEachMemberAndParty

/-- Schedule 6A item 6: the first 15 days after commencement formed a
once-off transitional window without the ordinary ten-per-cent threshold;
specified procedural safeguards and item 5 continued to apply. -/
structure TenthAmendmentInitialTransition where
  withinFirst15DaysAfterScheduleCommencement : Prop
  memberMayChangePartyOrPartyMayReorganise : Prop
  newOrOtherPartyParticipationStatusDoesNotBarTransition : Prop
  membersRemainInLegislature : Prop
  seatsAllocatedToNewOrResultingParty : Prop
  noTenPercentThresholdApplies : Prop
  item4ProceduralSafeguardsApply : Prop
  item5PostWindowReconstitutionApplies : Prop

def TenthAmendmentInitialTransition.valid
    (t : TenthAmendmentInitialTransition) : Prop :=
  t.withinFirst15DaysAfterScheduleCommencement →
    t.memberMayChangePartyOrPartyMayReorganise ∧
    t.newOrOtherPartyParticipationStatusDoesNotBarTransition ∧
    t.membersRemainInLegislature ∧
    t.seatsAllocatedToNewOrResultingParty ∧
    t.noTenPercentThresholdApplies ∧
    t.item4ProceduralSafeguardsApply ∧
    t.item5PostWindowReconstitutionApplies

/-- Tenth Amendment transitional and consequential provisions: the previous
Constitution's Schedule 2 vacancy and party-name rules were adjusted, Act 22
of 2002 was repealed, and municipal legislation's Schedule 6A references
were changed to Schedule 6B. -/
structure TenthAmendmentConsequentialTransition where
  previousConstitutionVacancyUsesOriginalOrUpdatedPartyList : Prop
  dissolvedPartySeatsReallocatedToRemainingParties : Prop
  existingPartyMayChangeNameAtAnyTime : Prop
  lossOrRetentionAct22Of2002Repealed : Prop
  municipalStructuresLegislationReferencesSchedule6B : Prop

def TenthAmendmentConsequentialTransition.valid
    (t : TenthAmendmentConsequentialTransition) : Prop :=
  t.previousConstitutionVacancyUsesOriginalOrUpdatedPartyList ∧
  t.dissolvedPartySeatsReallocatedToRemainingParties ∧
  t.existingPartyMayChangeNameAtAnyTime ∧
  t.lossOrRetentionAct22Of2002Repealed ∧
  t.municipalStructuresLegislationReferencesSchedule6B

/-- Schedule lineage: the Tenth Amendment inserted a new national/provincial
Schedule 6A, amended and renumbered the municipal Schedule 6A as 6B; the
former was repealed by the Fourteenth Amendment and the latter by the
Fifteenth Amendment. -/
structure TenthAmendmentScheduleLineage where
  nationalProvincialSchedule6AInsertedByTenth : Prop
  nationalProvincialSchedule6ARepealedByFourteenth : Prop
  municipalSchedule6AItem9DeletedByTenth : Prop
  municipalSchedule6ARenumberedAs6BByTenth : Prop
  municipalSchedule6BRepealedByFifteenth : Prop
  fourteenthAndFifteenthRepealsEffective17April2009 : Prop
  currentConstitutionHasNoOperativeSchedule6AOr6B : Prop

def TenthAmendmentScheduleLineage.valid
    (l : TenthAmendmentScheduleLineage) : Prop :=
  l.nationalProvincialSchedule6AInsertedByTenth ∧
  l.nationalProvincialSchedule6ARepealedByFourteenth ∧
  l.municipalSchedule6AItem9DeletedByTenth ∧
  l.municipalSchedule6ARenumberedAs6BByTenth ∧
  l.municipalSchedule6BRepealedByFifteenth ∧
  l.fourteenthAndFifteenthRepealsEffective17April2009 ∧
  l.currentConstitutionHasNoOperativeSchedule6AOr6B

theorem tenth_amendment_initial_window_has_no_ten_percent_threshold
    (t : TenthAmendmentInitialTransition) (h : t.valid)
    (hWindow : t.withinFirst15DaysAfterScheduleCommencement) :
    t.noTenPercentThresholdApplies := (h hWindow).2.2.2.2.1

theorem tenth_amendment_schedule_lineage_is_historical
    (l : TenthAmendmentScheduleLineage) (h : l.valid) :
    l.nationalProvincialSchedule6ARepealedByFourteenth ∧
    l.municipalSchedule6BRepealedByFifteenth ∧
    l.fourteenthAndFifteenthRepealsEffective17April2009 :=
  ⟨h.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩

/-- Section 62(4): five independent cessation grounds. The two party
grounds retain recall as a conjunct; absence retains the Council-rules
condition. -/
structure Section62PermanentDelegateCessation where
  ceasesToBePermanentDelegate : Prop
  provincialLegislatureEligibilityLostOtherThanAppointment : Prop
  provincialLegislatureEligibilityLostDueToAppointment : Prop
  becomesCabinetMember : Prop
  provincialLegislatureConfidenceLost : Prop
  recalledByNominatingPartyAfterConfidenceLoss : Prop
  ceasesMembershipOfNominatingParty : Prop
  recalledByNominatingPartyAfterMembershipLoss : Prop
  absentFromCouncilWithoutPermission : Prop
  councilRulesPrescribeLossForAbsenceCircumstances : Prop

def Section62PermanentDelegateCessation.hasConstitutionalCessationGround
    (c : Section62PermanentDelegateCessation) : Prop :=
  c.provincialLegislatureEligibilityLostOtherThanAppointment ∨
  c.becomesCabinetMember ∨
  (c.provincialLegislatureConfidenceLost ∧
    c.recalledByNominatingPartyAfterConfidenceLoss) ∨
  (c.ceasesMembershipOfNominatingParty ∧
    c.recalledByNominatingPartyAfterMembershipLoss) ∨
  (c.absentFromCouncilWithoutPermission ∧
    c.councilRulesPrescribeLossForAbsenceCircumstances)

/-- Section 62(4) states that a delegate ceases if a listed ground occurs.
It does not state that these are the exclusive possible grounds; do not
close the model's world by adding the converse. -/
def Section62PermanentDelegateCessation.valid
    (c : Section62PermanentDelegateCessation) : Prop :=
  c.hasConstitutionalCessationGround → c.ceasesToBePermanentDelegate

/-- Section 62(5): permanent-delegate vacancies are filled under national
legislation; the implementation mechanism remains an external dependency. -/
structure Section62PermanentDelegateVacancy where
  vacancyExists : Prop
  nationalLegislationGovernsFilling : Prop
  vacancyFilledInTermsOfNationalLegislation : Prop

def Section62PermanentDelegateVacancy.valid
    (v : Section62PermanentDelegateVacancy) : Prop :=
  v.vacancyExists →
    v.nationalLegislationGovernsFilling ∧
    v.vacancyFilledInTermsOfNationalLegislation

/-- Section 62(6): before performing NCOP functions, a permanent delegate
must swear or affirm faithfulness to the Republic and obedience to the
Constitution in accordance with Schedule 2. -/
structure Section62PermanentDelegateOath where
  beginsPerformingCouncilFunctions : Prop
  oathOrAffirmationTime : Nat
  firstCouncilFunctionTime : Nat
  swearsFaithfulnessToRepublic : Prop
  swearsObedienceToConstitution : Prop
  affirmsFaithfulnessToRepublic : Prop
  affirmsObedienceToConstitution : Prop
  followsSchedule2 : Prop

def Section62PermanentDelegateOath.valid
    (o : Section62PermanentDelegateOath) : Prop :=
  o.beginsPerformingCouncilFunctions →
    o.oathOrAffirmationTime < o.firstCouncilFunctionTime ∧
      ((o.swearsFaithfulnessToRepublic ∧ o.swearsObedienceToConstitution) ∨
        (o.affirmsFaithfulnessToRepublic ∧ o.affirmsObedienceToConstitution)) ∧
      o.followsSchedule2

theorem section62_1_nomination_requires_legislature_eligibility
    (e : Section62PermanentDelegateEligibility) (h : e.valid)
    (nominated : e.nominatedAsPermanentDelegate) :
    e.eligibleForProvincialLegislatureMembership := h nominated

/-- Section 62(1) applies to every person nominated as a permanent
delegate, not merely to one illustrative appointment. -/
structure Section62UniversalPermanentDelegateEligibility (Person : Type) where
  eligibilityFor : Person → Section62PermanentDelegateEligibility

def Section62UniversalPermanentDelegateEligibility.compliant
    {Person : Type}
    (e : Section62UniversalPermanentDelegateEligibility Person) : Prop :=
  ∀ person, (e.eligibilityFor person).valid

theorem section62_1_every_nominated_person_is_eligible
    {Person : Type}
    (e : Section62UniversalPermanentDelegateEligibility Person)
    (h : e.compliant) (person : Person)
    (hn : (e.eligibilityFor person).nominatedAsPermanentDelegate) :
    (e.eligibilityFor person).eligibleForProvincialLegislatureMembership :=
  h person hn

def section62_1_ineligible_nominee_countermodel :
    Section62UniversalPermanentDelegateEligibility Unit where
  eligibilityFor := fun _ =>
    { nominatedAsPermanentDelegate := True
      eligibleForProvincialLegislatureMembership := False }

theorem section62_1_ineligible_nominee_is_invalid :
    ¬ section62_1_ineligible_nominee_countermodel.compliant := by
  simp [Section62UniversalPermanentDelegateEligibility.compliant,
    Section62PermanentDelegateEligibility.valid,
    section62_1_ineligible_nominee_countermodel]

theorem section62_2_appointment_terminates_legislature_membership
    (c : Section62LegislatureMembershipCessation) (h : c.valid)
    (member : c.isProvincialLegislatureMember)
    (appointed : c.appointedAsPermanentDelegate) :
    c.ceasesProvincialLegislatureMembership := h ⟨member, appointed⟩

/-- Positive witness for the automatic cessation of provincial-legislature
membership upon appointment as a permanent delegate. -/
def section62_2_appointment_cessation_witness :
    Section62LegislatureMembershipCessation where
  isProvincialLegislatureMember := True
  appointedAsPermanentDelegate := True
  ceasesProvincialLegislatureMembership := True

theorem section62_2_appointment_cessation_is_valid :
    section62_2_appointment_cessation_witness.valid := by
  simp [Section62LegislatureMembershipCessation.valid,
    section62_2_appointment_cessation_witness]

/-- Countermodel: an appointed provincial legislator remains a member of
the provincial legislature. -/
def section62_2_membership_retained_countermodel :
    Section62LegislatureMembershipCessation where
  isProvincialLegislatureMember := True
  appointedAsPermanentDelegate := True
  ceasesProvincialLegislatureMembership := False

theorem section62_2_membership_retained_is_invalid :
    ¬ section62_2_membership_retained_countermodel.valid := by
  simp [Section62LegislatureMembershipCessation.valid,
    section62_2_membership_retained_countermodel]


theorem section62_3a_term_expires_before_first_new_legislature_sitting
    (t : Section62PermanentDelegateTerm) (h : t.valid)
    (election : t.nextProvincialElectionOccurs)
    (sitting : t.firstSittingOfNewLegislatureOccurs) :
    t.termExpiresImmediatelyBeforeFirstSitting := h ⟨election, sitting⟩

/-- Positive witness: after the next provincial election, the
permanent-delegate term expires immediately before the new legislature's
first sitting. -/
def section62_3a_expiry_boundary_witness :
    Section62PermanentDelegateTerm where
  nextProvincialElectionOccurs := True
  firstSittingOfNewLegislatureOccurs := True
  termExpiresImmediatelyBeforeFirstSitting := True

theorem section62_3a_expiry_boundary_is_valid :
    section62_3a_expiry_boundary_witness.valid := by
  simp [Section62PermanentDelegateTerm.valid,
    section62_3a_expiry_boundary_witness]

/-- Countermodel: the delegate's term does not expire before the first
sitting following the next provincial election. -/
def section62_3a_late_expiry_countermodel :
    Section62PermanentDelegateTerm where
  nextProvincialElectionOccurs := True
  firstSittingOfNewLegislatureOccurs := True
  termExpiresImmediatelyBeforeFirstSitting := False

theorem section62_3a_late_expiry_is_invalid :
    ¬ section62_3a_late_expiry_countermodel.valid := by
  simp [Section62PermanentDelegateTerm.valid,
    section62_3a_late_expiry_countermodel]


theorem section62_4_any_ground_causes_cessation
    (c : Section62PermanentDelegateCessation) (h : c.valid)
    (hGround : c.hasConstitutionalCessationGround) :
    c.ceasesToBePermanentDelegate := h hGround

/-- The loss-of-confidence ground requires recall by the nominating party;
both facts together require cessation. -/
theorem section62_4_3_confidence_loss_and_recall_cause_cessation
    (c : Section62PermanentDelegateCessation) (h : c.valid)
    (hConfidence : c.provincialLegislatureConfidenceLost)
    (hRecall : c.recalledByNominatingPartyAfterConfidenceLoss) :
    c.ceasesToBePermanentDelegate :=
  h (Or.inr (Or.inr (Or.inl ⟨hConfidence, hRecall⟩)))

/-- Section 62(4)(a): eligibility loss other than loss caused by the
appointment is a sufficient cessation ground. -/
theorem section62_4_1_nonappointment_eligibility_loss_causes_cessation
    (c : Section62PermanentDelegateCessation) (h : c.valid)
    (hEligibilityLoss : c.provincialLegislatureEligibilityLostOtherThanAppointment) :
    c.ceasesToBePermanentDelegate :=
  h (Or.inl hEligibilityLoss)

/-- Section 62(4)(b): becoming a Cabinet member is a sufficient cessation
ground. -/
theorem section62_4_2_cabinet_membership_causes_cessation
    (c : Section62PermanentDelegateCessation) (h : c.valid)
    (hCabinet : c.becomesCabinetMember) :
    c.ceasesToBePermanentDelegate :=
  h (Or.inr (Or.inl hCabinet))

/-- Section 62(4)(d): party-membership loss and recall are conjunctive. -/
theorem section62_4_4_party_loss_and_recall_cause_cessation
    (c : Section62PermanentDelegateCessation) (h : c.valid)
    (hPartyLoss : c.ceasesMembershipOfNominatingParty)
    (hRecall : c.recalledByNominatingPartyAfterMembershipLoss) :
    c.ceasesToBePermanentDelegate :=
  h (Or.inr (Or.inr (Or.inr (Or.inl ⟨hPartyLoss, hRecall⟩))))

/-- Section 62(4)(e): unauthorised absence is sufficient only where Council
rules prescribe loss of office for the circumstances. -/
theorem section62_4_5_rule_qualified_absence_causes_cessation
    (c : Section62PermanentDelegateCessation) (h : c.valid)
    (hAbsence : c.absentFromCouncilWithoutPermission)
    (hRules : c.councilRulesPrescribeLossForAbsenceCircumstances) :
    c.ceasesToBePermanentDelegate :=
  h (Or.inr (Or.inr (Or.inr (Or.inr ⟨hAbsence, hRules⟩))))

/-- Loss of confidence without recall does not satisfy section 62(4)(c). -/
def section62_4_confidence_loss_without_recall_countermodel :
    Section62PermanentDelegateCessation where
  ceasesToBePermanentDelegate := False
  provincialLegislatureEligibilityLostOtherThanAppointment := False
  provincialLegislatureEligibilityLostDueToAppointment := False
  becomesCabinetMember := False
  provincialLegislatureConfidenceLost := True
  recalledByNominatingPartyAfterConfidenceLoss := False
  ceasesMembershipOfNominatingParty := False
  recalledByNominatingPartyAfterMembershipLoss := False
  absentFromCouncilWithoutPermission := False
  councilRulesPrescribeLossForAbsenceCircumstances := False

theorem section62_4_confidence_loss_without_recall_is_not_a_ground :
    ¬ section62_4_confidence_loss_without_recall_countermodel.hasConstitutionalCessationGround := by
  simp [Section62PermanentDelegateCessation.hasConstitutionalCessationGround,
    section62_4_confidence_loss_without_recall_countermodel]

/-- The five section 62(4) cessation grounds apply independently to
every permanent delegate in the represented delegate domain. -/
structure Section62UniversalPermanentDelegateCessation (Delegate : Type) where
  cessationFor : Delegate → Section62PermanentDelegateCessation

def Section62UniversalPermanentDelegateCessation.compliant
    {Delegate : Type}
    (c : Section62UniversalPermanentDelegateCessation Delegate) : Prop :=
  ∀ delegate, (c.cessationFor delegate).valid

theorem section62_4_every_ground_terminates_the_delegate
    {Delegate : Type}
    (c : Section62UniversalPermanentDelegateCessation Delegate)
    (h : c.compliant) (delegate : Delegate)
    (hGround : (c.cessationFor delegate).hasConstitutionalCessationGround) :
    (c.cessationFor delegate).ceasesToBePermanentDelegate :=
  (h delegate) hGround

def section62_4_universal_ungrounded_cessation_countermodel :
    Section62UniversalPermanentDelegateCessation Unit where
  cessationFor := fun _ =>
    { ceasesToBePermanentDelegate := True
      provincialLegislatureEligibilityLostOtherThanAppointment := False
      provincialLegislatureEligibilityLostDueToAppointment := False
      becomesCabinetMember := False
      provincialLegislatureConfidenceLost := False
      recalledByNominatingPartyAfterConfidenceLoss := False
      ceasesMembershipOfNominatingParty := False
      recalledByNominatingPartyAfterMembershipLoss := False
      absentFromCouncilWithoutPermission := False
      councilRulesPrescribeLossForAbsenceCircumstances := False }

theorem section62_4_the_clause_does_not_exclude_other_cessation_grounds :
    section62_4_universal_ungrounded_cessation_countermodel.compliant := by
  simp [Section62UniversalPermanentDelegateCessation.compliant,
    Section62PermanentDelegateCessation.valid,
    Section62PermanentDelegateCessation.hasConstitutionalCessationGround,
    section62_4_universal_ungrounded_cessation_countermodel]

/-- Loss of membership in the nominating party alone does not trigger
cessation unless that party recalls the permanent delegate. -/
def section62_4_party_membership_loss_without_recall_countermodel :
    Section62PermanentDelegateCessation where
  ceasesToBePermanentDelegate := True
  provincialLegislatureEligibilityLostOtherThanAppointment := False
  provincialLegislatureEligibilityLostDueToAppointment := False
  becomesCabinetMember := False
  provincialLegislatureConfidenceLost := False
  recalledByNominatingPartyAfterConfidenceLoss := False
  ceasesMembershipOfNominatingParty := True
  recalledByNominatingPartyAfterMembershipLoss := False
  absentFromCouncilWithoutPermission := False
  councilRulesPrescribeLossForAbsenceCircumstances := False

theorem section62_4_party_membership_loss_without_recall_is_not_a_listed_ground :
    ¬ section62_4_party_membership_loss_without_recall_countermodel.hasConstitutionalCessationGround := by
  simp [Section62PermanentDelegateCessation.hasConstitutionalCessationGround,
    section62_4_party_membership_loss_without_recall_countermodel]

/-- Unauthorised absence alone does not trigger cessation unless Council
rules prescribe loss of office for the relevant circumstances. -/
def section62_4_absence_without_rule_countermodel :
    Section62PermanentDelegateCessation where
  ceasesToBePermanentDelegate := True
  provincialLegislatureEligibilityLostOtherThanAppointment := False
  provincialLegislatureEligibilityLostDueToAppointment := False
  becomesCabinetMember := False
  provincialLegislatureConfidenceLost := False
  recalledByNominatingPartyAfterConfidenceLoss := False
  ceasesMembershipOfNominatingParty := False
  recalledByNominatingPartyAfterMembershipLoss := False
  absentFromCouncilWithoutPermission := True
  councilRulesPrescribeLossForAbsenceCircumstances := False

theorem section62_4_absence_without_rule_is_not_a_listed_ground :
    ¬ section62_4_absence_without_rule_countermodel.hasConstitutionalCessationGround := by
  simp [Section62PermanentDelegateCessation.hasConstitutionalCessationGround,
    section62_4_absence_without_rule_countermodel]

/-- Loss of provincial-legislature eligibility caused by appointment as a
permanent delegate is expressly excluded from the first cessation ground. -/
def section62_4_appointment_caused_eligibility_loss_countermodel :
    Section62PermanentDelegateCessation where
  ceasesToBePermanentDelegate := True
  provincialLegislatureEligibilityLostOtherThanAppointment := False
  provincialLegislatureEligibilityLostDueToAppointment := True
  becomesCabinetMember := False
  provincialLegislatureConfidenceLost := False
  recalledByNominatingPartyAfterConfidenceLoss := False
  ceasesMembershipOfNominatingParty := False
  recalledByNominatingPartyAfterMembershipLoss := False
  absentFromCouncilWithoutPermission := False
  councilRulesPrescribeLossForAbsenceCircumstances := False

theorem section62_4_appointment_caused_eligibility_loss_is_not_a_ground :
    ¬ section62_4_appointment_caused_eligibility_loss_countermodel.hasConstitutionalCessationGround := by
  simp [Section62PermanentDelegateCessation.hasConstitutionalCessationGround,
    section62_4_appointment_caused_eligibility_loss_countermodel]

/-- A delegate with none of the five cessation grounds remains a
permanent delegate; absence of a trigger is not itself non-compliance. -/
def section62_4_no_ground_no_cessation_countermodel :
    Section62PermanentDelegateCessation where
  ceasesToBePermanentDelegate := False
  provincialLegislatureEligibilityLostOtherThanAppointment := False
  provincialLegislatureEligibilityLostDueToAppointment := False
  becomesCabinetMember := False
  provincialLegislatureConfidenceLost := False
  recalledByNominatingPartyAfterConfidenceLoss := False
  ceasesMembershipOfNominatingParty := False
  recalledByNominatingPartyAfterMembershipLoss := False
  absentFromCouncilWithoutPermission := False
  councilRulesPrescribeLossForAbsenceCircumstances := False

theorem section62_4_no_ground_does_not_require_cessation :
    section62_4_no_ground_no_cessation_countermodel.valid := by
  simp [Section62PermanentDelegateCessation.valid,
    Section62PermanentDelegateCessation.hasConstitutionalCessationGround,
    section62_4_no_ground_no_cessation_countermodel]

theorem section62_5_vacancies_are_filled_under_national_legislation
    (v : Section62PermanentDelegateVacancy) (h : v.valid)
    (vacancy : v.vacancyExists) :
    v.vacancyFilledInTermsOfNationalLegislation := (h vacancy).2

/-- Positive witness: an existing permanent-delegate vacancy is filled
under the applicable national legislation. -/
def section62_5_vacancy_filling_witness :
    Section62PermanentDelegateVacancy where
  vacancyExists := True
  nationalLegislationGovernsFilling := True
  vacancyFilledInTermsOfNationalLegislation := True

theorem section62_5_vacancy_filling_is_valid :
    section62_5_vacancy_filling_witness.valid := by
  simp [Section62PermanentDelegateVacancy.valid,
    section62_5_vacancy_filling_witness]

/-- Countermodel: a vacancy exists but is not filled under national
legislation. -/
def section62_5_unregulated_vacancy_countermodel :
    Section62PermanentDelegateVacancy where
  vacancyExists := True
  nationalLegislationGovernsFilling := False
  vacancyFilledInTermsOfNationalLegislation := False

theorem section62_5_unregulated_vacancy_is_invalid :
    ¬ section62_5_unregulated_vacancy_countermodel.valid := by
  simp [Section62PermanentDelegateVacancy.valid,
    section62_5_unregulated_vacancy_countermodel]

theorem section62_6_oath_precedes_council_functions_and_tracks_schedule2
    (o : Section62PermanentDelegateOath) (h : o.valid)
    (begins : o.beginsPerformingCouncilFunctions) :
    o.oathOrAffirmationTime < o.firstCouncilFunctionTime ∧
      ((o.swearsFaithfulnessToRepublic ∧ o.swearsObedienceToConstitution) ∨
        (o.affirmsFaithfulnessToRepublic ∧ o.affirmsObedienceToConstitution)) ∧
      o.followsSchedule2 :=
  h begins

/-- Positive witness: a permanent delegate completes the Schedule 2 oath
before performing the first NCOP function. -/
def section62_6_oath_compliance_witness :
    Section62PermanentDelegateOath where
  beginsPerformingCouncilFunctions := True
  oathOrAffirmationTime := 0
  firstCouncilFunctionTime := 1
  swearsFaithfulnessToRepublic := True
  swearsObedienceToConstitution := True
  affirmsFaithfulnessToRepublic := False
  affirmsObedienceToConstitution := False
  followsSchedule2 := True

theorem section62_6_oath_compliance_is_valid :
    section62_6_oath_compliance_witness.valid := by
  simp [Section62PermanentDelegateOath.valid,
    section62_6_oath_compliance_witness]

/-- Countermodel: an oath that omits obedience to the Constitution is
insufficient even when performed before the first function. -/
def section62_6_incomplete_oath_countermodel :
    Section62PermanentDelegateOath where
  beginsPerformingCouncilFunctions := True
  oathOrAffirmationTime := 0
  firstCouncilFunctionTime := 1
  swearsFaithfulnessToRepublic := True
  swearsObedienceToConstitution := False
  affirmsFaithfulnessToRepublic := False
  affirmsObedienceToConstitution := False
  followsSchedule2 := True

theorem section62_6_incomplete_oath_is_invalid :
    ¬ section62_6_incomplete_oath_countermodel.valid := by
  simp [Section62PermanentDelegateOath.valid,
    section62_6_incomplete_oath_countermodel]

/-- The oath rule applies to every permanent delegate, not only one
illustrative appointment. -/
structure Section62UniversalPermanentDelegateOath (Delegate : Type) where
  oathFor : Delegate → Section62PermanentDelegateOath

def Section62UniversalPermanentDelegateOath.compliant
    {Delegate : Type}
    (o : Section62UniversalPermanentDelegateOath Delegate) : Prop :=
  ∀ delegate, (o.oathFor delegate).valid

theorem section62_6_every_permanent_delegate_takes_oath_before_functions
    {Delegate : Type}
    (o : Section62UniversalPermanentDelegateOath Delegate)
    (h : o.compliant) (delegate : Delegate)
    (begins : (o.oathFor delegate).beginsPerformingCouncilFunctions) :
    (o.oathFor delegate).oathOrAffirmationTime <
      (o.oathFor delegate).firstCouncilFunctionTime :=
  (h delegate begins).1

/-- Countermodel: a permanent delegate begins NCOP functions before the
required oath or affirmation is completed. -/
def section62_6_late_oath_countermodel :
    Section62UniversalPermanentDelegateOath Unit where
  oathFor := fun _ =>
    { beginsPerformingCouncilFunctions := True
      oathOrAffirmationTime := 2
      firstCouncilFunctionTime := 1
      swearsFaithfulnessToRepublic := True
      swearsObedienceToConstitution := True
      affirmsFaithfulnessToRepublic := False
      affirmsObedienceToConstitution := False
      followsSchedule2 := True }

theorem section62_6_late_oath_is_not_compliant :
    ¬ section62_6_late_oath_countermodel.compliant := by
  intro h
  have hDelegate := h ()
  simp [Section62PermanentDelegateOath.valid,
    section62_6_late_oath_countermodel] at hDelegate

/-- Section 63(1): the NCOP has a discretionary power to determine
the time and duration of sittings and its recess periods. The word
"may" grants authority; it does not compel the Council to exercise it. -/
structure Section63SittingSchedule where
  councilMayDetermineSittingTimes : Prop
  councilMayDetermineSittingDurations : Prop
  councilMayDetermineRecessPeriods : Prop
  councilActuallyDeterminesSittingTimes : Prop
  councilActuallyDeterminesSittingDurations : Prop
  councilActuallyDeterminesRecessPeriods : Prop

def Section63SittingSchedule.valid (s : Section63SittingSchedule) : Prop :=
  s.councilMayDetermineSittingTimes ∧
  s.councilMayDetermineSittingDurations ∧
  s.councilMayDetermineRecessPeriods ∧
  (s.councilActuallyDeterminesSittingTimes →
    s.councilMayDetermineSittingTimes) ∧
  (s.councilActuallyDeterminesSittingDurations →
    s.councilMayDetermineSittingDurations) ∧
  (s.councilActuallyDeterminesRecessPeriods →
    s.councilMayDetermineRecessPeriods)

/-- Section 63(2): the President may summon an extraordinary NCOP sitting
at any time for special business. -/
structure Section63ExtraordinarySitting where
  extraordinarySittingSummoned : Prop
  summonedByPresident : Prop
  mayBeSummonedAtAnyTime : Prop
  specialBusiness : Prop

def Section63ExtraordinarySitting.valid
    (s : Section63ExtraordinarySitting) : Prop :=
  s.extraordinarySittingSummoned →
    s.summonedByPresident ∧ s.mayBeSummonedAtAnyTime ∧ s.specialBusiness

/-- Section 63(3): an off-seat sitting requires a listed ground and
provision in the Council's rules and orders. -/
structure Section63OffsiteSitting where
  sittingOutsideParliamentSeat : Prop
  publicInterestGround : Prop
  securityGround : Prop
  convenienceGround : Prop
  providedForInCouncilRulesAndOrders : Prop

def Section63OffsiteSitting.valid (s : Section63OffsiteSitting) : Prop :=
  s.sittingOutsideParliamentSeat →
    (s.publicInterestGround ∨ s.securityGround ∨ s.convenienceGround) ∧
    s.providedForInCouncilRulesAndOrders

/-- The Council need not exercise any of the discretionary powers
conferred by section 63(1). -/
def section63_1_no_schedule_determination_countermodel :
    Section63SittingSchedule where
  councilMayDetermineSittingTimes := True
  councilMayDetermineSittingDurations := True
  councilMayDetermineRecessPeriods := True
  councilActuallyDeterminesSittingTimes := False
  councilActuallyDeterminesSittingDurations := False
  councilActuallyDeterminesRecessPeriods := False

theorem section63_1_non_exercise_of_discretion_is_compliant :
    section63_1_no_schedule_determination_countermodel.valid := by
  simp [Section63SittingSchedule.valid,
    section63_1_no_schedule_determination_countermodel]

/-- Positive witness: the Council exercises two of its three calendar powers,
while all three remain permissive and separately authorised. -/
def section63_1_sitting_schedule_exercise_witness : Section63SittingSchedule where
  councilMayDetermineSittingTimes := True
  councilMayDetermineSittingDurations := True
  councilMayDetermineRecessPeriods := True
  councilActuallyDeterminesSittingTimes := True
  councilActuallyDeterminesSittingDurations := False
  councilActuallyDeterminesRecessPeriods := True

theorem section63_1_authorised_schedule_exercise_is_valid :
    section63_1_sitting_schedule_exercise_witness.valid := by
  simp [Section63SittingSchedule.valid,
    section63_1_sitting_schedule_exercise_witness]

/-- Countermodel: actual determination cannot exceed the authority granted
for each distinct calendar subject. -/
def section63_1_unauthorised_calendar_exercise_countermodel :
    Section63SittingSchedule where
  councilMayDetermineSittingTimes := False
  councilMayDetermineSittingDurations := True
  councilMayDetermineRecessPeriods := True
  councilActuallyDeterminesSittingTimes := True
  councilActuallyDeterminesSittingDurations := False
  councilActuallyDeterminesRecessPeriods := False

theorem section63_1_unauthorised_calendar_exercise_is_invalid :
    ¬ section63_1_unauthorised_calendar_exercise_countermodel.valid := by
  simp [Section63SittingSchedule.valid,
    section63_1_unauthorised_calendar_exercise_countermodel]

/-- Section 63(3) applies to every sitting outside the seat of Parliament:
at least one of public interest, security or convenience must ground it,
and it must also be provided for in the Council's rules and orders. -/
structure Section63UniversalOffsiteSitting (Sitting : Type) where
  outsideParliamentSeat : Sitting → Prop
  publicInterestGround : Sitting → Prop
  securityGround : Sitting → Prop
  convenienceGround : Sitting → Prop
  providedForInCouncilRulesAndOrders : Sitting → Prop

def Section63UniversalOffsiteSitting.compliant
    {Sitting : Type} (s : Section63UniversalOffsiteSitting Sitting) : Prop :=
  ∀ sitting, s.outsideParliamentSeat sitting →
    (s.publicInterestGround sitting ∨
      s.securityGround sitting ∨ s.convenienceGround sitting) ∧
    s.providedForInCouncilRulesAndOrders sitting

theorem section63_3_every_offsite_sitting_has_ground_and_rule
    {Sitting : Type} (s : Section63UniversalOffsiteSitting Sitting)
    (h : s.compliant) (sitting : Sitting)
    (hoffsite : s.outsideParliamentSeat sitting) :
    (s.publicInterestGround sitting ∨ s.securityGround sitting ∨
      s.convenienceGround sitting) ∧
      s.providedForInCouncilRulesAndOrders sitting :=
  h sitting hoffsite

def section63_3_offsite_without_ground_countermodel :
    Section63UniversalOffsiteSitting Unit where
  outsideParliamentSeat := fun _ => True
  publicInterestGround := fun _ => False
  securityGround := fun _ => False
  convenienceGround := fun _ => False
  providedForInCouncilRulesAndOrders := fun _ => True

theorem section63_3_offsite_without_ground_is_noncompliant :
    ¬ section63_3_offsite_without_ground_countermodel.compliant := by
  intro h
  have hSitting := h () True.intro
  rcases hSitting.1 with hPublic | hOther
  · exact hPublic
  · rcases hOther with hSecurity | hConvenience
    · exact hSecurity
    · exact hConvenience

def section63_3_offsite_without_rule_countermodel :
    Section63UniversalOffsiteSitting Unit where
  outsideParliamentSeat := fun _ => True
  publicInterestGround := fun _ => True
  securityGround := fun _ => False
  convenienceGround := fun _ => False
  providedForInCouncilRulesAndOrders := fun _ => False

theorem section63_3_offsite_without_rule_is_noncompliant :
    ¬ section63_3_offsite_without_rule_countermodel.compliant := by
  intro h
  have hSitting := h () True.intro
  exact hSitting.2

/-- Positive witness: a universally modelled off-seat sitting has a listed
ground and is provided for in Council rules and orders. -/
def section63_3_compliant_offsite_sitting_witness :
    Section63UniversalOffsiteSitting Unit where
  outsideParliamentSeat := fun _ => True
  publicInterestGround := fun _ => True
  securityGround := fun _ => False
  convenienceGround := fun _ => False
  providedForInCouncilRulesAndOrders := fun _ => True

theorem section63_3_compliant_offsite_sitting_is_valid :
    section63_3_compliant_offsite_sitting_witness.compliant := by
  intro sitting hoffsite
  exact ⟨Or.inl True.intro, True.intro⟩

/-- Section 64(1): the Council elects one Chairperson and two Deputy
Chairpersons from among its delegates. -/
structure Section64PresidingOfficerElection where
  chairpersonElected : Prop
  twoDeputyChairpersonsElected : Prop
  allElectedFromCouncilDelegates : Prop

def Section64PresidingOfficerElection.valid
    (e : Section64PresidingOfficerElection) : Prop :=
  e.chairpersonElected ∧ e.twoDeputyChairpersonsElected ∧
  e.allElectedFromCouncilDelegates

/-- The three constitutionally specified presiding offices. -/
inductive Section64PresidingOffice where
  | chairperson
  | deputyOne
  | deputyTwo
  deriving DecidableEq, Repr

/-- Section 64(1) over the actual three-office domain. Each office is
filled by a Council delegate, and the office-holders are distinct. -/
structure Section64UniversalPresidingOfficerElection (Delegate : Type) where
  isCouncilDelegate : Delegate → Prop
  electedDelegate : Section64PresidingOffice → Delegate

def Section64UniversalPresidingOfficerElection.compliant
    {Delegate : Type}
    (e : Section64UniversalPresidingOfficerElection Delegate) : Prop :=
  (∀ office, e.isCouncilDelegate (e.electedDelegate office)) ∧
  Function.Injective e.electedDelegate

theorem section64_1_every_presiding_office_is_filled_by_a_delegate
    {Delegate : Type}
    (e : Section64UniversalPresidingOfficerElection Delegate)
    (h : e.compliant) (office : Section64PresidingOffice) :
    e.isCouncilDelegate (e.electedDelegate office) :=
  h.1 office

theorem section64_1_three_presiding_officers_are_distinct
    {Delegate : Type}
    (e : Section64UniversalPresidingOfficerElection Delegate)
    (h : e.compliant) :
    Function.Injective e.electedDelegate :=
  h.2

/-- Countermodel: assigning one person to two of the three offices
violates the requirement to elect a Chairperson and two Deputies. -/
def section64_1_duplicate_presiding_officer_countermodel :
    Section64UniversalPresidingOfficerElection Unit where
  isCouncilDelegate := fun _ => True
  electedDelegate := fun _ => ()

theorem section64_1_duplicate_presiding_officer_is_noncompliant :
    ¬ section64_1_duplicate_presiding_officer_countermodel.compliant := by
  intro h
  have hInjective := h.2
  have hEqual : Section64PresidingOffice.chairperson =
      Section64PresidingOffice.deputyOne := by
    apply hInjective
    rfl
  cases hEqual

/-- Section 64(2): the Chairperson and one Deputy are elected from
permanent delegates for five years, unless their delegate terms end sooner. -/
structure Section64FiveYearPresidingTerms where
  chairpersonFromPermanentDelegates : Prop
  oneDeputyFromPermanentDelegates : Prop
  chairpersonTermYears : Nat
  deputyTermYears : Nat
  chairpersonDelegateTermExpiresEarlier : Prop
  deputyDelegateTermExpiresEarlier : Prop

def Section64FiveYearPresidingTerms.valid
    (t : Section64FiveYearPresidingTerms) : Prop :=
  t.chairpersonFromPermanentDelegates ∧
  t.oneDeputyFromPermanentDelegates ∧
  (t.chairpersonTermYears = 5 ∨ t.chairpersonDelegateTermExpiresEarlier) ∧
  (t.deputyTermYears = 5 ∨ t.deputyDelegateTermExpiresEarlier)

/-- A five-year presiding term is bounded by the delegate's own
term. Times are expressed in years from a common epoch. -/
structure Section64PresidingTermEnd where
  electionTime : Nat
  delegateTermEnd : Nat
  officeTermEnd : Nat

def Section64PresidingTermEnd.valid (t : Section64PresidingTermEnd) : Prop :=
  t.electionTime ≤ t.delegateTermEnd ∧
  t.officeTermEnd = min (t.electionTime + 5) t.delegateTermEnd

/-- Section 64(2) requires both the Chairperson and the designated Deputy
to be permanent delegates and to leave office at the earlier of five years
after election or the end of their delegate terms. -/
structure Section64UniversalFiveYearTerms where
  chairpersonIsPermanentDelegate : Prop
  deputyIsPermanentDelegate : Prop
  chairpersonTerm : Section64PresidingTermEnd
  deputyTerm : Section64PresidingTermEnd

def Section64UniversalFiveYearTerms.compliant
    (t : Section64UniversalFiveYearTerms) : Prop :=
  t.chairpersonIsPermanentDelegate ∧
  t.deputyIsPermanentDelegate ∧
  t.chairpersonTerm.valid ∧
  t.deputyTerm.valid

theorem section64_2_chairperson_term_is_earlier_of_five_years_or_delegate_expiry
    (t : Section64UniversalFiveYearTerms) (h : t.compliant) :
    t.chairpersonTerm.officeTermEnd =
      min (t.chairpersonTerm.electionTime + 5)
        t.chairpersonTerm.delegateTermEnd :=
  h.2.2.1.2

theorem section64_2_deputy_term_is_earlier_of_five_years_or_delegate_expiry
    (t : Section64UniversalFiveYearTerms) (h : t.compliant) :
    t.deputyTerm.officeTermEnd =
      min (t.deputyTerm.electionTime + 5)
        t.deputyTerm.delegateTermEnd :=
  h.2.2.2.2

/-- Countermodel: the office cannot continue past a delegate's earlier
term expiry merely because five years have not elapsed. -/
def section64_2_office_outlives_delegate_countermodel :
    Section64PresidingTermEnd where
  electionTime := 0
  delegateTermEnd := 2
  officeTermEnd := 5

theorem section64_2_office_cannot_outlive_delegate_term :
    ¬ section64_2_office_outlives_delegate_countermodel.valid := by
  simp [Section64PresidingTermEnd.valid,
    section64_2_office_outlives_delegate_countermodel]

/-- Section 64(3): the other Deputy serves one year and is succeeded by
a delegate from another province, producing provincial rotation. -/
structure Section64RotatingDeputyTerm where
  otherDeputyTermYears : Nat
  successorFromDifferentProvince : Prop
  everyProvinceRepresentedInTurn : Prop

def Section64RotatingDeputyTerm.valid
    (t : Section64RotatingDeputyTerm) : Prop :=
  t.otherDeputyTermYears = 1 ∧
  t.successorFromDifferentProvince ∧
  t.everyProvinceRepresentedInTurn

/-- Section 64(3) over the open sequence of one-year Deputy
terms: each office-holder is a Council delegate from a province; every
successor comes from a different province; and every province appears in
the succession sequence. -/
structure Section64RotatingDeputyCycle (Province Delegate : Type) where
  isProvince : Province → Prop
  isCouncilDelegate : Delegate → Prop
  provinceOfDelegate : Delegate → Province
  delegateAtTerm : Nat → Delegate
  termLengthYears : Nat → Nat

def Section64RotatingDeputyCycle.compliant
    {Province Delegate : Type}
    (c : Section64RotatingDeputyCycle Province Delegate) : Prop :=
  (∀ term, c.isCouncilDelegate (c.delegateAtTerm term) ∧
    c.isProvince (c.provinceOfDelegate (c.delegateAtTerm term)) ∧
    c.termLengthYears term = 1) ∧
  (∀ term,
    c.provinceOfDelegate (c.delegateAtTerm (term + 1)) ≠
      c.provinceOfDelegate (c.delegateAtTerm term)) ∧
  (∀ province, c.isProvince province →
    ∃ term, c.provinceOfDelegate (c.delegateAtTerm term) = province)

theorem section64_3_each_rotating_deputy_term_is_one_year
    {Province Delegate : Type}
    (c : Section64RotatingDeputyCycle Province Delegate)
    (h : c.compliant) (term : Nat) :
    c.termLengthYears term = 1 :=
  (h.1 term).2.2

theorem section64_3_each_successor_is_from_another_province
    {Province Delegate : Type}
    (c : Section64RotatingDeputyCycle Province Delegate)
    (h : c.compliant) (term : Nat) :
    c.provinceOfDelegate (c.delegateAtTerm (term + 1)) ≠
      c.provinceOfDelegate (c.delegateAtTerm term) :=
  h.2.1 term

theorem section64_3_every_province_appears_in_the_rotation
    {Province Delegate : Type}
    (c : Section64RotatingDeputyCycle Province Delegate)
    (h : c.compliant) (province : Province)
    (hp : c.isProvince province) :
    ∃ term, c.provinceOfDelegate (c.delegateAtTerm term) = province :=
  h.2.2 province hp

/-- A succession that returns the same province at every term is not a
valid rotating-deputy sequence, even if each term lasts one year. -/
def section64_3_same_province_successor_countermodel :
    Section64RotatingDeputyCycle Unit Unit where
  isProvince := fun _ => True
  isCouncilDelegate := fun _ => True
  provinceOfDelegate := fun _ => ()
  delegateAtTerm := fun _ => ()
  termLengthYears := fun _ => 1

theorem section64_3_same_province_successor_is_noncompliant :
    ¬ section64_3_same_province_successor_countermodel.compliant := by
  simp [Section64RotatingDeputyCycle.compliant,
    section64_3_same_province_successor_countermodel]

/-- Section 64(4): the Chief Justice presides over the Chairperson's
election or designates another judge; the Chairperson presides over the
Deputy Chairpersons' elections. -/
structure Section64ElectionPresidingAuthority where
  chiefJusticePresidesOverChairpersonElection : Prop
  chiefJusticeDesignatesAnotherJudge : Prop
  designatedJudgePresidesOverChairpersonElection : Prop
  chairpersonPresidesOverDeputyElections : Prop

def Section64ElectionPresidingAuthority.valid
    (a : Section64ElectionPresidingAuthority) : Prop :=
  (a.chiefJusticePresidesOverChairpersonElection ∨
    (a.chiefJusticeDesignatesAnotherJudge ∧
      a.designatedJudgePresidesOverChairpersonElection)) ∧
  a.chairpersonPresidesOverDeputyElections

/-- Section 64(5): Schedule 3 Part A governs the election procedure. -/
structure Section64Schedule3ElectionProcedure where
  chairpersonElectionUsesSchedule3PartA : Prop
  deputyElectionsUseSchedule3PartA : Prop

def Section64Schedule3ElectionProcedure.valid
    (p : Section64Schedule3ElectionProcedure) : Prop :=
  p.chairpersonElectionUsesSchedule3PartA ∧
  p.deputyElectionsUseSchedule3PartA

/-- Section 64(6): the Council may remove its Chairperson or a Deputy
Chairperson from office. -/
structure Section64RemovalPower where
  councilMayRemoveChairperson : Prop
  councilMayRemoveDeputyChairperson : Prop
  councilActuallyRemovesChairperson : Prop
  councilActuallyRemovesDeputyChairperson : Prop

def Section64RemovalPower.valid (r : Section64RemovalPower) : Prop :=
  r.councilMayRemoveChairperson ∧
  r.councilMayRemoveDeputyChairperson ∧
  (r.councilActuallyRemovesChairperson → r.councilMayRemoveChairperson) ∧
  (r.councilActuallyRemovesDeputyChairperson → r.councilMayRemoveDeputyChairperson)

/-- Section 64(7): the Council may elect additional presiding officers
from among delegates, under its rules and orders, to assist the principal
presiding officers. -/
structure Section64AdditionalPresidingOfficers where
  councilElectsAdditionalOfficer : Prop
  additionalOfficerElectedFromDelegates : Prop
  electionUnderCouncilRulesAndOrders : Prop
  assistsChairpersonAndDeputies : Prop

def Section64AdditionalPresidingOfficers.valid
    (a : Section64AdditionalPresidingOfficers) : Prop :=
  a.councilElectsAdditionalOfficer →
    a.additionalOfficerElectedFromDelegates ∧
    a.electionUnderCouncilRulesAndOrders ∧
    a.assistsChairpersonAndDeputies

/-- Section 65(1): absent a constitutional exception, each of nine
provinces casts one vote through its delegation head; five affirmative
provincial votes carry the question. -/
structure Section65ProvincialDecision where
  noConstitutionalExceptionApplies : Prop
  provinceCount : Nat
  provincesVotingFor : Nat
  oneVotePerProvince : Prop
  voteCastByHeadOfEachDelegation : Prop

def Section65ProvincialDecision.valid
    (v : Section65ProvincialDecision) : Prop :=
  v.noConstitutionalExceptionApplies ∧
  v.provinceCount = 9 ∧
  v.provincesVotingFor ≤ v.provinceCount ∧
  v.oneVotePerProvince ∧
  v.voteCastByHeadOfEachDelegation

def Section65ProvincialDecision.passed
    (v : Section65ProvincialDecision) : Prop :=
  v.valid ∧ v.provincesVotingFor ≥ 5

/-- Section 65(2): an Act passed under either section 76(1) or 76(2)
must provide a uniform mechanism for provincial legislatures to authorise
their delegations to cast provincial votes. -/
structure Section65DelegationAuthorityProcedure where
  ActOfParliamentProvidesProcedure : Prop
  ActPassedUnderSection76_1Or76_2 : Prop
  procedureIsUniform : Prop
  provincialLegislaturesConferAuthorityOnDelegations : Prop

def Section65DelegationAuthorityProcedure.valid
    (p : Section65DelegationAuthorityProcedure) : Prop :=
  p.ActOfParliamentProvidesProcedure ∧
  p.ActPassedUnderSection76_1Or76_2 ∧
  p.procedureIsUniform ∧
  p.provincialLegislaturesConferAuthorityOnDelegations

/-- Universal section 65(2) procedure: the qualifying Act must
provide one uniform conferral mechanism, and that mechanism must cover
every delegation of every provincial legislature. -/
structure Section65UniversalDelegationAuthority
    (Legislature Delegation : Type) where
  ActOfParliamentProvidesProcedure : Prop
  ActPassedUnderSection76_1Or76_2 : Prop
  procedureIsUniform : Prop
  isProvincialLegislature : Legislature → Prop
  isDelegationOf : Legislature → Delegation → Prop
  procedureConfersAuthorityToCastProvincialVote :
    Legislature → Delegation → Prop

def Section65UniversalDelegationAuthority.compliant
    {Legislature Delegation : Type}
    (p : Section65UniversalDelegationAuthority Legislature Delegation) : Prop :=
  p.ActOfParliamentProvidesProcedure ∧
  p.ActPassedUnderSection76_1Or76_2 ∧
  p.procedureIsUniform ∧
  (∀ legislature delegation,
    p.isProvincialLegislature legislature →
    p.isDelegationOf legislature delegation →
    p.procedureConfersAuthorityToCastProvincialVote legislature delegation)

theorem section65_2_every_provincial_delegation_has_uniform_vote_authority_route
    {Legislature Delegation : Type}
    (p : Section65UniversalDelegationAuthority Legislature Delegation)
    (h : p.compliant) (legislature : Legislature) (delegation : Delegation)
    (hl : p.isProvincialLegislature legislature)
    (hd : p.isDelegationOf legislature delegation) :
    p.procedureConfersAuthorityToCastProvincialVote legislature delegation :=
  h.2.2.2 legislature delegation hl hd

/-- Countermodel: a provincial delegation omitted from the statutory
conferral procedure violates section 65(2). -/
def section65_2_omitted_delegation_countermodel :
    Section65UniversalDelegationAuthority Unit Unit where
  ActOfParliamentProvidesProcedure := True
  ActPassedUnderSection76_1Or76_2 := True
  procedureIsUniform := True
  isProvincialLegislature := fun _ => True
  isDelegationOf := fun _ _ => True
  procedureConfersAuthorityToCastProvincialVote := fun _ _ => False

theorem section65_2_every_delegation_must_have_conferral_procedure :
    ¬ section65_2_omitted_delegation_countermodel.compliant := by
  simp [Section65UniversalDelegationAuthority.compliant,
    section65_2_omitted_delegation_countermodel]

/-- Positive witness: a qualifying Act supplies one uniform procedure
that confers voting authority on every covered provincial delegation. -/
def section65_2_uniform_conferral_witness :
    Section65UniversalDelegationAuthority Unit Unit where
  ActOfParliamentProvidesProcedure := True
  ActPassedUnderSection76_1Or76_2 := True
  procedureIsUniform := True
  isProvincialLegislature := fun _ => True
  isDelegationOf := fun _ _ => True
  procedureConfersAuthorityToCastProvincialVote := fun _ _ => True

theorem section65_2_uniform_conferral_witness_is_compliant :
    section65_2_uniform_conferral_witness.compliant := by
  simp [Section65UniversalDelegationAuthority.compliant,
    section65_2_uniform_conferral_witness]

/-- Section 65(1) decision framework. The ordinary nine-province,
one-vote/five-vote rule applies only where no other constitutional
provision governs. If a constitutional exception applies, the exceptional
rule—not the ordinary threshold—is the relevant decision rule. -/
structure Section65DecisionFramework (Province : Type) where
  provinces : List Province
  constitutionalExceptionApplies : Prop
  exceptionalRuleSatisfied : Prop
  voteCastThroughDelegationHead : Province → Prop
  votesInFavour : Province → Bool

def Section65DecisionFramework.ordinaryRuleCompliant
    {Province : Type} (v : Section65DecisionFramework Province) : Prop :=
  v.provinces.length = 9 ∧
  v.provinces.Nodup ∧
  (∀ province, province ∈ v.provinces →
    v.voteCastThroughDelegationHead province)

def Section65DecisionFramework.compliant
    {Province : Type} (v : Section65DecisionFramework Province) : Prop :=
  (v.constitutionalExceptionApplies → v.exceptionalRuleSatisfied) ∧
  (¬ v.constitutionalExceptionApplies → v.ordinaryRuleCompliant)

def Section65DecisionFramework.questionAgreed
    {Province : Type} (v : Section65DecisionFramework Province) : Prop :=
  (v.constitutionalExceptionApplies ∧ v.exceptionalRuleSatisfied) ∨
  (¬ v.constitutionalExceptionApplies ∧ v.ordinaryRuleCompliant ∧
    (v.provinces.filter v.votesInFavour).length ≥ 5)

theorem section65_1_exception_uses_constitutional_rule
    {Province : Type} (v : Section65DecisionFramework Province)
    (hException : v.constitutionalExceptionApplies)
    (h : v.compliant) :
    v.exceptionalRuleSatisfied :=
  h.1 hException

theorem section65_1_ordinary_rule_requires_five_votes
    {Province : Type} (v : Section65DecisionFramework Province)
    (hNoException : ¬ v.constitutionalExceptionApplies)
    (h : v.questionAgreed) :
    (v.provinces.filter v.votesInFavour).length ≥ 5 := by
  rcases h with hExceptional | hOrdinary
  · exact False.elim (hNoException hExceptional.1)
  · exact hOrdinary.2.2

/-- Countermodel: the ordinary five-province threshold is not imposed
where another constitutional decision rule expressly governs. -/
def section65_1_constitutional_exception_countermodel :
    Section65DecisionFramework Nat where
  provinces := []
  constitutionalExceptionApplies := True
  exceptionalRuleSatisfied := True
  voteCastThroughDelegationHead := fun _ => False
  votesInFavour := fun _ => false

theorem section65_1_exception_does_not_require_ordinary_five_vote_rule :
    section65_1_constitutional_exception_countermodel.questionAgreed := by
  simp [Section65DecisionFramework.questionAgreed,
    section65_1_constitutional_exception_countermodel]

/-- Universal section 65(1) voting model. The finite provincial
universe is explicit, duplicate provinces are excluded, every province's
single vote is cast through its delegation head, and the supporting vote
count is computed from the provinces voting in favour. -/
structure Section65UniversalProvincialVoting (Province : Type) where
  provinces : List Province
  noConstitutionalExceptionApplies : Prop
  voteCastThroughDelegationHead : Province → Prop
  votesInFavour : Province → Bool

def Section65UniversalProvincialVoting.valid
    {Province : Type} (v : Section65UniversalProvincialVoting Province) : Prop :=
  v.noConstitutionalExceptionApplies ∧
  v.provinces.length = 9 ∧
  v.provinces.Nodup ∧
  (∀ province, province ∈ v.provinces →
    v.voteCastThroughDelegationHead province)

def Section65UniversalProvincialVoting.supportingProvinceCount
    {Province : Type} (v : Section65UniversalProvincialVoting Province) : Nat :=
  (v.provinces.filter v.votesInFavour).length

def Section65UniversalProvincialVoting.passed
    {Province : Type} (v : Section65UniversalProvincialVoting Province) : Prop :=
  v.valid ∧ v.supportingProvinceCount ≥ 5

theorem section65_1_every_province_casts_one_vote_through_its_delegation_head
    {Province : Type} (v : Section65UniversalProvincialVoting Province)
    (h : v.valid) (province : Province) (hp : province ∈ v.provinces) :
    v.voteCastThroughDelegationHead province :=
  h.2.2.2 province hp

theorem section65_1_question_passes_only_with_five_supporting_provinces
    {Province : Type} (v : Section65UniversalProvincialVoting Province)
    (h : v.passed) :
    v.supportingProvinceCount ≥ 5 :=
  h.2

/-- Four supporting provinces do not pass a Council question, even when
all nine provincial votes are validly cast through delegation heads. -/
def section65_1_four_supporters_countermodel :
    Section65UniversalProvincialVoting Nat where
  provinces := List.range 9
  noConstitutionalExceptionApplies := True
  voteCastThroughDelegationHead := fun _ => True
  votesInFavour := fun province => decide (province < 4)

theorem section65_1_four_supporters_do_not_pass :
    ¬ section65_1_four_supporters_countermodel.passed := by
  intro h
  have hFour : (4 : Nat) ≥ 5 := by
    simpa [Section65UniversalProvincialVoting.supportingProvinceCount,
      section65_1_four_supporters_countermodel,
      show (List.filter (fun province : Nat => decide (province < 4))
        (List.range 9)).length = 4 by decide] using h.2
  have hImpossible : ¬ (4 : Nat) ≥ 5 := by decide
  exact hImpossible hFour

/-- Positive boundary witness: exactly five of the nine provinces vote
in favour, with each vote cast through its delegation head. -/
def section65_1_five_supporters_boundary_witness :
    Section65UniversalProvincialVoting Nat where
  provinces := List.range 9
  noConstitutionalExceptionApplies := True
  voteCastThroughDelegationHead := fun _ => True
  votesInFavour := fun province => decide (province < 5)

theorem section65_1_five_supporters_witness_is_valid :
    section65_1_five_supporters_boundary_witness.valid := by
  constructor
  · trivial
  constructor
  · simp [section65_1_five_supporters_boundary_witness]
  constructor
  · exact List.nodup_range
  · intro province hp
    trivial

theorem section65_1_exactly_five_provinces_pass :
    section65_1_five_supporters_boundary_witness.passed := by
  refine ⟨section65_1_five_supporters_witness_is_valid, ?_⟩
  change 5 ≤ ((List.range 9).filter
    (fun province => decide (province < 5))).length
  have hCount :
      ((List.range 9).filter
        (fun province => decide (province < 5))).length = 5 := by
    decide
  omega

theorem section63_1_council_has_sitting_calendar_discretion
    (s : Section63SittingSchedule) (h : s.valid) :
    s.councilMayDetermineSittingTimes ∧
    s.councilMayDetermineSittingDurations ∧
    s.councilMayDetermineRecessPeriods := ⟨h.1, h.2.1, h.2.2.1⟩

theorem section63_1_any_exercised_calendar_power_is_authorised
    (s : Section63SittingSchedule) (h : s.valid) :
    (s.councilActuallyDeterminesSittingTimes →
      s.councilMayDetermineSittingTimes) ∧
    (s.councilActuallyDeterminesSittingDurations →
      s.councilMayDetermineSittingDurations) ∧
    (s.councilActuallyDeterminesRecessPeriods →
      s.councilMayDetermineRecessPeriods) := ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem section63_2_president_may_summon_extraordinary_sitting
    (s : Section63ExtraordinarySitting) (h : s.valid)
    (summoned : s.extraordinarySittingSummoned) :
    s.summonedByPresident ∧ s.mayBeSummonedAtAnyTime ∧ s.specialBusiness :=
  h summoned

/-- The President's power to summon an extraordinary sitting is
discretionary; the Constitution does not require the President to summon one. -/
def section63_2_no_extraordinary_sitting_countermodel :
    Section63ExtraordinarySitting where
  extraordinarySittingSummoned := False
  summonedByPresident := False
  mayBeSummonedAtAnyTime := True
  specialBusiness := True

theorem section63_2_non_exercise_of_summoning_power_is_compliant :
    section63_2_no_extraordinary_sitting_countermodel.valid := by
  simp [Section63ExtraordinarySitting.valid,
    section63_2_no_extraordinary_sitting_countermodel]

/-- Positive witness: an extraordinary sitting is summoned by the President
for special business, with the constitutional timing permission preserved. -/
def section63_2_presidential_extraordinary_sitting_witness :
    Section63ExtraordinarySitting where
  extraordinarySittingSummoned := True
  summonedByPresident := True
  mayBeSummonedAtAnyTime := True
  specialBusiness := True

theorem section63_2_presidential_extraordinary_sitting_is_valid :
    section63_2_presidential_extraordinary_sitting_witness.valid := by
  simp [Section63ExtraordinarySitting.valid,
    section63_2_presidential_extraordinary_sitting_witness]

/-- Countermodel: an extraordinary sitting outside presidential authority
or unrelated to special business does not satisfy section 63(2). -/
def section63_2_non_presidential_summoning_countermodel :
    Section63ExtraordinarySitting where
  extraordinarySittingSummoned := True
  summonedByPresident := False
  mayBeSummonedAtAnyTime := True
  specialBusiness := True

theorem section63_2_non_presidential_summoning_is_invalid :
    ¬ section63_2_non_presidential_summoning_countermodel.valid := by
  simp [Section63ExtraordinarySitting.valid,
    section63_2_non_presidential_summoning_countermodel]

theorem section63_3_offsite_sitting_requires_ground_and_rules
    (s : Section63OffsiteSitting) (h : s.valid)
    (offsite : s.sittingOutsideParliamentSeat) :
    (s.publicInterestGround ∨ s.securityGround ∨ s.convenienceGround) ∧
      s.providedForInCouncilRulesAndOrders := h offsite

theorem section64_1_elects_chairperson_and_two_deputies
    (e : Section64PresidingOfficerElection) (h : e.valid) :
    e.chairpersonElected ∧ e.twoDeputyChairpersonsElected ∧
      e.allElectedFromCouncilDelegates := h

theorem section64_2_two_presiding_terms_are_five_years_or_shorter_delegate_terms
    (t : Section64FiveYearPresidingTerms) (h : t.valid) :
    (t.chairpersonTermYears = 5 ∨ t.chairpersonDelegateTermExpiresEarlier) ∧
      (t.deputyTermYears = 5 ∨ t.deputyDelegateTermExpiresEarlier) :=
  h.2.2

theorem section64_3_other_deputy_rotates_between_provinces
    (t : Section64RotatingDeputyTerm) (h : t.valid) :
    t.otherDeputyTermYears = 1 ∧ t.successorFromDifferentProvince ∧
      t.everyProvinceRepresentedInTurn := h

theorem section64_4_presiding_authority_for_elections
    (a : Section64ElectionPresidingAuthority) (h : a.valid) :
    (a.chiefJusticePresidesOverChairpersonElection ∨
      (a.chiefJusticeDesignatesAnotherJudge ∧
        a.designatedJudgePresidesOverChairpersonElection)) ∧
      a.chairpersonPresidesOverDeputyElections := h

theorem section64_5_elections_follow_schedule3_part_a
    (p : Section64Schedule3ElectionProcedure) (h : p.valid) :
    p.chairpersonElectionUsesSchedule3PartA ∧
      p.deputyElectionsUseSchedule3PartA := h

theorem section64_6_council_may_remove_presiding_officers
    (r : Section64RemovalPower) (h : r.valid) :
    r.councilMayRemoveChairperson ∧ r.councilMayRemoveDeputyChairperson :=
  ⟨h.1, h.2.1⟩

def section64_6_no_removal_countermodel : Section64RemovalPower where
  councilMayRemoveChairperson := True
  councilMayRemoveDeputyChairperson := True
  councilActuallyRemovesChairperson := False
  councilActuallyRemovesDeputyChairperson := False

theorem section64_6_non_exercise_of_removal_power_is_compliant :
    section64_6_no_removal_countermodel.valid := by
  simp [Section64RemovalPower.valid, section64_6_no_removal_countermodel]

/-- Positive witness: the Council may exercise either or both removal
powers; each actual removal remains within the corresponding authority. -/
def section64_6_authorised_removal_witness : Section64RemovalPower where
  councilMayRemoveChairperson := True
  councilMayRemoveDeputyChairperson := True
  councilActuallyRemovesChairperson := True
  councilActuallyRemovesDeputyChairperson := False

theorem section64_6_authorised_removal_is_valid :
    section64_6_authorised_removal_witness.valid := by
  simp [Section64RemovalPower.valid,
    section64_6_authorised_removal_witness]

/-- Countermodel: an actual Chairperson removal cannot occur where the
Council lacks the corresponding removal authority. -/
def section64_6_unauthorised_removal_countermodel : Section64RemovalPower where
  councilMayRemoveChairperson := False
  councilMayRemoveDeputyChairperson := True
  councilActuallyRemovesChairperson := True
  councilActuallyRemovesDeputyChairperson := False

theorem section64_6_unauthorised_removal_is_invalid :
    ¬ section64_6_unauthorised_removal_countermodel.valid := by
  simp [Section64RemovalPower.valid,
    section64_6_unauthorised_removal_countermodel]

theorem section64_7_additional_presiding_officers_are_rule_bound
    (a : Section64AdditionalPresidingOfficers) (h : a.valid)
    (elects : a.councilElectsAdditionalOfficer) :
    a.additionalOfficerElectedFromDelegates ∧
      a.electionUnderCouncilRulesAndOrders ∧
      a.assistsChairpersonAndDeputies := h elects

def section64_7_no_additional_officer_elected_countermodel :
    Section64AdditionalPresidingOfficers where
  councilElectsAdditionalOfficer := False
  additionalOfficerElectedFromDelegates := False
  electionUnderCouncilRulesAndOrders := False
  assistsChairpersonAndDeputies := False

theorem section64_7_non_exercise_of_additional_election_power_is_compliant :
    section64_7_no_additional_officer_elected_countermodel.valid := by
  intro hElected
  exact False.elim hElected

/-- Positive witness: an additional officer is elected from the delegates,
under Council rules and orders, to assist the principal presiding officers. -/
def section64_7_rule_compliant_additional_officer_witness :
    Section64AdditionalPresidingOfficers where
  councilElectsAdditionalOfficer := True
  additionalOfficerElectedFromDelegates := True
  electionUnderCouncilRulesAndOrders := True
  assistsChairpersonAndDeputies := True

theorem section64_7_rule_compliant_additional_officer_is_valid :
    section64_7_rule_compliant_additional_officer_witness.valid := by
  simp [Section64AdditionalPresidingOfficers.valid,
    section64_7_rule_compliant_additional_officer_witness]

/-- Countermodel: election of an additional presiding officer without
provision in Council rules and orders is noncompliant. -/
def section64_7_election_without_rules_countermodel :
    Section64AdditionalPresidingOfficers where
  councilElectsAdditionalOfficer := True
  additionalOfficerElectedFromDelegates := True
  electionUnderCouncilRulesAndOrders := False
  assistsChairpersonAndDeputies := True

theorem section64_7_election_without_rules_is_invalid :
    ¬ section64_7_election_without_rules_countermodel.valid := by
  simp [Section64AdditionalPresidingOfficers.valid,
    section64_7_election_without_rules_countermodel]

theorem section65_1_provincial_vote_requires_five_of_nine
    (v : Section65ProvincialDecision) (h : v.passed) :
    v.provincesVotingFor ≥ 5 ∧ v.provinceCount = 9 :=
  ⟨h.2, h.1.2.1⟩

theorem section65_2_uniform_delegation_authority_procedure
    (p : Section65DelegationAuthorityProcedure) (h : p.valid) :
    p.procedureIsUniform ∧
      p.provincialLegislaturesConferAuthorityOnDelegations :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- Ontology: `ZA-CONST:Procedure` and `ZA-CONST:LegalNorm`. The Constitution distinguishes four principal legislative routes. -/
inductive BillProcedure where
  | constitutionalAmendment
  | ordinaryBillNotAffectingProvinces
  | ordinaryBillAffectingProvinces
  | moneyBill
  deriving DecidableEq, Repr

def principalBillProcedures : List BillProcedure :=
  [ .constitutionalAmendment, .ordinaryBillNotAffectingProvinces
  , .ordinaryBillAffectingProvinces, .moneyBill ]

theorem parliament_has_four_principal_bill_routes :
    principalBillProcedures.length = 4 := by rfl

/-- Section 44: national legislative competence is constitutionally bounded;
the National Assembly and NCOP have different roles in the law-making route. -/
structure NationalLegislativeCompetence where
  parliamentBoundByConstitution : Prop
  assemblyMayAmendConstitution : Prop
  assemblyMayLegislateWithinConstitutionalCompetence : Prop
  councilParticipatesInConstitutionalAmendments : Prop
  councilParticipatesInProvincialFunctionalAreaLegislation : Prop
  councilConsidersOtherAssemblyLegislation : Prop
  nationalAssemblyMayAssignLegislativePowersToAnotherSphere : Prop
  constitutionalAmendmentPowerNeverAssigned : Prop
  schedule4IncidentalLegislationTreatedAsSchedule4 : Prop
  schedule5InterventionProposed : Prop
  schedule5InterventionGroundsSatisfied : Prop
  schedule5InterventionNecessary : Prop
  schedule5InterventionUsesSection76Procedure : Prop

def NationalLegislativeCompetence.withinConstitution
    (c : NationalLegislativeCompetence) : Prop :=
  c.parliamentBoundByConstitution ∧
  c.assemblyMayAmendConstitution ∧
  c.assemblyMayLegislateWithinConstitutionalCompetence ∧
  c.councilParticipatesInConstitutionalAmendments ∧
  c.councilParticipatesInProvincialFunctionalAreaLegislation ∧
  c.councilConsidersOtherAssemblyLegislation ∧
  (c.nationalAssemblyMayAssignLegislativePowersToAnotherSphere →
    c.constitutionalAmendmentPowerNeverAssigned) ∧
  c.schedule4IncidentalLegislationTreatedAsSchedule4 ∧
  (c.schedule5InterventionProposed →
    c.schedule5InterventionGroundsSatisfied ∧
    c.schedule5InterventionNecessary ∧
    c.schedule5InterventionUsesSection76Procedure)

/-- Section 44(3): either reasonable necessity or incidence to the
effective exercise of a power concerning a Schedule 4 matter supplies the
specified connection. The alternatives are not made cumulative. -/
inductive Schedule4IncidentalLegislationBasis where
  | reasonablyNecessaryForEffectiveExercise
  | incidentalToEffectiveExercise
  deriving DecidableEq, Repr

/-- The underlying power must concern a Schedule 4 matter. The selected
basis determines which of the two alternative relationship predicates is
required; the consequence is the Schedule 4 classification for all purposes. -/
structure Section44Schedule4IncidentalLegislation where
  underlyingPowerConcernsSchedule4Matter : Prop
  basis : Schedule4IncidentalLegislationBasis
  reasonablyNecessaryForEffectiveExercise : Prop
  incidentalToEffectiveExercise : Prop
  treatedForAllPurposesAsSchedule4Legislation : Prop

def Section44Schedule4IncidentalLegislation.valid
    (i : Section44Schedule4IncidentalLegislation) : Prop :=
  i.underlyingPowerConcernsSchedule4Matter ∧
  (i.basis = .reasonablyNecessaryForEffectiveExercise →
    i.reasonablyNecessaryForEffectiveExercise) ∧
  (i.basis = .incidentalToEffectiveExercise →
    i.incidentalToEffectiveExercise) ∧
  i.treatedForAllPurposesAsSchedule4Legislation

theorem section44_3_underlying_power_concerns_schedule4
    (i : Section44Schedule4IncidentalLegislation) (h : i.valid) :
    i.underlyingPowerConcernsSchedule4Matter := h.1

theorem section44_3_reasonably_necessary_basis_is_preserved
    (i : Section44Schedule4IncidentalLegislation) (h : i.valid)
    (hBasis : i.basis = .reasonablyNecessaryForEffectiveExercise) :
    i.reasonablyNecessaryForEffectiveExercise := h.2.1 hBasis

theorem section44_3_incidental_basis_is_preserved
    (i : Section44Schedule4IncidentalLegislation) (h : i.valid)
    (hBasis : i.basis = .incidentalToEffectiveExercise) :
    i.incidentalToEffectiveExercise := h.2.2.1 hBasis

theorem section44_3_legislation_treated_as_schedule4_for_all_purposes
    (i : Section44Schedule4IncidentalLegislation) (h : i.valid) :
    i.treatedForAllPurposesAsSchedule4Legislation := h.2.2.2

theorem section44_3_basis_is_one_of_the_two_alternatives
    (i : Section44Schedule4IncidentalLegislation) :
    i.basis = .reasonablyNecessaryForEffectiveExercise ∨
      i.basis = .incidentalToEffectiveExercise := by
  cases i.basis <;> simp

/-- Section 44(4): the constitutional constraint applies when Parliament
exercises its legislative authority. The text's three propositions remain
distinct: the exclusive stated source of binding, action in accordance with
the Constitution, and action within its limits. -/
structure ParliamentSection44ConstitutionalConstraint where
  exercisingLegislativeAuthority : Prop
  boundOnlyByTheConstitution : Prop
  mustActInAccordanceWithTheConstitution : Prop
  mustActWithinTheLimitsOfTheConstitution : Prop

def ParliamentSection44ConstitutionalConstraint.valid
    (c : ParliamentSection44ConstitutionalConstraint) : Prop :=
  c.exercisingLegislativeAuthority →
    c.boundOnlyByTheConstitution ∧
    c.mustActInAccordanceWithTheConstitution ∧
    c.mustActWithinTheLimitsOfTheConstitution

theorem section44_4_parliament_bound_only_by_constitution
    (c : ParliamentSection44ConstitutionalConstraint)
    (h : c.valid) (hExercise : c.exercisingLegislativeAuthority) :
    c.boundOnlyByTheConstitution := (h hExercise).1

theorem section44_4_parliament_must_act_in_accordance
    (c : ParliamentSection44ConstitutionalConstraint)
    (h : c.valid) (hExercise : c.exercisingLegislativeAuthority) :
    c.mustActInAccordanceWithTheConstitution := (h hExercise).2.1

theorem section44_4_parliament_must_act_within_constitutional_limits
    (c : ParliamentSection44ConstitutionalConstraint)
    (h : c.valid) (hExercise : c.exercisingLegislativeAuthority) :
    c.mustActWithinTheLimitsOfTheConstitution := (h hExercise).2.2

/-- Section 44(1): distinct legislative powers conferred on the National
Assembly and the National Council of Provinces. The scope qualifiers and
cross-references remain explicit; this declaration does not expand sections
74–76 or the Schedules. -/
structure NationalAssemblySection44Powers where
  mayAmendConstitution : Prop
  mayPassLegislationOnAnyMatter : Prop
  schedule4FunctionalAreasIncluded : Prop
  schedule5FunctionalAreasExcludedExceptWhereSubsection2PermitsIntervention : Prop
  mayAssignLegislativePowersToLegislativeBodyInAnotherSphere : Prop
  assignmentExcludesConstitutionalAmendmentPower : Prop

def NationalAssemblySection44Powers.valid
    (p : NationalAssemblySection44Powers) : Prop :=
  p.mayAmendConstitution ∧
  p.mayPassLegislationOnAnyMatter ∧
  p.schedule4FunctionalAreasIncluded ∧
  p.schedule5FunctionalAreasExcludedExceptWhereSubsection2PermitsIntervention ∧
  (p.mayAssignLegislativePowersToLegislativeBodyInAnotherSphere →
    p.assignmentExcludesConstitutionalAmendmentPower)

theorem section44_1_1_assembly_may_amend_constitution
    (p : NationalAssemblySection44Powers) (h : p.valid) :
    p.mayAmendConstitution := h.1

theorem section44_1_2_assembly_legislative_power_is_schedule_qualified
    (p : NationalAssemblySection44Powers) (h : p.valid) :
    p.mayPassLegislationOnAnyMatter ∧
      p.schedule4FunctionalAreasIncluded ∧
      p.schedule5FunctionalAreasExcludedExceptWhereSubsection2PermitsIntervention :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

theorem section44_1_2_includes_schedule4_functional_areas
    (p : NationalAssemblySection44Powers) (h : p.valid) :
    p.schedule4FunctionalAreasIncluded :=
  h.2.2.1

theorem section44_1_2_excludes_schedule5_subject_to_subsection2
    (p : NationalAssemblySection44Powers) (h : p.valid) :
    p.schedule5FunctionalAreasExcludedExceptWhereSubsection2PermitsIntervention :=
  h.2.2.2.1

theorem section44_1_3_assignment_excludes_amendment_power
    (p : NationalAssemblySection44Powers) (hAssign :
      p.mayAssignLegislativePowersToLegislativeBodyInAnotherSphere)
    (h : p.valid) :
    p.assignmentExcludesConstitutionalAmendmentPower := h.2.2.2.2 hAssign

/-- Countermodel: the National Assembly cannot assign its constitutional
amendment power to a legislative body in another sphere. -/
def section44_1_3_assigns_amendment_power_countermodel :
    NationalAssemblySection44Powers where
  mayAmendConstitution := True
  mayPassLegislationOnAnyMatter := True
  schedule4FunctionalAreasIncluded := True
  schedule5FunctionalAreasExcludedExceptWhereSubsection2PermitsIntervention := True
  mayAssignLegislativePowersToLegislativeBodyInAnotherSphere := True
  assignmentExcludesConstitutionalAmendmentPower := False

theorem section44_1_3_amendment_power_assignment_is_invalid :
    ¬ section44_1_3_assigns_amendment_power_countermodel.valid := by
  intro h
  exact h.2.2.2.2 True.intro

/-- The NCOP's three section 44(1)(b) powers are kept separate, including
their respective sections 74, 76 and 75 procedural references. -/
structure NCOPSection44Powers where
  mayParticipateInConstitutionalAmendmentUnderSection74 : Prop
  mayPassSchedule4AndOtherSection76LegislationUnderSection76 : Prop
  mayConsiderOtherAssemblyLegislationUnderSection75 : Prop

def NCOPSection44Powers.valid (p : NCOPSection44Powers) : Prop :=
  p.mayParticipateInConstitutionalAmendmentUnderSection74 ∧
  p.mayPassSchedule4AndOtherSection76LegislationUnderSection76 ∧
  p.mayConsiderOtherAssemblyLegislationUnderSection75

theorem section44_1_4_ncop_participates_under_section74
    (p : NCOPSection44Powers) (h : p.valid) :
    p.mayParticipateInConstitutionalAmendmentUnderSection74 := h.1

theorem section44_1_5_ncop_passes_section76_legislation
    (p : NCOPSection44Powers) (h : p.valid) :
    p.mayPassSchedule4AndOtherSection76LegislationUnderSection76 := h.2.1

theorem section44_1_6_ncop_considers_section75_legislation
    (p : NCOPSection44Powers) (h : p.valid) :
    p.mayConsiderOtherAssemblyLegislationUnderSection75 := h.2.2

/-- Section 44(2): the five alternative grounds expressly listed for
national intervention in a Schedule 5 functional area. -/
inductive Schedule5InterventionGround where
  | nationalSecurity
  | economicUnity
  | essentialNationalStandards
  | minimumServiceStandards
  | preventUnreasonableProvincialPrejudice
  deriving DecidableEq, Repr

def section44Schedule5InterventionGrounds : List Schedule5InterventionGround :=
  [ .nationalSecurity, .economicUnity, .essentialNationalStandards
  , .minimumServiceStandards, .preventUnreasonableProvincialPrejudice ]

theorem section44_has_five_schedule5_intervention_grounds :
    section44Schedule5InterventionGrounds.length = 5 := by rfl

theorem section44_every_schedule5_intervention_ground_is_listed :
    ∀ ground : Schedule5InterventionGround,
      ground ∈ section44Schedule5InterventionGrounds := by
  intro ground
  cases ground <;> simp [section44Schedule5InterventionGrounds]

/-- Section 44(2) preserves the permissive "may", the Schedule 5 subject
matter, the section 76(1) legislative route, the necessity condition, and
the five listed grounds. For the fifth ground, both provincial
unreasonableness and prejudice to another province or the country are
represented separately. -/
inductive ParliamentSchedule5InterventionModality where
  | may
  deriving DecidableEq, Repr

structure ParliamentSchedule5Intervention where
  modality : ParliamentSchedule5InterventionModality
  matterFallsWithinSchedule5 : Prop
  legislationPassedInAccordanceWithSection76_1 : Prop
  interventionIsNecessary : Prop
  ground : Schedule5InterventionGround
  provincialActionIsUnreasonable : Prop
  provincialActionPrejudicesAnotherProvinceOrCountry : Prop

def ParliamentSchedule5Intervention.valid
    (i : ParliamentSchedule5Intervention) : Prop :=
  i.modality = .may ∧
  i.matterFallsWithinSchedule5 ∧
  i.legislationPassedInAccordanceWithSection76_1 ∧
  i.interventionIsNecessary ∧
  (i.ground = .preventUnreasonableProvincialPrejudice →
    i.provincialActionIsUnreasonable ∧
    i.provincialActionPrejudicesAnotherProvinceOrCountry)

theorem section44_2_preserves_permissive_may
    (i : ParliamentSchedule5Intervention) (h : i.valid) :
    i.modality = .may := h.1

theorem section44_2_is_limited_to_schedule5_matter
    (i : ParliamentSchedule5Intervention) (h : i.valid) :
    i.matterFallsWithinSchedule5 := h.2.1

theorem section44_2_requires_section76_1_route
    (i : ParliamentSchedule5Intervention) (h : i.valid) :
    i.legislationPassedInAccordanceWithSection76_1 := h.2.2.1

theorem section44_2_requires_necessity
    (i : ParliamentSchedule5Intervention) (h : i.valid) :
    i.interventionIsNecessary := h.2.2.2.1

theorem section44_2_fifth_ground_requires_unreasonable_prejudicial_action
    (i : ParliamentSchedule5Intervention) (h : i.valid)
    (hGround : i.ground = .preventUnreasonableProvincialPrejudice) :
    i.provincialActionIsUnreasonable ∧
      i.provincialActionPrejudicesAnotherProvinceOrCountry :=
  h.2.2.2.2 hGround

/-- Countermodel: section 44(2) cannot authorise national intervention in a
matter outside Schedule 5. -/
def section44_2_omits_schedule5_subject : ParliamentSchedule5Intervention where
  modality := .may
  matterFallsWithinSchedule5 := False
  legislationPassedInAccordanceWithSection76_1 := True
  interventionIsNecessary := True
  ground := .nationalSecurity
  provincialActionIsUnreasonable := False
  provincialActionPrejudicesAnotherProvinceOrCountry := False

theorem section44_2_schedule5_subject_cannot_be_omitted :
    ¬ section44_2_omits_schedule5_subject.valid := by
  intro h
  exact h.2.1

/-- Countermodel: a Schedule 5 intervention outside the section 76(1)
legislative route does not satisfy section 44(2). -/
def section44_2_omits_section76_1_route : ParliamentSchedule5Intervention where
  modality := .may
  matterFallsWithinSchedule5 := True
  legislationPassedInAccordanceWithSection76_1 := False
  interventionIsNecessary := True
  ground := .nationalSecurity
  provincialActionIsUnreasonable := False
  provincialActionPrejudicesAnotherProvinceOrCountry := False

theorem section44_2_section76_1_route_cannot_be_omitted :
    ¬ section44_2_omits_section76_1_route.valid := by
  intro h
  exact h.2.2.1

/-- Countermodel: a listed ground alone does not dispense with the express
necessity condition in section 44(2). -/
def section44_2_omits_necessity : ParliamentSchedule5Intervention where
  modality := .may
  matterFallsWithinSchedule5 := True
  legislationPassedInAccordanceWithSection76_1 := True
  interventionIsNecessary := False
  ground := .nationalSecurity
  provincialActionIsUnreasonable := False
  provincialActionPrejudicesAnotherProvinceOrCountry := False

theorem section44_2_necessity_cannot_be_omitted :
    ¬ section44_2_omits_necessity.valid := by
  intro h
  exact h.2.2.2.1

/-- Countermodel: the fifth ground requires both unreasonable provincial
action and prejudice; neither predicate can stand in for the other. -/
def section44_2_omits_fifth_ground_requirements : ParliamentSchedule5Intervention where
  modality := .may
  matterFallsWithinSchedule5 := True
  legislationPassedInAccordanceWithSection76_1 := True
  interventionIsNecessary := True
  ground := .preventUnreasonableProvincialPrejudice
  provincialActionIsUnreasonable := False
  provincialActionPrejudicesAnotherProvinceOrCountry := False

theorem section44_2_fifth_ground_requirements_cannot_be_omitted :
    ¬ section44_2_omits_fifth_ground_requirements.valid := by
  intro h
  have hFifth := h.2.2.2.2 rfl
  exact hFifth.1

/-- Section 44(3) boundary witness: reasonable necessity alone is sufficient;
incidence is not a cumulative requirement. -/
def section44_3_reasonably_necessary_only_witness :
    Section44Schedule4IncidentalLegislation where
  underlyingPowerConcernsSchedule4Matter := True
  basis := .reasonablyNecessaryForEffectiveExercise
  reasonablyNecessaryForEffectiveExercise := True
  incidentalToEffectiveExercise := False
  treatedForAllPurposesAsSchedule4Legislation := True

theorem section44_3_reasonably_necessary_alternative_is_sufficient :
    section44_3_reasonably_necessary_only_witness.valid := by
  constructor
  · exact True.intro
  · constructor
    · intro _
      exact True.intro
    · constructor
      · intro hBasis
        cases hBasis
      · exact True.intro

/-- Section 44(3) boundary witness: incidence alone is sufficient; reasonable
necessity is not a cumulative requirement. -/
def section44_3_incidental_only_witness :
    Section44Schedule4IncidentalLegislation where
  underlyingPowerConcernsSchedule4Matter := True
  basis := .incidentalToEffectiveExercise
  reasonablyNecessaryForEffectiveExercise := False
  incidentalToEffectiveExercise := True
  treatedForAllPurposesAsSchedule4Legislation := True

theorem section44_3_incidental_alternative_is_sufficient :
    section44_3_incidental_only_witness.valid := by
  constructor
  · exact True.intro
  · constructor
    · intro hBasis
      cases hBasis
    · constructor
      · intro _
        exact True.intro
      · exact True.intro

/-- Section 44(4) is triggered by exercise of legislative authority; it does
not impose its exercise-specific conditions where no exercise occurs. -/
def section44_4_no_exercise_boundary :
    ParliamentSection44ConstitutionalConstraint where
  exercisingLegislativeAuthority := False
  boundOnlyByTheConstitution := False
  mustActInAccordanceWithTheConstitution := False
  mustActWithinTheLimitsOfTheConstitution := False

theorem section44_4_no_exercise_does_not_trigger_exercise_conditions :
    section44_4_no_exercise_boundary.valid := by
  intro hExercise
  cases hExercise

/-- Section 53(1): default National Assembly quorum and voting rule. -/
structure AssemblyVote where
  billOrBillAmendment : Bool
  membersPresent : Nat
  totalMembers : Nat
  votesFor : Nat
  votesAgainst : Nat

def AssemblyVote.quorumSatisfied (v : AssemblyVote) : Prop :=
  if v.billOrBillAmendment then
    v.membersPresent * 2 > v.totalMembers
  else
    v.membersPresent * 3 ≥ v.totalMembers

def AssemblyVote.passedByMajorityOfVotesCast (v : AssemblyVote) : Prop :=
  v.votesFor > v.votesAgainst

/-- Section 59: the National Assembly must facilitate public involvement and
conduct business openly, subject to the constitutional qualification for
reasonable access controls and justified exclusion. -/
structure AssemblyPublicParticipation where
  publicInvolvementFacilitated : Prop
  meaningfulOpportunityProvided : Prop
  measuresEnableUseOfOpportunity : Prop
  businessConductedOpenly : Prop
  sittingsPublic : Prop
  committeeSittingsPublic : Prop
  accessControlsReasonable : Prop
  publicExcludedFromCommittee : Prop
  exclusionOfPublicFromCommitteeReasonableAndJustifiable : Prop


/-! ## House composition, privileges and parliamentary administration -/

/-- LEGACY aggregate for section 47. It is retained for compatibility only;
the clause-specific Section47MembershipEligibility, Section47CandidacyPermission,
Section47MembershipLoss and Section47VacancyFilling structures are the operative
source mappings. Some older aggregate fields are broader approximations and
must not be read as additional constitutional disqualifications. -/
structure NationalAssemblyMemberEligibility where
  southAfricanCitizen : Prop
  qualifiedToVoteForAssembly : Prop
  stateEmployeeOrAppointeeForRemuneration : Prop
  isPresidentDeputyPresidentMinisterOrDeputyMinister : Prop
  otherCompatibleOfficeBearerDeclaredByNationalLegislation : Prop
  exceptionUnderNationalLegislation : Prop
  unrehabilitatedInsolvent : Prop
  declaredOfUnsoundMindByCourt : Prop
  servingSentenceExceeding12MonthsWithoutFineOption : Prop
  appealPendingOrSentenceSetAsideOrReduced : Prop
  fiveYearsSinceSentenceCompleted : Prop
  memberOfNCOPOrProvincialLegislatureOrMunicipalCouncil : Prop
  nationalLegislationPermitsCandidateDespiteStateServiceOrIncompatibleMembership : Prop
  nationalLegislationProvidesAdditionalDisqualifications : Prop

def NationalAssemblyMemberEligibility.eligible
    (m : NationalAssemblyMemberEligibility) : Prop :=
  m.southAfricanCitizen ∧ m.qualifiedToVoteForAssembly ∧
  (¬ m.stateEmployeeOrAppointeeForRemuneration ∨
    m.isPresidentDeputyPresidentMinisterOrDeputyMinister ∨
    m.otherCompatibleOfficeBearerDeclaredByNationalLegislation ∨
    m.exceptionUnderNationalLegislation) ∧
  ¬ m.unrehabilitatedInsolvent ∧
  ¬ m.declaredOfUnsoundMindByCourt ∧
  ¬ m.memberOfNCOPOrProvincialLegislatureOrMunicipalCouncil ∧
  (¬ m.servingSentenceExceeding12MonthsWithoutFineOption ∨
    m.appealPendingOrSentenceSetAsideOrReduced ∨
    m.fiveYearsSinceSentenceCompleted)

/-- Section 47(2): national legislation may permit candidacy despite
the state-service and incompatible-membership exclusions, subject to limits. -/
def NationalAssemblyMemberEligibility.mayStandAsCandidate
    (m : NationalAssemblyMemberEligibility) : Prop :=
  m.eligible ∨
  (m.nationalLegislationPermitsCandidateDespiteStateServiceOrIncompatibleMembership ∧
    m.southAfricanCitizen ∧ m.qualifiedToVoteForAssembly ∧
    ¬ m.unrehabilitatedInsolvent ∧ ¬ m.declaredOfUnsoundMindByCourt ∧
    (¬ m.servingSentenceExceeding12MonthsWithoutFineOption ∨
      m.appealPendingOrSentenceSetAsideOrReduced ∨
      m.fiveYearsSinceSentenceCompleted))

/-- Section 47(3)–(4): membership ends on ineligibility, specified
unauthorised absence or departure from the nominating party; vacancies are
filled under national legislation. -/
structure AssemblyMembershipLoss where
  ceasesToBeEligible : Prop
  absentWithoutPermissionInDisqualifyingCircumstances : Prop
  ceasesToBeNominatingPartyMember : Prop
  membershipLost : Prop
  vacancyFilledUnderNationalLegislation : Prop

def AssemblyMembershipLoss.valid (m : AssemblyMembershipLoss) : Prop :=
  ((m.ceasesToBeEligible ∨
    m.absentWithoutPermissionInDisqualifyingCircumstances ∨
    m.ceasesToBeNominatingPartyMember) → m.membershipLost) ∧
  (m.membershipLost → m.vacancyFilledUnderNationalLegislation)

/-- Section 50: early dissolution is mandatory only after a majority
resolution and three years since election; an Acting President must dissolve
if a presidential vacancy remains unfilled for 30 days. -/
structure NationalAssemblyDissolution where
  resolutionToDissolve : Prop
  votesForResolution : Nat
  totalAssemblyMembers : Nat
  yearsSinceElection : Nat
  presidentMustDissolve : Prop
  presidentialOfficeVacant : Prop
  noPresidentElectedWithin30Days : Prop
  actingPresidentMustDissolve : Prop

def NationalAssemblyDissolution.valid
    (d : NationalAssemblyDissolution) : Prop :=
  (d.presidentMustDissolve →
    d.resolutionToDissolve ∧
    d.votesForResolution * 2 > d.totalAssemblyMembers ∧
    d.yearsSinceElection ≥ 3) ∧
  (d.actingPresidentMustDissolve →
    d.presidentialOfficeVacant ∧ d.noPresidentElectedWithin30Days)

/-- Section 65(2): national legislation provides a uniform procedure for
provincial legislatures to confer voting authority on their delegations. -/
structure NCOPDelegationVotingAuthority where
  procedureProvidedByActOfParliament : Prop
  ActPassedUnderSection76_1_or_2 : Prop
  procedureUniformAcrossProvinces : Prop
  provincialLegislatureConfersAuthorityOnDelegation : Prop

def NCOPDelegationVotingAuthority.valid
    (v : NCOPDelegationVotingAuthority) : Prop :=
  v.procedureProvidedByActOfParliament ∧
  v.ActPassedUnderSection76_1_or_2 ∧
  v.procedureUniformAcrossProvinces ∧
  v.provincialLegislatureConfersAuthorityOnDelegation

/-- Section 49–50: Assembly term and dissolution trigger the general
election process, with the caretaker period ending at the next Assembly. -/
structure NationalAssemblyTerm where
  termYears : Nat
  termEndsOrAssemblyDissolved : Prop
  presidentCallsElectionByProclamation : Prop
  electionWithinDays : Nat
  assemblyContinuesUntilNextElection : Prop
  electionResultNotDeclaredWithinSection190Period : Prop
  electionSetAsideByCourt : Prop
  presidentCallsRepeatElectionWithin90Days : Prop
  assemblyDissolvedUnderSection50 : Prop

def NationalAssemblyTerm.valid (t : NationalAssemblyTerm) : Prop :=
  t.termYears = 5 ∧
  (t.termEndsOrAssemblyDissolved →
    t.presidentCallsElectionByProclamation ∧ t.electionWithinDays ≤ 90) ∧
  ((t.electionResultNotDeclaredWithinSection190Period ∨
    t.electionSetAsideByCourt) →
    t.presidentCallsRepeatElectionWithin90Days) ∧
  t.assemblyContinuesUntilNextElection

/-- Section 53: the Speaker has a casting vote on an equality, but no
deliberative vote except for the specified constitutional supermajority
questions. -/
structure AssemblyPresidingVote where
  votesFor : Nat
  votesAgainst : Nat
  presidingMember : Prop
  presidingMemberCastsCastingVote : Prop
  presidingMemberCastsDeliberativeVote : Prop
  questionRequiresSpecifiedConstitutionalThreshold : Prop

def AssemblyPresidingVote.valid (v : AssemblyPresidingVote) : Prop :=
  (v.votesFor = v.votesAgainst →
    v.presidingMember ∧ v.presidingMemberCastsCastingVote) ∧
  (v.presidingMemberCastsDeliberativeVote →
    v.presidingMember ∧ v.questionRequiresSpecifiedConstitutionalThreshold)


/-- Section 42(5): preserve the permissive "may", the extraordinary
character of the sitting, its availability "at any time", and its stated
purpose as separate elements. -/
inductive PresidentialSummoningModality where
  | may
  deriving DecidableEq, Repr

structure PresidentialExtraordinarySummoning where
  modality : PresidentialSummoningModality
  maySummonParliamentToExtraordinarySitting : Prop
  summonMayOccurAtAnyTime : Prop
  specialBusinessIsTheStatedPurpose : Prop

def PresidentialExtraordinarySummoning.valid
    (s : PresidentialExtraordinarySummoning) : Prop :=
  s.modality = .may ∧
  s.maySummonParliamentToExtraordinarySitting ∧
  s.summonMayOccurAtAnyTime ∧
  s.specialBusinessIsTheStatedPurpose

theorem section42_5_preserves_permissive_may
    (s : PresidentialExtraordinarySummoning) (h : s.valid) :
    s.modality = .may := h.1

theorem section42_5_authorises_extraordinary_sitting
    (s : PresidentialExtraordinarySummoning) (h : s.valid) :
    s.maySummonParliamentToExtraordinarySitting := h.2.1

theorem section42_5_summoning_available_at_any_time
    (s : PresidentialExtraordinarySummoning) (h : s.valid) :
    s.summonMayOccurAtAnyTime := h.2.2.1

theorem section42_5_special_business_purpose
    (s : PresidentialExtraordinarySummoning) (h : s.valid) :
    s.specialBusinessIsTheStatedPurpose := h.2.2.2

/-- Whether the permissive power is exercised is separate from whether the
constitutional authority exists. -/
structure PresidentialSummoningExercise where
  authority : PresidentialExtraordinarySummoning
  summonsActuallyIssued : Prop

def PresidentialSummoningExercise.constitutionallyPermitted
    (e : PresidentialSummoningExercise) : Prop :=
  e.authority.valid ∧
    (e.summonsActuallyIssued →
      e.authority.maySummonParliamentToExtraordinarySitting)

/-- Countermodel: the President has the section 42(5) authority, but does
not issue an extraordinary summons. The Constitution confers a power; it
does not compel its exercise. -/
def section42_5_nonexercise_countermodel :
    PresidentialSummoningExercise where
  authority :=
    { modality := .may
      maySummonParliamentToExtraordinarySitting := True
      summonMayOccurAtAnyTime := True
      specialBusinessIsTheStatedPurpose := True }
  summonsActuallyIssued := False

theorem section42_5_nonexercise_is_constitutionally_permitted :
    section42_5_nonexercise_countermodel.constitutionallyPermitted := by
  constructor
  · exact ⟨rfl, True.intro, True.intro, True.intro⟩
  · intro hIssued
    exact True.intro

/-- Legacy section-level aggregate retained as a compatibility surface.
Clause-specific declarations below are the authoritative formal mappings for
sections 42(5) and 42(6). -/
structure ParliamentSeatAndExtraordinarySitting where
  presidentMaySummonParliamentForSpecialBusiness : Prop
  seatIsCapeTownUnlessChangedByAct : Prop
  seatChangeActFollowsSection76_1_and_5 : Prop

def ParliamentSeatAndExtraordinarySitting.valid
    (p : ParliamentSeatAndExtraordinarySitting) : Prop :=
  p.presidentMaySummonParliamentForSpecialBusiness ∧
  p.seatIsCapeTownUnlessChangedByAct ∧ p.seatChangeActFollowsSection76_1_and_5

/-- Section 42(6): the constitutional default is Cape Town. The clause
permits a different seat to be determined by an Act of Parliament enacted
in accordance with both section 76(1) and section 76(5). -/
structure ParliamentSeatDetermination where
  seatIsCapeTown : Prop
  seatDeterminedElsewhereByAct : Prop
  determiningActCompliesWithSection76_1 : Prop
  determiningActCompliesWithSection76_5 : Prop

def ParliamentSeatDetermination.valid
    (s : ParliamentSeatDetermination) : Prop :=
  (s.seatIsCapeTown ∧ ¬ s.seatDeterminedElsewhereByAct) ∨
    (s.seatDeterminedElsewhereByAct ∧ ¬ s.seatIsCapeTown ∧
      s.determiningActCompliesWithSection76_1 ∧
      s.determiningActCompliesWithSection76_5)

theorem section42_6_cape_town_is_constitutional_seat
    (s : ParliamentSeatDetermination)
    (hCapeTown : s.seatIsCapeTown)
    (hNoAlternative : ¬ s.seatDeterminedElsewhereByAct) :
    s.valid := Or.inl ⟨hCapeTown, hNoAlternative⟩

theorem section42_6_alternative_seat_route_requires_act_and_both_cross_references
    (s : ParliamentSeatDetermination)
    (hValid : s.valid)
    (hAlternative : s.seatDeterminedElsewhereByAct) :
    s.determiningActCompliesWithSection76_1 ∧
      s.determiningActCompliesWithSection76_5 := by
  rcases hValid with hDefault | hAlternativeRoute
  · exact False.elim (hDefault.2 hAlternative)
  · exact ⟨hAlternativeRoute.2.2.1, hAlternativeRoute.2.2.2⟩

theorem section42_6_alternative_seat_excludes_cape_town
    (s : ParliamentSeatDetermination)
    (hValid : s.valid)
    (hAlternative : s.seatDeterminedElsewhereByAct) :
    ¬ s.seatIsCapeTown := by
  rcases hValid with hDefault | hAlternativeRoute
  · exact False.elim (hDefault.2 hAlternative)
  · exact hAlternativeRoute.2.1

/-- A purported seat determination that simultaneously claims Cape Town
and a different statutory seat is not a valid constitutional seat state. -/
def section42_6_conflicting_seat_countermodel :
    ParliamentSeatDetermination where
  seatIsCapeTown := True
  seatDeterminedElsewhereByAct := True
  determiningActCompliesWithSection76_1 := True
  determiningActCompliesWithSection76_5 := True

theorem section42_6_conflicting_seat_is_not_valid :
    ¬ section42_6_conflicting_seat_countermodel.valid := by
  intro h
  rcases h with hDefault | hAlternative
  · exact hDefault.2 True.intro
  · exact hAlternative.2.1 True.intro

/-- Section 43(1): legislative authority is vested at the three named
spheres in the institutions identified by the Constitution. The related
sections are retained as express cross-references, not expanded here. -/
structure LegislativeAuthorityAllocation where
  nationalAuthorityVestedInParliament : Prop
  provincialAuthorityVestedInProvincialLegislatures : Prop
  localAuthorityVestedInMunicipalCouncils : Prop
  nationalAuthorityAsSetOutInSection44 : Prop
  provincialAuthorityAsSetOutInSection104 : Prop
  localAuthorityAsSetOutInSection156 : Prop

def LegislativeAuthorityAllocation.valid
    (a : LegislativeAuthorityAllocation) : Prop :=
  a.nationalAuthorityVestedInParliament ∧
  a.nationalAuthorityAsSetOutInSection44 ∧
  a.provincialAuthorityVestedInProvincialLegislatures ∧
  a.provincialAuthorityAsSetOutInSection104 ∧
  a.localAuthorityVestedInMunicipalCouncils ∧
  a.localAuthorityAsSetOutInSection156

theorem section43_1_national_authority_vested_in_parliament
    (a : LegislativeAuthorityAllocation) (h : a.valid) :
    a.nationalAuthorityVestedInParliament := h.1

theorem section43_1_national_authority_cross_reference_section44
    (a : LegislativeAuthorityAllocation) (h : a.valid) :
    a.nationalAuthorityAsSetOutInSection44 := h.2.1

theorem section43_1_provincial_authority_vested_in_legislatures
    (a : LegislativeAuthorityAllocation) (h : a.valid) :
    a.provincialAuthorityVestedInProvincialLegislatures := h.2.2.1

theorem section43_1_provincial_authority_cross_reference_section104
    (a : LegislativeAuthorityAllocation) (h : a.valid) :
    a.provincialAuthorityAsSetOutInSection104 := h.2.2.2.1

theorem section43_1_local_authority_vested_in_municipal_councils
    (a : LegislativeAuthorityAllocation) (h : a.valid) :
    a.localAuthorityVestedInMunicipalCouncils := h.2.2.2.2.1

theorem section43_1_local_authority_cross_reference_section156
    (a : LegislativeAuthorityAllocation) (h : a.valid) :
    a.localAuthorityAsSetOutInSection156 := h.2.2.2.2.2

/-- Section 45(1): the two Houses are jointly required to establish a
joint rules committee. Its rule-making remit is confined here to the joint
business of the Assembly and Council, and the inclusive list of matters in
paragraphs (a)–(d) is retained as an explicit scope condition. -/
structure Section45JointRulesCommitteeMandate where
  NationalAssemblyAndNCOPMustEstablishJointRulesCommittee : Prop
  committeeMustMakeRulesAndOrders : Prop
  rulesAndOrdersConcernJointBusinessOfBothHouses : Prop
  rulesAndOrdersIncludeMattersInParagraphsAThroughD : Prop

def Section45JointRulesCommitteeMandate.valid
    (m : Section45JointRulesCommitteeMandate) : Prop :=
  m.NationalAssemblyAndNCOPMustEstablishJointRulesCommittee ∧
  m.committeeMustMakeRulesAndOrders ∧
  m.rulesAndOrdersConcernJointBusinessOfBothHouses ∧
  m.rulesAndOrdersIncludeMattersInParagraphsAThroughD

theorem section45_1_both_houses_must_establish_joint_rules_committee
    (m : Section45JointRulesCommitteeMandate) (h : m.valid) :
    m.NationalAssemblyAndNCOPMustEstablishJointRulesCommittee := h.1

theorem section45_1_committee_must_make_rules_and_orders
    (m : Section45JointRulesCommitteeMandate) (h : m.valid) :
    m.committeeMustMakeRulesAndOrders := h.2.1

theorem section45_1_rules_and_orders_concern_joint_business
    (m : Section45JointRulesCommitteeMandate) (h : m.valid) :
    m.rulesAndOrdersConcernJointBusinessOfBothHouses := h.2.2.1

theorem section45_1_rules_and_orders_cover_enumerated_matters
    (m : Section45JointRulesCommitteeMandate) (h : m.valid) :
    m.rulesAndOrdersIncludeMattersInParagraphsAThroughD := h.2.2.2


/-- Section 45(1)(a): the joint rules committee determines procedures that
facilitate the legislative process. The inclusive example of setting a time
limit is represented as a facility concerning completion of any step; it is
not converted into a requirement to impose a limit on every step. -/
structure Section45LegislativeProcessProcedures where
  proceduresFacilitateLegislativeProcess : Prop
  rulesMaySetTimeLimitForCompletionOfAnyStep : Prop

def Section45LegislativeProcessProcedures.valid
    (p : Section45LegislativeProcessProcedures) : Prop :=
  p.proceduresFacilitateLegislativeProcess ∧
  p.rulesMaySetTimeLimitForCompletionOfAnyStep

theorem section45_1a_procedures_facilitate_legislative_process
    (p : Section45LegislativeProcessProcedures) (h : p.valid) :
    p.proceduresFacilitateLegislativeProcess := h.1

theorem section45_1a_time_limit_may_be_set_for_any_step
    (p : Section45LegislativeProcessProcedures) (h : p.valid) :
    p.rulesMaySetTimeLimitForCompletionOfAnyStep := h.2

/-- Section 45(1)(b): the rules provide for joint committees of representatives
from both Houses to consider and report on referred Bills within the stated
sections 74 and 75 scope. -/
structure Section45JointCommitteeForBills where
  jointCommitteeEstablished : Prop
  composedOfRepresentativesFromBothHouses : Prop
  billEnvisagedInSection74Or75 : Prop
  billReferredToSuchCommittee : Prop
  committeeConsidersBill : Prop
  committeeReportsOnBill : Prop

def Section45JointCommitteeForBills.valid
    (c : Section45JointCommitteeForBills) : Prop :=
  c.jointCommitteeEstablished ∧
  c.composedOfRepresentativesFromBothHouses ∧
  (c.billReferredToSuchCommittee →
    c.billEnvisagedInSection74Or75 ∧
    c.committeeConsidersBill ∧ c.committeeReportsOnBill)

theorem section45_1b_joint_committee_has_both_houses_represented
    (c : Section45JointCommitteeForBills) (h : c.valid) :
    c.composedOfRepresentativesFromBothHouses := h.2.1

theorem section45_1b_referred_bill_is_within_sections74_or75
    (c : Section45JointCommitteeForBills) (h : c.valid)
    (hr : c.billReferredToSuchCommittee) :
    c.billEnvisagedInSection74Or75 := (h.2.2 hr).1

theorem section45_1b_committee_considers_referred_bill
    (c : Section45JointCommitteeForBills) (h : c.valid)
    (hr : c.billReferredToSuchCommittee) :
    c.committeeConsidersBill := (h.2.2 hr).2.1

theorem section45_1b_committee_reports_on_referred_bill
    (c : Section45JointCommitteeForBills) (h : c.valid)
    (hr : c.billReferredToSuchCommittee) :
    c.committeeReportsOnBill := (h.2.2 hr).2.2

/-- Section 45(1)(c): a joint committee is established to review the
Constitution at least annually. -/
structure Section45ConstitutionalReviewCommittee where
  jointCommitteeEstablished : Prop
  reviewsConstitutionAtLeastAnnually : Prop

def Section45ConstitutionalReviewCommittee.valid
    (c : Section45ConstitutionalReviewCommittee) : Prop :=
  c.jointCommitteeEstablished ∧ c.reviewsConstitutionAtLeastAnnually

theorem section45_1c_constitutional_review_committee_established
    (c : Section45ConstitutionalReviewCommittee) (h : c.valid) :
    c.jointCommitteeEstablished := h.1

theorem section45_1c_constitution_reviewed_at_least_annually
    (c : Section45ConstitutionalReviewCommittee) (h : c.valid) :
    c.reviewsConstitutionAtLeastAnnually := h.2

/-- Section 45(1)(d): the joint rules make provision to regulate the business
of each of the four expressly identified committee bodies. -/
structure Section45JointCommitteeBusinessRegulation where
  regulatesJointRulesCommitteeBusiness : Prop
  regulatesMediationCommitteeBusiness : Prop
  regulatesConstitutionalReviewCommitteeBusiness : Prop
  regulatesParagraphBJointCommitteesBusiness : Prop

def Section45JointCommitteeBusinessRegulation.valid
    (r : Section45JointCommitteeBusinessRegulation) : Prop :=
  r.regulatesJointRulesCommitteeBusiness ∧
  r.regulatesMediationCommitteeBusiness ∧
  r.regulatesConstitutionalReviewCommitteeBusiness ∧
  r.regulatesParagraphBJointCommitteesBusiness

theorem section45_1d_regulates_joint_rules_committee_business
    (r : Section45JointCommitteeBusinessRegulation) (h : r.valid) :
    r.regulatesJointRulesCommitteeBusiness := h.1

theorem section45_1d_regulates_mediation_committee_business
    (r : Section45JointCommitteeBusinessRegulation) (h : r.valid) :
    r.regulatesMediationCommitteeBusiness := h.2.1

theorem section45_1d_regulates_constitutional_review_committee_business
    (r : Section45JointCommitteeBusinessRegulation) (h : r.valid) :
    r.regulatesConstitutionalReviewCommitteeBusiness := h.2.2.1

theorem section45_1d_regulates_paragraph_b_joint_committee_business
    (r : Section45JointCommitteeBusinessRegulation) (h : r.valid) :
    r.regulatesParagraphBJointCommitteesBusiness := h.2.2.2

/-- Section 45(2): the three named classes of office-holder/member have the
same privileges and immunities before a joint committee as before the
Assembly or the Council. -/
structure Section45JointCommitteePrivileges where
  cabinetMembersHaveSamePrivilegesAndImmunities : Prop
  assemblyMembersHaveSamePrivilegesAndImmunities : Prop
  ncopDelegatesHaveSamePrivilegesAndImmunities : Prop

def Section45JointCommitteePrivileges.valid
    (p : Section45JointCommitteePrivileges) : Prop :=
  p.cabinetMembersHaveSamePrivilegesAndImmunities ∧
  p.assemblyMembersHaveSamePrivilegesAndImmunities ∧
  p.ncopDelegatesHaveSamePrivilegesAndImmunities

theorem section45_2_cabinet_members_same_privileges_and_immunities
    (p : Section45JointCommitteePrivileges) (h : p.valid) :
    p.cabinetMembersHaveSamePrivilegesAndImmunities := h.1

theorem section45_2_assembly_members_same_privileges_and_immunities
    (p : Section45JointCommitteePrivileges) (h : p.valid) :
    p.assemblyMembersHaveSamePrivilegesAndImmunities := h.2.1

theorem section45_2_ncop_delegates_same_privileges_and_immunities
    (p : Section45JointCommitteePrivileges) (h : p.valid) :
    p.ncopDelegatesHaveSamePrivilegesAndImmunities := h.2.2

/-- The three participant classes named in section 45(2). -/
inductive Section45JointCommitteeParticipant where
  | cabinetMember
  | assemblyMember
  | ncopDelegate
  deriving DecidableEq, Repr

/-- Extensional section 45(2) parity: for every privilege or immunity and
every named participant class, the entitlement before a joint committee is
exactly the entitlement held before the Assembly or Council. The catalogue
of privileges is parameterised and deliberately not closed. -/
structure Section45PrivilegeParityAssessment (Privilege : Type) where
  beforeAssemblyOrCouncil : Section45JointCommitteeParticipant → Privilege → Prop
  beforeJointCommittee : Section45JointCommitteeParticipant → Privilege → Prop

def Section45PrivilegeParityAssessment.compliant
    {Privilege : Type} (p : Section45PrivilegeParityAssessment Privilege) : Prop :=
  ∀ participant privilege,
    p.beforeJointCommittee participant privilege ↔
      p.beforeAssemblyOrCouncil participant privilege

theorem section45_2_joint_committee_preserves_each_privilege_and_immunity
    {Privilege : Type}
    (parity : Section45PrivilegeParityAssessment Privilege)
    (h : parity.compliant)
    (participant : Section45JointCommitteeParticipant)
    (privilege : Privilege) :
    parity.beforeJointCommittee participant privilege ↔
      parity.beforeAssemblyOrCouncil participant privilege :=
  h participant privilege

/-- Countermodel: a privilege/immunity held by an NCOP delegate before the
Council but withheld before a joint committee violates the required parity. -/
def section45_2_missing_ncop_privilege_countermodel :
    Section45PrivilegeParityAssessment Unit where
  beforeAssemblyOrCouncil := fun participant _ =>
    participant = .ncopDelegate
  beforeJointCommittee := fun _ _ => False

theorem section45_2_withholding_a_joint_committee_privilege_is_invalid :
    ¬ section45_2_missing_ncop_privilege_countermodel.compliant := by
  intro h
  have hParity := h .ncopDelegate ()
  exact hParity.mpr rfl


/-!
Section 45 omission countermodels. These witnesses make each express
institutional duty independently falsifiable; they do not prescribe the
committee's discretionary internal rules or decide a concrete referral.
-/

/-- Omitting establishment of the joint rules committee violates 45(1). -/
def section45_1_missing_joint_rules_committee_countermodel :
    Section45JointRulesCommitteeMandate where
  NationalAssemblyAndNCOPMustEstablishJointRulesCommittee := False
  committeeMustMakeRulesAndOrders := True
  rulesAndOrdersConcernJointBusinessOfBothHouses := True
  rulesAndOrdersIncludeMattersInParagraphsAThroughD := True

theorem section45_1_joint_rules_committee_establishment_is_mandatory :
    ¬ section45_1_missing_joint_rules_committee_countermodel.valid := by
  intro h
  exact h.1

/-- Omitting the duty to make rules and orders violates 45(1). -/
def section45_1_missing_rules_and_orders_countermodel :
    Section45JointRulesCommitteeMandate where
  NationalAssemblyAndNCOPMustEstablishJointRulesCommittee := True
  committeeMustMakeRulesAndOrders := False
  rulesAndOrdersConcernJointBusinessOfBothHouses := True
  rulesAndOrdersIncludeMattersInParagraphsAThroughD := True

theorem section45_1_rules_and_orders_are_mandatory :
    ¬ section45_1_missing_rules_and_orders_countermodel.valid := by
  intro h
  exact h.2.1

/-- Rules unrelated to the joint business of both Houses are insufficient. -/
def section45_1_wrong_business_countermodel :
    Section45JointRulesCommitteeMandate where
  NationalAssemblyAndNCOPMustEstablishJointRulesCommittee := True
  committeeMustMakeRulesAndOrders := True
  rulesAndOrdersConcernJointBusinessOfBothHouses := False
  rulesAndOrdersIncludeMattersInParagraphsAThroughD := True

theorem section45_1_rules_must_concern_joint_business :
    ¬ section45_1_wrong_business_countermodel.valid := by
  intro h
  exact h.2.2.1

/-- Omitting the paragraph (a)–(d) subject matters violates 45(1). -/
def section45_1_omitted_enumerated_matters_countermodel :
    Section45JointRulesCommitteeMandate where
  NationalAssemblyAndNCOPMustEstablishJointRulesCommittee := True
  committeeMustMakeRulesAndOrders := True
  rulesAndOrdersConcernJointBusinessOfBothHouses := True
  rulesAndOrdersIncludeMattersInParagraphsAThroughD := False

theorem section45_1_enumerated_matters_cannot_be_omitted :
    ¬ section45_1_omitted_enumerated_matters_countermodel.valid := by
  intro h
  exact h.2.2.2

/-- Paragraph (a) cannot omit procedures facilitating the legislative process. -/
def section45_1_a_missing_facilitation_countermodel :
    Section45LegislativeProcessProcedures where
  proceduresFacilitateLegislativeProcess := False
  rulesMaySetTimeLimitForCompletionOfAnyStep := True

theorem section45_1_a_facilitation_is_required :
    ¬ section45_1_a_missing_facilitation_countermodel.valid := by
  intro h
  exact h.1

/-- The model keeps time limits available for any step without requiring a
time limit to be imposed on every step. -/
def section45_1_a_missing_time_limit_power_countermodel :
    Section45LegislativeProcessProcedures where
  proceduresFacilitateLegislativeProcess := True
  rulesMaySetTimeLimitForCompletionOfAnyStep := False

theorem section45_1_a_time_limit_power_must_be_preserved :
    ¬ section45_1_a_missing_time_limit_power_countermodel.valid := by
  intro h
  exact h.2

/-- A paragraph (b) committee cannot be omitted. -/
def section45_1_b_no_joint_committee_countermodel :
    Section45JointCommitteeForBills where
  jointCommitteeEstablished := False
  composedOfRepresentativesFromBothHouses := True
  billEnvisagedInSection74Or75 := True
  billReferredToSuchCommittee := True
  committeeConsidersBill := True
  committeeReportsOnBill := True

theorem section45_1_b_joint_committee_is_required :
    ¬ section45_1_b_no_joint_committee_countermodel.valid := by
  intro h
  exact h.1

/-- A paragraph (b) joint committee must include representatives of both
Houses. -/
def section45_1_b_missing_house_representation_countermodel :
    Section45JointCommitteeForBills where
  jointCommitteeEstablished := True
  composedOfRepresentativesFromBothHouses := False
  billEnvisagedInSection74Or75 := True
  billReferredToSuchCommittee := True
  committeeConsidersBill := True
  committeeReportsOnBill := True

theorem section45_1_b_both_houses_must_be_represented :
    ¬ section45_1_b_missing_house_representation_countermodel.valid := by
  intro h
  exact h.2.1

/-- A referred Bill outside the section 74/75 class is outside paragraph
(b)'s defined referral scope. -/
def section45_1_b_wrong_bill_scope_countermodel :
    Section45JointCommitteeForBills where
  jointCommitteeEstablished := True
  composedOfRepresentativesFromBothHouses := True
  billEnvisagedInSection74Or75 := False
  billReferredToSuchCommittee := True
  committeeConsidersBill := True
  committeeReportsOnBill := True

theorem section45_1_b_referred_bill_scope_is_limited :
    ¬ section45_1_b_wrong_bill_scope_countermodel.valid := by
  intro h
  have hReferred : section45_1_b_wrong_bill_scope_countermodel.billReferredToSuchCommittee := by
    trivial
  exact (h.2.2 hReferred).1

/-- A referred Bill must be considered by the joint committee. -/
def section45_1_b_no_consideration_countermodel :
    Section45JointCommitteeForBills where
  jointCommitteeEstablished := True
  composedOfRepresentativesFromBothHouses := True
  billEnvisagedInSection74Or75 := True
  billReferredToSuchCommittee := True
  committeeConsidersBill := False
  committeeReportsOnBill := True

theorem section45_1_b_referred_bill_must_be_considered :
    ¬ section45_1_b_no_consideration_countermodel.valid := by
  intro h
  have hReferred : section45_1_b_no_consideration_countermodel.billReferredToSuchCommittee := by
    trivial
  exact (h.2.2 hReferred).2.1

/-- A referred Bill must be reported on by the joint committee. -/
def section45_1_b_no_report_countermodel :
    Section45JointCommitteeForBills where
  jointCommitteeEstablished := True
  composedOfRepresentativesFromBothHouses := True
  billEnvisagedInSection74Or75 := True
  billReferredToSuchCommittee := True
  committeeConsidersBill := True
  committeeReportsOnBill := False

theorem section45_1_b_referred_bill_must_be_reported :
    ¬ section45_1_b_no_report_countermodel.valid := by
  intro h
  have hReferred : section45_1_b_no_report_countermodel.billReferredToSuchCommittee := by
    trivial
  exact (h.2.2 hReferred).2.2

/-- Paragraph (c) cannot omit establishment of the constitutional review
committee. -/
def section45_1_c_no_review_committee_countermodel :
    Section45ConstitutionalReviewCommittee where
  jointCommitteeEstablished := False
  reviewsConstitutionAtLeastAnnually := True

theorem section45_1_c_review_committee_is_required :
    ¬ section45_1_c_no_review_committee_countermodel.valid := by
  intro h
  exact h.1

/-- Paragraph (c) requires review at least annually. -/
def section45_1_c_no_annual_review_countermodel :
    Section45ConstitutionalReviewCommittee where
  jointCommitteeEstablished := True
  reviewsConstitutionAtLeastAnnually := False

theorem section45_1_c_annual_review_is_required :
    ¬ section45_1_c_no_annual_review_countermodel.valid := by
  intro h
  exact h.2

/-- Paragraph (d) must regulate the joint rules committee's business. -/
def section45_1_d_missing_joint_rules_regulation_countermodel :
    Section45JointCommitteeBusinessRegulation where
  regulatesJointRulesCommitteeBusiness := False
  regulatesMediationCommitteeBusiness := True
  regulatesConstitutionalReviewCommitteeBusiness := True
  regulatesParagraphBJointCommitteesBusiness := True

theorem section45_1_d_joint_rules_business_must_be_regulated :
    ¬ section45_1_d_missing_joint_rules_regulation_countermodel.valid := by
  intro h
  exact h.1

/-- Paragraph (d) must regulate the Mediation Committee's business. -/
def section45_1_d_missing_mediation_regulation_countermodel :
    Section45JointCommitteeBusinessRegulation where
  regulatesJointRulesCommitteeBusiness := True
  regulatesMediationCommitteeBusiness := False
  regulatesConstitutionalReviewCommitteeBusiness := True
  regulatesParagraphBJointCommitteesBusiness := True

theorem section45_1_d_mediation_business_must_be_regulated :
    ¬ section45_1_d_missing_mediation_regulation_countermodel.valid := by
  intro h
  exact h.2.1

/-- Paragraph (d) must regulate the constitutional review committee's
business. -/
def section45_1_d_missing_review_regulation_countermodel :
    Section45JointCommitteeBusinessRegulation where
  regulatesJointRulesCommitteeBusiness := True
  regulatesMediationCommitteeBusiness := True
  regulatesConstitutionalReviewCommitteeBusiness := False
  regulatesParagraphBJointCommitteesBusiness := True

theorem section45_1_d_review_business_must_be_regulated :
    ¬ section45_1_d_missing_review_regulation_countermodel.valid := by
  intro h
  exact h.2.2.1

/-- Paragraph (d) must regulate the business of the paragraph (b) joint
committees. -/
def section45_1_d_missing_paragraph_b_regulation_countermodel :
    Section45JointCommitteeBusinessRegulation where
  regulatesJointRulesCommitteeBusiness := True
  regulatesMediationCommitteeBusiness := True
  regulatesConstitutionalReviewCommitteeBusiness := True
  regulatesParagraphBJointCommitteesBusiness := False

theorem section45_1_d_paragraph_b_business_must_be_regulated :
    ¬ section45_1_d_missing_paragraph_b_regulation_countermodel.valid := by
  intro h
  exact h.2.2.2

/-- A privilege held by a Cabinet member cannot be withheld before a joint
committee. -/
def section45_2_missing_cabinet_privilege_countermodel :
    Section45PrivilegeParityAssessment Unit where
  beforeAssemblyOrCouncil := fun participant _ => participant = .cabinetMember
  beforeJointCommittee := fun _ _ => False

theorem section45_2_withholding_a_cabinet_privilege_is_invalid :
    ¬ section45_2_missing_cabinet_privilege_countermodel.compliant := by
  intro h
  have hParity := h .cabinetMember ()
  exact hParity.mpr rfl

/-- A privilege held by an Assembly member cannot be withheld before a joint
committee. -/
def section45_2_missing_assembly_privilege_countermodel :
    Section45PrivilegeParityAssessment Unit where
  beforeAssemblyOrCouncil := fun participant _ => participant = .assemblyMember
  beforeJointCommittee := fun _ _ => False

theorem section45_2_withholding_an_assembly_privilege_is_invalid :
    ¬ section45_2_missing_assembly_privilege_countermodel.compliant := by
  intro h
  have hParity := h .assemblyMember ()
  exact hParity.mpr rfl


/-- Integrated section 45(1) model. It composes the parent mandate with each
separately modelled paragraph (a)–(d), so a parent-level compliant instance
cannot silently omit a child duty. -/
structure Section45JointRulesCommitteeComplete where
  mandate : Section45JointRulesCommitteeMandate
  legislativeProcess : Section45LegislativeProcessProcedures
  billCommittee : Section45JointCommitteeForBills
  constitutionalReview : Section45ConstitutionalReviewCommittee
  businessRegulation : Section45JointCommitteeBusinessRegulation

def Section45JointRulesCommitteeComplete.valid
    (c : Section45JointRulesCommitteeComplete) : Prop :=
  c.mandate.valid ∧
  c.legislativeProcess.valid ∧
  c.billCommittee.valid ∧
  c.constitutionalReview.valid ∧
  c.businessRegulation.valid

theorem section45_1_integrated_model_preserves_parent_and_all_four_paragraphs
    (c : Section45JointRulesCommitteeComplete)
    (h : c.valid) :
    c.mandate.valid ∧
    c.legislativeProcess.valid ∧
    c.billCommittee.valid ∧
    c.constitutionalReview.valid ∧
    c.businessRegulation.valid := h

/-- Section 47(1): eligibility is based on citizenship and qualification to
vote, subject to the five express disqualification categories and the two
specific exceptions within the remunerated state-service category. -/
structure Section47MembershipEligibility where
  citizen : Prop
  qualifiedToVoteForNationalAssembly : Prop
  remuneratedStateAppointmentOrService : Prop
  isPresidentDeputyPresidentMinisterOrDeputyMinister : Prop
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership : Prop
  otherOfficeBearerDeclaredCompatibleByNationalLegislation : Prop
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor : Prop
  unrehabilitatedInsolvent : Prop
  declaredOfUnsoundMindByCourtOfRepublic : Prop
  convictedAfterSectionTookEffect : Prop
  imprisonmentMonths : Nat
  imprisonmentWithoutOptionOfFine : Prop
  offenceCommittedInRepublic : Prop
  offenceCommittedOutsideRepublic : Prop
  foreignConductWouldBeOffenceInRepublic : Prop
  appealAgainstConvictionOrSentenceDetermined : Prop
  timeForAppealExpired : Prop
  fiveYearsSinceSentenceCompleted : Prop

def Section47MembershipEligibility.remuneratedStateServiceDisqualifies
    (m : Section47MembershipEligibility) : Prop :=
  m.remuneratedStateAppointmentOrService ∧
  ¬ m.isPresidentDeputyPresidentMinisterOrDeputyMinister ∧
  ¬ (m.otherOfficeBearerFunctionsCompatibleWithAssemblyMembership ∧
    m.otherOfficeBearerDeclaredCompatibleByNationalLegislation)

def Section47MembershipEligibility.criminalDisqualificationApplies
    (m : Section47MembershipEligibility) : Prop :=
  m.convictedAfterSectionTookEffect ∧
  m.imprisonmentMonths > 12 ∧
  m.imprisonmentWithoutOptionOfFine ∧
  (m.offenceCommittedInRepublic ∨
    (m.offenceCommittedOutsideRepublic ∧
      m.foreignConductWouldBeOffenceInRepublic)) ∧
  (m.appealAgainstConvictionOrSentenceDetermined ∨ m.timeForAppealExpired) ∧
  ¬ m.fiveYearsSinceSentenceCompleted

def Section47MembershipEligibility.eligible
    (m : Section47MembershipEligibility) : Prop :=
  m.citizen ∧ m.qualifiedToVoteForNationalAssembly ∧
  ¬ m.remuneratedStateServiceDisqualifies ∧
  ¬ m.permanentNCOPDelegateOrProvincialOrMunicipalCouncillor ∧
  ¬ m.unrehabilitatedInsolvent ∧
  ¬ m.declaredOfUnsoundMindByCourtOfRepublic ∧
  ¬ m.criminalDisqualificationApplies

theorem section47_1_e_requires_conviction_after_commencement
    (m : Section47MembershipEligibility)
    (h : m.criminalDisqualificationApplies) :
    m.convictedAfterSectionTookEffect := h.1

theorem section47_1_e_requires_imprisonment_exceeding_twelve_months
    (m : Section47MembershipEligibility)
    (h : m.criminalDisqualificationApplies) :
    m.imprisonmentMonths > 12 := h.2.1

theorem section47_1_e_requires_imprisonment_without_fine_option
    (m : Section47MembershipEligibility)
    (h : m.criminalDisqualificationApplies) :
    m.imprisonmentWithoutOptionOfFine := h.2.2.1

theorem section47_1_e_requires_domestic_offence_or_qualifying_foreign_conduct
    (m : Section47MembershipEligibility)
    (h : m.criminalDisqualificationApplies) :
    m.offenceCommittedInRepublic ∨
      (m.offenceCommittedOutsideRepublic ∧
        m.foreignConductWouldBeOffenceInRepublic) := h.2.2.2.1

theorem section47_1_e_requires_appeal_finality_or_expiry
    (m : Section47MembershipEligibility)
    (h : m.criminalDisqualificationApplies) :
    m.appealAgainstConvictionOrSentenceDetermined ∨
      m.timeForAppealExpired := h.2.2.2.2.1

theorem section47_1_e_disqualification_ends_after_five_years
    (m : Section47MembershipEligibility)
    (hElapsed : m.fiveYearsSinceSentenceCompleted) :
    ¬ m.criminalDisqualificationApplies := by
  intro h
  exact h.2.2.2.2.2 hElapsed

/-- Countermodel: a foreign conviction does not trigger this disqualification
unless the conduct would also have been an offence in the Republic. -/
def section47_foreign_non_equivalent_offence_countermodel :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := True
  imprisonmentMonths := 13
  imprisonmentWithoutOptionOfFine := True
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := True
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := True
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_foreign_non_equivalent_offence_does_not_disqualify :
    ¬ section47_foreign_non_equivalent_offence_countermodel.criminalDisqualificationApplies := by
  simp [Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_foreign_non_equivalent_offence_countermodel]

theorem section47_1_eligibility_requires_citizenship
    (m : Section47MembershipEligibility) (h : m.eligible) : m.citizen := h.1

theorem section47_1_eligibility_requires_voting_qualification
    (m : Section47MembershipEligibility) (h : m.eligible) :
    m.qualifiedToVoteForNationalAssembly := h.2.1

theorem section47_1_state_service_exclusion_is_qualified
    (m : Section47MembershipEligibility) (h : m.eligible) :
    ¬ m.remuneratedStateServiceDisqualifies := h.2.2.1

theorem section47_1_president_and_ministers_are_exempt_from_state_service_exclusion
    (m : Section47MembershipEligibility)
    (hOffice : m.isPresidentDeputyPresidentMinisterOrDeputyMinister) :
    ¬ m.remuneratedStateServiceDisqualifies := by
  intro hDisqualifies
  exact hDisqualifies.2.1 hOffice

theorem section47_1_compatible_declared_office_bearer_is_exempt
    (m : Section47MembershipEligibility)
    (hCompatible : m.otherOfficeBearerFunctionsCompatibleWithAssemblyMembership)
    (hDeclared : m.otherOfficeBearerDeclaredCompatibleByNationalLegislation) :
    ¬ m.remuneratedStateServiceDisqualifies := by
  intro hDisqualifies
  exact hDisqualifies.2.2 ⟨hCompatible, hDeclared⟩

theorem section47_1_membership_exclusion_for_ncops_and_other_legislatures
    (m : Section47MembershipEligibility) (h : m.eligible) :
    ¬ m.permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := h.2.2.2.1

theorem section47_1_unrehabilitated_insolvency_excludes
    (m : Section47MembershipEligibility) (h : m.eligible) :
    ¬ m.unrehabilitatedInsolvent := h.2.2.2.2.1

theorem section47_1_court_declaration_exclusion
    (m : Section47MembershipEligibility) (h : m.eligible) :
    ¬ m.declaredOfUnsoundMindByCourtOfRepublic := h.2.2.2.2.2.1

theorem section47_1_criminal_disqualification_exclusion
    (m : Section47MembershipEligibility) (h : m.eligible) :
    ¬ m.criminalDisqualificationApplies := h.2.2.2.2.2.2

/-- Section 47(2): the candidacy permission is confined to persons ineligible
under subsection (1)(a) or (b), and remains subject to limits or conditions
established by national legislation. -/
structure Section47CandidacyPermission where
  personIneligibleUnderSubsection1AOrB : Prop
  mayBeCandidateForAssembly : Prop
  nationalLegislationImposesApplicableLimitsOrConditions : Prop
  compliesWithApplicableNationalLegislationLimitsOrConditions : Prop

def Section47CandidacyPermission.valid
    (c : Section47CandidacyPermission) : Prop :=
  c.personIneligibleUnderSubsection1AOrB →
    c.mayBeCandidateForAssembly ∧
    (c.nationalLegislationImposesApplicableLimitsOrConditions →
      c.compliesWithApplicableNationalLegislationLimitsOrConditions)

theorem section47_2_a_or_b_ineligible_person_may_be_candidate
    (c : Section47CandidacyPermission) (h : c.valid)
    (hi : c.personIneligibleUnderSubsection1AOrB) :
    c.mayBeCandidateForAssembly := (h hi).1

theorem section47_2_applicable_legislative_candidate_conditions_apply
    (c : Section47CandidacyPermission) (h : c.valid)
    (hi : c.personIneligibleUnderSubsection1AOrB)
    (hl : c.nationalLegislationImposesApplicableLimitsOrConditions) :
    c.compliesWithApplicableNationalLegislationLimitsOrConditions :=
  (h hi).2 hl

/-- Section 47(3): each of the three specified events causes loss of
membership; unauthorised absence is qualified by the Assembly's rules and
orders prescribing loss in the relevant circumstances. -/
structure Section47MembershipLoss where
  ceasesToBeEligible : Prop
  absentWithoutPermission : Prop
  assemblyRulesPrescribeLossForThoseAbsenceCircumstances : Prop
  ceasesToBeMemberOfNominatingParty : Prop
  losesAssemblyMembership : Prop

def Section47MembershipLoss.valid
    (m : Section47MembershipLoss) : Prop :=
  ((m.ceasesToBeEligible ∨
    (m.absentWithoutPermission ∧
      m.assemblyRulesPrescribeLossForThoseAbsenceCircumstances) ∨
    m.ceasesToBeMemberOfNominatingParty) →
    m.losesAssemblyMembership)

theorem section47_3_ceasing_eligibility_causes_membership_loss
    (m : Section47MembershipLoss) (h : m.valid)
    (he : m.ceasesToBeEligible) : m.losesAssemblyMembership :=
  h (Or.inl he)

theorem section47_3_unauthorised_absence_requires_rule_prescribing_loss
    (m : Section47MembershipLoss) (h : m.valid)
    (ha : m.absentWithoutPermission)
    (hr : m.assemblyRulesPrescribeLossForThoseAbsenceCircumstances) :
    m.losesAssemblyMembership := h (Or.inr (Or.inl ⟨ha, hr⟩))

theorem section47_3_ceasing_nominating_party_membership_causes_loss
    (m : Section47MembershipLoss) (h : m.valid)
    (hp : m.ceasesToBeMemberOfNominatingParty) :
    m.losesAssemblyMembership := h (Or.inr (Or.inr hp))

/-- Section 47(4): vacancies in the Assembly must be filled under national
legislation. -/
structure Section47VacancyFilling where
  vacancyExists : Prop
  vacancyFilledInTermsOfNationalLegislation : Prop

def Section47VacancyFilling.valid
    (v : Section47VacancyFilling) : Prop :=
  v.vacancyExists → v.vacancyFilledInTermsOfNationalLegislation

theorem section47_4_vacancy_must_be_filled_under_national_legislation
    (v : Section47VacancyFilling) (h : v.valid)
    (hv : v.vacancyExists) :
    v.vacancyFilledInTermsOfNationalLegislation := h hv

/-! ## Section 47 — integrated eligibility and membership rules

The following witnesses distinguish each express eligibility bar, preserve
the two State-service exceptions, and exercise the conditional boundaries in
subsections (2)–(4). They formalise the enacted text without deciding the
external legal classifications identified in the clause audit. -/

/-- A person who satisfies every other represented condition but is not a
citizen is not eligible for Assembly membership. -/
def section47_non_citizen_countermodel : Section47MembershipEligibility where
  citizen := False
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_non_citizen_is_not_eligible :
    ¬ section47_non_citizen_countermodel.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_non_citizen_countermodel]

/-- A person who is not qualified to vote cannot satisfy the membership
eligibility rule, even when every represented disqualification is absent. -/
def section47_unqualified_voter_countermodel : Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := False
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_unqualified_voter_is_not_eligible :
    ¬ section47_unqualified_voter_countermodel.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_unqualified_voter_countermodel]

/-- Remunerated State service is disqualifying only where neither express
exception applies. -/
def section47_disqualifying_state_service_countermodel :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := True
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_disqualifying_state_service_excludes :
    ¬ section47_disqualifying_state_service_countermodel.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_disqualifying_state_service_countermodel]

/-- The President/Minister exception is operative even where the person
otherwise has remunerated State service. -/
def section47_minister_state_service_exception_witness :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := True
  isPresidentDeputyPresidentMinisterOrDeputyMinister := True
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_minister_state_service_exception_preserves_eligibility :
    section47_minister_state_service_exception_witness.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_minister_state_service_exception_witness]

/-- The second State-service exception requires both functional
compatibility and declaration by national legislation. -/
def section47_compatible_office_bearer_exception_witness :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := True
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := True
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := True
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_compatible_office_bearer_exception_preserves_eligibility :
    section47_compatible_office_bearer_exception_witness.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_compatible_office_bearer_exception_witness]

/-- Each of the remaining three non-criminal exclusions is independently
sufficient to defeat eligibility. -/
def section47_other_legislature_member_countermodel :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := True
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_other_legislature_member_is_not_eligible :
    ¬ section47_other_legislature_member_countermodel.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_other_legislature_member_countermodel]

def section47_unrehabilitated_insolvent_countermodel :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := True
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_unrehabilitated_insolvent_is_not_eligible :
    ¬ section47_unrehabilitated_insolvent_countermodel.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_unrehabilitated_insolvent_countermodel]

def section47_court_declaration_countermodel :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := True
  convictedAfterSectionTookEffect := False
  imprisonmentMonths := 0
  imprisonmentWithoutOptionOfFine := False
  offenceCommittedInRepublic := False
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := False
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_court_declaration_excludes :
    ¬ section47_court_declaration_countermodel.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_court_declaration_countermodel]

/-- Exactly twelve months does not satisfy the strict 'more than 12 months'
criminal-disqualification threshold. -/
def section47_exactly_twelve_months_countermodel :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := True
  imprisonmentMonths := 12
  imprisonmentWithoutOptionOfFine := True
  offenceCommittedInRepublic := True
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := True
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_exactly_twelve_months_does_not_disqualify :
    ¬ section47_exactly_twelve_months_countermodel.criminalDisqualificationApplies := by
  simp [Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_exactly_twelve_months_countermodel]

/-- Subsection (2) does not create an unrestricted candidacy exception:
where applicable national-law conditions exist, the valid model requires
compliance with them. -/
def section47_candidacy_conditions_omitted_countermodel :
    Section47CandidacyPermission where
  personIneligibleUnderSubsection1AOrB := True
  mayBeCandidateForAssembly := True
  nationalLegislationImposesApplicableLimitsOrConditions := True
  compliesWithApplicableNationalLegislationLimitsOrConditions := False

theorem section47_candidacy_conditions_cannot_be_omitted :
    ¬ section47_candidacy_conditions_omitted_countermodel.valid := by
  simp [Section47CandidacyPermission.valid,
    section47_candidacy_conditions_omitted_countermodel]

/-- Unauthorised absence alone is insufficient for membership loss: the
Assembly's rules must prescribe loss for the relevant circumstances. -/
def section47_absence_without_prescribing_rule_countermodel :
    Section47MembershipLoss where
  ceasesToBeEligible := False
  absentWithoutPermission := True
  assemblyRulesPrescribeLossForThoseAbsenceCircumstances := False
  ceasesToBeMemberOfNominatingParty := False
  losesAssemblyMembership := False

theorem section47_absence_without_rule_does_not_trigger_loss :
    section47_absence_without_prescribing_rule_countermodel.valid := by
  simp [Section47MembershipLoss.valid,
    section47_absence_without_prescribing_rule_countermodel]

/-- If the member ceases to be eligible, membership cannot be retained
under the subsection (3) rule. -/
def section47_3_ceasing_eligibility_without_loss_countermodel :
    Section47MembershipLoss where
  ceasesToBeEligible := True
  absentWithoutPermission := False
  assemblyRulesPrescribeLossForThoseAbsenceCircumstances := False
  ceasesToBeMemberOfNominatingParty := False
  losesAssemblyMembership := False

theorem section47_3_ceasing_eligibility_loss_is_required :
    ¬ section47_3_ceasing_eligibility_without_loss_countermodel.valid := by
  simp [Section47MembershipLoss.valid,
    section47_3_ceasing_eligibility_without_loss_countermodel]

/-- If the Assembly's rules prescribe loss for the relevant unauthorised
absence, the model cannot retain membership after that absence. -/
def section47_3_qualifying_absence_without_loss_countermodel :
    Section47MembershipLoss where
  ceasesToBeEligible := False
  absentWithoutPermission := True
  assemblyRulesPrescribeLossForThoseAbsenceCircumstances := True
  ceasesToBeMemberOfNominatingParty := False
  losesAssemblyMembership := False

theorem section47_3_qualifying_absence_loss_is_required :
    ¬ section47_3_qualifying_absence_without_loss_countermodel.valid := by
  simp [Section47MembershipLoss.valid,
    section47_3_qualifying_absence_without_loss_countermodel]

/-- If the member ceases to belong to the nominating party, membership
cannot be retained under subsection (3). -/
def section47_3_party_departure_without_loss_countermodel :
    Section47MembershipLoss where
  ceasesToBeEligible := False
  absentWithoutPermission := False
  assemblyRulesPrescribeLossForThoseAbsenceCircumstances := False
  ceasesToBeMemberOfNominatingParty := True
  losesAssemblyMembership := False

theorem section47_3_party_departure_loss_is_required :
    ¬ section47_3_party_departure_without_loss_countermodel.valid := by
  simp [Section47MembershipLoss.valid,
    section47_3_party_departure_without_loss_countermodel]

/-- A fully specified domestic conviction satisfying every cumulative
element of subsection (1)(e) does trigger the criminal disqualification. -/
def section47_criminal_disqualification_witness :
    Section47MembershipEligibility where
  citizen := True
  qualifiedToVoteForNationalAssembly := True
  remuneratedStateAppointmentOrService := False
  isPresidentDeputyPresidentMinisterOrDeputyMinister := False
  otherOfficeBearerFunctionsCompatibleWithAssemblyMembership := False
  otherOfficeBearerDeclaredCompatibleByNationalLegislation := False
  permanentNCOPDelegateOrProvincialOrMunicipalCouncillor := False
  unrehabilitatedInsolvent := False
  declaredOfUnsoundMindByCourtOfRepublic := False
  convictedAfterSectionTookEffect := True
  imprisonmentMonths := 13
  imprisonmentWithoutOptionOfFine := True
  offenceCommittedInRepublic := True
  offenceCommittedOutsideRepublic := False
  foreignConductWouldBeOffenceInRepublic := False
  appealAgainstConvictionOrSentenceDetermined := True
  timeForAppealExpired := False
  fiveYearsSinceSentenceCompleted := False

theorem section47_criminal_disqualification_witness_satisfies_rule :
    section47_criminal_disqualification_witness.criminalDisqualificationApplies := by
  simp [Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_criminal_disqualification_witness]

theorem section47_criminal_disqualification_witness_is_not_eligible :
    ¬ section47_criminal_disqualification_witness.eligible := by
  simp [Section47MembershipEligibility.eligible,
    Section47MembershipEligibility.remuneratedStateServiceDisqualifies,
    Section47MembershipEligibility.criminalDisqualificationApplies,
    section47_criminal_disqualification_witness]

/-- A vacancy cannot be treated as filled under this rule without the
national-legislation route being satisfied. -/
def section47_vacancy_filled_outside_national_legislation_countermodel :
    Section47VacancyFilling where
  vacancyExists := True
  vacancyFilledInTermsOfNationalLegislation := False

theorem section47_vacancy_requires_national_legislation_route :
    ¬ section47_vacancy_filled_outside_national_legislation_countermodel.valid := by
  simp [Section47VacancyFilling.valid,
    section47_vacancy_filled_outside_national_legislation_countermodel]

/-- Composite source model: the four distinct subsection rule structures
remain separately represented and are not collapsed into one eligibility
predicate. -/
structure Section47Complete where
  membershipEligibility : Section47MembershipEligibility
  candidacyPermission : Section47CandidacyPermission
  membershipLoss : Section47MembershipLoss
  vacancyFilling : Section47VacancyFilling

def Section47Complete.valid (s : Section47Complete) : Prop :=
  s.membershipEligibility.eligible ∧
  s.candidacyPermission.valid ∧
  s.membershipLoss.valid ∧
  s.vacancyFilling.valid

theorem section47_complete_model_preserves_all_four_subsections
    (s : Section47Complete) (h : s.valid) :
    s.membershipEligibility.eligible ∧
    s.candidacyPermission.valid ∧
    s.membershipLoss.valid ∧
    s.vacancyFilling.valid := h

/-- LEGACY aggregate retained for compatibility only. The operative
Section 48 source mapping is Section48AssemblyMemberOath, which separately
records the oath/affirmation, faithfulness to the Republic, obedience to the
Constitution, Schedule 2 conformity and timing before functions begin. -/
structure AssemblyMemberOath where
  beginsAssemblyFunctions : Prop
  oathTakenUnderSchedule2 : Prop

def AssemblyMemberOath.valid (o : AssemblyMemberOath) : Prop :=
  o.beginsAssemblyFunctions → o.oathTakenUnderSchedule2


/-- Section 48: each Assembly member must swear or affirm faithfulness
to the Republic and obedience to the Constitution, in accordance with
Schedule 2, strictly before first performing Assembly functions. -/
structure Section48AssemblyMemberOath where
  beginsPerformingAssemblyFunctions : Prop
  oathOrAffirmationTime : Nat
  firstAssemblyFunctionTime : Nat
  swearsFaithfulnessToRepublic : Prop
  swearsObedienceToConstitution : Prop
  affirmsFaithfulnessToRepublic : Prop
  affirmsObedienceToConstitution : Prop
  inAccordanceWithSchedule2 : Prop

def Section48AssemblyMemberOath.valid (o : Section48AssemblyMemberOath) : Prop :=
  o.beginsPerformingAssemblyFunctions →
    o.oathOrAffirmationTime < o.firstAssemblyFunctionTime ∧
      ((o.swearsFaithfulnessToRepublic ∧ o.swearsObedienceToConstitution) ∨
        (o.affirmsFaithfulnessToRepublic ∧ o.affirmsObedienceToConstitution)) ∧
      o.inAccordanceWithSchedule2

theorem section48_oath_or_affirmation_precedes_functions
    (o : Section48AssemblyMemberOath) (h : o.valid)
    (hb : o.beginsPerformingAssemblyFunctions) :
    o.oathOrAffirmationTime < o.firstAssemblyFunctionTime :=
  (h hb).1

theorem section48_member_makes_required_declaration
    (o : Section48AssemblyMemberOath) (h : o.valid)
    (hb : o.beginsPerformingAssemblyFunctions) :
    ((o.swearsFaithfulnessToRepublic ∧ o.swearsObedienceToConstitution) ∨
      (o.affirmsFaithfulnessToRepublic ∧ o.affirmsObedienceToConstitution)) :=
  (h hb).2.1

/-- The rule applies to every member, not merely to a selected example. -/
structure Section48UniversalAssemblyOath (Member : Type) where
  oathFor : Member → Section48AssemblyMemberOath

def Section48UniversalAssemblyOath.compliant
    {Member : Type} (a : Section48UniversalAssemblyOath Member) : Prop :=
  ∀ member, (a.oathFor member).valid

theorem section48_every_member_takes_oath_before_functions
    {Member : Type} (a : Section48UniversalAssemblyOath Member)
    (h : a.compliant) (member : Member)
    (hb : (a.oathFor member).beginsPerformingAssemblyFunctions) :
    (a.oathFor member).oathOrAffirmationTime <
      (a.oathFor member).firstAssemblyFunctionTime :=
  section48_oath_or_affirmation_precedes_functions
    (a.oathFor member) (h member) hb

/-- Countermodel: an Assembly member begins performing functions before
completing the constitutionally required oath or affirmation. -/
def section48_late_oath_countermodel :
    Section48UniversalAssemblyOath Unit where
  oathFor := fun _ =>
    { beginsPerformingAssemblyFunctions := True
      oathOrAffirmationTime := 2
      firstAssemblyFunctionTime := 1
      swearsFaithfulnessToRepublic := True
      swearsObedienceToConstitution := True
      affirmsFaithfulnessToRepublic := False
      affirmsObedienceToConstitution := False
      inAccordanceWithSchedule2 := True }

theorem section48_late_oath_is_not_compliant :
    ¬ section48_late_oath_countermodel.compliant := by
  intro h
  have hMember := h ()
  simp [Section48AssemblyMemberOath.valid,
    section48_late_oath_countermodel] at hMember

/-- Countermodel: neither the oath nor the affirmation contains both
required declarations. -/
def section48_incomplete_declarations_countermodel :
    Section48UniversalAssemblyOath Unit where
  oathFor := fun _ =>
    { beginsPerformingAssemblyFunctions := True
      oathOrAffirmationTime := 0
      firstAssemblyFunctionTime := 1
      swearsFaithfulnessToRepublic := True
      swearsObedienceToConstitution := False
      affirmsFaithfulnessToRepublic := False
      affirmsObedienceToConstitution := True
      inAccordanceWithSchedule2 := True }

theorem section48_both_declarations_are_required :
    ¬ section48_incomplete_declarations_countermodel.compliant := by
  intro h
  have hMember := h ()
  simp [Section48AssemblyMemberOath.valid,
    section48_incomplete_declarations_countermodel] at hMember

/-- Countermodel: a declaration outside the prescribed Schedule 2 form
does not satisfy the constitutional oath/affirmation requirement. -/
def section48_wrong_schedule_form_countermodel :
    Section48UniversalAssemblyOath Unit where
  oathFor := fun _ =>
    { beginsPerformingAssemblyFunctions := True
      oathOrAffirmationTime := 0
      firstAssemblyFunctionTime := 1
      swearsFaithfulnessToRepublic := True
      swearsObedienceToConstitution := True
      affirmsFaithfulnessToRepublic := False
      affirmsObedienceToConstitution := False
      inAccordanceWithSchedule2 := False }

theorem section48_schedule2_conformity_is_required :
    ¬ section48_wrong_schedule_form_countermodel.compliant := by
  intro h
  have hMember := h ()
  simp [Section48AssemblyMemberOath.valid,
    section48_wrong_schedule_form_countermodel] at hMember

/-- Positive witness: a complete oath in accordance with Schedule 2,
taken before functions begin, satisfies the universal source model. -/
def section48_compliant_oath_witness :
    Section48UniversalAssemblyOath Unit where
  oathFor := fun _ =>
    { beginsPerformingAssemblyFunctions := True
      oathOrAffirmationTime := 0
      firstAssemblyFunctionTime := 1
      swearsFaithfulnessToRepublic := True
      swearsObedienceToConstitution := True
      affirmsFaithfulnessToRepublic := False
      affirmsObedienceToConstitution := False
      inAccordanceWithSchedule2 := True }

theorem section48_compliant_oath_witness_is_compliant :
    section48_compliant_oath_witness.compliant := by
  intro member
  simp [Section48UniversalAssemblyOath.compliant,
    Section48AssemblyMemberOath.valid,
    section48_compliant_oath_witness]

/-- Positive witness: a complete affirmation is an alternative to the
oath, provided both declarations and Schedule 2 conformity are present. -/
def section48_compliant_affirmation_witness :
    Section48UniversalAssemblyOath Unit where
  oathFor := fun _ =>
    { beginsPerformingAssemblyFunctions := True
      oathOrAffirmationTime := 0
      firstAssemblyFunctionTime := 1
      swearsFaithfulnessToRepublic := False
      swearsObedienceToConstitution := False
      affirmsFaithfulnessToRepublic := True
      affirmsObedienceToConstitution := True
      inAccordanceWithSchedule2 := True }

theorem section48_compliant_affirmation_witness_is_compliant :
    section48_compliant_affirmation_witness.compliant := by
  intro member
  simp [Section48UniversalAssemblyOath.compliant,
    Section48AssemblyMemberOath.valid,
    section48_compliant_affirmation_witness]

/-- Section 49(1): five-year Assembly term. -/
structure Section49AssemblyTerm where
  termYears : Nat

def Section49AssemblyTerm.valid (t : Section49AssemblyTerm) : Prop :=
  t.termYears = 5

theorem section49_1_term_is_five_years
    (t : Section49AssemblyTerm) (h : t.valid) : t.termYears = 5 := h

/-- Section 49(2): dissolution under section 50 or term expiry triggers the
President's proclamation duty and an election within 90 days. -/
structure Section49PostTermElection where
  dissolvedUnderSection50 : Prop
  termExpired : Prop
  presidentMustCallElection : Prop
  presidentMustSetElectionDates : Prop
  proclamationByPresident : Prop
  daysFromDissolutionToPolling : Nat
  daysFromTermExpiryToPolling : Nat
  proclamationMayBeIssuedBeforeTermExpiry : Prop
  proclamationMayBeIssuedAfterTermExpiry : Prop

def Section49PostTermElection.valid (e : Section49PostTermElection) : Prop :=
  (e.dissolvedUnderSection50 →
    e.presidentMustCallElection ∧ e.presidentMustSetElectionDates ∧
      e.proclamationByPresident ∧ e.daysFromDissolutionToPolling ≤ 90) ∧
  (e.termExpired →
    e.presidentMustCallElection ∧ e.presidentMustSetElectionDates ∧
      e.proclamationByPresident ∧ e.daysFromTermExpiryToPolling ≤ 90) ∧
  e.proclamationMayBeIssuedBeforeTermExpiry ∧
  e.proclamationMayBeIssuedAfterTermExpiry

theorem section49_2_dissolution_triggers_election_within_90_days
    (e : Section49PostTermElection) (h : e.valid)
    (ht : e.dissolvedUnderSection50) :
    e.presidentMustCallElection ∧ e.presidentMustSetElectionDates ∧
      e.proclamationByPresident ∧ e.daysFromDissolutionToPolling ≤ 90 :=
  h.1 ht

theorem section49_2_term_expiry_triggers_election_within_90_days
    (e : Section49PostTermElection) (h : e.valid)
    (ht : e.termExpired) :
    e.presidentMustCallElection ∧ e.presidentMustSetElectionDates ∧
      e.proclamationByPresident ∧ e.daysFromTermExpiryToPolling ≤ 90 :=
  h.2.1 ht

theorem section49_2_proclamation_timing_may_precede_or_follow_expiry
    (e : Section49PostTermElection) (h : e.valid) :
    e.proclamationMayBeIssuedBeforeTermExpiry ∧
      e.proclamationMayBeIssuedAfterTermExpiry := h.2.2

/-- Countermodel: a dissolution-triggered election cannot borrow the term-
expiry clock to satisfy the 90-day polling limit. -/
def section49_2_dissolution_deadline_countermodel : Section49PostTermElection where
  dissolvedUnderSection50 := True
  termExpired := False
  presidentMustCallElection := True
  presidentMustSetElectionDates := True
  proclamationByPresident := True
  daysFromDissolutionToPolling := 91
  daysFromTermExpiryToPolling := 0
  proclamationMayBeIssuedBeforeTermExpiry := True
  proclamationMayBeIssuedAfterTermExpiry := True

theorem section49_2_dissolution_over_90_days_is_invalid :
    ¬ section49_2_dissolution_deadline_countermodel.valid := by
  simp [Section49PostTermElection.valid,
    section49_2_dissolution_deadline_countermodel]

/-- Countermodel: a term-expiry-triggered election cannot borrow the
dissolution clock to satisfy the 90-day polling limit. -/
def section49_2_term_expiry_deadline_countermodel : Section49PostTermElection where
  dissolvedUnderSection50 := False
  termExpired := True
  presidentMustCallElection := True
  presidentMustSetElectionDates := True
  proclamationByPresident := True
  daysFromDissolutionToPolling := 0
  daysFromTermExpiryToPolling := 91
  proclamationMayBeIssuedBeforeTermExpiry := True
  proclamationMayBeIssuedAfterTermExpiry := True

theorem section49_2_term_expiry_over_90_days_is_invalid :
    ¬ section49_2_term_expiry_deadline_countermodel.valid := by
  simp [Section49PostTermElection.valid,
    section49_2_term_expiry_deadline_countermodel]

/-- Section 49(3): the failure-to-declare and court-set-aside routes
have distinct triggering events and distinct 90-day polling clocks. -/
structure Section49RepeatElection where
  resultNotDeclaredWithinSection190Period : Prop
  electionSetAsideByCourt : Prop
  presidentMustCallAndSetAnotherElection : Prop
  daysFromExpiryOfSection190PeriodToPolling : Nat
  daysFromCourtSetAsideToPolling : Nat

def Section49RepeatElection.valid (e : Section49RepeatElection) : Prop :=
  (e.resultNotDeclaredWithinSection190Period →
    e.presidentMustCallAndSetAnotherElection ∧
      e.daysFromExpiryOfSection190PeriodToPolling ≤ 90) ∧
  (e.electionSetAsideByCourt →
    e.presidentMustCallAndSetAnotherElection ∧
      e.daysFromCourtSetAsideToPolling ≤ 90)

theorem section49_3_election_failure_or_set_aside_requires_repeat_election
    (e : Section49RepeatElection) (h : e.valid)
    (ht : e.resultNotDeclaredWithinSection190Period ∨ e.electionSetAsideByCourt) :
    e.presidentMustCallAndSetAnotherElection := by
  cases ht with
  | inl hLate => exact (h.1 hLate).1
  | inr hSetAside => exact (h.2 hSetAside).1

theorem section49_3_late_result_requires_polling_within_90_days
    (e : Section49RepeatElection) (h : e.valid)
    (hLate : e.resultNotDeclaredWithinSection190Period) :
    e.daysFromExpiryOfSection190PeriodToPolling ≤ 90 :=
  (h.1 hLate).2

theorem section49_3_court_set_aside_requires_polling_within_90_days
    (e : Section49RepeatElection) (h : e.valid)
    (hSetAside : e.electionSetAsideByCourt) :
    e.daysFromCourtSetAsideToPolling ≤ 90 :=
  (h.2 hSetAside).2

/-- Countermodel: a timely court-set-aside election cannot cure a late
polling date measured from expiry of the separate section 190 period. -/
def section49_3_late_result_deadline_countermodel : Section49RepeatElection where
  resultNotDeclaredWithinSection190Period := True
  electionSetAsideByCourt := False
  presidentMustCallAndSetAnotherElection := True
  daysFromExpiryOfSection190PeriodToPolling := 91
  daysFromCourtSetAsideToPolling := 0

theorem section49_3_late_result_over_90_days_is_invalid :
    ¬ section49_3_late_result_deadline_countermodel.valid := by
  intro h
  have hLate := h.1 True.intro
  exact (by decide : ¬ (91 : Nat) ≤ 90) hLate.2

/-- Countermodel: a timely section 190 route cannot cure a late polling date
measured from the date on which a court set the election aside. -/
def section49_3_court_set_aside_deadline_countermodel : Section49RepeatElection where
  resultNotDeclaredWithinSection190Period := False
  electionSetAsideByCourt := True
  presidentMustCallAndSetAnotherElection := True
  daysFromExpiryOfSection190PeriodToPolling := 0
  daysFromCourtSetAsideToPolling := 91

theorem section49_3_court_set_aside_over_90_days_is_invalid :
    ¬ section49_3_court_set_aside_deadline_countermodel.valid := by
  intro h
  have hSetAside := h.2 True.intro
  exact (by decide : ¬ (91 : Nat) ≤ 90) hSetAside.2

/-- Section 49(4): the Assembly remains competent through the day before
polling for its successor. -/
structure Section49CaretakerCompetence where
  dissolutionOrExpiryDay : Nat
  competenceStartDay : Nat
  competenceBeginsOnDissolutionOrExpiry : Prop
  assemblyRemainsCompetentThroughFinalDay : Prop
  finalDayOfAssemblyCompetence : Nat
  firstPollingDayForNextAssembly : Nat

def Section49CaretakerCompetence.valid
    (c : Section49CaretakerCompetence) : Prop :=
  c.competenceBeginsOnDissolutionOrExpiry ∧
  c.competenceStartDay = c.dissolutionOrExpiryDay ∧
  c.assemblyRemainsCompetentThroughFinalDay ∧
  c.dissolutionOrExpiryDay ≤ c.finalDayOfAssemblyCompetence ∧
  c.finalDayOfAssemblyCompetence + 1 = c.firstPollingDayForNextAssembly

theorem section49_4_assembly_competence_starts_on_dissolution_or_expiry
    (c : Section49CaretakerCompetence) (h : c.valid) :
    c.competenceStartDay = c.dissolutionOrExpiryDay := h.2.1

theorem section49_4_assembly_competence_runs_until_day_before_polling
    (c : Section49CaretakerCompetence) (h : c.valid) :
    c.assemblyRemainsCompetentThroughFinalDay ∧
      c.finalDayOfAssemblyCompetence + 1 = c.firstPollingDayForNextAssembly :=
  ⟨h.2.2.1, h.2.2.2.2⟩

/-- Countermodel: a gap after dissolution/expiry before the Assembly's
caretaker competence begins violates section 49(4). -/
def section49_4_delayed_caretaker_start_countermodel :
    Section49CaretakerCompetence where
  dissolutionOrExpiryDay := 100
  competenceStartDay := 101
  competenceBeginsOnDissolutionOrExpiry := True
  assemblyRemainsCompetentThroughFinalDay := True
  finalDayOfAssemblyCompetence := 109
  firstPollingDayForNextAssembly := 110

theorem section49_4_delayed_caretaker_start_is_invalid :
    ¬ section49_4_delayed_caretaker_start_countermodel.valid := by
  intro h
  have hStart := h.2.1
  exact (by decide : ¬ (101 : Nat) = 100) hStart

/-! ## Section 49 — term, election deadlines and caretaker competence -/

/-- The five-year term is not a lower bound or a discretionary estimate. -/
def section49_four_year_term_countermodel : Section49AssemblyTerm where
  termYears := 4

theorem section49_four_year_term_is_invalid :
    ¬ section49_four_year_term_countermodel.valid := by
  simp [Section49AssemblyTerm.valid, section49_four_year_term_countermodel]

def section49_five_year_term_witness : Section49AssemblyTerm where
  termYears := 5

theorem section49_five_year_term_is_valid :
    section49_five_year_term_witness.valid := by
  rfl

/-- Both independent subsection (2) triggers may reach the 90-day boundary;
neither clock is substituted for the other. -/
def section49_2_exactly_ninety_days_witness : Section49PostTermElection where
  dissolvedUnderSection50 := True
  termExpired := True
  presidentMustCallElection := True
  presidentMustSetElectionDates := True
  proclamationByPresident := True
  daysFromDissolutionToPolling := 90
  daysFromTermExpiryToPolling := 90
  proclamationMayBeIssuedBeforeTermExpiry := True
  proclamationMayBeIssuedAfterTermExpiry := True

theorem section49_2_exactly_ninety_days_is_valid :
    section49_2_exactly_ninety_days_witness.valid := by
  simp [Section49PostTermElection.valid,
    section49_2_exactly_ninety_days_witness]

/-- Countermodel: the President cannot omit the mandatory election call
after a qualifying dissolution. -/
def section49_2_missing_election_call_countermodel :
    Section49PostTermElection where
  dissolvedUnderSection50 := True
  termExpired := False
  presidentMustCallElection := False
  presidentMustSetElectionDates := True
  proclamationByPresident := True
  daysFromDissolutionToPolling := 90
  daysFromTermExpiryToPolling := 0
  proclamationMayBeIssuedBeforeTermExpiry := True
  proclamationMayBeIssuedAfterTermExpiry := True

theorem section49_2_election_call_cannot_be_omitted :
    ¬ section49_2_missing_election_call_countermodel.valid := by
  simp [Section49PostTermElection.valid,
    section49_2_missing_election_call_countermodel]

/-- Countermodel: the President's date-setting duty is independently
mandatory, even where an election is called and polling is timely. -/
def section49_2_missing_date_setting_countermodel :
    Section49PostTermElection where
  dissolvedUnderSection50 := False
  termExpired := True
  presidentMustCallElection := True
  presidentMustSetElectionDates := False
  proclamationByPresident := True
  daysFromDissolutionToPolling := 0
  daysFromTermExpiryToPolling := 90
  proclamationMayBeIssuedBeforeTermExpiry := True
  proclamationMayBeIssuedAfterTermExpiry := True

theorem section49_2_date_setting_cannot_be_omitted :
    ¬ section49_2_missing_date_setting_countermodel.valid := by
  simp [Section49PostTermElection.valid,
    section49_2_missing_date_setting_countermodel]

/-- Both subsection (3) triggers may reach their own 90-day boundary
simultaneously without collapsing their separate clocks. -/
def section49_3_exactly_ninety_days_witness : Section49RepeatElection where
  resultNotDeclaredWithinSection190Period := True
  electionSetAsideByCourt := True
  presidentMustCallAndSetAnotherElection := True
  daysFromExpiryOfSection190PeriodToPolling := 90
  daysFromCourtSetAsideToPolling := 90

theorem section49_3_exactly_ninety_days_is_valid :
    section49_3_exactly_ninety_days_witness.valid := by
  simp [Section49RepeatElection.valid,
    section49_3_exactly_ninety_days_witness]

/-- Countermodel: the President cannot omit the duty to call another
election when either subsection (3) trigger occurs. -/
def section49_3_missing_repeat_election_countermodel : Section49RepeatElection where
  resultNotDeclaredWithinSection190Period := True
  electionSetAsideByCourt := False
  presidentMustCallAndSetAnotherElection := False
  daysFromExpiryOfSection190PeriodToPolling := 90
  daysFromCourtSetAsideToPolling := 0

theorem section49_3_repeat_election_duty_cannot_be_omitted :
    ¬ section49_3_missing_repeat_election_countermodel.valid := by
  simp [Section49RepeatElection.valid,
    section49_3_missing_repeat_election_countermodel]

/-- Positive boundary witness: the Assembly's competence starts on the
dissolution/expiry day and ends on the day immediately before polling. -/
def section49_4_exact_caretaker_period_witness :
    Section49CaretakerCompetence where
  dissolutionOrExpiryDay := 100
  competenceStartDay := 100
  competenceBeginsOnDissolutionOrExpiry := True
  assemblyRemainsCompetentThroughFinalDay := True
  finalDayOfAssemblyCompetence := 109
  firstPollingDayForNextAssembly := 110

theorem section49_4_exact_caretaker_period_is_valid :
    section49_4_exact_caretaker_period_witness.valid := by
  simp [Section49CaretakerCompetence.valid,
    section49_4_exact_caretaker_period_witness]

/-- Countermodel: the Assembly cannot remain competent on the successor
Assembly's polling day under the day-before boundary. -/
def section49_4_competence_extends_to_polling_day_countermodel :
    Section49CaretakerCompetence where
  dissolutionOrExpiryDay := 100
  competenceStartDay := 100
  competenceBeginsOnDissolutionOrExpiry := True
  assemblyRemainsCompetentThroughFinalDay := True
  finalDayOfAssemblyCompetence := 110
  firstPollingDayForNextAssembly := 110

theorem section49_4_competence_cannot_extend_to_polling_day :
    ¬ section49_4_competence_extends_to_polling_day_countermodel.valid := by
  intro h
  have hBoundary := h.2.2.2.2
  exact (by decide : ¬ (110 : Nat) + 1 = 110) hBoundary

/-- Composite model retaining the term, post-term election, repeat-election
and caretaker-competence rules as four separate components. -/
structure Section49Complete where
  assemblyTerm : Section49AssemblyTerm
  postTermElection : Section49PostTermElection
  repeatElection : Section49RepeatElection
  caretakerCompetence : Section49CaretakerCompetence

def Section49Complete.valid (s : Section49Complete) : Prop :=
  s.assemblyTerm.valid ∧ s.postTermElection.valid ∧
    s.repeatElection.valid ∧ s.caretakerCompetence.valid

theorem section49_complete_model_preserves_all_four_subsections
    (s : Section49Complete) (h : s.valid) :
    s.assemblyTerm.valid ∧ s.postTermElection.valid ∧
      s.repeatElection.valid ∧ s.caretakerCompetence.valid := h

/-- Section 50(1): both a majority resolution of all Assembly members and
three years since election trigger the President's dissolution duty. -/
structure Section50PresidentialDissolution where
  assemblyResolutionToDissolve : Prop
  votesSupportingResolution : Nat
  totalAssemblyMembers : Nat
  atLeastThreeYearsSinceElection : Prop
  presidentMustDissolve : Prop

def Section50PresidentialDissolution.hasMajorityOfTotalMembership
    (d : Section50PresidentialDissolution) : Prop :=
  d.votesSupportingResolution * 2 > d.totalAssemblyMembers

def Section50PresidentialDissolution.valid
    (d : Section50PresidentialDissolution) : Prop :=
  (d.assemblyResolutionToDissolve ∧
    d.hasMajorityOfTotalMembership ∧
    d.atLeastThreeYearsSinceElection) → d.presidentMustDissolve

theorem section50_1_majority_is_measured_against_total_membership
    (d : Section50PresidentialDissolution) :
    d.hasMajorityOfTotalMembership ↔
      d.votesSupportingResolution * 2 > d.totalAssemblyMembers :=
  Iff.rfl

theorem section50_1_majority_resolution_after_three_years_requires_dissolution
    (d : Section50PresidentialDissolution) (h : d.valid)
    (hr : d.assemblyResolutionToDissolve)
    (hm : d.votesSupportingResolution * 2 > d.totalAssemblyMembers)
    (hy : d.atLeastThreeYearsSinceElection) : d.presidentMustDissolve :=
  h ⟨hr, hm, hy⟩

/-- A majority resolution alone, before the three-year condition is met,
does not activate the mandatory dissolution rule in section 50(1). This
does not assert that no other constitutional dissolution route exists. -/
def section50_1_early_resolution_countermodel :
    Section50PresidentialDissolution where
  assemblyResolutionToDissolve := True
  votesSupportingResolution := 201
  totalAssemblyMembers := 400
  atLeastThreeYearsSinceElection := False
  presidentMustDissolve := False

theorem section50_1_early_resolution_does_not_trigger_mandatory_dissolution :
    section50_1_early_resolution_countermodel.valid := by
  simp [Section50PresidentialDissolution.valid,
    Section50PresidentialDissolution.hasMajorityOfTotalMembership,
    section50_1_early_resolution_countermodel]

/-- Exactly half the total membership is not a majority, even if every
other section 50(1) condition is met. -/
def section50_1_half_membership_countermodel :
    Section50PresidentialDissolution where
  assemblyResolutionToDissolve := True
  votesSupportingResolution := 200
  totalAssemblyMembers := 400
  atLeastThreeYearsSinceElection := True
  presidentMustDissolve := False

theorem section50_1_half_membership_is_not_a_majority :
    section50_1_half_membership_countermodel.valid := by
  simp [Section50PresidentialDissolution.valid,
    Section50PresidentialDissolution.hasMajorityOfTotalMembership,
    section50_1_half_membership_countermodel]

/-- Section 50(2): a presidential vacancy and failure to elect a new
President within 30 days trigger the Acting President's dissolution duty. -/
structure Section50ActingPresidentDissolution where
  vacancyInOfficeOfPresident : Prop
  noNewPresidentElectedWithin30Days : Prop
  actingPresidentMustDissolve : Prop

def Section50ActingPresidentDissolution.valid
    (d : Section50ActingPresidentDissolution) : Prop :=
  (d.vacancyInOfficeOfPresident ∧ d.noNewPresidentElectedWithin30Days) →
    d.actingPresidentMustDissolve

theorem section50_2_vacancy_and_30_day_failure_require_dissolution
    (d : Section50ActingPresidentDissolution) (h : d.valid)
    (hv : d.vacancyInOfficeOfPresident)
    (hn : d.noNewPresidentElectedWithin30Days) :
    d.actingPresidentMustDissolve := h ⟨hv, hn⟩

/-- A vacancy without failure to elect within 30 days does not activate
section 50(2)'s mandatory dissolution trigger. -/
def section50_2_vacancy_without_30_day_failure_countermodel :
    Section50ActingPresidentDissolution where
  vacancyInOfficeOfPresident := True
  noNewPresidentElectedWithin30Days := False
  actingPresidentMustDissolve := False

theorem section50_2_vacancy_alone_does_not_trigger_mandatory_dissolution :
    section50_2_vacancy_without_30_day_failure_countermodel.valid := by
  simp [Section50ActingPresidentDissolution.valid,
    section50_2_vacancy_without_30_day_failure_countermodel]

/-! ## Section 50 — presidential and acting-presidential dissolution -/

/-- Positive witness: 201 of 400 members is a majority of the total
membership and, after three years, activates the President's duty. -/
def section50_1_majority_after_three_years_witness :
    Section50PresidentialDissolution where
  assemblyResolutionToDissolve := True
  votesSupportingResolution := 201
  totalAssemblyMembers := 400
  atLeastThreeYearsSinceElection := True
  presidentMustDissolve := True

theorem section50_1_majority_after_three_years_requires_dissolution :
    section50_1_majority_after_three_years_witness.valid := by
  simp [Section50PresidentialDissolution.valid,
    Section50PresidentialDissolution.hasMajorityOfTotalMembership,
    section50_1_majority_after_three_years_witness]

/-- Countermodel: when all trigger conditions are present, the President
cannot omit the mandatory dissolution. -/
def section50_1_missing_dissolution_countermodel :
    Section50PresidentialDissolution where
  assemblyResolutionToDissolve := True
  votesSupportingResolution := 201
  totalAssemblyMembers := 400
  atLeastThreeYearsSinceElection := True
  presidentMustDissolve := False

theorem section50_1_dissolution_duty_cannot_be_omitted :
    ¬ section50_1_missing_dissolution_countermodel.valid := by
  simp [Section50PresidentialDissolution.valid,
    Section50PresidentialDissolution.hasMajorityOfTotalMembership,
    section50_1_missing_dissolution_countermodel]

/-- Refined clock model: the thirty-day trigger is represented by elapsed
time from the presidential vacancy and the absence of a new election in
that period, rather than by an unexamined Boolean alone. -/
structure Section50ActingPresidentDissolutionClock where
  vacancyInOfficeOfPresident : Prop
  daysFromVacancyToAssessment : Nat
  newPresidentElectedWithinThirtyDays : Prop
  actingPresidentMustDissolve : Prop

def Section50ActingPresidentDissolutionClock.valid
    (d : Section50ActingPresidentDissolutionClock) : Prop :=
  (d.vacancyInOfficeOfPresident ∧
    d.daysFromVacancyToAssessment ≥ 30 ∧
    ¬ d.newPresidentElectedWithinThirtyDays) →
    d.actingPresidentMustDissolve

/-- At the exact thirtieth day, with no President elected within the
period, the Acting President's mandatory dissolution duty is active. -/
def section50_2_thirtieth_day_witness :
    Section50ActingPresidentDissolutionClock where
  vacancyInOfficeOfPresident := True
  daysFromVacancyToAssessment := 30
  newPresidentElectedWithinThirtyDays := False
  actingPresidentMustDissolve := True

theorem section50_2_thirtieth_day_requires_dissolution :
    section50_2_thirtieth_day_witness.valid := by
  simp [Section50ActingPresidentDissolutionClock.valid,
    section50_2_thirtieth_day_witness]

/-- Before the thirtieth day, the clock-based subsection (2) trigger is
not yet established by elapsed time alone. -/
def section50_2_twenty_ninth_day_countermodel :
    Section50ActingPresidentDissolutionClock where
  vacancyInOfficeOfPresident := True
  daysFromVacancyToAssessment := 29
  newPresidentElectedWithinThirtyDays := False
  actingPresidentMustDissolve := False

theorem section50_2_twenty_ninth_day_does_not_trigger_dissolution :
    section50_2_twenty_ninth_day_countermodel.valid := by
  simp [Section50ActingPresidentDissolutionClock.valid,
    section50_2_twenty_ninth_day_countermodel]

/-- Countermodel: once the thirty-day trigger is satisfied, the Acting
President cannot omit the mandatory dissolution. -/
def section50_2_missing_dissolution_countermodel :
    Section50ActingPresidentDissolutionClock where
  vacancyInOfficeOfPresident := True
  daysFromVacancyToAssessment := 30
  newPresidentElectedWithinThirtyDays := False
  actingPresidentMustDissolve := False

theorem section50_2_dissolution_duty_cannot_be_omitted :
    ¬ section50_2_missing_dissolution_countermodel.valid := by
  simp [Section50ActingPresidentDissolutionClock.valid,
    section50_2_missing_dissolution_countermodel]

/-- Integrated parent model keeps the Assembly-resolution route and the
Acting-President vacancy route separate. -/
structure Section50Complete where
  presidentialDissolution : Section50PresidentialDissolution
  actingPresidentDissolution : Section50ActingPresidentDissolution
  actingPresidentClock : Section50ActingPresidentDissolutionClock

def Section50Complete.valid (s : Section50Complete) : Prop :=
  s.presidentialDissolution.valid ∧
    s.actingPresidentDissolution.valid ∧
    s.actingPresidentClock.valid

theorem section50_complete_model_preserves_both_dissolution_routes
    (s : Section50Complete) (h : s.valid) :
    s.presidentialDissolution.valid ∧
      s.actingPresidentDissolution.valid ∧
      s.actingPresidentClock.valid := h

/-- Refined subsection (1) clock: the three-year threshold is represented
as elapsed whole years from election, alongside the total-membership
majority and the Assembly resolution. -/
structure Section50PresidentialDissolutionClock where
  assemblyResolutionToDissolve : Prop
  votesSupportingResolution : Nat
  totalAssemblyMembers : Nat
  yearsSinceElection : Nat
  presidentMustDissolve : Prop

def Section50PresidentialDissolutionClock.valid
    (d : Section50PresidentialDissolutionClock) : Prop :=
  (d.assemblyResolutionToDissolve ∧
    d.votesSupportingResolution * 2 > d.totalAssemblyMembers ∧
    d.yearsSinceElection ≥ 3) →
    d.presidentMustDissolve

/-- Exactly three years, with a majority of the total membership, satisfies
the subsection (1) temporal threshold. -/
def section50_1_exactly_three_years_witness :
    Section50PresidentialDissolutionClock where
  assemblyResolutionToDissolve := True
  votesSupportingResolution := 201
  totalAssemblyMembers := 400
  yearsSinceElection := 3
  presidentMustDissolve := True

theorem section50_1_exactly_three_years_requires_dissolution :
    section50_1_exactly_three_years_witness.valid := by
  simp [Section50PresidentialDissolutionClock.valid,
    section50_1_exactly_three_years_witness]

/-- Two years is insufficient even with a majority resolution. -/
def section50_1_two_years_countermodel :
    Section50PresidentialDissolutionClock where
  assemblyResolutionToDissolve := True
  votesSupportingResolution := 201
  totalAssemblyMembers := 400
  yearsSinceElection := 2
  presidentMustDissolve := False

theorem section50_1_two_years_does_not_trigger_dissolution :
    section50_1_two_years_countermodel.valid := by
  simp [Section50PresidentialDissolutionClock.valid,
    section50_1_two_years_countermodel]

/-- The vacancy condition is independently necessary under subsection
(2); failure to elect within 30 days alone is insufficient. -/
def section50_2_no_vacancy_countermodel :
    Section50ActingPresidentDissolution where
  vacancyInOfficeOfPresident := False
  noNewPresidentElectedWithin30Days := True
  actingPresidentMustDissolve := False

theorem section50_2_no_vacancy_does_not_trigger_dissolution :
    section50_2_no_vacancy_countermodel.valid := by
  simp [Section50ActingPresidentDissolution.valid,
    section50_2_no_vacancy_countermodel]

/-- LEGACY aggregate retained for compatibility only. The operative
Section 51 mapping is split across Section51FirstSitting,
Section51ExtraordinarySitting and Section51AlternativePlaceSitting, which
separately model the mandatory first sitting, permissive presidential power
and conditional alternative-venue restrictions. -/
structure AssemblySittings where
  firstSittingAfterElection : Prop
  daysAfterElectionResult : Nat
  timeAndDateSetByChiefJustice : Prop
  AssemblyDeterminesOtherSittingsAndRecess : Prop
  presidentMaySummonExtraordinarySitting : Prop
  alternativePlaceSitting : Prop
  alternativePlaceGroundIsPublicInterestSecurityOrConvenience : Prop
  alternativePlaceProvidedForInAssemblyRules : Prop

def AssemblySittings.valid (s : AssemblySittings) : Prop :=
  (s.firstSittingAfterElection →
    s.daysAfterElectionResult ≤ 14 ∧ s.timeAndDateSetByChiefJustice) ∧
  s.AssemblyDeterminesOtherSittingsAndRecess ∧
  s.presidentMaySummonExtraordinarySitting ∧
  (s.alternativePlaceSitting →
    s.alternativePlaceGroundIsPublicInterestSecurityOrConvenience ∧
    s.alternativePlaceProvidedForInAssemblyRules)

/-- Section 52 (the source transcription labels this heading 53): the
Assembly elects Speaker and Deputy Speaker and follows Schedule 3 Part A. -/
structure AssemblyPresidingOfficers where
  speakerAndDeputyElectedFromMembers : Prop
  electedAtFirstSittingOrWhenVacancy : Prop
  chiefJusticeOrDesignatedJudgePresidesOverSpeakerElection : Prop
  speakerPresidesOverDeputyElection : Prop
  schedule3PartAProcedureApplied : Prop
  removalByAssemblyResolution : Prop
  majorityOfMembersPresentForRemoval : Prop

def AssemblyPresidingOfficers.valid
    (p : AssemblyPresidingOfficers) : Prop :=
  p.speakerAndDeputyElectedFromMembers ∧
  p.electedAtFirstSittingOrWhenVacancy ∧
  p.chiefJusticeOrDesignatedJudgePresidesOverSpeakerElection ∧
  p.speakerPresidesOverDeputyElection ∧ p.schedule3PartAProcedureApplied ∧
  (p.removalByAssemblyResolution → p.majorityOfMembersPresentForRemoval)


/-! ## Clause-specific formalisation: National Assembly sittings -/

/-- Section 51(1): first sitting after election within 14 days of result
declaration, timed and dated by the Chief Justice; later sittings and recess
periods are determined by the Assembly. -/
structure Section51FirstSitting where
  electionOccurred : Prop
  firstSittingMustTakePlace : Prop
  daysAfterElectionResultDeclared : Nat
  chiefJusticeDeterminesTimeAndDate : Prop
  assemblyDeterminesTimeOfOtherSittings : Prop
  assemblyDeterminesDurationOfOtherSittings : Prop
  assemblyDeterminesRecessPeriods : Prop

def Section51FirstSitting.valid (s : Section51FirstSitting) : Prop :=
  (s.electionOccurred →
    s.firstSittingMustTakePlace ∧
    s.daysAfterElectionResultDeclared ≤ 14 ∧
    s.chiefJusticeDeterminesTimeAndDate) ∧
  s.assemblyDeterminesTimeOfOtherSittings ∧
  s.assemblyDeterminesDurationOfOtherSittings ∧ s.assemblyDeterminesRecessPeriods

theorem section51_1_first_sitting_within_fourteen_days
    (s : Section51FirstSitting) (h : s.valid)
    (he : s.electionOccurred) :
    s.firstSittingMustTakePlace ∧
      s.daysAfterElectionResultDeclared ≤ 14 ∧
      s.chiefJusticeDeterminesTimeAndDate := h.1 he

/-- Countermodel: a first sitting 15 days after declaration of the election
result violates the mandatory 14-day limit. -/
def section51_1_late_first_sitting_countermodel : Section51FirstSitting where
  electionOccurred := True
  firstSittingMustTakePlace := True
  daysAfterElectionResultDeclared := 15
  chiefJusticeDeterminesTimeAndDate := True
  assemblyDeterminesTimeOfOtherSittings := True
  assemblyDeterminesDurationOfOtherSittings := True
  assemblyDeterminesRecessPeriods := True

theorem section51_1_first_sitting_after_fourteen_days_is_invalid :
    ¬ section51_1_late_first_sitting_countermodel.valid := by
  simp [Section51FirstSitting.valid,
    section51_1_late_first_sitting_countermodel]

/-- Positive boundary witness: day fourteen is included in the
constitutional outer limit. -/
def section51_1_fourteenth_day_boundary_witness : Section51FirstSitting where
  electionOccurred := True
  firstSittingMustTakePlace := True
  daysAfterElectionResultDeclared := 14
  chiefJusticeDeterminesTimeAndDate := True
  assemblyDeterminesTimeOfOtherSittings := True
  assemblyDeterminesDurationOfOtherSittings := True
  assemblyDeterminesRecessPeriods := True

theorem section51_1_fourteenth_day_boundary_is_compliant :
    section51_1_fourteenth_day_boundary_witness.valid := by
  simp [Section51FirstSitting.valid,
    section51_1_fourteenth_day_boundary_witness]

/-- The Chief Justice's determination of the first sitting's time and
date is an independent requirement, not a consequence of meeting day 14. -/
def section51_1_missing_chief_justice_determination_countermodel :
    Section51FirstSitting where
  electionOccurred := True
  firstSittingMustTakePlace := True
  daysAfterElectionResultDeclared := 14
  chiefJusticeDeterminesTimeAndDate := False
  assemblyDeterminesTimeOfOtherSittings := True
  assemblyDeterminesDurationOfOtherSittings := True
  assemblyDeterminesRecessPeriods := True

theorem section51_1_chief_justice_determination_is_required :
    ¬ section51_1_missing_chief_justice_determination_countermodel.valid := by
  simp [Section51FirstSitting.valid,
    section51_1_missing_chief_justice_determination_countermodel]

/-- Later-sitting scheduling, duration and recess authority are three
separate Assembly responsibilities. -/
theorem section51_1_later_sitting_and_recess_responsibilities_are_independent
    (s : Section51FirstSitting) (h : s.valid) :
    s.assemblyDeterminesTimeOfOtherSittings ∧
      s.assemblyDeterminesDurationOfOtherSittings ∧
      s.assemblyDeterminesRecessPeriods :=
  ⟨h.2.1, h.2.2.1, h.2.2.2⟩

theorem section51_1_assembly_determines_later_sittings_and_recess
    (s : Section51FirstSitting) (h : s.valid) :
    s.assemblyDeterminesTimeOfOtherSittings ∧
      s.assemblyDeterminesDurationOfOtherSittings ∧
      s.assemblyDeterminesRecessPeriods := ⟨h.2.1, h.2.2.1, h.2.2.2⟩

/-- Section 51(2): permissive presidential power, extraordinary sitting,
availability at any time, and special-business purpose. -/
structure Section51ExtraordinarySitting where
  presidentMaySummon : Prop
  extraordinarySitting : Prop
  maySummonAtAnyTime : Prop
  specialBusinessPurpose : Prop

def Section51ExtraordinarySitting.valid (s : Section51ExtraordinarySitting) : Prop :=
  s.presidentMaySummon ∧
    (s.extraordinarySitting →
      s.maySummonAtAnyTime ∧ s.specialBusinessPurpose)

theorem section51_2_presidential_extraordinary_sitting
    (s : Section51ExtraordinarySitting) (h : s.valid) :
    s.presidentMaySummon ∧
      (s.extraordinarySitting →
        s.maySummonAtAnyTime ∧ s.specialBusinessPurpose) := h

/-- The President's permissive power does not oblige its exercise. -/
def section51_2_no_summons_countermodel : Section51ExtraordinarySitting where
  presidentMaySummon := True
  extraordinarySitting := False
  maySummonAtAnyTime := False
  specialBusinessPurpose := False

theorem section51_2_nonexercise_is_permitted :
    section51_2_no_summons_countermodel.valid := by
  simp [Section51ExtraordinarySitting.valid,
    section51_2_no_summons_countermodel]

/-- If the President exercises the power, the sitting must be available at
any time and directed to special business. -/
def section51_2_wrong_purpose_countermodel : Section51ExtraordinarySitting where
  presidentMaySummon := True
  extraordinarySitting := True
  maySummonAtAnyTime := True
  specialBusinessPurpose := False

theorem section51_2_wrong_purpose_is_not_compliant :
    ¬ section51_2_wrong_purpose_countermodel.valid := by
  simp [Section51ExtraordinarySitting.valid,
    section51_2_wrong_purpose_countermodel]

inductive Section51AlternativePlaceGround where
  | publicInterest
  | security
  | convenience
  deriving DecidableEq, Repr

def section51AlternativePlaceGrounds : List Section51AlternativePlaceGround :=
  [ .publicInterest, .security, .convenience ]

theorem section51_every_alternative_place_ground_is_listed :
    ∀ ground : Section51AlternativePlaceGround,
      ground ∈ section51AlternativePlaceGrounds := by
  intro ground
  cases ground <;> simp [section51AlternativePlaceGrounds]

/-- Section 51(3): an alternative venue requires one permitted ground and
provision in the Assembly's rules and orders. -/
structure Section51AlternativePlaceSitting where
  sittingAwayFromSeat : Prop
  ground : Section51AlternativePlaceGround
  publicInterestGround : Prop
  securityGround : Prop
  convenienceGround : Prop
  providedForInAssemblyRulesAndOrders : Prop

def Section51AlternativePlaceSitting.valid
    (s : Section51AlternativePlaceSitting) : Prop :=
  (s.sittingAwayFromSeat →
    ((s.ground = .publicInterest → s.publicInterestGround) ∧
     (s.ground = .security → s.securityGround) ∧
     (s.ground = .convenience → s.convenienceGround)) ∧
    s.providedForInAssemblyRulesAndOrders)

theorem section51_3_alternative_place_constraints
    (s : Section51AlternativePlaceSitting) (h : s.valid)
    (ha : s.sittingAwayFromSeat) :
    ((s.ground = .publicInterest → s.publicInterestGround) ∧
     (s.ground = .security → s.securityGround) ∧
     (s.ground = .convenience → s.convenienceGround)) ∧
      s.providedForInAssemblyRulesAndOrders := h ha

/-- Countermodel: a qualifying public-interest ground cannot authorise an
alternative venue that is not provided for in the Assembly's rules/orders. -/
def section51_3_missing_rules_countermodel : Section51AlternativePlaceSitting where
  sittingAwayFromSeat := True
  ground := .publicInterest
  publicInterestGround := True
  securityGround := False
  convenienceGround := False
  providedForInAssemblyRulesAndOrders := False

theorem section51_3_alternative_venue_without_rules_is_invalid :
    ¬ section51_3_missing_rules_countermodel.valid := by
  simp [Section51AlternativePlaceSitting.valid,
    section51_3_missing_rules_countermodel]

/-- Countermodel: rules authorising an alternative venue do not cure the
absence of its selected constitutional ground. -/
def section51_3_missing_ground_countermodel : Section51AlternativePlaceSitting where
  sittingAwayFromSeat := True
  ground := .security
  publicInterestGround := False
  securityGround := False
  convenienceGround := False
  providedForInAssemblyRulesAndOrders := True

theorem section51_3_alternative_venue_without_ground_is_invalid :
    ¬ section51_3_missing_ground_countermodel.valid := by
  simp [Section51AlternativePlaceSitting.valid,
    section51_3_missing_ground_countermodel]

/-! ## Clause-specific formalisation: Speaker and Deputy Speaker -/

/-- Section 52(1): mandatory election at the first sitting after an election
or when necessary to fill a vacancy. -/
structure Section52ElectionOfPresidingOfficers where
  firstSittingAfterElection : Prop
  vacancyRequiresFilling : Prop
  mustElectSpeaker : Prop
  mustElectDeputySpeaker : Prop
  speakerElectedFromAmongAssemblyMembers : Prop
  deputySpeakerElectedFromAmongAssemblyMembers : Prop

def Section52ElectionOfPresidingOfficers.valid
    (e : Section52ElectionOfPresidingOfficers) : Prop :=
  (e.firstSittingAfterElection ∨ e.vacancyRequiresFilling) →
    (e.mustElectSpeaker ∧ e.mustElectDeputySpeaker ∧
      e.speakerElectedFromAmongAssemblyMembers ∧
      e.deputySpeakerElectedFromAmongAssemblyMembers)

theorem section52_1_election_required
    (e : Section52ElectionOfPresidingOfficers) (h : e.valid)
    (ht : e.firstSittingAfterElection ∨ e.vacancyRequiresFilling) :
    e.mustElectSpeaker ∧ e.mustElectDeputySpeaker ∧
      e.speakerElectedFromAmongAssemblyMembers ∧
      e.deputySpeakerElectedFromAmongAssemblyMembers := h ht

theorem section52_1_speaker_election_is_mandatory
    (e : Section52ElectionOfPresidingOfficers) (h : e.valid)
    (ht : e.firstSittingAfterElection ∨ e.vacancyRequiresFilling) :
    e.mustElectSpeaker := (h ht).1

theorem section52_1_deputy_speaker_election_is_mandatory
    (e : Section52ElectionOfPresidingOfficers) (h : e.valid)
    (ht : e.firstSittingAfterElection ∨ e.vacancyRequiresFilling) :
    e.mustElectDeputySpeaker := (h ht).2.1

theorem section52_1_speaker_must_be_assembly_member
    (e : Section52ElectionOfPresidingOfficers) (h : e.valid)
    (ht : e.firstSittingAfterElection ∨ e.vacancyRequiresFilling) :
    e.speakerElectedFromAmongAssemblyMembers := (h ht).2.2.1

theorem section52_1_deputy_speaker_must_be_assembly_member
    (e : Section52ElectionOfPresidingOfficers) (h : e.valid)
    (ht : e.firstSittingAfterElection ∨ e.vacancyRequiresFilling) :
    e.deputySpeakerElectedFromAmongAssemblyMembers := (h ht).2.2.2

/-- Countermodel: electing only the Speaker does not satisfy the paired
Speaker-and-Deputy election duty. -/
def section52_1_omitted_deputy_speaker_countermodel :
    Section52ElectionOfPresidingOfficers where
  firstSittingAfterElection := True
  vacancyRequiresFilling := False
  mustElectSpeaker := True
  mustElectDeputySpeaker := False
  speakerElectedFromAmongAssemblyMembers := True
  deputySpeakerElectedFromAmongAssemblyMembers := False

theorem section52_1_omitting_deputy_speaker_is_invalid :
    ¬ section52_1_omitted_deputy_speaker_countermodel.valid := by
  simp [Section52ElectionOfPresidingOfficers.valid,
    section52_1_omitted_deputy_speaker_countermodel]

/-- Countermodel: both offices must be filled from among Assembly members. -/
def section52_1_external_deputy_speaker_countermodel :
    Section52ElectionOfPresidingOfficers where
  firstSittingAfterElection := False
  vacancyRequiresFilling := True
  mustElectSpeaker := True
  mustElectDeputySpeaker := True
  speakerElectedFromAmongAssemblyMembers := True
  deputySpeakerElectedFromAmongAssemblyMembers := False

theorem section52_1_external_deputy_speaker_is_invalid :
    ¬ section52_1_external_deputy_speaker_countermodel.valid := by
  simp [Section52ElectionOfPresidingOfficers.valid,
    section52_1_external_deputy_speaker_countermodel]

/-- Countermodel: the Assembly cannot omit the Speaker election while
purporting to fill the presiding offices. -/
def section52_1_omitted_speaker_countermodel :
    Section52ElectionOfPresidingOfficers where
  firstSittingAfterElection := True
  vacancyRequiresFilling := False
  mustElectSpeaker := False
  mustElectDeputySpeaker := True
  speakerElectedFromAmongAssemblyMembers := False
  deputySpeakerElectedFromAmongAssemblyMembers := True

theorem section52_1_omitting_speaker_is_invalid :
    ¬ section52_1_omitted_speaker_countermodel.valid := by
  simp [Section52ElectionOfPresidingOfficers.valid,
    section52_1_omitted_speaker_countermodel]

/-- Countermodel: the Speaker, like the Deputy Speaker, must be elected
from among Assembly members. -/
def section52_1_external_speaker_countermodel :
    Section52ElectionOfPresidingOfficers where
  firstSittingAfterElection := False
  vacancyRequiresFilling := True
  mustElectSpeaker := True
  mustElectDeputySpeaker := True
  speakerElectedFromAmongAssemblyMembers := False
  deputySpeakerElectedFromAmongAssemblyMembers := True

theorem section52_1_external_speaker_is_invalid :
    ¬ section52_1_external_speaker_countermodel.valid := by
  simp [Section52ElectionOfPresidingOfficers.valid,
    section52_1_external_speaker_countermodel]

/-- Section 52(2): the Chief Justice presides or designates another judge
for the Speaker election; the Speaker presides over the Deputy election. -/
structure Section52ElectionPresidingAuthority where
  chiefJusticePresidesOverSpeakerElection : Prop
  chiefJusticeDesignatesAnotherJudge : Prop
  designatedJudgePresidesOverSpeakerElection : Prop
  speakerPresidesOverDeputySpeakerElection : Prop

def Section52ElectionPresidingAuthority.valid
    (a : Section52ElectionPresidingAuthority) : Prop :=
  (a.chiefJusticePresidesOverSpeakerElection ∨
    (a.chiefJusticeDesignatesAnotherJudge ∧
      a.designatedJudgePresidesOverSpeakerElection)) ∧
  a.speakerPresidesOverDeputySpeakerElection

theorem section52_2_election_presiding_authorities
    (a : Section52ElectionPresidingAuthority) (h : a.valid) :
    (a.chiefJusticePresidesOverSpeakerElection ∨
      (a.chiefJusticeDesignatesAnotherJudge ∧
        a.designatedJudgePresidesOverSpeakerElection)) ∧
      a.speakerPresidesOverDeputySpeakerElection := h

/-- Countermodel: the Speaker election cannot proceed under an
unallocated presiding authority. -/
def section52_2_unallocated_speaker_election_countermodel :
    Section52ElectionPresidingAuthority where
  chiefJusticePresidesOverSpeakerElection := False
  chiefJusticeDesignatesAnotherJudge := False
  designatedJudgePresidesOverSpeakerElection := False
  speakerPresidesOverDeputySpeakerElection := True

theorem section52_2_unallocated_speaker_election_is_invalid :
    ¬ section52_2_unallocated_speaker_election_countermodel.valid := by
  simp [Section52ElectionPresidingAuthority.valid,
    section52_2_unallocated_speaker_election_countermodel]

/-- Countermodel: the Chief Justice's authority over the Speaker election
does not displace the Speaker's distinct role in the Deputy Speaker election. -/
def section52_2_wrong_deputy_election_presiding_officer_countermodel :
    Section52ElectionPresidingAuthority where
  chiefJusticePresidesOverSpeakerElection := True
  chiefJusticeDesignatesAnotherJudge := False
  designatedJudgePresidesOverSpeakerElection := False
  speakerPresidesOverDeputySpeakerElection := False

theorem section52_2_wrong_deputy_election_presiding_officer_is_invalid :
    ¬ section52_2_wrong_deputy_election_presiding_officer_countermodel.valid := by
  simp [Section52ElectionPresidingAuthority.valid,
    section52_2_wrong_deputy_election_presiding_officer_countermodel]

/-- Positive witness: a judge designated by the Chief Justice may preside
over the Speaker election, while the Speaker presides over the Deputy
Speaker election. -/
def section52_2_designated_judge_witness :
    Section52ElectionPresidingAuthority where
  chiefJusticePresidesOverSpeakerElection := False
  chiefJusticeDesignatesAnotherJudge := True
  designatedJudgePresidesOverSpeakerElection := True
  speakerPresidesOverDeputySpeakerElection := True

theorem section52_2_designated_judge_route_is_compliant :
    section52_2_designated_judge_witness.valid := by
  simp [Section52ElectionPresidingAuthority.valid,
    section52_2_designated_judge_witness]

/-- Section 52(3): Schedule 3 Part A applies to both elections. -/
structure Section52Schedule3Procedure where
  speakerElectionFollowsSchedule3PartA : Prop
  deputySpeakerElectionFollowsSchedule3PartA : Prop

def Section52Schedule3Procedure.valid
    (p : Section52Schedule3Procedure) : Prop :=
  p.speakerElectionFollowsSchedule3PartA ∧
    p.deputySpeakerElectionFollowsSchedule3PartA

theorem section52_3_schedule3_part_a_applies
    (p : Section52Schedule3Procedure) (h : p.valid) :
    p.speakerElectionFollowsSchedule3PartA ∧
      p.deputySpeakerElectionFollowsSchedule3PartA := h

/-- Positive witness: Part A applies to both the Speaker and Deputy Speaker
elections, as section 52(3) requires. -/
def section52_3_schedule3_application_witness :
    Section52Schedule3Procedure where
  speakerElectionFollowsSchedule3PartA := True
  deputySpeakerElectionFollowsSchedule3PartA := True

theorem section52_3_schedule3_application_is_compliant :
    section52_3_schedule3_application_witness.valid := by
  simp [Section52Schedule3Procedure.valid,
    section52_3_schedule3_application_witness]

/-- Countermodel: omitting Part A for the Speaker election is non-compliant. -/
def section52_3_speaker_schedule_omission_countermodel :
    Section52Schedule3Procedure where
  speakerElectionFollowsSchedule3PartA := False
  deputySpeakerElectionFollowsSchedule3PartA := True

theorem section52_3_speaker_schedule_omission_is_invalid :
    ¬ section52_3_speaker_schedule_omission_countermodel.valid := by
  simp [Section52Schedule3Procedure.valid,
    section52_3_speaker_schedule_omission_countermodel]

/-- Countermodel: omitting Part A for the Deputy Speaker election is
non-compliant. -/
def section52_3_deputy_schedule_omission_countermodel :
    Section52Schedule3Procedure where
  speakerElectionFollowsSchedule3PartA := True
  deputySpeakerElectionFollowsSchedule3PartA := False

theorem section52_3_deputy_schedule_omission_is_invalid :
    ¬ section52_3_deputy_schedule_omission_countermodel.valid := by
  simp [Section52Schedule3Procedure.valid,
    section52_3_deputy_schedule_omission_countermodel]


/-- Section 52(4): removal is by resolution, and a majority of all members
must be present when it is adopted. -/
structure Section52RemovalOfPresidingOfficer where
  mayRemoveByResolution : Prop
  resolutionAdopted : Prop
  membersPresent : Nat
  totalAssemblyMembers : Nat

def Section52RemovalOfPresidingOfficer.valid
    (r : Section52RemovalOfPresidingOfficer) : Prop :=
  r.mayRemoveByResolution ∧
    (r.resolutionAdopted →
      r.membersPresent * 2 > r.totalAssemblyMembers)

theorem section52_4_removal_is_permitted_by_resolution
    (r : Section52RemovalOfPresidingOfficer) (h : r.valid) :
    r.mayRemoveByResolution := h.1

theorem section52_4_removal_requires_majority_presence
    (r : Section52RemovalOfPresidingOfficer) (h : r.valid)
    (hr : r.resolutionAdopted) :
    r.membersPresent * 2 > r.totalAssemblyMembers := h.2 hr

/-- Exactly half the Assembly's total membership is not a majority quorum
for adopting a removal resolution. -/
def section52_4_half_membership_countermodel :
    Section52RemovalOfPresidingOfficer where
  mayRemoveByResolution := True
  resolutionAdopted := True
  membersPresent := 200
  totalAssemblyMembers := 400

theorem section52_4_half_membership_quorum_is_invalid :
    ¬ section52_4_half_membership_countermodel.valid := by
  simp [Section52RemovalOfPresidingOfficer.valid,
    section52_4_half_membership_countermodel]

/-- Positive boundary witness: 201 of 400 members is a strict majority
and satisfies the presence condition. -/
def section52_4_minimum_majority_presence_witness :
    Section52RemovalOfPresidingOfficer where
  mayRemoveByResolution := True
  resolutionAdopted := True
  membersPresent := 201
  totalAssemblyMembers := 400

theorem section52_4_minimum_majority_presence_is_compliant :
    section52_4_minimum_majority_presence_witness.valid := by
  simp [Section52RemovalOfPresidingOfficer.valid,
    section52_4_minimum_majority_presence_witness]

/-- The attendance threshold is conditional on adoption of a removal
resolution; no resolution is not invalid merely because fewer members
are present. -/
def section52_4_no_resolution_low_attendance_witness :
    Section52RemovalOfPresidingOfficer where
  mayRemoveByResolution := True
  resolutionAdopted := False
  membersPresent := 1
  totalAssemblyMembers := 400

theorem section52_4_no_resolution_does_not_trigger_presence_threshold :
    section52_4_no_resolution_low_attendance_witness.valid := by
  simp [Section52RemovalOfPresidingOfficer.valid,
    section52_4_no_resolution_low_attendance_witness]

/-- Section 52(5): additional presiding officers may be elected under the
Assembly's rules, from among members, to assist both principal officers. -/
structure Section52AdditionalPresidingOfficers where
  assemblyMayElectUnderRulesAndOrders : Prop
  additionalOfficersActuallyElected : Prop
  electedFromAmongMembers : Prop
  assistSpeaker : Prop
  assistDeputySpeaker : Prop

def Section52AdditionalPresidingOfficers.valid
    (p : Section52AdditionalPresidingOfficers) : Prop :=
  p.assemblyMayElectUnderRulesAndOrders ∧
    (p.additionalOfficersActuallyElected →
      p.electedFromAmongMembers ∧ p.assistSpeaker ∧ p.assistDeputySpeaker)

theorem section52_5_additional_presiding_officers
    (p : Section52AdditionalPresidingOfficers) (h : p.valid) :
    p.assemblyMayElectUnderRulesAndOrders ∧
      (p.additionalOfficersActuallyElected →
        p.electedFromAmongMembers ∧ p.assistSpeaker ∧ p.assistDeputySpeaker) := h

/-- Section 52(5)'s permissive power does not require additional officers
to be elected. -/
def section52_5_no_additional_officers_countermodel :
    Section52AdditionalPresidingOfficers where
  assemblyMayElectUnderRulesAndOrders := True
  additionalOfficersActuallyElected := False
  electedFromAmongMembers := False
  assistSpeaker := False
  assistDeputySpeaker := False

theorem section52_5_nonexercise_is_permitted :
    section52_5_no_additional_officers_countermodel.valid := by
  simp [Section52AdditionalPresidingOfficers.valid,
    section52_5_no_additional_officers_countermodel]

/-! ## Clause-specific formalisation: Assembly decisions -/

/-- Section 53(1)(a): absent a constitutional exception, a majority of all
members must be present before a vote on a Bill or Bill amendment. -/
structure Section53BillVoteQuorum where
  membersPresent : Nat
  totalAssemblyMembers : Nat
  constitutionProvidesOtherwise : Prop

def Section53BillVoteQuorum.valid (q : Section53BillVoteQuorum) : Prop :=
  ¬ q.constitutionProvidesOtherwise →
    q.membersPresent * 2 > q.totalAssemblyMembers

theorem section53_1_1_bill_vote_majority_quorum
    (q : Section53BillVoteQuorum) (h : q.valid)
    (hex : ¬ q.constitutionProvidesOtherwise) :
    q.membersPresent * 2 > q.totalAssemblyMembers := h hex

def section53_1_1_bill_quorum_below_majority_countermodel :
    Section53BillVoteQuorum where
  membersPresent := 50
  totalAssemblyMembers := 100
  constitutionProvidesOtherwise := False

theorem section53_1_1_bill_quorum_below_majority_is_invalid :
    ¬ section53_1_1_bill_quorum_below_majority_countermodel.valid := by
  simp [Section53BillVoteQuorum.valid,
    section53_1_1_bill_quorum_below_majority_countermodel]


/-- Positive boundary witness: 51 of 100 members is a strict majority
for a Bill vote quorum. -/
def section53_1_1_bill_quorum_boundary_witness : Section53BillVoteQuorum where
  membersPresent := 51
  totalAssemblyMembers := 100
  constitutionProvidesOtherwise := False

theorem section53_1_1_bill_quorum_minimum_majority_is_valid :
    section53_1_1_bill_quorum_boundary_witness.valid := by
  simp [Section53BillVoteQuorum.valid,
    section53_1_1_bill_quorum_boundary_witness]

/-- Section 53(1)(b): absent a constitutional exception, at least one third
of all members must be present before a vote on any other question. -/
structure Section53OtherQuestionQuorum where
  membersPresent : Nat
  totalAssemblyMembers : Nat
  constitutionProvidesOtherwise : Prop

def Section53OtherQuestionQuorum.valid
    (q : Section53OtherQuestionQuorum) : Prop :=
  ¬ q.constitutionProvidesOtherwise →
    q.membersPresent * 3 ≥ q.totalAssemblyMembers

theorem section53_1_2_other_question_one_third_quorum
    (q : Section53OtherQuestionQuorum) (h : q.valid)
    (hex : ¬ q.constitutionProvidesOtherwise) :
    q.membersPresent * 3 ≥ q.totalAssemblyMembers := h hex

def section53_1_2_other_quorum_below_one_third_countermodel :
    Section53OtherQuestionQuorum where
  membersPresent := 33
  totalAssemblyMembers := 100
  constitutionProvidesOtherwise := False

theorem section53_1_2_other_quorum_below_one_third_is_invalid :
    ¬ section53_1_2_other_quorum_below_one_third_countermodel.valid := by
  simp [Section53OtherQuestionQuorum.valid,
    section53_1_2_other_quorum_below_one_third_countermodel]


/-- Positive boundary witness: 34 of 100 members meets the one-third
quorum; 33 does not. -/
def section53_1_2_other_quorum_one_third_boundary_witness :
    Section53OtherQuestionQuorum where
  membersPresent := 34
  totalAssemblyMembers := 100
  constitutionProvidesOtherwise := False

theorem section53_1_2_other_quorum_one_third_boundary_is_valid :
    section53_1_2_other_quorum_one_third_boundary_witness.valid := by
  simp [Section53OtherQuestionQuorum.valid,
    section53_1_2_other_quorum_one_third_boundary_witness]

/-- Section 53(1)(c): absent a constitutional exception, a majority of all
votes cast decides the question. -/
structure Section53MajorityOfVotesCast where
  votesFor : Nat
  totalVotesCast : Nat
  constitutionProvidesOtherwise : Prop

def Section53MajorityOfVotesCast.valid
    (v : Section53MajorityOfVotesCast) : Prop :=
  ¬ v.constitutionProvidesOtherwise →
    v.votesFor * 2 > v.totalVotesCast

theorem section53_1_3_majority_of_votes_cast
    (v : Section53MajorityOfVotesCast) (h : v.valid)
    (hex : ¬ v.constitutionProvidesOtherwise) :
    v.votesFor * 2 > v.totalVotesCast := h hex

def section53_1_3_equal_votes_countermodel :
    Section53MajorityOfVotesCast where
  votesFor := 50
  totalVotesCast := 100
  constitutionProvidesOtherwise := False

theorem section53_1_3_equal_votes_do_not_form_majority :
    ¬ section53_1_3_equal_votes_countermodel.valid := by
  simp [Section53MajorityOfVotesCast.valid,
    section53_1_3_equal_votes_countermodel]


/-- Positive witness: 51 of 100 votes cast is a majority. -/
def section53_1_3_votes_cast_majority_boundary_witness :
    Section53MajorityOfVotesCast where
  votesFor := 51
  totalVotesCast := 100
  constitutionProvidesOtherwise := False

theorem section53_1_3_votes_cast_minimum_majority_is_valid :
    section53_1_3_votes_cast_majority_boundary_witness.valid := by
  simp [Section53MajorityOfVotesCast.valid,
    section53_1_3_votes_cast_majority_boundary_witness]

/-- Section 53(2): the presiding member must cast a deciding vote on a tie;
a deliberative vote is permitted only on a question requiring at least
two-thirds support of all Assembly members. -/
structure Section53PresidingMemberVote where
  isPresidingMember : Prop
  equalNumberOfVotesOnEachSide : Prop
  mustCastDecidingVoteOnTie : Prop
  mayCastDeliberativeVote : Prop
  questionRequiresAtLeastTwoThirdsSupport : Prop
  requiredSupportingVotes : Nat
  totalAssemblyMembers : Nat
  deliberativeVoteCast : Prop
  noDeliberativeVoteOutsideTwoThirdsException : Prop

def Section53PresidingMemberVote.valid
    (v : Section53PresidingMemberVote) : Prop :=
  (v.equalNumberOfVotesOnEachSide →
    v.isPresidingMember ∧ v.mustCastDecidingVoteOnTie) ∧
  (v.mayCastDeliberativeVote →
    v.isPresidingMember ∧ v.questionRequiresAtLeastTwoThirdsSupport ∧
      v.requiredSupportingVotes * 3 ≥ v.totalAssemblyMembers * 2) ∧
  (v.deliberativeVoteCast → v.mayCastDeliberativeVote) ∧
  v.noDeliberativeVoteOutsideTwoThirdsException

theorem section53_2_presiding_member_deciding_vote_on_tie
    (v : Section53PresidingMemberVote) (h : v.valid)
    (ht : v.equalNumberOfVotesOnEachSide) :
    v.isPresidingMember ∧ v.mustCastDecidingVoteOnTie := h.1 ht

/-- Countermodel: a tie cannot be left unresolved by the presiding member. -/
def section53_2_tie_without_deciding_vote_countermodel :
    Section53PresidingMemberVote where
  isPresidingMember := True
  equalNumberOfVotesOnEachSide := True
  mustCastDecidingVoteOnTie := False
  mayCastDeliberativeVote := False
  questionRequiresAtLeastTwoThirdsSupport := False
  requiredSupportingVotes := 0
  totalAssemblyMembers := 100
  deliberativeVoteCast := False
  noDeliberativeVoteOutsideTwoThirdsException := True

theorem section53_2_tie_without_deciding_vote_is_invalid :
    ¬ section53_2_tie_without_deciding_vote_countermodel.valid := by
  simp [Section53PresidingMemberVote.valid,
    section53_2_tie_without_deciding_vote_countermodel]


/-- Positive witness: on a tie, the presiding member exercises the
mandatory deciding vote. -/
def section53_2_tie_with_deciding_vote_witness :
    Section53PresidingMemberVote where
  isPresidingMember := True
  equalNumberOfVotesOnEachSide := True
  mustCastDecidingVoteOnTie := True
  mayCastDeliberativeVote := False
  questionRequiresAtLeastTwoThirdsSupport := False
  requiredSupportingVotes := 0
  totalAssemblyMembers := 100
  deliberativeVoteCast := False
  noDeliberativeVoteOutsideTwoThirdsException := True

theorem section53_2_tie_with_deciding_vote_is_compliant :
    section53_2_tie_with_deciding_vote_witness.valid := by
  simp [Section53PresidingMemberVote.valid,
    section53_2_tie_with_deciding_vote_witness]

theorem section53_2_deliberative_vote_two_thirds_exception
    (v : Section53PresidingMemberVote) (h : v.valid)
    (hm : v.mayCastDeliberativeVote) :
    v.isPresidingMember ∧ v.questionRequiresAtLeastTwoThirdsSupport ∧
      v.requiredSupportingVotes * 3 ≥ v.totalAssemblyMembers * 2 := h.2.1 hm

def section53_2_deliberative_vote_below_two_thirds_countermodel :
    Section53PresidingMemberVote where
  isPresidingMember := True
  equalNumberOfVotesOnEachSide := False
  mustCastDecidingVoteOnTie := False
  mayCastDeliberativeVote := True
  questionRequiresAtLeastTwoThirdsSupport := True
  requiredSupportingVotes := 66
  totalAssemblyMembers := 100
  deliberativeVoteCast := False
  noDeliberativeVoteOutsideTwoThirdsException := True

theorem section53_2_deliberative_vote_below_two_thirds_is_invalid :
    ¬ section53_2_deliberative_vote_below_two_thirds_countermodel.valid := by
  simp [Section53PresidingMemberVote.valid,
    section53_2_deliberative_vote_below_two_thirds_countermodel]


/-- Positive boundary witness: the deliberative-vote exception is
available when the required supporting vote is exactly two-thirds. -/
def section53_2_deliberative_vote_two_thirds_boundary_witness :
    Section53PresidingMemberVote where
  isPresidingMember := True
  equalNumberOfVotesOnEachSide := False
  mustCastDecidingVoteOnTie := False
  mayCastDeliberativeVote := True
  questionRequiresAtLeastTwoThirdsSupport := True
  requiredSupportingVotes := 200
  totalAssemblyMembers := 300
  deliberativeVoteCast := True
  noDeliberativeVoteOutsideTwoThirdsException := True

theorem section53_2_deliberative_vote_two_thirds_boundary_is_valid :
    section53_2_deliberative_vote_two_thirds_boundary_witness.valid := by
  simp [Section53PresidingMemberVote.valid,
    section53_2_deliberative_vote_two_thirds_boundary_witness]

theorem section53_2_no_deliberative_vote_outside_two_thirds_exception
    (v : Section53PresidingMemberVote) (h : v.valid) :
    v.noDeliberativeVoteOutsideTwoThirdsException := h.2.2.2

/-- If the presiding member actually casts a deliberative vote, the
question must require the two-thirds threshold measured against all
Assembly members. -/
theorem section53_2_cast_deliberative_vote_requires_two_thirds_exception
    (v : Section53PresidingMemberVote) (h : v.valid)
    (hc : v.deliberativeVoteCast) :
    v.isPresidingMember ∧ v.questionRequiresAtLeastTwoThirdsSupport ∧
      v.requiredSupportingVotes * 3 ≥ v.totalAssemblyMembers * 2 :=
  h.2.1 (h.2.2.1 hc)

/-- Countermodel: a presiding member cannot cast a deliberative vote on an
ordinary question that has no two-thirds requirement. -/
def section53_2_ordinary_deliberative_vote_countermodel :
    Section53PresidingMemberVote where
  isPresidingMember := True
  equalNumberOfVotesOnEachSide := False
  mustCastDecidingVoteOnTie := False
  mayCastDeliberativeVote := False
  questionRequiresAtLeastTwoThirdsSupport := False
  requiredSupportingVotes := 0
  totalAssemblyMembers := 100
  deliberativeVoteCast := True
  noDeliberativeVoteOutsideTwoThirdsException := False

theorem section53_2_ordinary_deliberative_vote_is_invalid :
    ¬ section53_2_ordinary_deliberative_vote_countermodel.valid := by
  simp [Section53PresidingMemberVote.valid,
    section53_2_ordinary_deliberative_vote_countermodel]

/-- Legacy compatibility aggregate only. Section 54 source mapping uses
`Section54NonMemberExecutiveParticipation`, which distinguishes the President,
non-member Cabinet members and non-member Deputy Ministers. -/
structure NonMemberExecutiveAssemblyParticipation where
  mayAttendAndSpeak : Prop
  subjectToAssemblyRules : Prop
  mayNotVote : Prop

def NonMemberExecutiveAssemblyParticipation.valid
    (p : NonMemberExecutiveAssemblyParticipation) : Prop :=
  p.mayAttendAndSpeak ∧ p.subjectToAssemblyRules ∧ p.mayNotVote

/-- Legacy compatibility aggregate only. It combines Sections 55 and 56
and narrows the unqualified Section 55 oversight reference to a national
organ. Source mapping uses the clause-specific Section 55 and Section 56
structures below. -/
structure NationalAssemblyOversightAndEvidence where
  mayConsiderPassAmendOrRejectLegislation : Prop
  mayInitiateOrPrepareNonMoneyBills : Prop
  accountabilityMechanismsForNationalExecutiveOrgans : Prop
  oversightOfExecutiveAuthorityAndImplementation : Prop
  oversightOfAnyNationalOrganOfState : Prop
  maySummonPersonsForEvidenceOrDocuments : Prop
  mayRequireReportsFromPersonsOrInstitutions : Prop
  compulsionAuthorisedByNationalLawOrAssemblyRules : Prop
  mayReceivePetitionsRepresentationsAndSubmissions : Prop

def NationalAssemblyOversightAndEvidence.valid
    (a : NationalAssemblyOversightAndEvidence) : Prop :=
  a.mayConsiderPassAmendOrRejectLegislation ∧
  a.mayInitiateOrPrepareNonMoneyBills ∧
  a.accountabilityMechanismsForNationalExecutiveOrgans ∧
  a.oversightOfExecutiveAuthorityAndImplementation ∧
  a.oversightOfAnyNationalOrganOfState ∧
  a.maySummonPersonsForEvidenceOrDocuments ∧
  a.mayRequireReportsFromPersonsOrInstitutions ∧
  a.compulsionAuthorisedByNationalLawOrAssemblyRules ∧
  a.mayReceivePetitionsRepresentationsAndSubmissions

/-- Sections 57 and 70: each House controls its internal arrangements and
procedures, establishes committees, and protects minority participation,
representative democracy and accountability. -/
structure HouseRulesAndCommittees where
  houseControlsInternalArrangementsAndProcedures : Prop
  rulesAndOrdersMade : Prop
  committeesEstablished : Prop
  committeeCompositionReflectsPartyRepresentation : Prop
  minorityPartyParticipationProvidedFor : Prop
  representativeAndParticipatoryDemocracyRespected : Prop
  accountabilityAndTransparencyPromoted : Prop
  publicInvolvementProvidedFor : Prop

def HouseRulesAndCommittees.valid (h : HouseRulesAndCommittees) : Prop :=
  h.houseControlsInternalArrangementsAndProcedures ∧
  h.rulesAndOrdersMade ∧ h.committeesEstablished ∧
  h.committeeCompositionReflectsPartyRepresentation ∧
  h.minorityPartyParticipationProvidedFor ∧
  h.representativeAndParticipatoryDemocracyRespected ∧
  h.accountabilityAndTransparencyPromoted ∧ h.publicInvolvementProvidedFor

/-- Legacy compatibility aggregate only. Section 58 source mapping uses
the separate freedom-of-speech, proceedings-immunity, additional-privilege
and remuneration structures below. -/
structure NationalAssemblyPrivilege where
  freedomOfSpeechSubjectToAssemblyRules : Prop
  noCivilOrCriminalLiabilityForProceedings : Prop
  noArrestOrImprisonmentForProceedings : Prop
  noDamagesForProceedings : Prop
  noLiabilityForEvidenceDerivedFromProceedings : Prop
  additionalPrivilegesMayBePrescribedByNationalLaw : Prop
  memberRemunerationDirectChargeOnNationalRevenueFund : Prop

def NationalAssemblyPrivilege.valid
    (p : NationalAssemblyPrivilege) : Prop :=
  p.freedomOfSpeechSubjectToAssemblyRules ∧
  p.noCivilOrCriminalLiabilityForProceedings ∧
  p.noArrestOrImprisonmentForProceedings ∧
  p.noDamagesForProceedings ∧
  p.noLiabilityForEvidenceDerivedFromProceedings ∧
  p.memberRemunerationDirectChargeOnNationalRevenueFund


/-! ## Sections 54–59: clause-specific National Assembly formalisation -/

/-- Section 54 is a standalone unnumbered provision. -/
structure Section54NonMemberExecutiveParticipation where
  presidentMayAttendAndSpeak : Prop
  nonMemberCabinetMemberMayAttendAndSpeak : Prop
  nonMemberDeputyMinisterMayAttendAndSpeak : Prop
  subjectToAssemblyRulesAndOrders : Prop
  mayNotVote : Prop

def Section54NonMemberExecutiveParticipation.valid (p : Section54NonMemberExecutiveParticipation) : Prop :=
  p.presidentMayAttendAndSpeak ∧ p.nonMemberCabinetMemberMayAttendAndSpeak ∧
  p.nonMemberDeputyMinisterMayAttendAndSpeak ∧ p.subjectToAssemblyRulesAndOrders ∧ p.mayNotVote

theorem section54_non_member_executive_participation (p : Section54NonMemberExecutiveParticipation)
    (h : p.valid) : p.subjectToAssemblyRulesAndOrders ∧ p.mayNotVote := ⟨h.2.2.2.1, h.2.2.2.2⟩

/-- Section 54's complete entitlement and limitation set: the President,
non-member Cabinet members and non-member Deputy Ministers may attend and
speak subject to Assembly rules and orders, but none thereby gains a vote. -/
theorem section54_all_participation_conditions
    (p : Section54NonMemberExecutiveParticipation)
    (h : p.valid) :
    p.presidentMayAttendAndSpeak ∧
    p.nonMemberCabinetMemberMayAttendAndSpeak ∧
    p.nonMemberDeputyMinisterMayAttendAndSpeak ∧
    p.subjectToAssemblyRulesAndOrders ∧
    p.mayNotVote := h

/-- Countermodel: attendance and speaking rights do not confer a vote on
non-member executive participants. -/
def section54_non_member_voting_countermodel :
    Section54NonMemberExecutiveParticipation where
  presidentMayAttendAndSpeak := True
  nonMemberCabinetMemberMayAttendAndSpeak := True
  nonMemberDeputyMinisterMayAttendAndSpeak := True
  subjectToAssemblyRulesAndOrders := True
  mayNotVote := False

theorem section54_non_member_executive_vote_is_prohibited :
    ¬ section54_non_member_voting_countermodel.valid := by
  simp [Section54NonMemberExecutiveParticipation.valid,
    section54_non_member_voting_countermodel]

/-- Universal section 54 model. The type parameters range over all
non-member Cabinet members and non-member Deputy Ministers; participation
remains permissive, is subject to Assembly rules when exercised, and never
confers a vote. -/
structure Section54UniversalParticipation
    (NonMemberCabinetMember NonMemberDeputyMinister : Type) where
  presidentMayAttendAndSpeak : Prop
  presidentParticipationExercised : Prop
  presidentCompliesWithAssemblyRules : Prop
  presidentMayVote : Prop
  cabinetMayAttendAndSpeak : NonMemberCabinetMember → Prop
  cabinetParticipationExercised : NonMemberCabinetMember → Prop
  cabinetCompliesWithAssemblyRules : NonMemberCabinetMember → Prop
  cabinetMayVote : NonMemberCabinetMember → Prop
  deputyMayAttendAndSpeak : NonMemberDeputyMinister → Prop
  deputyParticipationExercised : NonMemberDeputyMinister → Prop
  deputyCompliesWithAssemblyRules : NonMemberDeputyMinister → Prop
  deputyMayVote : NonMemberDeputyMinister → Prop

def Section54UniversalParticipation.compliant
    {Cabinet Deputy : Type}
    (p : Section54UniversalParticipation Cabinet Deputy) : Prop :=
  p.presidentMayAttendAndSpeak ∧
    (p.presidentParticipationExercised → p.presidentCompliesWithAssemblyRules) ∧
    ¬ p.presidentMayVote ∧
    (∀ member, p.cabinetMayAttendAndSpeak member ∧
      (p.cabinetParticipationExercised member →
        p.cabinetCompliesWithAssemblyRules member) ∧
      ¬ p.cabinetMayVote member) ∧
    (∀ deputy, p.deputyMayAttendAndSpeak deputy ∧
      (p.deputyParticipationExercised deputy →
        p.deputyCompliesWithAssemblyRules deputy) ∧
      ¬ p.deputyMayVote deputy)

theorem section54_every_eligible_nonmember_executive_may_participate_without_vote
    {Cabinet Deputy : Type}
    (p : Section54UniversalParticipation Cabinet Deputy)
    (h : p.compliant) :
    (∀ member, p.cabinetMayAttendAndSpeak member ∧
      ¬ p.cabinetMayVote member) ∧
    (∀ deputy, p.deputyMayAttendAndSpeak deputy ∧
      ¬ p.deputyMayVote deputy) :=
  ⟨fun member => ⟨(h.2.2.2.1 member).1, (h.2.2.2.1 member).2.2⟩,
   fun deputy => ⟨(h.2.2.2.2 deputy).1, (h.2.2.2.2 deputy).2.2⟩⟩

/-- Countermodel: a non-member Cabinet participant's permission to attend
and speak cannot be converted into a right to vote. -/
def section54_cabinet_vote_countermodel :
    Section54UniversalParticipation Unit Unit where
  presidentMayAttendAndSpeak := True
  presidentParticipationExercised := False
  presidentCompliesWithAssemblyRules := True
  presidentMayVote := False
  cabinetMayAttendAndSpeak := fun _ => True
  cabinetParticipationExercised := fun _ => True
  cabinetCompliesWithAssemblyRules := fun _ => True
  cabinetMayVote := fun _ => True
  deputyMayAttendAndSpeak := fun _ => True
  deputyParticipationExercised := fun _ => False
  deputyCompliesWithAssemblyRules := fun _ => True
  deputyMayVote := fun _ => False

theorem section54_cabinet_vote_is_not_compliant :
    ¬ section54_cabinet_vote_countermodel.compliant := by
  simp [Section54UniversalParticipation.compliant,
    section54_cabinet_vote_countermodel]

structure Section55LegislativeDisposition where
  exercisingLegislativePower : Prop
  legislationBeforeAssembly : Prop
  mayConsider : Prop
  mayPass : Prop
  mayAmend : Prop
  mayReject : Prop

def Section55LegislativeDisposition.valid (p : Section55LegislativeDisposition) : Prop :=
  p.exercisingLegislativePower ∧ (p.legislationBeforeAssembly →
    (p.mayConsider ∧ p.mayPass ∧ p.mayAmend ∧ p.mayReject))

theorem section55_1_a_legislative_disposition (p : Section55LegislativeDisposition)
    (h : p.valid) : p.exercisingLegislativePower ∧
    (p.legislationBeforeAssembly → (p.mayConsider ∧ p.mayPass ∧ p.mayAmend ∧ p.mayReject)) := h

structure Section55LegislativeInitiative where
  mayInitiateOrPrepare : Prop
  isMoneyBill : Prop

def Section55LegislativeInitiative.valid (p : Section55LegislativeInitiative) : Prop :=
  p.mayInitiateOrPrepare → ¬ p.isMoneyBill

theorem section55_1_b_money_bill_exclusion (p : Section55LegislativeInitiative)
    (h : p.valid) (hm : p.mayInitiateOrPrepare) : ¬ p.isMoneyBill := h hm

structure Section55ExecutiveAccountability where
  mustProvideMechanisms : Prop
  allNationalSphereExecutiveOrgansAccountable : Prop

def Section55ExecutiveAccountability.valid (a : Section55ExecutiveAccountability) : Prop :=
  a.mustProvideMechanisms ∧ a.allNationalSphereExecutiveOrgansAccountable

theorem section55_2_a_accountability_mechanisms (a : Section55ExecutiveAccountability)
    (h : a.valid) : a.mustProvideMechanisms ∧ a.allNationalSphereExecutiveOrgansAccountable := h

structure Section55OversightScope where
  mustMaintainOversight : Prop
  nationalExecutiveAuthority : Prop
  includesImplementationOfLegislation : Prop
  anyOrganOfState : Prop

def Section55OversightScope.valid (o : Section55OversightScope) : Prop :=
  o.mustMaintainOversight ∧ o.nationalExecutiveAuthority ∧
  o.includesImplementationOfLegislation ∧ o.anyOrganOfState

theorem section55_2_b_oversight_scope (o : Section55OversightScope)
    (h : o.valid) : o.mustMaintainOversight ∧ o.nationalExecutiveAuthority ∧
    o.includesImplementationOfLegislation ∧ o.anyOrganOfState := h

/-- Universal section 55(2) accountability and oversight. The domains of
national-sphere executive organs and organs of state remain open types: the
model does not pretend to enumerate every constitutional organ. -/
structure Section55AccountabilityAndOversight
    (NationalExecutiveOrgan OrganOfState : Type) where
  mustProvideAccountabilityMechanisms : Prop
  nationalExecutiveOrganAccountable : NationalExecutiveOrgan → Prop
  mustMaintainOversight : Prop
  nationalExecutiveAuthorityUnderOversight : Prop
  oversightIncludesImplementationOfLegislation : Prop
  organOfStateUnderOversight : OrganOfState → Prop

def Section55AccountabilityAndOversight.compliant
    {NationalExecutiveOrgan OrganOfState : Type}
    (a : Section55AccountabilityAndOversight NationalExecutiveOrgan OrganOfState) : Prop :=
  a.mustProvideAccountabilityMechanisms ∧
  (∀ organ, a.nationalExecutiveOrganAccountable organ) ∧
  a.mustMaintainOversight ∧
  a.nationalExecutiveAuthorityUnderOversight ∧
  a.oversightIncludesImplementationOfLegislation ∧
  (∀ organ, a.organOfStateUnderOversight organ)

theorem section55_2_a_every_national_executive_organ_accountable
    {NationalExecutiveOrgan OrganOfState : Type}
    (a : Section55AccountabilityAndOversight NationalExecutiveOrgan OrganOfState)
    (h : a.compliant) (organ : NationalExecutiveOrgan) :
    a.nationalExecutiveOrganAccountable organ := h.2.1 organ

theorem section55_2_b_every_organ_of_state_under_oversight
    {NationalExecutiveOrgan OrganOfState : Type}
    (a : Section55AccountabilityAndOversight NationalExecutiveOrgan OrganOfState)
    (h : a.compliant) (organ : OrganOfState) :
    a.organOfStateUnderOversight organ := h.2.2.2.2.2 organ

def section55_2_a_missing_accountability_countermodel :
    Section55AccountabilityAndOversight Unit Unit where
  mustProvideAccountabilityMechanisms := True
  nationalExecutiveOrganAccountable := fun _ => False
  mustMaintainOversight := True
  nationalExecutiveAuthorityUnderOversight := True
  oversightIncludesImplementationOfLegislation := True
  organOfStateUnderOversight := fun _ => True

theorem section55_2_a_every_national_executive_organ_must_be_accountable :
    ¬ section55_2_a_missing_accountability_countermodel.compliant := by
  simp [Section55AccountabilityAndOversight.compliant,
    section55_2_a_missing_accountability_countermodel]

def section55_2_b_missing_organ_oversight_countermodel :
    Section55AccountabilityAndOversight Unit Unit where
  mustProvideAccountabilityMechanisms := True
  nationalExecutiveOrganAccountable := fun _ => True
  mustMaintainOversight := True
  nationalExecutiveAuthorityUnderOversight := True
  oversightIncludesImplementationOfLegislation := True
  organOfStateUnderOversight := fun _ => False

theorem section55_2_b_every_organ_of_state_must_be_under_oversight :
    ¬ section55_2_b_missing_organ_oversight_countermodel.compliant := by
  simp [Section55AccountabilityAndOversight.compliant,
    section55_2_b_missing_organ_oversight_countermodel]

/-- Positive witness: each enumerated legislative disposition is an
available power when legislation is before the Assembly. -/
def section55_1_a_all_legislative_options_witness :
    Section55LegislativeDisposition where
  exercisingLegislativePower := True
  legislationBeforeAssembly := True
  mayConsider := True
  mayPass := True
  mayAmend := True
  mayReject := True

theorem section55_1_a_all_legislative_options_are_available :
    section55_1_a_all_legislative_options_witness.valid := by
  simp [Section55LegislativeDisposition.valid,
    section55_1_a_all_legislative_options_witness]

/-- Positive witness: the Assembly may initiate or prepare a non-money
Bill. This does not define or classify money Bills. -/
def section55_1_b_non_money_initiative_witness :
    Section55LegislativeInitiative where
  mayInitiateOrPrepare := True
  isMoneyBill := False

theorem section55_1_b_non_money_initiative_is_permitted :
    section55_1_b_non_money_initiative_witness.valid := by
  simp [Section55LegislativeInitiative.valid,
    section55_1_b_non_money_initiative_witness]

/-- Countermodel: the section 55(1)(b) initiative power cannot be
exercised for a money Bill. -/
def section55_1_b_money_bill_initiative_countermodel :
    Section55LegislativeInitiative where
  mayInitiateOrPrepare := True
  isMoneyBill := True

theorem section55_1_b_money_bill_initiative_is_excluded :
    ¬ section55_1_b_money_bill_initiative_countermodel.valid := by
  simp [Section55LegislativeInitiative.valid,
    section55_1_b_money_bill_initiative_countermodel]

/-- Positive witness for the express oversight scope in section 55(2)(b):
national executive authority, implementation of legislation and organs
of state are represented as distinct required oversight objects. -/
def section55_2_b_oversight_scope_witness :
    Section55OversightScope where
  mustMaintainOversight := True
  nationalExecutiveAuthority := True
  includesImplementationOfLegislation := True
  anyOrganOfState := True

theorem section55_2_b_all_express_oversight_objects_are_included :
    section55_2_b_oversight_scope_witness.valid := by
  simp [Section55OversightScope.valid,
    section55_2_b_oversight_scope_witness]

/-- Positive universal witness for the mandatory accountability and
oversight duties. The domains are open types, not a closed list of
institutions. -/
def section55_universal_compliant_witness :
    Section55AccountabilityAndOversight Unit Unit where
  mustProvideAccountabilityMechanisms := True
  nationalExecutiveOrganAccountable := fun _ => True
  mustMaintainOversight := True
  nationalExecutiveAuthorityUnderOversight := True
  oversightIncludesImplementationOfLegislation := True
  organOfStateUnderOversight := fun _ => True

theorem section55_universal_compliant_witness_is_compliant :
    section55_universal_compliant_witness.compliant := by
  simp [Section55AccountabilityAndOversight.compliant,
    section55_universal_compliant_witness]

structure Section56Summons where
  assemblyOrCommittee : Prop
  anyPerson : Prop
  evidenceOnOathOrAffirmation : Prop
  productionOfDocuments : Prop

def Section56Summons.valid (s : Section56Summons) : Prop :=
  s.assemblyOrCommittee ∧ s.anyPerson ∧
  (s.evidenceOnOathOrAffirmation ∨ s.productionOfDocuments)

theorem section56_a_summons (s : Section56Summons) (h : s.valid) :
    s.assemblyOrCommittee ∧ s.anyPerson ∧
    (s.evidenceOnOathOrAffirmation ∨ s.productionOfDocuments) := h

structure Section56ReportingRequirement where
  assemblyOrCommittee : Prop
  anyPersonOrInstitution : Prop
  reportToAssemblyRequired : Prop

def Section56ReportingRequirement.valid (r : Section56ReportingRequirement) : Prop :=
  r.assemblyOrCommittee ∧ r.anyPersonOrInstitution ∧ r.reportToAssemblyRequired

theorem section56_b_reporting_requirement (r : Section56ReportingRequirement)
    (h : r.valid) : r.assemblyOrCommittee ∧ r.anyPersonOrInstitution ∧
    r.reportToAssemblyRequired := h

structure Section56Compulsion where
  mayCompel : Prop
  anyPersonOrInstitution : Prop
  authorisedByNationalLegislationOrAssemblyRules : Prop
  relatesToSummonsOrReportingRequirementUnderAOrB : Prop

def Section56Compulsion.valid (c : Section56Compulsion) : Prop :=
  c.mayCompel →
    c.anyPersonOrInstitution ∧
    c.authorisedByNationalLegislationOrAssemblyRules ∧
    c.relatesToSummonsOrReportingRequirementUnderAOrB

theorem section56_c_bounded_compulsion (c : Section56Compulsion) (h : c.valid)
    (hc : c.mayCompel) : c.anyPersonOrInstitution ∧
    c.authorisedByNationalLegislationOrAssemblyRules ∧
    c.relatesToSummonsOrReportingRequirementUnderAOrB := h hc

structure Section56PetitionsAndSubmissions where
  mayReceivePetitions : Prop
  mayReceiveRepresentations : Prop
  mayReceiveSubmissions : Prop
  sourceIsInterestedPersonOrInstitution : Prop

def Section56PetitionsAndSubmissions.valid (p : Section56PetitionsAndSubmissions) : Prop :=
  p.mayReceivePetitions ∧ p.mayReceiveRepresentations ∧ p.mayReceiveSubmissions ∧
    p.sourceIsInterestedPersonOrInstitution

theorem section56_d_petitions_and_submissions (p : Section56PetitionsAndSubmissions)
    (h : p.valid) : p.mayReceivePetitions ∧ p.mayReceiveRepresentations ∧
    p.mayReceiveSubmissions ∧ p.sourceIsInterestedPersonOrInstitution := h

/-- Open-domain section 56 powers. The type parameters preserve the
constitutional "any person", "any institution" and "any interested person or
institution" scope without attempting to enumerate all possible actors.
These are powers available to the Assembly or any of its committees, not
duties to exercise each power in every case. -/
structure Section56UniversalPowers (Person Institution : Type) where
  powerHolderIsAssemblyOrCommittee : Prop
  maySummonPerson : Person → Prop
  mayRequirePersonToReport : Person → Prop
  mayRequireInstitutionToReport : Institution → Prop
  mayCompelPerson : Person → Prop
  mayCompelInstitution : Institution → Prop
  compulsionHasLegalBasisForPerson : Person → Prop
  compulsionHasLegalBasisForInstitution : Institution → Prop
  compulsionEnforcesSummonsOrReportForPerson : Person → Prop
  compulsionEnforcesSummonsOrReportForInstitution : Institution → Prop
  interestedPerson : Person → Prop
  interestedInstitution : Institution → Prop
  mayReceivePetitionsFromPerson : Person → Prop
  mayReceiveRepresentationsFromPerson : Person → Prop
  mayReceiveSubmissionsFromPerson : Person → Prop
  mayReceivePetitionsFromInstitution : Institution → Prop
  mayReceiveRepresentationsFromInstitution : Institution → Prop
  mayReceiveSubmissionsFromInstitution : Institution → Prop

def Section56UniversalPowers.compliant
    {Person Institution : Type}
    (p : Section56UniversalPowers Person Institution) : Prop :=
  p.powerHolderIsAssemblyOrCommittee ∧
  (∀ person, p.maySummonPerson person) ∧
  (∀ person, p.mayRequirePersonToReport person) ∧
  (∀ institution, p.mayRequireInstitutionToReport institution) ∧
  (∀ person, p.mayCompelPerson person →
    p.compulsionHasLegalBasisForPerson person ∧
      p.compulsionEnforcesSummonsOrReportForPerson person) ∧
  (∀ institution, p.mayCompelInstitution institution →
    p.compulsionHasLegalBasisForInstitution institution ∧
      p.compulsionEnforcesSummonsOrReportForInstitution institution) ∧
  (∀ person, p.interestedPerson person →
    p.mayReceivePetitionsFromPerson person ∧
      p.mayReceiveRepresentationsFromPerson person ∧
      p.mayReceiveSubmissionsFromPerson person) ∧
  (∀ institution, p.interestedInstitution institution →
    p.mayReceivePetitionsFromInstitution institution ∧
      p.mayReceiveRepresentationsFromInstitution institution ∧
      p.mayReceiveSubmissionsFromInstitution institution)

theorem section56_universal_scope_summons_and_reporting
    {Person Institution : Type}
    (p : Section56UniversalPowers Person Institution)
    (h : p.compliant) (person : Person) (institution : Institution) :
    p.maySummonPerson person ∧ p.mayRequirePersonToReport person ∧
      p.mayRequireInstitutionToReport institution :=
  ⟨h.2.1 person, h.2.2.1 person, h.2.2.2.1 institution⟩

theorem section56_compulsion_requires_lawful_basis_and_a_or_b
    {Person Institution : Type}
    (p : Section56UniversalPowers Person Institution)
    (h : p.compliant) (person : Person)
    (hc : p.mayCompelPerson person) :
    p.compulsionHasLegalBasisForPerson person ∧
      p.compulsionEnforcesSummonsOrReportForPerson person :=
  h.2.2.2.2.1 person hc

theorem section56_interested_persons_may_make_each_submission_type
    {Person Institution : Type}
    (p : Section56UniversalPowers Person Institution)
    (h : p.compliant) (person : Person)
    (hi : p.interestedPerson person) :
    p.mayReceivePetitionsFromPerson person ∧
      p.mayReceiveRepresentationsFromPerson person ∧
      p.mayReceiveSubmissionsFromPerson person :=
  h.2.2.2.2.2.2.1 person hi

theorem section56_institution_compulsion_requires_lawful_basis_and_a_or_b
    {Person Institution : Type}
    (p : Section56UniversalPowers Person Institution)
    (h : p.compliant) (institution : Institution)
    (hc : p.mayCompelInstitution institution) :
    p.compulsionHasLegalBasisForInstitution institution ∧
      p.compulsionEnforcesSummonsOrReportForInstitution institution :=
  h.2.2.2.2.2.1 institution hc

theorem section56_interested_institutions_may_make_each_submission_type
    {Person Institution : Type}
    (p : Section56UniversalPowers Person Institution)
    (h : p.compliant) (institution : Institution)
    (hi : p.interestedInstitution institution) :
    p.mayReceivePetitionsFromInstitution institution ∧
      p.mayReceiveRepresentationsFromInstitution institution ∧
      p.mayReceiveSubmissionsFromInstitution institution :=
  h.2.2.2.2.2.2.2 institution hi

def section56_unauthorised_compulsion_countermodel :
    Section56UniversalPowers Unit Unit where
  powerHolderIsAssemblyOrCommittee := True
  maySummonPerson := fun _ => True
  mayRequirePersonToReport := fun _ => True
  mayRequireInstitutionToReport := fun _ => True
  mayCompelPerson := fun _ => True
  mayCompelInstitution := fun _ => True
  compulsionHasLegalBasisForPerson := fun _ => False
  compulsionHasLegalBasisForInstitution := fun _ => True
  compulsionEnforcesSummonsOrReportForPerson := fun _ => True
  compulsionEnforcesSummonsOrReportForInstitution := fun _ => True
  interestedPerson := fun _ => True
  interestedInstitution := fun _ => True
  mayReceivePetitionsFromPerson := fun _ => True
  mayReceiveRepresentationsFromPerson := fun _ => True
  mayReceiveSubmissionsFromPerson := fun _ => True
  mayReceivePetitionsFromInstitution := fun _ => True
  mayReceiveRepresentationsFromInstitution := fun _ => True
  mayReceiveSubmissionsFromInstitution := fun _ => True

theorem section56_compulsion_without_authority_is_invalid :
    ¬ section56_unauthorised_compulsion_countermodel.compliant := by
  simp [Section56UniversalPowers.compliant,
    section56_unauthorised_compulsion_countermodel]

/-- Positive witness for the oath/affirmation branch of the summons power. -/
def section56_summons_evidence_witness : Section56Summons where
  assemblyOrCommittee := True
  anyPerson := True
  evidenceOnOathOrAffirmation := True
  productionOfDocuments := False

theorem section56_summons_evidence_witness_is_valid :
    section56_summons_evidence_witness.valid := by
  simp [Section56Summons.valid, section56_summons_evidence_witness]

/-- Positive witness for the alternative document-production branch. -/
def section56_summons_documents_witness : Section56Summons where
  assemblyOrCommittee := True
  anyPerson := True
  evidenceOnOathOrAffirmation := False
  productionOfDocuments := True

theorem section56_summons_documents_witness_is_valid :
    section56_summons_documents_witness.valid := by
  simp [Section56Summons.valid, section56_summons_documents_witness]

/-- Positive witness for compulsion where both statutory/rules authority
and the paragraph (a)/(b) connection are present. -/
def section56_lawful_compulsion_witness : Section56Compulsion where
  mayCompel := True
  anyPersonOrInstitution := True
  authorisedByNationalLegislationOrAssemblyRules := True
  relatesToSummonsOrReportingRequirementUnderAOrB := True

theorem section56_lawful_compulsion_is_valid :
    section56_lawful_compulsion_witness.valid := by
  simp [Section56Compulsion.valid, section56_lawful_compulsion_witness]

/-- Countermodel: a lawful basis alone does not authorise compulsion
unconnected to a paragraph (a) summons or paragraph (b) report. -/
def section56_unconnected_compulsion_countermodel : Section56Compulsion where
  mayCompel := True
  anyPersonOrInstitution := True
  authorisedByNationalLegislationOrAssemblyRules := True
  relatesToSummonsOrReportingRequirementUnderAOrB := False

theorem section56_compulsion_without_a_or_b_connection_is_invalid :
    ¬ section56_unconnected_compulsion_countermodel.valid := by
  simp [Section56Compulsion.valid,
    section56_unconnected_compulsion_countermodel]

/-- Positive witness for the distinct petition, representation and
submission powers. -/
def section56_petitions_and_submissions_witness :
    Section56PetitionsAndSubmissions where
  mayReceivePetitions := True
  mayReceiveRepresentations := True
  mayReceiveSubmissions := True
  sourceIsInterestedPersonOrInstitution := True

theorem section56_each_submission_type_is_available :
    section56_petitions_and_submissions_witness.valid := by
  simp [Section56PetitionsAndSubmissions.valid,
    section56_petitions_and_submissions_witness]

/-- Universal positive witness: all four powers are available over open
person/institution domains, with compulsion confined to lawful paragraph
(a)/(b) purposes and submissions confined to interested sources. -/
def section56_universal_compliant_witness :
    Section56UniversalPowers Unit Unit where
  powerHolderIsAssemblyOrCommittee := True
  maySummonPerson := fun _ => True
  mayRequirePersonToReport := fun _ => True
  mayRequireInstitutionToReport := fun _ => True
  mayCompelPerson := fun _ => True
  mayCompelInstitution := fun _ => True
  compulsionHasLegalBasisForPerson := fun _ => True
  compulsionHasLegalBasisForInstitution := fun _ => True
  compulsionEnforcesSummonsOrReportForPerson := fun _ => True
  compulsionEnforcesSummonsOrReportForInstitution := fun _ => True
  interestedPerson := fun _ => True
  interestedInstitution := fun _ => True
  mayReceivePetitionsFromPerson := fun _ => True
  mayReceiveRepresentationsFromPerson := fun _ => True
  mayReceiveSubmissionsFromPerson := fun _ => True
  mayReceivePetitionsFromInstitution := fun _ => True
  mayReceiveRepresentationsFromInstitution := fun _ => True
  mayReceiveSubmissionsFromInstitution := fun _ => True

theorem section56_universal_compliant_witness_is_compliant :
    section56_universal_compliant_witness.compliant := by
  simp [Section56UniversalPowers.compliant,
    section56_universal_compliant_witness]

structure Section57InternalControl where
  mayDetermineAndControlInternalArrangements : Prop
  mayDetermineAndControlProceedings : Prop
  mayDetermineAndControlProcedures : Prop

def Section57InternalControl.valid (r : Section57InternalControl) : Prop :=
  r.mayDetermineAndControlInternalArrangements ∧
  r.mayDetermineAndControlProceedings ∧ r.mayDetermineAndControlProcedures

theorem section57_1_a_internal_control (r : Section57InternalControl)
    (h : r.valid) : r.mayDetermineAndControlInternalArrangements ∧
    r.mayDetermineAndControlProceedings ∧ r.mayDetermineAndControlProcedures := h

structure Section57RulesAndOrders where
  mayMakeRulesAndOrders : Prop
  concerningAssemblyBusiness : Prop
  dueRegardRepresentativeAndParticipatoryDemocracy : Prop
  dueRegardAccountability : Prop
  dueRegardTransparency : Prop
  dueRegardPublicInvolvement : Prop

def Section57RulesAndOrders.valid (r : Section57RulesAndOrders) : Prop :=
  r.mayMakeRulesAndOrders → r.concerningAssemblyBusiness ∧
    r.dueRegardRepresentativeAndParticipatoryDemocracy ∧ r.dueRegardAccountability ∧
    r.dueRegardTransparency ∧ r.dueRegardPublicInvolvement

theorem section57_1_b_due_regard (r : Section57RulesAndOrders) (h : r.valid)
    (hm : r.mayMakeRulesAndOrders) : r.concerningAssemblyBusiness ∧
    r.dueRegardRepresentativeAndParticipatoryDemocracy ∧ r.dueRegardAccountability ∧
    r.dueRegardTransparency ∧ r.dueRegardPublicInvolvement := h hm

structure Section57CommitteeFramework where
  mustProvideForCommittees : Prop
  establishment : Prop
  composition : Prop
  powers : Prop
  functions : Prop
  procedures : Prop
  duration : Prop

def Section57CommitteeFramework.valid (c : Section57CommitteeFramework) : Prop :=
  c.mustProvideForCommittees ∧ c.establishment ∧ c.composition ∧ c.powers ∧
    c.functions ∧ c.procedures ∧ c.duration

theorem section57_2_a_committee_framework (c : Section57CommitteeFramework)
    (h : c.valid) : c.mustProvideForCommittees ∧ c.establishment ∧ c.composition ∧
    c.powers ∧ c.functions ∧ c.procedures ∧ c.duration := h

structure Section57MinorityParticipation where
  representedMinorityParty : Prop
  assemblyAndCommitteeParticipation : Prop
  consistentWithDemocracy : Prop

def Section57MinorityParticipation.valid (m : Section57MinorityParticipation) : Prop :=
  m.representedMinorityParty → m.assemblyAndCommitteeParticipation ∧ m.consistentWithDemocracy

theorem section57_2_b_minority_participation (m : Section57MinorityParticipation)
    (h : m.valid) (hm : m.representedMinorityParty) :
    m.assemblyAndCommitteeParticipation ∧ m.consistentWithDemocracy := h hm

structure Section57PartyAssistance where
  partyRepresented : Prop
  financialAndAdministrativeAssistance : Prop
  proportionalToRepresentation : Prop
  enablesPartyAndLeaderEffectivePerformance : Prop

def Section57PartyAssistance.valid (a : Section57PartyAssistance) : Prop :=
  a.partyRepresented → a.financialAndAdministrativeAssistance ∧
    a.proportionalToRepresentation ∧ a.enablesPartyAndLeaderEffectivePerformance

theorem section57_2_c_party_assistance (a : Section57PartyAssistance)
    (h : a.valid) (hp : a.partyRepresented) :
    a.financialAndAdministrativeAssistance ∧ a.proportionalToRepresentation ∧
    a.enablesPartyAndLeaderEffectivePerformance := h hp

structure Section57LeaderOfOpposition where
  leaderOfLargestOppositionParty : Prop
  mustBeRecognisedAsLeaderOfOpposition : Prop

def Section57LeaderOfOpposition.valid (o : Section57LeaderOfOpposition) : Prop :=
  o.leaderOfLargestOppositionParty → o.mustBeRecognisedAsLeaderOfOpposition

theorem section57_2_d_opposition_leader_recognition (o : Section57LeaderOfOpposition)
    (h : o.valid) (hl : o.leaderOfLargestOppositionParty) :
    o.mustBeRecognisedAsLeaderOfOpposition := h hl

/-- Open-domain party guarantees under section 57(2). Every represented
party receives proportionate financial and administrative assistance; every
represented minority party has participatory access to Assembly and committee
proceedings consistent with democracy; and the leader of the largest
opposition party is recognised. -/
structure Section57UniversalPartyGovernance (Party : Type) where
  represented : Party → Prop
  minorityParty : Party → Prop
  minorityParticipationProvidedFor : Party → Prop
  participatesInAssemblyProceedings : Party → Prop
  participatesInCommitteeProceedings : Party → Prop
  participationConsistentWithDemocracy : Party → Prop
  financialAssistanceProportionalToRepresentation : Party → Prop
  administrativeAssistanceProportionalToRepresentation : Party → Prop
  enablesPartyAndLeaderEffectivePerformance : Party → Prop
  largestOppositionParty : Party → Prop
  largestOppositionLeaderRecognised : Party → Prop

def Section57UniversalPartyGovernance.compliant
    {Party : Type} (g : Section57UniversalPartyGovernance Party) : Prop :=
  (∀ party, g.represented party →
    (g.financialAssistanceProportionalToRepresentation party ∧
      g.administrativeAssistanceProportionalToRepresentation party ∧
      g.enablesPartyAndLeaderEffectivePerformance party) ∧
    (g.minorityParty party →
      g.minorityParticipationProvidedFor party ∧
      g.participatesInAssemblyProceedings party ∧
      g.participatesInCommitteeProceedings party ∧
      g.participationConsistentWithDemocracy party)) ∧
  (∀ party, g.largestOppositionParty party →
    g.largestOppositionLeaderRecognised party)

theorem section57_2_b_every_represented_minority_party_participates
    {Party : Type} (g : Section57UniversalPartyGovernance Party)
    (h : g.compliant) (party : Party)
    (hr : g.represented party) (hm : g.minorityParty party) :
    g.minorityParticipationProvidedFor party ∧
      g.participatesInAssemblyProceedings party ∧
      g.participatesInCommitteeProceedings party ∧
      g.participationConsistentWithDemocracy party :=
  (h.1 party hr).2 hm

theorem section57_2_c_every_represented_party_gets_proportionate_assistance
    {Party : Type} (g : Section57UniversalPartyGovernance Party)
    (h : g.compliant) (party : Party) (hr : g.represented party) :
    g.financialAssistanceProportionalToRepresentation party ∧
      g.administrativeAssistanceProportionalToRepresentation party ∧
      g.enablesPartyAndLeaderEffectivePerformance party :=
  (h.1 party hr).1

theorem section57_2_d_largest_opposition_leader_is_recognised
    {Party : Type} (g : Section57UniversalPartyGovernance Party)
    (h : g.compliant) (party : Party) (ho : g.largestOppositionParty party) :
    g.largestOppositionLeaderRecognised party :=
  h.2 party ho

def section57_2_b_missing_minority_participation_countermodel :
    Section57UniversalPartyGovernance Unit where
  represented := fun _ => True
  minorityParty := fun _ => True
  minorityParticipationProvidedFor := fun _ => True
  participatesInAssemblyProceedings := fun _ => True
  participatesInCommitteeProceedings := fun _ => False
  participationConsistentWithDemocracy := fun _ => True
  financialAssistanceProportionalToRepresentation := fun _ => True
  administrativeAssistanceProportionalToRepresentation := fun _ => True
  enablesPartyAndLeaderEffectivePerformance := fun _ => True
  largestOppositionParty := fun _ => True
  largestOppositionLeaderRecognised := fun _ => True

theorem section57_2_b_omitting_minority_committee_participation_is_invalid :
    ¬ section57_2_b_missing_minority_participation_countermodel.compliant := by
  simp [Section57UniversalPartyGovernance.compliant,
    section57_2_b_missing_minority_participation_countermodel]

def section57_2_c_missing_proportionate_assistance_countermodel :
    Section57UniversalPartyGovernance Unit where
  represented := fun _ => True
  minorityParty := fun _ => False
  minorityParticipationProvidedFor := fun _ => True
  participatesInAssemblyProceedings := fun _ => True
  participatesInCommitteeProceedings := fun _ => True
  participationConsistentWithDemocracy := fun _ => True
  financialAssistanceProportionalToRepresentation := fun _ => False
  administrativeAssistanceProportionalToRepresentation := fun _ => True
  enablesPartyAndLeaderEffectivePerformance := fun _ => True
  largestOppositionParty := fun _ => False
  largestOppositionLeaderRecognised := fun _ => True

theorem section57_2_c_omitting_proportionate_assistance_is_invalid :
    ¬ section57_2_c_missing_proportionate_assistance_countermodel.compliant := by
  simp [Section57UniversalPartyGovernance.compliant,
    section57_2_c_missing_proportionate_assistance_countermodel]

def section57_2_d_missing_opposition_leader_recognition_countermodel :
    Section57UniversalPartyGovernance Unit where
  represented := fun _ => True
  minorityParty := fun _ => False
  minorityParticipationProvidedFor := fun _ => True
  participatesInAssemblyProceedings := fun _ => True
  participatesInCommitteeProceedings := fun _ => True
  participationConsistentWithDemocracy := fun _ => True
  financialAssistanceProportionalToRepresentation := fun _ => True
  administrativeAssistanceProportionalToRepresentation := fun _ => True
  enablesPartyAndLeaderEffectivePerformance := fun _ => True
  largestOppositionParty := fun _ => True
  largestOppositionLeaderRecognised := fun _ => False

theorem section57_2_d_largest_opposition_leader_must_be_recognised :
    ¬ section57_2_d_missing_opposition_leader_recognition_countermodel.compliant := by
  simp [Section57UniversalPartyGovernance.compliant,
    section57_2_d_missing_opposition_leader_recognition_countermodel]

/-- Positive witness for the Assembly's permissive internal-control power. -/
def section57_1_a_internal_control_witness : Section57InternalControl where
  mayDetermineAndControlInternalArrangements := True
  mayDetermineAndControlProceedings := True
  mayDetermineAndControlProcedures := True

theorem section57_1_a_internal_control_witness_is_valid :
    section57_1_a_internal_control_witness.valid := by
  simp [Section57InternalControl.valid, section57_1_a_internal_control_witness]

/-- Positive witness for business rules that give due regard to each
constitutionally named consideration. -/
def section57_1_b_due_regard_witness : Section57RulesAndOrders where
  mayMakeRulesAndOrders := True
  concerningAssemblyBusiness := True
  dueRegardRepresentativeAndParticipatoryDemocracy := True
  dueRegardAccountability := True
  dueRegardTransparency := True
  dueRegardPublicInvolvement := True

theorem section57_1_b_due_regard_witness_is_valid :
    section57_1_b_due_regard_witness.valid := by
  simp [Section57RulesAndOrders.valid, section57_1_b_due_regard_witness]

/-- Positive witness for all six required committee-rule attributes. -/
def section57_2_a_committee_framework_witness :
    Section57CommitteeFramework where
  mustProvideForCommittees := True
  establishment := True
  composition := True
  powers := True
  functions := True
  procedures := True
  duration := True

theorem section57_2_a_committee_framework_witness_is_valid :
    section57_2_a_committee_framework_witness.valid := by
  simp [Section57CommitteeFramework.valid,
    section57_2_a_committee_framework_witness]

/-- Positive open-domain witness for minority participation, proportionate
financial and administrative assistance, effective party/leader function,
and recognition of the largest opposition leader. -/
def section57_universal_party_governance_witness :
    Section57UniversalPartyGovernance Unit where
  represented := fun _ => True
  minorityParty := fun _ => True
  minorityParticipationProvidedFor := fun _ => True
  participatesInAssemblyProceedings := fun _ => True
  participatesInCommitteeProceedings := fun _ => True
  participationConsistentWithDemocracy := fun _ => True
  financialAssistanceProportionalToRepresentation := fun _ => True
  administrativeAssistanceProportionalToRepresentation := fun _ => True
  enablesPartyAndLeaderEffectivePerformance := fun _ => True
  largestOppositionParty := fun _ => True
  largestOppositionLeaderRecognised := fun _ => True

theorem section57_universal_party_governance_witness_is_compliant :
    section57_universal_party_governance_witness.compliant := by
  simp [Section57UniversalPartyGovernance.compliant,
    section57_universal_party_governance_witness]

structure Section58FreedomOfSpeech where
  beneficiariesAreCabinetDeputyMinistersAndAssemblyMembers : Prop
  freedomInAssembly : Prop
  freedomInCommittees : Prop
  subjectToRulesAndOrders : Prop

def Section58FreedomOfSpeech.valid (p : Section58FreedomOfSpeech) : Prop :=
  p.beneficiariesAreCabinetDeputyMinistersAndAssemblyMembers ∧
    p.freedomInAssembly ∧ p.freedomInCommittees ∧ p.subjectToRulesAndOrders

theorem section58_1_a_freedom_of_speech (p : Section58FreedomOfSpeech)
    (h : p.valid) : p.beneficiariesAreCabinetDeputyMinistersAndAssemblyMembers ∧
    p.freedomInAssembly ∧ p.freedomInCommittees ∧ p.subjectToRulesAndOrders := h

structure Section58ProceedingsImmunity where
  beneficiariesAreCabinetDeputyMinistersAndAssemblyMembers : Prop
  withinOrBeforeAssemblyOrCommitteeProceedings : Prop
  noCivilOrCriminalProceedings : Prop
  noArrestOrImprisonment : Prop
  noDamages : Prop
  coversAnythingSaidProducedOrSubmitted : Prop
  coversAnythingRevealedAsResult : Prop

def Section58ProceedingsImmunity.valid (i : Section58ProceedingsImmunity) : Prop :=
  i.beneficiariesAreCabinetDeputyMinistersAndAssemblyMembers ∧
    i.withinOrBeforeAssemblyOrCommitteeProceedings ∧
    i.noCivilOrCriminalProceedings ∧ i.noArrestOrImprisonment ∧ i.noDamages ∧
    i.coversAnythingSaidProducedOrSubmitted ∧ i.coversAnythingRevealedAsResult

theorem section58_1_b_proceedings_immunity (i : Section58ProceedingsImmunity)
    (h : i.valid) : i.beneficiariesAreCabinetDeputyMinistersAndAssemblyMembers ∧
    i.withinOrBeforeAssemblyOrCommitteeProceedings ∧
    i.noCivilOrCriminalProceedings ∧ i.noArrestOrImprisonment ∧ i.noDamages ∧
    i.coversAnythingSaidProducedOrSubmitted ∧ i.coversAnythingRevealedAsResult := h

/-- Open-domain causal immunity: every statement, production or submission
within Assembly/committee proceedings, and every item revealed as a result of
such material, is covered by each specified immunity category. -/
structure Section58CausalImmunity (Material : Type) where
  beneficiariesCovered : Prop
  parliamentaryMaterial : Material → Prop
  revealedAsResultOf : Material → Material → Prop
  immuneFromCivilOrCriminalProceedings : Material → Prop
  immuneFromArrestOrImprisonment : Material → Prop
  immuneFromDamages : Material → Prop

def Section58CausalImmunity.compliant
    {Material : Type} (i : Section58CausalImmunity Material) : Prop :=
  i.beneficiariesCovered ∧
  (∀ material, i.parliamentaryMaterial material →
    i.immuneFromCivilOrCriminalProceedings material ∧
      i.immuneFromArrestOrImprisonment material ∧
      i.immuneFromDamages material) ∧
  (∀ source revelation, i.parliamentaryMaterial source →
    i.revealedAsResultOf source revelation →
      i.immuneFromCivilOrCriminalProceedings revelation ∧
        i.immuneFromArrestOrImprisonment revelation ∧
        i.immuneFromDamages revelation)

theorem section58_1_b_every_parliamentary_material_is_immune
    {Material : Type} (i : Section58CausalImmunity Material)
    (h : i.compliant) (material : Material)
    (hm : i.parliamentaryMaterial material) :
    i.immuneFromCivilOrCriminalProceedings material ∧
      i.immuneFromArrestOrImprisonment material ∧
      i.immuneFromDamages material :=
  h.2.1 material hm

theorem section58_1_b_every_derivative_revelation_is_immune
    {Material : Type} (i : Section58CausalImmunity Material)
    (h : i.compliant) (source revelation : Material)
    (hm : i.parliamentaryMaterial source)
    (hr : i.revealedAsResultOf source revelation) :
    i.immuneFromCivilOrCriminalProceedings revelation ∧
      i.immuneFromArrestOrImprisonment revelation ∧
      i.immuneFromDamages revelation :=
  h.2.2 source revelation hm hr

def section58_1_b_unprotected_derivative_revelation_countermodel :
    Section58CausalImmunity Bool where
  beneficiariesCovered := True
  parliamentaryMaterial := fun material => material = false
  revealedAsResultOf := fun source revelation =>
    source = false ∧ revelation = true
  immuneFromCivilOrCriminalProceedings := fun material => material = false
  immuneFromArrestOrImprisonment := fun material => material = false
  immuneFromDamages := fun material => material = false

theorem section58_1_b_derivative_revelation_must_be_immune :
    ¬ section58_1_b_unprotected_derivative_revelation_countermodel.compliant := by
  simp [Section58CausalImmunity.compliant,
    section58_1_b_unprotected_derivative_revelation_countermodel]

/-- The three classes expressly protected by section 58(1). -/
structure Section58ProtectedClasses (Person : Type) where
  isCabinetMember : Person → Prop
  isDeputyMinister : Person → Prop
  isAssemblyMember : Person → Prop

def Section58ProtectedClasses.protected
    {Person : Type} (c : Section58ProtectedClasses Person)
    (person : Person) : Prop :=
  c.isCabinetMember person ∨ c.isDeputyMinister person ∨
    c.isAssemblyMember person

/-- Universal section 58(1)(a) speech entitlement. Each individual in
each named beneficiary class is covered; the rules-and-orders qualification
is retained as a separate condition. -/
structure Section58UniversalSpeechEntitlement (Person : Type) where
  classes : Section58ProtectedClasses Person
  freedomInAssembly : Person → Prop
  freedomInCommittees : Person → Prop
  subjectToRulesAndOrders : Person → Prop

def Section58UniversalSpeechEntitlement.compliant
    {Person : Type} (s : Section58UniversalSpeechEntitlement Person) : Prop :=
  ∀ person, s.classes.protected person →
    s.freedomInAssembly person ∧ s.freedomInCommittees person ∧
      s.subjectToRulesAndOrders person

theorem section58_1_a_every_protected_person_has_qualified_speech_freedom
    {Person : Type} (s : Section58UniversalSpeechEntitlement Person)
    (h : s.compliant) (person : Person)
    (hp : s.classes.protected person) :
    s.freedomInAssembly person ∧ s.freedomInCommittees person ∧
      s.subjectToRulesAndOrders person :=
  h person hp

def section58_1_a_missing_deputy_minister_speech_countermodel :
    Section58UniversalSpeechEntitlement Unit where
  classes :=
    { isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => True
      isAssemblyMember := fun _ => False }
  freedomInAssembly := fun _ => False
  freedomInCommittees := fun _ => True
  subjectToRulesAndOrders := fun _ => True

theorem section58_1_a_every_deputy_minister_has_speech_freedom :
    ¬ section58_1_a_missing_deputy_minister_speech_countermodel.compliant := by
  intro h
  have hp := h () (Or.inr (Or.inl True.intro))
  exact hp.1

/-- Universal section 58(1)(b) immunity over each protected person and
each item of parliamentary material, including each causally resulting
revelation. The three immunity categories remain distinct. -/
structure Section58UniversalCausalImmunity (Person Material : Type) where
  classes : Section58ProtectedClasses Person
  saidInAssemblyOrCommittee : Material → Prop
  producedBeforeAssemblyOrCommittee : Material → Prop
  submittedToAssemblyOrCommittee : Material → Prop
  revealedAsResultOf : Material → Material → Prop
  immuneFromCivilOrCriminalProceedings : Person → Material → Prop
  immuneFromArrestOrImprisonment : Person → Material → Prop
  immuneFromDamages : Person → Material → Prop

def Section58UniversalCausalImmunity.protectedMaterial
    {Person Material : Type}
    (i : Section58UniversalCausalImmunity Person Material)
    (material : Material) : Prop :=
  i.saidInAssemblyOrCommittee material ∨
    i.producedBeforeAssemblyOrCommittee material ∨
    i.submittedToAssemblyOrCommittee material

def Section58UniversalCausalImmunity.compliant
    {Person Material : Type}
    (i : Section58UniversalCausalImmunity Person Material) : Prop :=
  (∀ person material, i.classes.protected person →
    i.protectedMaterial material →
      i.immuneFromCivilOrCriminalProceedings person material ∧
      i.immuneFromArrestOrImprisonment person material ∧
      i.immuneFromDamages person material) ∧
  (∀ person source revelation, i.classes.protected person →
    i.protectedMaterial source →
    i.revealedAsResultOf source revelation →
      i.immuneFromCivilOrCriminalProceedings person revelation ∧
      i.immuneFromArrestOrImprisonment person revelation ∧
      i.immuneFromDamages person revelation)

theorem section58_1_b_every_protected_person_has_primary_immunity
    {Person Material : Type}
    (i : Section58UniversalCausalImmunity Person Material)
    (h : i.compliant) (person : Person) (material : Material)
    (hp : i.classes.protected person) (hm : i.protectedMaterial material) :
    i.immuneFromCivilOrCriminalProceedings person material ∧
      i.immuneFromArrestOrImprisonment person material ∧
      i.immuneFromDamages person material :=
  h.1 person material hp hm

theorem section58_1_b_said_material_receives_each_immunity
    {Person Material : Type}
    (i : Section58UniversalCausalImmunity Person Material)
    (h : i.compliant) (person : Person) (material : Material)
    (hp : i.classes.protected person) (hm : i.saidInAssemblyOrCommittee material) :
    i.immuneFromCivilOrCriminalProceedings person material ∧
      i.immuneFromArrestOrImprisonment person material ∧
      i.immuneFromDamages person material :=
  section58_1_b_every_protected_person_has_primary_immunity i h person material hp
    (Or.inl hm)

theorem section58_1_b_produced_material_receives_each_immunity
    {Person Material : Type}
    (i : Section58UniversalCausalImmunity Person Material)
    (h : i.compliant) (person : Person) (material : Material)
    (hp : i.classes.protected person)
    (hm : i.producedBeforeAssemblyOrCommittee material) :
    i.immuneFromCivilOrCriminalProceedings person material ∧
      i.immuneFromArrestOrImprisonment person material ∧
      i.immuneFromDamages person material :=
  section58_1_b_every_protected_person_has_primary_immunity i h person material hp
    (Or.inr (Or.inl hm))

theorem section58_1_b_submitted_material_receives_each_immunity
    {Person Material : Type}
    (i : Section58UniversalCausalImmunity Person Material)
    (h : i.compliant) (person : Person) (material : Material)
    (hp : i.classes.protected person)
    (hm : i.submittedToAssemblyOrCommittee material) :
    i.immuneFromCivilOrCriminalProceedings person material ∧
      i.immuneFromArrestOrImprisonment person material ∧
      i.immuneFromDamages person material :=
  section58_1_b_every_protected_person_has_primary_immunity i h person material hp
    (Or.inr (Or.inr hm))

theorem section58_1_b_every_protected_person_has_derivative_immunity
    {Person Material : Type}
    (i : Section58UniversalCausalImmunity Person Material)
    (h : i.compliant) (person : Person) (source revelation : Material)
    (hp : i.classes.protected person) (hm : i.protectedMaterial source)
    (hr : i.revealedAsResultOf source revelation) :
    i.immuneFromCivilOrCriminalProceedings person revelation ∧
      i.immuneFromArrestOrImprisonment person revelation ∧
      i.immuneFromDamages person revelation :=
  h.2 person source revelation hp hm hr

def section58_1_b_missing_deputy_minister_derivative_immunity_countermodel :
    Section58UniversalCausalImmunity Unit Bool where
  classes :=
    { isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => True
      isAssemblyMember := fun _ => False }
  saidInAssemblyOrCommittee := fun material => material = false
  producedBeforeAssemblyOrCommittee := fun _ => False
  submittedToAssemblyOrCommittee := fun _ => False
  revealedAsResultOf := fun source revelation =>
    source = false ∧ revelation = true
  immuneFromCivilOrCriminalProceedings := fun _ material => material = false
  immuneFromArrestOrImprisonment := fun _ material => material = false
  immuneFromDamages := fun _ material => material = false

theorem section58_1_b_every_deputy_minister_has_derivative_immunity :
    ¬ section58_1_b_missing_deputy_minister_derivative_immunity_countermodel.compliant := by
  simp [Section58UniversalCausalImmunity.compliant,
    Section58UniversalCausalImmunity.protectedMaterial,
    section58_1_b_missing_deputy_minister_derivative_immunity_countermodel,
    Section58ProtectedClasses.protected]

structure Section58AdditionalPrivileges where
  nationalLegislationMayPrescribeOtherPrivilegesAndImmunities : Prop

def Section58AdditionalPrivileges.valid (p : Section58AdditionalPrivileges) : Prop :=
  p.nationalLegislationMayPrescribeOtherPrivilegesAndImmunities

theorem section58_2_other_privileges_by_national_law (p : Section58AdditionalPrivileges)
    (h : p.valid) : p.nationalLegislationMayPrescribeOtherPrivilegesAndImmunities := h

structure Section58MemberRemuneration where
  salariesAllowancesOrBenefitsPayable : Prop
  directChargeAgainstNationalRevenueFund : Prop

def Section58MemberRemuneration.valid (r : Section58MemberRemuneration) : Prop :=
  r.salariesAllowancesOrBenefitsPayable → r.directChargeAgainstNationalRevenueFund

theorem section58_3_remuneration_direct_charge (r : Section58MemberRemuneration)
    (h : r.valid) (hp : r.salariesAllowancesOrBenefitsPayable) :
    r.directChargeAgainstNationalRevenueFund := h hp

/-- Positive witness: every individual in the three named classes has
qualified speech freedom in both Assembly and committee proceedings. -/
def section58_universal_speech_witness :
    Section58UniversalSpeechEntitlement Unit where
  classes :=
    { isCabinetMember := fun _ => True
      isDeputyMinister := fun _ => True
      isAssemblyMember := fun _ => True }
  freedomInAssembly := fun _ => True
  freedomInCommittees := fun _ => True
  subjectToRulesAndOrders := fun _ => True

theorem section58_universal_speech_witness_is_compliant :
    section58_universal_speech_witness.compliant := by
  simp [Section58UniversalSpeechEntitlement.compliant,
    Section58ProtectedClasses.protected, section58_universal_speech_witness]

/-- Positive witness: each protected person receives all three immunity
categories for primary parliamentary material and causally resulting
revelations. The three source routes remain distinct. -/
def section58_universal_causal_immunity_witness :
    Section58UniversalCausalImmunity Unit Bool where
  classes :=
    { isCabinetMember := fun _ => True
      isDeputyMinister := fun _ => True
      isAssemblyMember := fun _ => True }
  saidInAssemblyOrCommittee := fun _ => True
  producedBeforeAssemblyOrCommittee := fun _ => True
  submittedToAssemblyOrCommittee := fun _ => True
  revealedAsResultOf := fun _ _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ _ => True

theorem section58_universal_causal_immunity_witness_is_compliant :
    section58_universal_causal_immunity_witness.compliant := by
  simp [Section58UniversalCausalImmunity.compliant,
    Section58UniversalCausalImmunity.protectedMaterial,
    Section58ProtectedClasses.protected,
    section58_universal_causal_immunity_witness]

/-- Positive witness for the permissive national-legislation power to
prescribe additional privileges and immunities. -/
def section58_2_additional_privileges_witness : Section58AdditionalPrivileges where
  nationalLegislationMayPrescribeOtherPrivilegesAndImmunities := True

theorem section58_2_additional_privileges_witness_is_valid :
    section58_2_additional_privileges_witness.valid := by
  simp [Section58AdditionalPrivileges.valid,
    section58_2_additional_privileges_witness]

/-- Positive witness for the direct-charge treatment of remuneration
payable to Assembly members. -/
def section58_3_member_remuneration_witness : Section58MemberRemuneration where
  salariesAllowancesOrBenefitsPayable := True
  directChargeAgainstNationalRevenueFund := True

theorem section58_3_member_remuneration_witness_is_valid :
    section58_3_member_remuneration_witness.valid := by
  simp [Section58MemberRemuneration.valid,
    section58_3_member_remuneration_witness]

structure Section59PublicInvolvement where
  mustFacilitatePublicInvolvement : Prop
  legislativeAndOtherAssemblyProcesses : Prop
  committeeProcesses : Prop

def Section59PublicInvolvement.valid (p : Section59PublicInvolvement) : Prop :=
  p.mustFacilitatePublicInvolvement ∧ p.legislativeAndOtherAssemblyProcesses ∧
    p.committeeProcesses

theorem section59_1_a_public_involvement (p : Section59PublicInvolvement)
    (h : p.valid) : p.mustFacilitatePublicInvolvement ∧
    p.legislativeAndOtherAssemblyProcesses ∧ p.committeeProcesses := h

/-- Universal section 59(1)(a) duty over the open domain of National
Assembly processes and processes of its committees. -/
structure Section59UniversalPublicInvolvement (Process : Type) where
  assemblyProcess : Process → Prop
  committeeProcess : Process → Prop
  publicInvolvementFacilitated : Process → Prop

def Section59UniversalPublicInvolvement.compliant
    {Process : Type} (p : Section59UniversalPublicInvolvement Process) : Prop :=
  ∀ process,
    (p.assemblyProcess process ∨ p.committeeProcess process) →
      p.publicInvolvementFacilitated process

theorem section59_1_a_every_assembly_and_committee_process_facilitates_public_involvement
    {Process : Type} (p : Section59UniversalPublicInvolvement Process)
    (h : p.compliant) (process : Process)
    (hp : p.assemblyProcess process ∨ p.committeeProcess process) :
    p.publicInvolvementFacilitated process :=
  h process hp

/-- Countermodel: the universal duty fails if even one committee process
does not facilitate public involvement. -/
def section59_1_a_missing_committee_involvement_countermodel :
    Section59UniversalPublicInvolvement Unit where
  assemblyProcess := fun _ => False
  committeeProcess := fun _ => True
  publicInvolvementFacilitated := fun _ => False

theorem section59_1_a_every_committee_process_must_facilitate_involvement :
    ¬ section59_1_a_missing_committee_involvement_countermodel.compliant := by
  intro h
  have hCommittee := h () (Or.inr True.intro)
  exact hCommittee

/-- Positive witness: every represented Assembly or committee process
facilitates public involvement. -/
def section59_1_a_universal_public_involvement_witness :
    Section59UniversalPublicInvolvement Unit where
  assemblyProcess := fun _ => True
  committeeProcess := fun _ => True
  publicInvolvementFacilitated := fun _ => True

theorem section59_1_a_universal_public_involvement_witness_is_compliant :
    section59_1_a_universal_public_involvement_witness.compliant := by
  intro process hp
  trivial

structure Section59OpenProceedings where
  mustConductBusinessOpenly : Prop
  assemblyAndCommitteeSittingsPublic : Prop
  reasonableMeasuresTaken : Prop
  measuresAreReasonable : Prop
  mayRegulatePublicAndMediaAccess : Prop
  maySearchAnyPerson : Prop
  mayRefuseEntryWhereAppropriate : Prop
  mayRemoveWhereAppropriate : Prop

def Section59OpenProceedings.valid (p : Section59OpenProceedings) : Prop :=
  p.mustConductBusinessOpenly ∧ p.assemblyAndCommitteeSittingsPublic ∧
    ((p.mayRegulatePublicAndMediaAccess ∨ p.maySearchAnyPerson ∨
      p.mayRefuseEntryWhereAppropriate ∨ p.mayRemoveWhereAppropriate) →
      p.reasonableMeasuresTaken ∧ p.measuresAreReasonable)

theorem section59_1_b_open_public_proceedings (p : Section59OpenProceedings)
    (h : p.valid) : p.mustConductBusinessOpenly ∧ p.assemblyAndCommitteeSittingsPublic ∧
    ((p.mayRegulatePublicAndMediaAccess ∨ p.maySearchAnyPerson ∨
      p.mayRefuseEntryWhereAppropriate ∨ p.mayRemoveWhereAppropriate) →
      p.reasonableMeasuresTaken ∧ p.measuresAreReasonable) := h

def section59_1_b_unreasonable_access_measure_countermodel :
    Section59OpenProceedings where
  mustConductBusinessOpenly := True
  assemblyAndCommitteeSittingsPublic := True
  reasonableMeasuresTaken := True
  measuresAreReasonable := False
  mayRegulatePublicAndMediaAccess := True
  maySearchAnyPerson := False
  mayRefuseEntryWhereAppropriate := False
  mayRemoveWhereAppropriate := False

theorem section59_1_b_access_measures_must_be_reasonable :
    ¬ section59_1_b_unreasonable_access_measure_countermodel.valid := by
  simp [Section59OpenProceedings.valid,
    section59_1_b_unreasonable_access_measure_countermodel]

/-- Positive witness: open sittings are preserved while each enumerated
access/search/refusal/removal measure is exercised only as a reasonable
measure. The statutory permissions remain permissions, not duties. -/
def section59_1_b_open_public_proceedings_witness :
    Section59OpenProceedings where
  mustConductBusinessOpenly := True
  assemblyAndCommitteeSittingsPublic := True
  reasonableMeasuresTaken := True
  measuresAreReasonable := True
  mayRegulatePublicAndMediaAccess := True
  maySearchAnyPerson := True
  mayRefuseEntryWhereAppropriate := True
  mayRemoveWhereAppropriate := True

theorem section59_1_b_open_public_proceedings_witness_is_valid :
    section59_1_b_open_public_proceedings_witness.valid := by
  simp [Section59OpenProceedings.valid,
    section59_1_b_open_public_proceedings_witness]

/-- The statutory permission to search is expressly person-wide; it is
not narrowed to a closed class of visitors. -/
theorem section59_1_b_search_may_extend_to_any_person
    (p : Section59OpenProceedings) (h : p.valid)
    (hs : p.maySearchAnyPerson) :
    p.reasonableMeasuresTaken ∧ p.measuresAreReasonable :=
  h.2.2 (Or.inr (Or.inl hs))

/-- Public and media access regulation is available only as part of the
reasonable-measures exception to the open-sittings rule. -/
theorem section59_1_b_public_and_media_access_requires_reasonable_measures
    (p : Section59OpenProceedings) (h : p.valid)
    (ha : p.mayRegulatePublicAndMediaAccess) :
    p.reasonableMeasuresTaken ∧ p.measuresAreReasonable :=
  h.2.2 (Or.inl ha)

/-- Refusal of entry and removal are separately represented and each is
qualified by appropriateness. -/
theorem section59_1_b_refusal_or_removal_requires_reasonable_measures
    (p : Section59OpenProceedings) (h : p.valid)
    (hr : p.mayRefuseEntryWhereAppropriate ∨ p.mayRemoveWhereAppropriate) :
    p.reasonableMeasuresTaken ∧ p.measuresAreReasonable :=
  h.2.2 (Or.inr (Or.inr hr))

structure Section59CommitteeExclusion where
  publicOrMediaExcluded : Prop
  reasonableAndJustifiableInOpenDemocraticSociety : Prop

def Section59CommitteeExclusion.valid (e : Section59CommitteeExclusion) : Prop :=
  e.publicOrMediaExcluded → e.reasonableAndJustifiableInOpenDemocraticSociety

theorem section59_2_committee_exclusion (e : Section59CommitteeExclusion)
    (h : e.valid) (he : e.publicOrMediaExcluded) :
    e.reasonableAndJustifiableInOpenDemocraticSociety := h he

def section59_2_unjustified_committee_exclusion_countermodel :
    Section59CommitteeExclusion where
  publicOrMediaExcluded := True
  reasonableAndJustifiableInOpenDemocraticSociety := False

theorem section59_2_committee_exclusion_requires_justification :
    ¬ section59_2_unjustified_committee_exclusion_countermodel.valid := by
  simp [Section59CommitteeExclusion.valid,
    section59_2_unjustified_committee_exclusion_countermodel]

/-- Positive witness: committee exclusion can satisfy the constitutional
exception where it is reasonable and justifiable in an open and democratic
society. -/
def section59_2_justified_committee_exclusion_witness :
    Section59CommitteeExclusion where
  publicOrMediaExcluded := True
  reasonableAndJustifiableInOpenDemocraticSociety := True

theorem section59_2_justified_committee_exclusion_is_valid :
    section59_2_justified_committee_exclusion_witness.valid := by
  simp [Section59CommitteeExclusion.valid,
    section59_2_justified_committee_exclusion_witness]

/-- Non-exclusion is also compliant; the exception is not a duty to close
committee proceedings. -/
def section59_2_no_exclusion_witness : Section59CommitteeExclusion where
  publicOrMediaExcluded := False
  reasonableAndJustifiableInOpenDemocraticSociety := False

theorem section59_2_no_exclusion_is_valid :
    section59_2_no_exclusion_witness.valid := by
  simp [Section59CommitteeExclusion.valid,
    section59_2_no_exclusion_witness]

/-- Sections 61–62: each provincial delegation designates permanent and
special delegates; permanent delegates serve at the legislature's pleasure
for a term not exceeding five years. -/
structure NCOPDelegateTenure where
  permanentDelegates : Nat
  specialDelegates : Nat
  totalDelegates : Nat
  partyEntitlementUnderSchedule3PartB : Prop
  provincialLegislatureAllocatesPermanentAndSpecialWithin30Days : Prop
  provincialLegislatureDesignatesPermanentDelegatesByPartyNomination : Prop
  minorityPartiesRepresentedInBothComponents : Prop
  specialDelegatesDesignatedWithPremierAndPartyLeaderConcurrence : Prop
  permanentDelegateEligibleForProvincialLegislature : Prop
  provincialMemberCeasesProvincialMembershipOnPermanentAppointment : Prop
  termExpiresBeforeFirstSittingAfterNextProvincialElection : Prop
  mayCeaseOnIneligibilityCabinetAppointmentRecallPartyLossOrUnauthorisedAbsence : Prop
  vacanciesFilledUnderNationalLegislation : Prop
  oathTakenUnderSchedule2BeforeFunctions : Prop

def NCOPDelegateTenure.valid (d : NCOPDelegateTenure) : Prop :=
  d.permanentDelegates = 6 ∧ d.specialDelegates = 4 ∧
  d.totalDelegates = 10 ∧
  d.totalDelegates = d.permanentDelegates + d.specialDelegates ∧
  d.partyEntitlementUnderSchedule3PartB ∧
  d.provincialLegislatureAllocatesPermanentAndSpecialWithin30Days ∧
  d.provincialLegislatureDesignatesPermanentDelegatesByPartyNomination ∧
  d.minorityPartiesRepresentedInBothComponents ∧
  d.specialDelegatesDesignatedWithPremierAndPartyLeaderConcurrence ∧
  d.permanentDelegateEligibleForProvincialLegislature ∧
  d.provincialMemberCeasesProvincialMembershipOnPermanentAppointment ∧
  d.termExpiresBeforeFirstSittingAfterNextProvincialElection ∧
  d.mayCeaseOnIneligibilityCabinetAppointmentRecallPartyLossOrUnauthorisedAbsence ∧
  d.vacanciesFilledUnderNationalLegislation ∧
  d.oathTakenUnderSchedule2BeforeFunctions

/-- Sections 63–64: the NCOP meets at least annually; the Chairperson and
Deputy Chairperson are elected, with the prescribed special-sitting routes. -/
structure NCOPMeetingsAndPresidingOfficers where
  councilDeterminesSittingTimesDurationsAndRecess : Prop
  presidentMaySummonExtraordinarySitting : Prop
  sittingOutsideParliamentSeatOnlyForPublicInterestSecurityOrConvenience : Prop
  outsideSittingProvidedForInCouncilRules : Prop
  chairpersonElectedFromDelegates : Prop
  twoDeputyChairpersonsElectedFromDelegates : Prop
  chairpersonAndOneDeputyFromPermanentDelegatesForUpToFiveYears : Prop
  otherDeputyServesOneYearAndRotatesProvince : Prop
  chiefJusticeOrDesignatedJudgePresidesOverChairpersonElection : Prop
  chairpersonPresidesOverDeputyElections : Prop
  electionsFollowSchedule3PartA : Prop
  councilMayRemovePresidingOfficers : Prop

def NCOPMeetingsAndPresidingOfficers.valid
    (m : NCOPMeetingsAndPresidingOfficers) : Prop :=
  m.councilDeterminesSittingTimesDurationsAndRecess ∧
  m.presidentMaySummonExtraordinarySitting ∧
  m.sittingOutsideParliamentSeatOnlyForPublicInterestSecurityOrConvenience ∧
  m.outsideSittingProvidedForInCouncilRules ∧
  m.chairpersonElectedFromDelegates ∧
  m.twoDeputyChairpersonsElectedFromDelegates ∧
  m.chairpersonAndOneDeputyFromPermanentDelegatesForUpToFiveYears ∧
  m.otherDeputyServesOneYearAndRotatesProvince ∧
  m.chiefJusticeOrDesignatedJudgePresidesOverChairpersonElection ∧
  m.chairpersonPresidesOverDeputyElections ∧
  m.electionsFollowSchedule3PartA

/-- Legacy aggregate record for executive and local-government participation.
The clause-specific Section 66 and Section 67 structures below provide the
more precise source mapping; section 67's text does not mention traditional
leaders. -/
structure NCOPParticipationByNonMembers where
  CabinetMemberOrDeputyMinisterMayAttendAndSpeak : Prop
  mayBeRequiredToAttend : Prop
  noVoteForCabinetMemberOrDeputyMinister : Prop
  localGovernmentRepresentatives : Nat
  representativesArePartTime : Prop
  designatedByOrganisedLocalGovernment : Prop
  representDifferentMunicipalCategories : Prop
  localGovernmentRepresentativesMayParticipate : Prop
  localGovernmentRepresentativesMayNotVote : Prop

def NCOPParticipationByNonMembers.valid
    (p : NCOPParticipationByNonMembers) : Prop :=
  p.CabinetMemberOrDeputyMinisterMayAttendAndSpeak ∧
  p.mayBeRequiredToAttend ∧ p.noVoteForCabinetMemberOrDeputyMinister ∧
  p.localGovernmentRepresentatives ≤ 10 ∧
  p.representativesArePartTime ∧
  p.designatedByOrganisedLocalGovernment ∧
  p.representDifferentMunicipalCategories ∧
  p.localGovernmentRepresentativesMayParticipate ∧
  p.localGovernmentRepresentativesMayNotVote

/-- Section 61: party entitlements are translated into permanent and
special delegates under Schedule 3 Part B, with minority-party participation. -/
structure NCOPDelegateAllocationProcedure where
  partyEntitlementsCalculatedUnderSchedule3PartB : Prop
  provincialLegislatureDeterminesAllocationWithin30Days : Prop
  permanentDelegatesAppointedOnPartyNominations : Prop
  minorityPartyParticipationInBothComponents : Prop
  specialDelegatesDesignatedWithPremierAndPartyLeaderConcurrence : Prop

def NCOPDelegateAllocationProcedure.valid
    (a : NCOPDelegateAllocationProcedure) : Prop :=
  a.partyEntitlementsCalculatedUnderSchedule3PartB ∧
  a.provincialLegislatureDeterminesAllocationWithin30Days ∧
  a.permanentDelegatesAppointedOnPartyNominations ∧
  a.minorityPartyParticipationInBothComponents ∧
  a.specialDelegatesDesignatedWithPremierAndPartyLeaderConcurrence

/-- Section 68: the NCOP may initiate or prepare Bills other than money
Bills and exercise its constitutionally assigned oversight functions. -/
structure NCOPPowers where
  mayConsiderPassAmendProposeAmendmentsOrRejectLegislation : Prop
  mayInitiateOrPrepareSchedule4OrSection76_3Legislation : Prop
  mayNotInitiateOrPrepareMoneyBills : Prop

def NCOPPowers.valid (p : NCOPPowers) : Prop :=
  p.mayConsiderPassAmendProposeAmendmentsOrRejectLegislation ∧
  p.mayInitiateOrPrepareSchedule4OrSection76_3Legislation ∧
  p.mayNotInitiateOrPrepareMoneyBills

/-- Section 69: the Council and its committees may compel evidence,
documents and reports, and receive petitions and representations. -/
structure NCOPEvidenceAndPetitions where
  maySummonPersonToGiveEvidenceOrProduceDocuments : Prop
  mayRequireReportsFromPersonsOrInstitutions : Prop
  mayReceivePetitionsRepresentationsAndSubmissions : Prop
  compulsionExercisedUnderCouncilRulesAndOrders : Prop

def NCOPEvidenceAndPetitions.valid
    (e : NCOPEvidenceAndPetitions) : Prop :=
  e.maySummonPersonToGiveEvidenceOrProduceDocuments ∧
  e.mayRequireReportsFromPersonsOrInstitutions ∧
  e.mayReceivePetitionsRepresentationsAndSubmissions ∧
  e.compulsionExercisedUnderCouncilRulesAndOrders


/-- Section 71: NCOP delegates and specified participants have protected
speech and immunity for parliamentary proceedings and submissions. -/
structure NCOPPrivilege where
  freedomOfSpeechSubjectToCouncilRules : Prop
  noCivilOrCriminalLiabilityForCouncilProceedings : Prop
  noArrestOrImprisonmentForCouncilProceedings : Prop
  noDamagesForCouncilProceedings : Prop
  noLiabilityForEvidenceDerivedFromProceedings : Prop
  additionalPrivilegesMayBePrescribedByNationalLaw : Prop
  permanentDelegateRemunerationDirectChargeOnNationalRevenueFund : Prop

def NCOPPrivilege.valid (p : NCOPPrivilege) : Prop :=
  p.freedomOfSpeechSubjectToCouncilRules ∧
  p.noCivilOrCriminalLiabilityForCouncilProceedings ∧
  p.noArrestOrImprisonmentForCouncilProceedings ∧
  p.noDamagesForCouncilProceedings ∧
  p.noLiabilityForEvidenceDerivedFromProceedings ∧
  p.permanentDelegateRemunerationDirectChargeOnNationalRevenueFund

/-- Section 72: the NCOP's public-participation and open-sittings duties,
with the qualified committee-exclusion power. -/
structure NCOPPublicParticipation where
  publicInvolvementFacilitated : Prop
  meaningfulOpportunityProvided : Prop
  measuresEnableUseOfOpportunity : Prop
  businessConductedOpenly : Prop
  sittingsAndCommitteeSittingsPublic : Prop
  accessAndSearchMeasuresReasonable : Prop
  publicExcludedFromCommittee : Prop
  exclusionReasonableAndJustifiableInOpenDemocracy : Prop

def NCOPPublicParticipation.valid (p : NCOPPublicParticipation) : Prop :=
  p.publicInvolvementFacilitated ∧
  p.meaningfulOpportunityProvided ∧ p.measuresEnableUseOfOpportunity ∧
  p.businessConductedOpenly ∧ p.sittingsAndCommitteeSittingsPublic ∧ p.accessAndSearchMeasuresReasonable ∧
  (p.publicExcludedFromCommittee →
    p.exclusionReasonableAndJustifiableInOpenDemocracy)

/-- Section 66: executive participation is non-voting, while the Council
may require attendance by specified national or provincial executive actors. -/
structure Section66ExecutiveParticipation where
  cabinetMembersAndDeputyMinistersMayAttendAndSpeak : Prop
  cabinetMembersAndDeputyMinistersMayNotVote : Prop
  councilMayRequireCabinetMemberOrDeputyMinisterAttendance : Prop
  councilMayRequireNationalOrProvincialExecutiveOfficialAttendance : Prop
  requiredAttendanceIsAtCouncilOrCommitteeMeeting : Prop

def Section66ExecutiveParticipation.valid (p : Section66ExecutiveParticipation) : Prop :=
  p.cabinetMembersAndDeputyMinistersMayAttendAndSpeak ∧
  p.cabinetMembersAndDeputyMinistersMayNotVote ∧
  p.councilMayRequireCabinetMemberOrDeputyMinisterAttendance ∧
  p.councilMayRequireNationalOrProvincialExecutiveOfficialAttendance ∧
  p.requiredAttendanceIsAtCouncilOrCommitteeMeeting

theorem section66_1_executive_attendance_is_non_voting
    (p : Section66ExecutiveParticipation)
    (h : p.valid) :
    p.cabinetMembersAndDeputyMinistersMayAttendAndSpeak ∧
      p.cabinetMembersAndDeputyMinistersMayNotVote :=
  ⟨h.1, h.2.1⟩

theorem section66_2_council_may_require_executive_attendance
    (p : Section66ExecutiveParticipation)
    (h : p.valid) :
    p.councilMayRequireCabinetMemberOrDeputyMinisterAttendance ∧
      p.councilMayRequireNationalOrProvincialExecutiveOfficialAttendance ∧
      p.requiredAttendanceIsAtCouncilOrCommitteeMeeting := by
  rcases h with ⟨h1, h2, h3, h4, h5⟩
  exact ⟨h3, h4, h5⟩

/-- Section 67: up to ten part-time representatives, designated by organised
local government under section 163, may participate when necessary; they
have no vote. No additional actor class is inferred. -/
structure Section67LocalGovernmentParticipation where
  representativeCount : Nat
  representativesArePartTime : Prop
  designatedByOrganisedLocalGovernmentUnderSection163 : Prop
  representDifferentMunicipalCategories : Prop
  participationNecessary : Prop
  mayParticipateInCouncilProceedings : Prop
  mayNotVote : Prop

def Section67LocalGovernmentParticipation.valid
    (p : Section67LocalGovernmentParticipation) : Prop :=
  p.representativeCount ≤ 10 ∧
  p.representativesArePartTime ∧
  p.designatedByOrganisedLocalGovernmentUnderSection163 ∧
  p.representDifferentMunicipalCategories ∧
  p.participationNecessary ∧
  p.mayParticipateInCouncilProceedings ∧
  p.mayNotVote

theorem section67_participation_is_capped_and_non_voting
    (p : Section67LocalGovernmentParticipation)
    (h : p.valid) :
    p.representativeCount ≤ 10 ∧ p.mayNotVote :=
  ⟨h.1, h.2.2.2.2.2.2⟩

/-- Section 66(1): the permission to attend and speak, and the
prohibition on voting, apply to every Cabinet member and Deputy Minister. -/
structure Section66UniversalExecutiveParticipation (Person : Type) where
  isCabinetMember : Person → Prop
  isDeputyMinister : Person → Prop
  mayAttendCouncil : Person → Prop
  maySpeakInCouncil : Person → Prop
  mayVoteInCouncil : Person → Prop

def Section66UniversalExecutiveParticipation.compliant
    {Person : Type}
    (p : Section66UniversalExecutiveParticipation Person) : Prop :=
  ∀ person, (p.isCabinetMember person ∨ p.isDeputyMinister person) →
    p.mayAttendCouncil person ∧ p.maySpeakInCouncil person ∧
      ¬ p.mayVoteInCouncil person

theorem section66_1_every_covered_executive_actor_may_attend_speak_and_not_vote
    {Person : Type}
    (p : Section66UniversalExecutiveParticipation Person)
    (h : p.compliant) (person : Person)
    (hActor : p.isCabinetMember person ∨ p.isDeputyMinister person) :
    p.mayAttendCouncil person ∧ p.maySpeakInCouncil person ∧
      ¬ p.mayVoteInCouncil person :=
  h person hActor

/-- Positive witness: a covered Cabinet member may attend and speak
in the Council but has no vote. -/
def section66_1_compliant_executive_witness :
    Section66UniversalExecutiveParticipation Unit where
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  mayAttendCouncil := fun _ => True
  maySpeakInCouncil := fun _ => True
  mayVoteInCouncil := fun _ => False

theorem section66_1_compliant_executive_witness_is_valid :
    section66_1_compliant_executive_witness.compliant := by
  simp [Section66UniversalExecutiveParticipation.compliant,
    section66_1_compliant_executive_witness]

/-- Countermodel: attendance permission cannot be omitted for a covered
executive actor. -/
def section66_1_no_attendance_countermodel :
    Section66UniversalExecutiveParticipation Unit where
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  mayAttendCouncil := fun _ => False
  maySpeakInCouncil := fun _ => True
  mayVoteInCouncil := fun _ => False

theorem section66_1_attendance_permission_is_required :
    ¬ section66_1_no_attendance_countermodel.compliant := by
  simp [Section66UniversalExecutiveParticipation.compliant,
    section66_1_no_attendance_countermodel]

/-- Countermodel: speaking permission cannot be omitted for a covered
executive actor. -/
def section66_1_no_speaking_countermodel :
    Section66UniversalExecutiveParticipation Unit where
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => True
  mayAttendCouncil := fun _ => True
  maySpeakInCouncil := fun _ => False
  mayVoteInCouncil := fun _ => False

theorem section66_1_speaking_permission_is_required :
    ¬ section66_1_no_speaking_countermodel.compliant := by
  simp [Section66UniversalExecutiveParticipation.compliant,
    section66_1_no_speaking_countermodel]

def section66_1_executive_vote_countermodel :
    Section66UniversalExecutiveParticipation Unit where
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  mayAttendCouncil := fun _ => True
  maySpeakInCouncil := fun _ => True
  mayVoteInCouncil := fun _ => True

theorem section66_1_executive_actors_are_not_permitted_to_vote :
    ¬ section66_1_executive_vote_countermodel.compliant := by
  simp [Section66UniversalExecutiveParticipation.compliant,
    section66_1_executive_vote_countermodel]

/-- Section 66(2): if the Council exercises its power to require
attendance, the person and meeting must fall within the listed classes. -/
structure Section66AttendanceRequirement (Person : Type) where
  isCabinetMember : Person → Prop
  isDeputyMinister : Person → Prop
  isNationalExecutiveOfficial : Person → Prop
  isProvincialExecutiveOfficial : Person → Prop
  attendanceRequired : Person → Prop
  councilMeeting : Person → Prop
  councilCommitteeMeeting : Person → Prop

def Section66AttendanceRequirement.valid
    {Person : Type} (r : Section66AttendanceRequirement Person) : Prop :=
  ∀ person, r.attendanceRequired person →
    (r.isCabinetMember person ∨ r.isDeputyMinister person ∨
      r.isNationalExecutiveOfficial person ∨
      r.isProvincialExecutiveOfficial person) ∧
    (r.councilMeeting person ∨ r.councilCommitteeMeeting person)

theorem section66_2_every_attendance_requirement_has_a_listed_actor_and_venue
    {Person : Type} (r : Section66AttendanceRequirement Person)
    (h : r.valid) (person : Person) (hRequired : r.attendanceRequired person) :
    (r.isCabinetMember person ∨ r.isDeputyMinister person ∨
      r.isNationalExecutiveOfficial person ∨
      r.isProvincialExecutiveOfficial person) ∧
    (r.councilMeeting person ∨ r.councilCommitteeMeeting person) :=
  h person hRequired

/-- Section 66(2): the Council has a discretionary attendance power
over each listed executive actor in a Council or committee meeting. An
actual requirement must remain within that class and venue. -/
structure Section66UniversalAttendancePower (Person : Type) where
  isCabinetMember : Person → Prop
  isDeputyMinister : Person → Prop
  isNationalExecutiveOfficial : Person → Prop
  isProvincialExecutiveOfficial : Person → Prop
  councilMeeting : Person → Prop
  councilCommitteeMeeting : Person → Prop
  mayRequireAttendance : Person → Prop
  attendanceRequired : Person → Prop

def Section66UniversalAttendancePower.compliant
    {Person : Type} (p : Section66UniversalAttendancePower Person) : Prop :=
  (∀ person,
    (p.isCabinetMember person ∨ p.isDeputyMinister person ∨
      p.isNationalExecutiveOfficial person ∨
      p.isProvincialExecutiveOfficial person) →
    (p.councilMeeting person ∨ p.councilCommitteeMeeting person) →
      p.mayRequireAttendance person) ∧
  (∀ person, p.attendanceRequired person →
    (p.isCabinetMember person ∨ p.isDeputyMinister person ∨
      p.isNationalExecutiveOfficial person ∨
      p.isProvincialExecutiveOfficial person) ∧
    (p.councilMeeting person ∨ p.councilCommitteeMeeting person) ∧
    p.mayRequireAttendance person)

theorem section66_2_every_listed_actor_and_venue_is_within_attendance_power
    {Person : Type} (p : Section66UniversalAttendancePower Person)
    (h : p.compliant) (person : Person)
    (hActor : p.isCabinetMember person ∨ p.isDeputyMinister person ∨
      p.isNationalExecutiveOfficial person ∨ p.isProvincialExecutiveOfficial person)
    (hVenue : p.councilMeeting person ∨ p.councilCommitteeMeeting person) :
    p.mayRequireAttendance person :=
  h.1 person hActor hVenue

def section66_2_unnamed_actor_requirement_countermodel :
    Section66UniversalAttendancePower Unit where
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isNationalExecutiveOfficial := fun _ => False
  isProvincialExecutiveOfficial := fun _ => False
  councilMeeting := fun _ => True
  councilCommitteeMeeting := fun _ => False
  mayRequireAttendance := fun _ => False
  attendanceRequired := fun _ => True

theorem section66_2_unnamed_actor_cannot_be_required :
    ¬ section66_2_unnamed_actor_requirement_countermodel.compliant := by
  simp [Section66UniversalAttendancePower.compliant,
    section66_2_unnamed_actor_requirement_countermodel]

def section66_2_no_requirement_countermodel :
    Section66UniversalAttendancePower Unit where
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  isNationalExecutiveOfficial := fun _ => False
  isProvincialExecutiveOfficial := fun _ => False
  councilMeeting := fun _ => True
  councilCommitteeMeeting := fun _ => False
  mayRequireAttendance := fun _ => True
  attendanceRequired := fun _ => False

theorem section66_2_nonexercise_of_attendance_power_is_compliant :
    section66_2_no_requirement_countermodel.compliant := by
  simp [Section66UniversalAttendancePower.compliant,
    section66_2_no_requirement_countermodel]

/-- Positive witness: the Council may require a covered Cabinet member
to attend a Council meeting. -/
def section66_2_valid_attendance_requirement_witness :
    Section66UniversalAttendancePower Unit where
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  isNationalExecutiveOfficial := fun _ => False
  isProvincialExecutiveOfficial := fun _ => False
  councilMeeting := fun _ => True
  councilCommitteeMeeting := fun _ => False
  mayRequireAttendance := fun _ => True
  attendanceRequired := fun _ => True

theorem section66_2_valid_attendance_requirement_is_compliant :
    section66_2_valid_attendance_requirement_witness.compliant := by
  simp [Section66UniversalAttendancePower.compliant,
    section66_2_valid_attendance_requirement_witness]

/-- Countermodel: an attendance requirement at neither a Council nor
a Council-committee meeting is outside section 66(2). -/
def section66_2_nonmeeting_requirement_countermodel :
    Section66UniversalAttendancePower Unit where
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  isNationalExecutiveOfficial := fun _ => False
  isProvincialExecutiveOfficial := fun _ => False
  councilMeeting := fun _ => False
  councilCommitteeMeeting := fun _ => False
  mayRequireAttendance := fun _ => True
  attendanceRequired := fun _ => True

theorem section66_2_nonmeeting_requirement_is_invalid :
    ¬ section66_2_nonmeeting_requirement_countermodel.compliant := by
  simp [Section66UniversalAttendancePower.compliant,
    section66_2_nonmeeting_requirement_countermodel]

/-- Section 67: the maximum of ten representatives, their part-time
status and designation, and the non-voting rule apply across the complete
represented set. The permission is conditioned on necessity; no duty to
participate is inferred. -/
structure Section67UniversalLocalGovernmentParticipation (Representative : Type) where
  representatives : List Representative
  partTime : Representative → Prop
  designatedUnderSection163 : Representative → Prop
  differentMunicipalCategoriesRepresented : List Representative → Prop
  participationNecessary : Representative → Prop
  mayParticipateWhenNecessary : Representative → Prop
  mayVote : Representative → Prop

def Section67UniversalLocalGovernmentParticipation.compliant
    {Representative : Type}
    (p : Section67UniversalLocalGovernmentParticipation Representative) : Prop :=
  p.representatives.length ≤ 10 ∧
  p.differentMunicipalCategoriesRepresented p.representatives ∧
  ∀ representative, representative ∈ p.representatives →
    p.partTime representative ∧
    p.designatedUnderSection163 representative ∧
    (p.participationNecessary representative →
      p.mayParticipateWhenNecessary representative) ∧
    ¬ p.mayVote representative

theorem section67_every_designated_representative_is_part_time_and_non_voting
    {Representative : Type}
    (p : Section67UniversalLocalGovernmentParticipation Representative)
    (h : p.compliant) (representative : Representative)
    (hIncluded : representative ∈ p.representatives) :
    p.partTime representative ∧ p.designatedUnderSection163 representative ∧
      ¬ p.mayVote representative :=
  let hRep := h.2.2 representative hIncluded
  ⟨hRep.1, hRep.2.1, hRep.2.2.2⟩

theorem section67_total_representatives_never_exceed_ten
    {Representative : Type}
    (p : Section67UniversalLocalGovernmentParticipation Representative)
    (h : p.compliant) :
    p.representatives.length ≤ 10 :=
  h.1

/-- Section 67: actual participation is optional, but when exercised
it must be necessary, and the representative remains non-voting. The
representative set retains the ten-person cap and section 163 designation. -/
structure Section67ParticipationExercise (Representative : Type) where
  representatives : List Representative
  partTime : Representative → Prop
  designatedUnderSection163 : Representative → Prop
  differentMunicipalCategoriesRepresented : List Representative → Prop
  participationNecessary : Representative → Prop
  mayParticipateWhenNecessary : Representative → Prop
  actuallyParticipates : Representative → Prop
  mayVote : Representative → Prop

def Section67ParticipationExercise.compliant
    {Representative : Type} (p : Section67ParticipationExercise Representative) : Prop :=
  p.representatives.length ≤ 10 ∧
  p.differentMunicipalCategoriesRepresented p.representatives ∧
  ∀ representative, representative ∈ p.representatives →
    p.partTime representative ∧
    p.designatedUnderSection163 representative ∧
    (p.participationNecessary representative →
      p.mayParticipateWhenNecessary representative) ∧
    (p.actuallyParticipates representative →
      p.participationNecessary representative ∧
      p.mayParticipateWhenNecessary representative) ∧
    ¬ p.mayVote representative

theorem section67_actual_participation_requires_necessity
    {Representative : Type} (p : Section67ParticipationExercise Representative)
    (h : p.compliant) (representative : Representative)
    (hIncluded : representative ∈ p.representatives)
    (hParticipates : p.actuallyParticipates representative) :
    p.participationNecessary representative :=
  ((h.2.2 representative hIncluded).2.2.2.1 hParticipates).1

def section67_participation_without_necessity_countermodel :
    Section67ParticipationExercise Unit where
  representatives := [()]
  partTime := fun _ => True
  designatedUnderSection163 := fun _ => True
  differentMunicipalCategoriesRepresented := fun _ => True
  participationNecessary := fun _ => False
  mayParticipateWhenNecessary := fun _ => False
  actuallyParticipates := fun _ => True
  mayVote := fun _ => False

theorem section67_participation_without_necessity_is_noncompliant :
    ¬ section67_participation_without_necessity_countermodel.compliant := by
  simp [Section67ParticipationExercise.compliant,
    section67_participation_without_necessity_countermodel]

def section67_no_participation_countermodel :
    Section67ParticipationExercise Unit where
  representatives := [()]
  partTime := fun _ => True
  designatedUnderSection163 := fun _ => True
  differentMunicipalCategoriesRepresented := fun _ => True
  participationNecessary := fun _ => True
  mayParticipateWhenNecessary := fun _ => True
  actuallyParticipates := fun _ => False
  mayVote := fun _ => False

theorem section67_nonexercise_of_participation_is_compliant :
    section67_no_participation_countermodel.compliant := by
  simp [Section67ParticipationExercise.compliant,
    section67_no_participation_countermodel]

/-- Positive witness: a designated, part-time representative participates
only where participation is necessary and does not vote. -/
def section67_necessary_participation_witness :
    Section67ParticipationExercise Unit where
  representatives := [()]
  partTime := fun _ => True
  designatedUnderSection163 := fun _ => True
  differentMunicipalCategoriesRepresented := fun _ => True
  participationNecessary := fun _ => True
  mayParticipateWhenNecessary := fun _ => True
  actuallyParticipates := fun _ => True
  mayVote := fun _ => False

theorem section67_necessary_participation_witness_is_compliant :
    section67_necessary_participation_witness.compliant := by
  simp [Section67ParticipationExercise.compliant,
    section67_necessary_participation_witness]

/-- Countermodel: a designated representative may not vote in the
Council's proceedings. -/
def section67_voting_countermodel :
    Section67ParticipationExercise Unit where
  representatives := [()]
  partTime := fun _ => True
  designatedUnderSection163 := fun _ => True
  differentMunicipalCategoriesRepresented := fun _ => True
  participationNecessary := fun _ => True
  mayParticipateWhenNecessary := fun _ => True
  actuallyParticipates := fun _ => False
  mayVote := fun _ => True

theorem section67_representative_cannot_vote :
    ¬ section67_voting_countermodel.compliant := by
  simp [Section67ParticipationExercise.compliant,
    section67_voting_countermodel]

/-- Section 68: the Council's legislative powers remain subject to this
Chapter; the initiation/preparation power is limited to Schedule 4 and
section 76(3) legislation and excludes money Bills. -/
structure Section68LegislativePowers where
  mayConsiderPassAmendProposeAmendmentsOrRejectLegislationUnderThisChapter : Prop
  mayInitiateOrPrepareSchedule4Legislation : Prop
  mayInitiateOrPrepareOtherSection76_3Legislation : Prop
  mayNotInitiateOrPrepareMoneyBills : Prop

def Section68LegislativePowers.valid (p : Section68LegislativePowers) : Prop :=
  p.mayConsiderPassAmendProposeAmendmentsOrRejectLegislationUnderThisChapter ∧
  p.mayInitiateOrPrepareSchedule4Legislation ∧
  p.mayInitiateOrPrepareOtherSection76_3Legislation ∧
  p.mayNotInitiateOrPrepareMoneyBills

theorem section68_1_ncop_legislative_powers_and_money_bill_exclusion
    (p : Section68LegislativePowers) (h : p.valid) :
    p.mayConsiderPassAmendProposeAmendmentsOrRejectLegislationUnderThisChapter ∧
    p.mayInitiateOrPrepareSchedule4Legislation ∧
    p.mayInitiateOrPrepareOtherSection76_3Legislation ∧
    p.mayNotInitiateOrPrepareMoneyBills :=
  h

/-- Section 68(1)(a): each item of legislation before the Council
under this Chapter is within the Council's authority to consider, pass,
amend, propose amendments to, or reject. The five verbs remain distinct. -/
structure Section68UniversalConsiderationPowers (Legislation : Type) where
  beforeCouncilUnderThisChapter : Legislation → Prop
  mayConsider : Legislation → Prop
  mayPass : Legislation → Prop
  mayAmend : Legislation → Prop
  mayProposeAmendments : Legislation → Prop
  mayReject : Legislation → Prop

def Section68UniversalConsiderationPowers.compliant
    {Legislation : Type}
    (p : Section68UniversalConsiderationPowers Legislation) : Prop :=
  ∀ legislation, p.beforeCouncilUnderThisChapter legislation →
    p.mayConsider legislation ∧ p.mayPass legislation ∧
    p.mayAmend legislation ∧ p.mayProposeAmendments legislation ∧
    p.mayReject legislation

theorem section68_1_a_every_item_before_council_has_all_five_powers
    {Legislation : Type}
    (p : Section68UniversalConsiderationPowers Legislation)
    (h : p.compliant) (legislation : Legislation)
    (hBefore : p.beforeCouncilUnderThisChapter legislation) :
    p.mayConsider legislation ∧ p.mayPass legislation ∧
      p.mayAmend legislation ∧ p.mayProposeAmendments legislation ∧
      p.mayReject legislation :=
  h legislation hBefore

/-- Positive witness: an item before the Council is subject to all five
distinct consideration powers. -/
def section68_1_a_five_powers_witness :
    Section68UniversalConsiderationPowers Unit where
  beforeCouncilUnderThisChapter := fun _ => True
  mayConsider := fun _ => True
  mayPass := fun _ => True
  mayAmend := fun _ => True
  mayProposeAmendments := fun _ => True
  mayReject := fun _ => True

theorem section68_1_a_five_powers_witness_is_compliant :
    section68_1_a_five_powers_witness.compliant := by
  simp [Section68UniversalConsiderationPowers.compliant,
    section68_1_a_five_powers_witness]

/-- Each consideration power is an independent operative limb; these
countermodels reject omission of any one of the five powers. -/
def section68_1_a_no_consider_countermodel :
    Section68UniversalConsiderationPowers Unit where
  beforeCouncilUnderThisChapter := fun _ => True
  mayConsider := fun _ => False
  mayPass := fun _ => True
  mayAmend := fun _ => True
  mayProposeAmendments := fun _ => True
  mayReject := fun _ => True

theorem section68_1_a_consider_power_is_required :
    ¬ section68_1_a_no_consider_countermodel.compliant := by
  simp [Section68UniversalConsiderationPowers.compliant,
    section68_1_a_no_consider_countermodel]

def section68_1_a_no_pass_countermodel :
    Section68UniversalConsiderationPowers Unit where
  beforeCouncilUnderThisChapter := fun _ => True
  mayConsider := fun _ => True
  mayPass := fun _ => False
  mayAmend := fun _ => True
  mayProposeAmendments := fun _ => True
  mayReject := fun _ => True

theorem section68_1_a_pass_power_is_required :
    ¬ section68_1_a_no_pass_countermodel.compliant := by
  simp [Section68UniversalConsiderationPowers.compliant,
    section68_1_a_no_pass_countermodel]

def section68_1_a_no_amend_countermodel :
    Section68UniversalConsiderationPowers Unit where
  beforeCouncilUnderThisChapter := fun _ => True
  mayConsider := fun _ => True
  mayPass := fun _ => True
  mayAmend := fun _ => False
  mayProposeAmendments := fun _ => True
  mayReject := fun _ => True

theorem section68_1_a_amend_power_is_required :
    ¬ section68_1_a_no_amend_countermodel.compliant := by
  simp [Section68UniversalConsiderationPowers.compliant,
    section68_1_a_no_amend_countermodel]

def section68_1_a_no_propose_amendments_countermodel :
    Section68UniversalConsiderationPowers Unit where
  beforeCouncilUnderThisChapter := fun _ => True
  mayConsider := fun _ => True
  mayPass := fun _ => True
  mayAmend := fun _ => True
  mayProposeAmendments := fun _ => False
  mayReject := fun _ => True

theorem section68_1_a_propose_amendments_power_is_required :
    ¬ section68_1_a_no_propose_amendments_countermodel.compliant := by
  simp [Section68UniversalConsiderationPowers.compliant,
    section68_1_a_no_propose_amendments_countermodel]

def section68_1_a_no_reject_countermodel :
    Section68UniversalConsiderationPowers Unit where
  beforeCouncilUnderThisChapter := fun _ => True
  mayConsider := fun _ => True
  mayPass := fun _ => True
  mayAmend := fun _ => True
  mayProposeAmendments := fun _ => True
  mayReject := fun _ => False

theorem section68_1_a_reject_power_is_required :
    ¬ section68_1_a_no_reject_countermodel.compliant := by
  simp [Section68UniversalConsiderationPowers.compliant,
    section68_1_a_no_reject_countermodel]

/-- Section 68(1)(b): initiation/preparation authority is indexed by the
legislative instrument. Schedule 4 and section 76(3) are separate routes;
money Bills are excluded from both initiation and preparation. -/
structure Section68UniversalInitiationPreparation (Legislation : Type) where
  schedule4Legislation : Legislation → Prop
  otherSection76_3Legislation : Legislation → Prop
  moneyBill : Legislation → Prop
  mayInitiate : Legislation → Prop
  mayPrepare : Legislation → Prop

def Section68UniversalInitiationPreparation.compliant
    {Legislation : Type}
    (p : Section68UniversalInitiationPreparation Legislation) : Prop :=
  ∀ legislation,
    (p.schedule4Legislation legislation ∨
      p.otherSection76_3Legislation legislation) →
      (p.mayInitiate legislation ↔ ¬ p.moneyBill legislation) ∧
      (p.mayPrepare legislation ↔ ¬ p.moneyBill legislation)

theorem section68_1_b_schedule4_and_section76_3_routes_preserve_money_bill_exclusion
    {Legislation : Type}
    (p : Section68UniversalInitiationPreparation Legislation)
    (h : p.compliant) (legislation : Legislation)
    (hScope : p.schedule4Legislation legislation ∨
      p.otherSection76_3Legislation legislation) :
    (p.mayInitiate legislation ↔ ¬ p.moneyBill legislation) ∧
      (p.mayPrepare legislation ↔ ¬ p.moneyBill legislation) :=
  h legislation hScope

theorem section68_1_b_money_bills_are_never_initiated_or_prepared
    {Legislation : Type}
    (p : Section68UniversalInitiationPreparation Legislation)
    (h : p.compliant) (legislation : Legislation)
    (hMoney : p.moneyBill legislation)
    (hScope : p.schedule4Legislation legislation ∨
      p.otherSection76_3Legislation legislation) :
    ¬ p.mayInitiate legislation ∧ ¬ p.mayPrepare legislation := by
  have hRoutes := h legislation hScope
  constructor
  · intro hMayInitiate
    exact (hRoutes.1.mp hMayInitiate) hMoney
  · intro hMayPrepare
    exact (hRoutes.2.mp hMayPrepare) hMoney

/-- Positive witness for the Schedule 4 route: non-money legislation
may be initiated and prepared. -/
def section68_1_b_schedule4_witness :
    Section68UniversalInitiationPreparation Unit where
  schedule4Legislation := fun _ => True
  otherSection76_3Legislation := fun _ => False
  moneyBill := fun _ => False
  mayInitiate := fun _ => True
  mayPrepare := fun _ => True

theorem section68_1_b_schedule4_witness_is_compliant :
    section68_1_b_schedule4_witness.compliant := by
  simp [Section68UniversalInitiationPreparation.compliant,
    section68_1_b_schedule4_witness]

/-- Positive witness for the other section 76(3) route. -/
def section68_1_b_section76_3_witness :
    Section68UniversalInitiationPreparation Unit where
  schedule4Legislation := fun _ => False
  otherSection76_3Legislation := fun _ => True
  moneyBill := fun _ => False
  mayInitiate := fun _ => True
  mayPrepare := fun _ => True

theorem section68_1_b_section76_3_witness_is_compliant :
    section68_1_b_section76_3_witness.compliant := by
  simp [Section68UniversalInitiationPreparation.compliant,
    section68_1_b_section76_3_witness]

/-- Countermodel: a money Bill cannot be initiated on the Schedule 4 route. -/
def section68_1_b_money_bill_initiation_countermodel :
    Section68UniversalInitiationPreparation Unit where
  schedule4Legislation := fun _ => True
  otherSection76_3Legislation := fun _ => False
  moneyBill := fun _ => True
  mayInitiate := fun _ => True
  mayPrepare := fun _ => False

theorem section68_1_b_money_bill_initiation_is_forbidden :
    ¬ section68_1_b_money_bill_initiation_countermodel.compliant := by
  simp [Section68UniversalInitiationPreparation.compliant,
    section68_1_b_money_bill_initiation_countermodel]

/-- Countermodel: a money Bill cannot be prepared on the section 76(3) route. -/
def section68_1_b_money_bill_preparation_countermodel :
    Section68UniversalInitiationPreparation Unit where
  schedule4Legislation := fun _ => False
  otherSection76_3Legislation := fun _ => True
  moneyBill := fun _ => True
  mayInitiate := fun _ => False
  mayPrepare := fun _ => True

theorem section68_1_b_money_bill_preparation_is_forbidden :
    ¬ section68_1_b_money_bill_preparation_countermodel.compliant := by
  simp [Section68UniversalInitiationPreparation.compliant,
    section68_1_b_money_bill_preparation_countermodel]

/-- The word "may" grants authority; it does not require the Council to
exercise every available legislative power on every eligible instrument. -/
structure Section68PowerExercise (Legislation : Type) where
  authority : Section68UniversalConsiderationPowers Legislation
  exercisedConsider : Legislation → Prop
  exercisedPass : Legislation → Prop
  exercisedAmend : Legislation → Prop
  exercisedProposeAmendments : Legislation → Prop
  exercisedReject : Legislation → Prop

def Section68PowerExercise.valid
    {Legislation : Type} (e : Section68PowerExercise Legislation) : Prop :=
  ∀ legislation,
    (e.exercisedConsider legislation → e.authority.mayConsider legislation) ∧
    (e.exercisedPass legislation → e.authority.mayPass legislation) ∧
    (e.exercisedAmend legislation → e.authority.mayAmend legislation) ∧
    (e.exercisedProposeAmendments legislation →
      e.authority.mayProposeAmendments legislation) ∧
    (e.exercisedReject legislation → e.authority.mayReject legislation)

theorem section68_1_a_nonexercise_is_not_a_breach
    {Legislation : Type}
    (p : Section68UniversalConsiderationPowers Legislation)
    (h : p.compliant) :
    ∃ e : Section68PowerExercise Legislation,
      e.authority = p ∧ e.valid ∧
      (∀ legislation, ¬ e.exercisedConsider legislation) ∧
      (∀ legislation, ¬ e.exercisedPass legislation) ∧
      (∀ legislation, ¬ e.exercisedAmend legislation) ∧
      (∀ legislation, ¬ e.exercisedProposeAmendments legislation) ∧
      (∀ legislation, ¬ e.exercisedReject legislation) := by
  refine ⟨
    { authority := p
      exercisedConsider := fun _ => False
      exercisedPass := fun _ => False
      exercisedAmend := fun _ => False
      exercisedProposeAmendments := fun _ => False
      exercisedReject := fun _ => False },
    rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro legislation
    exact ⟨
      (fun hExercise => False.elim hExercise),
      (fun hExercise => False.elim hExercise),
      (fun hExercise => False.elim hExercise),
      (fun hExercise => False.elim hExercise),
      (fun hExercise => False.elim hExercise)⟩
  · intro legislation hNone
    exact hNone
  · intro legislation hNone
    exact hNone
  · intro legislation hNone
    exact hNone
  · intro legislation hNone
    exact hNone
  · intro legislation hNone
    exact hNone

/-- Section 69: summons, reports, compulsion and receipt of submissions are
distinct powers. Compulsion must rest on national legislation or Council
rules and orders; the model preserves this alternative legal basis. -/
structure Section69EvidenceAndInformation where
  councilOrCommitteeMaySummonPersonForEvidenceOnOathOrAffirmation : Prop
  councilOrCommitteeMaySummonPersonToProduceDocuments : Prop
  mayRequireReportFromAnyPersonOrInstitution : Prop
  compulsionAuthorisedByNationalLegislationOrCouncilRules : Prop
  mayReceiveInterestedPersonsOrInstitutionsSubmissions : Prop

def Section69EvidenceAndInformation.valid
    (e : Section69EvidenceAndInformation) : Prop :=
  e.councilOrCommitteeMaySummonPersonForEvidenceOnOathOrAffirmation ∧
  e.councilOrCommitteeMaySummonPersonToProduceDocuments ∧
  e.mayRequireReportFromAnyPersonOrInstitution ∧
  e.compulsionAuthorisedByNationalLegislationOrCouncilRules ∧
  e.mayReceiveInterestedPersonsOrInstitutionsSubmissions

theorem section69_1_evidence_and_information_powers
    (e : Section69EvidenceAndInformation) (h : e.valid) :
    e.councilOrCommitteeMaySummonPersonForEvidenceOnOathOrAffirmation ∧
    e.councilOrCommitteeMaySummonPersonToProduceDocuments ∧
    e.mayRequireReportFromAnyPersonOrInstitution ∧
    e.compulsionAuthorisedByNationalLegislationOrCouncilRules ∧
    e.mayReceiveInterestedPersonsOrInstitutionsSubmissions :=
  h

/-- Section 69(1)(a), (b) and (d): powers are indexed over open
domains of persons, institutions and interested submitters. The three
forms of submission remain distinct. -/
inductive Section69SubmissionKind where
  | petition
  | representation
  | submission
  deriving DecidableEq

structure Section69UniversalEvidencePowers (Target : Type) where
  isPerson : Target → Prop
  isInstitution : Target → Prop
  isInterestedPerson : Target → Prop
  isInterestedInstitution : Target → Prop
  maySummonForEvidenceOnOathOrAffirmation : Target → Prop
  maySummonToProduceDocuments : Target → Prop
  mayRequireReport : Target → Prop
  mayReceive : Target → Section69SubmissionKind → Prop

def Section69UniversalEvidencePowers.compliant
    {Target : Type} (e : Section69UniversalEvidencePowers Target) : Prop :=
  (∀ target, e.isPerson target →
    e.maySummonForEvidenceOnOathOrAffirmation target ∧
      e.maySummonToProduceDocuments target) ∧
  (∀ target, (e.isPerson target ∨ e.isInstitution target) →
    e.mayRequireReport target) ∧
  (∀ target kind, (e.isInterestedPerson target ∨ e.isInterestedInstitution target) →
    e.mayReceive target kind)

theorem section69_1_a_every_person_is_within_summons_authority
    {Target : Type} (e : Section69UniversalEvidencePowers Target)
    (h : e.compliant) (target : Target) (hPerson : e.isPerson target) :
    e.maySummonForEvidenceOnOathOrAffirmation target ∧
      e.maySummonToProduceDocuments target :=
  h.1 target hPerson

theorem section69_1_b_every_person_or_institution_is_within_report_authority
    {Target : Type} (e : Section69UniversalEvidencePowers Target)
    (h : e.compliant) (target : Target)
    (hTarget : e.isPerson target ∨ e.isInstitution target) :
    e.mayRequireReport target :=
  h.2.1 target hTarget

theorem section69_1_d_every_interested_person_or_institution_is_within_receipt_authority
    {Target : Type} (e : Section69UniversalEvidencePowers Target)
    (h : e.compliant) (target : Target) (kind : Section69SubmissionKind)
    (hInterested : e.isInterestedPerson target ∨ e.isInterestedInstitution target) :
    e.mayReceive target kind :=
  h.2.2 target kind hInterested

/-- Positive witness for the three section 69(1) authority families:
summons, reports and receipt of all three submission kinds. -/
def section69_1_all_evidence_powers_witness :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => True
  isInstitution := fun _ => True
  isInterestedPerson := fun _ => True
  isInterestedInstitution := fun _ => True
  maySummonForEvidenceOnOathOrAffirmation := fun _ => True
  maySummonToProduceDocuments := fun _ => True
  mayRequireReport := fun _ => True
  mayReceive := fun _ _ => True

theorem section69_1_all_evidence_powers_witness_is_compliant :
    section69_1_all_evidence_powers_witness.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_all_evidence_powers_witness]

/-- Countermodel: the oath/affirmation evidence summons route cannot be
omitted for a person. -/
def section69_1_a_no_evidence_summons_countermodel :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => True
  isInstitution := fun _ => False
  isInterestedPerson := fun _ => False
  isInterestedInstitution := fun _ => False
  maySummonForEvidenceOnOathOrAffirmation := fun _ => False
  maySummonToProduceDocuments := fun _ => True
  mayRequireReport := fun _ => True
  mayReceive := fun _ _ => True

theorem section69_1_a_evidence_summons_is_required :
    ¬ section69_1_a_no_evidence_summons_countermodel.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_a_no_evidence_summons_countermodel]

/-- Countermodel: the document-production summons route cannot be
omitted for a person. -/
def section69_1_a_no_document_summons_countermodel :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => True
  isInstitution := fun _ => False
  isInterestedPerson := fun _ => False
  isInterestedInstitution := fun _ => False
  maySummonForEvidenceOnOathOrAffirmation := fun _ => True
  maySummonToProduceDocuments := fun _ => False
  mayRequireReport := fun _ => True
  mayReceive := fun _ _ => True

theorem section69_1_a_document_summons_is_required :
    ¬ section69_1_a_no_document_summons_countermodel.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_a_no_document_summons_countermodel]

/-- Countermodel: a person remains within the report-requirement class. -/
def section69_1_b_no_person_report_countermodel :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => True
  isInstitution := fun _ => False
  isInterestedPerson := fun _ => False
  isInterestedInstitution := fun _ => False
  maySummonForEvidenceOnOathOrAffirmation := fun _ => True
  maySummonToProduceDocuments := fun _ => True
  mayRequireReport := fun _ => False
  mayReceive := fun _ _ => True

theorem section69_1_b_person_report_authority_is_required :
    ¬ section69_1_b_no_person_report_countermodel.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_b_no_person_report_countermodel]

/-- Countermodel: an institution remains within the report-requirement class. -/
def section69_1_b_no_institution_report_countermodel :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => False
  isInstitution := fun _ => True
  isInterestedPerson := fun _ => False
  isInterestedInstitution := fun _ => False
  maySummonForEvidenceOnOathOrAffirmation := fun _ => True
  maySummonToProduceDocuments := fun _ => True
  mayRequireReport := fun _ => False
  mayReceive := fun _ _ => True

theorem section69_1_b_institution_report_authority_is_required :
    ¬ section69_1_b_no_institution_report_countermodel.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_b_no_institution_report_countermodel]

/-- Countermodels keep petitions, representations and submissions distinct. -/
def section69_1_d_no_petition_countermodel :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => False
  isInstitution := fun _ => False
  isInterestedPerson := fun _ => True
  isInterestedInstitution := fun _ => True
  maySummonForEvidenceOnOathOrAffirmation := fun _ => True
  maySummonToProduceDocuments := fun _ => True
  mayRequireReport := fun _ => True
  mayReceive := fun _ kind => kind ≠ .petition

theorem section69_1_d_petition_receipt_is_required :
    ¬ section69_1_d_no_petition_countermodel.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_d_no_petition_countermodel]

def section69_1_d_no_representation_countermodel :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => False
  isInstitution := fun _ => False
  isInterestedPerson := fun _ => True
  isInterestedInstitution := fun _ => True
  maySummonForEvidenceOnOathOrAffirmation := fun _ => True
  maySummonToProduceDocuments := fun _ => True
  mayRequireReport := fun _ => True
  mayReceive := fun _ kind => kind ≠ .representation

theorem section69_1_d_representation_receipt_is_required :
    ¬ section69_1_d_no_representation_countermodel.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_d_no_representation_countermodel]

def section69_1_d_no_submission_countermodel :
    Section69UniversalEvidencePowers Unit where
  isPerson := fun _ => False
  isInstitution := fun _ => False
  isInterestedPerson := fun _ => True
  isInterestedInstitution := fun _ => True
  maySummonForEvidenceOnOathOrAffirmation := fun _ => True
  maySummonToProduceDocuments := fun _ => True
  mayRequireReport := fun _ => True
  mayReceive := fun _ kind => kind ≠ .submission

theorem section69_1_d_submission_receipt_is_required :
    ¬ section69_1_d_no_submission_countermodel.compliant := by
  simp [Section69UniversalEvidencePowers.compliant,
    section69_1_d_no_submission_countermodel]

/-- "May" in section 69(1) confers powers, not a duty to summon, require
reports or receive a submission on every occasion. -/
structure Section69PowerExercise (Target : Type) where
  authority : Section69UniversalEvidencePowers Target
  summonsForEvidenceIssued : Target → Prop
  summonsForDocumentsIssued : Target → Prop
  reportRequired : Target → Prop
  submissionReceived : Target → Section69SubmissionKind → Prop

def Section69PowerExercise.valid
    {Target : Type} (e : Section69PowerExercise Target) : Prop :=
  (∀ target, e.summonsForEvidenceIssued target →
    e.authority.maySummonForEvidenceOnOathOrAffirmation target) ∧
  (∀ target, e.summonsForDocumentsIssued target →
    e.authority.maySummonToProduceDocuments target) ∧
  (∀ target, e.reportRequired target → e.authority.mayRequireReport target) ∧
  (∀ target kind, e.submissionReceived target kind →
    e.authority.mayReceive target kind)

theorem section69_1_permissive_powers_need_not_be_exercised :
    ∃ e : Section69PowerExercise Unit,
      e.authority.compliant ∧ e.valid ∧
      (∀ target, ¬ e.summonsForEvidenceIssued target) ∧
      (∀ target, ¬ e.summonsForDocumentsIssued target) ∧
      (∀ target, ¬ e.reportRequired target) ∧
      (∀ target kind, ¬ e.submissionReceived target kind) := by
  let authority : Section69UniversalEvidencePowers Unit :=
    { isPerson := fun _ => False
      isInstitution := fun _ => False
      isInterestedPerson := fun _ => False
      isInterestedInstitution := fun _ => False
      maySummonForEvidenceOnOathOrAffirmation := fun _ => False
      maySummonToProduceDocuments := fun _ => False
      mayRequireReport := fun _ => False
      mayReceive := fun _ _ => False }
  refine ⟨
    { authority := authority
      summonsForEvidenceIssued := fun _ => False
      summonsForDocumentsIssued := fun _ => False
      reportRequired := fun _ => False
      submissionReceived := fun _ _ => False },
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · constructor
    · intro target hPerson
      exact False.elim hPerson
    · constructor
      · intro target hTarget
        rcases hTarget with hPerson | hInstitution
        · exact False.elim hPerson
        · exact False.elim hInstitution
      · intro target kind hInterested
        rcases hInterested with hPerson | hInstitution
        · exact False.elim hPerson
        · exact False.elim hInstitution
  · constructor
    · intro target hIssued
      exact hIssued
    · constructor
      · intro target hIssued
        exact hIssued
      · constructor
        · intro target hRequired
          exact hRequired
        · intro target kind hReceived
          exact hReceived
  · intro target hIssued
    exact hIssued
  · intro target hIssued
    exact hIssued
  · intro target hRequired
    exact hRequired
  · intro target kind hReceived
    exact hReceived

/-- Section 69(1)(c): every actual exercise of compulsion must target
a person or institution, enforce a summons or report requirement under
paragraph (a) or (b), and rest on national legislation or Council rules
and orders. The Constitution does not itself dispense with that basis. -/
structure Section69UniversalCompulsion (Event : Type) where
  compulsionInvoked : Event → Prop
  targetIsPersonOrInstitution : Event → Prop
  enforcesSummonsOrReportRequirement : Event → Prop
  authorisedByNationalLegislation : Event → Prop
  authorisedByCouncilRulesAndOrders : Event → Prop

def Section69UniversalCompulsion.compliant
    {Event : Type} (c : Section69UniversalCompulsion Event) : Prop :=
  ∀ event, c.compulsionInvoked event →
    c.targetIsPersonOrInstitution event ∧
    c.enforcesSummonsOrReportRequirement event ∧
    (c.authorisedByNationalLegislation event ∨
      c.authorisedByCouncilRulesAndOrders event)

theorem section69_1_c_every_compulsion_has_target_prior_requirement_and_legal_basis
    {Event : Type} (c : Section69UniversalCompulsion Event)
    (h : c.compliant) (event : Event)
    (hinvoked : c.compulsionInvoked event) :
    c.targetIsPersonOrInstitution event ∧
      c.enforcesSummonsOrReportRequirement event ∧
      (c.authorisedByNationalLegislation event ∨
        c.authorisedByCouncilRulesAndOrders event) :=
  h event hinvoked

/-- Positive witness: a person is compelled to comply with an existing
summons under an express national-legislation basis. -/
def section69_1_c_lawful_compulsion_witness :
    Section69UniversalCompulsion Unit where
  compulsionInvoked := fun _ => True
  targetIsPersonOrInstitution := fun _ => True
  enforcesSummonsOrReportRequirement := fun _ => True
  authorisedByNationalLegislation := fun _ => True
  authorisedByCouncilRulesAndOrders := fun _ => False

theorem section69_1_c_lawful_compulsion_witness_is_compliant :
    section69_1_c_lawful_compulsion_witness.compliant := by
  intro event hInvoked
  exact ⟨True.intro, True.intro, Or.inl True.intro⟩

def section69_1_c_compulsion_without_legal_basis_countermodel :
    Section69UniversalCompulsion Unit where
  compulsionInvoked := fun _ => True
  targetIsPersonOrInstitution := fun _ => True
  enforcesSummonsOrReportRequirement := fun _ => True
  authorisedByNationalLegislation := fun _ => False
  authorisedByCouncilRulesAndOrders := fun _ => False

theorem section69_1_c_compulsion_without_legal_basis_is_noncompliant :
    ¬ section69_1_c_compulsion_without_legal_basis_countermodel.compliant := by
  intro h
  have hEvent := h () True.intro
  exact hEvent.2.2.elim (fun hNational => hNational) (fun hRules => hRules)

def section69_1_c_compulsion_without_prior_requirement_countermodel :
    Section69UniversalCompulsion Unit where
  compulsionInvoked := fun _ => True
  targetIsPersonOrInstitution := fun _ => True
  enforcesSummonsOrReportRequirement := fun _ => False
  authorisedByNationalLegislation := fun _ => True
  authorisedByCouncilRulesAndOrders := fun _ => False

theorem section69_1_c_compulsion_without_prior_requirement_is_noncompliant :
    ¬ section69_1_c_compulsion_without_prior_requirement_countermodel.compliant := by
  intro h
  have hEvent := h () True.intro
  exact hEvent.2.1

def section69_1_c_no_compulsion_exercised_countermodel :
    Section69UniversalCompulsion Unit where
  compulsionInvoked := fun _ => False
  targetIsPersonOrInstitution := fun _ => False
  enforcesSummonsOrReportRequirement := fun _ => False
  authorisedByNationalLegislation := fun _ => False
  authorisedByCouncilRulesAndOrders := fun _ => False

theorem section69_1_c_non_exercise_of_compulsion_is_compliant :
    section69_1_c_no_compulsion_exercised_countermodel.compliant := by
  intro event hInvoked
  exact False.elim hInvoked

/-- Section 70: the Council controls its internal procedure and makes rules
with specified democratic values; its rules must provide for committees,
all-province participation, and minority-party participation on section 75
decisions. -/
structure Section70CouncilRulesAndProcedure where
  councilControlsInternalArrangementsProceedingsAndProcedures : Prop
  councilMayMakeRulesAndOrdersForItsBusiness : Prop
  rulesHaveRegardToRepresentativeAndParticipatoryDemocracy : Prop
  rulesHaveRegardToAccountabilityTransparencyAndPublicInvolvement : Prop
  rulesProvideForCommitteeEstablishmentCompositionPowersFunctionsProceduresAndDuration : Prop
  rulesProvideForParticipationOfAllProvincesConsistentWithDemocracy : Prop
  rulesProvideForMinorityPartyParticipationOnSection75Matters : Prop

def Section70CouncilRulesAndProcedure.valid
    (r : Section70CouncilRulesAndProcedure) : Prop :=
  r.councilControlsInternalArrangementsProceedingsAndProcedures ∧
  r.councilMayMakeRulesAndOrdersForItsBusiness ∧
  r.rulesHaveRegardToRepresentativeAndParticipatoryDemocracy ∧
  r.rulesHaveRegardToAccountabilityTransparencyAndPublicInvolvement ∧
  r.rulesProvideForCommitteeEstablishmentCompositionPowersFunctionsProceduresAndDuration ∧
  r.rulesProvideForParticipationOfAllProvincesConsistentWithDemocracy ∧
  r.rulesProvideForMinorityPartyParticipationOnSection75Matters

theorem section70_1_council_controls_internal_procedure
    (r : Section70CouncilRulesAndProcedure) (h : r.valid) :
    r.councilControlsInternalArrangementsProceedingsAndProcedures ∧
    r.councilMayMakeRulesAndOrdersForItsBusiness :=
  ⟨h.1, h.2.1⟩

theorem section70_2_rules_provide_for_committees_provinces_and_minority_parties
    (r : Section70CouncilRulesAndProcedure) (h : r.valid) :
    r.rulesProvideForCommitteeEstablishmentCompositionPowersFunctionsProceduresAndDuration ∧
    r.rulesProvideForParticipationOfAllProvincesConsistentWithDemocracy ∧
    r.rulesProvideForMinorityPartyParticipationOnSection75Matters :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩

/-- Section 70(2)(a): rules must provide for each of the six
separately enumerated dimensions of every Council committee. -/
structure Section70UniversalCommitteeRules (Committee : Type) where
  isCouncilCommittee : Committee → Prop
  providesEstablishment : Committee → Prop
  providesComposition : Committee → Prop
  providesPowers : Committee → Prop
  providesFunctions : Committee → Prop
  providesProcedures : Committee → Prop
  providesDuration : Committee → Prop

def Section70UniversalCommitteeRules.compliant
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee) : Prop :=
  ∀ committee, r.isCouncilCommittee committee →
    r.providesEstablishment committee ∧
    r.providesComposition committee ∧
    r.providesPowers committee ∧
    r.providesFunctions committee ∧
    r.providesProcedures committee ∧
    r.providesDuration committee

theorem section70_2_a_every_committee_has_all_six_rule_dimensions
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee)
    (h : r.compliant) (committee : Committee)
    (hc : r.isCouncilCommittee committee) :
    r.providesEstablishment committee ∧
    r.providesComposition committee ∧
    r.providesPowers committee ∧
    r.providesFunctions committee ∧
    r.providesProcedures committee ∧
    r.providesDuration committee :=
  h committee hc

/-- Positive model: every member of the example committee domain is
treated as a Council committee and all six required rule dimensions exist. -/
def section70_2_a_all_six_committee_rule_dimensions_witness :
    Section70UniversalCommitteeRules Unit where
  isCouncilCommittee := fun _ => True
  providesEstablishment := fun _ => True
  providesComposition := fun _ => True
  providesPowers := fun _ => True
  providesFunctions := fun _ => True
  providesProcedures := fun _ => True
  providesDuration := fun _ => True

theorem section70_2_a_all_six_committee_rule_dimensions_witness_is_compliant :
    section70_2_a_all_six_committee_rule_dimensions_witness.compliant := by
  intro committee hCommittee
  exact ⟨True.intro, True.intro, True.intro, True.intro, True.intro, True.intro⟩

/-- Any Council committee lacking a rule on establishment violates the
universal six-dimension requirement. -/
theorem section70_2_a_omitting_establishment_is_noncompliant
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee)
    (committee : Committee) (hc : r.isCouncilCommittee committee)
    (hMissing : ¬ r.providesEstablishment committee) :
    ¬ r.compliant := by
  intro h
  rcases h committee hc with ⟨hEstablishment, hComposition, hPowers,
    hFunctions, hProcedures, hDuration⟩
  exact hMissing hEstablishment

/-- Any Council committee lacking a rule on composition violates the
universal six-dimension requirement. -/
theorem section70_2_a_omitting_composition_is_noncompliant
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee)
    (committee : Committee) (hc : r.isCouncilCommittee committee)
    (hMissing : ¬ r.providesComposition committee) :
    ¬ r.compliant := by
  intro h
  rcases h committee hc with ⟨hEstablishment, hComposition, hPowers,
    hFunctions, hProcedures, hDuration⟩
  exact hMissing hComposition

/-- Any Council committee lacking a rule on powers violates the
universal six-dimension requirement. -/
theorem section70_2_a_omitting_powers_is_noncompliant
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee)
    (committee : Committee) (hc : r.isCouncilCommittee committee)
    (hMissing : ¬ r.providesPowers committee) :
    ¬ r.compliant := by
  intro h
  rcases h committee hc with ⟨hEstablishment, hComposition, hPowers,
    hFunctions, hProcedures, hDuration⟩
  exact hMissing hPowers

/-- Any Council committee lacking a rule on functions violates the
universal six-dimension requirement. -/
theorem section70_2_a_omitting_functions_is_noncompliant
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee)
    (committee : Committee) (hc : r.isCouncilCommittee committee)
    (hMissing : ¬ r.providesFunctions committee) :
    ¬ r.compliant := by
  intro h
  rcases h committee hc with ⟨hEstablishment, hComposition, hPowers,
    hFunctions, hProcedures, hDuration⟩
  exact hMissing hFunctions

/-- Any Council committee lacking a rule on procedures violates the
universal six-dimension requirement. -/
theorem section70_2_a_omitting_procedures_is_noncompliant
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee)
    (committee : Committee) (hc : r.isCouncilCommittee committee)
    (hMissing : ¬ r.providesProcedures committee) :
    ¬ r.compliant := by
  intro h
  rcases h committee hc with ⟨hEstablishment, hComposition, hPowers,
    hFunctions, hProcedures, hDuration⟩
  exact hMissing hProcedures

/-- Any Council committee lacking a rule on duration violates the
universal six-dimension requirement. -/
theorem section70_2_a_omitting_duration_is_noncompliant
    {Committee : Type} (r : Section70UniversalCommitteeRules Committee)
    (committee : Committee) (hc : r.isCouncilCommittee committee)
    (hMissing : ¬ r.providesDuration committee) :
    ¬ r.compliant := by
  intro h
  rcases h committee hc with ⟨hEstablishment, hComposition, hPowers,
    hFunctions, hProcedures, hDuration⟩
  exact hMissing hDuration

/-- Section 70(2)(b): each province is represented in Council
proceedings, with the express democratic-consistency qualification. -/
structure Section70UniversalProvinceParticipation (Province : Type) where
  isProvince : Province → Prop
  participatesInCouncilProceedings : Province → Prop
  participationConsistentWithDemocracy : Province → Prop

def Section70UniversalProvinceParticipation.compliant
    {Province : Type}
    (p : Section70UniversalProvinceParticipation Province) : Prop :=
  ∀ province, p.isProvince province →
    p.participatesInCouncilProceedings province ∧
    p.participationConsistentWithDemocracy province

theorem section70_2_b_every_province_participates_consistently_with_democracy
    {Province : Type}
    (p : Section70UniversalProvinceParticipation Province)
    (h : p.compliant) (province : Province)
    (hp : p.isProvince province) :
    p.participatesInCouncilProceedings province ∧
      p.participationConsistentWithDemocracy province :=
  h province hp

/-- Positive model: the example province participates in Council
proceedings consistently with democracy. -/
def section70_2_b_province_participation_witness :
    Section70UniversalProvinceParticipation Unit where
  isProvince := fun _ => True
  participatesInCouncilProceedings := fun _ => True
  participationConsistentWithDemocracy := fun _ => True

theorem section70_2_b_province_participation_witness_is_compliant :
    section70_2_b_province_participation_witness.compliant := by
  intro province hProvince
  exact ⟨True.intro, True.intro⟩

/-- A province omitted from Council proceedings violates section 70(2)(b). -/
theorem section70_2_b_omitting_province_participation_is_noncompliant
    {Province : Type} (p : Section70UniversalProvinceParticipation Province)
    (province : Province) (hp : p.isProvince province)
    (hMissing : ¬ p.participatesInCouncilProceedings province) :
    ¬ p.compliant := by
  intro h
  exact hMissing (h province hp).1

/-- A province's participation that is not democratically consistent
violates the qualification in section 70(2)(b). -/
theorem section70_2_b_omitting_democratic_consistency_is_noncompliant
    {Province : Type} (p : Section70UniversalProvinceParticipation Province)
    (province : Province) (hp : p.isProvince province)
    (hMissing : ¬ p.participationConsistentWithDemocracy province) :
    ¬ p.compliant := by
  intro h
  exact hMissing (h province hp).2

/-- Section 70(2)(c): a minority party represented in the Council must
participate in both Council and committee proceedings whenever the matter
is to be decided under section 75; democratic consistency qualifies both. -/
structure Section70UniversalMinorityParticipation (Party Matter : Type) where
  isRepresentedMinorityParty : Party → Prop
  isSection75Matter : Matter → Prop
  participatesInCouncilProceedings : Party → Matter → Prop
  participatesInCommitteeProceedings : Party → Matter → Prop
  councilParticipationConsistentWithDemocracy : Party → Matter → Prop
  committeeParticipationConsistentWithDemocracy : Party → Matter → Prop

def Section70UniversalMinorityParticipation.compliant
    {Party Matter : Type}
    (p : Section70UniversalMinorityParticipation Party Matter) : Prop :=
  ∀ party matter,
    p.isRepresentedMinorityParty party →
    p.isSection75Matter matter →
      p.participatesInCouncilProceedings party matter ∧
      p.participatesInCommitteeProceedings party matter ∧
      p.councilParticipationConsistentWithDemocracy party matter ∧
      p.committeeParticipationConsistentWithDemocracy party matter

theorem section70_2_c_every_represented_minority_party_participates_on_section75_matters
    {Party Matter : Type}
    (p : Section70UniversalMinorityParticipation Party Matter)
    (h : p.compliant) (party : Party) (matter : Matter)
    (hp : p.isRepresentedMinorityParty party)
    (hm : p.isSection75Matter matter) :
    p.participatesInCouncilProceedings party matter ∧
      p.participatesInCommitteeProceedings party matter ∧
      p.councilParticipationConsistentWithDemocracy party matter ∧
      p.committeeParticipationConsistentWithDemocracy party matter :=
  h party matter hp hm

/-- Positive model: the example represented minority party participates
in Council and committee proceedings on a section 75 matter, consistently
with democracy in both venues. -/
def section70_2_c_minority_party_participation_witness :
    Section70UniversalMinorityParticipation Unit Unit where
  isRepresentedMinorityParty := fun _ => True
  isSection75Matter := fun _ => True
  participatesInCouncilProceedings := fun _ _ => True
  participatesInCommitteeProceedings := fun _ _ => True
  councilParticipationConsistentWithDemocracy := fun _ _ => True
  committeeParticipationConsistentWithDemocracy := fun _ _ => True

theorem section70_2_c_minority_party_participation_witness_is_compliant :
    section70_2_c_minority_party_participation_witness.compliant := by
  intro party matter hParty hMatter
  exact ⟨True.intro, True.intro, True.intro, True.intro⟩

/-- Omission from Council proceedings violates the section 75 minority-party
participation guarantee. -/
theorem section70_2_c_omitting_council_participation_is_noncompliant
    {Party Matter : Type}
    (p : Section70UniversalMinorityParticipation Party Matter)
    (party : Party) (matter : Matter)
    (hp : p.isRepresentedMinorityParty party)
    (hm : p.isSection75Matter matter)
    (hMissing : ¬ p.participatesInCouncilProceedings party matter) :
    ¬ p.compliant := by
  intro h
  rcases h party matter hp hm with ⟨hCouncil, hCommittee, hCouncilDemocracy,
    hCommitteeDemocracy⟩
  exact hMissing hCouncil

/-- Omission from committee proceedings violates the section 75 minority-party
participation guarantee. -/
theorem section70_2_c_omitting_committee_participation_is_noncompliant
    {Party Matter : Type}
    (p : Section70UniversalMinorityParticipation Party Matter)
    (party : Party) (matter : Matter)
    (hp : p.isRepresentedMinorityParty party)
    (hm : p.isSection75Matter matter)
    (hMissing : ¬ p.participatesInCommitteeProceedings party matter) :
    ¬ p.compliant := by
  intro h
  rcases h party matter hp hm with ⟨hCouncil, hCommittee, hCouncilDemocracy,
    hCommitteeDemocracy⟩
  exact hMissing hCommittee

/-- Council participation inconsistent with democracy violates the
section 75 minority-party participation guarantee. -/
theorem section70_2_c_omitting_council_democratic_consistency_is_noncompliant
    {Party Matter : Type}
    (p : Section70UniversalMinorityParticipation Party Matter)
    (party : Party) (matter : Matter)
    (hp : p.isRepresentedMinorityParty party)
    (hm : p.isSection75Matter matter)
    (hMissing : ¬ p.councilParticipationConsistentWithDemocracy party matter) :
    ¬ p.compliant := by
  intro h
  rcases h party matter hp hm with ⟨hCouncil, hCommittee, hCouncilDemocracy,
    hCommitteeDemocracy⟩
  exact hMissing hCouncilDemocracy

/-- Committee participation inconsistent with democracy violates the
section 75 minority-party participation guarantee. -/
theorem section70_2_c_omitting_committee_democratic_consistency_is_noncompliant
    {Party Matter : Type}
    (p : Section70UniversalMinorityParticipation Party Matter)
    (party : Party) (matter : Matter)
    (hp : p.isRepresentedMinorityParty party)
    (hm : p.isSection75Matter matter)
    (hMissing : ¬ p.committeeParticipationConsistentWithDemocracy party matter) :
    ¬ p.compliant := by
  intro h
  rcases h party matter hp hm with ⟨hCouncil, hCommittee, hCouncilDemocracy,
    hCommitteeDemocracy⟩
  exact hMissing hCommitteeDemocracy

/-- Section 70(1)(b) is permissive as to making rules; the due-regard
considerations are separate mandatory features of any rules made. -/
structure Section70RuleMakingAuthority where
  mayMakeRulesAndOrdersForBusiness : Prop
  rulesActuallyMade : Prop
  regardRepresentativeDemocracy : Prop
  regardParticipatoryDemocracy : Prop
  regardAccountability : Prop
  regardTransparency : Prop
  regardPublicInvolvement : Prop

def Section70RuleMakingAuthority.compliant
    (r : Section70RuleMakingAuthority) : Prop :=
  r.mayMakeRulesAndOrdersForBusiness ∧
  (r.rulesActuallyMade →
    r.regardRepresentativeDemocracy ∧
    r.regardParticipatoryDemocracy ∧
    r.regardAccountability ∧
    r.regardTransparency ∧
    r.regardPublicInvolvement)

theorem section70_1_b_any_rules_made_must_have_all_five_due_regards
    (r : Section70RuleMakingAuthority) (h : r.compliant)
    (hMade : r.rulesActuallyMade) :
    r.regardRepresentativeDemocracy ∧
      r.regardParticipatoryDemocracy ∧
      r.regardAccountability ∧
      r.regardTransparency ∧
      r.regardPublicInvolvement :=
  h.2 hMade

/-- Positive witness: the Council makes business rules while giving
separate due regard to all five constitutional considerations. -/
def section70_1_b_all_five_due_regards_witness :
    Section70RuleMakingAuthority where
  mayMakeRulesAndOrdersForBusiness := True
  rulesActuallyMade := True
  regardRepresentativeDemocracy := True
  regardParticipatoryDemocracy := True
  regardAccountability := True
  regardTransparency := True
  regardPublicInvolvement := True

theorem section70_1_b_all_five_due_regards_witness_is_compliant :
    section70_1_b_all_five_due_regards_witness.compliant := by
  exact ⟨True.intro, fun _ =>
    ⟨True.intro, True.intro, True.intro, True.intro, True.intro⟩⟩

/-- The rule-making power is permissive: the Council may make no rules. -/
def section70_1_b_no_rules_witness :
    Section70RuleMakingAuthority where
  mayMakeRulesAndOrdersForBusiness := True
  rulesActuallyMade := False
  regardRepresentativeDemocracy := False
  regardParticipatoryDemocracy := False
  regardAccountability := False
  regardTransparency := False
  regardPublicInvolvement := False

theorem section70_1_b_rulemaking_need_not_be_exercised :
    section70_1_b_no_rules_witness.compliant ∧
    ¬ section70_1_b_no_rules_witness.rulesActuallyMade := by
  exact ⟨⟨True.intro, fun h => False.elim h⟩, fun h => h⟩

/-- Omitting representative-democracy regard from rules actually made
violates the conditional constitutional constraint. -/
theorem section70_1_b_omitting_representative_democracy_is_noncompliant :
    ¬ ({ mayMakeRulesAndOrdersForBusiness := True
         rulesActuallyMade := True
         regardRepresentativeDemocracy := False
         regardParticipatoryDemocracy := True
         regardAccountability := True
         regardTransparency := True
         regardPublicInvolvement := True } : Section70RuleMakingAuthority).compliant := by
  intro h
  exact h.2 True.intro |>.1.elim

/-- Omitting participatory-democracy regard from rules actually made
violates the conditional constitutional constraint. -/
theorem section70_1_b_omitting_participatory_democracy_is_noncompliant :
    ¬ ({ mayMakeRulesAndOrdersForBusiness := True
         rulesActuallyMade := True
         regardRepresentativeDemocracy := True
         regardParticipatoryDemocracy := False
         regardAccountability := True
         regardTransparency := True
         regardPublicInvolvement := True } : Section70RuleMakingAuthority).compliant := by
  intro h
  exact h.2 True.intro |>.2.1.elim

/-- Omitting accountability regard from rules actually made violates
the conditional constitutional constraint. -/
theorem section70_1_b_omitting_accountability_is_noncompliant :
    ¬ ({ mayMakeRulesAndOrdersForBusiness := True
         rulesActuallyMade := True
         regardRepresentativeDemocracy := True
         regardParticipatoryDemocracy := True
         regardAccountability := False
         regardTransparency := True
         regardPublicInvolvement := True } : Section70RuleMakingAuthority).compliant := by
  intro h
  exact h.2 True.intro |>.2.2.1.elim

/-- Omitting transparency regard from rules actually made violates
the conditional constitutional constraint. -/
theorem section70_1_b_omitting_transparency_is_noncompliant :
    ¬ ({ mayMakeRulesAndOrdersForBusiness := True
         rulesActuallyMade := True
         regardRepresentativeDemocracy := True
         regardParticipatoryDemocracy := True
         regardAccountability := True
         regardTransparency := False
         regardPublicInvolvement := True } : Section70RuleMakingAuthority).compliant := by
  intro h
  exact h.2 True.intro |>.2.2.2.1.elim

/-- Omitting public-involvement regard from rules actually made violates
the conditional constitutional constraint. -/
theorem section70_1_b_omitting_public_involvement_is_noncompliant :
    ¬ ({ mayMakeRulesAndOrdersForBusiness := True
         rulesActuallyMade := True
         regardRepresentativeDemocracy := True
         regardParticipatoryDemocracy := True
         regardAccountability := True
         regardTransparency := True
         regardPublicInvolvement := False } : Section70RuleMakingAuthority).compliant := by
  intro h
  exact h.2 True.intro |>.2.2.2.2.elim

/-- Section 70(1)(a): authority to determine and control each of
internal arrangements, proceedings and procedures is represented
separately from its actual exercise. -/
structure Section70InternalControlAuthority where
  mayDetermineInternalArrangements : Prop
  mayControlInternalArrangements : Prop
  mayDetermineProceedings : Prop
  mayControlProceedings : Prop
  mayDetermineProcedures : Prop
  mayControlProcedures : Prop

def Section70InternalControlAuthority.compliant
    (a : Section70InternalControlAuthority) : Prop :=
  a.mayDetermineInternalArrangements ∧
  a.mayControlInternalArrangements ∧
  a.mayDetermineProceedings ∧
  a.mayControlProceedings ∧
  a.mayDetermineProcedures ∧
  a.mayControlProcedures

structure Section70InternalControlExercise where
  authority : Section70InternalControlAuthority
  determinesInternalArrangements : Prop
  controlsInternalArrangements : Prop
  determinesProceedings : Prop
  controlsProceedings : Prop
  determinesProcedures : Prop
  controlsProcedures : Prop

def Section70InternalControlExercise.valid
    (e : Section70InternalControlExercise) : Prop :=
  (e.determinesInternalArrangements →
    e.authority.mayDetermineInternalArrangements) ∧
  (e.controlsInternalArrangements →
    e.authority.mayControlInternalArrangements) ∧
  (e.determinesProceedings → e.authority.mayDetermineProceedings) ∧
  (e.controlsProceedings → e.authority.mayControlProceedings) ∧
  (e.determinesProcedures → e.authority.mayDetermineProcedures) ∧
  (e.controlsProcedures → e.authority.mayControlProcedures)

/-- Positive exercise witness: all six distinct internal-control powers
are exercised, and each is supported by the corresponding authority. -/
def section70_1_a_all_six_internal_control_exercise_witness :
    Section70InternalControlExercise where
  authority := {
    mayDetermineInternalArrangements := True
    mayControlInternalArrangements := True
    mayDetermineProceedings := True
    mayControlProceedings := True
    mayDetermineProcedures := True
    mayControlProcedures := True
  }
  determinesInternalArrangements := True
  controlsInternalArrangements := True
  determinesProceedings := True
  controlsProceedings := True
  determinesProcedures := True
  controlsProcedures := True

theorem section70_1_a_all_six_internal_control_exercise_is_valid :
    section70_1_a_all_six_internal_control_exercise_witness.authority.compliant ∧
    section70_1_a_all_six_internal_control_exercise_witness.valid := by
  constructor
  · exact ⟨True.intro, True.intro, True.intro, True.intro, True.intro, True.intro⟩
  · exact ⟨
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro)⟩


theorem section70_1_a_internal_control_authority_is_not_compulsory_exercise :
    ∃ e : Section70InternalControlExercise,
      e.authority.compliant ∧ e.valid ∧
      ¬ e.determinesInternalArrangements ∧
      ¬ e.controlsInternalArrangements ∧
      ¬ e.determinesProceedings ∧
      ¬ e.controlsProceedings ∧
      ¬ e.determinesProcedures ∧
      ¬ e.controlsProcedures := by
  let authority : Section70InternalControlAuthority :=
    { mayDetermineInternalArrangements := True
      mayControlInternalArrangements := True
      mayDetermineProceedings := True
      mayControlProceedings := True
      mayDetermineProcedures := True
      mayControlProcedures := True }
  refine ⟨
    { authority := authority
      determinesInternalArrangements := False
      controlsInternalArrangements := False
      determinesProceedings := False
      controlsProceedings := False
      determinesProcedures := False
      controlsProcedures := False },
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨True.intro, True.intro, True.intro, True.intro, True.intro, True.intro⟩
  · exact ⟨
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro),
      (fun _ => True.intro)⟩
  · exact False.elim
  · exact False.elim
  · exact False.elim
  · exact False.elim
  · exact False.elim
  · exact False.elim

/-- Section 71: speech and proceeding-related immunity extend to delegates
and the persons identified in sections 66 and 67. Additional privileges
may be prescribed by national legislation; permanent-member remuneration
is a direct charge on the National Revenue Fund. -/
structure Section71CouncilPrivilege where
  protectedActorsIncludeDelegatesAndSections66And67Persons : Prop
  freedomOfSpeechSubjectToCouncilRules : Prop
  noCivilOrCriminalProceedingsForCouncilProceedings : Prop
  noArrestOrImprisonmentForCouncilProceedings : Prop
  noDamagesForCouncilProceedings : Prop
  noLiabilityForMatterRevealedByCouncilProceedings : Prop
  additionalPrivilegesMayBePrescribedByNationalLegislation : Prop
  permanentMemberRemunerationDirectChargeOnNationalRevenueFund : Prop
  protectedMatterIsSaidProducedOrSubmittedToCouncilOrCommittee : Prop
  protectedMatterIncludesAnythingRevealedAsResult : Prop

def Section71CouncilPrivilege.valid (p : Section71CouncilPrivilege) : Prop :=
  p.protectedActorsIncludeDelegatesAndSections66And67Persons ∧
  p.freedomOfSpeechSubjectToCouncilRules ∧
  p.noCivilOrCriminalProceedingsForCouncilProceedings ∧
  p.noArrestOrImprisonmentForCouncilProceedings ∧
  p.noDamagesForCouncilProceedings ∧
  p.noLiabilityForMatterRevealedByCouncilProceedings ∧
  p.additionalPrivilegesMayBePrescribedByNationalLegislation ∧
  p.permanentMemberRemunerationDirectChargeOnNationalRevenueFund ∧
  p.protectedMatterIsSaidProducedOrSubmittedToCouncilOrCommittee ∧
  p.protectedMatterIncludesAnythingRevealedAsResult

theorem section71_1_proceeding_speech_and_immunity_protection
    (p : Section71CouncilPrivilege) (h : p.valid) :
    p.protectedActorsIncludeDelegatesAndSections66And67Persons ∧
    p.freedomOfSpeechSubjectToCouncilRules ∧
    p.noCivilOrCriminalProceedingsForCouncilProceedings ∧
    p.noArrestOrImprisonmentForCouncilProceedings ∧
    p.noDamagesForCouncilProceedings ∧
    p.noLiabilityForMatterRevealedByCouncilProceedings :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩

theorem section71_2_additional_privileges_are_permissive
    (p : Section71CouncilPrivilege) (h : p.valid) :
    p.additionalPrivilegesMayBePrescribedByNationalLegislation :=
  h.2.2.2.2.2.2.1

theorem section71_3_permanent_member_remuneration_is_direct_charge
    (p : Section71CouncilPrivilege) (h : p.valid) :
    p.permanentMemberRemunerationDirectChargeOnNationalRevenueFund :=
  h.2.2.2.2.2.2.2.1

/-- Section 71(2): additional privileges and immunities are
permissive; if prescribed, their source must be national legislation. -/
structure Section71AdditionalPrivileges where
  mayBePrescribedByNationalLegislation : Prop
  actuallyPrescribed : Prop
  prescriptionIsByNationalLegislation : Prop

def Section71AdditionalPrivileges.valid
    (p : Section71AdditionalPrivileges) : Prop :=
  p.mayBePrescribedByNationalLegislation ∧
  (p.actuallyPrescribed → p.prescriptionIsByNationalLegislation)

theorem section71_2_any_additional_privilege_must_be_prescribed_by_national_legislation
    (p : Section71AdditionalPrivileges) (h : p.valid)
    (hPrescribed : p.actuallyPrescribed) :
    p.prescriptionIsByNationalLegislation :=
  h.2 hPrescribed

theorem section71_2_additional_privileges_need_not_be_prescribed :
    ∃ p : Section71AdditionalPrivileges,
      p.valid ∧ ¬ p.actuallyPrescribed := by
  refine ⟨
    { mayBePrescribedByNationalLegislation := True
      actuallyPrescribed := False
      prescriptionIsByNationalLegislation := False },
    ?_, ?_⟩
  · exact ⟨True.intro, fun h => False.elim h⟩
  · exact fun h => h

/-- Section 71(3): every salary, allowance or benefit payable to a
permanent NCOP member is a direct charge against the National Revenue Fund. -/
structure Section71UniversalRemuneration (Member Payment : Type) where
  isPermanentMember : Member → Prop
  isSalaryAllowanceOrBenefitPayable : Member → Payment → Prop
  directChargeAgainstNationalRevenueFund : Member → Payment → Prop

def Section71UniversalRemuneration.compliant
    {Member Payment : Type}
    (r : Section71UniversalRemuneration Member Payment) : Prop :=
  ∀ member payment,
    r.isPermanentMember member →
    r.isSalaryAllowanceOrBenefitPayable member payment →
      r.directChargeAgainstNationalRevenueFund member payment

theorem section71_3_every_payable_permanent_member_remuneration_is_direct_charge
    {Member Payment : Type}
    (r : Section71UniversalRemuneration Member Payment)
    (h : r.compliant) (member : Member) (payment : Payment)
    (hm : r.isPermanentMember member)
    (hp : r.isSalaryAllowanceOrBenefitPayable member payment) :
    r.directChargeAgainstNationalRevenueFund member payment :=
  h member payment hm hp


/-- A positive section 71(2) witness: an additional privilege is prescribed,
and its prescription is by national legislation. -/
def section71_2_national_legislation_prescription_witness :
    Section71AdditionalPrivileges where
  mayBePrescribedByNationalLegislation := True
  actuallyPrescribed := True
  prescriptionIsByNationalLegislation := True

theorem section71_2_national_legislation_prescription_witness_is_valid :
    section71_2_national_legislation_prescription_witness.valid := by
  exact ⟨True.intro, fun _ => True.intro⟩

/-- A prescribed additional privilege with a non-national source is rejected. -/
def section71_2_non_national_prescription_countermodel :
    Section71AdditionalPrivileges where
  mayBePrescribedByNationalLegislation := True
  actuallyPrescribed := True
  prescriptionIsByNationalLegislation := False

theorem section71_2_non_national_prescription_is_invalid :
    ¬ section71_2_non_national_prescription_countermodel.valid := by
  intro h
  exact h.2 True.intro

/-- A positive witness for section 71(3): the only qualifying member/payment
pair in this finite model is placed on the National Revenue Fund. -/
def section71_3_direct_charge_witness :
    Section71UniversalRemuneration Bool Bool where
  isPermanentMember := fun member => member = true
  isSalaryAllowanceOrBenefitPayable := fun member payment =>
    member = true ∧ payment = true
  directChargeAgainstNationalRevenueFund := fun member payment =>
    member = true ∧ payment = true

theorem section71_3_direct_charge_witness_is_compliant :
    section71_3_direct_charge_witness.compliant := by
  intro member payment hm hp
  exact hp

/-- A qualifying salary/allowance/benefit not charged to the Fund is a
countermodel to section 71(3). -/
def section71_3_missing_direct_charge_countermodel :
    Section71UniversalRemuneration Bool Bool where
  isPermanentMember := fun member => member = true
  isSalaryAllowanceOrBenefitPayable := fun member payment =>
    member = true ∧ payment = true
  directChargeAgainstNationalRevenueFund := fun _ _ => False

theorem section71_3_missing_direct_charge_is_noncompliant :
    ¬ section71_3_missing_direct_charge_countermodel.compliant := by
  intro h
  have hMember : section71_3_missing_direct_charge_countermodel.isPermanentMember true := rfl
  have hPayment :
      section71_3_missing_direct_charge_countermodel.isSalaryAllowanceOrBenefitPayable true true :=
    ⟨rfl, rfl⟩
  exact h true true hMember hPayment

theorem section71_1_immunity_scope_includes_submitted_material_and_derivatives
    (p : Section71CouncilPrivilege) (h : p.valid) :
    p.protectedMatterIsSaidProducedOrSubmittedToCouncilOrCommittee ∧
    p.protectedMatterIncludesAnythingRevealedAsResult := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hMatter, hDerived⟩
  exact ⟨hMatter, hDerived⟩

/-- Section 71(1): protected persons include NCOP delegates and every
person class referred to in sections 66 and 67. -/
structure Section71ProtectedPersons (Person : Type) where
  isNCOPDelegate : Person → Prop
  isCabinetMember : Person → Prop
  isDeputyMinister : Person → Prop
  isNationalExecutiveOfficial : Person → Prop
  isProvincialExecutiveOfficial : Person → Prop
  isLocalGovernmentRepresentative : Person → Prop

def Section71ProtectedPersons.protected
    {Person : Type} (p : Section71ProtectedPersons Person)
    (person : Person) : Prop :=
  p.isNCOPDelegate person ∨ p.isCabinetMember person ∨
    p.isDeputyMinister person ∨ p.isNationalExecutiveOfficial person ∨
    p.isProvincialExecutiveOfficial person ∨
    p.isLocalGovernmentRepresentative person

/-- Section 71(1) universal privilege model. The three kinds of
parliamentary material are represented separately, and immunity extends
to anything revealed as a result of any such material. -/
structure Section71UniversalPrivilege (Person Material : Type) where
  persons : Section71ProtectedPersons Person
  saidInCouncilOrCommittee : Material → Prop
  producedBeforeCouncilOrCommittee : Material → Prop
  submittedToCouncilOrCommittee : Material → Prop
  revealedAsResultOf : Material → Material → Prop
  freedomOfSpeechSubjectToCouncilRules : Person → Prop
  immuneFromCivilOrCriminalProceedings : Person → Material → Prop
  immuneFromArrestOrImprisonment : Person → Material → Prop
  immuneFromDamages : Person → Material → Prop

def Section71UniversalPrivilege.protectedMaterial
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material)
    (material : Material) : Prop :=
  p.saidInCouncilOrCommittee material ∨
    p.producedBeforeCouncilOrCommittee material ∨
    p.submittedToCouncilOrCommittee material

def Section71UniversalPrivilege.compliant
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material) : Prop :=
  (∀ person, p.persons.protected person →
    p.freedomOfSpeechSubjectToCouncilRules person) ∧
  (∀ person material, p.persons.protected person →
    p.protectedMaterial material →
      p.immuneFromCivilOrCriminalProceedings person material ∧
      p.immuneFromArrestOrImprisonment person material ∧
      p.immuneFromDamages person material) ∧
  (∀ person source revelation, p.persons.protected person →
    p.protectedMaterial source →
    p.revealedAsResultOf source revelation →
      p.immuneFromCivilOrCriminalProceedings person revelation ∧
      p.immuneFromArrestOrImprisonment person revelation ∧
      p.immuneFromDamages person revelation)

theorem section71_1_every_protected_person_has_speech_freedom
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material)
    (h : p.compliant) (person : Person)
    (hProtected : p.persons.protected person) :
    p.freedomOfSpeechSubjectToCouncilRules person :=
  h.1 person hProtected

theorem section71_1_every_protected_person_has_material_immunity
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material)
    (h : p.compliant) (person : Person) (material : Material)
    (hProtected : p.persons.protected person)
    (hMaterial : p.protectedMaterial material) :
    p.immuneFromCivilOrCriminalProceedings person material ∧
      p.immuneFromArrestOrImprisonment person material ∧
      p.immuneFromDamages person material :=
  h.2.1 person material hProtected hMaterial

theorem section71_1_said_material_has_each_immunity
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material)
    (h : p.compliant) (person : Person) (material : Material)
    (hProtected : p.persons.protected person)
    (hSaid : p.saidInCouncilOrCommittee material) :
    p.immuneFromCivilOrCriminalProceedings person material ∧
      p.immuneFromArrestOrImprisonment person material ∧
      p.immuneFromDamages person material :=
  section71_1_every_protected_person_has_material_immunity p h person material
    hProtected (Or.inl hSaid)

theorem section71_1_produced_material_has_each_immunity
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material)
    (h : p.compliant) (person : Person) (material : Material)
    (hProtected : p.persons.protected person)
    (hProduced : p.producedBeforeCouncilOrCommittee material) :
    p.immuneFromCivilOrCriminalProceedings person material ∧
      p.immuneFromArrestOrImprisonment person material ∧
      p.immuneFromDamages person material :=
  section71_1_every_protected_person_has_material_immunity p h person material
    hProtected (Or.inr (Or.inl hProduced))

theorem section71_1_submitted_material_has_each_immunity
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material)
    (h : p.compliant) (person : Person) (material : Material)
    (hProtected : p.persons.protected person)
    (hSubmitted : p.submittedToCouncilOrCommittee material) :
    p.immuneFromCivilOrCriminalProceedings person material ∧
      p.immuneFromArrestOrImprisonment person material ∧
      p.immuneFromDamages person material :=
  section71_1_every_protected_person_has_material_immunity p h person material
    hProtected (Or.inr (Or.inr hSubmitted))

theorem section71_1_every_protected_person_has_derivative_immunity
    {Person Material : Type}
    (p : Section71UniversalPrivilege Person Material)
    (h : p.compliant) (person : Person) (source revelation : Material)
    (hProtected : p.persons.protected person)
    (hMaterial : p.protectedMaterial source)
    (hRevealed : p.revealedAsResultOf source revelation) :
    p.immuneFromCivilOrCriminalProceedings person revelation ∧
      p.immuneFromArrestOrImprisonment person revelation ∧
      p.immuneFromDamages person revelation :=
  h.2.2 person source revelation hProtected hMaterial hRevealed

def section71_1_missing_local_government_derivative_immunity_countermodel :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => False
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => True }
  saidInCouncilOrCommittee := fun _ => False
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun material => material = false
  revealedAsResultOf := fun source revelation =>
    source = false ∧ revelation = true
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ material => material = false
  immuneFromArrestOrImprisonment := fun _ material => material = false
  immuneFromDamages := fun _ material => material = false

theorem section71_1_missing_local_government_derivative_immunity_is_noncompliant :
    ¬ section71_1_missing_local_government_derivative_immunity_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_missing_local_government_derivative_immunity_countermodel]

/-- Positive model for section 71(1)(a): all six protected-person classes
are represented, and each has freedom of speech subject to Council rules
and orders. -/
def section71_1_a_protected_person_speech_witness :
    Section71UniversalPrivilege Unit Unit where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => True
      isDeputyMinister := fun _ => True
      isNationalExecutiveOfficial := fun _ => True
      isProvincialExecutiveOfficial := fun _ => True
      isLocalGovernmentRepresentative := fun _ => True }
  saidInCouncilOrCommittee := fun _ => True
  producedBeforeCouncilOrCommittee := fun _ => True
  submittedToCouncilOrCommittee := fun _ => True
  revealedAsResultOf := fun _ _ => True
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ _ => True

theorem section71_1_a_protected_person_speech_witness_is_compliant :
    section71_1_a_protected_person_speech_witness.compliant := by
  constructor
  · intro person hProtected
    trivial
  constructor
  · intro person material hProtected' hMaterial
    exact ⟨trivial, trivial, trivial⟩
  · intro person source revelation hProtected' hMaterial hRevealed
    exact ⟨trivial, trivial, trivial⟩

/-- Countermodel: the speech-freedom guarantee cannot be omitted for a
protected person, even where the immunity requirements are otherwise met. -/
def section71_1_a_missing_speech_freedom_countermodel :
    Section71UniversalPrivilege Unit Unit where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => False }
  saidInCouncilOrCommittee := fun _ => False
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun _ => False
  revealedAsResultOf := fun _ _ => False
  freedomOfSpeechSubjectToCouncilRules := fun _ => False
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ _ => True

theorem section71_1_a_missing_speech_freedom_is_noncompliant :
    ¬ section71_1_a_missing_speech_freedom_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71ProtectedPersons.protected,
    section71_1_a_missing_speech_freedom_countermodel]

/-- Positive model for section 71(1)(b): all protected persons receive
all three immunities for material said, produced or submitted to the Council
or a committee. The three immunity heads remain separate conjuncts so that
omission of any one can be tested independently. The universal model
quantifies over every member of each protected-person class. -/
def section71_1_b_material_immunity_witness :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => True
      isDeputyMinister := fun _ => True
      isNationalExecutiveOfficial := fun _ => True
      isProvincialExecutiveOfficial := fun _ => True
      isLocalGovernmentRepresentative := fun _ => True }
  saidInCouncilOrCommittee := fun _ => True
  producedBeforeCouncilOrCommittee := fun _ => True
  submittedToCouncilOrCommittee := fun _ => True
  revealedAsResultOf := fun _ _ => False
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ _ => True

theorem section71_1_b_material_immunity_witness_is_compliant :
    section71_1_b_material_immunity_witness.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_b_material_immunity_witness]

/-- Countermodel: civil/criminal immunity cannot be omitted for protected
parliamentary material. -/
def section71_1_b_missing_civil_criminal_immunity_countermodel :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => False }
  saidInCouncilOrCommittee := fun material => material = true
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun _ => False
  revealedAsResultOf := fun _ _ => False
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ material => material = false
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ _ => True

theorem section71_1_b_missing_civil_criminal_immunity_is_noncompliant :
    ¬ section71_1_b_missing_civil_criminal_immunity_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_b_missing_civil_criminal_immunity_countermodel]

/-- Countermodel: arrest/imprisonment immunity cannot be omitted for
protected parliamentary material. -/
def section71_1_b_missing_arrest_imprisonment_immunity_countermodel :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => False }
  saidInCouncilOrCommittee := fun material => material = true
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun _ => False
  revealedAsResultOf := fun _ _ => False
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ material => material = false
  immuneFromDamages := fun _ _ => True

theorem section71_1_b_missing_arrest_imprisonment_immunity_is_noncompliant :
    ¬ section71_1_b_missing_arrest_imprisonment_immunity_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_b_missing_arrest_imprisonment_immunity_countermodel]

/-- Countermodel: damages immunity cannot be omitted for protected
parliamentary material. -/
def section71_1_b_missing_damages_immunity_countermodel :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => False }
  saidInCouncilOrCommittee := fun material => material = true
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun _ => False
  revealedAsResultOf := fun _ _ => False
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ material => material = false

theorem section71_1_b_missing_damages_immunity_is_noncompliant :
    ¬ section71_1_b_missing_damages_immunity_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_b_missing_damages_immunity_countermodel]


/-- Positive model for section 71(1)(c): every revelation causally
resulting from protected parliamentary material receives all three
immunities for every protected person. -/
def section71_1_c_derived_immunity_witness :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => True
      isDeputyMinister := fun _ => True
      isNationalExecutiveOfficial := fun _ => True
      isProvincialExecutiveOfficial := fun _ => True
      isLocalGovernmentRepresentative := fun _ => True }
  saidInCouncilOrCommittee := fun material => material = true
  producedBeforeCouncilOrCommittee := fun material => material = true
  submittedToCouncilOrCommittee := fun material => material = true
  revealedAsResultOf := fun source revelation =>
    source = true ∧ revelation = false
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ _ => True

theorem section71_1_c_derived_immunity_witness_is_compliant :
    section71_1_c_derived_immunity_witness.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_c_derived_immunity_witness]

/-- Countermodel: civil/criminal immunity must extend to a revelation
causally resulting from protected parliamentary material. -/
def section71_1_c_missing_civil_criminal_derivative_immunity_countermodel :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => False }
  saidInCouncilOrCommittee := fun material => material = true
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun _ => False
  revealedAsResultOf := fun source revelation =>
    source = true ∧ revelation = false
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ material => material = true
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ _ => True

theorem section71_1_c_missing_civil_criminal_derivative_immunity_is_noncompliant :
    ¬ section71_1_c_missing_civil_criminal_derivative_immunity_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_c_missing_civil_criminal_derivative_immunity_countermodel]

/-- Countermodel: arrest/imprisonment immunity must extend to a revelation
causally resulting from protected parliamentary material. -/
def section71_1_c_missing_arrest_imprisonment_derivative_immunity_countermodel :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => False }
  saidInCouncilOrCommittee := fun material => material = true
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun _ => False
  revealedAsResultOf := fun source revelation =>
    source = true ∧ revelation = false
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ material => material = true
  immuneFromDamages := fun _ _ => True

theorem section71_1_c_missing_arrest_imprisonment_derivative_immunity_is_noncompliant :
    ¬ section71_1_c_missing_arrest_imprisonment_derivative_immunity_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_c_missing_arrest_imprisonment_derivative_immunity_countermodel]

/-- Countermodel: damages immunity must extend to a revelation causally
resulting from protected parliamentary material. -/
def section71_1_c_missing_damages_derivative_immunity_countermodel :
    Section71UniversalPrivilege Unit Bool where
  persons :=
    { isNCOPDelegate := fun _ => True
      isCabinetMember := fun _ => False
      isDeputyMinister := fun _ => False
      isNationalExecutiveOfficial := fun _ => False
      isProvincialExecutiveOfficial := fun _ => False
      isLocalGovernmentRepresentative := fun _ => False }
  saidInCouncilOrCommittee := fun material => material = true
  producedBeforeCouncilOrCommittee := fun _ => False
  submittedToCouncilOrCommittee := fun _ => False
  revealedAsResultOf := fun source revelation =>
    source = true ∧ revelation = false
  freedomOfSpeechSubjectToCouncilRules := fun _ => True
  immuneFromCivilOrCriminalProceedings := fun _ _ => True
  immuneFromArrestOrImprisonment := fun _ _ => True
  immuneFromDamages := fun _ material => material = true

theorem section71_1_c_missing_damages_derivative_immunity_is_noncompliant :
    ¬ section71_1_c_missing_damages_derivative_immunity_countermodel.compliant := by
  simp [Section71UniversalPrivilege.compliant,
    Section71UniversalPrivilege.protectedMaterial,
    Section71ProtectedPersons.protected,
    section71_1_c_missing_damages_derivative_immunity_countermodel]


/-- Section 72: the Council must facilitate public involvement and conduct
business openly; sittings and committee sittings are public subject to
reasonable access/search measures. Committee exclusion is permitted only
when reasonable and justifiable in an open and democratic society. -/
structure Section72PublicAccessAndParticipation where
  councilMustFacilitatePublicInvolvementInItsAndCommitteeProcesses : Prop
  councilMustConductBusinessOpenly : Prop
  councilAndCommitteeSittingsMustBePublic : Prop
  reasonableMeasuresMayRegulatePublicAndMediaAccess : Prop
  reasonableMeasuresMayProvideForSearchAndRefusalOrRemoval : Prop
  publicOrMediaExcludedFromCommitteeSitting : Prop
  committeeExclusionReasonableAndJustifiableInOpenDemocraticSociety : Prop

def Section72PublicAccessAndParticipation.valid
    (p : Section72PublicAccessAndParticipation) : Prop :=
  p.councilMustFacilitatePublicInvolvementInItsAndCommitteeProcesses ∧
  p.councilMustConductBusinessOpenly ∧
  p.councilAndCommitteeSittingsMustBePublic ∧
  p.reasonableMeasuresMayRegulatePublicAndMediaAccess ∧
  p.reasonableMeasuresMayProvideForSearchAndRefusalOrRemoval ∧
  (p.publicOrMediaExcludedFromCommitteeSitting →
    p.committeeExclusionReasonableAndJustifiableInOpenDemocraticSociety)

theorem section72_1_public_involvement_and_open_sittings
    (p : Section72PublicAccessAndParticipation) (h : p.valid) :
    p.councilMustFacilitatePublicInvolvementInItsAndCommitteeProcesses ∧
    p.councilMustConductBusinessOpenly ∧
    p.councilAndCommitteeSittingsMustBePublic :=
  ⟨h.1, h.2.1, h.2.2.1⟩

theorem section72_2_committee_exclusion_requires_justification
    (p : Section72PublicAccessAndParticipation) (h : p.valid)
    (hExcluded : p.publicOrMediaExcludedFromCommitteeSitting) :
    p.committeeExclusionReasonableAndJustifiableInOpenDemocraticSociety :=
  h.2.2.2.2.2 hExcluded

/-- Section 72(2): the prohibition is not a general ban on
exclusion; it makes reasonableness and justifiability in an open and
democratic society necessary whenever the public or media are excluded. -/
def section72_2_unjustified_committee_exclusion_countermodel :
    Section72PublicAccessAndParticipation where
  councilMustFacilitatePublicInvolvementInItsAndCommitteeProcesses := True
  councilMustConductBusinessOpenly := True
  councilAndCommitteeSittingsMustBePublic := True
  reasonableMeasuresMayRegulatePublicAndMediaAccess := True
  reasonableMeasuresMayProvideForSearchAndRefusalOrRemoval := True
  publicOrMediaExcludedFromCommitteeSitting := True
  committeeExclusionReasonableAndJustifiableInOpenDemocraticSociety := False

theorem section72_2_unjustified_committee_exclusion_is_noncompliant :
    ¬ section72_2_unjustified_committee_exclusion_countermodel.valid := by
  simp [Section72PublicAccessAndParticipation.valid,
    section72_2_unjustified_committee_exclusion_countermodel]

/-- The public-exclusion restriction is conditional: when no committee
sitting excludes the public or media, the subsection (2) justification
condition is not triggered. -/
def section72_2_no_exclusion_no_justification_trigger_countermodel :
    Section72PublicAccessAndParticipation where
  councilMustFacilitatePublicInvolvementInItsAndCommitteeProcesses := True
  councilMustConductBusinessOpenly := True
  councilAndCommitteeSittingsMustBePublic := True
  reasonableMeasuresMayRegulatePublicAndMediaAccess := True
  reasonableMeasuresMayProvideForSearchAndRefusalOrRemoval := True
  publicOrMediaExcludedFromCommitteeSitting := False
  committeeExclusionReasonableAndJustifiableInOpenDemocraticSociety := False

theorem section72_2_no_exclusion_does_not_require_justification :
    section72_2_no_exclusion_no_justification_trigger_countermodel.valid := by
  simp [Section72PublicAccessAndParticipation.valid,
    section72_2_no_exclusion_no_justification_trigger_countermodel]


/-- Positive witness: exclusion of the public and media from a committee
sitting is permissible in the model only when the exclusion is reasonable
and justifiable in an open and democratic society. -/
def section72_2_justified_committee_exclusion_witness :
    Section72PublicAccessAndParticipation where
  councilMustFacilitatePublicInvolvementInItsAndCommitteeProcesses := True
  councilMustConductBusinessOpenly := True
  councilAndCommitteeSittingsMustBePublic := True
  reasonableMeasuresMayRegulatePublicAndMediaAccess := True
  reasonableMeasuresMayProvideForSearchAndRefusalOrRemoval := True
  publicOrMediaExcludedFromCommitteeSitting := True
  committeeExclusionReasonableAndJustifiableInOpenDemocraticSociety := True

theorem section72_2_justified_committee_exclusion_is_compliant :
    section72_2_justified_committee_exclusion_witness.valid := by
  simp [Section72PublicAccessAndParticipation.valid,
    section72_2_justified_committee_exclusion_witness]

/-- Section 72(1)(a)–(b): public involvement applies to every
Council and committee process; Council business is conducted openly and
every Council or committee sitting is public. -/
structure Section72UniversalPublicProcess (Process : Type) where
  councilProcess : Process → Prop
  committeeProcess : Process → Prop
  publicInvolvementFacilitated : Process → Prop
  councilBusinessProcess : Process → Prop
  businessConductedOpenly : Process → Prop
  councilSitting : Process → Prop
  committeeSitting : Process → Prop
  sittingHeldInPublic : Process → Prop

def Section72UniversalPublicProcess.compliant
    {Process : Type}
    (p : Section72UniversalPublicProcess Process) : Prop :=
  (∀ process, (p.councilProcess process ∨ p.committeeProcess process) →
    p.publicInvolvementFacilitated process) ∧
  (∀ process, p.councilBusinessProcess process →
    p.businessConductedOpenly process) ∧
  (∀ process, (p.councilSitting process ∨ p.committeeSitting process) →
    p.sittingHeldInPublic process)

theorem section72_1_every_council_and_committee_process_facilitates_involvement
    {Process : Type}
    (p : Section72UniversalPublicProcess Process)
    (h : p.compliant) (process : Process)
    (hProcess : p.councilProcess process ∨ p.committeeProcess process) :
    p.publicInvolvementFacilitated process :=
  h.1 process hProcess

theorem section72_1_every_council_business_process_is_open
    {Process : Type}
    (p : Section72UniversalPublicProcess Process)
    (h : p.compliant) (process : Process)
    (hBusiness : p.councilBusinessProcess process) :
    p.businessConductedOpenly process :=
  h.2.1 process hBusiness

theorem section72_1_every_council_and_committee_sitting_is_public
    {Process : Type}
    (p : Section72UniversalPublicProcess Process)
    (h : p.compliant) (process : Process)
    (hSitting : p.councilSitting process ∨ p.committeeSitting process) :
    p.sittingHeldInPublic process :=
  h.2.2 process hSitting

def section72_1_missing_committee_involvement_countermodel :
    Section72UniversalPublicProcess Unit where
  councilProcess := fun _ => False
  committeeProcess := fun _ => True
  publicInvolvementFacilitated := fun _ => False
  councilBusinessProcess := fun _ => False
  businessConductedOpenly := fun _ => True
  councilSitting := fun _ => False
  committeeSitting := fun _ => False
  sittingHeldInPublic := fun _ => True

theorem section72_1_every_committee_process_must_facilitate_involvement :
    ¬ section72_1_missing_committee_involvement_countermodel.compliant := by
  simp [Section72UniversalPublicProcess.compliant,
    section72_1_missing_committee_involvement_countermodel]


/-- Positive universal witness: every represented Council and committee
process facilitates public involvement. -/
def section72_1_1_universal_public_involvement_witness :
    Section72UniversalPublicProcess Unit where
  councilProcess := fun _ => True
  committeeProcess := fun _ => True
  publicInvolvementFacilitated := fun _ => True
  councilBusinessProcess := fun _ => True
  businessConductedOpenly := fun _ => True
  councilSitting := fun _ => True
  committeeSitting := fun _ => True
  sittingHeldInPublic := fun _ => True

theorem section72_1_1_universal_public_involvement_is_compliant :
    section72_1_1_universal_public_involvement_witness.compliant := by
  simp [Section72UniversalPublicProcess.compliant,
    section72_1_1_universal_public_involvement_witness]

/-- A meaningful opportunity, with measures enabling its use, is a
positive section 72 participation witness consistent with Doctors for Life. -/
def section72_1_1_meaningful_opportunity_witness :
    NCOPPublicParticipation where
  publicInvolvementFacilitated := True
  meaningfulOpportunityProvided := True
  measuresEnableUseOfOpportunity := True
  businessConductedOpenly := True
  sittingsAndCommitteeSittingsPublic := True
  accessAndSearchMeasuresReasonable := True
  publicExcludedFromCommittee := False
  exclusionReasonableAndJustifiableInOpenDemocracy := False

theorem section72_1_1_meaningful_opportunity_is_valid :
    section72_1_1_meaningful_opportunity_witness.valid := by
  simp [NCOPPublicParticipation.valid,
    section72_1_1_meaningful_opportunity_witness]

/-- Public involvement without a meaningful opportunity is insufficient. -/
def section72_1_1_no_meaningful_opportunity_countermodel :
    NCOPPublicParticipation where
  publicInvolvementFacilitated := True
  meaningfulOpportunityProvided := False
  measuresEnableUseOfOpportunity := True
  businessConductedOpenly := True
  sittingsAndCommitteeSittingsPublic := True
  accessAndSearchMeasuresReasonable := True
  publicExcludedFromCommittee := False
  exclusionReasonableAndJustifiableInOpenDemocracy := False

theorem section72_1_1_meaningful_opportunity_is_required :
    ¬ section72_1_1_no_meaningful_opportunity_countermodel.valid := by
  simp [NCOPPublicParticipation.valid,
    section72_1_1_no_meaningful_opportunity_countermodel]

/-- A nominal opportunity without measures enabling its use is insufficient. -/
def section72_1_1_no_enabling_measures_countermodel :
    NCOPPublicParticipation where
  publicInvolvementFacilitated := True
  meaningfulOpportunityProvided := True
  measuresEnableUseOfOpportunity := False
  businessConductedOpenly := True
  sittingsAndCommitteeSittingsPublic := True
  accessAndSearchMeasuresReasonable := True
  publicExcludedFromCommittee := False
  exclusionReasonableAndJustifiableInOpenDemocracy := False

theorem section72_1_1_enabling_measures_are_required :
    ¬ section72_1_1_no_enabling_measures_countermodel.valid := by
  simp [NCOPPublicParticipation.valid,
    section72_1_1_no_enabling_measures_countermodel]

/-- Section 72(1)(b): each exercised access/search/refusal/removal measure
must be reasonable; refusal of entry or removal is additionally limited
to cases in which it is appropriate. -/
inductive Section72AccessMeasureKind where
  | regulatePublicOrMediaAccess
  | searchPerson
  | refuseEntry
  | removePerson
  deriving DecidableEq, Repr

structure Section72AccessMeasure where
  kind : Section72AccessMeasureKind
  appliesToCouncilOrCommitteeAccess : Prop
  measureIsReasonable : Prop
  refusalOrRemovalIsAppropriate : Prop

def Section72AccessMeasure.valid (m : Section72AccessMeasure) : Prop :=
  m.appliesToCouncilOrCommitteeAccess ∧
  m.measureIsReasonable ∧
  ((m.kind = .refuseEntry ∨ m.kind = .removePerson) →
    m.refusalOrRemovalIsAppropriate)

theorem section72_1_b_refusal_or_removal_requires_appropriateness
    (m : Section72AccessMeasure) (h : m.valid)
    (hKind : m.kind = .refuseEntry ∨ m.kind = .removePerson) :
    m.refusalOrRemovalIsAppropriate :=
  h.2.2 hKind

theorem section72_1_b_every_access_measure_is_reasonable
    (m : Section72AccessMeasure) (h : m.valid) :
    m.measureIsReasonable :=
  h.2.1

def section72_1_b_unreasonable_access_measure_countermodel :
    Section72AccessMeasure where
  kind := .removePerson
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := True
  refusalOrRemovalIsAppropriate := False

theorem section72_1_b_removal_without_appropriateness_is_invalid :
    ¬ section72_1_b_unreasonable_access_measure_countermodel.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_b_unreasonable_access_measure_countermodel]


/-- Section 72(1)(b) grants permission to take reasonable access
measures; it does not compel the Council to search, regulate access,
refuse entry or remove anyone on every occasion. -/
structure Section72AccessMeasureExercise where
  measure : Section72AccessMeasure
  measureActuallyTaken : Prop

def Section72AccessMeasureExercise.valid
    (e : Section72AccessMeasureExercise) : Prop :=
  e.measureActuallyTaken → e.measure.valid

theorem section72_1_b_access_measure_is_permissive
    (e : Section72AccessMeasureExercise) (h : e.valid)
    (hTaken : e.measureActuallyTaken) : e.measure.valid :=
  h hTaken

def section72_1_b_no_access_measure_countermodel :
    Section72AccessMeasureExercise where
  measure :=
    { kind := .regulatePublicOrMediaAccess
      appliesToCouncilOrCommitteeAccess := False
      measureIsReasonable := False
      refusalOrRemovalIsAppropriate := False }
  measureActuallyTaken := False

theorem section72_1_b_non_exercise_of_access_power_is_compliant :
    section72_1_b_no_access_measure_countermodel.valid := by
  intro hTaken
  exact False.elim hTaken

/-- Positive witness: the Council conducts its business openly and
holds Council and committee sittings in public. -/
def section72_1_2_open_business_and_public_sittings_witness :
    Section72UniversalPublicProcess Unit where
  councilProcess := fun _ => True
  committeeProcess := fun _ => True
  publicInvolvementFacilitated := fun _ => True
  councilBusinessProcess := fun _ => True
  businessConductedOpenly := fun _ => True
  councilSitting := fun _ => True
  committeeSitting := fun _ => True
  sittingHeldInPublic := fun _ => True

theorem section72_1_2_open_business_and_public_sittings_is_compliant :
    section72_1_2_open_business_and_public_sittings_witness.compliant := by
  simp [Section72UniversalPublicProcess.compliant,
    section72_1_2_open_business_and_public_sittings_witness]

/-- A Council business process conducted behind closed doors violates the
open-business requirement. -/
def section72_1_2_closed_council_business_countermodel :
    Section72UniversalPublicProcess Unit where
  councilProcess := fun _ => True
  committeeProcess := fun _ => False
  publicInvolvementFacilitated := fun _ => True
  councilBusinessProcess := fun _ => True
  businessConductedOpenly := fun _ => False
  councilSitting := fun _ => False
  committeeSitting := fun _ => False
  sittingHeldInPublic := fun _ => True

theorem section72_1_2_council_business_must_be_open :
    ¬ section72_1_2_closed_council_business_countermodel.compliant := by
  simp [Section72UniversalPublicProcess.compliant,
    section72_1_2_closed_council_business_countermodel]

/-- A committee sitting held in private violates the public-sitting rule,
subject to the separately modelled constitutional exclusion conditions. -/
def section72_1_2_nonpublic_committee_sitting_countermodel :
    Section72UniversalPublicProcess Unit where
  councilProcess := fun _ => False
  committeeProcess := fun _ => True
  publicInvolvementFacilitated := fun _ => True
  councilBusinessProcess := fun _ => False
  businessConductedOpenly := fun _ => True
  councilSitting := fun _ => False
  committeeSitting := fun _ => True
  sittingHeldInPublic := fun _ => False

theorem section72_1_2_council_and_committee_sittings_must_be_public :
    ¬ section72_1_2_nonpublic_committee_sitting_countermodel.compliant := by
  simp [Section72UniversalPublicProcess.compliant,
    section72_1_2_nonpublic_committee_sitting_countermodel]

/-- Positive witness for reasonable regulation of public and media access. -/
def section72_1_2_1_reasonable_access_regulation_witness :
    Section72AccessMeasure where
  kind := .regulatePublicOrMediaAccess
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := True
  refusalOrRemovalIsAppropriate := False

theorem section72_1_2_1_reasonable_access_regulation_is_valid :
    section72_1_2_1_reasonable_access_regulation_witness.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_1_reasonable_access_regulation_witness]

/-- Positive witness for a reasonable search of a person in connection with
Council or committee access. -/
def section72_1_2_1_reasonable_person_search_witness :
    Section72AccessMeasure where
  kind := .searchPerson
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := True
  refusalOrRemovalIsAppropriate := False

theorem section72_1_2_1_reasonable_person_search_is_valid :
    section72_1_2_1_reasonable_person_search_witness.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_1_reasonable_person_search_witness]

/-- A public/media access regulation that is not reasonable is invalid. -/
def section72_1_2_1_unreasonable_access_regulation_countermodel :
    Section72AccessMeasure where
  kind := .regulatePublicOrMediaAccess
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := False
  refusalOrRemovalIsAppropriate := False

theorem section72_1_2_1_access_regulation_must_be_reasonable :
    ¬ section72_1_2_1_unreasonable_access_regulation_countermodel.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_1_unreasonable_access_regulation_countermodel]

/-- An unreasonable search is invalid even where it concerns Council access. -/
def section72_1_2_1_unreasonable_search_countermodel :
    Section72AccessMeasure where
  kind := .searchPerson
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := False
  refusalOrRemovalIsAppropriate := False

theorem section72_1_2_1_search_must_be_reasonable :
    ¬ section72_1_2_1_unreasonable_search_countermodel.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_1_unreasonable_search_countermodel]

/-- Positive witness: refusal of entry is both reasonable and appropriate. -/
def section72_1_2_2_appropriate_refusal_witness :
    Section72AccessMeasure where
  kind := .refuseEntry
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := True
  refusalOrRemovalIsAppropriate := True

theorem section72_1_2_2_appropriate_refusal_is_valid :
    section72_1_2_2_appropriate_refusal_witness.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_2_appropriate_refusal_witness]

/-- Positive witness: removal is both reasonable and appropriate. -/
def section72_1_2_2_appropriate_removal_witness :
    Section72AccessMeasure where
  kind := .removePerson
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := True
  refusalOrRemovalIsAppropriate := True

theorem section72_1_2_2_appropriate_removal_is_valid :
    section72_1_2_2_appropriate_removal_witness.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_2_appropriate_removal_witness]

/-- Refusal cannot be justified merely by its reasonableness: it must also
be appropriate. -/
def section72_1_2_2_refusal_without_appropriateness_countermodel :
    Section72AccessMeasure where
  kind := .refuseEntry
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := True
  refusalOrRemovalIsAppropriate := False

theorem section72_1_2_2_refusal_requires_appropriateness :
    ¬ section72_1_2_2_refusal_without_appropriateness_countermodel.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_2_refusal_without_appropriateness_countermodel]

/-- Removal cannot be justified merely by its reasonableness: it must also
be appropriate. -/
def section72_1_2_2_removal_without_appropriateness_countermodel :
    Section72AccessMeasure where
  kind := .removePerson
  appliesToCouncilOrCommitteeAccess := True
  measureIsReasonable := True
  refusalOrRemovalIsAppropriate := False

theorem section72_1_2_2_removal_requires_appropriateness :
    ¬ section72_1_2_2_removal_without_appropriateness_countermodel.valid := by
  simp [Section72AccessMeasure.valid,
    section72_1_2_2_removal_without_appropriateness_countermodel]

def AssemblyPublicParticipation.compliant
    (p : AssemblyPublicParticipation) : Prop :=
  p.publicInvolvementFacilitated ∧
  p.meaningfulOpportunityProvided ∧ p.measuresEnableUseOfOpportunity ∧
  p.businessConductedOpenly ∧ p.sittingsPublic ∧ p.committeeSittingsPublic ∧ p.accessControlsReasonable ∧
  (p.publicExcludedFromCommittee →
    p.exclusionOfPublicFromCommitteeReasonableAndJustifiable)

/-- Doctors for Life: public involvement requires both a meaningful
opportunity to participate and measures enabling people to use it. This
captures the judgment's two-aspect procedural minimum for sections 59 and 72;
it does not purport to encode every contextual reasonableness factor. -/
theorem doctors_for_life_assembly_requires_meaningful_opportunity
    (p : AssemblyPublicParticipation) (h : p.compliant) :
    p.meaningfulOpportunityProvided ∧ p.measuresEnableUseOfOpportunity :=
  ⟨h.2.1, h.2.2.1⟩

theorem doctors_for_life_ncop_requires_meaningful_opportunity
    (p : NCOPPublicParticipation) (h : p.valid) :
    p.meaningfulOpportunityProvided ∧ p.measuresEnableUseOfOpportunity :=
  ⟨h.2.1, h.2.2.1⟩

/-- The 2026 BHF judgment's information-sufficiency standard for
legislative participation. The inquiry is subject-matter specific, considers
the importance and impact of the legislation, does not demand perfect or
finalised information as an invariant, does not require Parliament to adopt
every submission, and remains distinct from substantive rationality review. This is a standard for evaluating a process, not a
finding about any particular Bill. -/
structure ParliamentaryParticipationInformationAssessment where
  informationSufficientForMeaningfulEngagement : Prop
  sufficiencyAssessedBySubjectMatter : Prop
  legislativeImportanceAndImpactConsidered : Prop
  perfectOrFinalisedInformationNotUniversallyRequired : Prop
  processInquiryDistinctFromSubstantiveRationality : Prop

def ParliamentaryParticipationInformationAssessment.valid
    (a : ParliamentaryParticipationInformationAssessment) : Prop :=
  a.informationSufficientForMeaningfulEngagement ∧
  a.sufficiencyAssessedBySubjectMatter ∧
  a.legislativeImportanceAndImpactConsidered ∧
  a.perfectOrFinalisedInformationNotUniversallyRequired ∧
  a.processInquiryDistinctFromSubstantiveRationality

theorem bhf_information_sufficiency_is_subject_matter_specific
    (a : ParliamentaryParticipationInformationAssessment)
    (h : a.valid) :
    a.informationSufficientForMeaningfulEngagement ∧
      a.sufficiencyAssessedBySubjectMatter :=
  ⟨h.1, h.2.1⟩

theorem bhf_participation_information_is_not_substantive_rationality_review
    (a : ParliamentaryParticipationInformationAssessment)
    (h : a.valid) :
    a.processInquiryDistinctFromSubstantiveRationality :=
  h.2.2.2.2


/-- Whether Parliament must consider a submission is distinct from
whether it must adopt the submission. -/
structure ParliamentarySubmissionResponseAssessment where
  submissionReceived : Prop
  submissionConsidered : Prop
  submissionAdopted : Prop

def ParliamentarySubmissionResponseAssessment.compliant
    (a : ParliamentarySubmissionResponseAssessment) : Prop :=
  a.submissionReceived → a.submissionConsidered

theorem bhf_received_public_submission_must_be_considered
    (a : ParliamentarySubmissionResponseAssessment)
    (h : a.compliant)
    (hReceived : a.submissionReceived) :
    a.submissionConsidered :=
  h hReceived

/-- The BHF holding permits a submission to be considered without being
adopted; consideration, not adoption, is the relevant procedural duty. -/
theorem bhf_parliament_not_bound_to_adopt_public_submissions :
    ∃ a : ParliamentarySubmissionResponseAssessment,
      a.submissionReceived ∧
      a.submissionConsidered ∧
      ¬ a.submissionAdopted ∧
      a.compliant := by
  refine ⟨{
    submissionReceived := True
    submissionConsidered := True
    submissionAdopted := False
  }, ?_, ?_, ?_, ?_⟩
  · trivial
  · trivial
  · simp
  · intro h
    exact h

/-! ## Premier of the Western Cape: separate majority and minority reasoning -/

/--
Kollapen J's majority in CCT 269/25 assessed the NCOP process holistically.
A missing provincial report or a late formal mandate was not automatically
fatal where the substance of the province's concerns reached the NCOP and
was meaningfully considered before the final decision. Public participation
does not require Parliament to adopt every submission.
-/
structure PremierNCOPMajorityAssessment where
  publicMeaningfulOpportunity : Prop
  holisticProcessReasonableness : Prop
  gautengReportMissing : Prop
  gautengReportAbsenceNotAttributableToNCOP : Prop
  gautengConcernsOtherwiseReachedNCOP : Prop
  westernCapeFormalMandateLate : Prop
  westernCapeConcernsConsideredBeforeDecision : Prop
  provincialConcernsMeaningfullyConsidered : Prop
  parliamentNeedNotAdoptEverySubmission : Prop
  processReviewDistinctFromLegislativeMerits : Prop

def PremierNCOPMajorityAssessment.reasonable
    (a : PremierNCOPMajorityAssessment) : Prop :=
  a.publicMeaningfulOpportunity ∧
  a.holisticProcessReasonableness ∧
  a.gautengReportAbsenceNotAttributableToNCOP ∧
  a.gautengConcernsOtherwiseReachedNCOP ∧
  a.westernCapeConcernsConsideredBeforeDecision ∧
  a.provincialConcernsMeaningfullyConsidered ∧
  a.parliamentNeedNotAdoptEverySubmission ∧
  a.processReviewDistinctFromLegislativeMerits

theorem premier_ncop_majority_requires_holistic_reasonableness
    (a : PremierNCOPMajorityAssessment) (h : a.reasonable) :
    a.holisticProcessReasonableness :=
  h.2.1

theorem premier_ncop_majority_requires_provincial_concerns_considered
    (a : PremierNCOPMajorityAssessment) (h : a.reasonable) :
    a.gautengConcernsOtherwiseReachedNCOP ∧
      a.westernCapeConcernsConsideredBeforeDecision ∧
      a.provincialConcernsMeaningfullyConsidered :=
  ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩

theorem premier_ncop_majority_explains_missing_gauteng_report
    (a : PremierNCOPMajorityAssessment) (h : a.reasonable) :
    a.gautengReportAbsenceNotAttributableToNCOP :=
  h.2.2.1

/-- The majority's standard permits a reasonable holistic process despite
a missing Gauteng report and a late formal Western Cape mandate, provided
the substance of both provinces' concerns was nevertheless considered. -/
theorem premier_ncop_majority_allows_holistic_assessment_despite_formal_defects :
    ∃ a : PremierNCOPMajorityAssessment,
      a.gautengReportMissing ∧
      a.westernCapeFormalMandateLate ∧
      a.reasonable := by
  refine ⟨{
    publicMeaningfulOpportunity := True
    holisticProcessReasonableness := True
    gautengReportMissing := True
    gautengReportAbsenceNotAttributableToNCOP := True
    gautengConcernsOtherwiseReachedNCOP := True
    westernCapeFormalMandateLate := True
    westernCapeConcernsConsideredBeforeDecision := True
    provincialConcernsMeaningfullyConsidered := True
    parliamentNeedNotAdoptEverySubmission := True
    processReviewDistinctFromLegislativeMerits := True
  }, ?_, ?_, ?_⟩
  · trivial
  · trivial
  · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩

/--
Majiedt J's first judgment in CCT 269/25 (minority on that application)
treated the three identified failures cumulatively as rendering the NCOP
process unreasonable, in light of the NHI Act's importance and impact.
This is recorded as a separate minority analysis, not the binding outcome.
-/
structure PremierNCOPMinorityAssessment where
  legislationImportanceAndImpactHigh : Prop
  proceduralCareProportionateToImpactRequired : Prop
  actualProcessFallsBelowRequiredCare : Prop
  provincialAmendmentsNotDeliberatedByNCOP : Prop
  gautengReportAbsentFromNCOPProcess : Prop
  westernCapeInputsTooLateToInfluenceDecision : Prop

def PremierNCOPMinorityAssessment.unreasonable
    (a : PremierNCOPMinorityAssessment) : Prop :=
  a.legislationImportanceAndImpactHigh ∧
  a.proceduralCareProportionateToImpactRequired ∧
  a.actualProcessFallsBelowRequiredCare ∧
  a.provincialAmendmentsNotDeliberatedByNCOP ∧
  a.gautengReportAbsentFromNCOPProcess ∧
  a.westernCapeInputsTooLateToInfluenceDecision

theorem premier_ncop_minority_identifies_three_cumulative_defects
    (a : PremierNCOPMinorityAssessment) (h : a.unreasonable) :
    a.provincialAmendmentsNotDeliberatedByNCOP ∧
      a.gautengReportAbsentFromNCOPProcess ∧
      a.westernCapeInputsTooLateToInfluenceDecision := by
  exact ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem premier_ncop_minority_scales_procedural_care_to_impact
    (a : PremierNCOPMinorityAssessment) (h : a.unreasonable) :
    a.legislationImportanceAndImpactHigh ∧
      a.proceduralCareProportionateToImpactRequired ∧
      a.actualProcessFallsBelowRequiredCare :=
  ⟨h.1, h.2.1, h.2.2.1⟩

/-- Section 65(1): the ordinary NCOP voting rule gives each province
one vote, and a question is agreed only with at least five provinces in favour. -/
structure NCOPProvincialVote where
  oneVotePerProvince : Prop
  provincesVotingFor : Nat
  totalProvinces : Nat

def NCOPProvincialVote.passed (v : NCOPProvincialVote) : Prop :=
  v.oneVotePerProvince ∧ v.provincesVotingFor ≥ 5 ∧
  v.provincesVotingFor ≤ v.totalProvinces

/-- Section 75(2) displaces section 65 for ordinary Bills not affecting
provinces: each delegate has one vote, one third must be present, and a
majority of votes cast decides, with a casting vote on a tie. -/
structure Section75CouncilVote where
  oneVotePerDelegate : Prop
  delegatesPresent : Nat
  totalDelegates : Nat
  votesFor : Nat
  votesAgainst : Nat
  tieResolvedInFavour : Prop
  tieResolvedByPresidingDelegate : Prop

def Section75CouncilVote.quorumSatisfied (v : Section75CouncilVote) : Prop :=
  v.oneVotePerDelegate ∧
  v.totalDelegates > 0 ∧
  v.delegatesPresent ≤ v.totalDelegates ∧
  v.delegatesPresent * 3 ≥ v.totalDelegates ∧
  v.votesFor + v.votesAgainst ≤ v.delegatesPresent

def Section75CouncilVote.passed (v : Section75CouncilVote) : Prop :=
  v.votesFor > v.votesAgainst ∨
  (v.votesFor = v.votesAgainst ∧ v.tieResolvedInFavour ∧
    v.tieResolvedByPresidingDelegate)

/-- The converse outcome: the Council rejects a question when votes
against exceed votes for, or a tied question is decided against by the
delegate presiding. -/
def Section75CouncilVote.rejected (v : Section75CouncilVote) : Prop :=
  v.votesAgainst > v.votesFor ∨
  (v.votesFor = v.votesAgainst ∧ v.tieResolvedByPresidingDelegate ∧
    ¬ v.tieResolvedInFavour)

/-- A valid section 75 Council vote satisfies delegate quorum and voting
constraints and has a determinate pass/reject outcome, including a
presiding-delegate decision on a tie. -/
def Section75CouncilVote.valid (v : Section75CouncilVote) : Prop :=
  v.quorumSatisfied ∧ (v.passed ∨ v.rejected)

theorem section75_valid_vote_has_pass_or_reject_outcome
    (v : Section75CouncilVote) (h : v.valid) :
    v.passed ∨ v.rejected :=
  h.2

theorem section75_any_valid_tied_question_requires_presiding_delegate
    (v : Section75CouncilVote) (h : v.valid)
    (hTie : v.votesFor = v.votesAgainst) :
    v.tieResolvedByPresidingDelegate := by
  rcases h.2 with hPassed | hRejected
  · rcases hPassed with hMajority | ⟨hEqual, hInFavour, hCastingVote⟩
    · simp [hTie] at hMajority
    · exact hCastingVote
  · rcases hRejected with hMajority | ⟨hEqual, hCastingVote, hAgainst⟩
    · simp [hTie] at hMajority
    · exact hCastingVote


/-- Section 73: Bill introduction is constrained by House, Bill type
and the special money-Bill/section 214 finance-Bill reservation. -/
structure BillIntroductionRoute where
  billIsSection76_3Bill : Prop
  billIntroducedInAssembly : Prop
  billIntroducedInNCOP : Prop
  introducedByCabinetMemberDeputyMinisterAssemblyMemberOrCommittee : Prop
  introducedByNCOPMemberOrCommittee : Prop
  billIsMoneyBill : Prop
  billProvidesForSection214Legislation : Prop
  billMayBeIntroducedInNCOPUnderSection73_3 : Prop
  introducedByResponsibleNationalFinanceCabinetMember : Prop
  referredToOtherHouseAfterPassageWhenRequired : Prop

def BillIntroductionRoute.valid (b : BillIntroductionRoute) : Prop :=
  (b.billIntroducedInAssembly →
    b.introducedByCabinetMemberDeputyMinisterAssemblyMemberOrCommittee ∧
    ((b.billIsMoneyBill ∨ b.billProvidesForSection214Legislation) →
      b.introducedByResponsibleNationalFinanceCabinetMember)) ∧
  (b.billIntroducedInNCOP →
    b.billIsSection76_3Bill ∧
    ¬ b.billIsMoneyBill ∧ ¬ b.billProvidesForSection214Legislation ∧
    b.billMayBeIntroducedInNCOPUnderSection73_3 ∧
    b.introducedByNCOPMemberOrCommittee) ∧
  b.referredToOtherHouseAfterPassageWhenRequired

/-- Section 73 universal Bill routes. Permissions are distinguished
from actual introductions, and each House's referral duty is conditional
on the source-defined passage/consideration trigger. -/
structure Section73UniversalBillIntroduction (Bill Person : Type) where
  mayBeIntroducedInAssembly : Bill → Prop
  isSection76_3Bill : Bill → Prop
  isMoneyBill : Bill → Prop
  providesSection214Legislation : Bill → Prop
  mayBeIntroducedInNCOP : Bill → Prop
  introducedInAssembly : Bill → Person → Prop
  introducedInNCOP : Bill → Person → Prop
  isCabinetMember : Person → Prop
  isDeputyMinister : Person → Prop
  isAssemblyMember : Person → Prop
  isAssemblyCommittee : Person → Prop
  isResponsibleNationalFinanceCabinetMember : Person → Prop
  isNCOPMember : Person → Prop
  isNCOPCommittee : Person → Prop
  assemblyPassed : Bill → Prop
  mustBeConsideredByNCOP : Bill → Prop
  referredToNCOP : Bill → Prop
  councilPassed : Bill → Prop
  referredToAssembly : Bill → Prop

def Section73UniversalBillIntroduction.compliant
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person) : Prop :=
  (∀ bill, b.mayBeIntroducedInAssembly bill) ∧
  (∀ bill,
    (b.isSection76_3Bill bill ∧ ¬ b.isMoneyBill bill ∧
      ¬ b.providesSection214Legislation bill) →
      b.mayBeIntroducedInNCOP bill) ∧
  (∀ bill person, b.introducedInAssembly bill person →
    (b.isCabinetMember person ∨ b.isDeputyMinister person ∨
      b.isAssemblyMember person ∨ b.isAssemblyCommittee person) ∧
    ((b.isMoneyBill bill ∨ b.providesSection214Legislation bill) →
      b.isResponsibleNationalFinanceCabinetMember person)) ∧
  (∀ bill person, b.introducedInNCOP bill person →
    b.isSection76_3Bill bill ∧ ¬ b.isMoneyBill bill ∧
    ¬ b.providesSection214Legislation bill ∧ b.mayBeIntroducedInNCOP bill ∧
    (b.isNCOPMember person ∨ b.isNCOPCommittee person)) ∧
  (∀ bill, (b.assemblyPassed bill ∧ b.mustBeConsideredByNCOP bill) →
    b.referredToNCOP bill) ∧
  (∀ bill, b.councilPassed bill → b.referredToAssembly bill)

theorem section73_1_every_bill_may_be_introduced_in_assembly
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person)
    (h : b.compliant) (bill : Bill) :
    b.mayBeIntroducedInAssembly bill :=
  h.1 bill

/-- Positive universal witness: every Bill is permitted to be introduced
in the National Assembly. No Bill is required to be introduced merely
because the Constitution grants this permission. -/
def section73_1_universal_assembly_introduction_permission_witness :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_1_universal_assembly_introduction_permission_is_compliant :
    section73_1_universal_assembly_introduction_permission_witness.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_1_universal_assembly_introduction_permission_witness]

/-- Countermodel: a model which withholds Assembly-introduction permission
from a Bill violates the universal permission in section 73(1). -/
def section73_1_withheld_assembly_introduction_permission_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => False
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_1_every_bill_must_have_assembly_introduction_permission :
    ¬ section73_1_withheld_assembly_introduction_permission_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_1_withheld_assembly_introduction_permission_countermodel]

theorem section73_2_every_assembly_introduction_has_authorised_introducer
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person)
    (h : b.compliant) (bill : Bill) (person : Person)
    (hIntroduced : b.introducedInAssembly bill person) :
    b.isCabinetMember person ∨ b.isDeputyMinister person ∨
      b.isAssemblyMember person ∨ b.isAssemblyCommittee person :=
  (h.2.2.1 bill person hIntroduced).1

/-- Section 73(2)(a): an ordinary Bill cannot be introduced in
the Assembly by a person outside all four authorised classes. -/
def section73_2_unauthorised_assembly_introducer_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => True
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_2_unauthorised_assembly_introducer_is_noncompliant :
    ¬ section73_2_unauthorised_assembly_introducer_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_2_unauthorised_assembly_introducer_countermodel]

theorem section73_2_finance_bill_requires_responsible_finance_minister
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person)
    (h : b.compliant) (bill : Bill) (person : Person)
    (hIntroduced : b.introducedInAssembly bill person)
    (hRestricted : b.isMoneyBill bill ∨ b.providesSection214Legislation bill) :
    b.isResponsibleNationalFinanceCabinetMember person :=
  (h.2.2.1 bill person hIntroduced).2 hRestricted

/-- Positive witness: an ordinary Bill may be introduced by an
Assembly member, one of the four authorised introducer classes. -/
def section73_2_ordinary_bill_by_assembly_member_witness :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => True
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => True
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_2_ordinary_bill_by_assembly_member_is_compliant :
    section73_2_ordinary_bill_by_assembly_member_witness.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_2_ordinary_bill_by_assembly_member_witness]

/-- Positive witness: a money Bill is introduced by the Cabinet member
responsible for national financial matters. -/
def section73_2_1_money_bill_by_responsible_finance_minister_witness :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => True
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => True
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => True
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_2_1_money_bill_by_responsible_finance_minister_is_compliant :
    section73_2_1_money_bill_by_responsible_finance_minister_witness.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_2_1_money_bill_by_responsible_finance_minister_witness]

/-- Positive witness: a Bill providing for section 214 legislation is
introduced by the responsible national-finance Cabinet member. -/
def section73_2_2_section214_bill_by_responsible_finance_minister_witness :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => True
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => True
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => True
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_2_2_section214_bill_by_responsible_finance_minister_is_compliant :
    section73_2_2_section214_bill_by_responsible_finance_minister_witness.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_2_2_section214_bill_by_responsible_finance_minister_witness]

theorem section73_3_ncop_introduction_permission_is_limited_to_eligible_bills
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person)
    (h : b.compliant) (bill : Bill)
    (hEligible : b.isSection76_3Bill bill ∧ ¬ b.isMoneyBill bill ∧
      ¬ b.providesSection214Legislation bill) :
    b.mayBeIntroducedInNCOP bill :=
  h.2.1 bill hEligible

theorem section73_4_ncop_bill_requires_member_or_committee_introducer
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person)
    (h : b.compliant) (bill : Bill) (person : Person)
    (hIntroduced : b.introducedInNCOP bill person) :
    b.isNCOPMember person ∨ b.isNCOPCommittee person :=
  (h.2.2.2.1 bill person hIntroduced).2.2.2.2

theorem section73_5_assembly_passage_triggers_ncop_referral_when_required
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person)
    (h : b.compliant) (bill : Bill)
    (hPassed : b.assemblyPassed bill)
    (hRequired : b.mustBeConsideredByNCOP bill) :
    b.referredToNCOP bill :=
  h.2.2.2.2.1 bill ⟨hPassed, hRequired⟩

theorem section73_5_council_passage_triggers_assembly_referral
    {Bill Person : Type}
    (b : Section73UniversalBillIntroduction Bill Person)
    (h : b.compliant) (bill : Bill)
    (hPassed : b.councilPassed bill) :
    b.referredToAssembly bill :=
  h.2.2.2.2.2 bill hPassed

/-- Countermodel: an Assembly-passed Bill which must be considered
by the NCOP is not referred to the Council. -/
def section73_5_missing_ncop_referral_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => True
  mustBeConsideredByNCOP := fun _ => True
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_5_assembly_passage_requires_ncop_referral :
    ¬ section73_5_missing_ncop_referral_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_5_missing_ncop_referral_countermodel]

/-- Countermodel: a Bill passed by the NCOP is not referred back to the
National Assembly. -/
def section73_5_missing_assembly_referral_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => True
  referredToAssembly := fun _ => False

theorem section73_5_council_passage_requires_assembly_referral :
    ¬ section73_5_missing_assembly_referral_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_5_missing_assembly_referral_countermodel]

def section73_2_finance_bill_wrong_introducer_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => True
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => True
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_2_finance_bill_wrong_introducer_is_noncompliant :
    ¬ section73_2_finance_bill_wrong_introducer_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_2_finance_bill_wrong_introducer_countermodel]

/-- Section 73(2)(b): a Bill providing for section 214 legislation
also requires introduction by the responsible national-finance Cabinet
member; the rule is not confined to money Bills. -/
def section73_2_section214_bill_wrong_introducer_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => True
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => True
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => True
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_2_section214_bill_requires_responsible_finance_member :
    ¬ section73_2_section214_bill_wrong_introducer_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_2_section214_bill_wrong_introducer_countermodel]

/-- Section 73(3) excludes money Bills from the NCOP introduction
route, even where the Bill otherwise falls within section 76(3). -/
def section73_3_money_bill_ncop_introduction_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => True
  isMoneyBill := fun _ => True
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => True
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => True
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_3_money_bill_cannot_be_introduced_in_ncop :
    ¬ section73_3_money_bill_ncop_introduction_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_3_money_bill_ncop_introduction_countermodel]

/-- Section 73(3) also excludes a Bill providing for legislation
envisaged in section 214 from the NCOP introduction route. -/
def section73_3_section214_bill_ncop_introduction_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => True
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => True
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => True
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => True
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_3_section214_bill_cannot_be_introduced_in_ncop :
    ¬ section73_3_section214_bill_ncop_introduction_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_3_section214_bill_ncop_introduction_countermodel]

/-- Section 73(4): an otherwise eligible NCOP Bill cannot be
introduced by a person who is neither a Council member nor a Council
committee. -/
def section73_4_unauthorised_ncop_introducer_countermodel :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => True
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => True
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => True
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_4_unauthorised_person_cannot_introduce_ncop_bill :
    ¬ section73_4_unauthorised_ncop_introducer_countermodel.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_4_unauthorised_ncop_introducer_countermodel]


/-- Positive witness: an ordinary section 76(3) Bill which is neither
a money Bill nor a section 214 Bill may be introduced in the NCOP. -/
def section73_3_eligible_ncop_bill_permission_witness :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => True
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => True
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_3_eligible_ncop_bill_permission_is_compliant :
    section73_3_eligible_ncop_bill_permission_witness.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_3_eligible_ncop_bill_permission_witness]

/-- Positive witness: an eligible section 76(3) Bill is introduced
in the NCOP by a Council member. -/
def section73_4_eligible_ncop_member_introduction_witness :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => True
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => True
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => True
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => True
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => False
  mustBeConsideredByNCOP := fun _ => False
  referredToNCOP := fun _ => False
  councilPassed := fun _ => False
  referredToAssembly := fun _ => False

theorem section73_4_eligible_ncop_member_introduction_is_compliant :
    section73_4_eligible_ncop_member_introduction_witness.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_4_eligible_ncop_member_introduction_witness]

/-- Positive witness: both conditional inter-House referral duties
are discharged when their respective passage triggers occur. -/
def section73_5_both_inter_house_referrals_witness :
    Section73UniversalBillIntroduction Unit Unit where
  mayBeIntroducedInAssembly := fun _ => True
  isSection76_3Bill := fun _ => False
  isMoneyBill := fun _ => False
  providesSection214Legislation := fun _ => False
  mayBeIntroducedInNCOP := fun _ => False
  introducedInAssembly := fun _ _ => False
  introducedInNCOP := fun _ _ => False
  isCabinetMember := fun _ => False
  isDeputyMinister := fun _ => False
  isAssemblyMember := fun _ => False
  isAssemblyCommittee := fun _ => False
  isResponsibleNationalFinanceCabinetMember := fun _ => False
  isNCOPMember := fun _ => False
  isNCOPCommittee := fun _ => False
  assemblyPassed := fun _ => True
  mustBeConsideredByNCOP := fun _ => True
  referredToNCOP := fun _ => True
  councilPassed := fun _ => True
  referredToAssembly := fun _ => True

theorem section73_5_both_inter_house_referrals_are_compliant :
    section73_5_both_inter_house_referrals_witness.compliant := by
  simp [Section73UniversalBillIntroduction.compliant,
    section73_5_both_inter_house_referrals_witness]

/-! ## Section 74: constitutional amendment entrenchment -/

inductive AmendmentCategory where
  | section1OrSection74Subsection1
  | billOfRightsChapter2
  | otherConstitutionalProvision
  deriving DecidableEq, Repr

structure ConstitutionalAmendmentVote where
  category : AmendmentCategory
  assemblyVotesFor : Nat
  assemblyTotalMembers : Nat
  provincesVotingFor : Nat
  totalProvinces : Nat
  amendmentRelatesToMatterAffectingNCOP : Prop
  altersProvincialBoundaries : Prop
  altersProvincialPowers : Prop
  altersProvincialFunctions : Prop
  altersProvincialInstitutions : Prop
  amendsProvisionDealingSpecificallyWithProvincialMatter : Prop
  billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces : Prop
  affectedProvinceApprovalObtained : Prop

def ConstitutionalAmendmentVote.assemblyThresholdMet
    (v : ConstitutionalAmendmentVote) : Prop :=
  match v.category with
  | .section1OrSection74Subsection1 =>
      v.assemblyVotesFor * 100 ≥ v.assemblyTotalMembers * 75
  | .billOfRightsChapter2 | .otherConstitutionalProvision =>
      v.assemblyVotesFor * 3 ≥ v.assemblyTotalMembers * 2

def ConstitutionalAmendmentVote.provinceThresholdMet
    (v : ConstitutionalAmendmentVote) : Prop :=
  v.provincesVotingFor ≥ 6 ∧ v.provincesVotingFor ≤ v.totalProvinces ∧
  v.totalProvinces = 9

def ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger
    (v : ConstitutionalAmendmentVote) : Prop :=
  v.amendmentRelatesToMatterAffectingNCOP ∨
  v.altersProvincialBoundaries ∨ v.altersProvincialPowers ∨
  v.altersProvincialFunctions ∨ v.altersProvincialInstitutions ∨
  v.amendsProvisionDealingSpecificallyWithProvincialMatter

def ConstitutionalAmendmentVote.provinceApprovalRequired
    (v : ConstitutionalAmendmentVote) : Prop :=
  match v.category with
  | .section1OrSection74Subsection1 | .billOfRightsChapter2 => True
  | .otherConstitutionalProvision => v.otherAmendmentNCOPApprovalTrigger

def ConstitutionalAmendmentVote.affectedProvinceApprovalRequired
    (v : ConstitutionalAmendmentVote) : Prop :=
  v.category = .otherConstitutionalProvision ∧
    v.otherAmendmentNCOPApprovalTrigger ∧
    v.billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces

def ConstitutionalAmendmentVote.valid (v : ConstitutionalAmendmentVote) : Prop :=
  v.assemblyTotalMembers > 0 ∧
  v.assemblyVotesFor ≤ v.assemblyTotalMembers ∧
  v.assemblyThresholdMet ∧
  (v.provinceApprovalRequired → v.provinceThresholdMet) ∧
  (v.affectedProvinceApprovalRequired → v.affectedProvinceApprovalObtained)

theorem section74_3_b_council_matter_trigger_requires_ncop_approval
    (v : ConstitutionalAmendmentVote)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hTrigger : v.amendmentRelatesToMatterAffectingNCOP) :
    v.provinceApprovalRequired := by
  simp [ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    hCategory, hTrigger]

theorem section74_3_b_provincial_boundary_trigger_requires_ncop_approval
    (v : ConstitutionalAmendmentVote)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hTrigger : v.altersProvincialBoundaries) :
    v.provinceApprovalRequired := by
  simp [ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    hCategory, hTrigger]

theorem section74_3_b_provincial_powers_trigger_requires_ncop_approval
    (v : ConstitutionalAmendmentVote)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hTrigger : v.altersProvincialPowers) :
    v.provinceApprovalRequired := by
  simp [ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    hCategory, hTrigger]

theorem section74_3_b_provincial_functions_trigger_requires_ncop_approval
    (v : ConstitutionalAmendmentVote)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hTrigger : v.altersProvincialFunctions) :
    v.provinceApprovalRequired := by
  simp [ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    hCategory, hTrigger]

theorem section74_3_b_provincial_institutions_trigger_requires_ncop_approval
    (v : ConstitutionalAmendmentVote)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hTrigger : v.altersProvincialInstitutions) :
    v.provinceApprovalRequired := by
  simp [ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    hCategory, hTrigger]

theorem section74_3_b_specific_provincial_matter_trigger_requires_ncop_approval
    (v : ConstitutionalAmendmentVote)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hTrigger : v.amendsProvisionDealingSpecificallyWithProvincialMatter) :
    v.provinceApprovalRequired := by
  simp [ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    hCategory, hTrigger]

theorem section74_8_specific_province_approval_is_obligatory
    (v : ConstitutionalAmendmentVote) (h : v.valid)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hTrigger : v.otherAmendmentNCOPApprovalTrigger)
    (hSpecific : v.billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces) :
    v.affectedProvinceApprovalObtained :=
  (h.2.2.2.2) ⟨hCategory, hTrigger, hSpecific⟩

theorem section74_3_other_amendment_without_listed_trigger_does_not_require_ncop_approval
    (v : ConstitutionalAmendmentVote)
    (hCategory : v.category = .otherConstitutionalProvision)
    (hNoTrigger : ¬ v.otherAmendmentNCOPApprovalTrigger) :
    ¬ v.provinceApprovalRequired := by
  simp [ConstitutionalAmendmentVote.provinceApprovalRequired,
    hCategory, hNoTrigger]

def section74_8_missing_affected_province_approval_countermodel :
    ConstitutionalAmendmentVote where
  category := .otherConstitutionalProvision
  assemblyVotesFor := 2
  assemblyTotalMembers := 3
  provincesVotingFor := 6
  totalProvinces := 9
  amendmentRelatesToMatterAffectingNCOP := False
  altersProvincialBoundaries := True
  altersProvincialPowers := False
  altersProvincialFunctions := False
  altersProvincialInstitutions := False
  amendsProvisionDealingSpecificallyWithProvincialMatter := False
  billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces := True
  affectedProvinceApprovalObtained := False

theorem section74_8_ncop_cannot_pass_without_affected_province_approval :
    ¬ section74_8_missing_affected_province_approval_countermodel.valid := by
  simp [ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet,
    section74_8_missing_affected_province_approval_countermodel]

/-- Positive witness: a section 74(3)(b) amendment concerning only a
specific province is not passed by the NCOP without that province's
legislature having approved it. -/
def section74_8_specific_province_approval_witness :
    ConstitutionalAmendmentVote where
  category := .otherConstitutionalProvision
  assemblyVotesFor := 2
  assemblyTotalMembers := 3
  provincesVotingFor := 6
  totalProvinces := 9
  amendmentRelatesToMatterAffectingNCOP := False
  altersProvincialBoundaries := True
  altersProvincialPowers := False
  altersProvincialFunctions := False
  altersProvincialInstitutions := False
  amendsProvisionDealingSpecificallyWithProvincialMatter := False
  billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces := True
  affectedProvinceApprovalObtained := True

theorem section74_8_specific_province_approval_witness_is_valid :
    section74_8_specific_province_approval_witness.valid := by
  simp [ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet,
    section74_8_specific_province_approval_witness]


/-- Section 74(3)(b): NCOP approval is required for specified amendments
affecting the Council or provincial boundaries, powers, functions,
institutions or provincial matters. -/
structure AmendmentPublicProcess where
  particularsPublishedAtLeast30DaysBeforeIntroduction : Prop
  submittedToProvincialLegislaturesForViews : Prop
  amendmentRequiresNCOPApproval : Prop
  councilPublicDebateWhereCouncilApprovalNotRequired : Prop
  notPutToAssemblyVoteWithin30DaysOfIntroductionOrTabling : Prop
  publicAndProvincialCommentsSubmittedForTabling : Prop
  containsOnlyConstitutionalAmendmentsAndConnectedMatters : Prop

/-- Section 74(4)–(8): amendment Bills contain only connected
amendment matters, require advance publication/consultation and a 30-day
cooling-off period, and obtain affected-province approval where applicable. -/
def AmendmentPublicProcess.valid (p : AmendmentPublicProcess) : Prop :=
  p.particularsPublishedAtLeast30DaysBeforeIntroduction ∧
  p.submittedToProvincialLegislaturesForViews ∧
  (¬ p.amendmentRequiresNCOPApproval →
    p.councilPublicDebateWhereCouncilApprovalNotRequired) ∧
  p.notPutToAssemblyVoteWithin30DaysOfIntroductionOrTabling ∧
  p.publicAndProvincialCommentsSubmittedForTabling ∧
  p.containsOnlyConstitutionalAmendmentsAndConnectedMatters

theorem section74_4_amendment_bill_contains_only_connected_matters
    (p : AmendmentPublicProcess) (h : p.valid) :
    p.containsOnlyConstitutionalAmendmentsAndConnectedMatters := by
  rcases h with ⟨_, _, _, _, _, hContent⟩
  exact hContent

/-- Countermodel: a constitutional amendment Bill containing an
unconnected provision is invalid even if its other process conditions
are satisfied. -/
def section74_4_unconnected_provision_countermodel :
    AmendmentPublicProcess where
  particularsPublishedAtLeast30DaysBeforeIntroduction := True
  submittedToProvincialLegislaturesForViews := True
  amendmentRequiresNCOPApproval := False
  councilPublicDebateWhereCouncilApprovalNotRequired := True
  notPutToAssemblyVoteWithin30DaysOfIntroductionOrTabling := True
  publicAndProvincialCommentsSubmittedForTabling := True
  containsOnlyConstitutionalAmendmentsAndConnectedMatters := False

theorem section74_4_unconnected_provision_is_noncompliant :
    ¬ section74_4_unconnected_provision_countermodel.valid := by
  simp [AmendmentPublicProcess.valid,
    section74_4_unconnected_provision_countermodel]

/-- Positive witness: an amendment Bill containing only constitutional
amendments and matters connected with them satisfies section 74(4), with
the other process conditions supplied independently. -/
def section74_4_connected_amendment_witness : AmendmentPublicProcess where
  particularsPublishedAtLeast30DaysBeforeIntroduction := True
  submittedToProvincialLegislaturesForViews := True
  amendmentRequiresNCOPApproval := False
  councilPublicDebateWhereCouncilApprovalNotRequired := True
  notPutToAssemblyVoteWithin30DaysOfIntroductionOrTabling := True
  publicAndProvincialCommentsSubmittedForTabling := True
  containsOnlyConstitutionalAmendmentsAndConnectedMatters := True

theorem section74_4_connected_amendment_witness_is_valid :
    section74_4_connected_amendment_witness.valid := by
  simp [AmendmentPublicProcess.valid, section74_4_connected_amendment_witness]

inductive Section74IntroductionContext where
  | assemblySitting
  | assemblyInRecess
  deriving DecidableEq, Repr

/-- Section 74(6) distinguishes written comments received from the public
from those received from provincial legislatures. -/
inductive Section74CommentOrigin where
  | publicComment
  | provincialLegislatureComment
  deriving DecidableEq, Repr

/-- Section 74(5)–(7): detailed publication, consultation, comment-tabling
and cooling-off duties. The timing origin depends on whether the Assembly
is sitting or in recess when the Bill is introduced. -/
structure Section74DetailedPublicProcess where
  amendmentVote : ConstitutionalAmendmentVote
  intendedToIntroduceUnderSection73_2 : Prop
  particularsPublishedInNationalGovernmentGazette : Prop
  particularsPublishedForPublicComment : Prop
  publicationCompliesWithAssemblyRules : Prop
  daysBetweenPublicationAndIntroduction : Nat
  particularsSubmittedToProvincialLegislaturesForViews : Prop
  submissionCompliesWithAssemblyRules : Prop
  particularsSubmittedToNCOPForPublicDebate : Prop
  submissionCompliesWithNCOPRules : Prop
  billIntroduced : Prop
  writtenCommentsReceived : Section74CommentOrigin → Prop
  writtenCommentsSubmittedToSpeakerForTabling : Section74CommentOrigin → Prop
  writtenCommentsSubmittedToNCOPChairpersonForTabling : Section74CommentOrigin → Prop
  introductionContext : Section74IntroductionContext
  daysFromIntroductionToAssemblyVote : Nat
  daysFromTablingToAssemblyVote : Nat

/-- The public-debate exception and NCOP Chairperson tabling scope derive
from the same constitutional category/trigger rule as the voting model:
subsections (1), (2), and (3)(b) require NCOP approval. -/
def Section74DetailedPublicProcess.ncopApprovalRequired
    (p : Section74DetailedPublicProcess) : Prop :=
  p.amendmentVote.provinceApprovalRequired

theorem section74_5_6_ncop_routes_share_amendment_classification
    (p : Section74DetailedPublicProcess) :
    p.ncopApprovalRequired ↔ p.amendmentVote.provinceApprovalRequired :=
  Iff.rfl

def Section74DetailedPublicProcess.valid
    (p : Section74DetailedPublicProcess) : Prop :=
  (p.intendedToIntroduceUnderSection73_2 →
    p.particularsPublishedInNationalGovernmentGazette ∧
    p.particularsPublishedForPublicComment ∧
    p.publicationCompliesWithAssemblyRules ∧
    p.daysBetweenPublicationAndIntroduction ≥ 30 ∧
    p.particularsSubmittedToProvincialLegislaturesForViews ∧
    p.submissionCompliesWithAssemblyRules) ∧
  (p.intendedToIntroduceUnderSection73_2 →
    (¬ p.ncopApprovalRequired →
      p.particularsSubmittedToNCOPForPublicDebate ∧
      p.submissionCompliesWithNCOPRules)) ∧
  (p.billIntroduced →
    ∀ source : Section74CommentOrigin, p.writtenCommentsReceived source →
      p.writtenCommentsSubmittedToSpeakerForTabling source) ∧
  (p.billIntroduced →
    ∀ source : Section74CommentOrigin, p.ncopApprovalRequired ∧ p.writtenCommentsReceived source →
      p.writtenCommentsSubmittedToNCOPChairpersonForTabling source) ∧
  (p.billIntroduced →
    match p.introductionContext with
    | .assemblySitting => p.daysFromIntroductionToAssemblyVote ≥ 30
    | .assemblyInRecess => p.daysFromTablingToAssemblyVote ≥ 30)

/-- A fully compliant non-NCOP-approval route used as the base for
independent countermodels of sections 74(5)–(7). -/
def section74_detailed_public_process_baseline : Section74DetailedPublicProcess where
  amendmentVote :=
    { category := .otherConstitutionalProvision
      assemblyVotesFor := 2
      assemblyTotalMembers := 3
      provincesVotingFor := 0
      totalProvinces := 9
      amendmentRelatesToMatterAffectingNCOP := False
      altersProvincialBoundaries := False
      altersProvincialPowers := False
      altersProvincialFunctions := False
      altersProvincialInstitutions := False
      amendsProvisionDealingSpecificallyWithProvincialMatter := False
      billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces := False
      affectedProvinceApprovalObtained := False }
  intendedToIntroduceUnderSection73_2 := True
  particularsPublishedInNationalGovernmentGazette := True
  particularsPublishedForPublicComment := True
  publicationCompliesWithAssemblyRules := True
  daysBetweenPublicationAndIntroduction := 30
  particularsSubmittedToProvincialLegislaturesForViews := True
  submissionCompliesWithAssemblyRules := True
  particularsSubmittedToNCOPForPublicDebate := True
  submissionCompliesWithNCOPRules := True
  billIntroduced := True
  writtenCommentsReceived := fun _ => True
  writtenCommentsSubmittedToSpeakerForTabling := fun _ => True
  writtenCommentsSubmittedToNCOPChairpersonForTabling := fun _ => True
  introductionContext := .assemblySitting
  daysFromIntroductionToAssemblyVote := 30
  daysFromTablingToAssemblyVote := 30

/-- A compliant route where NCOP approval is required, used to test
the distinct Chairperson tabling duty in section 74(6). -/
def section74_detailed_ncop_approval_process_baseline :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    amendmentVote :=
      { section74_detailed_public_process_baseline.amendmentVote with
        amendmentRelatesToMatterAffectingNCOP := True
        provincesVotingFor := 6 }
    particularsSubmittedToNCOPForPublicDebate := False
    submissionCompliesWithNCOPRules := False }

/-- The non-NCOP route is a positive witness for the complete detailed
publication, consultation, tabling and sitting-time process. -/
theorem section74_detailed_public_process_baseline_is_valid :
    section74_detailed_public_process_baseline.valid := by
  unfold Section74DetailedPublicProcess.valid
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hIntended
    simp [section74_detailed_public_process_baseline]
  · intro hIntended _hNoNCOP
    simp [Section74DetailedPublicProcess.ncopApprovalRequired,
      section74_detailed_public_process_baseline,
      ConstitutionalAmendmentVote.provinceApprovalRequired,
      ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]
  · intro hIntroduced source hComments
    exact True.intro
  · intro hIntroduced source hCovered
    have hNoApproval :
        ¬ section74_detailed_public_process_baseline.ncopApprovalRequired := by
      simp [Section74DetailedPublicProcess.ncopApprovalRequired,
        section74_detailed_public_process_baseline,
        ConstitutionalAmendmentVote.provinceApprovalRequired,
        ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]
    exact False.elim (hNoApproval hCovered.1)
  · intro hIntroduced
    simp [section74_detailed_public_process_baseline]


/-- When NCOP approval is required, six affirmative provinces satisfy the
Council threshold; the public-debate exception and Chairperson tabling route
remain active. -/
theorem section74_detailed_ncop_approval_process_baseline_is_valid :
    section74_detailed_ncop_approval_process_baseline.valid := by
  unfold Section74DetailedPublicProcess.valid
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hIntended
    simp [section74_detailed_ncop_approval_process_baseline,
      section74_detailed_public_process_baseline]
  · intro hIntended hNoNCOP
    simp [Section74DetailedPublicProcess.ncopApprovalRequired,
      section74_detailed_ncop_approval_process_baseline,
      section74_detailed_public_process_baseline,
      ConstitutionalAmendmentVote.provinceApprovalRequired,
      ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger] at hNoNCOP
  · intro hIntroduced source hComments
    exact True.intro
  · intro hIntroduced source hCovered
    exact True.intro
  · intro hIntroduced
    simp [section74_detailed_ncop_approval_process_baseline,
      section74_detailed_public_process_baseline]


/-- Section 74(5)(a): an intended amendment Bill cannot proceed without
Gazette publication of the proposed particulars. -/
def section74_5_missing_gazette_publication_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    particularsPublishedInNationalGovernmentGazette := False }

theorem section74_5_gazette_publication_is_required :
    ¬ section74_5_missing_gazette_publication_countermodel.valid := by
  intro h
  have hGazette : False := (h.1 True.intro).1
  exact hGazette


/-- Section 74(5)(b): intended introduction requires submission of the
proposed particulars to provincial legislatures for their views. -/
def section74_5_missing_provincial_views_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    particularsSubmittedToProvincialLegislaturesForViews := False }

theorem section74_5_provincial_views_are_required :
    ¬ section74_5_missing_provincial_views_countermodel.valid := by
  intro h
  have hViews : False := (h.1 True.intro).2.2.2.2.1
  exact hViews


/-- Section 74(5)(c): where NCOP approval is not required, the particulars
must nevertheless be submitted to the Council for public debate. -/
def section74_5_missing_ncop_public_debate_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    particularsSubmittedToNCOPForPublicDebate := False }

theorem section74_5_public_debate_is_required_when_approval_is_not :
    ¬ section74_5_missing_ncop_public_debate_countermodel.valid := by
  simp [Section74DetailedPublicProcess.valid,
    section74_5_missing_ncop_public_debate_countermodel,
    section74_detailed_public_process_baseline,
    Section74DetailedPublicProcess.ncopApprovalRequired,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]

/-- Section 74(5)(a): Gazette publication must be made for public
comment, not merely published in the correct medium. -/
def section74_5_publication_not_for_public_comment_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    particularsPublishedForPublicComment := False }

theorem section74_5_publication_must_invite_public_comment :
    ¬ section74_5_publication_not_for_public_comment_countermodel.valid := by
  intro h
  have hPublicComment : False := (h.1 True.intro).2.1
  exact hPublicComment


/-- Section 74(6)(a): received written comments must be submitted to the
Speaker for tabling when the Bill is introduced. -/
def section74_6_missing_speaker_tabling_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    writtenCommentsSubmittedToSpeakerForTabling := fun _ => False }

theorem section74_6_speaker_tabling_is_required :
    ¬ section74_6_missing_speaker_tabling_countermodel.valid := by
  intro h
  have hPublic : False :=
    h.2.2.1 True.intro Section74CommentOrigin.publicComment True.intro
  exact hPublic


/-- Independent countermodel: public comments are received but not
submitted to the Speaker for tabling. -/
def section74_6_missing_public_comments_speaker_tabling_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    writtenCommentsSubmittedToSpeakerForTabling :=
      fun source : Section74CommentOrigin => source = Section74CommentOrigin.provincialLegislatureComment }

theorem section74_6_public_comments_must_be_tabled_with_speaker :
    ¬ section74_6_missing_public_comments_speaker_tabling_countermodel.valid := by
  intro h
  have hPublic :
      Section74CommentOrigin.publicComment =
        Section74CommentOrigin.provincialLegislatureComment :=
    h.2.2.1 True.intro Section74CommentOrigin.publicComment True.intro
  cases hPublic

/-- Independent countermodel: provincial-legislature comments are received
but not submitted to the Speaker for tabling. -/
def section74_6_missing_provincial_comments_speaker_tabling_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    writtenCommentsSubmittedToSpeakerForTabling :=
      fun source : Section74CommentOrigin => source = Section74CommentOrigin.publicComment }

theorem section74_6_provincial_comments_must_be_tabled_with_speaker :
    ¬ section74_6_missing_provincial_comments_speaker_tabling_countermodel.valid := by
  intro h
  have hProvincial :
      Section74CommentOrigin.provincialLegislatureComment =
        Section74CommentOrigin.publicComment :=
    h.2.2.1 True.intro Section74CommentOrigin.provincialLegislatureComment True.intro
  cases hProvincial

/-- Section 74(6)(b): for amendments requiring NCOP approval, received
written comments must also be submitted to the Council Chairperson. -/
def section74_6_missing_ncop_chairperson_tabling_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_ncop_approval_process_baseline with
    writtenCommentsSubmittedToNCOPChairpersonForTabling := fun _ => False }

theorem section74_6_ncop_chairperson_tabling_is_required :
    ¬ section74_6_missing_ncop_chairperson_tabling_countermodel.valid := by
  intro h
  have hCovered : section74_6_missing_ncop_chairperson_tabling_countermodel.ncopApprovalRequired := by
    simp [Section74DetailedPublicProcess.ncopApprovalRequired,
      section74_6_missing_ncop_chairperson_tabling_countermodel,
      section74_detailed_ncop_approval_process_baseline,
      section74_detailed_public_process_baseline,
      ConstitutionalAmendmentVote.provinceApprovalRequired,
      ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]
  have hPublic : False :=
    h.2.2.2.1 True.intro Section74CommentOrigin.publicComment ⟨hCovered, True.intro⟩
  exact hPublic


/-- Independent countermodel: public comments are received but not
submitted to the NCOP Chairperson where Council approval is required. -/
def section74_6_missing_public_comments_chairperson_tabling_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_ncop_approval_process_baseline with
    writtenCommentsSubmittedToNCOPChairpersonForTabling :=
      fun source : Section74CommentOrigin => source = Section74CommentOrigin.provincialLegislatureComment }

theorem section74_6_public_comments_must_be_tabled_with_chairperson :
    ¬ section74_6_missing_public_comments_chairperson_tabling_countermodel.valid := by
  intro h
  have hCovered : section74_6_missing_public_comments_chairperson_tabling_countermodel.ncopApprovalRequired := by
    simp [Section74DetailedPublicProcess.ncopApprovalRequired,
      section74_6_missing_public_comments_chairperson_tabling_countermodel,
      section74_detailed_ncop_approval_process_baseline,
      section74_detailed_public_process_baseline,
      ConstitutionalAmendmentVote.provinceApprovalRequired,
      ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]
  have hPublic :
      Section74CommentOrigin.publicComment = Section74CommentOrigin.provincialLegislatureComment :=
    h.2.2.2.1 True.intro Section74CommentOrigin.publicComment ⟨hCovered, True.intro⟩
  cases hPublic

/-- Independent countermodel: provincial-legislature comments are received
but not submitted to the NCOP Chairperson where Council approval is required. -/
def section74_6_missing_provincial_comments_chairperson_tabling_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_ncop_approval_process_baseline with
    writtenCommentsSubmittedToNCOPChairpersonForTabling :=
      fun source : Section74CommentOrigin => source = Section74CommentOrigin.publicComment }

theorem section74_6_provincial_comments_must_be_tabled_with_chairperson :
    ¬ section74_6_missing_provincial_comments_chairperson_tabling_countermodel.valid := by
  intro h
  have hCovered : section74_6_missing_provincial_comments_chairperson_tabling_countermodel.ncopApprovalRequired := by
    simp [Section74DetailedPublicProcess.ncopApprovalRequired,
      section74_6_missing_provincial_comments_chairperson_tabling_countermodel,
      section74_detailed_ncop_approval_process_baseline,
      section74_detailed_public_process_baseline,
      ConstitutionalAmendmentVote.provinceApprovalRequired,
      ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]
  have hProvincial :
      Section74CommentOrigin.provincialLegislatureComment = Section74CommentOrigin.publicComment :=
    h.2.2.2.1 True.intro Section74CommentOrigin.provincialLegislatureComment ⟨hCovered, True.intro⟩
  cases hProvincial

/-- Section 74(7): a Bill introduced while the Assembly is sitting
cannot be put to a vote within the 30-day period from introduction. -/
def section74_7_sitting_vote_too_early_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    daysFromIntroductionToAssemblyVote := 29 }

theorem section74_7_sitting_vote_requires_30_days :
    ¬ section74_7_sitting_vote_too_early_countermodel.valid := by
  simp [Section74DetailedPublicProcess.valid,
    section74_7_sitting_vote_too_early_countermodel,
    section74_detailed_public_process_baseline,
    Section74DetailedPublicProcess.ncopApprovalRequired,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]

/-- Positive boundary witness: when the Assembly is in recess, a vote
exactly 30 days after tabling satisfies the distinct recess clock. -/
def section74_7_recess_exact_30_days_witness :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    introductionContext := .assemblyInRecess }

theorem section74_7_recess_exact_30_days_is_valid :
    section74_7_recess_exact_30_days_witness.valid := by
  have hBase := section74_detailed_public_process_baseline_is_valid
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hIntended
    exact hBase.1 hIntended
  · exact hBase.2.1
  · exact hBase.2.2.1
  · exact hBase.2.2.2.1
  · intro hIntroduced
    simp [section74_7_recess_exact_30_days_witness,
      section74_detailed_public_process_baseline]

/-- Section 74(7): when the Assembly is in recess, the cooling-off
period runs from tabling rather than introduction. -/
def section74_7_recess_vote_too_early_countermodel :
    Section74DetailedPublicProcess :=
  { section74_detailed_public_process_baseline with
    introductionContext := .assemblyInRecess
    daysFromTablingToAssemblyVote := 29 }

theorem section74_7_recess_vote_requires_30_days_from_tabling :
    ¬ section74_7_recess_vote_too_early_countermodel.valid := by
  simp [Section74DetailedPublicProcess.valid,
    section74_7_recess_vote_too_early_countermodel,
    section74_detailed_public_process_baseline,
    Section74DetailedPublicProcess.ncopApprovalRequired,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger]

/-- Publication and provincial-legislature consultation must precede
introduction by at least 30 days and follow the Assembly's rules. -/
theorem section74_5_publication_and_provincial_consultation_precede_introduction
    (p : Section74DetailedPublicProcess) (h : p.valid)
    (hIntended : p.intendedToIntroduceUnderSection73_2) :
    p.particularsPublishedInNationalGovernmentGazette ∧
    p.particularsPublishedForPublicComment ∧
    p.publicationCompliesWithAssemblyRules ∧
    p.daysBetweenPublicationAndIntroduction ≥ 30 ∧
    p.particularsSubmittedToProvincialLegislaturesForViews ∧
    p.submissionCompliesWithAssemblyRules :=
  h.1 hIntended

theorem section74_5_public_debate_is_required_when_ncop_approval_is_not
    (p : Section74DetailedPublicProcess) (h : p.valid)
    (hIntended : p.intendedToIntroduceUnderSection73_2)
    (hNoNCOPApproval : ¬ p.ncopApprovalRequired) :
    p.particularsSubmittedToNCOPForPublicDebate ∧
    p.submissionCompliesWithNCOPRules :=
  h.2.1 hIntended hNoNCOPApproval

theorem section74_6_written_comments_are_tabled
    (p : Section74DetailedPublicProcess) (h : p.valid)
    (hIntroduced : p.billIntroduced)
    (source : Section74CommentOrigin)
    (hComments : p.writtenCommentsReceived source) :
    p.writtenCommentsSubmittedToSpeakerForTabling source :=
  h.2.2.1 hIntroduced source hComments

theorem section74_6_covered_comments_are_tabled_with_ncop_chairperson
    (p : Section74DetailedPublicProcess) (h : p.valid)
    (hIntroduced : p.billIntroduced)
    (hCovered : p.ncopApprovalRequired)
    (source : Section74CommentOrigin)
    (hComments : p.writtenCommentsReceived source) :
    p.writtenCommentsSubmittedToNCOPChairpersonForTabling source :=
  h.2.2.2.1 hIntroduced source ⟨hCovered, hComments⟩

theorem section74_7_vote_cooling_off_period_is_at_least_30_days
    (p : Section74DetailedPublicProcess) (h : p.valid)
    (hIntroduced : p.billIntroduced) :
    (match p.introductionContext with
    | .assemblySitting => p.daysFromIntroductionToAssemblyVote ≥ 30
    | .assemblyInRecess => p.daysFromTablingToAssemblyVote ≥ 30) :=
  h.2.2.2.2 hIntroduced

def section74_7_vote_within_29_days_countermodel :
    Section74DetailedPublicProcess where
  amendmentVote :=
    { category := .otherConstitutionalProvision
      assemblyVotesFor := 2
      assemblyTotalMembers := 3
      provincesVotingFor := 6
      totalProvinces := 9
      amendmentRelatesToMatterAffectingNCOP := False
      altersProvincialBoundaries := False
      altersProvincialPowers := False
      altersProvincialFunctions := False
      altersProvincialInstitutions := False
      amendsProvisionDealingSpecificallyWithProvincialMatter := False
      billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces := False
      affectedProvinceApprovalObtained := False }
  intendedToIntroduceUnderSection73_2 := True
  particularsPublishedInNationalGovernmentGazette := True
  particularsPublishedForPublicComment := True
  publicationCompliesWithAssemblyRules := True
  daysBetweenPublicationAndIntroduction := 30
  particularsSubmittedToProvincialLegislaturesForViews := True
  submissionCompliesWithAssemblyRules := True
  particularsSubmittedToNCOPForPublicDebate := False
  submissionCompliesWithNCOPRules := False
  billIntroduced := True
  writtenCommentsReceived := fun _ => False
  writtenCommentsSubmittedToSpeakerForTabling := fun _ => False
  writtenCommentsSubmittedToNCOPChairpersonForTabling := fun _ => False
  introductionContext := .assemblySitting
  daysFromIntroductionToAssemblyVote := 29
  daysFromTablingToAssemblyVote := 30

theorem section74_7_vote_within_29_days_is_invalid :
    ¬ section74_7_vote_within_29_days_countermodel.valid := by
  simp [Section74DetailedPublicProcess.valid,
    section74_7_vote_within_29_days_countermodel]

/-- Section 74(9): a constitutional amendment passed by the Assembly
and, where applicable, the NCOP must be referred to the President for assent. -/
structure Section74AssentReferral where
  assemblyPassesBill : Prop
  ncopApprovalRequired : Prop
  ncopPassesBill : Prop
  billReferredToPresidentForAssent : Prop

def Section74AssentReferral.valid (p : Section74AssentReferral) : Prop :=
  (p.assemblyPassesBill ∧
    (¬ p.ncopApprovalRequired ∨ p.ncopPassesBill)) →
      p.billReferredToPresidentForAssent

theorem section74_9_qualifying_passed_amendment_is_referred_for_assent
    (p : Section74AssentReferral) (h : p.valid)
    (hAssemblyPassed : p.assemblyPassesBill)
    (hCouncilRoute : ¬ p.ncopApprovalRequired ∨ p.ncopPassesBill) :
    p.billReferredToPresidentForAssent :=
  h ⟨hAssemblyPassed, hCouncilRoute⟩

/-- Countermodel: a qualifying amendment Bill has passed the Assembly
and does not require NCOP approval, but is not referred to the President. -/
def section74_9_missing_assent_referral_countermodel :
    Section74AssentReferral where
  assemblyPassesBill := True
  ncopApprovalRequired := False
  ncopPassesBill := False
  billReferredToPresidentForAssent := False

theorem section74_9_qualifying_amendment_must_be_referred :
    ¬ section74_9_missing_assent_referral_countermodel.valid := by
  simp [Section74AssentReferral.valid,
    section74_9_missing_assent_referral_countermodel]

/-- Positive witness for the mandatory assent referral after both Houses
have passed an amendment on a route requiring NCOP approval. -/
def section74_9_assent_referral_with_ncop_witness : Section74AssentReferral where
  assemblyPassesBill := True
  ncopApprovalRequired := True
  ncopPassesBill := True
  billReferredToPresidentForAssent := True

theorem section74_9_assent_referral_with_ncop_witness_is_valid :
    section74_9_assent_referral_with_ncop_witness.valid := by
  simp [Section74AssentReferral.valid,
    section74_9_assent_referral_with_ncop_witness]

/-- Positive witness for the alternative route where NCOP approval is not
required: Assembly passage alone triggers referral to the President. -/
def section74_9_assent_referral_without_ncop_witness :
    Section74AssentReferral where
  assemblyPassesBill := True
  ncopApprovalRequired := False
  ncopPassesBill := False
  billReferredToPresidentForAssent := True

theorem section74_9_assent_referral_without_ncop_witness_is_valid :
    section74_9_assent_referral_without_ncop_witness.valid := by
  simp [Section74AssentReferral.valid,
    section74_9_assent_referral_without_ncop_witness]



/-- A compact fixture for testing the numerical boundaries in section 74.
All non-threshold subject-matter triggers are false; where the category
requires NCOP approval, the six-province vote is supplied explicitly. -/
def section74_threshold_fixture
    (category : AmendmentCategory) (assemblyVotes provinces : Nat) :
    ConstitutionalAmendmentVote where
  category := category
  assemblyVotesFor := assemblyVotes
  assemblyTotalMembers := 12
  provincesVotingFor := provinces
  totalProvinces := 9
  amendmentRelatesToMatterAffectingNCOP := False
  altersProvincialBoundaries := False
  altersProvincialPowers := False
  altersProvincialFunctions := False
  altersProvincialInstitutions := False
  amendsProvisionDealingSpecificallyWithProvincialMatter := False
  billOrRelevantPartConcernsOnlySpecificProvinceOrProvinces := False
  affectedProvinceApprovalObtained := False

/-- Section 74(1)(a): exactly 75% of Assembly members is sufficient
for the entrenched section 1 / section 74(1) amendment category. -/
def section74_1_exact_75_percent_boundary_witness :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .section1OrSection74Subsection1 9 6

theorem section74_1_exact_75_percent_boundary_is_valid :
    section74_1_exact_75_percent_boundary_witness.valid := by
  simp [section74_1_exact_75_percent_boundary_witness, section74_threshold_fixture,
    ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Eight of twelve is below the 75% threshold; the six-province
approval condition is independently satisfied in this countermodel. -/
def section74_1_below_75_percent_countermodel :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .section1OrSection74Subsection1 8 6

theorem section74_1_below_75_percent_is_invalid :
    ¬ section74_1_below_75_percent_countermodel.valid := by
  simp [section74_1_below_75_percent_countermodel, section74_threshold_fixture,
    ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Section 74(2)(a): exactly two thirds of Assembly members is
sufficient for a Bill amending Chapter 2. -/
def section74_2_exact_two_thirds_boundary_witness :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .billOfRightsChapter2 8 6

theorem section74_2_exact_two_thirds_boundary_is_valid :
    section74_2_exact_two_thirds_boundary_witness.valid := by
  simp [section74_2_exact_two_thirds_boundary_witness, section74_threshold_fixture,
    ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Seven of twelve is below the two-thirds threshold; the required
six-province approval is independently satisfied. -/
def section74_2_below_two_thirds_countermodel :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .billOfRightsChapter2 7 6

theorem section74_2_below_two_thirds_is_invalid :
    ¬ section74_2_below_two_thirds_countermodel.valid := by
  simp [section74_2_below_two_thirds_countermodel, section74_threshold_fixture,
    ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Section 74(1)(b) and (2)(b): six affirmative provinces meet the
NCOP threshold, with the Assembly threshold independently satisfied. -/
def section74_exact_six_provinces_boundary_witness :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .section1OrSection74Subsection1 9 6

theorem section74_exact_six_provinces_boundary_is_valid :
    section74_exact_six_provinces_boundary_witness.valid := by
  simp [section74_exact_six_provinces_boundary_witness, section74_threshold_fixture,
    ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Five affirmative provinces are insufficient even where the
Assembly has met its separate 75% threshold. -/
def section74_five_provinces_countermodel :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .section1OrSection74Subsection1 9 5

theorem section74_five_provinces_is_invalid :
    ¬ section74_five_provinces_countermodel.valid := by
  simp [section74_five_provinces_countermodel, section74_threshold_fixture,
    ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide


/-- Section 74(3)(a): exactly two thirds of the Assembly is sufficient
for an amendment to another constitutional provision where no NCOP
subject-matter trigger applies. -/
def section74_3_exact_two_thirds_boundary_witness :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .otherConstitutionalProvision 8 0

theorem section74_3_exact_two_thirds_boundary_is_valid :
    section74_3_exact_two_thirds_boundary_witness.valid := by
  simp [section74_3_exact_two_thirds_boundary_witness,
    section74_threshold_fixture, ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Seven of twelve is below the section 74(3)(a) two-thirds threshold. -/
def section74_3_below_two_thirds_countermodel :
    ConstitutionalAmendmentVote :=
  section74_threshold_fixture .otherConstitutionalProvision 7 0

theorem section74_3_below_two_thirds_is_invalid :
    ¬ section74_3_below_two_thirds_countermodel.valid := by
  simp [section74_3_below_two_thirds_countermodel,
    section74_threshold_fixture, ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Section 74(3)(b): an amendment with an NCOP subject-matter trigger
passes the Council threshold at exactly six of nine provinces. -/
def section74_3_b_exact_six_provinces_boundary_witness :
    ConstitutionalAmendmentVote :=
  { section74_threshold_fixture .otherConstitutionalProvision 8 6 with
    amendmentRelatesToMatterAffectingNCOP := True }

theorem section74_3_b_exact_six_provinces_boundary_is_valid :
    section74_3_b_exact_six_provinces_boundary_witness.valid := by
  simp [section74_3_b_exact_six_provinces_boundary_witness,
    section74_threshold_fixture, ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Five of nine provinces cannot satisfy section 74(3)(b), even where
the Assembly's separate two-thirds threshold is met. -/
def section74_3_b_five_provinces_countermodel :
    ConstitutionalAmendmentVote :=
  { section74_threshold_fixture .otherConstitutionalProvision 8 5 with
    amendmentRelatesToMatterAffectingNCOP := True }

theorem section74_3_b_five_provinces_is_invalid :
    ¬ section74_3_b_five_provinces_countermodel.valid := by
  simp [section74_3_b_five_provinces_countermodel,
    section74_threshold_fixture, ConstitutionalAmendmentVote.valid,
    ConstitutionalAmendmentVote.assemblyThresholdMet,
    ConstitutionalAmendmentVote.provinceApprovalRequired,
    ConstitutionalAmendmentVote.otherAmendmentNCOPApprovalTrigger,
    ConstitutionalAmendmentVote.affectedProvinceApprovalRequired,
    ConstitutionalAmendmentVote.provinceThresholdMet] <;> decide

/-- Section 75: ordinary Bills not affecting provinces follow the
NCOP-pass/reject/amend route and, where necessary, Assembly reconsideration. -/
inductive Section75CouncilDecision where
  | passedWithoutAmendment
  | passedWithAmendments
  | rejected
  deriving DecidableEq, Repr

structure Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure : Prop
  billSubjectToSection76Procedure : Prop
  assemblyPassedBill : Prop
  referredToNCOP : Prop
  councilDecision : Section75CouncilDecision
  billSubmittedForAssentWithoutAmendment : Prop
  assemblyReconsidersBill : Prop
  assemblyTakesCouncilAmendmentsIntoAccount : Prop
  assemblyPassesAgainWithOrWithoutAmendments : Prop
  assemblyDecidesNotToProceed : Prop
  passedBillSubmittedForAssent : Prop

/-- This process is available only to an Assembly-passed Bill outside
the section 74 and section 76 routes; such a Bill must be referred to the
NCOP before the section 75 decision sequence begins. -/
def Section75OrdinaryBillProcess.valid
    (p : Section75OrdinaryBillProcess) : Prop :=
  ¬ p.billSubjectToSection74Procedure ∧
  ¬ p.billSubjectToSection76Procedure ∧
  p.assemblyPassedBill ∧
  p.referredToNCOP ∧
  (p.councilDecision = .passedWithoutAmendment ↔
    p.billSubmittedForAssentWithoutAmendment) ∧
  ((p.councilDecision = .passedWithAmendments ∨
    p.councilDecision = .rejected) →
    p.assemblyReconsidersBill ∧
    (p.councilDecision = .passedWithAmendments →
      p.assemblyTakesCouncilAmendmentsIntoAccount) ∧
    (p.assemblyPassesAgainWithOrWithoutAmendments ∨
      p.assemblyDecidesNotToProceed) ∧
    ¬ (p.assemblyPassesAgainWithOrWithoutAmendments ∧
      p.assemblyDecidesNotToProceed)) ∧
  (p.assemblyPassesAgainWithOrWithoutAmendments →
    p.councilDecision = .passedWithAmendments ∨
      p.councilDecision = .rejected) ∧
  (p.assemblyDecidesNotToProceed →
    p.councilDecision = .passedWithAmendments ∨
      p.councilDecision = .rejected) ∧
  (p.assemblyPassesAgainWithOrWithoutAmendments →
    p.passedBillSubmittedForAssent) ∧
  (p.passedBillSubmittedForAssent →
    p.assemblyPassesAgainWithOrWithoutAmendments)

theorem section75_route_excludes_sections74_and76
    (p : Section75OrdinaryBillProcess) (h : p.valid) :
    ¬ p.billSubjectToSection74Procedure ∧
      ¬ p.billSubjectToSection76Procedure :=
  ⟨h.1, h.2.1⟩

theorem section75_assembly_passage_requires_ncop_referral
    (p : Section75OrdinaryBillProcess) (h : p.valid) :
    p.assemblyPassedBill ∧ p.referredToNCOP :=
  ⟨h.2.2.1, h.2.2.2.1⟩

/-- Countermodel: a constitutional-amendment Bill is incorrectly
routed through the ordinary section 75 procedure. -/
def section75_section74_bill_wrongly_routed_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := True
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithoutAmendment
  billSubmittedForAssentWithoutAmendment := True
  assemblyReconsidersBill := False
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := False

theorem section75_section74_bill_cannot_use_section75_route :
    ¬ section75_section74_bill_wrongly_routed_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_section74_bill_wrongly_routed_countermodel]

def section75_section76_bill_wrongly_routed_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := True
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithoutAmendment
  billSubmittedForAssentWithoutAmendment := True
  assemblyReconsidersBill := False
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := False

theorem section75_section76_bill_cannot_use_section75_route :
    ¬ section75_section76_bill_wrongly_routed_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_section76_bill_wrongly_routed_countermodel]

def section75_missing_ncop_referral_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := False
  councilDecision := .passedWithoutAmendment
  billSubmittedForAssentWithoutAmendment := True
  assemblyReconsidersBill := False
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := False

theorem section75_missing_ncop_referral_is_noncompliant :
    ¬ section75_missing_ncop_referral_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_missing_ncop_referral_countermodel]

/-- Rejection leaves no Council amendment to take into account: the Assembly
must reconsider and choose whether to pass again or discontinue the Bill,
but the amendment-consideration duty is conditional on an amended Bill. -/
def section75_rejected_bill_without_amendments_witness :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .rejected
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := True
  passedBillSubmittedForAssent := False

theorem section75_rejected_bill_without_amendments_is_compliant :
    section75_rejected_bill_without_amendments_witness.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_rejected_bill_without_amendments_witness]

/-- An amended Bill cannot be reconsidered without taking the Council's
proposed amendments into account. -/
def section75_ignores_council_amendments_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithAmendments
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := True
  passedBillSubmittedForAssent := False

theorem section75_ignoring_council_amendments_is_invalid :
    ¬ section75_ignores_council_amendments_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_ignores_council_amendments_countermodel]

/-- A Bill the Assembly has decided not to proceed with cannot be submitted
for assent through the reconsideration-passage route. -/
def section75_assent_after_discontinuance_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .rejected
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := True
  passedBillSubmittedForAssent := True

theorem section75_discontinued_bill_cannot_be_submitted_for_assent :
    ¬ section75_assent_after_discontinuance_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_assent_after_discontinuance_countermodel]

/-- Positive route: the NCOP passes an ordinary Bill without amendment,
so the Bill is submitted to the President without Assembly reconsideration. -/
def section75_council_passed_without_amendment_witness :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithoutAmendment
  billSubmittedForAssentWithoutAmendment := True
  assemblyReconsidersBill := False
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := False

theorem section75_council_passed_without_amendment_is_compliant :
    section75_council_passed_without_amendment_witness.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_council_passed_without_amendment_witness]

/-- Positive route: the NCOP proposes amendments; the Assembly reconsiders
and takes them into account, passes the Bill again and submits it for assent. -/
def section75_council_amendments_accepted_witness :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithAmendments
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := True
  assemblyPassesAgainWithOrWithoutAmendments := True
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := True

theorem section75_council_amendments_accepted_is_compliant :
    section75_council_amendments_accepted_witness.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_council_amendments_accepted_witness]

/-- Positive route: after Council rejection, the Assembly may reconsider
and pass the Bill again, with or without amendments, before assent. -/
def section75_council_rejection_followed_by_assembly_passage_witness :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .rejected
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := True
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := True

theorem section75_council_rejection_followed_by_assembly_passage_is_compliant :
    section75_council_rejection_followed_by_assembly_passage_witness.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_council_rejection_followed_by_assembly_passage_witness]

/-- Countermodel: a Bill passed by the Council without amendment is not
submitted to the President for assent. -/
def section75_missing_assent_after_unamended_council_passage_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithoutAmendment
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := False
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := False

theorem section75_unamended_council_passage_requires_assent_referral :
    ¬ section75_missing_assent_after_unamended_council_passage_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_missing_assent_after_unamended_council_passage_countermodel]

/-- Countermodel: after Council rejection, the Assembly does not reconsider
the Bill as required by section 75(1)(c). -/
def section75_rejection_without_assembly_reconsideration_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .rejected
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := False
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := False

theorem section75_rejection_requires_assembly_reconsideration :
    ¬ section75_rejection_without_assembly_reconsideration_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_rejection_without_assembly_reconsideration_countermodel]

/-- Countermodel: the Assembly purports to pass again after Council has
passed the Bill without amendment; that is not the section 75(1)(c) route. -/
def section75_unamended_council_route_cannot_reconsider_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithoutAmendment
  billSubmittedForAssentWithoutAmendment := True
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := True
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := True

theorem section75_reconsideration_is_exclusive_to_rejected_or_amended_route :
    ¬ section75_unamended_council_route_cannot_reconsider_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_unamended_council_route_cannot_reconsider_countermodel]


/-- Countermodel: the Council proposes amendments, but the Assembly does
not reconsider the Bill before choosing to discontinue it. -/
def section75_amended_bill_without_assembly_reconsideration_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .passedWithAmendments
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := False
  assemblyTakesCouncilAmendmentsIntoAccount := True
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := True
  passedBillSubmittedForAssent := False

theorem section75_amended_bill_requires_assembly_reconsideration :
    ¬ section75_amended_bill_without_assembly_reconsideration_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_amended_bill_without_assembly_reconsideration_countermodel]

/-- Countermodel: the Council rejects the Bill, yet the Assembly submits it
through the route reserved for a Bill passed without Council amendment. -/
def section75_assent_without_unamended_council_passage_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .rejected
  billSubmittedForAssentWithoutAmendment := True
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := False
  assemblyDecidesNotToProceed := True
  passedBillSubmittedForAssent := False

theorem section75_assent_without_unamended_council_passage_is_invalid :
    ¬ section75_assent_without_unamended_council_passage_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_assent_without_unamended_council_passage_countermodel]

/-- Countermodel: after reconsideration, the Assembly passes the Bill
again but it is not submitted to the President for assent. -/
def section75_missing_assent_after_assembly_passage_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .rejected
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := True
  assemblyDecidesNotToProceed := False
  passedBillSubmittedForAssent := False

theorem section75_assembly_passage_under_paragraph_c_requires_assent :
    ¬ section75_missing_assent_after_assembly_passage_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_missing_assent_after_assembly_passage_countermodel]

/-- Countermodel: the Assembly both passes again and decides not to proceed.
Those outcomes are mutually exclusive. -/
def section75_conflicting_assembly_responses_countermodel :
    Section75OrdinaryBillProcess where
  billSubjectToSection74Procedure := False
  billSubjectToSection76Procedure := False
  assemblyPassedBill := True
  referredToNCOP := True
  councilDecision := .rejected
  billSubmittedForAssentWithoutAmendment := False
  assemblyReconsidersBill := True
  assemblyTakesCouncilAmendmentsIntoAccount := False
  assemblyPassesAgainWithOrWithoutAmendments := True
  assemblyDecidesNotToProceed := True
  passedBillSubmittedForAssent := True

theorem section75_assembly_responses_must_be_exclusive :
    ¬ section75_conflicting_assembly_responses_countermodel.valid := by
  simp [Section75OrdinaryBillProcess.valid,
    section75_conflicting_assembly_responses_countermodel]
/-- Section 76 applicability includes Schedule 4 Bills and the enumerated
constitutional/statutory subjects, as well as specified financial Bills. -/
structure Section76Applicability where
  schedule4FunctionalAreaBill : Prop
  legislationUnderSection65_2 : Prop
  legislationUnderSection163 : Prop
  legislationUnderSection182 : Prop
  legislationUnderSection195_3_or_4 : Prop
  legislationUnderSection196 : Prop
  legislationUnderSection197 : Prop
  legislationUnderSection44_2_or_220_3 : Prop
  chapter13BillAffectingProvincialFinancialInterests : Prop
  legislationUnderSection42_6 : Prop
  billIsMoneyBill : Prop

def Section76Applicability.required (a : Section76Applicability) : Prop :=
  ¬ a.billIsMoneyBill ∧
  (a.schedule4FunctionalAreaBill ∨
    a.legislationUnderSection65_2 ∨
    a.legislationUnderSection163 ∨
    a.legislationUnderSection182 ∨
    a.legislationUnderSection195_3_or_4 ∨
    a.legislationUnderSection196 ∨
    a.legislationUnderSection197 ∨
    a.legislationUnderSection44_2_or_220_3 ∨
    a.chapter13BillAffectingProvincialFinancialInterests ∨
    a.legislationUnderSection42_6)

/-- The common subsection (3) trigger set. These Bills may use either
subsection (1) or subsection (2), subject to the more specific routing
requirements in subsections (4) and (5). -/
def Section76Applicability.subsectionThreeTriggers
    (a : Section76Applicability) : Prop :=
  a.schedule4FunctionalAreaBill ∨
    a.legislationUnderSection65_2 ∨
    a.legislationUnderSection163 ∨
    a.legislationUnderSection182 ∨
    a.legislationUnderSection195_3_or_4 ∨
    a.legislationUnderSection196 ∨
    a.legislationUnderSection197

/-- The additional subsection (4) triggers mandate the subsection (1)
procedure. -/
def Section76Applicability.subsectionFourTriggers
    (a : Section76Applicability) : Prop :=
  a.legislationUnderSection44_2_or_220_3 ∨
    a.chapter13BillAffectingProvincialFinancialInterests

/-- Section 76(5) also mandates the subsection (1) procedure. -/
def Section76Applicability.subsectionFiveTrigger
    (a : Section76Applicability) : Prop :=
  a.legislationUnderSection42_6

/-- Bills in the union of subsections (3), (4) and (5) use subsection (1)
when introduced in the National Assembly. -/
def Section76Applicability.requiredUnderSubsectionOne
    (a : Section76Applicability) : Prop :=
  ¬ a.billIsMoneyBill ∧
    (a.subsectionThreeTriggers ∨
      a.subsectionFourTriggers ∨ a.subsectionFiveTrigger)

/-- Subsection (2) is available for subsection (3) Bills only where no
more specific subsection (4) or (5) trigger mandates subsection (1). -/
def Section76Applicability.requiredUnderSubsectionTwo
    (a : Section76Applicability) : Prop :=
  ¬ a.billIsMoneyBill ∧
    a.subsectionThreeTriggers ∧
    ¬ a.subsectionFourTriggers ∧
    ¬ a.subsectionFiveTrigger

theorem section76_3_schedule4_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSchedule4 : a.schedule4FunctionalAreaBill) : a.required := by
  exact ⟨hNotMoney, Or.inl hSchedule4⟩

theorem section76_3_section65_2_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSection65 : a.legislationUnderSection65_2) : a.required := by
  exact ⟨hNotMoney, Or.inr (Or.inl hSection65)⟩

theorem section76_3_section163_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSection163 : a.legislationUnderSection163) : a.required := by
  exact ⟨hNotMoney, Or.inr (Or.inr (Or.inl hSection163))⟩

theorem section76_3_section182_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSection182 : a.legislationUnderSection182) : a.required := by
  exact ⟨hNotMoney, Or.inr (Or.inr (Or.inr (Or.inl hSection182)))⟩

theorem section76_3_section195_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSection195 : a.legislationUnderSection195_3_or_4) : a.required := by
  exact ⟨hNotMoney, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hSection195))))⟩

theorem section76_3_section196_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSection196 : a.legislationUnderSection196) : a.required := by
  exact ⟨hNotMoney, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hSection196)))))⟩

theorem section76_3_section197_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSection197 : a.legislationUnderSection197) : a.required := by
  exact ⟨hNotMoney, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hSection197))))))⟩

theorem section76_4_a_bill_uses_provincial_bill_procedure
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hListedLegislation : a.legislationUnderSection44_2_or_220_3) :
    a.required := by
  exact ⟨hNotMoney,
    Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
      (Or.inr (Or.inl hListedLegislation)))))))⟩

/-- Section 76(4)(b), as substituted by the Eleventh Amendment: a Chapter 13
Bill is routed through section 76 where it includes any provision affecting
the financial interests of the provincial sphere. -/
theorem section76_chapter13_bill_with_provincial_financial_provision_uses_section76
    (a : Section76Applicability)
    (hNotMoneyBill : ¬ a.billIsMoneyBill)
    (hAffectsProvincialFinancialInterests :
      a.chapter13BillAffectingProvincialFinancialInterests) :
    a.required := by
  exact ⟨hNotMoneyBill,
    Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
      (Or.inr (Or.inr (Or.inl hAffectsProvincialFinancialInterests))))))))⟩

theorem section76_5_section42_6_bill_uses_subsection_one
    (a : Section76Applicability) (hNotMoney : ¬ a.billIsMoneyBill)
    (hSection42_6 : a.legislationUnderSection42_6) : a.required := by
  exact ⟨hNotMoney,
    Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
      (Or.inr (Or.inr (Or.inr hSection42_6))))))))⟩

/-- Money Bills are excluded from section 76 even if they fall within a
Schedule 4 functional area or another listed subject-matter trigger. -/
def section76_money_bill_exclusion_countermodel : Section76Applicability where
  schedule4FunctionalAreaBill := True
  legislationUnderSection65_2 := False
  legislationUnderSection163 := False
  legislationUnderSection182 := False
  legislationUnderSection195_3_or_4 := False
  legislationUnderSection196 := False
  legislationUnderSection197 := False
  legislationUnderSection44_2_or_220_3 := False
  chapter13BillAffectingProvincialFinancialInterests := False
  legislationUnderSection42_6 := False
  billIsMoneyBill := True

theorem section76_money_bill_is_excluded_even_if_schedule4 :
    ¬ section76_money_bill_exclusion_countermodel.required := by
  simp [Section76Applicability.required,
    section76_money_bill_exclusion_countermodel]

/-- A Chapter 13 Bill with no provision affecting provincial financial
interests does not trigger section 76(4)(b) by that paragraph alone. -/
def section76_chapter13_nonfinancial_bill_countermodel : Section76Applicability where
  schedule4FunctionalAreaBill := False
  legislationUnderSection65_2 := False
  legislationUnderSection163 := False
  legislationUnderSection182 := False
  legislationUnderSection195_3_or_4 := False
  legislationUnderSection196 := False
  legislationUnderSection197 := False
  legislationUnderSection44_2_or_220_3 := False
  chapter13BillAffectingProvincialFinancialInterests := False
  legislationUnderSection42_6 := False
  billIsMoneyBill := False

theorem section76_chapter13_nonfinancial_bill_does_not_trigger_76_4_b :
    ¬ section76_chapter13_nonfinancial_bill_countermodel.required := by
  simp [Section76Applicability.required,
    section76_chapter13_nonfinancial_bill_countermodel]

/-- The House receiving a section 76 Bill has three possible
dispositions before the Bill either proceeds to assent or mediation. -/
inductive Section76ReceivingHouseDecision where
  | passesWithoutAmendment
  | passesWithAmendments
  | rejects
  deriving DecidableEq, Repr

/-- Initial section 76 House-to-House procedure. The process is parameterised
by the originating House: an Assembly-originated Bill is referred to the
NCOP under subsection (1), while an NCOP-originated Bill is referred to the
Assembly under subsection (2). Mediation outcomes are modelled separately
by Section76BillMediation. -/
structure Section76InitialBillProcess where
  applicability : Section76Applicability
  originatedInNationalAssembly : Bool
  initialHousePassedBill : Prop
  billReferredToNCOP : Prop
  billReferredToAssembly : Prop
  receivingHouseDecision : Section76ReceivingHouseDecision
  unamendedBillSubmittedForAssent : Prop
  amendedBillReferredToOriginatingHouse : Prop
  originatingHousePassesAmendedBill : Prop
  originatingHouseRefusesAmendedBill : Prop
  amendedBillSubmittedForAssent : Prop
  originalBillReferredToMediation : Prop
  amendedBillReferredToMediation : Prop
  submittedToPresidentForAssent : Prop

def Section76InitialBillProcess.valid
    (p : Section76InitialBillProcess) : Prop :=
  p.applicability.required ∧
  (if p.originatedInNationalAssembly then
    p.applicability.requiredUnderSubsectionOne ∧
      p.billReferredToNCOP ∧ ¬ p.billReferredToAssembly
  else
    p.applicability.requiredUnderSubsectionTwo ∧
      p.billReferredToAssembly ∧ ¬ p.billReferredToNCOP) ∧
  p.initialHousePassedBill ∧
  match p.receivingHouseDecision with
  | .passesWithoutAmendment =>
      p.unamendedBillSubmittedForAssent ∧
      ¬ p.amendedBillReferredToOriginatingHouse ∧
      ¬ p.originatingHousePassesAmendedBill ∧
      ¬ p.originatingHouseRefusesAmendedBill ∧
      ¬ p.amendedBillSubmittedForAssent ∧
      ¬ p.originalBillReferredToMediation ∧
      ¬ p.amendedBillReferredToMediation ∧
      p.submittedToPresidentForAssent
  | .passesWithAmendments =>
      ¬ p.unamendedBillSubmittedForAssent ∧
      p.amendedBillReferredToOriginatingHouse ∧
      (p.originatingHousePassesAmendedBill ∨
        p.originatingHouseRefusesAmendedBill) ∧
      ¬ (p.originatingHousePassesAmendedBill ∧
        p.originatingHouseRefusesAmendedBill) ∧
      (p.originatingHousePassesAmendedBill →
        p.amendedBillSubmittedForAssent ∧
          p.submittedToPresidentForAssent ∧
          ¬ p.originalBillReferredToMediation ∧
          ¬ p.amendedBillReferredToMediation) ∧
      (p.originatingHouseRefusesAmendedBill →
        ¬ p.amendedBillSubmittedForAssent ∧
          ¬ p.submittedToPresidentForAssent ∧
          p.originalBillReferredToMediation ∧
          p.amendedBillReferredToMediation)
  | .rejects =>
      ¬ p.unamendedBillSubmittedForAssent ∧
      ¬ p.amendedBillReferredToOriginatingHouse ∧
      ¬ p.originatingHousePassesAmendedBill ∧
      ¬ p.originatingHouseRefusesAmendedBill ∧
      ¬ p.amendedBillSubmittedForAssent ∧
      p.originalBillReferredToMediation ∧
      ¬ p.amendedBillReferredToMediation ∧
      ¬ p.submittedToPresidentForAssent

/-- A Schedule 4 non-money Bill is the common positive applicability witness
for both initial section 76 routes. -/
def section76_schedule4_non_money_applicability_witness :
    Section76Applicability where
  schedule4FunctionalAreaBill := True
  legislationUnderSection65_2 := False
  legislationUnderSection163 := False
  legislationUnderSection182 := False
  legislationUnderSection195_3_or_4 := False
  legislationUnderSection196 := False
  legislationUnderSection197 := False
  legislationUnderSection44_2_or_220_3 := False
  chapter13BillAffectingProvincialFinancialInterests := False
  legislationUnderSection42_6 := False
  billIsMoneyBill := False

/-- Section 76(4)(a): legislation envisaged in section 44(2) or
220(3) is specifically routed through subsection (1). -/
def section76_4_a_subsection_one_only_applicability_witness :
    Section76Applicability where
  schedule4FunctionalAreaBill := False
  legislationUnderSection65_2 := False
  legislationUnderSection163 := False
  legislationUnderSection182 := False
  legislationUnderSection195_3_or_4 := False
  legislationUnderSection196 := False
  legislationUnderSection197 := False
  legislationUnderSection44_2_or_220_3 := True
  chapter13BillAffectingProvincialFinancialInterests := False
  legislationUnderSection42_6 := False
  billIsMoneyBill := False

theorem section76_4_a_requires_subsection_one_only :
    section76_4_a_subsection_one_only_applicability_witness.requiredUnderSubsectionOne ∧
    ¬ section76_4_a_subsection_one_only_applicability_witness.requiredUnderSubsectionTwo := by
  simp [Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_4_a_subsection_one_only_applicability_witness]

/-- Section 76(4)(b): a Chapter 13 Bill is specifically routed through
subsection (1) when it affects provincial financial interests. -/
def section76_4_b_subsection_one_only_applicability_witness :
    Section76Applicability where
  schedule4FunctionalAreaBill := False
  legislationUnderSection65_2 := False
  legislationUnderSection163 := False
  legislationUnderSection182 := False
  legislationUnderSection195_3_or_4 := False
  legislationUnderSection196 := False
  legislationUnderSection197 := False
  legislationUnderSection44_2_or_220_3 := False
  chapter13BillAffectingProvincialFinancialInterests := True
  legislationUnderSection42_6 := False
  billIsMoneyBill := False

theorem section76_4_b_requires_subsection_one_only :
    section76_4_b_subsection_one_only_applicability_witness.requiredUnderSubsectionOne ∧
    ¬ section76_4_b_subsection_one_only_applicability_witness.requiredUnderSubsectionTwo := by
  simp [Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_4_b_subsection_one_only_applicability_witness]

/-- Section 76(5): a section 42(6) Bill is specifically routed through
subsection (1), not subsection (2). -/
def section76_5_subsection_one_only_applicability_witness :
    Section76Applicability where
  schedule4FunctionalAreaBill := False
  legislationUnderSection65_2 := False
  legislationUnderSection163 := False
  legislationUnderSection182 := False
  legislationUnderSection195_3_or_4 := False
  legislationUnderSection196 := False
  legislationUnderSection197 := False
  legislationUnderSection44_2_or_220_3 := False
  chapter13BillAffectingProvincialFinancialInterests := False
  legislationUnderSection42_6 := True
  billIsMoneyBill := False

theorem section76_5_requires_subsection_one_only :
    section76_5_subsection_one_only_applicability_witness.requiredUnderSubsectionOne ∧
    ¬ section76_5_subsection_one_only_applicability_witness.requiredUnderSubsectionTwo := by
  simp [Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_5_subsection_one_only_applicability_witness]

theorem section76_3_schedule4_trigger_supports_both_initial_routes :
    section76_schedule4_non_money_applicability_witness.requiredUnderSubsectionOne ∧
    section76_schedule4_non_money_applicability_witness.requiredUnderSubsectionTwo := by
  simp [Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_schedule4_non_money_applicability_witness]

theorem section76_money_bill_excluded_from_both_initial_routes :
    ¬ section76_money_bill_exclusion_countermodel.requiredUnderSubsectionOne ∧
    ¬ section76_money_bill_exclusion_countermodel.requiredUnderSubsectionTwo := by
  simp [Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_money_bill_exclusion_countermodel]

/-- A subsection (4)(a) Bill is compliant when introduced through the
subsection (1) Assembly-to-NCOP route. -/
def section76_4_a_assembly_originated_route_witness :
    Section76InitialBillProcess where
  applicability := section76_4_a_subsection_one_only_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithoutAmendment
  unamendedBillSubmittedForAssent := True
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_4_a_subsection_one_route_is_valid :
    section76_4_a_assembly_originated_route_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_4_a_assembly_originated_route_witness,
    section76_4_a_subsection_one_only_applicability_witness]

/-- Countermodel: a subsection (4)(a)-only Bill is incorrectly routed
through subsection (2), although subsection (4) mandates subsection (1). -/
def section76_4_a_wrong_subsection_two_route_countermodel :
    Section76InitialBillProcess where
  applicability := section76_4_a_subsection_one_only_applicability_witness
  originatedInNationalAssembly := False
  initialHousePassedBill := True
  billReferredToNCOP := False
  billReferredToAssembly := True
  receivingHouseDecision := .passesWithoutAmendment
  unamendedBillSubmittedForAssent := True
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_4_a_bill_cannot_use_subsection_two_route :
    ¬ section76_4_a_wrong_subsection_two_route_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_4_a_wrong_subsection_two_route_countermodel,
    section76_4_a_subsection_one_only_applicability_witness]

/-- Section 76(1)(b): an Assembly-originated Bill passed by the NCOP
without amendment proceeds directly to the President. -/
def section76_1_council_passes_without_amendment_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithoutAmendment
  unamendedBillSubmittedForAssent := True
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_1_council_passes_without_amendment_is_valid :
    section76_1_council_passes_without_amendment_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_1_council_passes_without_amendment_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Section 76(1)(c): the NCOP-amended Bill is referred to the Assembly;
the Assembly passes it and the amended Bill is submitted for assent. -/
def section76_1_council_amended_bill_assembly_passes_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := True
  originatingHousePassesAmendedBill := True
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := True
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_1_council_amended_bill_assembly_passes_is_valid :
    section76_1_council_amended_bill_assembly_passes_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_1_council_amended_bill_assembly_passes_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Section 76(1)(d): if the NCOP rejects the Bill, the original Bill is
referred to the Mediation Committee. -/
def section76_1_council_rejects_mediation_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .rejects
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := True
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := False

theorem section76_1_council_rejects_mediation_is_valid :
    section76_1_council_rejects_mediation_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_1_council_rejects_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Section 76(1)(d): if the Assembly refuses the NCOP-amended Bill, both
the original Bill and the amended Bill are referred to mediation. -/
def section76_1_assembly_refuses_council_amendments_mediation_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := True
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := True
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := True
  amendedBillReferredToMediation := True
  submittedToPresidentForAssent := False

theorem section76_1_assembly_refuses_council_amendments_mediation_is_valid :
    section76_1_assembly_refuses_council_amendments_mediation_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_1_assembly_refuses_council_amendments_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Section 76(2)(b): an NCOP-originated Bill passed by the Assembly
without amendment proceeds directly to the President. -/
def section76_2_assembly_passes_without_amendment_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := False
  initialHousePassedBill := True
  billReferredToNCOP := False
  billReferredToAssembly := True
  receivingHouseDecision := .passesWithoutAmendment
  unamendedBillSubmittedForAssent := True
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_2_assembly_passes_without_amendment_is_valid :
    section76_2_assembly_passes_without_amendment_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_2_assembly_passes_without_amendment_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Section 76(2)(c): the Assembly-amended Bill is referred to the NCOP;
the NCOP passes it and the amended Bill is submitted for assent. -/
def section76_2_assembly_amended_bill_council_passes_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := False
  initialHousePassedBill := True
  billReferredToNCOP := False
  billReferredToAssembly := True
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := True
  originatingHousePassesAmendedBill := True
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := True
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_2_assembly_amended_bill_council_passes_is_valid :
    section76_2_assembly_amended_bill_council_passes_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_2_assembly_amended_bill_council_passes_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Section 76(2)(d): if the Assembly rejects the Bill, the original Bill
is referred to the Mediation Committee. -/
def section76_2_assembly_rejects_mediation_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := False
  initialHousePassedBill := True
  billReferredToNCOP := False
  billReferredToAssembly := True
  receivingHouseDecision := .rejects
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := True
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := False

theorem section76_2_assembly_rejects_mediation_is_valid :
    section76_2_assembly_rejects_mediation_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_2_assembly_rejects_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Section 76(2)(d): if the NCOP refuses the Assembly-amended Bill, both
the original Bill and the amended Bill are referred to mediation. -/
def section76_2_council_refuses_assembly_amendments_mediation_witness :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := False
  initialHousePassedBill := True
  billReferredToNCOP := False
  billReferredToAssembly := True
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := True
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := True
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := True
  amendedBillReferredToMediation := True
  submittedToPresidentForAssent := False

theorem section76_2_council_refuses_assembly_amendments_mediation_is_valid :
    section76_2_council_refuses_assembly_amendments_mediation_witness.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_2_council_refuses_assembly_amendments_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: an Assembly-originated Bill is not referred to the NCOP
as subsection (1) requires. -/
def section76_1_missing_ncop_referral_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := False
  billReferredToAssembly := True
  receivingHouseDecision := .passesWithoutAmendment
  unamendedBillSubmittedForAssent := True
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_1_requires_referral_to_ncop :
    ¬ section76_1_missing_ncop_referral_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_1_missing_ncop_referral_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: an NCOP-originated Bill is not referred to the Assembly
as subsection (2) requires. -/
def section76_2_missing_assembly_referral_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := False
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithoutAmendment
  unamendedBillSubmittedForAssent := True
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_2_requires_referral_to_assembly :
    ¬ section76_2_missing_assembly_referral_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_2_missing_assembly_referral_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: a receiving House passes a Bill without amendment but
the mandatory assent submission is omitted. -/
def section76_unamended_pass_without_assent_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithoutAmendment
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := False

theorem section76_unamended_pass_requires_assent_submission :
    ¬ section76_unamended_pass_without_assent_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_unamended_pass_without_assent_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: an amended Bill is not referred back to the originating
House after the receiving House passes it with amendments. -/
def section76_amended_bill_not_referred_back_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := True
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := True
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_amended_bill_requires_referral_to_originating_house :
    ¬ section76_amended_bill_not_referred_back_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_amended_bill_not_referred_back_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: the originating House passes the amended Bill,
but the Bill is not submitted to the President for assent. -/
def section76_amended_bill_passed_without_assent_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := True
  originatingHousePassesAmendedBill := True
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := False

theorem section76_amended_bill_passage_requires_assent :
    ¬ section76_amended_bill_passed_without_assent_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_amended_bill_passed_without_assent_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: the originating House both passes and refuses the
amended Bill; those responses are mutually exclusive. -/
def section76_conflicting_originating_house_responses_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := True
  originatingHousePassesAmendedBill := True
  originatingHouseRefusesAmendedBill := True
  amendedBillSubmittedForAssent := True
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := True

theorem section76_originating_house_responses_are_exclusive :
    ¬ section76_conflicting_originating_house_responses_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_conflicting_originating_house_responses_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: rejection is not followed by referral of the original
Bill to the Mediation Committee. -/
def section76_rejected_bill_not_referred_to_mediation_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .rejects
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := False
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := False
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := False
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := False

theorem section76_rejection_requires_mediation_referral :
    ¬ section76_rejected_bill_not_referred_to_mediation_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_rejected_bill_not_referred_to_mediation_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: after the originating House refuses an amended Bill,
the original Bill is referred to mediation but the amended Bill is omitted. -/
def section76_refused_amended_bill_missing_mediation_countermodel :
    Section76InitialBillProcess where
  applicability := section76_schedule4_non_money_applicability_witness
  originatedInNationalAssembly := True
  initialHousePassedBill := True
  billReferredToNCOP := True
  billReferredToAssembly := False
  receivingHouseDecision := .passesWithAmendments
  unamendedBillSubmittedForAssent := False
  amendedBillReferredToOriginatingHouse := True
  originatingHousePassesAmendedBill := False
  originatingHouseRefusesAmendedBill := True
  amendedBillSubmittedForAssent := False
  originalBillReferredToMediation := True
  amendedBillReferredToMediation := False
  submittedToPresidentForAssent := False

theorem section76_refused_amended_bill_requires_both_versions_in_mediation :
    ¬ section76_refused_amended_bill_missing_mediation_countermodel.valid := by
  simp [Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_refused_amended_bill_missing_mediation_countermodel,
    section76_schedule4_non_money_applicability_witness]

/-- The section 42(6) Bill route is subject to the section 76(1) procedure;
the distinct voting modifications are modelled below. -/
inductive Section76MediationAssemblyRoute where
  | subsection1_g_or_h
  | subsection1_e_i_or_j
  deriving DecidableEq, Repr

structure Section76ConstitutionalOfficeBearerVote where
  billEnvisagedInSection42_6 : Prop
  assemblyBillPassedOnInitialVote : Prop
  initialVotesFor : Nat
  initialTotalMembers : Nat
  mediationCommitteeRoute : Section76MediationAssemblyRoute
  assemblyBillPassedAfterMediationReferral : Prop
  mediationVotesFor : Nat
  mediationTotalMembers : Nat

def Section76ConstitutionalOfficeBearerVote.valid
    (v : Section76ConstitutionalOfficeBearerVote) : Prop :=
  v.initialVotesFor ≤ v.initialTotalMembers ∧
  v.initialTotalMembers > 0 ∧
  v.mediationVotesFor ≤ v.mediationTotalMembers ∧
  v.mediationTotalMembers > 0 ∧
  (v.billEnvisagedInSection42_6 ∧ v.assemblyBillPassedOnInitialVote →
    2 * v.initialVotesFor > v.initialTotalMembers) ∧
  (v.billEnvisagedInSection42_6 ∧ v.assemblyBillPassedAfterMediationReferral →
    match v.mediationCommitteeRoute with
    | .subsection1_g_or_h =>
        2 * v.mediationVotesFor > v.mediationTotalMembers
    | .subsection1_e_i_or_j =>
        3 * v.mediationVotesFor ≥ 2 * v.mediationTotalMembers)

theorem section76_5_section42_6_initial_passage_requires_member_majority
    (v : Section76ConstitutionalOfficeBearerVote) (h : v.valid)
    (hCovered : v.billEnvisagedInSection42_6)
    (hPassed : v.assemblyBillPassedOnInitialVote) :
    2 * v.initialVotesFor > v.initialTotalMembers :=
  h.2.2.2.2.1 ⟨hCovered, hPassed⟩

/-- Eliminate the route equality first, so the dependent voting match reduces
to the subsection 76(1)(g)/(h) majority branch. -/
theorem section76_5_g_h_mediation_passage_requires_member_majority
    (v : Section76ConstitutionalOfficeBearerVote) (h : v.valid)
    (hCovered : v.billEnvisagedInSection42_6)
    (hPassed : v.assemblyBillPassedAfterMediationReferral)
    (hRoute : v.mediationCommitteeRoute = .subsection1_g_or_h) :
    2 * v.mediationVotesFor > v.mediationTotalMembers := by
  have hThreshold := h.2.2.2.2.2 ⟨hCovered, hPassed⟩
  cases route : v.mediationCommitteeRoute with
  | subsection1_g_or_h =>
      simpa [route] using hThreshold
  | subsection1_e_i_or_j =>
      simp [route] at hRoute

/-- Eliminate the route equality first, so the dependent voting match reduces
to the subsection 76(1)(e)/(i)/(j) two-thirds branch. -/
theorem section76_5_e_i_j_mediation_passage_requires_two_thirds
    (v : Section76ConstitutionalOfficeBearerVote) (h : v.valid)
    (hCovered : v.billEnvisagedInSection42_6)
    (hPassed : v.assemblyBillPassedAfterMediationReferral)
    (hRoute : v.mediationCommitteeRoute = .subsection1_e_i_or_j) :
    3 * v.mediationVotesFor ≥ 2 * v.mediationTotalMembers := by
  have hThreshold := h.2.2.2.2.2 ⟨hCovered, hPassed⟩
  cases route : v.mediationCommitteeRoute with
  | subsection1_g_or_h =>
      simp [route] at hRoute
  | subsection1_e_i_or_j =>
      simpa [route] using hThreshold

def section76_5_initial_bare_majority_countermodel :
    Section76ConstitutionalOfficeBearerVote where
  billEnvisagedInSection42_6 := True
  assemblyBillPassedOnInitialVote := True
  initialVotesFor := 5
  initialTotalMembers := 10
  mediationCommitteeRoute := .subsection1_g_or_h
  assemblyBillPassedAfterMediationReferral := False
  mediationVotesFor := 0
  mediationTotalMembers := 10

theorem section76_5_initial_passage_without_majority_is_invalid :
    ¬ section76_5_initial_bare_majority_countermodel.valid := by
  intro h
  simp [Section76ConstitutionalOfficeBearerVote.valid,
    section76_5_initial_bare_majority_countermodel] at h

def section76_5_g_h_mediation_bare_majority_countermodel :
    Section76ConstitutionalOfficeBearerVote where
  billEnvisagedInSection42_6 := True
  assemblyBillPassedOnInitialVote := False
  initialVotesFor := 0
  initialTotalMembers := 10
  mediationCommitteeRoute := .subsection1_g_or_h
  assemblyBillPassedAfterMediationReferral := True
  mediationVotesFor := 5
  mediationTotalMembers := 10

theorem section76_5_g_h_mediation_without_majority_is_invalid :
    ¬ section76_5_g_h_mediation_bare_majority_countermodel.valid := by
  intro h
  simp [Section76ConstitutionalOfficeBearerVote.valid,
    section76_5_g_h_mediation_bare_majority_countermodel] at h

def section76_5_e_i_j_mediation_below_two_thirds_countermodel :
    Section76ConstitutionalOfficeBearerVote where
  billEnvisagedInSection42_6 := True
  assemblyBillPassedOnInitialVote := False
  initialVotesFor := 0
  initialTotalMembers := 10
  mediationCommitteeRoute := .subsection1_e_i_or_j
  assemblyBillPassedAfterMediationReferral := True
  mediationVotesFor := 6
  mediationTotalMembers := 10

theorem section76_5_e_i_j_mediation_below_two_thirds_is_invalid :
    ¬ section76_5_e_i_j_mediation_below_two_thirds_countermodel.valid := by
  intro h
  simp [Section76ConstitutionalOfficeBearerVote.valid,
    section76_5_e_i_j_mediation_below_two_thirds_countermodel] at h

/-- Section 76(5)(a): six of ten Assembly members is the smallest
integer majority and satisfies the initial section 42(6) vote threshold. -/
def section76_5_initial_member_majority_witness :
    Section76ConstitutionalOfficeBearerVote where
  billEnvisagedInSection42_6 := True
  initialVotesFor := 6
  initialTotalMembers := 10
  mediationVotesFor := 0
  mediationTotalMembers := 10
  assemblyBillPassedOnInitialVote := True
  mediationCommitteeRoute := .subsection1_g_or_h
  assemblyBillPassedAfterMediationReferral := False

theorem section76_5_initial_member_majority_is_valid :
    section76_5_initial_member_majority_witness.valid := by
  simp [Section76ConstitutionalOfficeBearerVote.valid,
    section76_5_initial_member_majority_witness]

/-- Section 76(5)(b): the subsection (1)(g)/(h) mediation route retains
the strict majority-of-members threshold. -/
def section76_5_g_h_member_majority_witness :
    Section76ConstitutionalOfficeBearerVote where
  billEnvisagedInSection42_6 := True
  initialVotesFor := 0
  initialTotalMembers := 10
  mediationVotesFor := 6
  mediationTotalMembers := 10
  assemblyBillPassedOnInitialVote := False
  mediationCommitteeRoute := .subsection1_g_or_h
  assemblyBillPassedAfterMediationReferral := True

theorem section76_5_g_h_member_majority_is_valid :
    section76_5_g_h_member_majority_witness.valid := by
  simp [Section76ConstitutionalOfficeBearerVote.valid,
    section76_5_g_h_member_majority_witness]

/-- Section 76(5)(b): six of nine is the exact two-thirds boundary for
the subsection (1)(e)/(i)/(j) mediation route. -/
def section76_5_e_i_j_exact_two_thirds_witness :
    Section76ConstitutionalOfficeBearerVote where
  billEnvisagedInSection42_6 := True
  initialVotesFor := 0
  initialTotalMembers := 9
  mediationVotesFor := 6
  mediationTotalMembers := 9
  assemblyBillPassedOnInitialVote := False
  mediationCommitteeRoute := .subsection1_e_i_or_j
  assemblyBillPassedAfterMediationReferral := True

theorem section76_5_e_i_j_exact_two_thirds_is_valid :
    section76_5_e_i_j_exact_two_thirds_witness.valid := by
  simp [Section76ConstitutionalOfficeBearerVote.valid,
    section76_5_e_i_j_exact_two_thirds_witness]

/-- Section 76 mediation outcomes, the 30-day deadline rule, and the subsection (1)(i)/(j) fallback imported for subsection (2) by paragraph (j). -/
inductive MediatedBillVersion where
  | nationalAssemblyVersion
  | councilVersion
  | alternativeVersion
  deriving DecidableEq, Repr

structure Section76BillMediation where
  originatedInNationalAssembly : Bool
  mediationCommitteeAgreed : Prop
  daysInMediation : Nat
  outcome : MediatedBillVersion
  nationalAssemblyPassesVersion : Prop
  councilPassesVersion : Prop
  /-- Section 76(1)(i): the Assembly passes the Bill referred to the
  Council with a two-thirds supporting vote. -/
  nationalAssemblyRepassesWithTwoThirds : Prop
  /-- Section 76(1)(j): the Assembly again passes the original Bill with
  a two-thirds supporting vote after failing to pass the Council-amended
  or alternative version. -/
  nationalAssemblyRepassesOriginalBillWithTwoThirds : Prop
  billLapses : Prop

def Section76BillMediation.alternativeVersionFallback
    (m : Section76BillMediation) : Prop :=
  m.originatedInNationalAssembly ∧
    ((¬ m.councilPassesVersion ∧ m.nationalAssemblyRepassesWithTwoThirds) ∨
      (¬ m.nationalAssemblyPassesVersion ∧
        m.nationalAssemblyRepassesOriginalBillWithTwoThirds))

def Section76BillMediation.outcomeRule
    (m : Section76BillMediation) : Prop :=
  if m.originatedInNationalAssembly then
    match m.outcome with
    | .nationalAssemblyVersion =>
        (m.councilPassesVersion → ¬ m.billLapses) ∧
        (¬ m.councilPassesVersion →
          (m.billLapses ↔ ¬ m.nationalAssemblyRepassesWithTwoThirds))
    | .councilVersion =>
        (m.nationalAssemblyPassesVersion → ¬ m.billLapses) ∧
        (¬ m.nationalAssemblyPassesVersion →
          (m.billLapses ↔ ¬ m.nationalAssemblyRepassesOriginalBillWithTwoThirds))
    | .alternativeVersion =>
        ((m.nationalAssemblyPassesVersion ∧ m.councilPassesVersion) →
          ¬ m.billLapses) ∧
        ((¬ m.nationalAssemblyPassesVersion ∨ ¬ m.councilPassesVersion) →
          (m.billLapses ↔ ¬ m.alternativeVersionFallback))
  else
    match m.outcome with
    | .nationalAssemblyVersion =>
        m.councilPassesVersion → ¬ m.billLapses
    | .councilVersion =>
        (m.nationalAssemblyPassesVersion → ¬ m.billLapses) ∧
        (¬ m.nationalAssemblyPassesVersion → m.billLapses)
    | .alternativeVersion =>
        (m.nationalAssemblyPassesVersion → ¬ m.billLapses) ∧
        (¬ m.nationalAssemblyPassesVersion → m.billLapses)

def Section76BillMediation.valid (m : Section76BillMediation) : Prop :=
  (m.mediationCommitteeAgreed → m.daysInMediation ≤ 30) ∧
  (¬ m.mediationCommitteeAgreed →
    (30 ≤ m.daysInMediation →
      if m.originatedInNationalAssembly then
        (m.billLapses ↔ ¬ m.nationalAssemblyRepassesWithTwoThirds)
      else m.billLapses)) ∧
  (m.mediationCommitteeAgreed → m.outcomeRule)

/-- Section 76(1)(k) and (2)(f)–(j): assent follows only after the required
House passage for the agreed version or a two-thirds fallback expressly
available under subsection (1), including the import in subsection (2)(j). -/
structure Section76BillAssent where
  mediation : Section76BillMediation
  submittedToPresidentForAssent : Prop

def Section76BillMediation.assentCondition
    (m : Section76BillMediation) : Prop :=
  (m.mediationCommitteeAgreed ∧
    (if m.originatedInNationalAssembly then
      match m.outcome with
      | .nationalAssemblyVersion =>
          m.councilPassesVersion ∨ m.nationalAssemblyRepassesWithTwoThirds
      | .councilVersion =>
          m.nationalAssemblyPassesVersion ∨
            m.nationalAssemblyRepassesOriginalBillWithTwoThirds
      | .alternativeVersion =>
          (m.nationalAssemblyPassesVersion ∧ m.councilPassesVersion) ∨
            m.alternativeVersionFallback
    else
      match m.outcome with
      | .nationalAssemblyVersion => m.councilPassesVersion
      | .councilVersion => m.nationalAssemblyPassesVersion
      | .alternativeVersion =>
          m.nationalAssemblyPassesVersion ∧ m.councilPassesVersion)) ∨
  (¬ m.mediationCommitteeAgreed ∧
    m.originatedInNationalAssembly = true ∧
    30 ≤ m.daysInMediation ∧
    m.nationalAssemblyRepassesWithTwoThirds)

def Section76BillAssent.valid (a : Section76BillAssent) : Prop :=
  a.mediation.valid ∧
  (a.submittedToPresidentForAssent ↔ a.mediation.assentCondition)

/-- Subsection (2)(g): Council non-passage blocks assent but is
not itself assigned an express lapse consequence by subsection (2). -/
def section76_2_g_council_failure_no_lapse_witness :
    Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := False

theorem section76_2_g_council_failure_no_lapse_is_valid :
    section76_2_g_council_failure_no_lapse_witness.valid ∧
      ¬ section76_2_g_council_failure_no_lapse_witness.billLapses ∧
      ¬ section76_2_g_council_failure_no_lapse_witness.assentCondition := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    section76_2_g_council_failure_no_lapse_witness]

def section76_2_g_council_failure_no_assent_witness :
    Section76BillAssent where
  mediation := section76_2_g_council_failure_no_lapse_witness
  submittedToPresidentForAssent := False

theorem section76_2_g_council_failure_no_assent_is_valid :
    section76_2_g_council_failure_no_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    section76_2_g_council_failure_no_assent_witness,
    section76_2_g_council_failure_no_lapse_witness]


/-- The initial House route and the mediation stage are one legislative
process, not independent facts. This composition binds the originating
House, requires an actual mandatory referral of the original Bill (and
retains the initial process's rule for when the amended version also goes
to mediation), and carries forward the mediation validity conditions. -/
structure Section76MediatedProcess where
  initial : Section76InitialBillProcess
  mediation : Section76BillMediation
  submittedToPresidentForAssent : Prop

def Section76MediatedProcess.valid (p : Section76MediatedProcess) : Prop :=
  p.initial.valid ∧
  p.mediation.valid ∧
  p.mediation.originatedInNationalAssembly =
    p.initial.originatedInNationalAssembly ∧
  (if p.initial.originatedInNationalAssembly then
    match p.mediation.outcome with
    | .nationalAssemblyVersion => p.initial.originalBillReferredToMediation
    | .councilVersion => p.initial.amendedBillReferredToMediation
    | .alternativeVersion =>
        p.initial.originalBillReferredToMediation ∧
          p.initial.amendedBillReferredToMediation
  else
    match p.mediation.outcome with
    | .councilVersion => p.initial.originalBillReferredToMediation
    | .nationalAssemblyVersion => p.initial.amendedBillReferredToMediation
    | .alternativeVersion =>
        p.initial.originalBillReferredToMediation ∧
          p.initial.amendedBillReferredToMediation) ∧
  (p.submittedToPresidentForAssent ↔ p.mediation.assentCondition)

/-- Positive integrated witness: an Assembly-originated Bill rejected by
the Council is referred to mediation, the Committee does not agree by day
30, and the Assembly uses the subsection (1)(e) two-thirds fallback. -/
def section76_integrated_assembly_rejection_fallback_witness :
    Section76MediatedProcess where
  initial := section76_1_council_rejects_mediation_witness
  mediation :=
    { originatedInNationalAssembly := true
      mediationCommitteeAgreed := False
      daysInMediation := 30
      outcome := .nationalAssemblyVersion
      nationalAssemblyPassesVersion := False
      councilPassesVersion := False
      nationalAssemblyRepassesWithTwoThirds := True
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_integrated_assembly_rejection_fallback_is_valid :
    section76_integrated_assembly_rejection_fallback_witness.valid := by
  simp [Section76MediatedProcess.valid,
    Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid,
    Section76BillMediation.assentCondition,
    section76_integrated_assembly_rejection_fallback_witness,
    section76_1_council_rejects_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Integrated NCOP-originated route: the original Council Bill is
referred to mediation, the Committee agrees on the Council version, the
Assembly passes it, and it proceeds to assent. -/
def section76_integrated_council_originated_mediation_assent_witness :
    Section76MediatedProcess where
  initial := section76_2_assembly_rejects_mediation_witness
  mediation :=
    { originatedInNationalAssembly := False
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .councilVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_integrated_council_originated_mediation_assent_is_valid :
    section76_integrated_council_originated_mediation_assent_witness.valid := by
  simp [Section76MediatedProcess.valid, Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    section76_schedule4_non_money_applicability_witness,
    section76_integrated_council_originated_mediation_assent_witness,
    section76_2_assembly_rejects_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Integrated Assembly-originated amended route: both the original and
Council-amended Bills are referred after the Assembly refuses the amendment;
the Committee's Council version is passed by the Assembly. -/
def section76_integrated_assembly_amended_mediation_assent_witness :
    Section76MediatedProcess where
  initial := section76_1_assembly_refuses_council_amendments_mediation_witness
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .councilVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_integrated_assembly_amended_mediation_assent_is_valid :
    section76_integrated_assembly_amended_mediation_assent_witness.valid := by
  simp [Section76MediatedProcess.valid, Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    section76_schedule4_non_money_applicability_witness,
    section76_integrated_assembly_amended_mediation_assent_witness,
    section76_1_assembly_refuses_council_amendments_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Integrated NCOP-originated amended route: both Bills are referred
after the Council refuses the Assembly amendment; the Committee's
Assembly version is passed by the Council. -/
def section76_integrated_council_amended_mediation_assent_witness :
    Section76MediatedProcess where
  initial := section76_2_council_refuses_assembly_amendments_mediation_witness
  mediation :=
    { originatedInNationalAssembly := False
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .nationalAssemblyVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_integrated_council_amended_mediation_assent_is_valid :
    section76_integrated_council_amended_mediation_assent_witness.valid := by
  simp [Section76MediatedProcess.valid, Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    section76_schedule4_non_money_applicability_witness,
    section76_integrated_council_amended_mediation_assent_witness,
    section76_2_council_refuses_assembly_amendments_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Integrated subsection (1)(h) route: both versions are referred
after the Assembly refuses the NCOP amendments, and both Houses pass the
Mediation Committee's alternative version. -/
def section76_integrated_assembly_alternative_version_assent_witness :
    Section76MediatedProcess where
  initial := section76_1_assembly_refuses_council_amendments_mediation_witness
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .alternativeVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_integrated_assembly_alternative_version_is_valid :
    section76_integrated_assembly_alternative_version_assent_witness.valid := by
  simp [Section76MediatedProcess.valid, Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    Section76BillMediation.alternativeVersionFallback,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_schedule4_non_money_applicability_witness,
    section76_integrated_assembly_alternative_version_assent_witness,
    section76_1_assembly_refuses_council_amendments_mediation_witness]

/-- Integrated subsection (2)(h) route: both versions are referred after
the Council refuses the Assembly amendments, and both Houses pass the
Mediation Committee's alternative version. -/
def section76_integrated_council_alternative_version_assent_witness :
    Section76MediatedProcess where
  initial := section76_2_council_refuses_assembly_amendments_mediation_witness
  mediation :=
    { originatedInNationalAssembly := False
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .alternativeVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_integrated_council_alternative_version_is_valid :
    section76_integrated_council_alternative_version_assent_witness.valid := by
  simp [Section76MediatedProcess.valid, Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    Section76BillMediation.alternativeVersionFallback,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    section76_schedule4_non_money_applicability_witness,
    section76_integrated_council_alternative_version_assent_witness,
    section76_2_council_refuses_assembly_amendments_mediation_witness]

/-- Countermodel: the alternative-version route cannot be used when the
initial referral sent only the original Bill, not the amended Bill. -/
def section76_alternative_version_requires_both_referred_countermodel :
    Section76MediatedProcess where
  initial := section76_1_council_rejects_mediation_witness
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .alternativeVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_alternative_version_requires_both_referred_is_invalid :
    ¬ section76_alternative_version_requires_both_referred_countermodel.valid := by
  simp [Section76MediatedProcess.valid, Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    Section76BillMediation.alternativeVersionFallback,
    section76_schedule4_non_money_applicability_witness,
    section76_alternative_version_requires_both_referred_countermodel,
    section76_1_council_rejects_mediation_witness]

/-- Countermodel: an Assembly-originated rejection refers only the
original Bill; the Mediation Committee cannot select a Council-amended
version that was never referred. -/
def section76_mediation_cannot_select_unreferred_version_countermodel :
    Section76MediatedProcess where
  initial := section76_1_council_rejects_mediation_witness
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .councilVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_mediation_cannot_select_unreferred_version_is_invalid :
    ¬ section76_mediation_cannot_select_unreferred_version_countermodel.valid := by
  simp [Section76MediatedProcess.valid, Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    section76_mediation_cannot_select_unreferred_version_countermodel,
    section76_1_council_rejects_mediation_witness]

/-- Countermodel: a valid unamended-pass route, which has no mediation
referral, cannot be paired with a mediation stage. -/
def section76_mediation_without_initial_referral_countermodel :
    Section76MediatedProcess where
  initial := section76_1_council_passes_without_amendment_witness
  mediation :=
    { originatedInNationalAssembly := true
      mediationCommitteeAgreed := False
      daysInMediation := 1
      outcome := .nationalAssemblyVersion
      nationalAssemblyPassesVersion := False
      councilPassesVersion := False
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := False

theorem section76_mediation_requires_initial_referral :
    ¬ section76_mediation_without_initial_referral_countermodel.valid := by
  simp [Section76MediatedProcess.valid,
    Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid,
    Section76BillMediation.assentCondition,
    section76_mediation_without_initial_referral_countermodel,
    section76_1_council_passes_without_amendment_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Countermodel: a mediation stage cannot silently change an
Assembly-originated Bill into an NCOP-originated one. -/
def section76_mediation_origin_mismatch_countermodel :
    Section76MediatedProcess where
  initial := section76_1_council_rejects_mediation_witness
  mediation :=
    { originatedInNationalAssembly := false
      mediationCommitteeAgreed := False
      daysInMediation := 30
      outcome := .nationalAssemblyVersion
      nationalAssemblyPassesVersion := False
      councilPassesVersion := False
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := True }
  submittedToPresidentForAssent := False

theorem section76_mediation_origin_must_match_initial_route :
    ¬ section76_mediation_origin_mismatch_countermodel.valid := by
  simp [Section76MediatedProcess.valid,
    Section76InitialBillProcess.valid,
    Section76Applicability.required,
    Section76Applicability.requiredUnderSubsectionOne,
    Section76Applicability.requiredUnderSubsectionTwo,
    Section76Applicability.subsectionThreeTriggers,
    Section76Applicability.subsectionFourTriggers,
    Section76Applicability.subsectionFiveTrigger,
    Section76BillMediation.valid,
    Section76BillMediation.assentCondition,
    section76_mediation_origin_mismatch_countermodel,
    section76_1_council_rejects_mediation_witness,
    section76_schedule4_non_money_applicability_witness]

/-- Integrated mediation cannot submit a Bill for assent unless the exact
House-passage or permitted fallback condition is met. -/
theorem section76_integrated_mediation_assent_is_exact
    (p : Section76MediatedProcess) (h : p.valid) :
    p.submittedToPresidentForAssent ↔ p.mediation.assentCondition :=
  h.2.2.2.2

theorem section76_presidential_assent_requires_completed_house_route
    (a : Section76BillAssent) (h : a.valid) :
    a.submittedToPresidentForAssent ↔ a.mediation.assentCondition :=
  h.2

/-- An Assembly-originated Bill that lapses after failed mediation cannot
be sent for assent without the two-thirds fallback. -/
def section76_no_fallback_no_assent_countermodel :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := true
      mediationCommitteeAgreed := False
      daysInMediation := 30
      outcome := .nationalAssemblyVersion
      nationalAssemblyPassesVersion := False
      councilPassesVersion := False
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := True }
  submittedToPresidentForAssent := True

theorem section76_no_fallback_no_assent_is_invalid :
    ¬ section76_no_fallback_no_assent_countermodel.valid := by
  simp [Section76BillAssent.valid,
    Section76BillMediation.valid,
    Section76BillMediation.assentCondition,
    section76_no_fallback_no_assent_countermodel]

/-- The Assembly's two-thirds fallback after the 30-day deadline is a
valid route to presidential submission under section 76(1)(k). -/
def section76_assembly_two_thirds_fallback_assent_witness :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := true
      mediationCommitteeAgreed := False
      daysInMediation := 30
      outcome := .nationalAssemblyVersion
      nationalAssemblyPassesVersion := False
      councilPassesVersion := False
      nationalAssemblyRepassesWithTwoThirds := True
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_assembly_two_thirds_fallback_assent_is_valid :
    section76_assembly_two_thirds_fallback_assent_witness.valid := by
  simp [Section76BillAssent.valid,
    Section76BillMediation.valid,
    Section76BillMediation.assentCondition,
    section76_assembly_two_thirds_fallback_assent_witness]

/-- Section 76(1)(f)–(j) and (2)(f)–(i): after mediation agreement,
the version and originating House determine which House must pass the
version, when lapse follows a failure, and whether an Assembly two-thirds
fallback exists. -/
theorem section76_mediation_outcome_routes_preserve_lapse_and_assent_conditions
    (m : Section76BillMediation) (h : m.valid)
    (hAgreed : m.mediationCommitteeAgreed) :
    m.outcomeRule :=
  h.2.2 hAgreed

/-- Section 76(2)(g): where mediation agrees on the amended Bill as
passed by the Assembly, the amended version is referred to the Council;
Council passage is the condition for submission for assent. -/
theorem section76_2_g_assembly_amended_version_requires_council_pass
    (m : Section76BillMediation) (h : m.valid)
    (hCouncilOrigin : m.originatedInNationalAssembly = false)
    (hAgreed : m.mediationCommitteeAgreed)
    (hOutcome : m.outcome = .nationalAssemblyVersion)
    (hCouncilPassed : m.councilPassesVersion) :
    ¬ m.billLapses := by
  have hRule := h.2.2 hAgreed
  have hRule' : m.councilPassesVersion → ¬ m.billLapses := by
    simpa [Section76BillMediation.outcomeRule, hCouncilOrigin, hOutcome]
      using hRule
  exact hRule' hCouncilPassed

/-- Section 76(1)(f)–(i): if the Council does not pass the Assembly
version, the Bill lapses unless the Assembly's two-thirds fallback succeeds. -/
theorem section76_1_f_i_assembly_version_requires_council_pass_or_fallback
    (m : Section76BillMediation) (h : m.valid)
    (hAssemblyOrigin : m.originatedInNationalAssembly = true)
    (hAgreed : m.mediationCommitteeAgreed)
    (hOutcome : m.outcome = .nationalAssemblyVersion)
    (hCouncilDidNotPass : ¬ m.councilPassesVersion) :
    m.billLapses ↔ ¬ m.nationalAssemblyRepassesWithTwoThirds := by
  have hRule := h.2.2 hAgreed
  have hRule' :
      (m.councilPassesVersion → ¬ m.billLapses) ∧
      (¬ m.councilPassesVersion →
        (m.billLapses ↔ ¬ m.nationalAssemblyRepassesWithTwoThirds)) := by
    simpa [Section76BillMediation.outcomeRule, hAssemblyOrigin, hOutcome]
      using hRule
  exact hRule'.2 hCouncilDidNotPass

/-- Section 76(1)(g) and (j): if the Assembly does not pass the Council
amended version, the Bill lapses unless the Assembly repasses the original
Bill with two-thirds support. -/
theorem section76_1_g_j_council_version_requires_assembly_pass_or_fallback
    (m : Section76BillMediation) (h : m.valid)
    (hAssemblyOrigin : m.originatedInNationalAssembly = true)
    (hAgreed : m.mediationCommitteeAgreed)
    (hOutcome : m.outcome = .councilVersion)
    (hAssemblyDidNotPass : ¬ m.nationalAssemblyPassesVersion) :
    m.billLapses ↔ ¬ m.nationalAssemblyRepassesOriginalBillWithTwoThirds := by
  have hRule := h.2.2 hAgreed
  have hRule' :
      (m.nationalAssemblyPassesVersion → ¬ m.billLapses) ∧
      (¬ m.nationalAssemblyPassesVersion →
        (m.billLapses ↔ ¬ m.nationalAssemblyRepassesOriginalBillWithTwoThirds)) := by
    simpa [Section76BillMediation.outcomeRule, hAssemblyOrigin, hOutcome]
      using hRule
  exact hRule'.2 hAssemblyDidNotPass

/-- Section 76(1)(j) countermodel: passing the Council's amended Bill
with two-thirds support under the paragraph (i) fallback does not satisfy
the distinct requirement to pass the original Assembly Bill under paragraph
(j). -/
def section76_1_j_wrong_version_fallback_countermodel :
    Section76BillMediation where
  originatedInNationalAssembly := True
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .councilVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := True
  nationalAssemblyRepassesWithTwoThirds := True
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_1_j_wrong_version_fallback_does_not_prevent_lapse :
    section76_1_j_wrong_version_fallback_countermodel.valid ∧
      section76_1_j_wrong_version_fallback_countermodel.nationalAssemblyRepassesWithTwoThirds ∧
      ¬ section76_1_j_wrong_version_fallback_countermodel.nationalAssemblyRepassesOriginalBillWithTwoThirds ∧
      section76_1_j_wrong_version_fallback_countermodel.billLapses := by
  simp [Section76BillMediation.valid,
    Section76BillMediation.outcomeRule,
    section76_1_j_wrong_version_fallback_countermodel]

/-- Positive section 76(1)(j) witness: passing the original Assembly Bill
with two-thirds support prevents lapse after the Assembly does not pass the
Council-amended version. -/
def section76_1_j_original_bill_two_thirds_fallback_witness :
    Section76BillMediation where
  originatedInNationalAssembly := True
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .councilVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := True
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := True
  billLapses := False

theorem section76_1_j_original_bill_two_thirds_fallback_prevents_lapse :
    section76_1_j_original_bill_two_thirds_fallback_witness.valid ∧
      section76_1_j_original_bill_two_thirds_fallback_witness.assentCondition := by
  simp [Section76BillMediation.valid,
    Section76BillMediation.outcomeRule,
    Section76BillMediation.assentCondition,
    section76_1_j_original_bill_two_thirds_fallback_witness]

/-- Section 76(2)(f) and (i): where the Bill as passed by the
Council is referred to the Assembly, failure by the Assembly causes lapse.
No two-thirds fallback is available in subsection (2). -/
theorem section76_2_f_i_council_version_failure_causes_lapse
    (m : Section76BillMediation) (h : m.valid)
    (hCouncilOrigin : m.originatedInNationalAssembly = false)
    (hAgreed : m.mediationCommitteeAgreed)
    (hOutcome : m.outcome = .councilVersion)
    (hAssemblyDidNotPass : ¬ m.nationalAssemblyPassesVersion) :
    m.billLapses := by
  have hRule := h.2.2 hAgreed
  have hRule' :
      (m.nationalAssemblyPassesVersion → ¬ m.billLapses) ∧
      (¬ m.nationalAssemblyPassesVersion → m.billLapses) := by
    simpa [Section76BillMediation.outcomeRule, hCouncilOrigin, hOutcome]
      using hRule
  exact hRule'.2 hAssemblyDidNotPass

/-- Section 76(1)(h)–(j): another version requires both Houses to pass it;
if either House fails, the Assembly-originated route lapses unless the
two-thirds fallback succeeds. -/
theorem section76_1_h_j_alternative_version_requires_both_houses_or_fallback
    (m : Section76BillMediation) (h : m.valid)
    (hAssemblyOrigin : m.originatedInNationalAssembly = true)
    (hAgreed : m.mediationCommitteeAgreed)
    (hOutcome : m.outcome = .alternativeVersion)
    (hSomeHouseDidNotPass :
      ¬ m.nationalAssemblyPassesVersion ∨ ¬ m.councilPassesVersion) :
    m.billLapses ↔ ¬ m.alternativeVersionFallback := by
  have hRule := h.2.2 hAgreed
  have hRule' :
      ((m.nationalAssemblyPassesVersion ∧ m.councilPassesVersion) →
        ¬ m.billLapses) ∧
      ((¬ m.nationalAssemblyPassesVersion ∨ ¬ m.councilPassesVersion) →
        (m.billLapses ↔ ¬ m.alternativeVersionFallback)) := by
    simpa [Section76BillMediation.outcomeRule,
      Section76BillMediation.alternativeVersionFallback,
      hAssemblyOrigin, hOutcome] using hRule
  exact hRule'.2 hSomeHouseDidNotPass

/-- Section 76(2)(h)–(i): both Houses must pass the alternative version
for assent; the express lapse consequence in paragraph (i) is triggered by
the Assembly's failure to pass it. -/
theorem section76_2_h_i_alternative_version_requires_both_houses
    (m : Section76BillMediation) (h : m.valid)
    (hCouncilOrigin : m.originatedInNationalAssembly = false)
    (hAgreed : m.mediationCommitteeAgreed)
    (hOutcome : m.outcome = .alternativeVersion)
    (hAssemblyDidNotPass : ¬ m.nationalAssemblyPassesVersion) :
    m.billLapses := by
  have hRule := h.2.2 hAgreed
  have hRule' :
      (m.nationalAssemblyPassesVersion → ¬ m.billLapses) ∧
      (¬ m.nationalAssemblyPassesVersion → m.billLapses) := by
    simpa [Section76BillMediation.outcomeRule, hCouncilOrigin, hOutcome]
      using hRule
  exact hRule'.2 hAssemblyDidNotPass

/-- Countermodel: the Assembly fails to pass the Council version, no
original-Bill two-thirds fallback occurs, but the Bill does not lapse. -/
def section76_2_i_council_version_without_fallback_countermodel :
    Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .councilVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := True
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := False

theorem section76_2_i_council_version_without_fallback_is_invalid :
    ¬ section76_2_i_council_version_without_fallback_countermodel.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    section76_2_i_council_version_without_fallback_countermodel]

/-- Positive lapse route under section 76(1)(i): the Council does not
pass the Assembly version and the Assembly does not exercise the two-thirds
fallback. -/
def section76_1_i_no_fallback_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := True
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_1_i_no_fallback_lapse_is_valid :
    section76_1_i_no_fallback_lapse_witness.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    section76_1_i_no_fallback_lapse_witness]

/-- Positive lapse route under section 76(1)(j): the Assembly does not
pass the Council version and does not repass the original Bill by two thirds. -/
def section76_1_j_no_fallback_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := True
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .councilVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := True
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_1_j_no_fallback_lapse_is_valid :
    section76_1_j_no_fallback_lapse_witness.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    section76_1_j_no_fallback_lapse_witness]

/-- Positive lapse route under section 76(1)(h)/(i)/(j): neither House
passes the alternative version and neither fallback is exercised. -/
def section76_1_h_no_fallback_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := True
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .alternativeVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_1_h_no_fallback_lapse_is_valid :
    section76_1_h_no_fallback_lapse_witness.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.alternativeVersionFallback,
    section76_1_h_no_fallback_lapse_witness]

/-- Positive lapse route under section 76(2)(j), importing subsection
(1)(i): the Council fails to pass the Assembly version and no fallback occurs. -/
def section76_2_i_g_no_fallback_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_2_i_g_no_fallback_lapse_is_valid :
    section76_2_i_g_no_fallback_lapse_witness.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    section76_2_i_g_no_fallback_lapse_witness]

/-- Positive lapse route under section 76(2)(j), importing subsection
(1)(j): the Assembly fails to pass the Council version and no original-Bill
fallback occurs. -/
def section76_2_i_f_no_fallback_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .councilVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := True
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_2_i_f_no_fallback_lapse_is_valid :
    section76_2_i_f_no_fallback_lapse_witness.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    section76_2_i_f_no_fallback_lapse_witness]

/-- Positive lapse route under section 76(2)(h)/(j): neither House passes
the alternative version and neither imported fallback is exercised. -/
def section76_2_i_h_no_fallback_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .alternativeVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_2_i_h_no_fallback_lapse_is_valid :
    section76_2_i_h_no_fallback_lapse_witness.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.alternativeVersionFallback,
    section76_2_i_h_no_fallback_lapse_witness]

/-- Countermodel: neither House passes an alternative version and neither
two-thirds fallback is exercised, but the Council-originated Bill is not
lapsed as subsection (2)(i) requires. -/
def section76_2_i_alternative_version_without_fallback_countermodel :
    Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .alternativeVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := False

theorem section76_2_i_alternative_version_without_fallback_is_invalid :
    ¬ section76_2_i_alternative_version_without_fallback_countermodel.valid := by
  simp [Section76BillMediation.valid, Section76BillMediation.outcomeRule,
    Section76BillMediation.alternativeVersionFallback,
    section76_2_i_alternative_version_without_fallback_countermodel]

/-- Section 76(1)(f)–(j): a failed required House vote cannot leave an
Assembly-originated Bill neither passed nor lapsed without the fallback. -/
def section76_1_failed_mediation_outcome_without_lapse_or_fallback_countermodel :
    Section76BillMediation where
  originatedInNationalAssembly := true
  mediationCommitteeAgreed := True
  daysInMediation := 20
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := False

theorem section76_1_failed_mediation_outcome_without_lapse_or_fallback_is_invalid :
    ¬ section76_1_failed_mediation_outcome_without_lapse_or_fallback_countermodel.valid := by
  simp [Section76BillMediation.valid,
    Section76BillMediation.outcomeRule,
    section76_1_failed_mediation_outcome_without_lapse_or_fallback_countermodel]

/-- Section 76(2)(g): a Council-originated Bill may be mediated
into an amended version passed by the Assembly and then passed by the
Council before submission for assent. -/
def section76_2_assembly_amended_version_council_passes_witness :
    Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := True
  daysInMediation := 10
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := True
  councilPassesVersion := True
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := False

theorem section76_2_assembly_amended_version_council_passes_is_valid :
    section76_2_assembly_amended_version_council_passes_witness.valid := by
  simp [Section76BillMediation.valid,
    Section76BillMediation.outcomeRule,
    section76_2_assembly_amended_version_council_passes_witness]

/-- Section 76(5): special NCOP-composition Bills use a majority of all
Assembly members; mediation routes have their specified majority/two-thirds
thresholds. -/
structure NCOPCompositionBillVote where
  votesFor : Nat
  totalAssemblyMembers : Nat
  mediationRouteRequiresTwoThirds : Prop
  thresholdSatisfied : Prop

def NCOPCompositionBillVote.valid
    (v : NCOPCompositionBillVote) : Prop :=
  (v.mediationRouteRequiresTwoThirds →
    v.votesFor * 3 ≥ v.totalAssemblyMembers * 2) ∧
  (¬ v.mediationRouteRequiresTwoThirds →
    v.votesFor * 2 > v.totalAssemblyMembers)

/- Sections 73–76: clause-level legislative route anchors. -/

/-- Section 73(1)–(5): the Assembly is the general introduction House;
NCOP introduction is limited to eligible section 76(3) Bills, excluding
money Bills and section 214 Bills, and House passage triggers referral
where the Constitution requires the other House to consider the Bill. -/
theorem section73_assembly_introduction_route
    (b : BillIntroductionRoute) (h : b.valid)
    (hAssembly : b.billIntroducedInAssembly) :
    b.introducedByCabinetMemberDeputyMinisterAssemblyMemberOrCommittee ∧
    ((b.billIsMoneyBill ∨ b.billProvidesForSection214Legislation) →
      b.introducedByResponsibleNationalFinanceCabinetMember) :=
  h.1 hAssembly

theorem section73_ncop_introduction_is_restricted
    (b : BillIntroductionRoute) (h : b.valid)
    (hNCOP : b.billIntroducedInNCOP) :
    b.billIsSection76_3Bill ∧
    ¬ b.billIsMoneyBill ∧
    ¬ b.billProvidesForSection214Legislation ∧
    b.billMayBeIntroducedInNCOPUnderSection73_3 ∧
    b.introducedByNCOPMemberOrCommittee :=
  h.2.1 hNCOP

theorem section73_other_house_referral_is_required_by_route
    (b : BillIntroductionRoute) (h : b.valid) :
    b.referredToOtherHouseAfterPassageWhenRequired :=
  h.2.2

/-- Section 74(1)–(3): the category controls the Assembly threshold;
NCOP approval is mandatory for sections 1 and 74(1), Chapter 2, and
the specified category of other amendments. -/
theorem section74_assembly_threshold_is_category_specific
    (v : ConstitutionalAmendmentVote) (h : v.valid) :
    v.assemblyThresholdMet :=
  h.2.2.1

theorem section74_required_provincial_approval_meets_six_provinces
    (v : ConstitutionalAmendmentVote) (h : v.valid)
    (hRequired : v.provinceApprovalRequired) :
    v.provincesVotingFor ≥ 6 ∧ v.provincesVotingFor ≤ v.totalProvinces ∧
    v.totalProvinces = 9 :=
  h.2.2.2.1 hRequired

theorem section74_affected_province_approval_is_obligatory
    (v : ConstitutionalAmendmentVote) (h : v.valid)
    (hRequired : v.affectedProvinceApprovalRequired) :
    v.affectedProvinceApprovalObtained :=
  h.2.2.2.2 hRequired

theorem section74_public_process_requires_advance_publication_and_legislative_views
    (p : AmendmentPublicProcess) (h : p.valid) :
    p.particularsPublishedAtLeast30DaysBeforeIntroduction ∧
    p.submittedToProvincialLegislaturesForViews :=
  ⟨h.1, h.2.1⟩

theorem section74_public_debate_required_when_ncop_approval_not_required
    (p : AmendmentPublicProcess) (h : p.valid)
    (hNoCouncilApproval : ¬ p.amendmentRequiresNCOPApproval) :
    p.councilPublicDebateWhereCouncilApprovalNotRequired :=
  h.2.2.1 hNoCouncilApproval

theorem section74_bill_content_and_cooling_off_constraints
    (p : AmendmentPublicProcess) (h : p.valid) :
    p.notPutToAssemblyVoteWithin30DaysOfIntroductionOrTabling ∧
    p.publicAndProvincialCommentsSubmittedForTabling ∧
    p.containsOnlyConstitutionalAmendmentsAndConnectedMatters :=
  ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

/-- Section 75(2): this voting regime is a self-contained exception to
section 65, and its pass condition is evaluated only alongside quorum. -/
theorem section75_vote_uses_delegate_quorum_and_majority
    (v : Section75CouncilVote)
    (hQuorum : v.quorumSatisfied)
    (hPassed : v.passed) :
    v.oneVotePerDelegate ∧ v.totalDelegates > 0 ∧
    v.delegatesPresent ≤ v.totalDelegates ∧
    v.delegatesPresent * 3 ≥ v.totalDelegates ∧
    v.votesFor + v.votesAgainst ≤ v.delegatesPresent ∧
    (v.votesFor > v.votesAgainst ∨
      (v.votesFor = v.votesAgainst ∧ v.tieResolvedInFavour ∧
        v.tieResolvedByPresidingDelegate)) := by
  exact ⟨hQuorum.1, hQuorum.2.1, hQuorum.2.2.1, hQuorum.2.2.2.1,
    hQuorum.2.2.2.2, hPassed⟩

theorem section75_vote_count_is_bounded_by_present_delegates
    (v : Section75CouncilVote) (h : v.quorumSatisfied) :
    v.votesFor + v.votesAgainst ≤ v.delegatesPresent :=
  h.2.2.2.2

theorem section75_tied_question_requires_presiding_delegate_casting_vote
    (v : Section75CouncilVote) (h : v.passed)
    (hTie : v.votesFor = v.votesAgainst) :
    v.tieResolvedByPresidingDelegate := by
  rcases h with hMajority | ⟨hEqual, hInFavour, hCastingVote⟩
  · simp [hTie] at hMajority
  · exact hCastingVote

/-- A tie cannot be carried merely because a tie-break outcome is
recorded in favour; the presiding delegate must cast the deciding vote. -/
def section75_tie_without_presiding_cast_countermodel :
    Section75CouncilVote where
  oneVotePerDelegate := True
  delegatesPresent := 3
  totalDelegates := 3
  votesFor := 1
  votesAgainst := 1
  tieResolvedInFavour := True
  tieResolvedByPresidingDelegate := False

theorem section75_tie_without_presiding_cast_is_not_passed :
    ¬ section75_tie_without_presiding_cast_countermodel.passed := by
  simp [Section75CouncilVote.passed,
    section75_tie_without_presiding_cast_countermodel]

def section75_insufficient_delegate_quorum_countermodel :
    Section75CouncilVote where
  oneVotePerDelegate := True
  delegatesPresent := 2
  totalDelegates := 7
  votesFor := 1
  votesAgainst := 1
  tieResolvedInFavour := False
  tieResolvedByPresidingDelegate := False

theorem section75_two_of_seven_does_not_satisfy_quorum :
    ¬ section75_insufficient_delegate_quorum_countermodel.quorumSatisfied := by
  simp [Section75CouncilVote.quorumSatisfied,
    section75_insufficient_delegate_quorum_countermodel]

def section75_votes_exceeding_present_delegates_countermodel :
    Section75CouncilVote where
  oneVotePerDelegate := True
  delegatesPresent := 3
  totalDelegates := 6
  votesFor := 2
  votesAgainst := 2
  tieResolvedInFavour := True
  tieResolvedByPresidingDelegate := True

theorem section75_votes_cannot_exceed_present_delegates :
    ¬ section75_votes_exceeding_present_delegates_countermodel.quorumSatisfied := by
  simp [Section75CouncilVote.quorumSatisfied,
    section75_votes_exceeding_present_delegates_countermodel]

/-- A valid vote must record that each delegate casts no more than one
vote; the numeric bound alone is not used as a substitute for this rule. -/
def section75_one_vote_per_delegate_countermodel :
    Section75CouncilVote where
  oneVotePerDelegate := False
  delegatesPresent := 3
  totalDelegates := 9
  votesFor := 2
  votesAgainst := 1
  tieResolvedInFavour := False
  tieResolvedByPresidingDelegate := False

theorem section75_one_vote_per_delegate_is_required :
    ¬ section75_one_vote_per_delegate_countermodel.quorumSatisfied := by
  simp [Section75CouncilVote.quorumSatisfied,
    section75_one_vote_per_delegate_countermodel]

/-- Exact quorum witness: three of nine delegates are present, meeting
the one-third minimum, and the majority vote carries the question. -/
def section75_exact_one_third_delegate_quorum_witness :
    Section75CouncilVote where
  oneVotePerDelegate := True
  delegatesPresent := 3
  totalDelegates := 9
  votesFor := 2
  votesAgainst := 1
  tieResolvedInFavour := False
  tieResolvedByPresidingDelegate := False

theorem section75_exact_one_third_delegate_quorum_is_valid :
    section75_exact_one_third_delegate_quorum_witness.valid := by
  simp [Section75CouncilVote.valid, Section75CouncilVote.quorumSatisfied,
    Section75CouncilVote.passed, Section75CouncilVote.rejected,
    section75_exact_one_third_delegate_quorum_witness]

/-- Positive tie witness: the presiding delegate casts the deciding vote
in favour when votes are equal. -/
def section75_tie_resolved_in_favour_witness :
    Section75CouncilVote where
  oneVotePerDelegate := True
  delegatesPresent := 3
  totalDelegates := 3
  votesFor := 1
  votesAgainst := 1
  tieResolvedInFavour := True
  tieResolvedByPresidingDelegate := True

theorem section75_tie_resolved_in_favour_is_valid :
    section75_tie_resolved_in_favour_witness.valid := by
  simp [Section75CouncilVote.valid, Section75CouncilVote.quorumSatisfied,
    Section75CouncilVote.passed, Section75CouncilVote.rejected,
    section75_tie_resolved_in_favour_witness]

/-- Positive tie witness: the presiding delegate casts the deciding vote
against when votes are equal. -/
def section75_tie_resolved_against_witness :
    Section75CouncilVote where
  oneVotePerDelegate := True
  delegatesPresent := 3
  totalDelegates := 3
  votesFor := 1
  votesAgainst := 1
  tieResolvedInFavour := False
  tieResolvedByPresidingDelegate := True

theorem section75_tie_resolved_against_is_valid :
    section75_tie_resolved_against_witness.valid := by
  simp [Section75CouncilVote.valid, Section75CouncilVote.quorumSatisfied,
    Section75CouncilVote.passed, Section75CouncilVote.rejected,
    section75_tie_resolved_against_witness]

/-- A tied vote without the presiding delegate's deciding vote is not a
valid section 75 Council decision. -/
theorem section75_tie_without_presiding_cast_is_invalid :
    ¬ section75_tie_without_presiding_cast_countermodel.valid := by
  simp [Section75CouncilVote.valid, Section75CouncilVote.quorumSatisfied,
    Section75CouncilVote.passed, Section75CouncilVote.rejected,
    section75_tie_without_presiding_cast_countermodel]

/-- Section 75(2)(a) applies the delegate vote rule instead of section 65's
provincial-delegation voting rule. A valid vote can therefore be carried
with delegates from fewer than five provinces represented. -/
structure Section75DelegateVoteWithProvinceContext where
  vote : Section75CouncilVote
  provincesRepresented : Nat
  totalProvinces : Nat
  delegatesPerProvince : Nat

def Section75DelegateVoteWithProvinceContext.valid
    (w : Section75DelegateVoteWithProvinceContext) : Prop :=
  w.vote.valid ∧
  w.totalProvinces = 9 ∧
  w.delegatesPerProvince = 10 ∧
  w.vote.totalDelegates = w.totalProvinces * w.delegatesPerProvince ∧
  w.vote.delegatesPresent = w.provincesRepresented * w.delegatesPerProvince ∧
  w.provincesRepresented < 5

/-- Three provinces supply thirty of the ninety NCOP delegates. Their
valid delegate-majority vote demonstrates that section 65's five-province
threshold is not imported into section 75(2). -/
def section75_delegate_vote_with_three_provinces_witness :
    Section75DelegateVoteWithProvinceContext where
  vote :=
    { oneVotePerDelegate := True
      delegatesPresent := 30
      totalDelegates := 90
      votesFor := 16
      votesAgainst := 14
      tieResolvedInFavour := False
      tieResolvedByPresidingDelegate := False }
  provincesRepresented := 3
  totalProvinces := 9
  delegatesPerProvince := 10

theorem section75_delegate_vote_can_pass_with_three_provinces :
    section75_delegate_vote_with_three_provinces_witness.valid := by
  simp [Section75DelegateVoteWithProvinceContext.valid,
    Section75CouncilVote.valid, Section75CouncilVote.quorumSatisfied,
    Section75CouncilVote.passed, Section75CouncilVote.rejected,
    section75_delegate_vote_with_three_provinces_witness]

theorem section75_reconsideration_follows_council_amendment_or_rejection
    (p : Section75OrdinaryBillProcess) (h : p.valid)
    (hReconsideration : p.councilDecision = .passedWithAmendments ∨
      p.councilDecision = .rejected) :
    p.assemblyReconsidersBill ∧
    (p.councilDecision = .passedWithAmendments →
      p.assemblyTakesCouncilAmendmentsIntoAccount) ∧
    (p.assemblyPassesAgainWithOrWithoutAmendments ∨
      p.assemblyDecidesNotToProceed) ∧
    ¬ (p.assemblyPassesAgainWithOrWithoutAmendments ∧
      p.assemblyDecidesNotToProceed) := by
  rcases h with ⟨_, _, _, _, _, hReconsiderationRule, _, _⟩
  exact hReconsiderationRule hReconsideration



/-- Section 76(1)(f): the Mediation Committee agrees on the Bill as
passed by the Assembly, and the Council passes that version. -/
def section76_1_f_assembly_version_council_passes_assent_witness :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .nationalAssemblyVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_1_f_assembly_version_council_passes_is_valid :
    section76_1_f_assembly_version_council_passes_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    section76_1_f_assembly_version_council_passes_assent_witness]

/-- Section 76(1)(g): the Council-amended version is passed by the
Assembly and submitted for assent. -/
def section76_1_g_council_version_assembly_passes_assent_witness :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .councilVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_1_g_council_version_assembly_passes_is_valid :
    section76_1_g_council_version_assembly_passes_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    section76_1_g_council_version_assembly_passes_assent_witness]

/-- Section 76(1)(h): an alternative version is passed by both Houses
before it is submitted for assent. -/
def section76_1_h_alternative_version_both_houses_pass_assent_witness :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .alternativeVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_1_h_alternative_version_both_houses_pass_is_valid :
    section76_1_h_alternative_version_both_houses_pass_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    section76_1_h_alternative_version_both_houses_pass_assent_witness]

/-- Section 76(2)(f): the Council's version is passed by the Assembly
after mediation and submitted for assent. -/
def section76_2_f_council_version_assembly_passes_assent_witness :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := False
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .councilVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_2_f_council_version_assembly_passes_is_valid :
    section76_2_f_council_version_assembly_passes_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    section76_2_f_council_version_assembly_passes_assent_witness]

/-- Section 76(2)(g): the Assembly-amended version is passed by the
Council and submitted for assent. -/
def section76_2_g_assembly_version_council_passes_assent_witness :
    Section76BillAssent where
  mediation := section76_2_assembly_amended_version_council_passes_witness
  submittedToPresidentForAssent := True

theorem section76_2_g_assembly_version_council_passes_is_valid :
    section76_2_g_assembly_version_council_passes_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    section76_2_g_assembly_version_council_passes_assent_witness,
    section76_2_assembly_amended_version_council_passes_witness]

/-- Section 76(2)(h): an alternative version is passed by both Houses
before it is submitted for assent. -/
def section76_2_h_alternative_version_both_houses_pass_assent_witness :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := False
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .alternativeVersion
      nationalAssemblyPassesVersion := True
      councilPassesVersion := True
      nationalAssemblyRepassesWithTwoThirds := False
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_2_h_alternative_version_both_houses_pass_is_valid :
    section76_2_h_alternative_version_both_houses_pass_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    section76_2_h_alternative_version_both_houses_pass_assent_witness]

/-- Section 76(1)(i): after the Council fails to pass the alternative
version, the Assembly's two-thirds fallback prevents lapse and permits assent. -/
def section76_1_i_council_failure_two_thirds_fallback_assent_witness :
    Section76BillAssent where
  mediation :=
    { originatedInNationalAssembly := True
      mediationCommitteeAgreed := True
      daysInMediation := 20
      outcome := .alternativeVersion
      nationalAssemblyPassesVersion := False
      councilPassesVersion := False
      nationalAssemblyRepassesWithTwoThirds := True
      nationalAssemblyRepassesOriginalBillWithTwoThirds := False
      billLapses := False }
  submittedToPresidentForAssent := True

theorem section76_1_i_council_failure_two_thirds_fallback_is_valid :
    section76_1_i_council_failure_two_thirds_fallback_assent_witness.valid := by
  simp [Section76BillAssent.valid, Section76BillMediation.valid,
    Section76BillMediation.outcomeRule, Section76BillMediation.assentCondition,
    Section76BillMediation.alternativeVersionFallback,
    section76_1_i_council_failure_two_thirds_fallback_assent_witness]

/-- Exact 30-day lapse witness for an Assembly-originated Bill where the
Mediation Committee cannot agree and the two-thirds fallback is absent. -/
def section76_1_e_exact_deadline_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := True
  mediationCommitteeAgreed := False
  daysInMediation := 30
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_1_e_exact_deadline_lapse_is_valid :
    section76_1_e_exact_deadline_lapse_witness.valid := by
  simp [Section76BillMediation.valid,
    section76_1_e_exact_deadline_lapse_witness]

/-- Exact 30-day lapse witness for an NCOP-originated Bill where the
Mediation Committee cannot agree; subsection (2)(e) has no fallback. -/
def section76_2_e_exact_deadline_lapse_witness : Section76BillMediation where
  originatedInNationalAssembly := False
  mediationCommitteeAgreed := False
  daysInMediation := 30
  outcome := .councilVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_2_e_exact_deadline_lapse_is_valid :
    section76_2_e_exact_deadline_lapse_witness.valid := by
  simp [Section76BillMediation.valid,
    section76_2_e_exact_deadline_lapse_witness]

/-- Section 76(5) special majority routes. Paragraphs (g) and (h) require
a majority of all Assembly members; paragraphs (e), (i) and (j) require
two thirds. This enum prevents treating the threshold as an unqualified
boolean disconnected from the subsection's route. -/
inductive Section76FiveRoute where
  | initial
  | paragraphGOrH
  | paragraphE_I_or_J
  deriving DecidableEq, Repr

structure Section76FiveVote where
  route : Section76FiveRoute
  votesFor : Nat
  totalAssemblyMembers : Nat

def Section76FiveVote.thresholdMet (v : Section76FiveVote) : Prop :=
  match v.route with
  | .initial => v.votesFor * 2 > v.totalAssemblyMembers
  | .paragraphGOrH => v.votesFor * 2 > v.totalAssemblyMembers
  | .paragraphE_I_or_J => v.votesFor * 3 ≥ v.totalAssemblyMembers * 2

def Section76FiveVote.valid (v : Section76FiveVote) : Prop :=
  v.totalAssemblyMembers > 0 ∧
  v.votesFor ≤ v.totalAssemblyMembers ∧
  v.thresholdMet

/-- Exact initial majority witness for the section 42(6) route. -/
def section76_five_vote_initial_exact_majority_witness : Section76FiveVote where
  route := .initial
  votesFor := 6
  totalAssemblyMembers := 10

theorem section76_five_vote_initial_exact_majority_is_valid :
    section76_five_vote_initial_exact_majority_witness.valid := by
  simp [Section76FiveVote.valid, Section76FiveVote.thresholdMet,
    section76_five_vote_initial_exact_majority_witness]

/-- Countermodel: five of ten members is not a majority on the initial
section 42(6) vote. -/
def section76_five_vote_initial_no_majority_countermodel : Section76FiveVote where
  route := .initial
  votesFor := 5
  totalAssemblyMembers := 10

theorem section76_five_vote_initial_no_majority_is_invalid :
    ¬ section76_five_vote_initial_no_majority_countermodel.valid := by
  simp [Section76FiveVote.valid, Section76FiveVote.thresholdMet,
    section76_five_vote_initial_no_majority_countermodel]

/-- Exact strict-majority witness for the subsection (1)(g)/(h) route. -/
def section76_five_vote_g_h_exact_majority_witness : Section76FiveVote where
  route := .paragraphGOrH
  votesFor := 6
  totalAssemblyMembers := 10

theorem section76_five_vote_g_h_exact_majority_is_valid :
    section76_five_vote_g_h_exact_majority_witness.valid := by
  simp [Section76FiveVote.valid, Section76FiveVote.thresholdMet,
    section76_five_vote_g_h_exact_majority_witness]

/-- Exact two-thirds witness for the subsection (1)(e)/(i)/(j) route. -/
def section76_five_vote_e_i_j_exact_two_thirds_witness : Section76FiveVote where
  route := .paragraphE_I_or_J
  votesFor := 6
  totalAssemblyMembers := 9

theorem section76_five_vote_e_i_j_exact_two_thirds_is_valid :
    section76_five_vote_e_i_j_exact_two_thirds_witness.valid := by
  simp [Section76FiveVote.valid, Section76FiveVote.thresholdMet,
    section76_five_vote_e_i_j_exact_two_thirds_witness]

/-- Countermodel: five of ten members is not a majority. -/
def section76_five_vote_g_h_no_majority_countermodel : Section76FiveVote where
  route := .paragraphGOrH
  votesFor := 5
  totalAssemblyMembers := 10

theorem section76_five_vote_g_h_no_majority_is_invalid :
    ¬ section76_five_vote_g_h_no_majority_countermodel.valid := by
  simp [Section76FiveVote.valid, Section76FiveVote.thresholdMet,
    section76_five_vote_g_h_no_majority_countermodel]

/-- Countermodel: five of nine members is below two thirds. -/
def section76_five_vote_e_i_j_below_two_thirds_countermodel : Section76FiveVote where
  route := .paragraphE_I_or_J
  votesFor := 5
  totalAssemblyMembers := 9

theorem section76_five_vote_e_i_j_below_two_thirds_is_invalid :
    ¬ section76_five_vote_e_i_j_below_two_thirds_countermodel.valid := by
  simp [Section76FiveVote.valid, Section76FiveVote.thresholdMet,
    section76_five_vote_e_i_j_below_two_thirds_countermodel]

theorem section76_money_bills_excluded_from_provincial_bill_route
    (a : Section76Applicability) (h : a.required) :
    ¬ a.billIsMoneyBill :=
  h.1

theorem section76_special_route_threshold_depends_on_mediation_stage
    (v : Section76FiveVote) (h : v.thresholdMet) :
    (v.route = .paragraphGOrH →
      v.votesFor * 2 > v.totalAssemblyMembers) ∧
    (v.route = .paragraphE_I_or_J →
      v.votesFor * 3 ≥ v.totalAssemblyMembers * 2) := by
  cases v with
  | mk route votes total =>
      cases route <;> simpa [Section76FiveVote.thresholdMet] using h

theorem section76_mediation_time_limit_and_fallback
    (m : Section76BillMediation) (h : m.valid) :
    (m.mediationCommitteeAgreed → m.daysInMediation ≤ 30) ∧
    (¬ m.mediationCommitteeAgreed →
      (30 ≤ m.daysInMediation →
        if m.originatedInNationalAssembly then
          (m.billLapses ↔ ¬ m.nationalAssemblyRepassesWithTwoThirds)
        else m.billLapses)) :=
  ⟨h.1, h.2.1⟩

/-- Under section 76(1)(e), the 30-day deadline is triggered by failure
to agree within the period. An Assembly-originated Bill then lapses unless
the Assembly again passes it with a two-thirds supporting vote. -/
theorem section76_1_e_deadline_requires_lapse_unless_two_thirds
    (m : Section76BillMediation) (h : m.valid)
    (hAssemblyOrigin : m.originatedInNationalAssembly = true)
    (hNoAgreement : ¬ m.mediationCommitteeAgreed)
    (hDeadline : 30 ≤ m.daysInMediation) :
    m.billLapses ↔ ¬ m.nationalAssemblyRepassesWithTwoThirds := by
  simpa [hAssemblyOrigin] using h.2.1 hNoAgreement hDeadline

/-- Under section 76(2)(e), a Council-originated Bill lapses after the
Mediation Committee fails to agree within 30 days; there is no Assembly
two-thirds escape route in this subsection. -/
theorem section76_2_e_council_originated_bill_lapses_after_deadline
    (m : Section76BillMediation) (h : m.valid)
    (hCouncilOrigin : m.originatedInNationalAssembly = false)
    (hNoAgreement : ¬ m.mediationCommitteeAgreed)
    (hDeadline : 30 ≤ m.daysInMediation) :
    m.billLapses := by
  simpa [hCouncilOrigin] using h.2.1 hNoAgreement hDeadline

/-- Section 76(1)(e) countermodel: after 30 days without agreement, an
Assembly-originated Bill cannot remain alive absent the two-thirds fallback. -/
def section76_1_e_deadline_without_lapse_or_fallback_countermodel :
    Section76BillMediation where
  originatedInNationalAssembly := true
  mediationCommitteeAgreed := False
  daysInMediation := 30
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := False
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := False

theorem section76_1_e_deadline_without_lapse_or_fallback_is_invalid :
    ¬ section76_1_e_deadline_without_lapse_or_fallback_countermodel.valid := by
  simp [Section76BillMediation.valid,
    section76_1_e_deadline_without_lapse_or_fallback_countermodel]

/-- Section 76(1)(e): the Assembly's two-thirds fallback can prevent
lapse after the mediation deadline. -/
def section76_1_e_two_thirds_fallback_countermodel :
    Section76BillMediation where
  originatedInNationalAssembly := true
  mediationCommitteeAgreed := False
  daysInMediation := 30
  outcome := .nationalAssemblyVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := True
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := False

theorem section76_1_e_two_thirds_fallback_prevents_lapse :
    section76_1_e_two_thirds_fallback_countermodel.valid := by
  simp [Section76BillMediation.valid,
    section76_1_e_two_thirds_fallback_countermodel]

/-- Section 76(2)(e): a Council-originated Bill has no two-thirds
Assembly fallback when mediation fails within the 30-day period. -/
def section76_2_e_council_originated_lapse_countermodel :
    Section76BillMediation where
  originatedInNationalAssembly := false
  mediationCommitteeAgreed := False
  daysInMediation := 30
  outcome := .councilVersion
  nationalAssemblyPassesVersion := False
  councilPassesVersion := False
  nationalAssemblyRepassesWithTwoThirds := True
  nationalAssemblyRepassesOriginalBillWithTwoThirds := False
  billLapses := True

theorem section76_2_e_council_originated_bill_must_lapse :
    section76_2_e_council_originated_lapse_countermodel.valid := by
  simp [Section76BillMediation.valid,
    section76_2_e_council_originated_lapse_countermodel]

inductive MoneyBillSubject where
  | appropriation
  | imposeNationalTaxLevyDutyOrSurcharge
  | abolishReduceOrExemptNationalTaxLevyDutyOrSurcharge
  | directChargeAgainstNationalRevenueFund
  deriving DecidableEq, Repr

def section77MoneyBillSubjects : List MoneyBillSubject :=
  [ .appropriation, .imposeNationalTaxLevyDutyOrSurcharge
  , .abolishReduceOrExemptNationalTaxLevyDutyOrSurcharge
  , .directChargeAgainstNationalRevenueFund ]

/-- Classification inputs are kept separate from the section 77(2)
restriction on what else a money Bill may contain. The section 214 exception
removes only the direct-charge classification ground; it does not cancel
another independently satisfied ground. -/
structure MoneyBillClassification where
  appropriatesMoney : Prop
  imposesNationalTaxesLeviesDutiesOrSurcharges : Prop
  abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges : Prop
  authorisesDirectChargesAgainstNationalRevenueFund : Prop
  isBillEnvisagedBySection214 : Prop
  classifiedAsMoneyBill : Prop

def MoneyBillSubject.applies
    (subject : MoneyBillSubject) (b : MoneyBillClassification) : Prop :=
  match subject with
  | .appropriation => b.appropriatesMoney
  | .imposeNationalTaxLevyDutyOrSurcharge =>
      b.imposesNationalTaxesLeviesDutiesOrSurcharges
  | .abolishReduceOrExemptNationalTaxLevyDutyOrSurcharge =>
      b.abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges
  | .directChargeAgainstNationalRevenueFund =>
      b.authorisesDirectChargesAgainstNationalRevenueFund ∧
        ¬ b.isBillEnvisagedBySection214

def MoneyBillClassification.hasConstitutionalSubject
    (b : MoneyBillClassification) : Prop :=
  ∃ subject, subject ∈ section77MoneyBillSubjects ∧ subject.applies b

def MoneyBillClassification.valid (b : MoneyBillClassification) : Prop :=
  b.classifiedAsMoneyBill ↔ b.hasConstitutionalSubject

/-- Section 77(1)(a): an appropriation is independently sufficient for
money-Bill classification. -/
def section77_1_appropriation_witness : MoneyBillClassification where
  appropriatesMoney := True
  imposesNationalTaxesLeviesDutiesOrSurcharges := False
  abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges := False
  authorisesDirectChargesAgainstNationalRevenueFund := False
  isBillEnvisagedBySection214 := False
  classifiedAsMoneyBill := True

theorem section77_1_appropriation_classifies_money_bill :
    section77_1_appropriation_witness.valid := by
  simp [MoneyBillClassification.valid,
    MoneyBillClassification.hasConstitutionalSubject,
    MoneyBillSubject.applies, section77MoneyBillSubjects,
    section77_1_appropriation_witness]

/-- Section 77(1)(b): imposition of national taxes, levies, duties or
surcharges is independently sufficient. -/
def section77_1_tax_imposition_witness : MoneyBillClassification where
  appropriatesMoney := False
  imposesNationalTaxesLeviesDutiesOrSurcharges := True
  abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges := False
  authorisesDirectChargesAgainstNationalRevenueFund := False
  isBillEnvisagedBySection214 := False
  classifiedAsMoneyBill := True

theorem section77_1_tax_imposition_classifies_money_bill :
    section77_1_tax_imposition_witness.valid := by
  simp [MoneyBillClassification.valid,
    MoneyBillClassification.hasConstitutionalSubject,
    MoneyBillSubject.applies, section77MoneyBillSubjects,
    section77_1_tax_imposition_witness]

/-- Section 77(1)(c): abolition, reduction or exemption from national
taxes, levies, duties or surcharges is independently sufficient. -/
def section77_1_tax_reduction_or_exemption_witness :
    MoneyBillClassification where
  appropriatesMoney := False
  imposesNationalTaxesLeviesDutiesOrSurcharges := False
  abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges := True
  authorisesDirectChargesAgainstNationalRevenueFund := False
  isBillEnvisagedBySection214 := False
  classifiedAsMoneyBill := True

theorem section77_1_tax_reduction_or_exemption_classifies_money_bill :
    section77_1_tax_reduction_or_exemption_witness.valid := by
  simp [MoneyBillClassification.valid,
    MoneyBillClassification.hasConstitutionalSubject,
    MoneyBillSubject.applies, section77MoneyBillSubjects,
    section77_1_tax_reduction_or_exemption_witness]

/-- Section 77(1)(d): a direct charge is a classification ground unless
the Bill is one envisaged by section 214 authorising direct charges. -/
def section77_1_non_section214_direct_charge_witness :
    MoneyBillClassification where
  appropriatesMoney := False
  imposesNationalTaxesLeviesDutiesOrSurcharges := False
  abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges := False
  authorisesDirectChargesAgainstNationalRevenueFund := True
  isBillEnvisagedBySection214 := False
  classifiedAsMoneyBill := True

theorem section77_1_non_section214_direct_charge_classifies_money_bill :
    section77_1_non_section214_direct_charge_witness.valid := by
  simp [MoneyBillClassification.valid,
    MoneyBillClassification.hasConstitutionalSubject,
    MoneyBillSubject.applies, section77MoneyBillSubjects,
    section77_1_non_section214_direct_charge_witness]

/-- The section 214 exception removes only the direct-charge ground. -/
def section77_1_section214_direct_charge_exception_witness :
    MoneyBillClassification where
  appropriatesMoney := False
  imposesNationalTaxesLeviesDutiesOrSurcharges := False
  abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges := False
  authorisesDirectChargesAgainstNationalRevenueFund := True
  isBillEnvisagedBySection214 := True
  classifiedAsMoneyBill := False

theorem section77_1_section214_direct_charge_is_not_money_bill :
    section77_1_section214_direct_charge_exception_witness.valid := by
  simp [MoneyBillClassification.valid,
    MoneyBillClassification.hasConstitutionalSubject,
    MoneyBillSubject.applies, section77MoneyBillSubjects,
    section77_1_section214_direct_charge_exception_witness]

/-- The section 214 exception does not erase a separate appropriation
ground satisfied by the same Bill. -/
def section77_1_section214_bill_with_appropriation_witness :
    MoneyBillClassification where
  appropriatesMoney := True
  imposesNationalTaxesLeviesDutiesOrSurcharges := False
  abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges := False
  authorisesDirectChargesAgainstNationalRevenueFund := True
  isBillEnvisagedBySection214 := True
  classifiedAsMoneyBill := True

theorem section77_1_section214_exception_does_not_erase_other_ground :
    section77_1_section214_bill_with_appropriation_witness.valid := by
  simp [MoneyBillClassification.valid,
    MoneyBillClassification.hasConstitutionalSubject,
    MoneyBillSubject.applies, section77MoneyBillSubjects,
    section77_1_section214_bill_with_appropriation_witness]

/-- Section 78: the Mediation Committee has nine National Assembly members
and one NCOP delegate from each province. A version or question is agreed
only with support from at least five members of each group. -/
structure MediationCommitteeComposition where
  assemblyRepresentatives : Nat
  ncopProvincialDelegates : Nat
  assemblyElectionProcedurePrescribedByAssemblyRulesAndOrders : Prop
  partiesRepresentedInSubstantiallySameProportionAsInAssembly : Prop
  oneDelegateDesignatedByEachProvince : Prop

def MediationCommitteeComposition.valid
    (m : MediationCommitteeComposition) : Prop :=
  m.assemblyRepresentatives = 9 ∧
  m.ncopProvincialDelegates = 9 ∧
  m.assemblyElectionProcedurePrescribedByAssemblyRulesAndOrders ∧
  m.partiesRepresentedInSubstantiallySameProportionAsInAssembly ∧
  m.oneDelegateDesignatedByEachProvince

structure MediationCommitteeDecision where
  assemblyRepresentativesSupporting : Nat
  ncopRepresentativesSupporting : Nat

def MediationCommitteeDecision.agreed
    (d : MediationCommitteeDecision) : Prop :=
  d.assemblyRepresentativesSupporting ≥ 5 ∧
  d.assemblyRepresentativesSupporting ≤ 9 ∧
  d.ncopRepresentativesSupporting ≥ 5 ∧
  d.ncopRepresentativesSupporting ≤ 9

theorem section78_agreement_requires_five_from_each_group
    (d : MediationCommitteeDecision)
    (h : d.agreed) :
    d.assemblyRepresentativesSupporting ≥ 5 ∧
    d.ncopRepresentativesSupporting ≥ 5 := ⟨h.1, h.2.2.1⟩

theorem section78_agreement_support_counts_do_not_exceed_group_size
    (d : MediationCommitteeDecision) (h : d.agreed) :
    d.assemblyRepresentativesSupporting ≤ 9 ∧
    d.ncopRepresentativesSupporting ≤ 9 := ⟨h.2.1, h.2.2.2⟩

/-- Section 78(1)(a): party proportionality is evaluated over
every party represented in the National Assembly, while the election
procedure must be prescribed by Assembly rules and orders. The substantive
meaning of "substantially the same proportion" remains an external standard. -/
structure Section78UniversalAssemblyPartyRepresentation (Party : Type) where
  electionProcedurePrescribedByAssemblyRulesAndOrders : Prop
  partyRepresentedInAssembly : Party → Prop
  substantiallySameProportionInMediationCommittee : Party → Prop

def Section78UniversalAssemblyPartyRepresentation.compliant
    {Party : Type}
    (r : Section78UniversalAssemblyPartyRepresentation Party) : Prop :=
  r.electionProcedurePrescribedByAssemblyRulesAndOrders ∧
  ∀ party, r.partyRepresentedInAssembly party →
    r.substantiallySameProportionInMediationCommittee party

theorem section78_1_a_every_assembly_party_has_proportional_representation
    {Party : Type}
    (r : Section78UniversalAssemblyPartyRepresentation Party)
    (h : r.compliant) (party : Party)
    (hp : r.partyRepresentedInAssembly party) :
    r.substantiallySameProportionInMediationCommittee party :=
  h.2 party hp

/-- Section 78(1)(b): each provincial delegation designates exactly one
NCOP representative, and every representative belongs to exactly one
provincial delegation. -/
structure Section78UniversalProvincialDelegation (Province Delegate : Type) where
  isProvincialDelegation : Province → Prop
  isNCOPRepresentative : Delegate → Prop
  designatedBy : Delegate → Province → Prop

def Section78UniversalProvincialDelegation.compliant
    {Province Delegate : Type}
    (d : Section78UniversalProvincialDelegation Province Delegate) : Prop :=
  (∀ province, d.isProvincialDelegation province →
    ∃ delegate, d.isNCOPRepresentative delegate ∧
      d.designatedBy delegate province ∧
      ∀ other, d.isNCOPRepresentative other →
        d.designatedBy other province → other = delegate) ∧
  (∀ delegate, d.isNCOPRepresentative delegate →
    ∃ province, d.isProvincialDelegation province ∧
      d.designatedBy delegate province ∧
      ∀ other, d.isProvincialDelegation other →
        d.designatedBy delegate other → other = province)

theorem section78_1_b_every_provincial_delegation_designates_exactly_one
    {Province Delegate : Type}
    (d : Section78UniversalProvincialDelegation Province Delegate)
    (h : d.compliant) (province : Province)
    (hp : d.isProvincialDelegation province) :
    ∃ delegate, d.isNCOPRepresentative delegate ∧
      d.designatedBy delegate province ∧
      ∀ other, d.isNCOPRepresentative other →
        d.designatedBy other province → other = delegate :=
  h.1 province hp

theorem section78_1_b_every_ncop_representative_has_exactly_one_province
    {Province Delegate : Type}
    (d : Section78UniversalProvincialDelegation Province Delegate)
    (h : d.compliant) (delegate : Delegate)
    (hd : d.isNCOPRepresentative delegate) :
    ∃ province, d.isProvincialDelegation province ∧
      d.designatedBy delegate province ∧
      ∀ other, d.isProvincialDelegation other →
        d.designatedBy delegate other → other = province :=
  h.2 delegate hd

/-- Five supporters are required from each nine-member group. Four votes
from either group cannot produce agreement, even if the other group is
unanimous. -/
def section78_four_assembly_supporters_countermodel :
    MediationCommitteeDecision where
  assemblyRepresentativesSupporting := 4
  ncopRepresentativesSupporting := 9

theorem section78_four_assembly_supporters_do_not_agree :
    ¬ section78_four_assembly_supporters_countermodel.agreed := by
  simp [MediationCommitteeDecision.agreed,
    section78_four_assembly_supporters_countermodel]

def section78_four_ncop_supporters_countermodel :
    MediationCommitteeDecision where
  assemblyRepresentativesSupporting := 9
  ncopRepresentativesSupporting := 4

theorem section78_four_ncop_supporters_do_not_agree :
    ¬ section78_four_ncop_supporters_countermodel.agreed := by
  simp [MediationCommitteeDecision.agreed,
    section78_four_ncop_supporters_countermodel]

/-- Positive composition witness: nine Assembly members and one
NCOP delegate from each of the nine provincial delegations. -/
def section78_valid_composition_witness : MediationCommitteeComposition where
  assemblyRepresentatives := 9
  ncopProvincialDelegates := 9
  assemblyElectionProcedurePrescribedByAssemblyRulesAndOrders := True
  partiesRepresentedInSubstantiallySameProportionAsInAssembly := True
  oneDelegateDesignatedByEachProvince := True

theorem section78_valid_composition_witness_is_valid :
    section78_valid_composition_witness.valid := by
  simp [MediationCommitteeComposition.valid,
    section78_valid_composition_witness]

/-- A committee with fewer than nine Assembly representatives fails
the fixed composition requirement. -/
def section78_eight_assembly_members_countermodel :
    MediationCommitteeComposition where
  assemblyRepresentatives := 8
  ncopProvincialDelegates := 9
  assemblyElectionProcedurePrescribedByAssemblyRulesAndOrders := True
  partiesRepresentedInSubstantiallySameProportionAsInAssembly := True
  oneDelegateDesignatedByEachProvince := True

theorem section78_requires_nine_assembly_members :
    ¬ section78_eight_assembly_members_countermodel.valid := by
  simp [MediationCommitteeComposition.valid,
    section78_eight_assembly_members_countermodel]

/-- A committee without one delegate from each province fails the
fixed composition requirement. -/
def section78_eight_provincial_delegates_countermodel :
    MediationCommitteeComposition where
  assemblyRepresentatives := 9
  ncopProvincialDelegates := 8
  assemblyElectionProcedurePrescribedByAssemblyRulesAndOrders := True
  partiesRepresentedInSubstantiallySameProportionAsInAssembly := True
  oneDelegateDesignatedByEachProvince := True

theorem section78_requires_nine_provincial_delegates :
    ¬ section78_eight_provincial_delegates_countermodel.valid := by
  simp [MediationCommitteeComposition.valid,
    section78_eight_provincial_delegates_countermodel]

/-- The minimum valid decision: exactly five supporters in each group. -/
def section78_five_each_support_witness : MediationCommitteeDecision where
  assemblyRepresentativesSupporting := 5
  ncopRepresentativesSupporting := 5

theorem section78_five_each_support_is_sufficient :
    section78_five_each_support_witness.agreed := by
  simp [MediationCommitteeDecision.agreed,
    section78_five_each_support_witness]

/-- The two group thresholds are conjunctive: one group cannot compensate
for the other's failure by supplying additional supporters. -/
theorem section78_group_thresholds_are_independent :
    ¬ section78_four_assembly_supporters_countermodel.agreed ∧
    ¬ section78_four_ncop_supporters_countermodel.agreed := by
  exact ⟨section78_four_assembly_supporters_do_not_agree,
    section78_four_ncop_supporters_do_not_agree⟩

/-- Concrete party-domain witness for the Assembly's universal
proportional-representation requirement. -/
def section78_party_representation_witness :
    Section78UniversalAssemblyPartyRepresentation Unit where
  electionProcedurePrescribedByAssemblyRulesAndOrders := True
  partyRepresentedInAssembly := fun _ => True
  substantiallySameProportionInMediationCommittee := fun _ => True

theorem section78_party_representation_witness_is_compliant :
    section78_party_representation_witness.compliant := by
  simp [Section78UniversalAssemblyPartyRepresentation.compliant,
    section78_party_representation_witness]

/-- Concrete nine-province designation witness: every provincial
delegation and every NCOP representative is represented, and designation
is the identity relation, giving exactly one delegate per province. -/
def section78_provincial_designation_witness :
    Section78UniversalProvincialDelegation (Fin 9) (Fin 9) where
  isProvincialDelegation := fun _ => True
  isNCOPRepresentative := fun _ => True
  designatedBy := fun delegate province => delegate = province

theorem section78_provincial_designation_witness_is_compliant :
    section78_provincial_designation_witness.compliant := by
  constructor
  · intro province _
    refine ⟨province, trivial, rfl, ?_⟩
    intro other _ h
    exact h
  · intro delegate _
    refine ⟨delegate, trivial, rfl, ?_⟩
    intro other _ h
    exact h.symm

/-- Integrated composition links the nine-member group sizes to the
universal party-representation and provincial-delegation rules. -/
structure Section78ConstitutionalComposition where
  assemblyRepresentatives : Nat
  ncopProvincialDelegates : Nat
  partyRepresentation :
    Section78UniversalAssemblyPartyRepresentation Unit
  provincialDelegation :
    Section78UniversalProvincialDelegation (Fin 9) (Fin 9)

def Section78ConstitutionalComposition.valid
    (c : Section78ConstitutionalComposition) : Prop :=
  c.assemblyRepresentatives = 9 ∧
  c.ncopProvincialDelegates = 9 ∧
  c.partyRepresentation.compliant ∧
  c.provincialDelegation.compliant

def section78_integrated_composition_witness :
    Section78ConstitutionalComposition where
  assemblyRepresentatives := 9
  ncopProvincialDelegates := 9
  partyRepresentation := section78_party_representation_witness
  provincialDelegation := section78_provincial_designation_witness

theorem section78_integrated_composition_is_valid :
    section78_integrated_composition_witness.valid := by
  exact ⟨rfl, rfl,
    section78_party_representation_witness_is_compliant,
    section78_provincial_designation_witness_is_compliant⟩


/-- Section 79(2): the joint rules and orders must provide both the
National Assembly reconsideration procedure and NCOP participation in it. -/
structure Section79ReconsiderationProcedure where
  jointRulesAndOrdersProvideForReconsideration : Prop
  nationalAssemblyReconsiderationProcedureProvided : Prop
  ncopParticipationInReconsiderationProvided : Prop

def Section79ReconsiderationProcedure.valid
    (p : Section79ReconsiderationProcedure) : Prop :=
  p.jointRulesAndOrdersProvideForReconsideration ∧
  p.nationalAssemblyReconsiderationProcedureProvided ∧
  p.ncopParticipationInReconsiderationProvided

theorem section79_joint_rules_provide_reconsideration_and_ncop_participation
    (p : Section79ReconsiderationProcedure) (h : p.valid) :
    p.nationalAssemblyReconsiderationProcedureProvided ∧
    p.ncopParticipationInReconsiderationProvided :=
  ⟨h.2.1, h.2.2⟩

/-- Positive witness: the joint rules and orders provide both required
components of the reconsideration procedure. -/
def section79_complete_reconsideration_procedure_witness :
    Section79ReconsiderationProcedure where
  jointRulesAndOrdersProvideForReconsideration := True
  nationalAssemblyReconsiderationProcedureProvided := True
  ncopParticipationInReconsiderationProvided := True

theorem section79_complete_reconsideration_procedure_is_valid :
    section79_complete_reconsideration_procedure_witness.valid := by
  simp [Section79ReconsiderationProcedure.valid,
    section79_complete_reconsideration_procedure_witness]

/-- Countermodel: joint rules omit the National Assembly reconsideration
procedure. -/
def section79_missing_assembly_reconsideration_procedure_countermodel :
    Section79ReconsiderationProcedure where
  jointRulesAndOrdersProvideForReconsideration := True
  nationalAssemblyReconsiderationProcedureProvided := False
  ncopParticipationInReconsiderationProvided := True

theorem section79_joint_rules_must_provide_assembly_procedure :
    ¬ section79_missing_assembly_reconsideration_procedure_countermodel.valid := by
  simp [Section79ReconsiderationProcedure.valid,
    section79_missing_assembly_reconsideration_procedure_countermodel]

/-- Countermodel: joint rules omit NCOP participation. -/
def section79_missing_ncop_reconsideration_participation_countermodel :
    Section79ReconsiderationProcedure where
  jointRulesAndOrdersProvideForReconsideration := True
  nationalAssemblyReconsiderationProcedureProvided := True
  ncopParticipationInReconsiderationProvided := False

theorem section79_joint_rules_must_provide_ncop_participation :
    ¬ section79_missing_ncop_reconsideration_participation_countermodel.valid := by
  simp [Section79ReconsiderationProcedure.valid,
    section79_missing_ncop_reconsideration_participation_countermodel]


/-- Section 79: the NCOP participates in reconsideration when the
President's reservations concern an NCOP procedural matter or the original
Bill followed one of the constitutionally specified routes. -/
structure PresidentialBillDecision where
  billPassedByParliament : Prop
  presidentAssentsAndSigns : Prop
  constitutionalReservationsExist : Prop
  billReferredBackForReconsideration : Prop
  reservationsConcernNCOPProceduralMatter : Prop
  originalBillUsedSection74_1_2_or_3b_orSection76 : Prop
  ncopParticipatesInReconsideration : Prop
  billActuallyReconsidered : Prop
  reservationsFullyAccommodatedAfterReconsideration : Prop
  referredToConstitutionalCourt : Prop
  constitutionalCourtDecidesBillConstitutional : Prop

def PresidentialBillDecision.ncopParticipationRequired
    (d : PresidentialBillDecision) : Prop :=
  d.reservationsConcernNCOPProceduralMatter ∨
  d.originalBillUsedSection74_1_2_or_3b_orSection76

def PresidentialBillDecision.compliant
    (d : PresidentialBillDecision) : Prop :=
  (d.billPassedByParliament →
    (d.presidentAssentsAndSigns ∨
      (d.constitutionalReservationsExist ∧
       d.billReferredBackForReconsideration))) ∧
  (d.billReferredBackForReconsideration →
    (d.ncopParticipationRequired →
      d.ncopParticipatesInReconsideration) ∧
    (d.reservationsFullyAccommodatedAfterReconsideration →
      d.billActuallyReconsidered ∧ d.presidentAssentsAndSigns) ∧
    (d.billActuallyReconsidered →
      (d.reservationsFullyAccommodatedAfterReconsideration →
        d.presidentAssentsAndSigns) ∧
      (¬ d.reservationsFullyAccommodatedAfterReconsideration →
        (d.presidentAssentsAndSigns ∨ d.referredToConstitutionalCourt))) ∧
    (d.referredToConstitutionalCourt →
      d.billActuallyReconsidered ∧
        ¬ d.reservationsFullyAccommodatedAfterReconsideration)) ∧
  (d.billActuallyReconsidered → d.billReferredBackForReconsideration) ∧
  (d.referredToConstitutionalCourt ∧
    d.constitutionalCourtDecidesBillConstitutional →
      d.presidentAssentsAndSigns)

theorem section79_required_ncop_participation
    (d : PresidentialBillDecision)
    (h : d.compliant)
    (hReferred : d.billReferredBackForReconsideration)
    (hRequired : d.ncopParticipationRequired) :
    d.ncopParticipatesInReconsideration :=
  (h.2.1 hReferred).1 hRequired

theorem section79_accommodated_reservations_require_assent
    (d : PresidentialBillDecision)
    (h : d.compliant)
    (hReferred : d.billReferredBackForReconsideration)
    (hAccommodated : d.reservationsFullyAccommodatedAfterReconsideration) :
    d.presidentAssentsAndSigns :=
  ((h.2.1 hReferred).2.1 hAccommodated).2

theorem section79_reconsideration_requires_prior_referral
    (d : PresidentialBillDecision) (h : d.compliant)
    (hReconsidered : d.billActuallyReconsidered) :
    d.billReferredBackForReconsideration :=
  h.2.2.1 hReconsidered

theorem section79_constitutional_court_referral_requires_reconsideration
    (d : PresidentialBillDecision) (h : d.compliant)
    (hReferred : d.billReferredBackForReconsideration)
    (hCourtReferral : d.referredToConstitutionalCourt) :
    d.billActuallyReconsidered ∧
      ¬ d.reservationsFullyAccommodatedAfterReconsideration := by
  have hRules := h.2.1 hReferred
  rcases hRules with ⟨_, _, _, hCourtRule⟩
  exact hCourtRule hCourtReferral

/-- Countermodel: a Bill is referred to the Constitutional Court before
the National Assembly has reconsidered it. Section 79(4) does not permit
that premature referral. -/
def section79_premature_constitutional_court_referral_countermodel :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := False
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := False
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := True
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_constitutional_court_referral_before_reconsideration_is_invalid :
    ¬ section79_premature_constitutional_court_referral_countermodel.compliant := by
  simp [PresidentialBillDecision.compliant,
    section79_premature_constitutional_court_referral_countermodel]

/-- Initial assent route: a Bill passed under this Chapter may be
assented to and signed without a constitutional-reservations referral. -/
def section79_initial_assent_witness : PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := True
  constitutionalReservationsExist := False
  billReferredBackForReconsideration := False
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := False
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_initial_assent_route_is_compliant :
    section79_initial_assent_witness.compliant := by
  simp [PresidentialBillDecision.compliant,
    section79_initial_assent_witness]

/-- A return for reconsideration is a distinct pending route. -/
def section79_return_for_reconsideration_witness :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := False
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := False
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_return_for_reconsideration_is_compliant :
    section79_return_for_reconsideration_witness.compliant := by
  simp [PresidentialBillDecision.compliant,
    PresidentialBillDecision.ncopParticipationRequired,
    section79_return_for_reconsideration_witness]

/-- Once reconsideration fully accommodates the reservations, assent
and signature are mandatory. -/
def section79_accommodated_reservations_witness :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := True
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := True
  reservationsFullyAccommodatedAfterReconsideration := True
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_accommodated_reservations_route_is_compliant :
    section79_accommodated_reservations_witness.compliant := by
  simp [PresidentialBillDecision.compliant,
    PresidentialBillDecision.ncopParticipationRequired,
    section79_accommodated_reservations_witness]

/-- If reservations remain unaccommodated, the President may assent
without referring the Bill to the Constitutional Court. -/
def section79_unaccommodated_direct_assent_witness :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := True
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := True
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_unaccommodated_direct_assent_is_compliant :
    section79_unaccommodated_direct_assent_witness.compliant := by
  simp [PresidentialBillDecision.compliant,
    PresidentialBillDecision.ncopParticipationRequired,
    section79_unaccommodated_direct_assent_witness]

/-- If reservations remain unaccommodated, the President may instead
refer the Bill to the Constitutional Court after reconsideration. -/
def section79_unaccommodated_court_referral_witness :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := False
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := True
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := True
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_unaccommodated_court_referral_is_compliant :
    section79_unaccommodated_court_referral_witness.compliant := by
  simp [PresidentialBillDecision.compliant,
    PresidentialBillDecision.ncopParticipationRequired,
    section79_unaccommodated_court_referral_witness]

/-- A Constitutional Court finding that the Bill is constitutional
activates the President's mandatory assent duty. -/
def section79_court_finds_bill_constitutional_witness :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := True
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := True
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := True
  constitutionalCourtDecidesBillConstitutional := True

theorem section79_constitutional_court_finding_requires_assent :
    section79_court_finds_bill_constitutional_witness.compliant := by
  simp [PresidentialBillDecision.compliant,
    PresidentialBillDecision.ncopParticipationRequired,
    section79_court_finds_bill_constitutional_witness]

/-- Countermodel: a passed Bill receives neither assent nor a
constitutionally reserved return. -/
def section79_no_assent_or_return_countermodel :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := False
  constitutionalReservationsExist := False
  billReferredBackForReconsideration := False
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := False
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_passed_bill_requires_assent_or_reserved_return :
    ¬ section79_no_assent_or_return_countermodel.compliant := by
  simp [PresidentialBillDecision.compliant,
    section79_no_assent_or_return_countermodel]

/-- Countermodel: return without constitutional reservations. -/
def section79_return_without_reservations_countermodel :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := False
  constitutionalReservationsExist := False
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := False
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_return_requires_constitutional_reservations :
    ¬ section79_return_without_reservations_countermodel.compliant := by
  simp [PresidentialBillDecision.compliant,
    section79_return_without_reservations_countermodel]

/-- Countermodel: a relevant NCOP procedural reservation triggers
participation in reconsideration. -/
def section79_omitted_required_ncop_participation_countermodel :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := False
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := True
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := True
  reservationsFullyAccommodatedAfterReconsideration := True
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_required_ncop_participation_cannot_be_omitted :
    ¬ section79_omitted_required_ncop_participation_countermodel.compliant := by
  simp [PresidentialBillDecision.compliant,
    PresidentialBillDecision.ncopParticipationRequired,
    section79_omitted_required_ncop_participation_countermodel]

/-- Countermodel: following reconsideration, unaccommodated reservations
are left unresolved without either assent or Constitutional Court referral. -/
def section79_unaccommodated_no_decision_countermodel :
    PresidentialBillDecision where
  billPassedByParliament := True
  presidentAssentsAndSigns := False
  constitutionalReservationsExist := True
  billReferredBackForReconsideration := True
  reservationsConcernNCOPProceduralMatter := False
  originalBillUsedSection74_1_2_or_3b_orSection76 := False
  ncopParticipatesInReconsideration := False
  billActuallyReconsidered := True
  reservationsFullyAccommodatedAfterReconsideration := False
  referredToConstitutionalCourt := False
  constitutionalCourtDecidesBillConstitutional := False

theorem section79_unaccommodated_reservations_require_assent_or_court :
    ¬ section79_unaccommodated_no_decision_countermodel.compliant := by
  simp [PresidentialBillDecision.compliant,
    PresidentialBillDecision.ncopParticipationRequired,
    section79_unaccommodated_no_decision_countermodel]


/-- Section 80: one third of National Assembly members may apply within
30 days after assent for constitutional review of an Act. -/
structure ParliamentaryConstitutionalChallenge where
  applicationFiled : Prop
  applicantsAreNationalAssemblyMembers : Prop
  membersSupporting : Nat
  totalAssemblyMembers : Nat
  daysAfterAssent : Nat
  seeksDeclarationOfUnconstitutionality : Prop
  interestsOfJusticeRequireInterimSuspension : Prop
  applicationHasReasonableProspectOfSuccess : Prop
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct : Prop
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication : Prop
  courtOrdersInterimSuspension : Prop
  applicationUnsuccessful : Prop
  applicationLackedReasonableProspectOfSuccess : Prop
  courtOrdersApplicantsToPayCosts : Prop

def ParliamentaryConstitutionalChallenge.eligible
    (a : ParliamentaryConstitutionalChallenge) : Prop :=
  a.applicantsAreNationalAssemblyMembers ∧
  0 < a.totalAssemblyMembers ∧
  a.membersSupporting ≤ a.totalAssemblyMembers ∧
  a.membersSupporting * 3 ≥ a.totalAssemblyMembers ∧
  a.daysAfterAssent ≤ 30 ∧ a.seeksDeclarationOfUnconstitutionality

def ParliamentaryConstitutionalChallenge.interimSuspensionAuthorised
    (a : ParliamentaryConstitutionalChallenge) : Prop :=
  a.interestsOfJusticeRequireInterimSuspension ∧
  a.applicationHasReasonableProspectOfSuccess ∧
  a.interimSuspensionCoversOnlyAllOrPartOfChallengedAct ∧
  a.interimSuspensionContinuesOnlyUntilCourtDecidesApplication

def ParliamentaryConstitutionalChallenge.compliant
    (a : ParliamentaryConstitutionalChallenge) : Prop :=
  (a.applicationFiled → a.eligible) ∧
  (a.courtOrdersInterimSuspension →
    a.interimSuspensionAuthorised) ∧
  (a.courtOrdersApplicantsToPayCosts →
    a.applicationUnsuccessful ∧
    a.applicationLackedReasonableProspectOfSuccess)

theorem section80_interim_suspension_requires_all_conditions
    (a : ParliamentaryConstitutionalChallenge)
    (h : a.compliant)
    (hOrder : a.courtOrdersInterimSuspension) :
    a.interestsOfJusticeRequireInterimSuspension ∧
    a.applicationHasReasonableProspectOfSuccess ∧
    a.interimSuspensionCoversOnlyAllOrPartOfChallengedAct ∧
    a.interimSuspensionContinuesOnlyUntilCourtDecidesApplication :=
  h.2.1 hOrder

theorem section80_costs_require_unsuccessful_weak_application
    (a : ParliamentaryConstitutionalChallenge)
    (h : a.compliant)
    (hCosts : a.courtOrdersApplicantsToPayCosts) :
    a.applicationUnsuccessful ∧
    a.applicationLackedReasonableProspectOfSuccess :=
  h.2.2 hCosts

/-- Section 81: an assented Act takes effect on publication or a date
determined by the Act. -/
structure ActCommencement where
  assentedAndSigned : Prop
  published : Prop
  publishedPromptly : Prop
  publicationDate : Nat
  commencementDate : Nat
  takesEffectOnPublication : Prop
  commencementDateDeterminedByAct : Prop
  dateDeterminedByAct : Nat

def ActCommencement.effective (a : ActCommencement) : Prop :=
  a.assentedAndSigned ∧ a.published ∧ a.publishedPromptly ∧
  ((a.takesEffectOnPublication ∧
      a.commencementDate = a.publicationDate) ∨
    (a.commencementDateDeterminedByAct ∧
      a.commencementDate = a.dateDeterminedByAct))

theorem section81_commencement_date_is_publication_or_act_date
    (a : ActCommencement) (h : a.effective) :
    (a.takesEffectOnPublication ∧ a.commencementDate = a.publicationDate) ∨
      (a.commencementDateDeterminedByAct ∧
        a.commencementDate = a.dateDeterminedByAct) :=
  h.2.2.2

def section81_unrelated_commencement_date_countermodel :
    ActCommencement where
  assentedAndSigned := True
  published := True
  publishedPromptly := True
  publicationDate := 100
  commencementDate := 101
  takesEffectOnPublication := True
  commencementDateDeterminedByAct := False
  dateDeterminedByAct := 200

theorem section81_unrelated_commencement_date_is_invalid :
    ¬ section81_unrelated_commencement_date_countermodel.effective := by
  simp [ActCommencement.effective,
    section81_unrelated_commencement_date_countermodel]

def section81_act_determined_commencement_witness :
    ActCommencement where
  assentedAndSigned := True
  published := True
  publishedPromptly := True
  publicationDate := 100
  commencementDate := 200
  takesEffectOnPublication := False
  commencementDateDeterminedByAct := True
  dateDeterminedByAct := 200

theorem section81_act_determined_commencement_is_valid :
    section81_act_determined_commencement_witness.effective := by
  simp [ActCommencement.effective,
    section81_act_determined_commencement_witness]

/-- Assent and signature convert the Bill into an Act of Parliament. -/
def ActCommencement.becomesAct (a : ActCommencement) : Prop :=
  a.assentedAndSigned

theorem section81_assent_and_signature_create_act
    (a : ActCommencement) (h : a.effective) :
    a.becomesAct := h.1

/-- Positive witness: an Act may take effect on its publication date. -/
def section81_publication_commencement_witness :
    ActCommencement where
  assentedAndSigned := True
  published := True
  publishedPromptly := True
  publicationDate := 100
  commencementDate := 100
  takesEffectOnPublication := True
  commencementDateDeterminedByAct := False
  dateDeterminedByAct := 200

theorem section81_publication_commencement_is_valid :
    section81_publication_commencement_witness.effective := by
  simp [ActCommencement.effective,
    section81_publication_commencement_witness]

/-- Countermodel: an assented Act is not published promptly. -/
def section81_late_publication_countermodel :
    ActCommencement where
  assentedAndSigned := True
  published := True
  publishedPromptly := False
  publicationDate := 100
  commencementDate := 100
  takesEffectOnPublication := True
  commencementDateDeterminedByAct := False
  dateDeterminedByAct := 200

theorem section81_prompt_publication_is_required :
    ¬ section81_late_publication_countermodel.effective := by
  simp [ActCommencement.effective,
    section81_late_publication_countermodel]


/-- Section 82: the signed copy of an Act is conclusive evidence of its
provisions and, after publication, must be entrusted to the Constitutional
Court for safekeeping. The custodian is the Court, not the President. -/
structure ParliamentaryActSafekeeping where
  signedCopyIsConclusiveEvidence : Prop
  afterPublicationEntrustedToConstitutionalCourt : Prop

def ParliamentaryActSafekeeping.valid
    (a : ParliamentaryActSafekeeping) : Prop :=
  a.signedCopyIsConclusiveEvidence ∧
  a.afterPublicationEntrustedToConstitutionalCourt

theorem section82_requires_constitutional_court_custody
    (a : ParliamentaryActSafekeeping)
    (h : a.valid) :
    a.afterPublicationEntrustedToConstitutionalCourt := h.2


/-- A purported safekeeping arrangement is invalid if the signed copy
is not treated as conclusive evidence of the Act's provisions. -/
def section82_nonconclusive_signed_copy_countermodel :
    ParliamentaryActSafekeeping where
  signedCopyIsConclusiveEvidence := False
  afterPublicationEntrustedToConstitutionalCourt := True

theorem section82_nonconclusive_signed_copy_is_invalid :
    ¬ section82_nonconclusive_signed_copy_countermodel.valid := by
  simp [ParliamentaryActSafekeeping.valid,
    section82_nonconclusive_signed_copy_countermodel]

/-- Publication does not discharge the constitutional custody duty:
the signed Act must be entrusted to the Constitutional Court. -/
def section82_wrong_custodian_countermodel :
    ParliamentaryActSafekeeping where
  signedCopyIsConclusiveEvidence := True
  afterPublicationEntrustedToConstitutionalCourt := False

theorem section82_wrong_custodian_is_invalid :
    ¬ section82_wrong_custodian_countermodel.valid := by
  simp [ParliamentaryActSafekeeping.valid,
    section82_wrong_custodian_countermodel]

/-- Positive witness: the signed copy is conclusive evidence and,
following publication, is entrusted to the Constitutional Court. -/
def section82_valid_safekeeping_witness :
    ParliamentaryActSafekeeping where
  signedCopyIsConclusiveEvidence := True
  afterPublicationEntrustedToConstitutionalCourt := True

theorem section82_valid_safekeeping_is_compliant :
    section82_valid_safekeeping_witness.valid := by
  simp [ParliamentaryActSafekeeping.valid,
    section82_valid_safekeeping_witness]


/-- Section 77(2): the permitted ancillary subject-matter categories are
exhaustive in the pinned text. This scope predicate is distinct from the
classification of a Bill under subsection (1). -/
inductive MoneyBillPermittedMatter where
  | subordinateMatterIncidentalToAppropriation
  | impositionAbolitionOrReductionOfNationalTax
  | exemptionFromNationalTax
  | authorisationOfDirectCharge
  | unpermittedOtherMatter
  deriving DecidableEq, Repr

def section77PermittedMatters : List MoneyBillPermittedMatter :=
  [ .subordinateMatterIncidentalToAppropriation
  , .impositionAbolitionOrReductionOfNationalTax
  , .exemptionFromNationalTax
  , .authorisationOfDirectCharge ]

/-- Section 77(2): universally constrains every matter included in
a money Bill to one of the four permitted ancillary categories. -/
structure Section77UniversalPermittedScope (Matter : Type) where
  includedInMoneyBill : Matter → Prop
  subordinateMatterIncidentalToAppropriation : Matter → Prop
  impositionAbolitionOrReductionOfNationalTax : Matter → Prop
  exemptionFromNationalTax : Matter → Prop
  authorisationOfDirectChargeAgainstNationalRevenueFund : Matter → Prop

def Section77UniversalPermittedScope.compliant
    {Matter : Type} (s : Section77UniversalPermittedScope Matter) : Prop :=
  ∀ matter, s.includedInMoneyBill matter →
    s.subordinateMatterIncidentalToAppropriation matter ∨
    s.impositionAbolitionOrReductionOfNationalTax matter ∨
    s.exemptionFromNationalTax matter ∨
    s.authorisationOfDirectChargeAgainstNationalRevenueFund matter

theorem section77_2_every_included_matter_is_permitted
    {Matter : Type} (s : Section77UniversalPermittedScope Matter)
    (h : s.compliant) (matter : Matter)
    (hm : s.includedInMoneyBill matter) :
    s.subordinateMatterIncidentalToAppropriation matter ∨
    s.impositionAbolitionOrReductionOfNationalTax matter ∨
    s.exemptionFromNationalTax matter ∨
    s.authorisationOfDirectChargeAgainstNationalRevenueFund matter :=
  h matter hm

/-- Positive scope witness covering each of the four and only
four categories permitted by section 77(2). Each included matter is typed
to its corresponding permitted category. -/
def section77_2_all_four_categories_witness :
    Section77UniversalPermittedScope MoneyBillPermittedMatter where
  includedInMoneyBill := fun matter => matter ≠ .unpermittedOtherMatter
  subordinateMatterIncidentalToAppropriation :=
    fun matter => matter = .subordinateMatterIncidentalToAppropriation
  impositionAbolitionOrReductionOfNationalTax :=
    fun matter => matter = .impositionAbolitionOrReductionOfNationalTax
  exemptionFromNationalTax :=
    fun matter => matter = .exemptionFromNationalTax
  authorisationOfDirectChargeAgainstNationalRevenueFund :=
    fun matter => matter = .authorisationOfDirectCharge

theorem section77_2_all_four_categories_witness_is_compliant :
    section77_2_all_four_categories_witness.compliant := by
  intro matter hIncluded
  cases matter with
  | subordinateMatterIncidentalToAppropriation =>
      simp [section77_2_all_four_categories_witness]
  | impositionAbolitionOrReductionOfNationalTax =>
      simp [section77_2_all_four_categories_witness]
  | exemptionFromNationalTax =>
      simp [section77_2_all_four_categories_witness]
  | authorisationOfDirectCharge =>
      simp [section77_2_all_four_categories_witness]
  | unpermittedOtherMatter =>
      simp [section77_2_all_four_categories_witness] at hIncluded


def section77_2_unpermitted_matter_countermodel :
    Section77UniversalPermittedScope Unit where
  includedInMoneyBill := fun _ => True
  subordinateMatterIncidentalToAppropriation := fun _ => False
  impositionAbolitionOrReductionOfNationalTax := fun _ => False
  exemptionFromNationalTax := fun _ => False
  authorisationOfDirectChargeAgainstNationalRevenueFund := fun _ => False

theorem section77_2_unpermitted_matter_is_excluded :
    ¬ section77_2_unpermitted_matter_countermodel.compliant := by
  intro h
  have hIncluded :
      section77_2_unpermitted_matter_countermodel.includedInMoneyBill () :=
    True.intro
  have hPermitted := h () hIncluded
  rcases hPermitted with hIncidental | hTax | hExemption | hCharge
  · exact hIncidental
  · exact hTax
  · exact hExemption
  · exact hCharge

/-- Same-type countermodel: an unrelated matter is included in a money
Bill but satisfies none of the four permitted subsection (2) categories. -/
def section77_2_unpermitted_matter_in_money_bill_countermodel :
    Section77UniversalPermittedScope MoneyBillPermittedMatter where
  includedInMoneyBill := fun matter => matter = .unpermittedOtherMatter
  subordinateMatterIncidentalToAppropriation := fun _ => False
  impositionAbolitionOrReductionOfNationalTax := fun _ => False
  exemptionFromNationalTax := fun _ => False
  authorisationOfDirectChargeAgainstNationalRevenueFund := fun _ => False

theorem section77_2_same_type_unpermitted_matter_is_excluded :
    ¬ section77_2_unpermitted_matter_in_money_bill_countermodel.compliant := by
  intro h
  have hIncluded :
      section77_2_unpermitted_matter_in_money_bill_countermodel.includedInMoneyBill
        .unpermittedOtherMatter := rfl
  have hPermitted := h .unpermittedOtherMatter hIncluded
  rcases hPermitted with hIncidental | hTax | hExemption | hCharge
  · exact hIncidental
  · exact hTax
  · exact hExemption
  · exact hCharge

theorem section77_has_four_classification_subjects :
    section77MoneyBillSubjects.length = 4 := by rfl

theorem section77_has_four_permitted_matter_categories :
    section77PermittedMatters.length = 4 := by rfl

/-- Section 77(3): money Bills use the section 75 procedure, while
Parliament must legislate a procedure for amending them before Parliament. -/
structure Section77MoneyBillProcedure where
  usesSection75Procedure : Prop
  ActProvidesPreParliamentAmendmentProcedure : Prop

def Section77MoneyBillProcedure.valid (p : Section77MoneyBillProcedure) : Prop :=
  p.usesSection75Procedure ∧ p.ActProvidesPreParliamentAmendmentProcedure

/-- Positive section 77(3) witness: the Bill uses section 75 and an Act
provides the required pre-Parliament amendment procedure. -/
def section77_3_compliant_procedure_witness : Section77MoneyBillProcedure where
  usesSection75Procedure := True
  ActProvidesPreParliamentAmendmentProcedure := True

theorem section77_3_compliant_procedure_is_valid :
    section77_3_compliant_procedure_witness.valid := by
  simp [Section77MoneyBillProcedure.valid,
    section77_3_compliant_procedure_witness]

/-- Countermodel: a money Bill is not considered under section 75. -/
def section77_3_missing_section75_countermodel : Section77MoneyBillProcedure where
  usesSection75Procedure := False
  ActProvidesPreParliamentAmendmentProcedure := True

theorem section77_3_requires_section75_procedure :
    ¬ section77_3_missing_section75_countermodel.valid := by
  simp [Section77MoneyBillProcedure.valid,
    section77_3_missing_section75_countermodel]

/-- Countermodel: no Act provides a procedure to amend money Bills before
Parliament. -/
def section77_3_missing_amendment_procedure_countermodel :
    Section77MoneyBillProcedure where
  usesSection75Procedure := True
  ActProvidesPreParliamentAmendmentProcedure := False

theorem section77_3_requires_act_amendment_procedure :
    ¬ section77_3_missing_amendment_procedure_countermodel.valid := by
  simp [Section77MoneyBillProcedure.valid,
    section77_3_missing_amendment_procedure_countermodel]

/-- Complete section 77 composition. Classification under subsection (1)
is evaluated first; only a Bill classified as a money Bill is then subject
to the universal content restriction in subsection (2) and the procedural
duties in subsection (3). -/
structure Section77BillCompliance where
  classification : MoneyBillClassification
  contents : Section77UniversalPermittedScope MoneyBillPermittedMatter
  procedure : Section77MoneyBillProcedure

def Section77BillCompliance.valid (b : Section77BillCompliance) : Prop :=
  b.classification.valid ∧
  (b.classification.classifiedAsMoneyBill →
    b.contents.compliant ∧ b.procedure.valid)

/-- Positive integrated witness satisfying the classification, content
and procedure requirements of section 77(1)–(3). -/
def section77_complete_money_bill_witness : Section77BillCompliance where
  classification := section77_1_appropriation_witness
  contents := section77_2_all_four_categories_witness
  procedure := section77_3_compliant_procedure_witness

theorem section77_complete_money_bill_is_valid :
    section77_complete_money_bill_witness.valid := by
  change section77_1_appropriation_witness.valid ∧
    (True →
      section77_2_all_four_categories_witness.compliant ∧
      section77_3_compliant_procedure_witness.valid)
  constructor
  · exact section77_1_appropriation_classifies_money_bill
  · intro _
    exact ⟨section77_2_all_four_categories_witness_is_compliant,
      section77_3_compliant_procedure_is_valid⟩

/-- A Bill may be correctly classified as a money Bill yet fail section
77(2) because it contains an unrelated matter. Classification remains
true; the Bill's overall section 77 compliance is false. -/
def section77_money_bill_with_unpermitted_content_countermodel :
    Section77BillCompliance where
  classification := section77_1_appropriation_witness
  contents := section77_2_unpermitted_matter_in_money_bill_countermodel
  procedure := section77_3_compliant_procedure_witness

theorem section77_money_bill_content_restriction_is_independent :
    section77_money_bill_with_unpermitted_content_countermodel.classification.classifiedAsMoneyBill ∧
    ¬ section77_money_bill_with_unpermitted_content_countermodel.valid := by
  constructor
  · simp [section77_money_bill_with_unpermitted_content_countermodel,
      section77_1_appropriation_witness]
  · intro hValid
    have hMoney :
        section77_money_bill_with_unpermitted_content_countermodel.classification.classifiedAsMoneyBill := by
      simp [section77_money_bill_with_unpermitted_content_countermodel,
        section77_1_appropriation_witness]
    have hContents := hValid.2 hMoney
    exact section77_2_same_type_unpermitted_matter_is_excluded hContents.1

/-- A Bill satisfying none of subsection (1)'s grounds is not a money
Bill; subsections (2) and (3) therefore do not attach money-Bill duties
to that classification. -/
def section77_non_money_bill_witness : Section77BillCompliance where
  classification :=
    { appropriatesMoney := False
      imposesNationalTaxesLeviesDutiesOrSurcharges := False
      abolishesReducesOrGrantsExemptionsFromNationalTaxesLeviesDutiesOrSurcharges := False
      authorisesDirectChargesAgainstNationalRevenueFund := False
      isBillEnvisagedBySection214 := False
      classifiedAsMoneyBill := False }
  contents := section77_2_unpermitted_matter_in_money_bill_countermodel
  procedure := section77_3_missing_section75_countermodel

theorem section77_non_money_bill_does_not_trigger_money_bill_duties :
    section77_non_money_bill_witness.valid := by
  simp [Section77BillCompliance.valid,
    section77_non_money_bill_witness,
    MoneyBillClassification.valid,
    MoneyBillClassification.hasConstitutionalSubject,
    MoneyBillSubject.applies, section77MoneyBillSubjects]


theorem section77_money_bills_use_section75
    (p : Section77MoneyBillProcedure) (h : p.valid) :
    p.usesSection75Procedure := h.1

theorem section77_amendment_procedure_must_be_provided_by_act
    (p : Section77MoneyBillProcedure) (h : p.valid) :
    p.ActProvidesPreParliamentAmendmentProcedure := h.2

theorem section78_committee_has_nine_assembly_and_nine_provincial_members
    (m : MediationCommitteeComposition) (h : m.valid) :
    m.assemblyRepresentatives = 9 ∧ m.ncopProvincialDelegates = 9 :=
  ⟨h.1, h.2.1⟩

theorem section78_assembly_representation_uses_rules_and_proportionality
    (m : MediationCommitteeComposition) (h : m.valid) :
    m.assemblyElectionProcedurePrescribedByAssemblyRulesAndOrders ∧
    m.partiesRepresentedInSubstantiallySameProportionAsInAssembly :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem section79_ncop_participation_trigger_has_two_alternative_bases
    (d : PresidentialBillDecision) :
    d.ncopParticipationRequired =
      (d.reservationsConcernNCOPProceduralMatter ∨
       d.originalBillUsedSection74_1_2_or_3b_orSection76) := rfl

theorem section80_application_threshold_is_at_least_one_third
    (a : ParliamentaryConstitutionalChallenge) (h : a.eligible) :
    a.membersSupporting * 3 ≥ a.totalAssemblyMembers := h.2.2.2.1

theorem section80_application_deadline_is_thirty_days
    (a : ParliamentaryConstitutionalChallenge) (h : a.eligible) :
    a.daysAfterAssent ≤ 30 := h.2.2.2.2.1

theorem section80_applicants_are_assembly_members
    (a : ParliamentaryConstitutionalChallenge) (h : a.eligible) :
    a.applicantsAreNationalAssemblyMembers := h.1

theorem section80_interim_suspension_is_discretionary_and_conditioned
    (a : ParliamentaryConstitutionalChallenge)
    (h : a.compliant) (hOrder : a.courtOrdersInterimSuspension) :
    a.interestsOfJusticeRequireInterimSuspension ∧
      a.applicationHasReasonableProspectOfSuccess ∧
      a.interimSuspensionCoversOnlyAllOrPartOfChallengedAct ∧
      a.interimSuspensionContinuesOnlyUntilCourtDecidesApplication := h.2.1 hOrder

theorem section80_every_filed_application_meets_eligibility
    (a : ParliamentaryConstitutionalChallenge) (h : a.compliant)
    (hFiled : a.applicationFiled) :
    a.eligible :=
  h.1 hFiled

def section80_under_supported_application_countermodel :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 32
  totalAssemblyMembers := 100
  daysAfterAssent := 10
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := False
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := False
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := False
  courtOrdersInterimSuspension := False
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := False
  courtOrdersApplicantsToPayCosts := False

theorem section80_under_supported_filed_application_is_noncompliant :
    ¬ section80_under_supported_application_countermodel.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    section80_under_supported_application_countermodel]

def section80_late_application_countermodel :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 31
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := False
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := False
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := False
  courtOrdersInterimSuspension := False
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := False
  courtOrdersApplicantsToPayCosts := False

theorem section80_late_filed_application_is_noncompliant :
    ¬ section80_late_application_countermodel.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    section80_late_application_countermodel]

/-- Positive standing and timing witness: one third of the full Assembly
supports an application filed on the thirtieth day after assent. -/
def section80_valid_application_witness :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 30
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := False
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := False
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := False
  courtOrdersInterimSuspension := False
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := False
  courtOrdersApplicantsToPayCosts := False

theorem section80_valid_application_is_compliant :
    section80_valid_application_witness.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    section80_valid_application_witness]

/-- Countermodel: support and timing are sufficient, but the applicants
are not members of the National Assembly. -/
def section80_non_member_applicants_countermodel :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := False
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 10
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := False
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := False
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := False
  courtOrdersInterimSuspension := False
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := False
  courtOrdersApplicantsToPayCosts := False

theorem section80_applicants_must_be_assembly_members :
    ¬ section80_non_member_applicants_countermodel.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    section80_non_member_applicants_countermodel]

/-- Positive witness for the Court's discretionary interim-suspension
power when both constitutional conditions and the scope/duration limits
are satisfied. -/
def section80_interim_suspension_witness :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 12
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := True
  applicationHasReasonableProspectOfSuccess := True
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := True
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := True
  courtOrdersInterimSuspension := True
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := False
  courtOrdersApplicantsToPayCosts := False

theorem section80_interim_suspension_witness_is_compliant :
    section80_interim_suspension_witness.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    ParliamentaryConstitutionalChallenge.interimSuspensionAuthorised,
    section80_interim_suspension_witness]

/-- Countermodel: an interim suspension is ordered although the
interests of justice do not require it. -/
def section80_suspension_without_justice_countermodel :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 12
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := True
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := True
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := True
  courtOrdersInterimSuspension := True
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := False
  courtOrdersApplicantsToPayCosts := False

theorem section80_suspension_requires_interests_of_justice :
    ¬ section80_suspension_without_justice_countermodel.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    ParliamentaryConstitutionalChallenge.interimSuspensionAuthorised,
    section80_suspension_without_justice_countermodel]

/-- Countermodel: an interim suspension is ordered despite the
application having no reasonable prospect of success. -/
def section80_suspension_without_prospects_countermodel :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 12
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := True
  applicationHasReasonableProspectOfSuccess := False
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := True
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := True
  courtOrdersInterimSuspension := True
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := True
  courtOrdersApplicantsToPayCosts := False

theorem section80_suspension_requires_reasonable_prospect :
    ¬ section80_suspension_without_prospects_countermodel.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    ParliamentaryConstitutionalChallenge.interimSuspensionAuthorised,
    section80_suspension_without_prospects_countermodel]

/-- Positive witness for the discretionary costs power: the application
was unsuccessful and lacked a reasonable prospect of success. -/
def section80_costs_order_witness :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 12
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := False
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := False
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := False
  courtOrdersInterimSuspension := False
  applicationUnsuccessful := True
  applicationLackedReasonableProspectOfSuccess := True
  courtOrdersApplicantsToPayCosts := True

theorem section80_costs_order_witness_is_compliant :
    section80_costs_order_witness.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    section80_costs_order_witness]

/-- Countermodel: costs are ordered despite the application having had
a reasonable prospect of success. -/
def section80_costs_despite_reasonable_prospect_countermodel :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 12
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := True
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := False
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := False
  courtOrdersInterimSuspension := False
  applicationUnsuccessful := True
  applicationLackedReasonableProspectOfSuccess := False
  courtOrdersApplicantsToPayCosts := True

theorem section80_costs_require_no_reasonable_prospect :
    ¬ section80_costs_despite_reasonable_prospect_countermodel.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    section80_costs_despite_reasonable_prospect_countermodel]

/-- Countermodel: costs are ordered for an application that was not
unsuccessful, even though it lacked reasonable prospects. -/
def section80_costs_for_successful_application_countermodel :
    ParliamentaryConstitutionalChallenge where
  applicationFiled := True
  applicantsAreNationalAssemblyMembers := True
  membersSupporting := 34
  totalAssemblyMembers := 100
  daysAfterAssent := 12
  seeksDeclarationOfUnconstitutionality := True
  interestsOfJusticeRequireInterimSuspension := False
  applicationHasReasonableProspectOfSuccess := False
  interimSuspensionCoversOnlyAllOrPartOfChallengedAct := False
  interimSuspensionContinuesOnlyUntilCourtDecidesApplication := False
  courtOrdersInterimSuspension := False
  applicationUnsuccessful := False
  applicationLackedReasonableProspectOfSuccess := True
  courtOrdersApplicantsToPayCosts := True

theorem section80_costs_require_unsuccessful_application :
    ¬ section80_costs_for_successful_application_countermodel.compliant := by
  simp [ParliamentaryConstitutionalChallenge.compliant,
    ParliamentaryConstitutionalChallenge.eligible,
    section80_costs_for_successful_application_countermodel]


/-- Section 81's commencement alternatives are publication itself or a
different date determined under the Act. No calendar date is inferred. -/
inductive ActCommencementTrigger where
  | publication
  | dateDeterminedByAct
  deriving DecidableEq, Repr

noncomputable def ActCommencement.trigger (a : ActCommencement) : ActCommencementTrigger := by
  classical
  exact if a.takesEffectOnPublication then .publication else .dateDeterminedByAct

theorem section81_effective_act_requires_assent_and_publication
    (a : ActCommencement) (h : a.effective) :
    a.assentedAndSigned ∧ a.published := ⟨h.1, h.2.1⟩

theorem section81_effective_act_uses_one_commencement_alternative
    (a : ActCommencement) (h : a.effective) :
    a.takesEffectOnPublication ∨ a.commencementDateDeterminedByAct := by
  rcases h.2.2.2 with hPublication | hAct
  · exact Or.inl hPublication.1
  · exact Or.inr hAct.1

theorem section81_effective_act_requires_prompt_publication
    (a : ActCommencement) (h : a.effective) :
    a.publishedPromptly := h.2.2.1

theorem section82_signed_copy_is_conclusive_evidence
    (a : ParliamentaryActSafekeeping) (h : a.valid) :
    a.signedCopyIsConclusiveEvidence := h.1

theorem section82_custody_follows_publication
    (a : ParliamentaryActSafekeeping) (h : a.valid) :
    a.afterPublicationEntrustedToConstitutionalCourt := h.2

end SouthAfricaConstitution.Parliament


/-! ## Fifteenth Amendment: National Assembly floor-crossing repeal

The Fifteenth Amendment removed the residual Schedule 6A qualification
from section 46(1) and the Schedule 6A exception in section 47(3)(c).
The national/provincial Schedule 6A had already been repealed by the
Fourteenth Amendment, which commenced on the same date. These provisions
are recorded as consequential textual cleanup and removal of the remaining
membership exception, not as a revival or extension of floor-crossing.
-/

/-- Sections 46(1) and 47(3)(c), as amended by the Fifteenth Amendment. -/
structure FifteenthAmendmentNationalAssemblyFloorCrossing where
  section46Schedule6AQualificationRemoved : Prop
  section47PartyDepartureExceptionRemoved : Prop
  nationalProvincialSchedule6AAlreadyRepealedByFourteenth : Prop
  commencementOn17April2009 : Prop

def FifteenthAmendmentNationalAssemblyFloorCrossing.valid
    (r : FifteenthAmendmentNationalAssemblyFloorCrossing) : Prop :=
  r.section46Schedule6AQualificationRemoved ∧
  r.section47PartyDepartureExceptionRemoved ∧
  r.nationalProvincialSchedule6AAlreadyRepealedByFourteenth ∧
  r.commencementOn17April2009

theorem fifteenth_amendment_removes_national_assembly_schedule6a_qualification
    (r : FifteenthAmendmentNationalAssemblyFloorCrossing) (h : r.valid) :
    r.section46Schedule6AQualificationRemoved := h.1

theorem fifteenth_amendment_removes_national_assembly_party_departure_exception
    (r : FifteenthAmendmentNationalAssemblyFloorCrossing) (h : r.valid) :
    r.section47PartyDepartureExceptionRemoved := h.2.1
