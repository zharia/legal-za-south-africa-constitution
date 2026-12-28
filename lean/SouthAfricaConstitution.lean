import Lean
import SouthAfricaConstitution.Rights
import SouthAfricaConstitution.Rights.Detailed
import SouthAfricaConstitution.Government
import SouthAfricaConstitution.Parliament
import SouthAfricaConstitution.Schedules
import SouthAfricaConstitution.Executive
import SouthAfricaConstitution.Provinces
import SouthAfricaConstitution.LocalGovernment
import SouthAfricaConstitution.Judiciary
import SouthAfricaConstitution.Chapter9
import SouthAfricaConstitution.PublicAdministration
import SouthAfricaConstitution.SecurityServices
import SouthAfricaConstitution.TraditionalLeadership
import SouthAfricaConstitution.Finance
import SouthAfricaConstitution.GeneralProvisions
import SouthAfricaConstitution.Schedules
import SouthAfricaConstitution.Interpretation

/-!
# South African Constitution — formal model

This initial module deliberately distinguishes a machine-readable
classification of provisions from a legal interpretation of those provisions.
No legal conclusion is inferred merely from a provision's label or prose.
-/

namespace SouthAfricaConstitution

/-- Ontology: `ZA-CONST:Provision`. A precise pointer into the source text. -/
structure ProvisionRef where
  sectionNumber : Nat
  subsection : Option Nat := none
  paragraph : Option String := none
  deriving DecidableEq, Repr

/-- Ontology: `ZA-CONST:Actor` / `ZA-CONST:LegalRole`. The constitutional addressee named by a provision. -/
inductive Bearer where
  | everyone
  | person
  | citizen
  | adultCitizen
  | child
  | state
  | nationalGovernment
  | provincialGovernment
  | municipality
  | legislature
  | executive
  | judiciary
  | organOfState
  deriving DecidableEq, Repr

/-- Ontology: `ZA-CONST:NormativeElement`. A deliberately small vocabulary for classifying normative language. -/
inductive NormativeForce where
  | must
  | mustNot
  | may
  | hasRight
  | isEntitled
  deriving DecidableEq, Repr

/--
A provision annotation, not yet a semantic interpretation.
The fields 'act' and 'qualification' retain human-readable descriptions;
formal predicates will be introduced only with an explicit interpretation record.
-/
structure NormativeAnnotation where
  ref : ProvisionRef
  bearer : Bearer
  force : NormativeForce
  act : String
  qualification : Option String := none
  deriving Repr

/-- Values expressly enumerated in section 1(a)–(d). -/
inductive FoundingValue where
  | humanDignity
  | achievementOfEquality
  | advancementOfHumanRightsAndFreedoms
  | nonRacialism
  | nonSexism
  | constitutionalSupremacy
  | ruleOfLaw
  | universalAdultSuffrage
  | nationalCommonVotersRoll
  | regularElections
  | multiPartyDemocraticGovernment
  | accountability
  | responsiveness
  | openness
  deriving DecidableEq, Repr

/-- Section 1's founding values, preserving their textual grouping. -/
def foundingValueGroups : List (List FoundingValue) :=
  [ [ .humanDignity, .achievementOfEquality,
      .advancementOfHumanRightsAndFreedoms ]
  , [ .nonRacialism, .nonSexism ]
  , [ .constitutionalSupremacy, .ruleOfLaw ]
  , [ .universalAdultSuffrage, .nationalCommonVotersRoll,
      .regularElections, .multiPartyDemocraticGovernment,
      .accountability, .responsiveness, .openness ]
  ]

/-- Section 1: the Republic is one sovereign democratic state founded
on the canonical grouped catalogue of section 1(a)–(d) values. -/
structure RepublicFoundingStatus where
  oneRepublic : Prop
  sovereignState : Prop
  democraticState : Prop
  foundingValues : List FoundingValue

def RepublicFoundingStatus.valid (r : RepublicFoundingStatus) : Prop :=
  r.oneRepublic ∧ r.sovereignState ∧ r.democraticState ∧
  r.foundingValues = foundingValueGroups.flatten

theorem section1_founding_status_uses_all_enumerated_values
    (r : RepublicFoundingStatus) (h : r.valid) :
    r.foundingValues = foundingValueGroups.flatten :=
  h.2.2.2

/-- Section 1(a)–(d) contains four textual groups of founding values. -/
theorem section1_has_four_founding_value_groups :
    foundingValueGroups.length = 4 := by rfl

/-- The four groups contain 3, 2, 2 and 7 elements respectively. -/
theorem section1_founding_value_group_sizes :
    foundingValueGroups.map List.length = [3, 2, 2, 7] := by rfl

/-- All fourteen founding-value entries are distinct across the groups. -/
theorem section1_founding_values_are_distinct :
    foundingValueGroups.flatten.Nodup := by decide

/-- The grouped enumeration contains fourteen entries in total. -/
theorem section1_founding_value_count :
    foundingValueGroups.flatten.length = 14 := by decide

/--
The constitutional identity stated in section 1 is represented independently
of the finite founding-value catalogue. The three predicates retain the
three distinct characterisations of the Republic; the nested list preserves
the four textual groups rather than flattening away their structure.
-/
structure Section1RepublicText where
  oneRepublic : Prop
  sovereignRepublic : Prop
  democraticRepublic : Prop
  enumeratedFoundingValueGroups : List (List FoundingValue)

/-- Faithfulness to the express structure of section 1's opening sentence. -/
def Section1RepublicText.faithful (r : Section1RepublicText) : Prop :=
  r.oneRepublic ∧
  r.sovereignRepublic ∧
  r.democraticRepublic ∧
  r.enumeratedFoundingValueGroups = foundingValueGroups

/-- A faithful section 1 model retains all three state-character predicates
and the complete, ordered, four-part founding-value structure. -/
theorem section1_text_faithfulness_components
    (r : Section1RepublicText) (h : r.faithful) :
    r.oneRepublic ∧
    r.sovereignRepublic ∧
    r.democraticRepublic ∧
    r.enumeratedFoundingValueGroups = foundingValueGroups := h

/-- The founding-value groups in a faithful section 1 model are not merely
four arbitrary lists: each group is exactly the corresponding source group. -/
theorem section1_faithful_model_preserves_each_group
    (r : Section1RepublicText) (h : r.faithful) :
    r.enumeratedFoundingValueGroups = foundingValueGroups := h.2.2.2

/-- Section 1's four groups are retained in their enacted textual order. -/
theorem section1_faithful_model_preserves_group_order
    (r : Section1RepublicText) (h : r.faithful) :
    r.enumeratedFoundingValueGroups.map List.length = [3, 2, 2, 7] := by
  rw [section1_faithful_model_preserves_each_group r h]
  exact section1_founding_value_group_sizes

/-- Every founding value in the faithful section 1 model is one of the
fourteen expressly enumerated values. -/
theorem section1_faithful_model_has_no_unenumerated_value
    (r : Section1RepublicText) (h : r.faithful) :
    ∀ value, value ∈ r.enumeratedFoundingValueGroups.flatten →
      value ∈ foundingValueGroups.flatten := by
  intro value hv
  rw [section1_faithful_model_preserves_each_group r h] at hv
  exact hv

/-- The faithful model contains exactly fourteen founding-value entries. -/
theorem section1_faithful_model_value_count
    (r : Section1RepublicText) (h : r.faithful) :
    r.enumeratedFoundingValueGroups.flatten.length = 14 := by
  rw [section1_faithful_model_preserves_each_group r h]
  exact section1_founding_value_count

/-
Interpretive boundary: this structure formalises the constitutional text's
three state-character predicates and its exact founding-value enumeration.
It does not purport to define judicial tests for dignity, equality,
non-racialism, non-sexism, the rule of law, democracy or the other open-textured
values. Those tests are interpretive inputs, not missing words in the text.
-/



/-- The twelve official languages after commencement of the Eighteenth Amendment. -/
inductive OfficialLanguage where
  | sepedi
  | sesotho
  | setswana
  | siSwati
  | tshivenda
  | xitsonga
  | afrikaans
  | southAfricanSignLanguage
  | english
  | isiNdebele
  | isiXhosa
  | isiZulu
  deriving DecidableEq, Repr

/-- Section 6(1), as amended by the Eighteenth Amendment Act, 2023. -/
def officialLanguages : List OfficialLanguage :=
  [ .sepedi, .sesotho, .setswana, .siSwati, .tshivenda, .xitsonga
  , .afrikaans, .southAfricanSignLanguage, .english, .isiNdebele
  , .isiXhosa, .isiZulu
  ]

theorem official_languages_count : officialLanguages.length = 12 := by
  rfl

/-- Each language is listed once in the amended section 6(1) catalogue. -/
theorem official_languages_are_distinct : officialLanguages.Nodup := by
  decide

/-- Every constructor of the amended constitutional official-language type
occurs in the exact twelve-language section 6(1) catalogue. -/
theorem every_official_language_is_in_amended_list :
    ∀ language : OfficialLanguage, language ∈ officialLanguages := by
  intro language
  cases language <;> simp [officialLanguages]

/-- Section 29(2)'s generic language-choice model, specialised to the
Constitution's amended OfficialLanguage type. The wrapper requires the
model's official-language predicate to coincide exactly with section 6(1)'s
twelve-language catalogue; it cannot silently admit or omit a language. -/
structure Section29ConstitutionalLanguageEntitlement
    (Person Institution : Type) where
  entitlement :
    Rights.Detailed.Section29UniversalPublicEducationLanguageEntitlement
      Person Institution OfficialLanguage
  officialLanguagePredicateMatchesAmendedList :
    ∀ language : OfficialLanguage,
      entitlement.isOfficialLanguage language ↔ language ∈ officialLanguages

theorem section29_language_choice_domain_is_exactly_amended_official_list
    {Person Institution : Type}
    (scope : Section29ConstitutionalLanguageEntitlement Person Institution)
    (language : OfficialLanguage) :
    scope.entitlement.isOfficialLanguage language ↔
      language ∈ officialLanguages :=
  scope.officialLanguagePredicateMatchesAmendedList language

/-- A language listed in amended section 6(1) satisfies the official-language
premise of the section 29(2) person-indexed entitlement. -/
theorem section29_constitutional_language_choice_right_for_listed_language
    {Person Institution : Type}
    (scope : Section29ConstitutionalLanguageEntitlement Person Institution)
    (person : Person) (institution : Institution) (language : OfficialLanguage)
    (hListed : language ∈ officialLanguages)
    (hPublic : scope.entitlement.isPublicEducationalInstitution institution)
    (hChoice : scope.entitlement.choosesOfficialLanguage person language)
    (hPracticable :
      scope.entitlement.languageEducationReasonablyPracticable institution language) :
    scope.entitlement.hasRightToReceiveEducationInChosenOfficialLanguage
      person institution language :=
  Rights.Detailed.section29_2_everyone_has_language_choice_right_when_reasonably_practicable
    scope.entitlement person institution language
    ((scope.officialLanguagePredicateMatchesAmendedList language).2 hListed)
    hPublic hChoice hPracticable

