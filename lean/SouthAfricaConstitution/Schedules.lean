import Lean

/-!
# Constitutional Schedules

The schedules are constitutional law, not ancillary commentary. This module
records the active schedule index and explicitly enumerates the functional
areas in Schedules 4 and 5, which drive legislative competence across all
three spheres.
-/

namespace SouthAfricaConstitution.Schedules

inductive ActiveSchedule where
  | schedule1NationalFlag
  | schedule1AGeographicalAreasOfProvinces
  | schedule2OathsAndSolemnAffirmations
  | schedule3ElectionProcedures
  | schedule4ConcurrentCompetence
  | schedule5ExclusiveProvincialCompetence
  | schedule6TransitionalArrangements
  | schedule7LawsRepealed
  deriving DecidableEq, Repr

/-- Schedule 4 Part A: concurrent national/provincial functional areas. -/
inductive Schedule4PartA where
  | administrationOfIndigenousForests
  | agriculture
  | airportsOtherThanInternationalAndNational
  | animalControlAndDiseases
  | casinosRacingGamblingAndWageringExcludingLotteriesAndSportsPools
  | consumerProtection
  | culturalMatters
  | disasterManagement
  | educationAllLevelsExcludingTertiary
  | environment
  | healthServices
  | housing
  | indigenousLawAndCustomaryLaw
  | industrialPromotion
  | languagePolicyAndOfficialLanguageRegulation
  | provincialGovernmentMediaServicesSubjectToSection192
  | natureConservationWithListedExclusions
  | policeToExtentOfChapter11ProvincialCompetence
  | pollutionControl
  | populationDevelopment
  | propertyTransferFees
  | provincialPublicEnterprisesInSchedule4And5Areas
  | publicTransport
  | publicWorksForAssignedProvincialDepartmentFunctions
  | regionalPlanningAndDevelopment
  | roadTrafficRegulation
  | soilConservation
  | tourism
  | trade
  | traditionalLeadershipSubjectToChapter12
  | urbanAndRuralDevelopment
  | vehicleLicensing
  | welfareServices
  deriving DecidableEq, Repr

def schedule4PartA : List Schedule4PartA :=
  [ .administrationOfIndigenousForests, .agriculture
  , .airportsOtherThanInternationalAndNational, .animalControlAndDiseases
  , .casinosRacingGamblingAndWageringExcludingLotteriesAndSportsPools
  , .consumerProtection, .culturalMatters, .disasterManagement
  , .educationAllLevelsExcludingTertiary, .environment, .healthServices
  , .housing, .indigenousLawAndCustomaryLaw, .industrialPromotion
  , .languagePolicyAndOfficialLanguageRegulation
  , .provincialGovernmentMediaServicesSubjectToSection192
  , .natureConservationWithListedExclusions
  , .policeToExtentOfChapter11ProvincialCompetence, .pollutionControl
  , .populationDevelopment, .propertyTransferFees
  , .provincialPublicEnterprisesInSchedule4And5Areas, .publicTransport
  , .publicWorksForAssignedProvincialDepartmentFunctions
  , .regionalPlanningAndDevelopment, .roadTrafficRegulation
  , .soilConservation, .tourism, .trade
  , .traditionalLeadershipSubjectToChapter12, .urbanAndRuralDevelopment
  , .vehicleLicensing, .welfareServices ]

theorem schedule4_partA_has_thirtyThree_areas :
    schedule4PartA.length = 33 := by rfl

/-- Schedule 4 Part B: local-government matters. -/
inductive Schedule4PartB where
  | airPollution
  | buildingRegulations
  | childCareFacilities
  | electricityAndGasReticulation
  | firefightingServices
  | localTourism
  | municipalAirports
  | municipalPlanning
  | municipalHealthServices
  | municipalPublicTransport
  | municipalPublicWorksForAssignedMunicipalFunctions
  | pontoonsFerriesJettiesPiersAndHarboursExcludingNationalShipping
  | stormwaterManagementInBuiltUpAreas
  | tradingRegulations
  | limitedPotableWaterAndDomesticWastewaterServices
  deriving DecidableEq, Repr

