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

/-- The four distinct positive obligations imposed on the state by section 7(2). -/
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

/-- A section 8(2) applicability determination is contextual, not automatic. -/
structure HorizontalApplication where
  right : Right
  holder : Holder
  dutyBearer : DutyBearer
  natureOfRightConsidered : Prop
  natureOfDutyConsidered : Prop
  applicable : Prop

/-- Section 36(1)'s enumerated considerations. -/
inductive LimitationFactor where
  | natureOfRight
  | importanceOfPurpose
  | natureAndExtentOfLimitation
  | relationBetweenLimitationAndPurpose
  | lessRestrictiveMeans
  deriving DecidableEq, Repr

def section36Factors : List LimitationFactor :=
  [ .natureOfRight, .importanceOfPurpose, .natureAndExtentOfLimitation
  , .relationBetweenLimitationAndPurpose, .lessRestrictiveMeans
  ]

theorem section36_has_five_enumerated_factors :
    section36Factors.length = 5 := by rfl

/--
A section 36 assessment records whether the limitation is imposed by a law
of general application and the adjudicative conclusion on reasonableness and
justifiability. The listed factors are considerations, not five independent
Boolean hurdles: the constitutional text says they are to be taken into
account, not that each must separately be satisfied.
-/
structure LimitationAssessment where
  lawOfGeneralApplication : Prop
  openAndDemocraticSociety : Prop
  basedOnHumanDignityEqualityAndFreedom : Prop
  reasonableAndJustifiable : Prop
  factorsTakenIntoAccount : List LimitationFactor
  allRelevantFactorsConsidered : Prop

def LimitationAssessment.permitted (a : LimitationAssessment) : Prop :=
  a.lawOfGeneralApplication ∧
  a.openAndDemocraticSociety ∧
  a.basedOnHumanDignityEqualityAndFreedom ∧
  a.reasonableAndJustifiable ∧
  a.allRelevantFactorsConsidered

/-- Section 36(2): absent an authorised limitation, no right may be limited. -/
structure LimitationRule where
  assessment : LimitationAssessment
  constitutionProvidesOtherAuthority : Prop

def LimitationRule.permitted (r : LimitationRule) : Prop :=
  r.assessment.permitted ∨ r.constitutionProvidesOtherAuthority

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

/-- The initial duration cap in section 37(2)(b), before an extension. -/
def initialEmergencyMaximumDays : Nat := 21

theorem initial_emergency_cap_is_21_days :
    initialEmergencyMaximumDays = 21 := by rfl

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

/-- The two section 29(1) guarantees are not collapsed into one. -/
def section29CoreGuarantees : List EducationGuarantee :=
  [ .basicEducationEveryone, .furtherEducationProgressivelyAccessible ]

theorem section29_has_two_core_guarantees :
    section29CoreGuarantees.length = 2 := by rfl

/-- Threat categories enumerated in section 37(1)(a). -/
inductive EmergencyThreat where
  | war
  | invasion
  | generalInsurrection
  | disorder
  | naturalDisaster
  | otherPublicEmergency
  deriving DecidableEq, Repr

/-- Section 37(1): threat, statutory authority and necessity are cumulative. -/
structure EmergencyDeclaration where
  authorisedByActOfParliament : Prop
  threatCategory : EmergencyThreat
  nationLifeThreatened : Prop
  necessaryToRestorePeaceAndOrder : Prop

def EmergencyDeclaration.valid (e : EmergencyDeclaration) : Prop :=
  e.authorisedByActOfParliament ∧ e.nationLifeThreatened ∧
  e.necessaryToRestorePeaceAndOrder

/-- Extensions are limited to three months at a time. -/
def maximumEmergencyExtensionMonths : Nat := 3

/-- Section 37(2)(b): first and later extensions have different vote thresholds. -/
structure EmergencyExtension where
  isFirstExtension : Bool
  votesFor : Nat
  totalMembers : Nat
  publicDebateHeld : Prop
  durationMonths : Nat

def EmergencyExtension.valid (e : EmergencyExtension) : Prop :=
  e.publicDebateHeld ∧
  e.durationMonths ≤ maximumEmergencyExtensionMonths ∧
  if e.isFirstExtension then
    e.votesFor * 2 > e.totalMembers
  else
    e.votesFor * 100 ≥ e.totalMembers * 60

/-- Section 37(3): the validity of each emergency measure is judicially reviewable. -/
inductive ReviewableEmergencyMatter where
  | declaration
  | extension
  | legislationOrExecutiveAction
  deriving DecidableEq, Repr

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
  courtReleasesUnlessContinuedDetentionNecessary : Prop
  detaineeMayAppearPersonally : Prop
  detaineeMayBeRepresentedAtReview : Prop
  detaineeMayMakeRepresentations : Prop
  writtenReasonsPresentedByState : Prop
  writtenReasonsProvidedAtLeastDaysBeforeReview : Nat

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
  s.courtReleasesUnlessContinuedDetentionNecessary ∧
  s.detaineeMayAppearPersonally ∧
  s.detaineeMayBeRepresentedAtReview ∧
  s.detaineeMayMakeRepresentations ∧
  s.writtenReasonsPresentedByState ∧
  s.writtenReasonsProvidedAtLeastDaysBeforeReview ≥ 2

/-- A further review may be sought once ten days have elapsed since the
previous review; release remains mandatory unless continued detention is
still necessary to restore peace and order. -/
structure RepeatedEmergencyDetentionReview where
  daysSincePreviousReview : Nat
  courtReleasesUnlessStillNecessary : Prop
  detaineeMayAppearAndMakeRepresentations : Prop
  stateProvidesWrittenReasons : Prop

def RepeatedEmergencyDetentionReview.valid
    (r : RepeatedEmergencyDetentionReview) : Prop :=
  r.daysSincePreviousReview ≥ 10 ∧
  r.courtReleasesUnlessStillNecessary ∧
  r.detaineeMayAppearAndMakeRepresentations ∧
  r.stateProvidesWrittenReasons

/-- Section 37(7): release bars re-detention on the same grounds unless a
court is first shown good cause. -/
structure EmergencyRedetention where
  releasedByCourt : Prop
  sameGrounds : Prop
  priorCourtFindingOfGoodCause : Prop

def EmergencyRedetention.permitted (r : EmergencyRedetention) : Prop :=
  r.releasedByCourt ∧ r.sameGrounds → r.priorCourtFindingOfGoodCause

/-- Section 37(8) substitutes applicable international humanitarian-law
standards for the section 37(6) and (7) safeguards only for a non-citizen
detained as a consequence of an international armed conflict. -/
structure InternationalConflictDetention where
  isNotSouthAfricanCitizen : Prop
  detainedInConsequenceOfInternationalArmedConflict : Prop
  compliesWithApplicableInternationalHumanitarianLaw : Prop

def InternationalConflictDetention.exceptionApplies
    (d : InternationalConflictDetention) : Prop :=
  d.isNotSouthAfricanCitizen ∧
  d.detainedInConsequenceOfInternationalArmedConflict ∧
  d.compliesWithApplicableInternationalHumanitarianLaw

end SouthAfricaConstitution.Rights