/-- Exact ordered list enacted by section 1(a) of Act 3 of 2023. -/
theorem official_languages_exact_eighteenth_amendment_order :
    officialLanguages =
      [ .sepedi, .sesotho, .setswana, .siSwati, .tshivenda, .xitsonga
      , .afrikaans, .southAfricanSignLanguage, .english, .isiNdebele
      , .isiXhosa, .isiZulu ] := rfl

/-!
The pinned English Constitution source predates the Eighteenth Amendment.
Keep its eleven-language catalogue as a distinct historical version and
model the Gazette replacement as a source transformation. This does not
resolve the amendment's legal commencement date; that evidence remains in
EighteenthAmendmentCommencementEvidence below.
-/

/-- The eleven official-language entries in the pinned pre-amendment text. -/
inductive HistoricalOfficialLanguage where
  | sepedi
  | sesotho
  | setswana
  | siSwati
  | tshivenda
  | xitsonga
  | afrikaans
  | english
  | isiNdebele
  | isiXhosa
  | isiZulu
  deriving DecidableEq, Repr

/-- Source-order catalogue in section 6(1) of the pinned historical text. -/
def historicalOfficialLanguages : List HistoricalOfficialLanguage :=
  [ .sepedi, .sesotho, .setswana, .siSwati, .tshivenda, .xitsonga
  , .afrikaans, .english, .isiNdebele, .isiXhosa, .isiZulu ]

/-- Translate a historical language entry to the corresponding amended
catalogue entry; the Eighteenth Amendment adds sign language separately. -/
def HistoricalOfficialLanguage.toAmended : HistoricalOfficialLanguage → OfficialLanguage
  | .sepedi => .sepedi
  | .sesotho => .sesotho
  | .setswana => .setswana
  | .siSwati => .siSwati
  | .tshivenda => .tshivenda
  | .xitsonga => .xitsonga
  | .afrikaans => .afrikaans
  | .english => .english
  | .isiNdebele => .isiNdebele
  | .isiXhosa => .isiXhosa
  | .isiZulu => .isiZulu

theorem historical_official_languages_count :
    historicalOfficialLanguages.length = 11 := by
  rfl

theorem historical_official_languages_are_distinct :
    historicalOfficialLanguages.Nodup := by
  decide

/-- The amendment preserves every historical entry, in its original order;
the only entry in the amended list outside this mapped historical list is
South African Sign Language. -/
theorem section6_1_amendment_preserves_original_languages :
    historicalOfficialLanguages.map HistoricalOfficialLanguage.toAmended =
      officialLanguages.filter
        (fun language => language != .southAfricanSignLanguage) := by
  decide

theorem section6_1_amendment_increases_catalogue_by_one :
    officialLanguages.length = historicalOfficialLanguages.length + 1 := by
  decide

theorem section6_1_amendment_adds_south_african_sign_language :
    OfficialLanguage.southAfricanSignLanguage ∈ officialLanguages := by
  decide

/-- Eighteenth Amendment Act 3 of 2023, section 1(a), English
replacement payload. The Gazette's quotation delimiters are excluded; the
clause wording and punctuation are retained. -/
def eighteenthAmendmentSection6_1SourceText : String :=
  "(1) The official languages of the Republic are Sepedi, Sesotho, Setswana, siSwati, Tshivenda, Xitsonga, Afrikaans, South African Sign Language, English, isiNdebele, isiXhosa and isiZulu."

/-- Literal source-payload equality for section 6(1), including the enacted
ordering, capitalisation and final punctuation. -/
theorem eighteenth_amendment_section6_1_exact_source_text :
    eighteenthAmendmentSection6_1SourceText =
      "(1) The official languages of the Republic are Sepedi, Sesotho, Setswana, siSwati, Tshivenda, Xitsonga, Afrikaans, South African Sign Language, English, isiNdebele, isiXhosa and isiZulu." := rfl

/-- Eighteenth Amendment Act 3 of 2023, section 1(b), English replacement
payload as printed in the Gazette. The Gazette's outer quotation delimiters
are excluded; square brackets around former subparagraph (iii) are retained
because the amendment prints that material as an omission. Line breaks and
the source indentation are preserved. -/
def eighteenthAmendmentSection6_5_aSourceText : String :=
  "(a) promote, and create conditions for, the development and use of—\n           (i) all official languages; and\n           (ii) the Khoi, Nama and San languages; and\n           [(iii) sign language; and]"

/-- Literal source-payload equality for the amended section 6(5)(a), including
the em dash, subparagraph markers, punctuation and printed omission marker. -/
theorem eighteenth_amendment_section6_5_a_exact_source_text :
    eighteenthAmendmentSection6_5_aSourceText =
      "(a) promote, and create conditions for, the development and use of—\n           (i) all official languages; and\n           (ii) the Khoi, Nama and San languages; and\n           [(iii) sign language; and]" := rfl


/-- South African Sign Language is expressly included in the amended list. -/
theorem south_african_sign_language_is_official :
    OfficialLanguage.southAfricanSignLanguage ∈ officialLanguages := by
  decide

/-! ## Eighteenth Amendment: official-language change-set

The Eighteenth Amendment Act 3 of 2023 changes only section 6(1) and
section 6(5)(a). Its commencement evidence is modelled separately because
the corrected proclamation records a March signature date but was published
in the Gazette in June 2026, while the Justice Acts index records the former
as the commencement date.
-/

/-- The two substantive section 6 changes made by the Eighteenth Amendment. -/
structure EighteenthAmendmentSection6ChangeSet where
  section6OneIncludesSouthAfricanSignLanguage : Prop
  section6OneListsTwelveOfficialLanguages : Prop
  section6FiveAUsesAllOfficialLanguagesAndKhoiNamaSan : Prop
  formerSeparateSignLanguageLimbRemoved : Prop

def EighteenthAmendmentSection6ChangeSet.valid
    (a : EighteenthAmendmentSection6ChangeSet) : Prop :=
  a.section6OneIncludesSouthAfricanSignLanguage ∧
  a.section6OneListsTwelveOfficialLanguages ∧
  a.section6FiveAUsesAllOfficialLanguagesAndKhoiNamaSan ∧
  a.formerSeparateSignLanguageLimbRemoved

/-- Positive witness for the Eighteenth Amendment's complete Section 6
change-set: South African Sign Language joins the twelve-language catalogue,
the development duty covers all official languages and the Khoi/Nama/San
languages, and the former separate sign-language limb is removed. -/
def eighteenth_amendment_section6_effects : EighteenthAmendmentSection6ChangeSet where
  section6OneIncludesSouthAfricanSignLanguage := True
  section6OneListsTwelveOfficialLanguages := True
  section6FiveAUsesAllOfficialLanguagesAndKhoiNamaSan := True
  formerSeparateSignLanguageLimbRemoved := True

theorem eighteenth_amendment_section6_effects_are_valid :
    eighteenth_amendment_section6_effects.valid := by
  simp [EighteenthAmendmentSection6ChangeSet.valid,
    eighteenth_amendment_section6_effects]

theorem eighteenth_amendment_removes_former_separate_sign_language_limb :
    eighteenth_amendment_section6_effects.formerSeparateSignLanguageLimbRemoved :=
  (eighteenth_amendment_section6_effects_are_valid).2.2.2

/-- The amendment's two substantive changes are separately exposed. -/
theorem eighteenth_amendment_section6_change_set
    (a : EighteenthAmendmentSection6ChangeSet)
    (h : a.valid) :
    a.section6OneIncludesSouthAfricanSignLanguage ∧
    a.section6OneListsTwelveOfficialLanguages ∧
    a.section6FiveAUsesAllOfficialLanguagesAndKhoiNamaSan ∧
    a.formerSeparateSignLanguageLimbRemoved := h

/-- Dated primary-source evidence relevant to commencement. The date fields
are YYYYMMDD. This record deliberately preserves both official dates rather
than silently choosing between the signature date and Gazette publication. -/
structure EighteenthAmendmentCommencementEvidence where
  assentDate : Nat
  ActGazettePublicationDate : Nat
  proclamationSignatureDate : Nat
  proclamationGazettePublicationDate : Nat
  erratumGazettePublicationDate : Nat
  proclamationStatesImmediateEffect : Prop
  JusticeIndexRecordsSignatureDateAsCommencement : Prop
  legalCommencementDateRequiresResolution : Prop

def EighteenthAmendmentCommencementEvidence.valid
    (e : EighteenthAmendmentCommencementEvidence) : Prop :=
  e.assentDate = 20230719 ∧
  e.ActGazettePublicationDate = 20230727 ∧
  e.proclamationSignatureDate = 20260326 ∧
  e.proclamationGazettePublicationDate = 20260626 ∧
  e.erratumGazettePublicationDate = 20260702 ∧
  e.proclamationStatesImmediateEffect ∧
  e.JusticeIndexRecordsSignatureDateAsCommencement ∧
  e.legalCommencementDateRequiresResolution

/-- The commencement model retains the conflicting dated evidence and
does not equate signature with promulgation. -/
theorem eighteenth_amendment_commencement_evidence_preserves_date_issue
    (e : EighteenthAmendmentCommencementEvidence)
    (h : e.valid) :
    e.proclamationSignatureDate = 20260326 ∧
    e.proclamationGazettePublicationDate = 20260626 ∧
    e.erratumGazettePublicationDate = 20260702 ∧
    e.legalCommencementDateRequiresResolution :=
  ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

/-- A law considered by the abstract validity model. -/
structure Law where
  name : String
  consistentWithConstitution : Prop

/-- Section 2: constitutional inconsistency entails invalidity. -/
def constitutionallyValid (law : Law) : Prop :=
  law.consistentWithConstitution

theorem inconsistent_law_is_invalid (law : Law)
    (h : ¬ law.consistentWithConstitution) :
    ¬ constitutionallyValid law := by
  exact h

/-- Section 2 applies the same invalidity consequence to conduct as to law. -/
structure ConstitutionalConduct where
  description : String
  consistentWithConstitution : Prop

def constitutionallyValidConduct (conduct : ConstitutionalConduct) : Prop :=
  conduct.consistentWithConstitution

theorem inconsistent_conduct_is_invalid
    (conduct : ConstitutionalConduct)
    (h : ¬ conduct.consistentWithConstitution) :
    ¬ constitutionallyValidConduct conduct := by
  exact h

/-
The theorem above is a minimal formal rendering of the validity consequence
expressed in section 2. It does not decide whether any real-world law or
conduct is inconsistent; that requires separately formalised criteria.
-/

/-- Section 2 also imposes a positive duty to fulfil constitutional
obligations, independently of the invalidity consequence for inconsistent
law or conduct. -/
structure Section2ConstitutionalObligation where
  obligationImposedByConstitution : Prop
  obligationFulfilled : Prop

def Section2ConstitutionalObligation.compliant
    (o : Section2ConstitutionalObligation) : Prop :=
  o.obligationImposedByConstitution → o.obligationFulfilled

/--
A complete abstract statement of section 2's three distinct limbs:
constitutional supremacy, invalidity of inconsistent law or conduct, and
fulfilment of constitutional obligations. Consistency predicates are inputs
from substantive constitutional models; this structure does not decide them
by string matching.
-/
structure Section2SupremacyRule where
  constitutionIsSupremeLaw : Prop
  lawConsistentWithConstitution : Prop
  inconsistentLawIsInvalid : Prop
  conductConsistentWithConstitution : Prop
  inconsistentConductIsInvalid : Prop
  constitutionalObligationsFulfilled : Prop