def schedule4PartB : List Schedule4PartB :=
  [ .airPollution, .buildingRegulations, .childCareFacilities
  , .electricityAndGasReticulation, .firefightingServices, .localTourism
  , .municipalAirports, .municipalPlanning, .municipalHealthServices
  , .municipalPublicTransport, .municipalPublicWorksForAssignedMunicipalFunctions
  , .pontoonsFerriesJettiesPiersAndHarboursExcludingNationalShipping
  , .stormwaterManagementInBuiltUpAreas, .tradingRegulations
  , .limitedPotableWaterAndDomesticWastewaterServices ]

theorem schedule4_partB_has_fifteen_areas :
    schedule4PartB.length = 15 := by rfl

/-- Schedule 5 Part A: exclusive provincial functional areas. -/
inductive Schedule5PartA where
  | abattoirs
  | ambulanceServices
  | archivesOtherThanNationalArchives
  | librariesOtherThanNationalLibraries
  | liquorLicences
  | museumsOtherThanNationalMuseums
  | provincialPlanning
  | provincialCulturalMatters
  | provincialRecreationAndAmenities
  | provincialSport
  | provincialRoadsAndTraffic
  | veterinaryServicesExcludingProfessionalRegulation
  deriving DecidableEq, Repr

def schedule5PartA : List Schedule5PartA :=
  [ .abattoirs, .ambulanceServices, .archivesOtherThanNationalArchives
  , .librariesOtherThanNationalLibraries, .liquorLicences
  , .museumsOtherThanNationalMuseums, .provincialPlanning
  , .provincialCulturalMatters, .provincialRecreationAndAmenities
  , .provincialSport, .provincialRoadsAndTraffic
  , .veterinaryServicesExcludingProfessionalRegulation ]

theorem schedule5_partA_has_twelve_areas :
    schedule5PartA.length = 12 := by rfl

/-- Schedule 5 Part B: local-government matters within the provincial
regulatory framework. -/
inductive Schedule5PartB where
  | beachesAndAmusementFacilities
  | billboardsAndPublicAdvertisements
  | cemeteriesFuneralParloursAndCrematoria
  | cleansing
  | controlOfPublicNuisances
  | controlOfPublicLiquorSalesUndertakings
  | animalAccommodationCareAndBurialFacilities
  | fencingAndFences
  | licensingOfDogs
  | licensingAndControlOfPublicFoodUndertakings
  | localAmenities
  | localSportFacilities
  | markets
  | municipalAbattoirs
  | municipalParksAndRecreation
  | municipalRoads
  | noisePollution
  | pounds
  | publicPlaces
  | refuseRemovalDumpsAndSolidWasteDisposal
  | streetTrading
  | streetLighting
  | trafficAndParking
  deriving DecidableEq, Repr

def schedule5PartB : List Schedule5PartB :=
  [ .beachesAndAmusementFacilities, .billboardsAndPublicAdvertisements
  , .cemeteriesFuneralParloursAndCrematoria, .cleansing
  , .controlOfPublicNuisances, .controlOfPublicLiquorSalesUndertakings
  , .animalAccommodationCareAndBurialFacilities, .fencingAndFences
  , .licensingOfDogs, .licensingAndControlOfPublicFoodUndertakings
  , .localAmenities, .localSportFacilities, .markets, .municipalAbattoirs
  , .municipalParksAndRecreation, .municipalRoads, .noisePollution, .pounds
  , .publicPlaces, .refuseRemovalDumpsAndSolidWasteDisposal
  , .streetTrading, .streetLighting, .trafficAndParking ]

theorem schedule5_partB_has_twentyThree_areas :
    schedule5PartB.length = 23 := by rfl


/-! ## Schedule 1: National Flag geometry -/

/-- Geometric ratios in Schedule 1 are exact integer ratios, not pixel
measurements. -/
structure FlagGeometry where
  lengthNumerator : Nat
  lengthDenominator : Nat
  greenYBandWidthNumerator : Nat
  greenYBandWidthDenominator : Nat
  edgingWidthNumerator : Nat
  edgingWidthDenominator : Nat
  upperAndLowerBandHeightNumerator : Nat
  upperAndLowerBandHeightDenominator : Nat
  yBandCentreLinesConvergeAtFlagCentre : Prop
  yBandContinuesToMiddleOfFreeEdge : Prop
  blackTriangleAtFlagPost : Prop
  upperBandChilliRed : Prop
  lowerBandBlue : Prop
  whiteEdgingAboveAndBelowGreen : Prop
  goldEdgingTowardsFlagPost : Prop

