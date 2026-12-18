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

end SouthAfricaConstitution.Schedules