def Section2SupremacyRule.valid (r : Section2SupremacyRule) : Prop :=
  r.constitutionIsSupremeLaw ∧
  (¬ r.lawConsistentWithConstitution → r.inconsistentLawIsInvalid) ∧
  (¬ r.conductConsistentWithConstitution → r.inconsistentConductIsInvalid) ∧
  r.constitutionalObligationsFulfilled

theorem section2_supremacy_rule_retains_all_three_limbs
    (r : Section2SupremacyRule) (h : r.valid) :
    r.constitutionIsSupremeLaw ∧
    (¬ r.lawConsistentWithConstitution → r.inconsistentLawIsInvalid) ∧
    (¬ r.conductConsistentWithConstitution → r.inconsistentConductIsInvalid) ∧
    r.constitutionalObligationsFulfilled := h

theorem section2_inconsistent_law_invalid_in_complete_rule
    (r : Section2SupremacyRule) (h : r.valid)
    (hinconsistent : ¬ r.lawConsistentWithConstitution) :
    r.inconsistentLawIsInvalid :=
  h.2.1 hinconsistent

theorem section2_inconsistent_conduct_invalid_in_complete_rule
    (r : Section2SupremacyRule) (h : r.valid)
    (hinconsistent : ¬ r.conductConsistentWithConstitution) :
    r.inconsistentConductIsInvalid :=
  h.2.2.1 hinconsistent

theorem section2_obligation_fulfilment_is_independent_limb
    (r : Section2SupremacyRule) (h : r.valid) :
    r.constitutionalObligationsFulfilled :=
  h.2.2.2


/-! ## Chapter 1: founding provisions beyond the founding-value catalogue -/

/-- Section 3(3) is a legislative duty with three distinct subject matters.
It does not itself prescribe the detailed statutory grounds or procedures. -/
structure CitizenshipLegislationDuty where
  providesForAcquisition : Prop
  providesForLoss : Prop
  providesForRestoration : Prop

def CitizenshipLegislationDuty.discharge
    (d : CitizenshipLegislationDuty) : Prop :=
  d.providesForAcquisition ∧ d.providesForLoss ∧ d.providesForRestoration

/-- The shared status required by section 3(1). A citizen is a person
classified as a citizen by the framework; every such person must carry the
same South African citizenship status. The model does not prescribe the
statutory grounds by which citizenship is acquired, lost or restored. -/
inductive CitizenshipStatus where
  | southAfrican
  | other
  deriving DecidableEq, Repr

structure Section3CommonCitizenship (Person : Type) where
  isCitizen : Person → Prop
  citizenshipStatus : Person → CitizenshipStatus

def Section3CommonCitizenship.valid
    {Person : Type} (c : Section3CommonCitizenship Person) : Prop :=
  ∀ person, c.isCitizen person →
    c.citizenshipStatus person = CitizenshipStatus.southAfrican

/-- Section 3: one common South African citizenship. The section 3(2)
equality relations are quantified over pairs of persons who are citizens,
not over non-citizens. They concern equal legal entitlement and equal
subjection, not identical circumstances or outcomes. -/
structure CitizenshipFramework where
  person : Type
  commonSouthAfricanCitizenship : Section3CommonCitizenship person
  citizensEquallyEntitledToRightsPrivilegesAndBenefits :
    person → person → Prop
  citizensEquallySubjectToDutiesAndResponsibilities :
    person → person → Prop
  nationalLegislationDuty : CitizenshipLegislationDuty

def CitizenshipFramework.complete (c : CitizenshipFramework) : Prop :=
  c.commonSouthAfricanCitizenship.valid ∧
  (∀ first second : c.person,
    c.commonSouthAfricanCitizenship.isCitizen first →
    c.commonSouthAfricanCitizenship.isCitizen second →
    c.citizensEquallyEntitledToRightsPrivilegesAndBenefits first second) ∧
  (∀ first second : c.person,
    c.commonSouthAfricanCitizenship.isCitizen first →
    c.commonSouthAfricanCitizenship.isCitizen second →
    c.citizensEquallySubjectToDutiesAndResponsibilities first second) ∧
  c.nationalLegislationDuty.discharge

theorem section3_complete_framework_preserves_all_four_rules
    (c : CitizenshipFramework) (h : c.complete) :
    c.commonSouthAfricanCitizenship.valid ∧
    (∀ first second : c.person,
      c.commonSouthAfricanCitizenship.isCitizen first →
      c.commonSouthAfricanCitizenship.isCitizen second →
      c.citizensEquallyEntitledToRightsPrivilegesAndBenefits first second) ∧
    (∀ first second : c.person,
      c.commonSouthAfricanCitizenship.isCitizen first →
      c.commonSouthAfricanCitizenship.isCitizen second →
      c.citizensEquallySubjectToDutiesAndResponsibilities first second) ∧
    c.nationalLegislationDuty.discharge := h

/-- Section 3(1): every person classified as a citizen has the one common
South African citizenship status. -/
theorem section3_1_every_citizen_has_common_south_african_status
    (c : CitizenshipFramework) (h : c.complete) (person : c.person)
    (hc : c.commonSouthAfricanCitizenship.isCitizen person) :
    c.commonSouthAfricanCitizenship.citizenshipStatus person =
      CitizenshipStatus.southAfrican :=
  h.1 person hc

/-- A citizen assigned a different status violates the common-citizenship
rule, independently of the equality and legislation limbs. -/
def section3_1_non_common_status_countermodel :
    Section3CommonCitizenship Bool where
  isCitizen := fun _ => True
  citizenshipStatus := fun _ => CitizenshipStatus.other

theorem section3_1_common_status_is_required :
    ¬ section3_1_non_common_status_countermodel.valid := by
  intro h
  have hStatus := h true True.intro
  cases hStatus

/-- Every pair of citizens is equally entitled to citizenship rights,
privileges and benefits under section 3(2)(a). -/
theorem section3_equal_entitlement_applies_to_every_citizen_pair
    (c : CitizenshipFramework) (h : c.complete)
    (first second : c.person)
    (hFirst : c.commonSouthAfricanCitizenship.isCitizen first)
    (hSecond : c.commonSouthAfricanCitizenship.isCitizen second) :
    c.citizensEquallyEntitledToRightsPrivilegesAndBenefits first second :=
  h.2.1 first second hFirst hSecond

/-- Every pair of citizens is equally subject to citizenship duties and
responsibilities under section 3(2)(b). -/
theorem section3_equal_duty_applies_to_every_citizen_pair
    (c : CitizenshipFramework) (h : c.complete)
    (first second : c.person)
    (hFirst : c.commonSouthAfricanCitizenship.isCitizen first)
    (hSecond : c.commonSouthAfricanCitizenship.isCitizen second) :
    c.citizensEquallySubjectToDutiesAndResponsibilities first second :=
  h.2.2.1 first second hFirst hSecond

/-- A framework that treats two citizens as unequal in their entitlement to
citizenship rights, privileges and benefits violates section 3(2)(a). -/
def section3_unequal_entitlement_countermodel : CitizenshipFramework where
  person := Bool
  commonSouthAfricanCitizenship :=
    { isCitizen := fun _ => True
      citizenshipStatus := fun _ => CitizenshipStatus.southAfrican }
  citizensEquallyEntitledToRightsPrivilegesAndBenefits :=
    fun first second => first = second
  citizensEquallySubjectToDutiesAndResponsibilities := fun _ _ => True
  nationalLegislationDuty :=
    { providesForAcquisition := True
      providesForLoss := True
      providesForRestoration := True }

theorem section3_unequal_entitlement_is_invalid :
    ¬ section3_unequal_entitlement_countermodel.complete := by
  intro h
  have hUnequal := h.2.1 true false True.intro True.intro
  cases hUnequal

/-- A framework that treats two citizens as unequal in their subjection to
citizenship duties violates section 3(2)(b), independently of entitlement. -/
def section3_unequal_duty_countermodel : CitizenshipFramework where
  person := Bool
  commonSouthAfricanCitizenship :=
    { isCitizen := fun _ => True
      citizenshipStatus := fun _ => CitizenshipStatus.southAfrican }
  citizensEquallyEntitledToRightsPrivilegesAndBenefits := fun _ _ => True
  citizensEquallySubjectToDutiesAndResponsibilities :=
    fun first second => first = second
  nationalLegislationDuty :=
    { providesForAcquisition := True
      providesForLoss := True
      providesForRestoration := True }

theorem section3_unequal_duty_is_invalid :
    ¬ section3_unequal_duty_countermodel.complete := by
  intro h
  have hUnequal := h.2.2.1 true false True.intro True.intro
  cases hUnequal

theorem section3_legislation_must_cover_acquisition_loss_restoration
    (c : CitizenshipFramework) (h : c.complete) :
    c.nationalLegislationDuty.providesForAcquisition ∧
      c.nationalLegislationDuty.providesForLoss ∧
      c.nationalLegislationDuty.providesForRestoration :=
  h.2.2.2

/-- Section 4 assigns determination of the national anthem to the President
by proclamation; the anthem itself is not hard-coded as a constitutional
string in this model. -/
structure NationalAnthemDetermination where
  determinedByPresident : Prop
  determinedByProclamation : Prop

def NationalAnthemDetermination.constitutionallySpecified
    (a : NationalAnthemDetermination) : Prop :=
  a.determinedByPresident ∧ a.determinedByProclamation

theorem section4_anthem_determination_requires_president_and_proclamation
    (a : NationalAnthemDetermination)
    (h : a.constitutionallySpecified) :
    a.determinedByPresident ∧ a.determinedByProclamation := h

/-- The six colours named in section 5; their arrangement and geometry are
defined by Schedule 1, not inferred from this colour set. -/
inductive NationalFlagColour where
  | black
  | gold
  | green
  | white
  | red
  | blue
  deriving DecidableEq, Repr

def section5FlagColours : List NationalFlagColour :=
  [ .black, .gold, .green, .white, .red, .blue ]

theorem section5_flag_has_six_named_colours :
    section5FlagColours.length = 6 := by rfl

/-- Section 5 couples the six named colours to the description and sketch
in Schedule 1; colour membership alone is not treated as the full flag. -/
structure Section5NationalFlagRule where
  namedColours : List NationalFlagColour
  conformsToSchedule1DescriptionAndSketch : Prop

def Section5NationalFlagRule.valid (f : Section5NationalFlagRule) : Prop :=
  f.namedColours = section5FlagColours ∧
  f.conformsToSchedule1DescriptionAndSketch

theorem section5_flag_rule_retains_colours_and_schedule_reference
    (f : Section5NationalFlagRule) (h : f.valid) :
    f.namedColours = section5FlagColours ∧
    f.conformsToSchedule1DescriptionAndSketch := h

theorem section5_flag_rule_has_exactly_six_named_colours
    (f : Section5NationalFlagRule) (h : f.valid) :
    f.namedColours.length = 6 := by
  rw [h.1]
  exact section5_flag_has_six_named_colours