def FlagGeometry.valid (g : FlagGeometry) : Prop :=
  g.lengthNumerator * 2 = g.lengthDenominator * 3 ∧
  g.greenYBandWidthNumerator * 5 = g.greenYBandWidthDenominator ∧
  g.edgingWidthNumerator * 15 = g.edgingWidthDenominator ∧
  g.upperAndLowerBandHeightNumerator * 3 =
    g.upperAndLowerBandHeightDenominator ∧
  g.yBandCentreLinesConvergeAtFlagCentre ∧
  g.yBandContinuesToMiddleOfFreeEdge ∧
  g.blackTriangleAtFlagPost ∧ g.upperBandChilliRed ∧
  g.lowerBandBlue ∧ g.whiteEdgingAboveAndBelowGreen ∧
  g.goldEdgingTowardsFlagPost

/-! ## Schedule 2: Oaths and solemn affirmations -/

inductive Schedule2Office where
  | president
  | ministerOrDeputyMinister
  | nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator
  | premierOrActingPremierOrProvincialExecutiveMember
  | judgeOrActingJudge
  deriving DecidableEq, Repr

def schedule2Offices : List Schedule2Office :=
  [ .president, .ministerOrDeputyMinister
  , .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator
  , .premierOrActingPremierOrProvincialExecutiveMember, .judgeOrActingJudge ]

theorem schedule2_has_five_oath_office_groups :
    schedule2Offices.length = 5 := by rfl

structure JudicialOathCommitment where
  faithfulToRepublic : Prop
  upholdAndProtectConstitutionAndHumanRights : Prop
  administerJusticeWithoutFearFavourOrPrejudice : Prop

def JudicialOathCommitment.compliant
    (o : JudicialOathCommitment) : Prop :=
  o.faithfulToRepublic ∧
  o.upholdAndProtectConstitutionAndHumanRights ∧
  o.administerJusticeWithoutFearFavourOrPrejudice

/-! ## Schedule 3: election procedures and NCOP delegation allocation -/

structure ElectionNomination where
  nominationsCalledAtMeeting : Prop
  requiredTwoMemberOrDelegationNominations : Prop
  candidateAcceptsNominationInWriting : Prop
  candidateNamesAnnouncedWithoutDebate : Prop

def ElectionNomination.valid (n : ElectionNomination) : Prop :=
  n.nominationsCalledAtMeeting ∧
  n.requiredTwoMemberOrDelegationNominations ∧
  n.candidateAcceptsNominationInWriting ∧
  n.candidateNamesAnnouncedWithoutDebate

structure ConstitutionalOfficeElection where
  candidateCount : Nat
  secretBallotWhenMultipleCandidates : Prop
  oneVotePerMemberOrRepresentedProvince : Prop
  votesForWinner : Nat
  votesCast : Nat
  winnerReceivesMajority : Prop
  lowestCandidateEliminatedIfNoMajority : Prop
  tieForLowestExists : Prop
  tieForLowestResolvedBySeparateVote : Prop
  finalTieBetweenTwoCandidates : Prop
  finalTieFurtherMeetingWithinDays : Nat

def ConstitutionalOfficeElection.valid
    (e : ConstitutionalOfficeElection) : Prop :=
  e.candidateCount ≥ 1 ∧
  (e.candidateCount ≤ 1 ∨
    (e.secretBallotWhenMultipleCandidates ∧
     e.oneVotePerMemberOrRepresentedProvince)) ∧
  (e.candidateCount ≤ 1 ∨
    (e.winnerReceivesMajority →
      e.votesForWinner * 2 > e.votesCast) ∧
    (¬ e.winnerReceivesMajority →
      e.lowestCandidateEliminatedIfNoMajority)) ∧
  (e.tieForLowestExists → e.tieForLowestResolvedBySeparateVote) ∧
  (e.finalTieBetweenTwoCandidates →
    1 ≤ e.finalTieFurtherMeetingWithinDays ∧
    e.finalTieFurtherMeetingWithinDays ≤ 7) ∧
  (¬ e.finalTieBetweenTwoCandidates →
    e.finalTieFurtherMeetingWithinDays = 0)

