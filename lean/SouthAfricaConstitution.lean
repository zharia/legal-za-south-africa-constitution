import Lean
import SouthAfricaConstitution.Rights
import SouthAfricaConstitution.Rights.Detailed
import SouthAfricaConstitution.Government
import SouthAfricaConstitution.Parliament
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

/-- Section 1: the Republic is one sovereign democratic state. -/
structure RepublicFoundingStatus where
  oneRepublic : Prop
  sovereignState : Prop
  democraticState : Prop

def RepublicFoundingStatus.valid (r : RepublicFoundingStatus) : Prop :=
  r.oneRepublic ∧ r.sovereignState ∧ r.democraticState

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

/-- South African Sign Language is expressly included in the amended list. -/
theorem south_african_sign_language_is_official :
    OfficialLanguage.southAfricanSignLanguage ∈ officialLanguages := by
  decide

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


/-! ## Chapter 1: founding provisions beyond the founding-value catalogue -/

/-- Section 3: a single common South African citizenship. -/
structure CitizenshipFramework where
  commonSouthAfricanCitizenship : Prop
  citizensEquallyEntitledToRightsPrivilegesAndBenefits : Prop
  citizensEquallySubjectToDutiesAndResponsibilities : Prop
  nationalLegislationProvidesForAcquisitionLossAndRestoration : Prop

def CitizenshipFramework.complete (c : CitizenshipFramework) : Prop :=
  c.commonSouthAfricanCitizenship ∧
  c.citizensEquallyEntitledToRightsPrivilegesAndBenefits ∧
  c.citizensEquallySubjectToDutiesAndResponsibilities ∧
  c.nationalLegislationProvidesForAcquisitionLossAndRestoration

/-- Section 4 assigns determination of the national anthem to the President
by proclamation; the anthem itself is not hard-coded as a constitutional
string in this model. -/
structure NationalAnthemDetermination where
  determinedByPresident : Prop
  determinedByProclamation : Prop

def NationalAnthemDetermination.constitutionallySpecified
    (a : NationalAnthemDetermination) : Prop :=
  a.determinedByPresident ∧ a.determinedByProclamation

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

/-- Section 6(2): practical and positive state measures to elevate the status
and advance the use of indigenous languages. -/
structure IndigenousLanguageAdvancement where
  practicalMeasuresTaken : Prop
  positiveMeasuresTaken : Prop
  statusElevated : Prop
  useAdvanced : Prop

def IndigenousLanguageAdvancement.dischargeShown
    (a : IndigenousLanguageAdvancement) : Prop :=
  a.practicalMeasuresTaken ∧ a.positiveMeasuresTaken ∧
  a.statusElevated ∧ a.useAdvanced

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
  s.officialLanguagesUsed.length ≥ 2

/-- Section 6(3)(b): municipalities must take resident language usage and
preferences into account. -/
structure MunicipalLanguagePolicy where
  residentLanguageUsageConsidered : Prop
  residentLanguagePreferencesConsidered : Prop

def MunicipalLanguagePolicy.compliant (p : MunicipalLanguagePolicy) : Prop :=
  p.residentLanguageUsageConsidered ∧ p.residentLanguagePreferencesConsidered

/-- Section 6(4): regulation/monitoring duties and parity/equitable treatment
are represented independently. -/
structure OfficialLanguageAdministration where
  nationalAndProvincialRegulationAndMonitoring : Prop
  allLanguagesParityOfEsteem : Prop
  allLanguagesTreatedEquitably : Prop

def OfficialLanguageAdministration.compliant
    (a : OfficialLanguageAdministration) : Prop :=
  a.nationalAndProvincialRegulationAndMonitoring ∧
  a.allLanguagesParityOfEsteem ∧ a.allLanguagesTreatedEquitably

/-- Section 6(5): language classes for which the Pan South African Language
Board must promote development/use or respect. -/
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

/-- The Pan South African Language Board's establishment and two distinct
statutory mandates under section 6(5). -/
structure LanguageBoardMandate where
  establishedByNationalLegislation : Prop
  promotesDevelopmentAndUseOfOfficialLanguages : Prop
  promotesDevelopmentAndUseOfKhoiNamaAndSanLanguages : Prop
  promotesAndEnsuresRespectForCommunityLanguages : Prop
  promotesAndEnsuresRespectForReligiousLanguages : Prop

def LanguageBoardMandate.dischargeShown (m : LanguageBoardMandate) : Prop :=
  m.establishedByNationalLegislation ∧
  m.promotesDevelopmentAndUseOfOfficialLanguages ∧
  m.promotesDevelopmentAndUseOfKhoiNamaAndSanLanguages ∧
  m.promotesAndEnsuresRespectForCommunityLanguages ∧
  m.promotesAndEnsuresRespectForReligiousLanguages


/-! ## Preamble and detailed section 1 founding clauses -/

inductive PreambleAcknowledgement where
  | recognisesInjusticesOfPast
  | honoursThoseWhoSufferedForJusticeAndFreedom
  | respectsThoseWhoBuiltAndDevelopedCountry
  | affirmsCountryBelongsToAllUnitedInDiversity
  deriving DecidableEq, Repr

def preambleAcknowledgements : List PreambleAcknowledgement :=
  [ .recognisesInjusticesOfPast, .honoursThoseWhoSufferedForJusticeAndFreedom
  , .respectsThoseWhoBuiltAndDevelopedCountry
  , .affirmsCountryBelongsToAllUnitedInDiversity ]

theorem preamble_has_four_acknowledgements :
    preambleAcknowledgements.length = 4 := by rfl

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

inductive Section1FoundingElement where
  | humanDignity
  | achievementOfEquality
  | advancementOfHumanRightsAndFreedoms
  | nonRacialism
  | nonSexism
  | supremacyOfConstitution
  | ruleOfLaw
  | universalAdultSuffrage
  | nationalCommonVotersRoll
  | regularElections
  | multipartyDemocraticGovernment
  | accountability
  | responsiveness
  | openness
  deriving DecidableEq, Repr

def section1FoundingElements : List Section1FoundingElement :=
  [ .humanDignity, .achievementOfEquality
  , .advancementOfHumanRightsAndFreedoms, .nonRacialism, .nonSexism
  , .supremacyOfConstitution, .ruleOfLaw, .universalAdultSuffrage
  , .nationalCommonVotersRoll, .regularElections
  , .multipartyDemocraticGovernment, .accountability, .responsiveness
  , .openness ]

theorem section1_has_fourteen_enumerated_elements :
    section1FoundingElements.length = 14 := by rfl

end SouthAfricaConstitution