/-- The considerations governing national/provincial selection of official
languages under section 6(3)(a). -/
structure GovernmentLanguageSelection where
  usageConsidered : Prop
  practicalityConsidered : Prop
  expenseConsidered : Prop
  regionalCircumstancesConsidered : Prop
  populationNeedsAndPreferencesBalanced : Prop
  officialLanguagesUsed : List OfficialLanguage

def GovernmentLanguageSelection.compliant
    (s : GovernmentLanguageSelection) : Prop :=
  s.usageConsidered ∧ s.practicalityConsidered ∧ s.expenseConsidered ∧
  s.regionalCircumstancesConsidered ∧ s.populationNeedsAndPreferencesBalanced ∧
  s.officialLanguagesUsed.length ≥ 2 ∧ s.officialLanguagesUsed.Nodup

/-- Section 6(3)(a) requires at least two distinct official languages, not
merely a list containing two entries that may name the same language. -/
theorem section6_3_a_requires_two_distinct_official_languages
    (s : GovernmentLanguageSelection) (h : s.compliant) :
    s.officialLanguagesUsed.length ≥ 2 ∧ s.officialLanguagesUsed.Nodup := by
  exact ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩

/-- Duplicate entries cannot satisfy the constitutional minimum of two
official languages. -/
theorem section6_3_a_rejects_duplicate_language_entries
    (s : GovernmentLanguageSelection)
    (hDuplicate : ¬ s.officialLanguagesUsed.Nodup) :
    ¬ s.compliant := by
  intro h
  exact hDuplicate h.2.2.2.2.2.2

/-- The structural parent of section 6(3) introduces two operative
branches: national/provincial government language choice and municipal
resident-language consideration. The branches have separate models. -/
inductive Section6_3Branch where
  | nationalAndProvincialGovernment
  | municipality
  deriving DecidableEq, Repr

def section6_3Branches : List Section6_3Branch :=
  [.nationalAndProvincialGovernment, .municipality]

theorem section6_3_parent_has_exactly_two_operative_branches :
    section6_3Branches =
      [.nationalAndProvincialGovernment, .municipality] := rfl

theorem section6_3_parent_branch_catalogue_is_duplicate_free :
    section6_3Branches.Nodup := by
  decide

/-- Section 6(3)(b): each municipality must take resident language usage and
preferences into account. -/
structure MunicipalLanguagePolicy where
  residentLanguageUsageConsidered : Prop
  residentLanguagePreferencesConsidered : Prop

def MunicipalLanguagePolicy.compliant (p : MunicipalLanguagePolicy) : Prop :=
  p.residentLanguageUsageConsidered ∧ p.residentLanguagePreferencesConsidered

/-- The duty is universal over the municipalities, rather than satisfied by
a single municipal policy example. The municipality type is left open so the
model does not hard-code a changing statutory municipal register. -/
structure MunicipalLanguageAdministration where
  municipality : Type
  policyFor : municipality → MunicipalLanguagePolicy

def MunicipalLanguageAdministration.compliant
    (a : MunicipalLanguageAdministration) : Prop :=
  ∀ municipality : a.municipality, (a.policyFor municipality).compliant

theorem section6_3_b_every_municipality_must_consider_usage_and_preferences
    (a : MunicipalLanguageAdministration) (h : a.compliant)
    (municipality : a.municipality) :
    (a.policyFor municipality).residentLanguageUsageConsidered ∧
    (a.policyFor municipality).residentLanguagePreferencesConsidered :=
  h municipality

/-- Omitting resident language usage for one municipality violates the
universal section 6(3)(b) duty even when its preferences are considered. -/
def section6_3_b_omits_usage_for_one_municipality :
    MunicipalLanguageAdministration where
  municipality := Bool
  policyFor := fun municipality =>
    { residentLanguageUsageConsidered := municipality = false
      residentLanguagePreferencesConsidered := True }

theorem section6_3_b_usage_consideration_cannot_be_omitted :
    ¬ section6_3_b_omits_usage_for_one_municipality.compliant := by
  intro h
  have hMissing : true = false := (h true).1
  cases hMissing

/-- Omitting resident language preferences is independently non-compliant,
even when language usage is considered. -/
def section6_3_b_omits_preferences_for_one_municipality :
    MunicipalLanguageAdministration where
  municipality := Bool
  policyFor := fun municipality =>
    { residentLanguageUsageConsidered := True
      residentLanguagePreferencesConsidered := municipality = false }

theorem section6_3_b_preferences_cannot_be_omitted :
    ¬ section6_3_b_omits_preferences_for_one_municipality.compliant := by
  intro h
  have hMissing : true = false := (h true).2
  cases hMissing

/-- Section 6(5): the four distinct language classes within the
Pan South African Language Board's development/use and respect mandates. -/
inductive ProtectedLanguageClass where
  | allOfficialLanguages
  | khoiNamaAndSanLanguages
  | languagesCommonlyUsedByCommunities
  | languagesUsedForReligiousPurposes
  deriving DecidableEq, Repr

def section6BoardResponsibilities : List ProtectedLanguageClass :=
  [ .allOfficialLanguages, .khoiNamaAndSanLanguages
  , .languagesCommonlyUsedByCommunities, .languagesUsedForReligiousPurposes
  ]

theorem section6_has_four_board_language_classes :
    section6BoardResponsibilities.length = 4 := by rfl

/-- The three named language groups within the amended section 6(5)(a)
scope. Each value represents a language within the stated group. -/
inductive KhoiNamaSanLanguageGroup where
  | khoi
  | nama
  | san
  deriving DecidableEq, Repr

structure KhoiNamaSanLanguage where
  name : String
  group : KhoiNamaSanLanguageGroup
  deriving Repr

/-- Examples expressly named in section 6(5)(b)(i), plus an open constructor
for other languages commonly used by South African communities. The source
spelling "Telegu" is retained in the constructor name. -/
inductive CommunityLanguage where
  | german
  | greek
  | gujarati
  | hindi
  | portuguese
  | tamil
  | teleguAsPrinted
  | urdu
  | otherCommonlyUsed (name : String)
  deriving DecidableEq, Repr

def section6CommunityLanguageExamples : List CommunityLanguage :=
  [ .german, .greek, .gujarati, .hindi, .portuguese, .tamil
  , .teleguAsPrinted, .urdu
  ]

theorem section6_community_language_examples_count :
    section6CommunityLanguageExamples.length = 8 := by rfl

theorem section6_community_language_examples_are_distinct :
    section6CommunityLanguageExamples.Nodup := by decide

/-- Examples expressly named in section 6(5)(b)(ii), plus an open constructor
for other languages used for religious purposes in South Africa. -/
inductive ReligiousLanguage where
  | arabic
  | hebrew
  | sanskrit
  | otherUsedForReligiousPurposes (name : String)
  deriving DecidableEq, Repr

def section6ReligiousLanguageExamples : List ReligiousLanguage :=
  [ .arabic, .hebrew, .sanskrit ]

theorem section6_religious_language_examples_count :
    section6ReligiousLanguageExamples.length = 3 := by rfl

theorem section6_religious_language_examples_are_distinct :
    section6ReligiousLanguageExamples.Nodup := by decide

/-- Section 6(5)(a): for every official language and every Khoi, Nama or San
language, the Board must both promote development/use and create conditions
for development/use. -/
structure LanguageBoardDevelopmentDuty where
  promotesDevelopmentAndUseOfOfficialLanguages : OfficialLanguage → Prop
  createsConditionsForOfficialLanguageDevelopmentAndUse : OfficialLanguage → Prop
  promotesDevelopmentAndUseOfKhoiNamaAndSanLanguages : KhoiNamaSanLanguage → Prop
  createsConditionsForKhoiNamaAndSanLanguageDevelopmentAndUse : KhoiNamaSanLanguage → Prop

def LanguageBoardDevelopmentDuty.compliant
    (d : LanguageBoardDevelopmentDuty) : Prop :=
  (∀ language : OfficialLanguage,
    d.promotesDevelopmentAndUseOfOfficialLanguages language ∧
    d.createsConditionsForOfficialLanguageDevelopmentAndUse language) ∧
  (∀ language : KhoiNamaSanLanguage,
    d.promotesDevelopmentAndUseOfKhoiNamaAndSanLanguages language ∧
    d.createsConditionsForKhoiNamaAndSanLanguageDevelopmentAndUse language)

/-- Section 6(5)(b): promotion and ensuring respect are separate duties for
all commonly used community languages and all languages used for religious
purposes in South Africa. -/
structure LanguageBoardRespectDuty where
  promotesRespectForCommunityLanguages : CommunityLanguage → Prop
  ensuresRespectForCommunityLanguages : CommunityLanguage → Prop
  promotesRespectForReligiousLanguages : ReligiousLanguage → Prop
  ensuresRespectForReligiousLanguages : ReligiousLanguage → Prop

def LanguageBoardRespectDuty.compliant
    (d : LanguageBoardRespectDuty) : Prop :=
  (∀ language : CommunityLanguage,
    d.promotesRespectForCommunityLanguages language ∧
    d.ensuresRespectForCommunityLanguages language) ∧
  (∀ language : ReligiousLanguage,
    d.promotesRespectForReligiousLanguages language ∧
    d.ensuresRespectForReligiousLanguages language)

/-- The Pan South African Language Board's establishment and both
subsection 6(5) mandates, with their separate duties and language domains. -/
structure LanguageBoardMandate where
  establishedByNationalLegislation : Prop
  developmentDuty : LanguageBoardDevelopmentDuty
  respectDuty : LanguageBoardRespectDuty

def LanguageBoardMandate.dischargeShown (m : LanguageBoardMandate) : Prop :=
  m.establishedByNationalLegislation ∧
  m.developmentDuty.compliant ∧
  m.respectDuty.compliant

theorem section6_5_board_mandate_preserves_establishment_and_both_subsections
    (m : LanguageBoardMandate) (h : m.dischargeShown) :
    m.establishedByNationalLegislation ∧
    m.developmentDuty.compliant ∧
    m.respectDuty.compliant := h

/-- Section 6(5)(a) requires promotion and condition creation for every
official language, including South African Sign Language. -/
theorem section6_5_a_requires_promotion_and_condition_creation
    (d : LanguageBoardDevelopmentDuty) (h : d.compliant) :
    ∀ language : OfficialLanguage,
      d.promotesDevelopmentAndUseOfOfficialLanguages language ∧
      d.createsConditionsForOfficialLanguageDevelopmentAndUse language :=
  h.1

theorem section6_5_a_covers_all_khoi_nama_and_san_languages
    (d : LanguageBoardDevelopmentDuty) (h : d.compliant) :
    ∀ language : KhoiNamaSanLanguage,
      d.promotesDevelopmentAndUseOfKhoiNamaAndSanLanguages language ∧
      d.createsConditionsForKhoiNamaAndSanLanguageDevelopmentAndUse language :=
  h.2