def ncopPartyDelegateEntitlement
    (partySeats : Nat) (totalProvincialSeats : Nat) : Nat :=
  (partySeats * 10) / (totalProvincialSeats + 1)

theorem ncop_party_delegate_formula_zero_if_no_party_seats
    (totalSeats : Nat) :
    ncopPartyDelegateEntitlement 0 totalSeats = 0 := by
  simp [ncopPartyDelegateEntitlement]


/-! ## Schedule 1A: provincial boundary map references -/

inductive Schedule1AProvince where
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

structure ProvinceBoundaryMapSet where
  province : Schedule1AProvince
  notice1998Schedule1Map3Referenced : Prop
  notice1998Schedule2MapNumbers : List Nat
  notice1490Of2008SpecialMap : Option Nat
  amendedByThirteenthOrSixteenthAmendment : Prop

def schedule1ABoundaryMapSets : List ProvinceBoundaryMapSet :=
  [ ⟨.easternCape, True, [6, 7, 8, 9, 10, 11], none, True⟩
  , ⟨.freeState, False, [12, 13, 14, 15, 16], none, False⟩
  , ⟨.gauteng, False, [17, 18, 19, 20, 21], some 4, True⟩
  , ⟨.kwaZuluNatal, False, [22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32], none, True⟩
  , ⟨.limpopo, False, [33, 34, 35, 36, 37], none, False⟩
  , ⟨.mpumalanga, False, [38, 39, 40], none, False⟩
  , ⟨.northernCape, False, [41, 42, 43, 44, 45], none, False⟩
  , ⟨.northWest, False, [46, 47, 48], some 5, True⟩
  , ⟨.westernCape, False, [49, 50, 51, 52, 53, 54], none, False⟩
  ]

theorem schedule1A_has_nine_provincial_boundary_entries :
    schedule1ABoundaryMapSets.length = 9 := by rfl


/-! ## Schedule 6: transitional arrangements -/

/-- Schedule 6 is divided into 28 numbered items. This catalogue records
the subject of each item; it does not revive transitional provisions whose
temporal operation has expired. -/
inductive Schedule6Item where
  | definitions
  | continuationOfExistingLaw
  | interpretationOfExistingLegislation
  | nationalAssembly
  | unfinishedBusinessBeforeParliament
  | electionsOfNationalAssembly
  | nationalCouncilOfProvinces
  | formerSenators
  | nationalExecutive
  | provincialLegislatures
  | electionsOfProvincialLegislatures
  | provincialExecutives
  | provincialConstitutions
  | assignmentOfLegislationToProvinces
  | existingLegislationOutsideParliamentsLegislativePower
  | courts
  | casesPendingBeforeCourts
  | prosecutingAuthority
  | oathsAndAffirmations
  | otherConstitutionalInstitutions
  | enactmentOfRequiredLegislation
  | nationalUnityAndReconciliation
  | billOfRights
  | publicAdministrationAndSecurityServices
  | additionalDisqualificationForLegislatures
  | localGovernment
  | safekeepingOfActs
  | registrationOfStateImmovableProperty
  deriving DecidableEq, Repr

def schedule6Items : List Schedule6Item :=
  [ .definitions, .continuationOfExistingLaw
  , .interpretationOfExistingLegislation, .nationalAssembly
  , .unfinishedBusinessBeforeParliament, .electionsOfNationalAssembly
  , .nationalCouncilOfProvinces, .formerSenators, .nationalExecutive
  , .provincialLegislatures, .electionsOfProvincialLegislatures
  , .provincialExecutives, .provincialConstitutions
  , .assignmentOfLegislationToProvinces
  , .existingLegislationOutsideParliamentsLegislativePower, .courts
  , .casesPendingBeforeCourts, .prosecutingAuthority, .oathsAndAffirmations
  , .otherConstitutionalInstitutions, .enactmentOfRequiredLegislation
  , .nationalUnityAndReconciliation, .billOfRights
  , .publicAdministrationAndSecurityServices
  , .additionalDisqualificationForLegislatures, .localGovernment
  , .safekeepingOfActs, .registrationOfStateImmovableProperty ]

theorem schedule6_has_twentyEight_items :
    schedule6Items.length = 28 := by rfl

