import Lean
import SouthAfricaConstitution.Rights

/-!
# South African Constitution — formal model

This initial module deliberately distinguishes a machine-readable
classification of provisions from a legal interpretation of those provisions.
No legal conclusion is inferred merely from a provision's label or prose.
-/

namespace SouthAfricaConstitution

/-- A precise pointer into the source text. -/
structure ProvisionRef where
  sectionNumber : Nat
  subsection : Option Nat := none
  paragraph : Option String := none
  deriving DecidableEq, Repr

/-- The constitutional addressee named by a provision. -/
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

/-- A deliberately small vocabulary for classifying normative language. -/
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

/--
The theorem above is a minimal formal rendering of the validity consequence
expressed in section 2. It does not decide whether any real-world law or
conduct is inconsistent; that requires separately formalised criteria.
-/

end SouthAfricaConstitution