theorem eighteenth_amendment_section6_5_a_exact_duty_groups
    (d : LanguageBoardDevelopmentDuty) (h : d.compliant) :
    (∀ language : OfficialLanguage,
      d.promotesDevelopmentAndUseOfOfficialLanguages language ∧
      d.createsConditionsForOfficialLanguageDevelopmentAndUse language) ∧
    (∀ language : KhoiNamaSanLanguage,
      d.promotesDevelopmentAndUseOfKhoiNamaAndSanLanguages language ∧
      d.createsConditionsForKhoiNamaAndSanLanguageDevelopmentAndUse language) := h

/-- Section 6(5)(b)(i): the Board must both promote and ensure respect for
each commonly used community language, not merely for an illustrative list. -/
theorem section6_5_b_community_languages_require_promotion_and_respect
    (d : LanguageBoardRespectDuty) (h : d.compliant) :
    ∀ language : CommunityLanguage,
      d.promotesRespectForCommunityLanguages language ∧
      d.ensuresRespectForCommunityLanguages language :=
  h.1

/-- Section 6(5)(b)(ii): the Board must both promote and ensure respect for
each language used for religious purposes in South Africa. -/
theorem section6_5_b_religious_languages_require_promotion_and_respect
    (d : LanguageBoardRespectDuty) (h : d.compliant) :
    ∀ language : ReligiousLanguage,
      d.promotesRespectForReligiousLanguages language ∧
      d.ensuresRespectForReligiousLanguages language :=
  h.2

/-- Missing condition creation for even one official language defeats the
section 6(5)(a) development duty. -/
def section6_5_a_omits_sign_language_conditions : LanguageBoardDevelopmentDuty where
  promotesDevelopmentAndUseOfOfficialLanguages := fun _ => True
  createsConditionsForOfficialLanguageDevelopmentAndUse :=
    fun language => language ≠ .southAfricanSignLanguage
  promotesDevelopmentAndUseOfKhoiNamaAndSanLanguages := fun _ => True
  createsConditionsForKhoiNamaAndSanLanguageDevelopmentAndUse := fun _ => True

theorem section6_5_a_sign_language_conditions_are_required :
    ¬ section6_5_a_omits_sign_language_conditions.compliant := by
  intro h
  exact (h.1 .southAfricanSignLanguage).2 rfl

/-- Promotion without ensuring respect for a named community language is
insufficient to discharge section 6(5)(b)(i). -/
def section6_5_b_omits_community_language_respect : LanguageBoardRespectDuty where
  promotesRespectForCommunityLanguages := fun _ => True
  ensuresRespectForCommunityLanguages := fun language => language ≠ .german
  promotesRespectForReligiousLanguages := fun _ => True
  ensuresRespectForReligiousLanguages := fun _ => True

theorem section6_5_b_community_respect_is_required :
    ¬ section6_5_b_omits_community_language_respect.compliant := by
  intro h
  exact (h.1 .german).2 rfl

/-- Ensuring respect without promotion is also insufficient for the
section 6(5)(b)(ii) religious-language duty. -/
def section6_5_b_omits_religious_language_promotion : LanguageBoardRespectDuty where
  promotesRespectForCommunityLanguages := fun _ => True
  ensuresRespectForCommunityLanguages := fun _ => True
  promotesRespectForReligiousLanguages := fun language => language ≠ .arabic
  ensuresRespectForReligiousLanguages := fun _ => True

theorem section6_5_b_religious_promotion_is_required :
    ¬ section6_5_b_omits_religious_language_promotion.compliant := by
  intro h
  exact (h.2 .arabic).1 rfl


/-! ## Preamble — source-bounded declaration, adoption and closing invocation -/

/-- The four acknowledgements made by the people in the Preamble. -/
inductive PreambleAcknowledgement where
  | recognisesInjusticesOfPast
  | honoursThoseWhoSufferedForJusticeAndFreedom
  | respectsThoseWhoBuiltAndDevelopedCountry
  | affirmsCountryBelongsToAllUnitedInDiversity
  deriving DecidableEq, Repr

/-- Fine-grained acknowledgement elements, preserving the complete wording
of each of the four source paragraphs. The final paragraph contains two
separable propositions: belonging and unity in diversity. -/
inductive PreambleAcknowledgementDetail where
  | recognisesInjusticesOfOurPast
  | honoursThoseWhoSufferedForJusticeAndFreedomInOurLand
  | respectsThoseWhoHaveWorkedToBuildAndDevelopOurCountry
  | southAfricaBelongsToAllWhoLiveInIt
  | southAfricaIsUnitedInOurDiversity
  deriving DecidableEq, Repr

def preambleAcknowledgementDetails : List PreambleAcknowledgementDetail :=
  [ .recognisesInjusticesOfOurPast
  , .honoursThoseWhoSufferedForJusticeAndFreedomInOurLand
  , .respectsThoseWhoHaveWorkedToBuildAndDevelopOurCountry
  , .southAfricaBelongsToAllWhoLiveInIt
  , .southAfricaIsUnitedInOurDiversity ]

theorem preamble_has_five_acknowledgement_details :
    preambleAcknowledgementDetails.length = 5 := by rfl

theorem preamble_acknowledgement_details_are_distinct :
    preambleAcknowledgementDetails.Nodup := by decide

def preambleAcknowledgements : List PreambleAcknowledgement :=
  [ .recognisesInjusticesOfPast, .honoursThoseWhoSufferedForJusticeAndFreedom
  , .respectsThoseWhoBuiltAndDevelopedCountry
  , .affirmsCountryBelongsToAllUnitedInDiversity ]

theorem preamble_has_four_acknowledgements :
    preambleAcknowledgements.length = 4 := by rfl

theorem preamble_acknowledgements_are_distinct :
    preambleAcknowledgements.Nodup := by decide

/-- The four purposes expressly connected to the adoption of the Constitution. -/
inductive PreamblePurpose where
  | healPastDivisionsAndEstablishRightsBasedSociety
  | establishDemocraticOpenAndEquallyProtectedSociety
  | improveQualityOfLifeAndFreeHumanPotential
  | buildUnitedDemocraticSovereignSouthAfrica
  deriving DecidableEq, Repr

def preamblePurposes : List PreamblePurpose :=
  [ .healPastDivisionsAndEstablishRightsBasedSociety
  , .establishDemocraticOpenAndEquallyProtectedSociety
  , .improveQualityOfLifeAndFreeHumanPotential
  , .buildUnitedDemocraticSovereignSouthAfrica ]

theorem preamble_has_four_constitutional_purposes :
    preamblePurposes.length = 4 := by rfl

theorem preamble_purposes_are_distinct :
    preamblePurposes.Nodup := by decide

/--
The four purpose bullets contain nine separately identifiable textual
components. The grouped list below preserves the source's four-bullet
structure rather than flattening its conjuncts into a single undifferentiated
purpose.
-/
inductive PreamblePurposeDetail where
  | healPastDivisions
  | establishSocietyOnDemocraticValuesSocialJusticeAndFundamentalHumanRights
  | layFoundationsForDemocraticAndOpenSociety
  | governmentBasedOnWillOfPeople
  | everyCitizenEquallyProtectedByLaw
  | improveQualityOfLifeOfAllCitizens
  | freePotentialOfEachPerson
  | buildUnitedAndDemocraticSouthAfrica
  | takeRightfulPlaceAsSovereignStateInFamilyOfNations
  deriving DecidableEq, Repr

def preamblePurposeDetailsByGroup : List (List PreamblePurposeDetail) :=
  [ [ .healPastDivisions
    , .establishSocietyOnDemocraticValuesSocialJusticeAndFundamentalHumanRights ]
  , [ .layFoundationsForDemocraticAndOpenSociety
    , .governmentBasedOnWillOfPeople
    , .everyCitizenEquallyProtectedByLaw ]
  , [ .improveQualityOfLifeOfAllCitizens, .freePotentialOfEachPerson ]
  , [ .buildUnitedAndDemocraticSouthAfrica
    , .takeRightfulPlaceAsSovereignStateInFamilyOfNations ]
  ]

def preamblePurposeDetails : List PreamblePurposeDetail :=
  preamblePurposeDetailsByGroup.flatten

theorem preamble_has_four_purpose_groups :
    preamblePurposeDetailsByGroup.length = 4 := by rfl

theorem preamble_has_nine_purpose_details :
    preamblePurposeDetails.length = 9 := by rfl

theorem preamble_purpose_group_sizes :
    preamblePurposeDetailsByGroup.map List.length = [2, 3, 2, 2] := by rfl

theorem preamble_purpose_details_are_distinct :
    preamblePurposeDetails.Nodup := by decide

/--
The closing seven-line invocation is retained as textual material. Its
enumeration does not convert the invocation into an independently enforceable
duty or a condition of constitutional validity.
-/
inductive PreambleClosingInvocation where
  | mayGodProtectOurPeople
  | nkosiSikelelAfrika
  | morenaBolokaSetjhabaSaHeso
  | godSeenSuidAfrika
  | godBlessSouthAfrica
  | mudzimuFhatutshedzaAfurika
  | hosiKatekisaAfrika
  deriving DecidableEq, Repr

def preambleClosingInvocations : List PreambleClosingInvocation :=
  [ .mayGodProtectOurPeople, .nkosiSikelelAfrika
  , .morenaBolokaSetjhabaSaHeso, .godSeenSuidAfrika
  , .godBlessSouthAfrica, .mudzimuFhatutshedzaAfurika
  , .hosiKatekisaAfrika ]

theorem preamble_has_seven_closing_invocations :
    preambleClosingInvocations.length = 7 := by rfl

theorem preamble_closing_invocations_are_distinct :
    preambleClosingInvocations.Nodup := by decide

/--
The Preamble identifies the people of South Africa as its speaking subject and
records four distinct acknowledgements. These are textual propositions, not
factual findings about the present population.
-/
structure PreamblePeopleDeclaration where
  peopleOfSouthAfricaAreSpeaker : Prop
  acknowledgements : List PreambleAcknowledgement
  acknowledgementDetails : List PreambleAcknowledgementDetail

def PreamblePeopleDeclaration.complete (p : PreamblePeopleDeclaration) : Prop :=
  p.peopleOfSouthAfricaAreSpeaker ∧
  p.acknowledgements = preambleAcknowledgements ∧
  p.acknowledgementDetails = preambleAcknowledgementDetails

theorem preamble_people_declaration_names_its_speaker
    (p : PreamblePeopleDeclaration) (h : p.complete) :
    p.peopleOfSouthAfricaAreSpeaker :=
  h.1

theorem preamble_declaration_preserves_all_four_acknowledgements
    (p : PreamblePeopleDeclaration) (h : p.complete) :
    p.acknowledgements = preambleAcknowledgements :=
  h.2.1

theorem preamble_declaration_preserves_all_acknowledgement_details
    (p : PreamblePeopleDeclaration) (h : p.complete) :
    p.acknowledgementDetails = preambleAcknowledgementDetails :=
  h.2.2

/--
The adoption recital binds the stated adopting actor, the freely elected
representative route, adoption of this Constitution, its status as the
Republic's supreme law, and the four purposes introduced by "so as to".
-/
structure PreambleAdoption where
  adoptedByPeopleOfSouthAfrica : Prop
  throughFreelyElectedRepresentatives : Prop
  adoptsThisConstitution : Prop
  adoptedAsSupremeLawOfRepublic : Prop
  purposes : List PreamblePurpose
  purposeDetailsByGroup : List (List PreamblePurposeDetail)