/-- Annexures A–D form part of the supplied Schedule 6 transitional corpus. -/
inductive Schedule6Annexure where
  | annexureA
  | annexureB
  | annexureC
  | annexureD
  deriving DecidableEq, Repr

def schedule6Annexures : List Schedule6Annexure :=
  [ .annexureA, .annexureB, .annexureC, .annexureD ]

theorem schedule6_has_four_annexures :
    schedule6Annexures.length = 4 := by rfl

/-- Schedules 6A and 6B in the supplied corpus are historical, repealed
schedules and are not part of the active-schedule catalogue. -/
inductive RepealedHistoricalSchedule where
  | formerSchedule6AInsertedByTenthAmendmentAndRepealedByFourteenth
  | formerSchedule6BRenumberedAndRepealedByFifteenth
  deriving DecidableEq, Repr

def repealedHistoricalSchedules : List RepealedHistoricalSchedule :=
  [ .formerSchedule6AInsertedByTenthAmendmentAndRepealedByFourteenth
  , .formerSchedule6BRenumberedAndRepealedByFifteenth ]

/-! ## Schedule 7: repealed laws -/

/-- A Schedule 7 entry identifies an Act by its chapter number, year and
published title. The table is a historical repeal inventory, not a claim
that all provisions of every listed Act were substantively extinguished
without saving or transitional rules. -/
structure RepealedLaw where
  actNumber : Nat
  year : Nat
  title : String
  deriving Repr

def schedule7RepealedLaws : List RepealedLaw :=
  [ ⟨200, 1993, "Constitution of the Republic of South Africa, 1993"⟩
  , ⟨2, 1994, "Constitution of the Republic of South Africa Amendment Act, 1994"⟩
  , ⟨3, 1994, "Constitution of the Republic of South Africa Second Amendment Act, 1994"⟩
  , ⟨13, 1994, "Constitution of the Republic of South Africa Third Amendment Act, 1994"⟩
  , ⟨14, 1994, "Constitution of the Republic of South Africa Fourth Amendment Act, 1994"⟩
  , ⟨24, 1994, "Constitution of the Republic of South Africa Sixth Amendment Act, 1994"⟩
  , ⟨29, 1994, "Constitution of the Republic of South Africa Fifth Amendment Act, 1994"⟩
  , ⟨20, 1995, "Constitution of the Republic of South Africa Amendment Act, 1995"⟩
  , ⟨44, 1995, "Constitution of the Republic of South Africa Second Amendment Act, 1995"⟩
  , ⟨7, 1996, "Constitution of the Republic of South Africa Amendment Act, 1996"⟩
  , ⟨26, 1996, "Constitution of the Republic of South Africa Third Amendment Act, 1996"⟩
  ]

theorem schedule7_has_eleven_repealed_laws :
    schedule7RepealedLaws.length = 11 := by rfl

/-- Schedule 7's inventory is keyed uniquely by Act number and year. -/
def schedule7ActIdentifiers : List (Nat × Nat) :=
  schedule7RepealedLaws.map fun law => (law.actNumber, law.year)

theorem schedule7_act_identifier_count :
    schedule7ActIdentifiers.length = 11 := by rfl


/-! ### Schedule 6: selected operative transitional rules -/

/-- Item 2: existing law continued at commencement, subject to amendment,
repeal and consistency with the new Constitution. -/
structure ExistingLawContinuity where
  lawWasInForceAtCommencement : Prop
  continuesInForce : Prop
  subsequentlyAmendedOrRepealed : Prop
  consistentWithNewConstitution : Prop
  oldOrderApplicationNotExpanded : Prop
  administeredByPreviouslyResponsibleAuthority : Prop

def ExistingLawContinuity.compliant
    (l : ExistingLawContinuity) : Prop :=
  l.lawWasInForceAtCommencement →
    (l.subsequentlyAmendedOrRepealed ∨ l.continuesInForce) ∧
    (l.continuesInForce →
      l.consistentWithNewConstitution ∧
      l.oldOrderApplicationNotExpanded ∧
      l.administeredByPreviouslyResponsibleAuthority)

