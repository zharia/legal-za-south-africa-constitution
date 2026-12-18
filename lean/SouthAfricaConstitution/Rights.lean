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
  | equalityRace
  | equalityColour
  | equalityEthnicOrSocialOrigin
  | equalitySex
  | equalityReligion
  | equalityLanguage
  | dignityEntireSection
  | lifeEntireSection
  | freedomTorture
  | freedomCruelInhumanOrDegradingTreatment
  | bodilyIntegrityNoUnconsentedExperiments
  | slavery
  | servitude
  | childProtectionFromMaltreatment
  | childProtectionFromExploitativeLabour
  | childDetentionSeparateFromAdults
  | childDetentionAgeAppropriateTreatment
  | childProtectionFromArmedConflictUnder16
  | arrestedRightToSilence
  | arrestedPromptNoticeOfSilenceRight
  | arrestedNoCompelledConfessionOrAdmission
  | detainedAccessToCourtWithinConstitutionalTime
  | accusedSubsection3ExceptParagraphD
  | detainedReviewOfDetention
  | unfairTrialEvidenceExclusion
  deriving DecidableEq, Repr

def section37ProtectedExtents : List NonDerogableExtent :=
  [ .equalityRace, .equalityColour, .equalityEthnicOrSocialOrigin
  , .equalitySex, .equalityReligion, .equalityLanguage
  , .dignityEntireSection, .lifeEntireSection, .freedomTorture
  , .freedomCruelInhumanOrDegradingTreatment
  , .bodilyIntegrityNoUnconsentedExperiments, .slavery, .servitude
  , .childProtectionFromMaltreatment, .childProtectionFromExploitativeLabour
  , .childDetentionSeparateFromAdults, .childDetentionAgeAppropriateTreatment
  , .childProtectionFromArmedConflictUnder16, .arrestedRightToSilence
  , .arrestedPromptNoticeOfSilenceRight, .arrestedNoCompelledConfessionOrAdmission
  , .detainedAccessToCourtWithinConstitutionalTime
  , .accusedSubsection3ExceptParagraphD, .detainedReviewOfDetention
  , .unfairTrialEvidenceExclusion
  ]


/-! ## Sections 8(3)–(4): common law and juristic persons -/

/-- Section 8(3): the common-law route is engaged where legislation does not
give effect to the right in question. The record keeps the two statutory
conditions distinct from the judicial development task. -/
structure CommonLawApplication where
  right : Right
  legislationGivesEffectToRight : Prop
  commonLawRuleIdentified : Prop
  extentOfDevelopmentDetermined : Prop
  developmentNecessaryToGiveEffect : Prop
  developmentLimitsRight : Prop
  limitationConsistentWithSection36 : Prop

def CommonLawApplication.developmentRequired (a : CommonLawApplication) : Prop :=
  ¬ a.legislationGivesEffectToRight ∧
  a.commonLawRuleIdentified ∧
  a.extentOfDevelopmentDetermined ∧
  a.developmentNecessaryToGiveEffect ∧
  (a.developmentLimitsRight → a.limitationConsistentWithSection36)

/-- A development that limits a right must carry the section 36 justification
premise; a non-limiting development does not acquire that extra condition. -/
theorem common_law_limiting_development_requires_section36
    (a : CommonLawApplication)
    (h : a.developmentRequired)
    (hLimit : a.developmentLimitsRight) :
    a.limitationConsistentWithSection36 := by
  exact h.2.2.2.2 hLimit

/-- Section 8(4): a juristic person holds a right only to the extent that the
nature of the right and the nature of that juristic person permit it. -/
structure JuristicPersonRight where
  right : Right
  natureOfRightPermits : Prop
  natureOfJuristicPersonPermits : Prop

def JuristicPersonRight.available (r : JuristicPersonRight) : Prop :=
  r.natureOfRightPermits ∧ r.natureOfJuristicPersonPermits

/-! ## Sections 38–39: remedies and interpretation -/

/-- Section 38: a court may grant appropriate relief, including a declaration
of rights. This records the constitutional remedial forms without pretending
that every successful claim entails every listed remedy. -/
inductive ConstitutionalRemedy where
  | appropriateRelief
  | declarationOfRights
  deriving DecidableEq, Repr

structure RemedialOrder where
  standing : StandingBasis
  jurisdictionAndMeritsEstablished : Prop
  remedySelected : ConstitutionalRemedy
  remedyAppropriateInCircumstances : Prop

def RemedialOrder.authorised (r : RemedialOrder) : Prop :=
  r.jurisdictionAndMeritsEstablished ∧ r.remedyAppropriateInCircumstances

/-- Section 39(2): interpretation and development must promote the spirit,
purport and objects of the Bill of Rights. -/
structure RightsConsistentInterpretation where
  interpretationOrDevelopment : Prop
  promotesSpiritPurportAndObjects : Prop

def RightsConsistentInterpretation.compliant
    (i : RightsConsistentInterpretation) : Prop :=
  i.interpretationOrDevelopment → i.promotesSpiritPurportAndObjects

/-- Section 39(3): customary law is recognised as law, subject to the
Constitution and legislation that specifically deals with it. -/
structure CustomaryLawRecognition where
  customaryRuleIdentified : Prop
  consistentWithConstitution : Prop
  subjectToApplicableLegislation : Prop

def CustomaryLawRecognition.recognised
    (c : CustomaryLawRecognition) : Prop :=
  c.customaryRuleIdentified ∧ c.consistentWithConstitution ∧
  c.subjectToApplicableLegislation

/-- The section 39(1) distinction between mandatory and permissive sources
of interpretive assistance is preserved explicitly. -/
inductive ForeignLawUse where
  | notConsidered
  | considered
  deriving DecidableEq, Repr

structure InterpretiveSources where
  internationalLawConsidered : Prop
  foreignLaw : ForeignLawUse

def InterpretiveSources.section39Compliant
    (s : InterpretiveSources) : Prop :=
  s.internationalLawConsidered

end SouthAfricaConstitution.Rights