def PreambleAdoption.complete (a : PreambleAdoption) : Prop :=
  a.adoptedByPeopleOfSouthAfrica ∧
  a.throughFreelyElectedRepresentatives ∧
  a.adoptsThisConstitution ∧
  a.adoptedAsSupremeLawOfRepublic ∧
  a.purposes = preamblePurposes ∧
  a.purposeDetailsByGroup = preamblePurposeDetailsByGroup

theorem preamble_adoption_requires_freely_elected_representatives
    (a : PreambleAdoption)
    (h : a.complete) :
    a.throughFreelyElectedRepresentatives := h.2.1

theorem preamble_adoption_identifies_constitution_as_supreme_law
    (a : PreambleAdoption)
    (h : a.complete) :
    a.adoptedAsSupremeLawOfRepublic := h.2.2.2.1

theorem preamble_adoption_preserves_all_four_purposes
    (a : PreambleAdoption)
    (h : a.complete) :
    a.purposes = preamblePurposes := h.2.2.2.2.1

theorem preamble_adoption_preserves_all_nine_purpose_details
    (a : PreambleAdoption)
    (h : a.complete) :
    a.purposeDetailsByGroup = preamblePurposeDetailsByGroup := h.2.2.2.2.2

/-- A flat view of the section 1 catalogue, derived from the grouped
enumeration so the same fourteen values cannot drift across duplicate lists. -/
def section1FoundingElements : List FoundingValue :=
  foundingValueGroups.flatten

theorem section1_has_fourteen_enumerated_elements :
    section1FoundingElements.length = 14 := by
  simpa [section1FoundingElements] using section1_founding_value_count


/-! ## Clause-level refinements: citizenship and language duties -/

theorem section3_3_requires_all_three_legislative_subjects
    (d : CitizenshipLegislationDuty)
    (h : d.discharge) :
    d.providesForAcquisition ∧ d.providesForLoss ∧
      d.providesForRestoration := h

/-- Countermodels make each of the three mandatory legislative
subjects independently non-omissible. -/
def section3_3_omits_acquisition_countermodel : CitizenshipLegislationDuty where
  providesForAcquisition := False
  providesForLoss := True
  providesForRestoration := True

def section3_3_omits_loss_countermodel : CitizenshipLegislationDuty where
  providesForAcquisition := True
  providesForLoss := False
  providesForRestoration := True

def section3_3_omits_restoration_countermodel : CitizenshipLegislationDuty where
  providesForAcquisition := True
  providesForLoss := True
  providesForRestoration := False

theorem section3_3_acquisition_cannot_be_omitted :
    ¬ section3_3_omits_acquisition_countermodel.discharge := by
  simp [CitizenshipLegislationDuty.discharge,
    section3_3_omits_acquisition_countermodel]

theorem section3_3_loss_cannot_be_omitted :
    ¬ section3_3_omits_loss_countermodel.discharge := by
  simp [CitizenshipLegislationDuty.discharge,
    section3_3_omits_loss_countermodel]

theorem section3_3_restoration_cannot_be_omitted :
    ¬ section3_3_omits_restoration_countermodel.discharge := by
  simp [CitizenshipLegislationDuty.discharge,
    section3_3_omits_restoration_countermodel]

/-- Section 6(2): the constitutional duty is to take practical and positive
measures directed to elevating status and advancing use across the indigenous
language domain. The domain is abstract because the Constitution does not
supply an exhaustive language register. These are action predicates, not a
strict guarantee that every measure immediately achieves its intended result. -/
structure Section6_2LanguageDuty where
  indigenousLanguage : Type
  practicalMeasuresTaken : indigenousLanguage → Prop
  positiveMeasuresTaken : indigenousLanguage → Prop
  measuresDirectedToElevatingStatus : indigenousLanguage → Prop
  measuresDirectedToAdvancingUse : indigenousLanguage → Prop

def Section6_2LanguageDuty.discharge
    (d : Section6_2LanguageDuty) : Prop :=
  ∀ language : d.indigenousLanguage,
    d.practicalMeasuresTaken language ∧
    d.positiveMeasuresTaken language ∧
    d.measuresDirectedToElevatingStatus language ∧
    d.measuresDirectedToAdvancingUse language

theorem section6_2_discharge_requires_practical_and_positive_measures
    (d : Section6_2LanguageDuty) (h : d.discharge)
    (language : d.indigenousLanguage) :
    d.practicalMeasuresTaken language ∧ d.positiveMeasuresTaken language :=
  ⟨(h language).1, (h language).2.1⟩

theorem section6_2_discharge_targets_every_indigenous_language
    (d : Section6_2LanguageDuty) (h : d.discharge)
    (language : d.indigenousLanguage) :
    d.practicalMeasuresTaken language ∧
    d.positiveMeasuresTaken language ∧
    d.measuresDirectedToElevatingStatus language ∧
    d.measuresDirectedToAdvancingUse language :=
  h language

theorem section6_2_discharge_preserves_both_stated_ends
    (d : Section6_2LanguageDuty) (h : d.discharge)
    (language : d.indigenousLanguage) :
    d.measuresDirectedToElevatingStatus language ∧
    d.measuresDirectedToAdvancingUse language :=
  ⟨(h language).2.2.1, (h language).2.2.2⟩

/-- Omitting measures directed to advancing the use of even one language in
the represented indigenous-language domain defeats the universal duty. -/
def section6_2_omits_advancement_for_one_language : Section6_2LanguageDuty where
  indigenousLanguage := Bool
  practicalMeasuresTaken := fun _ => True
  positiveMeasuresTaken := fun _ => True
  measuresDirectedToElevatingStatus := fun _ => True
  measuresDirectedToAdvancingUse := fun language => language = false

theorem section6_2_advancement_duty_covers_each_indigenous_language :
    ¬ section6_2_omits_advancement_for_one_language.discharge := by
  intro h
  have hMissing : true = false := (h true).2.2.2
  cases hMissing

/-- Practical measures are independently mandatory for each indigenous
language; the other three requirements may all be satisfied while this limb
is omitted for one language. -/
def section6_2_omits_practical_measures_for_one_language : Section6_2LanguageDuty where
  indigenousLanguage := Bool
  practicalMeasuresTaken := fun language => language = false
  positiveMeasuresTaken := fun _ => True
  measuresDirectedToElevatingStatus := fun _ => True
  measuresDirectedToAdvancingUse := fun _ => True

theorem section6_2_practical_measures_cannot_be_omitted :
    ¬ section6_2_omits_practical_measures_for_one_language.discharge := by
  intro h
  have hMissing : true = false := (h true).1
  cases hMissing

/-- Positive measures are distinct from merely practical measures. -/
def section6_2_omits_positive_measures_for_one_language : Section6_2LanguageDuty where
  indigenousLanguage := Bool
  practicalMeasuresTaken := fun _ => True
  positiveMeasuresTaken := fun language => language = false
  measuresDirectedToElevatingStatus := fun _ => True
  measuresDirectedToAdvancingUse := fun _ => True

theorem section6_2_positive_measures_cannot_be_omitted :
    ¬ section6_2_omits_positive_measures_for_one_language.discharge := by
  intro h
  have hMissing : true = false := (h true).2.1
  cases hMissing

/-- Elevating status is an independent end of the section 6(2) duty. -/
def section6_2_omits_status_elevation_for_one_language : Section6_2LanguageDuty where
  indigenousLanguage := Bool
  practicalMeasuresTaken := fun _ => True
  positiveMeasuresTaken := fun _ => True
  measuresDirectedToElevatingStatus := fun language => language = false
  measuresDirectedToAdvancingUse := fun _ => True

theorem section6_2_status_elevation_cannot_be_omitted :
    ¬ section6_2_omits_status_elevation_for_one_language.discharge := by
  intro h
  have hMissing : true = false := (h true).2.2.1
  cases hMissing

/-- Government actors named by section 6(3) and section 6(4):
the national government and each of the nine provincial governments. -/
inductive LanguageGovernment where
  | national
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

def languageGovernments : List LanguageGovernment :=
  [ .national, .easternCape, .freeState, .gauteng, .kwaZuluNatal
  , .limpopo, .mpumalanga, .northernCape, .northWest, .westernCape
  ]

theorem section6_has_national_and_nine_provincial_governments :
    languageGovernments.length = 10 := by rfl

theorem section6_government_domain_has_no_duplicates :
    languageGovernments.Nodup := by decide

/-- Each of the national and provincial governments must have a compliant
language-selection policy. This prevents a single compliant example from
standing in for all ten constitutional actors. -/
structure GovernmentLanguagePolicy where
  selectionFor : LanguageGovernment → GovernmentLanguageSelection

def GovernmentLanguagePolicy.compliant (p : GovernmentLanguagePolicy) : Prop :=
  ∀ government : LanguageGovernment, (p.selectionFor government).compliant

theorem section6_3_a_each_government_must_use_two_distinct_languages
    (p : GovernmentLanguagePolicy) (h : p.compliant)
    (government : LanguageGovernment) :
    (p.selectionFor government).officialLanguagesUsed.length ≥ 2 ∧
    (p.selectionFor government).officialLanguagesUsed.Nodup :=
  section6_3_a_requires_two_distinct_official_languages
    (p.selectionFor government) (h government)

/-- Each national/provincial government must consider all five section
6(3)(a) considerations. They remain distinct from the two-language minimum. -/
theorem section6_3_a_every_government_considers_all_five_factors
    (p : GovernmentLanguagePolicy) (h : p.compliant)
    (government : LanguageGovernment) :
    (p.selectionFor government).usageConsidered ∧
    (p.selectionFor government).practicalityConsidered ∧
    (p.selectionFor government).expenseConsidered ∧
    (p.selectionFor government).regionalCircumstancesConsidered ∧
    (p.selectionFor government).populationNeedsAndPreferencesBalanced := by
  have hs := h government
  exact ⟨hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.1, hs.2.2.2.2.1⟩

/-- A policy that satisfies the minimum for the national government but
fails it for one province is not compliant with section 6(3)(a). -/
def section6_3_a_omits_second_language_in_gauteng : GovernmentLanguagePolicy where
  selectionFor := fun government =>
    { usageConsidered := True
      practicalityConsidered := True
      expenseConsidered := True
      regionalCircumstancesConsidered := True
      populationNeedsAndPreferencesBalanced := True
      officialLanguagesUsed :=
        if government = .gauteng then [.english] else [.english, .isiZulu] }

theorem section6_3_a_minimum_applies_to_each_government :
    ¬ section6_3_a_omits_second_language_in_gauteng.compliant := by
  intro h
  have hMinimum :=
    (h .gauteng).2.2.2.2.2.1
  change (1 : Nat) ≥ 2 at hMinimum
  have hImpossible : ¬ (1 : Nat) ≥ 2 := by decide
  exact hImpossible hMinimum


