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

end SouthAfricaConstitution.Schedules