/-- Item 14: assignment of national-administered legislation to a province
required a presidential proclamation and parliamentary notification. -/
structure TransitionalLegislationAssignment where
  assignedByPresidentialProclamation : Prop
  provincialExecutiveCouncilDesignatedAuthority : Prop
  proclamationCopySubmittedToNationalAssembly : Prop
  proclamationCopySubmittedToNCOP : Prop
  daysUntilSubmission : Nat
  bothHousesDisapproved : Prop
  proclamationLapsed : Prop
  priorActsRemainValid : Prop
  acquiredRightsAndIncurredDutiesPreserved : Prop

def TransitionalLegislationAssignment.compliant
    (a : TransitionalLegislationAssignment) : Prop :=
  a.assignedByPresidentialProclamation →
    a.provincialExecutiveCouncilDesignatedAuthority ∧
    a.proclamationCopySubmittedToNationalAssembly ∧
    a.proclamationCopySubmittedToNCOP ∧
    a.daysUntilSubmission ≤ 10 ∧
    (a.bothHousesDisapproved →
      a.proclamationLapsed ∧ a.priorActsRemainValid ∧
      a.acquiredRightsAndIncurredDutiesPreserved)

/-- Item 15: national administration of legislation outside Parliament's
legislative competence was a temporary bridge, expiring after two years. -/
structure TransitionalNationalAdministration where
  legislationOutsideParliamentsLegislativePower : Prop
  administeredByNationalExecutive : Prop
  assignedToProvincialExecutive : Prop
  yearsSinceCommencement : Nat
  remainsCompetentToAdminister : Prop

def TransitionalNationalAdministration.compliant
    (a : TransitionalNationalAdministration) : Prop :=
  a.legislationOutsideParliamentsLegislativePower ∧
  (a.administeredByNationalExecutive ∧ ¬ a.assignedToProvincialExecutive →
    (a.yearsSinceCommencement < 2 → a.remainsCompetentToAdminister) ∧
    (a.yearsSinceCommencement ≥ 2 → ¬ a.remainsCompetentToAdminister))

/-- Item 17: pending proceedings followed the former constitutional
position unless the interests of justice required otherwise. -/
structure TransitionalPendingProceeding where
  pendingAtCommencement : Prop
  disposedAsIfNewConstitutionNotEnacted : Prop
  interestsOfJusticeRequireOtherwise : Prop

def TransitionalPendingProceeding.compliant
    (p : TransitionalPendingProceeding) : Prop :=
  p.pendingAtCommencement →
    (p.interestsOfJusticeRequireOtherwise ∨
      p.disposedAsIfNewConstitutionNotEnacted)

/-- Item 21: required national or provincial legislation was to be enacted
within a reasonable period; specific item 21 subitems imposed additional
historical deadlines which are recorded separately in the source text. -/
structure TransitionalRequiredLegislation where
  legislationRequiredByNewConstitution : Prop
  enactedByRelevantAuthority : Prop
  enactedWithinReasonablePeriod : Prop

def TransitionalRequiredLegislation.compliant
    (l : TransitionalRequiredLegislation) : Prop :=
  l.legislationRequiredByNewConstitution →
    l.enactedByRelevantAuthority ∧ l.enactedWithinReasonablePeriod

/-- Item 25: the additional transitional disqualification applied to a
person serving a sentence exceeding twelve months without the option of a
fine; it ended five years after sentence completion and fell away on the
specified successful appeal outcomes. -/
structure TransitionalLegislativeDisqualification where
  servingSentenceAtCommencement : Prop
  sentenceMonths : Nat
  withoutOptionOfFine : Prop
  convictionSetAsideOnAppeal : Prop
  sentenceReducedOnAppealToNonDisqualifyingTerm : Prop
  yearsSinceSentenceCompleted : Nat
  disqualificationApplies : Prop

def TransitionalLegislativeDisqualification.compliant
    (d : TransitionalLegislativeDisqualification) : Prop :=
  (d.servingSentenceAtCommencement ∧ d.sentenceMonths > 12 ∧
    d.withoutOptionOfFine ∧ ¬ d.convictionSetAsideOnAppeal ∧
    ¬ d.sentenceReducedOnAppealToNonDisqualifyingTerm ∧
    d.yearsSinceSentenceCompleted < 5) →
      d.disqualificationApplies


end SouthAfricaConstitution.Schedules