/-- Section 6(4): each national/provincial government must regulate and
monitor its official-language use by both legislative and other measures.
The parity-of-esteem and equitable-treatment duties apply separately to
every official language, not merely to the languages selected for government
use. The subsection (2) duty remains undiminished. -/
structure Section6_4LanguageAdministration where
  legislativeMeasuresForRegulationAndMonitoring :
    LanguageGovernment → OfficialLanguage → Prop
  otherMeasuresForRegulationAndMonitoring :
    LanguageGovernment → OfficialLanguage → Prop
  preservesSection6_2Duty : Prop
  allOfficialLanguagesEnjoyParityOfEsteem : OfficialLanguage → Prop
  allOfficialLanguagesTreatedEquitably : OfficialLanguage → Prop

def Section6_4LanguageAdministration.compliant
    (a : Section6_4LanguageAdministration) : Prop :=
  (∀ government : LanguageGovernment, ∀ language : OfficialLanguage,
    a.legislativeMeasuresForRegulationAndMonitoring government language ∧
    a.otherMeasuresForRegulationAndMonitoring government language) ∧
  a.preservesSection6_2Duty ∧
  (∀ language : OfficialLanguage,
    a.allOfficialLanguagesEnjoyParityOfEsteem language) ∧
  (∀ language : OfficialLanguage,
    a.allOfficialLanguagesTreatedEquitably language)

theorem section6_4_regulation_and_monitoring_apply_to_every_government_language_pair
    (a : Section6_4LanguageAdministration) (h : a.compliant)
    (government : LanguageGovernment) (language : OfficialLanguage) :
    a.legislativeMeasuresForRegulationAndMonitoring government language ∧
    a.otherMeasuresForRegulationAndMonitoring government language :=
  h.1 government language

theorem section6_4_parity_and_equitable_treatment_apply_to_every_official_language
    (a : Section6_4LanguageAdministration) (h : a.compliant)
    (language : OfficialLanguage) :
    a.allOfficialLanguagesEnjoyParityOfEsteem language ∧
    a.allOfficialLanguagesTreatedEquitably language :=
  ⟨h.2.2.1 language, h.2.2.2 language⟩

theorem section6_4_compliance_preserves_subsection2
    (a : Section6_4LanguageAdministration) (h : a.compliant) :
    a.preservesSection6_2Duty := h.2.1

/-- Regulation without any "other measures" for a single province/language
pair cannot satisfy section 6(4). -/
def section6_4_omits_other_measures_for_gauteng_sign_language :
    Section6_4LanguageAdministration where
  legislativeMeasuresForRegulationAndMonitoring := fun _ _ => True
  otherMeasuresForRegulationAndMonitoring :=
    fun government language =>
      ¬ (government = .gauteng ∧ language = .southAfricanSignLanguage)
  preservesSection6_2Duty := True
  allOfficialLanguagesEnjoyParityOfEsteem := fun _ => True
  allOfficialLanguagesTreatedEquitably := fun _ => True

theorem section6_4_other_measures_are_required_for_each_pair :
    ¬ section6_4_omits_other_measures_for_gauteng_sign_language.compliant := by
  intro h
  have hMissing := (h.1 .gauteng .southAfricanSignLanguage).2
  exact hMissing ⟨rfl, rfl⟩

/-- Legislative measures are independently required for every government /
official-language pair; other measures alone do not satisfy the clause. -/
def section6_4_omits_legislative_measures_for_gauteng_sign_language :
    Section6_4LanguageAdministration where
  legislativeMeasuresForRegulationAndMonitoring :=
    fun government language =>
      ¬ (government = .gauteng ∧ language = .southAfricanSignLanguage)
  otherMeasuresForRegulationAndMonitoring := fun _ _ => True
  preservesSection6_2Duty := True
  allOfficialLanguagesEnjoyParityOfEsteem := fun _ => True
  allOfficialLanguagesTreatedEquitably := fun _ => True

theorem section6_4_legislative_measures_are_required_for_each_pair :
    ¬ section6_4_omits_legislative_measures_for_gauteng_sign_language.compliant := by
  intro h
  have hMissing := (h.1 .gauteng .southAfricanSignLanguage).1
  exact hMissing ⟨rfl, rfl⟩

/-- The universal parity obligation cannot be discharged if one official
language is excluded, even where all other languages receive parity. -/
def section6_4_omits_sign_language_parity :
    Section6_4LanguageAdministration where
  legislativeMeasuresForRegulationAndMonitoring := fun _ _ => True
  otherMeasuresForRegulationAndMonitoring := fun _ _ => True
  preservesSection6_2Duty := True
  allOfficialLanguagesEnjoyParityOfEsteem :=
    fun language => language ≠ .southAfricanSignLanguage
  allOfficialLanguagesTreatedEquitably := fun _ => True

theorem section6_4_parity_is_required_for_every_official_language :
    ¬ section6_4_omits_sign_language_parity.compliant := by
  intro h
  exact (h.2.2.1 .southAfricanSignLanguage) rfl

/-- Equitable treatment is independently required for each official
language; parity alone does not subsume it. -/
def section6_4_omits_equitable_treatment_for_isiZulu :
    Section6_4LanguageAdministration where
  legislativeMeasuresForRegulationAndMonitoring := fun _ _ => True
  otherMeasuresForRegulationAndMonitoring := fun _ _ => True
  preservesSection6_2Duty := True
  allOfficialLanguagesEnjoyParityOfEsteem := fun _ => True
  allOfficialLanguagesTreatedEquitably :=
    fun language => language ≠ .isiZulu

theorem section6_4_equitable_treatment_is_independent :
    ¬ section6_4_omits_equitable_treatment_for_isiZulu.compliant := by
  intro h
  exact (h.2.2.2 .isiZulu) rfl


/-! ## Seventeenth Amendment: Gazette replacement payload register

The following list records the English replacement/insertion payloads printed
in GG 36128. Outer quotation marks and layout indentation are excluded;
internal line breaks, wording, punctuation, and square-bracketed deletion
markers are retained. This is literal equality against the authored payload
register; independent extraction/hash verification of the source PDF remains
a separate provenance check. -/

def seventeenthAmendmentSourcePayloads : List String :=
  [ "(6) The Chief Justice is the head of the judiciary and exercises responsibility over the establishment and monitoring of norms and standards for the exercise of the judicial functions of all courts."
  , "(c) the [High Courts, including] High Court of South Africa, and any high court of appeal that may be established by an Act of Parliament to hear appeals from [High Courts] any court of a status similar to the High Court of South Africa;"
  , "(e) any other court established or recognised in terms of an Act of Parliament, including any court of a status similar to either the [High Courts] High Court of South Africa or the Magistrates’ Courts."
  , "(3) The Constitutional Court—\n(a) is the highest court [in all constitutional matters] of the Republic; and\n(b) may decide [only]—\n(i) constitutional matters[, and issues connected with decisions on constitutional matters]; and\n(ii) any other matter, if the Constitutional Court grants leave to appeal on the grounds that the matter raises an arguable point of law of general public importance which ought to be considered by that Court; and\n(c) makes the final decision whether a matter is [a constitutional matter or whether an issue is connected with a decision on a constitutional matter] within its jurisdiction."
  , "(5) The Constitutional Court makes the final decision whether an Act of Parliament, a provincial Act or conduct of the President is constitutional, and must confirm any order of invalidity made by the Supreme Court of Appeal, [a] the High Court of South Africa, or a court of similar status, before that order has any force."
  , "(3) (a) The Supreme Court of Appeal may decide appeals in any matter arising from the High Court of South Africa or a court of a status similar to the High Court of South Africa, except in respect of labour or competition matters to such extent as may be determined by an Act of Parliament.\n(b) The Supreme Court of Appeal may decide only—\n(i) appeals;\n(ii) issues connected with appeals; and\n(iii) any other matter that may be referred to it in circumstances defined by an Act of Parliament."
  , "High [Courts] Court of South Africa\n169. (1) [A] The High Court of South Africa may decide—\n(a) any constitutional matter except a matter that—\n(i) [only] the Constitutional Court [may decide] has agreed to hear directly in terms of section 167(6)(a); or\n(ii) is assigned by an Act of Parliament to another court of a status similar to [a] the High Court of South Africa; and\n(b) any other matter not assigned to another court by an Act of Parliament.\n(2) The High Court of South Africa consists of the Divisions determined by an Act of Parliament, which Act must provide for—\n(a) the establishing of Divisions, with one or more seats in a Division; and\n(b) the assigning of jurisdiction to a Division or a seat within a Division.\n(3) Each Division of the High Court of South Africa—\n(a) has a Judge President;\n(b) may have one or more Deputy Judges President; and\n(c) has the number of other judges determined in terms of national legislation."
  , "[Magistrates’ Courts and other] Other courts\n170. [Magistrates’ Courts and all other courts] All courts other than those referred to in sections 167, 168 and 169 may decide any matter determined by an Act of Parliament, but a court of a status lower than [a] the High Court of South Africa may not enquire into or rule on the constitutionality of any legislation or any conduct of the President."
  , "(a) The Supreme Court of Appeal, [a] the High Court of South Africa or a court of similar status may make an order concerning the constitutional validity of an Act of Parliament, a provincial Act or any conduct of the President, but an order of constitutional invalidity has no force unless it is confirmed by the Constitutional Court."
  , "Inherent power\n173. The Constitutional Court, the Supreme Court of Appeal and the High [Courts have] Court of South Africa each has the inherent power to protect and regulate their own process, and to develop the common law, taking into account the interests of justice."
  , "Appointment of acting judges\n175. (1) The President may appoint a woman or man to [be] serve as an acting Deputy Chief Justice or judge of the Constitutional Court if there is a vacancy in any of those offices, or if [a judge] the person holding such an office is absent.\nThe appointment must be made on the recommendation of the Cabinet member responsible for the administration of justice acting with the concurrence of the Chief Justice, and an appointment as acting Deputy Chief Justice must be made from the ranks of the judges who had been appointed to the Constitutional Court in terms of section 174(4).\n(2) The Cabinet member responsible for the administration of justice must appoint acting judges to other courts after consulting the senior judge of the court on which the acting judge will serve."
  , "(k) when considering matters relating to a specific Division of the High Court of South Africa, the Judge President of that [Court] Division and the Premier of the province concerned, or an alternate designated by each of them."
  ]

/-- Exact ordered payload equality for the eleven replacement/insertion
clauses in the Seventeenth Amendment Act. The ordering follows Act sections
1–10; section 3 contributes two distinct subsections. -/
theorem seventeenth_amendment_exact_replacement_payloads :
    seventeenthAmendmentSourcePayloads =
      [ "(6) The Chief Justice is the head of the judiciary and exercises responsibility over the establishment and monitoring of norms and standards for the exercise of the judicial functions of all courts."
      , "(c) the [High Courts, including] High Court of South Africa, and any high court of appeal that may be established by an Act of Parliament to hear appeals from [High Courts] any court of a status similar to the High Court of South Africa;"
      , "(e) any other court established or recognised in terms of an Act of Parliament, including any court of a status similar to either the [High Courts] High Court of South Africa or the Magistrates’ Courts."
      , "(3) The Constitutional Court—\n(a) is the highest court [in all constitutional matters] of the Republic; and\n(b) may decide [only]—\n(i) constitutional matters[, and issues connected with decisions on constitutional matters]; and\n(ii) any other matter, if the Constitutional Court grants leave to appeal on the grounds that the matter raises an arguable point of law of general public importance which ought to be considered by that Court; and\n(c) makes the final decision whether a matter is [a constitutional matter or whether an issue is connected with a decision on a constitutional matter] within its jurisdiction."
      , "(5) The Constitutional Court makes the final decision whether an Act of Parliament, a provincial Act or conduct of the President is constitutional, and must confirm any order of invalidity made by the Supreme Court of Appeal, [a] the High Court of South Africa, or a court of similar status, before that order has any force."
      , "(3) (a) The Supreme Court of Appeal may decide appeals in any matter arising from the High Court of South Africa or a court of a status similar to the High Court of South Africa, except in respect of labour or competition matters to such extent as may be determined by an Act of Parliament.\n(b) The Supreme Court of Appeal may decide only—\n(i) appeals;\n(ii) issues connected with appeals; and\n(iii) any other matter that may be referred to it in circumstances defined by an Act of Parliament."
      , "High [Courts] Court of South Africa\n169. (1) [A] The High Court of South Africa may decide—\n(a) any constitutional matter except a matter that—\n(i) [only] the Constitutional Court [may decide] has agreed to hear directly in terms of section 167(6)(a); or\n(ii) is assigned by an Act of Parliament to another court of a status similar to [a] the High Court of South Africa; and\n(b) any other matter not assigned to another court by an Act of Parliament.\n(2) The High Court of South Africa consists of the Divisions determined by an Act of Parliament, which Act must provide for—\n(a) the establishing of Divisions, with one or more seats in a Division; and\n(b) the assigning of jurisdiction to a Division or a seat within a Division.\n(3) Each Division of the High Court of South Africa—\n(a) has a Judge President;\n(b) may have one or more Deputy Judges President; and\n(c) has the number of other judges determined in terms of national legislation."
      , "[Magistrates’ Courts and other] Other courts\n170. [Magistrates’ Courts and all other courts] All courts other than those referred to in sections 167, 168 and 169 may decide any matter determined by an Act of Parliament, but a court of a status lower than [a] the High Court of South Africa may not enquire into or rule on the constitutionality of any legislation or any conduct of the President."
      , "(a) The Supreme Court of Appeal, [a] the High Court of South Africa or a court of similar status may make an order concerning the constitutional validity of an Act of Parliament, a provincial Act or any conduct of the President, but an order of constitutional invalidity has no force unless it is confirmed by the Constitutional Court."
      , "Inherent power\n173. The Constitutional Court, the Supreme Court of Appeal and the High [Courts have] Court of South Africa each has the inherent power to protect and regulate their own process, and to develop the common law, taking into account the interests of justice."
      , "Appointment of acting judges\n175. (1) The President may appoint a woman or man to [be] serve as an acting Deputy Chief Justice or judge of the Constitutional Court if there is a vacancy in any of those offices, or if [a judge] the person holding such an office is absent.\nThe appointment must be made on the recommendation of the Cabinet member responsible for the administration of justice acting with the concurrence of the Chief Justice, and an appointment as acting Deputy Chief Justice must be made from the ranks of the judges who had been appointed to the Constitutional Court in terms of section 174(4).\n(2) The Cabinet member responsible for the administration of justice must appoint acting judges to other courts after consulting the senior judge of the court on which the acting judge will serve."
      , "(k) when considering matters relating to a specific Division of the High Court of South Africa, the Judge President of that [Court] Division and the Premier of the province concerned, or an alternate designated by each of them."
      ] := rfl

/-! ## Fourteenth, Fifteenth and Sixteenth Amendment source payloads

The payloads below reproduce the English Gazette text for the selected
operative replacements and insertions. Outer quotation marks and layout
indentation are excluded; internal line breaks and square-bracketed omission
markers are retained. The A14 item 3 replacement is transcribed from the
official page image where the PDF text layer has OCR punctuation defects.
-/

def fourteenthFifteenthSixteenthAmendmentSourcePayloads : List String :=
  [ "(2) (a) A provincial legislature must, within 30 days after the result of an election of that legislature is declared—\n(i) determine, in accordance with national legislation, how many of each party's delegates are to be permanent delegates and how many are to be special delegates; and\n(ii) appoint the permanent delegates in accordance with the nominations of the parties.\n[(b) If the composition of a provincial legislature is changed on account of changes of party membership, mergers between parties, subdivision of parties or subdivision and merger of parties within that legislature, it must within 30 days after such change—\n(i) determine, in accordance with the national legislation referred to in paragraph (a), how many of each party's delegates are to be permanent delegates and how many are to be special delegates; and\n(ii) appoint the permanent delegates in accordance with the nominations of the parties.]"
  , "(3) Permanent delegates are appointed for a term that expires—\n(a) immediately before the first sitting of the provincial legislature after its next election[; or\n(b) on the day before the appointment of permanent delegates in accordance with section 61(2)(b)(ii) takes effect]."
  , "[Subject to Schedule 6A, a] A provincial legislature consists of women and men elected as members in terms of an electoral system that—"
  , "(3) A person loses membership of a provincial legislature if that person—\n(a) ceases to be eligible;\n(b) is absent from the legislature without permission in circumstances for which the rules and orders of the legislature prescribe loss of membership; or\n(c) ceases to be a member of the party that nominated that person as a member of the legislature[, unless that member has become a member of another party in accordance with Schedule 6A]."
  , "3. If the competing surpluses envisaged in item 2 are equal, the undistributed delegates in the delegation must be allocated to the party or parties[, including any merged party as contemplated in section 61(2)(b),] with the same surplus in the sequence [of votes recorded, starting with the party or merged party which recorded] from the highest to the lowest number of votes[, including combined votes in the case of a merged party,] that have been recorded for those parties during the last election for the provincial legislature concerned[, but if any of the parties with the same surplus—\n(a) came into existence on account of changes of party membership or subdivision of parties within that legislature as contemplated in section 61(2)(b); and\n(b) did not participate in the last election for the provincial legislature concerned, the legislature must allocate the undistributed delegates in the delegation to the party or parties with the same surplus in a manner which is consistent with democracy]."
  , "4. If more than one party with the same surplus recorded the same number of votes during the last election for the provincial legislature concerned, the legislature concerned must allocate the undistributed delegates in the delegation to the party or parties with the same surplus in a manner which is consistent with democracy."
  , "Schedule 6A to the Constitution is hereby repealed."
  , "[Subject to Schedule 6A, the] The National Assembly consists of no fewer than 350 and no more than 400 women and men elected as members in terms of an electoral system that—"
  , "(3) A person loses membership of the National Assembly if that person—\n(a) ceases to be eligible;\n(b) is absent from the Assembly without permission in circumstances for which the rules and orders of the Assembly prescribe loss of membership; or\n(c) ceases to be a member of the party that nominated that person as a member of the Assembly[, unless that member has become a member of another party in accordance with Schedule 6A]."
  , "[Subject to Schedule 6A, a] A Municipal Council consists of—"
  , "(3) Vacancies in a Municipal Council must be filled in terms of national legislation."
  , "Schedule 6B to the Constitution is hereby repealed."
  , "Map No. 4 of Schedule 1 to Notice 1998 of 2005"
  , "Map No. 4 in Notice 1490 of 2008"
  , "Map No. 5 of Schedule 1 to Notice 1998 of 2005"
  , "Map No. 5 in Notice 1490 of 2008"
  ]

/-- Ordered exact source-payload equality for the selected A14/A15
replacement clauses and both A16 map-reference substitutions. -/
theorem fourteenth_fifteenth_sixteenth_exact_source_payloads :
    fourteenthFifteenthSixteenthAmendmentSourcePayloads =
      [ "(2) (a) A provincial legislature must, within 30 days after the result of an election of that legislature is declared—\n(i) determine, in accordance with national legislation, how many of each party's delegates are to be permanent delegates and how many are to be special delegates; and\n(ii) appoint the permanent delegates in accordance with the nominations of the parties.\n[(b) If the composition of a provincial legislature is changed on account of changes of party membership, mergers between parties, subdivision of parties or subdivision and merger of parties within that legislature, it must within 30 days after such change—\n(i) determine, in accordance with the national legislation referred to in paragraph (a), how many of each party's delegates are to be permanent delegates and how many are to be special delegates; and\n(ii) appoint the permanent delegates in accordance with the nominations of the parties.]"
      , "(3) Permanent delegates are appointed for a term that expires—\n(a) immediately before the first sitting of the provincial legislature after its next election[; or\n(b) on the day before the appointment of permanent delegates in accordance with section 61(2)(b)(ii) takes effect]."
      , "[Subject to Schedule 6A, a] A provincial legislature consists of women and men elected as members in terms of an electoral system that—"
      , "(3) A person loses membership of a provincial legislature if that person—\n(a) ceases to be eligible;\n(b) is absent from the legislature without permission in circumstances for which the rules and orders of the legislature prescribe loss of membership; or\n(c) ceases to be a member of the party that nominated that person as a member of the legislature[, unless that member has become a member of another party in accordance with Schedule 6A]."
      , "3. If the competing surpluses envisaged in item 2 are equal, the undistributed delegates in the delegation must be allocated to the party or parties[, including any merged party as contemplated in section 61(2)(b),] with the same surplus in the sequence [of votes recorded, starting with the party or merged party which recorded] from the highest to the lowest number of votes[, including combined votes in the case of a merged party,] that have been recorded for those parties during the last election for the provincial legislature concerned[, but if any of the parties with the same surplus—\n(a) came into existence on account of changes of party membership or subdivision of parties within that legislature as contemplated in section 61(2)(b); and\n(b) did not participate in the last election for the provincial legislature concerned, the legislature must allocate the undistributed delegates in the delegation to the party or parties with the same surplus in a manner which is consistent with democracy]."
      , "4. If more than one party with the same surplus recorded the same number of votes during the last election for the provincial legislature concerned, the legislature concerned must allocate the undistributed delegates in the delegation to the party or parties with the same surplus in a manner which is consistent with democracy."
      , "Schedule 6A to the Constitution is hereby repealed."
      , "[Subject to Schedule 6A, the] The National Assembly consists of no fewer than 350 and no more than 400 women and men elected as members in terms of an electoral system that—"
      , "(3) A person loses membership of the National Assembly if that person—\n(a) ceases to be eligible;\n(b) is absent from the Assembly without permission in circumstances for which the rules and orders of the Assembly prescribe loss of membership; or\n(c) ceases to be a member of the party that nominated that person as a member of the Assembly[, unless that member has become a member of another party in accordance with Schedule 6A]."
      , "[Subject to Schedule 6A, a] A Municipal Council consists of—"
      , "(3) Vacancies in a Municipal Council must be filled in terms of national legislation."
      , "Schedule 6B to the Constitution is hereby repealed."
      , "Map No. 4 of Schedule 1 to Notice 1998 of 2005"
      , "Map No. 4 in Notice 1490 of 2008"
      , "Map No. 5 of Schedule 1 to Notice 1998 of 2005"
      , "Map No. 5 in Notice 1490 of 2008"
      ] := rfl

end SouthAfricaConstitution
