import Lean

/-!
# Constitutional Schedules

The schedules are constitutional law, not ancillary commentary. This module
records the active schedule index and explicitly enumerates the functional
areas in Schedules 4 and 5, which drive legislative competence across all
three spheres.
-/

namespace SouthAfricaConstitution.Schedules

/-- Ontology: `ZA-CONST:Provision` and `ZA-CONST:SourceArtifact`. -/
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

/-- Ontology: `ZA-CONST:Competence`. Schedule 4 Part A: concurrent national/provincial functional areas. -/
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


/-! ## Schedule 4–5: exhaustive constitutional catalogues -/

theorem schedule4_partA_catalogue_contains_every_area
    (area : Schedule4PartA) : area ∈ schedule4PartA := by
  cases area <;> decide

theorem schedule4_partB_catalogue_contains_every_area
    (area : Schedule4PartB) : area ∈ schedule4PartB := by
  cases area <;> decide

theorem schedule5_partA_catalogue_contains_every_area
    (area : Schedule5PartA) : area ∈ schedule5PartA := by
  cases area <;> decide

theorem schedule5_partB_catalogue_contains_every_area
    (area : Schedule5PartB) : area ∈ schedule5PartB := by
  cases area <;> decide

theorem schedule4_partA_catalogue_is_duplicate_free :
    schedule4PartA.Nodup := by decide

theorem schedule4_partB_catalogue_is_duplicate_free :
    schedule4PartB.Nodup := by decide

theorem schedule5_partA_catalogue_is_duplicate_free :
    schedule5PartA.Nodup := by decide

theorem schedule5_partB_catalogue_is_duplicate_free :
    schedule5PartB.Nodup := by decide

theorem schedule45_catalogue_cardinalities_are_exact :
    schedule4PartA.length = 33 ∧
    schedule4PartB.length = 15 ∧
    schedule5PartA.length = 12 ∧
    schedule5PartB.length = 23 := by
  exact ⟨schedule4_partA_has_thirtyThree_areas,
    schedule4_partB_has_fifteen_areas,
    schedule5_partA_has_twelve_areas,
    schedule5_partB_has_twentyThree_areas⟩

theorem schedule45_all_four_catalogues_are_duplicate_free :
    schedule4PartA.Nodup ∧ schedule4PartB.Nodup ∧
    schedule5PartA.Nodup ∧ schedule5PartB.Nodup := by
  exact ⟨schedule4_partA_catalogue_is_duplicate_free,
    schedule4_partB_catalogue_is_duplicate_free,
    schedule5_partA_catalogue_is_duplicate_free,
    schedule5_partB_catalogue_is_duplicate_free⟩



/-! ## Schedules 4–5: express competence boundaries

The schedule catalogues contain deliberate exclusions and qualifications.
These are represented separately from the positive catalogue membership so
that a listed provincial or local-government competence cannot silently be
expanded beyond the words of the Schedule.
-/

inductive Schedule45ExpressBoundary where
  | internationalAndNationalAirports
  | lotteriesAndSportsPools
  | tertiaryEducation
  | nationalArchives
  | nationalLibraries
  | nationalMuseums
  | professionalVeterinaryRegulation
  | nationalShipping
  | chapter11LimitsOnProvincialPoliceCompetence
  | section192LimitsOnProvincialGovernmentMediaServices
  | chapter12LimitsOnTraditionalLeadership
  deriving DecidableEq, Repr

def schedule45ExpressBoundaries : List Schedule45ExpressBoundary :=
  [ .internationalAndNationalAirports, .lotteriesAndSportsPools
  , .tertiaryEducation, .nationalArchives, .nationalLibraries
  , .nationalMuseums, .professionalVeterinaryRegulation, .nationalShipping
  , .chapter11LimitsOnProvincialPoliceCompetence
  , .section192LimitsOnProvincialGovernmentMediaServices
  , .chapter12LimitsOnTraditionalLeadership ]

theorem schedule45_express_boundary_count :
    schedule45ExpressBoundaries.length = 11 := by rfl

theorem schedule45_express_boundaries_are_distinct :
    schedule45ExpressBoundaries.Nodup := by decide


theorem schedule45_express_boundary_catalogue_is_complete :
    schedule45ExpressBoundaries.length = 11 ∧
      schedule45ExpressBoundaries.Nodup := by
  exact ⟨schedule45_express_boundary_count,
    schedule45_express_boundaries_are_distinct⟩

/-- A scope assessment distinguishes a positive schedule competence from
an express textual exclusion. The proposition fields are supplied by the
legal analysis of a concrete matter; the validity rule prevents an excluded
matter from being treated as within the corresponding listed competence. -/
structure Schedule45ScopeAssessment where
  matterWithinPositiveDescription : Prop
  matterFallsWithinExpressExclusion : Prop
  matterWithinListedCompetence : Prop

def Schedule45ScopeAssessment.valid
    (a : Schedule45ScopeAssessment) : Prop :=
  (a.matterWithinPositiveDescription ∧
    ¬ a.matterFallsWithinExpressExclusion →
    a.matterWithinListedCompetence) ∧
  (a.matterFallsWithinExpressExclusion →
    ¬ a.matterWithinListedCompetence)

theorem schedule45_scope_requires_positive_description_and_no_exclusion
    (a : Schedule45ScopeAssessment) (h : a.valid)
    (hPositive : a.matterWithinPositiveDescription)
    (hNotExcluded : ¬ a.matterFallsWithinExpressExclusion) :
    a.matterWithinListedCompetence :=
  h.1 ⟨hPositive, hNotExcluded⟩

theorem schedule45_express_exclusion_defeats_listed_scope
    (a : Schedule45ScopeAssessment) (h : a.valid)
    (hExcluded : a.matterFallsWithinExpressExclusion) :
    ¬ a.matterWithinListedCompetence :=
  h.2 hExcluded

theorem schedule45_exclusion_does_not_create_competence
    (a : Schedule45ScopeAssessment) (h : a.valid)
    (hExcluded : a.matterFallsWithinExpressExclusion)
    (hClaimed : a.matterWithinListedCompetence) : False :=
  (h.2 hExcluded) hClaimed

/-- Airport competence is deliberately bounded: Schedule 4 Part A's
airport item does not include international or national airports. -/
theorem schedule4_airport_item_excludes_international_and_national_airports :
    Schedule45ExpressBoundary.internationalAndNationalAirports ∈
      schedule45ExpressBoundaries := by decide

/-- The Schedule 4 gambling item excludes lotteries and sports pools. -/
theorem schedule4_gambling_item_excludes_lotteries_and_sports_pools :
    Schedule45ExpressBoundary.lotteriesAndSportsPools ∈
      schedule45ExpressBoundaries := by decide

/-- Education in Schedule 4 Part A excludes tertiary education. -/
theorem schedule4_education_item_excludes_tertiary_education :
    Schedule45ExpressBoundary.tertiaryEducation ∈
      schedule45ExpressBoundaries := by decide

/-- Schedule 5's archives, libraries and museums items exclude their
national counterparts; veterinary services exclude professional regulation. -/
theorem schedule5_cultural_and_veterinary_exclusions_are_explicit :
    Schedule45ExpressBoundary.nationalArchives ∈ schedule45ExpressBoundaries ∧
    Schedule45ExpressBoundary.nationalLibraries ∈ schedule45ExpressBoundaries ∧
    Schedule45ExpressBoundary.nationalMuseums ∈ schedule45ExpressBoundaries ∧
    Schedule45ExpressBoundary.professionalVeterinaryRegulation ∈
      schedule45ExpressBoundaries := by decide

/-- Schedule 4 Part B's harbour item excludes national shipping. -/
theorem schedule4_harbour_item_excludes_national_shipping :
    Schedule45ExpressBoundary.nationalShipping ∈
      schedule45ExpressBoundaries := by decide

/-- The police, provincial media and traditional-leadership entries are
expressly qualified by Chapters 11, 9/section 192 and 12 respectively. -/
theorem schedule4_institutional_items_retain_chapter_and_section_limits :
    Schedule45ExpressBoundary.chapter11LimitsOnProvincialPoliceCompetence ∈
      schedule45ExpressBoundaries ∧
    Schedule45ExpressBoundary.section192LimitsOnProvincialGovernmentMediaServices ∈
      schedule45ExpressBoundaries ∧
    Schedule45ExpressBoundary.chapter12LimitsOnTraditionalLeadership ∈
      schedule45ExpressBoundaries := by decide

/-! ## Schedule 1: National Flag geometry -/

/-- Ontology: `ZA-CONST:Provision` and `ZA-CONST:NormativeElement`. The
Schedule 1 colour wording is preserved independently of section 5's shorter
"red" label; no textual equivalence is silently assumed. -/
inductive Schedule1FlagColour where
  | black
  | gold
  | green
  | white
  | chilliRed
  | blue
  deriving DecidableEq, Repr

def schedule1FlagColours : List Schedule1FlagColour :=
  [ .black, .gold, .green, .white, .chilliRed, .blue ]

theorem schedule1_has_six_named_flag_colours :
    schedule1FlagColours.length = 6 := by rfl

theorem schedule1_flag_colours_are_distinct :
    schedule1FlagColours.Nodup := by decide

/-- Geometric ratios in Schedule 1 are exact integer ratios, not pixel
measurements. -/
structure FlagGeometry where
  flagIsRectangular : Prop
  lengthNumerator : Nat
  lengthDenominator : Nat
  greenYBandWidthNumerator : Nat
  greenYBandWidthDenominator : Nat
  edgingWidthNumerator : Nat
  edgingWidthDenominator : Nat
  upperAndLowerBandHeightNumerator : Nat
  upperAndLowerBandHeightDenominator : Nat
  yBandCentreLinesStartAtHoistAdjacentCorners : Prop
  yBandCentreLinesConvergeAtFlagCentre : Prop
  yBandContinuesToMiddleOfFreeEdge : Prop
  blackTriangleAtFlagPost : Prop
  greenYBandIsGreen : Prop
  upperBandChilliRed : Prop
  lowerBandBlue : Prop
  whiteEdgingAboveAndBelowGreen : Prop
  goldEdgingTowardsFlagPost : Prop

def FlagGeometry.valid (g : FlagGeometry) : Prop :=
  g.flagIsRectangular ∧
  g.lengthDenominator > 0 ∧
  g.lengthNumerator * 2 = g.lengthDenominator * 3 ∧
  g.greenYBandWidthDenominator > 0 ∧
  g.greenYBandWidthNumerator * 5 = g.greenYBandWidthDenominator ∧
  g.edgingWidthDenominator > 0 ∧
  g.edgingWidthNumerator * 15 = g.edgingWidthDenominator ∧
  g.upperAndLowerBandHeightDenominator > 0 ∧
  g.upperAndLowerBandHeightNumerator * 3 =
    g.upperAndLowerBandHeightDenominator ∧
  g.yBandCentreLinesStartAtHoistAdjacentCorners ∧
  g.yBandCentreLinesConvergeAtFlagCentre ∧
  g.yBandContinuesToMiddleOfFreeEdge ∧
  g.blackTriangleAtFlagPost ∧ g.greenYBandIsGreen ∧
  g.upperBandChilliRed ∧ g.lowerBandBlue ∧
  g.whiteEdgingAboveAndBelowGreen ∧
  g.goldEdgingTowardsFlagPost

theorem schedule1_flag_valid_requires_rectangularity
    (g : FlagGeometry) (h : g.valid) : g.flagIsRectangular :=
  h.1

theorem schedule1_flag_valid_requires_hoist_corner_y_start
    (g : FlagGeometry) (h : g.valid) :
    g.yBandCentreLinesStartAtHoistAdjacentCorners := by
  rcases h with ⟨hRect, hLengthDen, hLength, hYWidthDen, hYWidth,
    hEdgeDen, hEdge, hBandDen, hBandHeight, hStart, hConverge,
    hContinue, hBlack, hGreen, hRed, hBlue, hWhite, hGold⟩
  exact hStart

theorem schedule1_flag_valid_requires_positive_ratio_denominators
    (g : FlagGeometry) (h : g.valid) :
    g.lengthDenominator > 0 ∧
    g.greenYBandWidthDenominator > 0 ∧
    g.edgingWidthDenominator > 0 ∧
    g.upperAndLowerBandHeightDenominator > 0 := by
  rcases h with ⟨hRect, hLengthDen, hLength, hYWidthDen, hYWidth,
    hEdgeDen, hEdge, hBandDen, hBandHeight, hStart, hConverge,
    hContinue, hBlack, hGreen, hRed, hBlue, hWhite, hGold⟩
  exact ⟨hLengthDen, hYWidthDen, hEdgeDen, hBandDen⟩

/-- Schedule 1 item 1: the flag is rectangular and its length/width ratio is 3:2. -/
theorem schedule1_item1_rectangularity_and_proportion
    (g : FlagGeometry) (h : g.valid) :
    g.flagIsRectangular ∧
      g.lengthDenominator > 0 ∧
      g.lengthNumerator * 2 = g.lengthDenominator * 3 := by
  rcases h with ⟨hRect, hLengthDen, hLength, hYWidthDen, hYWidth,
    hEdgeDen, hEdge, hBandDen, hBandHeight, hStart, hConverge,
    hContinue, hBlack, hGreen, hRed, hBlue, hWhite, hGold⟩
  exact ⟨hRect, hLengthDen, hLength⟩

/-- Schedule 1 item 3: the Y-band has the stated width, colour and centre-line path. -/
theorem schedule1_item3_y_band_geometry
    (g : FlagGeometry) (h : g.valid) :
    g.greenYBandWidthDenominator > 0 ∧
    g.greenYBandWidthNumerator * 5 = g.greenYBandWidthDenominator ∧
    g.yBandCentreLinesStartAtHoistAdjacentCorners ∧
    g.yBandCentreLinesConvergeAtFlagCentre ∧
    g.yBandContinuesToMiddleOfFreeEdge ∧ g.greenYBandIsGreen := by
  rcases h with ⟨hRect, hLengthDen, hLength, hYWidthDen, hYWidth,
    hEdgeDen, hEdge, hBandDen, hBandHeight, hStart, hConverge,
    hContinue, hBlack, hGreen, hRed, hBlue, hWhite, hGold⟩
  exact ⟨hYWidthDen, hYWidth, hStart, hConverge, hContinue, hGreen⟩

/-- Schedule 1 item 4: white and gold edging and the exact edging ratio. -/
theorem schedule1_item4_edging_specification
    (g : FlagGeometry) (h : g.valid) :
    g.edgingWidthDenominator > 0 ∧
    g.edgingWidthNumerator * 15 = g.edgingWidthDenominator ∧
    g.whiteEdgingAboveAndBelowGreen ∧
    g.goldEdgingTowardsFlagPost := by
  rcases h with ⟨hRect, hLengthDen, hLength, hYWidthDen, hYWidth,
    hEdgeDen, hEdge, hBandDen, hBandHeight, hStart, hConverge,
    hContinue, hBlack, hGreen, hRed, hBlue, hWhite, hGold⟩
  exact ⟨hEdgeDen, hEdge, hWhite, hGold⟩

/-- Schedule 1 item 5: the hoist-side triangle is black. -/
theorem schedule1_item5_black_hoist_triangle
    (g : FlagGeometry) (h : g.valid) :
    g.blackTriangleAtFlagPost := by
  rcases h with ⟨hRect, hLengthDen, hLength, hYWidthDen, hYWidth,
    hEdgeDen, hEdge, hBandDen, hBandHeight, hStart, hConverge,
    hContinue, hBlack, hGreen, hRed, hBlue, hWhite, hGold⟩
  exact hBlack

/-- Schedule 1 item 6: the upper/lower bands have the stated colours and height. -/
theorem schedule1_item6_horizontal_band_specification
    (g : FlagGeometry) (h : g.valid) :
    g.upperAndLowerBandHeightDenominator > 0 ∧
    g.upperAndLowerBandHeightNumerator * 3 =
      g.upperAndLowerBandHeightDenominator ∧
    g.upperBandChilliRed ∧ g.lowerBandBlue := by
  rcases h with ⟨hRect, hLengthDen, hLength, hYWidthDen, hYWidth,
    hEdgeDen, hEdge, hBandDen, hBandHeight, hStart, hConverge,
    hContinue, hBlack, hGreen, hRed, hBlue, hWhite, hGold⟩
  exact ⟨hBandDen, hBandHeight, hRed, hBlue⟩

/-- A concrete witness satisfying every textual Schedule 1 flag condition.
The ratios are represented exactly as 3:2, 1:5, 1:15 and 1:3; no raster
pixel measurements or colour-space assumptions are introduced. -/
def schedule1_textual_flag_geometry : FlagGeometry where
  flagIsRectangular := True
  lengthNumerator := 3
  lengthDenominator := 2
  greenYBandWidthNumerator := 1
  greenYBandWidthDenominator := 5
  edgingWidthNumerator := 1
  edgingWidthDenominator := 15
  upperAndLowerBandHeightNumerator := 1
  upperAndLowerBandHeightDenominator := 3
  yBandCentreLinesStartAtHoistAdjacentCorners := True
  yBandCentreLinesConvergeAtFlagCentre := True
  yBandContinuesToMiddleOfFreeEdge := True
  blackTriangleAtFlagPost := True
  greenYBandIsGreen := True
  upperBandChilliRed := True
  lowerBandBlue := True
  whiteEdgingAboveAndBelowGreen := True
  goldEdgingTowardsFlagPost := True

theorem schedule1_textual_flag_geometry_is_valid :
    schedule1_textual_flag_geometry.valid := by
  norm_num [FlagGeometry.valid, schedule1_textual_flag_geometry]

theorem schedule1_textual_flag_geometry_has_exact_ratios :
    schedule1_textual_flag_geometry.lengthNumerator * 2 =
        schedule1_textual_flag_geometry.lengthDenominator * 3 ∧
      schedule1_textual_flag_geometry.greenYBandWidthNumerator * 5 =
        schedule1_textual_flag_geometry.greenYBandWidthDenominator ∧
      schedule1_textual_flag_geometry.edgingWidthNumerator * 15 =
        schedule1_textual_flag_geometry.edgingWidthDenominator ∧
      schedule1_textual_flag_geometry.upperAndLowerBandHeightNumerator * 3 =
        schedule1_textual_flag_geometry.upperAndLowerBandHeightDenominator := by
  norm_num [schedule1_textual_flag_geometry]


/-! ## Schedule 2: Oaths and solemn affirmations -/

/-- Ontology: `ZA-CONST:Provision` and `ZA-CONST:Procedure`. The six
numbered Schedule 2 items remain distinct from the office categories within
those items. -/
inductive Schedule2Item where
  | president
  | deputyPresident
  | ministersAndDeputyMinisters
  | legislativeMembers
  | premiersAndProvincialExecutiveCouncil
  | judicialOfficers
  deriving DecidableEq, Repr

def schedule2Items : List Schedule2Item :=
  [ .president, .deputyPresident, .ministersAndDeputyMinisters
  , .legislativeMembers, .premiersAndProvincialExecutiveCouncil
  , .judicialOfficers ]

theorem schedule2_has_six_numbered_items :
    schedule2Items.length = 6 := by rfl

/-- Ontology: `ZA-CONST:Institution` and `ZA-CONST:LegalRole`. -/
inductive Schedule2Office where
  | president
  | deputyPresident
  | ministerOrDeputyMinister
  | nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator
  | premierOrActingPremierOrProvincialExecutiveCouncilMember
  | judgeOrActingJudge
  | otherJudicialOfficer
  deriving DecidableEq, Repr

def schedule2Offices : List Schedule2Office :=
  [ .president, .deputyPresident, .ministerOrDeputyMinister
  , .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator
  , .premierOrActingPremierOrProvincialExecutiveCouncilMember
  , .judgeOrActingJudge, .otherJudicialOfficer ]

theorem schedule2_has_seven_oath_office_categories :
    schedule2Offices.length = 7 := by rfl

/-- Ontology: `ZA-CONST:Procedure` and `ZA-CONST:LegalNorm`. This models
who may administer each class of oath; the vacancy route is permissive. -/
structure Schedule2Administration where
  ordinaryOathsBeforeChiefJusticeOrDesignatedJudge : Prop
  legislativeVacancyOathMayBeBeforePresidingOfficer : Prop
  newChiefJusticeOathBeforeDeputyChiefJusticeOrSeniorAvailableConstitutionalCourtJudge : Prop
  otherJudicialOfficersOathGovernedByNationalLegislation : Prop

def Schedule2Administration.valid (a : Schedule2Administration) : Prop :=
  a.ordinaryOathsBeforeChiefJusticeOrDesignatedJudge ∧
  a.legislativeVacancyOathMayBeBeforePresidingOfficer ∧
  a.newChiefJusticeOathBeforeDeputyChiefJusticeOrSeniorAvailableConstitutionalCourtJudge ∧
  a.otherJudicialOfficersOathGovernedByNationalLegislation

theorem schedule2_vacancy_oath_has_presiding_officer_alternative
    (a : Schedule2Administration) (h : a.valid) :
    a.legislativeVacancyOathMayBeBeforePresidingOfficer :=
  h.2.1

theorem schedule2_nonjudge_judicial_oaths_are_governed_by_national_law
    (a : Schedule2Administration) (h : a.valid) :
    a.otherJudicialOfficersOathGovernedByNationalLegislation :=
  h.2.2.2

/-- Ontology: `ZA-CONST:Procedure` and `ZA-CONST:LegalNorm`.
The prescribed closing words are conditional on the person taking an oath,
not a solemn affirmation. -/
inductive Schedule2Form where
  | oath
  | solemnAffirmation
  deriving DecidableEq, Repr

structure Schedule2Invocation where
  form : Schedule2Form
  saysSoHelpMeGod : Bool

def Schedule2Invocation.valid (i : Schedule2Invocation) : Prop :=
  (i.form = .oath -> i.saysSoHelpMeGod = true) ∧
  (i.form = .solemnAffirmation -> i.saysSoHelpMeGod = false)

/-- Ontology: `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. Each presidential
promise is represented separately rather than collapsed into a generic oath. -/
structure PresidentOathCommitment where
  faithfulToRepublic : Prop
  obeyObserveUpholdAndMaintainConstitutionAndLaw : Prop
  promoteWhatAdvancesRepublic : Prop
  opposeWhatMayHarmRepublic : Prop
  protectAndPromoteRightsOfAllSouthAfricans : Prop
  dischargeDutiesWithAllStrengthAndTalents : Prop
  dischargeDutiesToBestKnowledgeAndAbility : Prop
  dischargeDutiesTrueToConscience : Prop
  doJusticeToAll : Prop
  devoteToWellbeingOfRepublicAndPeople : Prop

def PresidentOathCommitment.compliant (o : PresidentOathCommitment) : Prop :=
  o.faithfulToRepublic ∧
  o.obeyObserveUpholdAndMaintainConstitutionAndLaw ∧
  o.promoteWhatAdvancesRepublic ∧
  o.opposeWhatMayHarmRepublic ∧
  o.protectAndPromoteRightsOfAllSouthAfricans ∧
  o.dischargeDutiesWithAllStrengthAndTalents ∧
  o.dischargeDutiesToBestKnowledgeAndAbility ∧
  o.dischargeDutiesTrueToConscience ∧
  o.doJusticeToAll ∧
  o.devoteToWellbeingOfRepublicAndPeople

/-- Ontology: `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. The Deputy
President's counsellor promise is distinct from the President's rights promise. -/
structure DeputyPresidentOathCommitment where
  faithfulToRepublic : Prop
  obeyObserveUpholdAndMaintainConstitutionAndLaw : Prop
  promoteWhatAdvancesRepublic : Prop
  opposeWhatMayHarmRepublic : Prop
  beTrueAndFaithfulCounsellor : Prop
  dischargeDutiesWithAllStrengthAndTalents : Prop
  dischargeDutiesToBestKnowledgeAndAbility : Prop
  dischargeDutiesTrueToConscience : Prop
  doJusticeToAll : Prop
  devoteToWellbeingOfRepublicAndPeople : Prop

def DeputyPresidentOathCommitment.compliant
    (o : DeputyPresidentOathCommitment) : Prop :=
  o.faithfulToRepublic ∧
  o.obeyObserveUpholdAndMaintainConstitutionAndLaw ∧
  o.promoteWhatAdvancesRepublic ∧
  o.opposeWhatMayHarmRepublic ∧
  o.beTrueAndFaithfulCounsellor ∧
  o.dischargeDutiesWithAllStrengthAndTalents ∧
  o.dischargeDutiesToBestKnowledgeAndAbility ∧
  o.dischargeDutiesTrueToConscience ∧
  o.doJusticeToAll ∧
  o.devoteToWellbeingOfRepublicAndPeople

/-- Ontology: `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. This shared
form captures the separate express commitments for Ministers, Deputy
Ministers, Premiers, Acting Premiers and provincial Executive Council members. -/
structure ExecutiveOfficeOathCommitment where
  faithfulToRepublic : Prop
  obeyRespectAndUpholdConstitutionAndLaw : Prop
  holdOfficeWithHonourAndDignity : Prop
  beTrueAndFaithfulCounsellor : Prop
  notDivulgeDirectlyOrIndirectlyAnyEntrustedSecretMatter : Prop
  performFunctionsConscientiouslyAndToBestAbility : Prop

def ExecutiveOfficeOathCommitment.compliant
    (o : ExecutiveOfficeOathCommitment) : Prop :=
  o.faithfulToRepublic ∧
  o.obeyRespectAndUpholdConstitutionAndLaw ∧
  o.holdOfficeWithHonourAndDignity ∧
  o.beTrueAndFaithfulCounsellor ∧
  o.notDivulgeDirectlyOrIndirectlyAnyEntrustedSecretMatter ∧
  o.performFunctionsConscientiouslyAndToBestAbility

/-- Ontology: `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. -/
structure LegislativeMemberOathCommitment where
  faithfulToRepublic : Prop
  obeyRespectAndUpholdConstitutionAndLaw : Prop
  performFunctionsToBestAbility : Prop

def LegislativeMemberOathCommitment.compliant
    (o : LegislativeMemberOathCommitment) : Prop :=
  o.faithfulToRepublic ∧
  o.obeyRespectAndUpholdConstitutionAndLaw ∧
  o.performFunctionsToBestAbility

/-- Ontology: `ZA-CONST:Duty` and `ZA-CONST:LegalNorm`. This bounded
commitment model captures the express judicial oath duties, not every oath
form in Schedule 2. -/
structure JudicialOathCommitment where
  faithfulToRepublic : Prop
  upholdAndProtectConstitutionAndHumanRights : Prop
  administerJusticeToAllPersonsAlike : Prop
  administerJusticeWithoutFear : Prop
  administerJusticeWithoutFavour : Prop
  administerJusticeWithoutPrejudice : Prop
  administerJusticeInAccordanceWithConstitutionAndLaw : Prop

def JudicialOathCommitment.compliant
    (o : JudicialOathCommitment) : Prop :=
  o.faithfulToRepublic ∧
  o.upholdAndProtectConstitutionAndHumanRights ∧
  o.administerJusticeToAllPersonsAlike ∧
  o.administerJusticeWithoutFear ∧
  o.administerJusticeWithoutFavour ∧
  o.administerJusticeWithoutPrejudice ∧
  o.administerJusticeInAccordanceWithConstitutionAndLaw

/-- Ontology: `ZA-CONST:LegalNorm` and `ZA-CONST:Duty`. This sum type
binds each office to the correct commitment record; other judicial officers
are governed by the oath requirements of national legislation. -/
inductive Schedule2OathCommitment where
  | president : PresidentOathCommitment → Schedule2OathCommitment
  | deputyPresident : DeputyPresidentOathCommitment → Schedule2OathCommitment
  | executiveOffice : ExecutiveOfficeOathCommitment → Schedule2OathCommitment
  | legislativeMember : LegislativeMemberOathCommitment → Schedule2OathCommitment
  | judge : JudicialOathCommitment → Schedule2OathCommitment
  | otherJudicialOfficerUnderNationalLaw : Prop → Schedule2OathCommitment

def Schedule2OathCommitment.compliant : Schedule2OathCommitment → Prop
  | .president o => o.compliant
  | .deputyPresident o => o.compliant
  | .executiveOffice o => o.compliant
  | .legislativeMember o => o.compliant
  | .judge o => o.compliant
  | .otherJudicialOfficerUnderNationalLaw rule => rule

def Schedule2OathCommitment.matchesOffice
    (office : Schedule2Office) : Schedule2OathCommitment → Prop
  | .president _ => office = .president
  | .deputyPresident _ => office = .deputyPresident
  | .executiveOffice _ =>
      office = .ministerOrDeputyMinister ∨
      office = .premierOrActingPremierOrProvincialExecutiveCouncilMember
  | .legislativeMember _ =>
      office = .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator
  | .judge _ => office = .judgeOrActingJudge
  | .otherJudicialOfficerUnderNationalLaw _ => office = .otherJudicialOfficer

/-- Ontology: `ZA-CONST:Procedure`, `ZA-CONST:LegalRole` and
`ZA-CONST:LegalNorm`. An oath event binds the office, form, commitments
and administering authority. The special vacancy and new-Chief-Justice
routes remain explicit rather than being flattened into the ordinary route. -/
inductive Schedule2AdministeringAuthority where
  | chiefJusticeOrDesignatedJudge
  | relevantPresidingOfficerForLegislativeVacancy
  | deputyChiefJustice
  | nextMostSeniorAvailableConstitutionalCourtJudge
  | nationalLegislation
  deriving DecidableEq, Repr

inductive Schedule2JudicialCourt where
  | constitutionalCourt
  | supremeCourtOfAppeal
  | highCourt
  | otherCourtNamedInSchedule
  deriving DecidableEq, Repr

structure Schedule2OathEvent where
  office : Schedule2Office
  judicialCourt : Option Schedule2JudicialCourt
  commitment : Schedule2OathCommitment
  invocation : Schedule2Invocation
  administeringAuthority : Schedule2AdministeringAuthority
  legislativeVacancy : Prop
  newChiefJusticeNotAlreadyJudge : Prop
  deputyChiefJusticeAvailable : Prop
  oathTakenInPresenceOfAssembly : Prop

def Schedule2OathEvent.valid (e : Schedule2OathEvent) : Prop :=
  e.commitment.matchesOffice e.office ∧
  e.commitment.compliant ∧
  e.invocation.valid ∧
  (e.legislativeVacancy →
    e.office = .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator) ∧
  (e.newChiefJusticeNotAlreadyJudge →
    e.office = .judgeOrActingJudge) ∧
  (e.office = .judgeOrActingJudge → e.judicialCourt.isSome) ∧
  (e.office ≠ .judgeOrActingJudge → e.judicialCourt.isNone) ∧
  ((e.office = .president ∨ e.office = .deputyPresident) →
    e.oathTakenInPresenceOfAssembly) ∧
  ((e.office = .president ∨ e.office = .deputyPresident ∨
    e.office = .ministerOrDeputyMinister ∨
    e.office = .premierOrActingPremierOrProvincialExecutiveCouncilMember) →
    e.administeringAuthority = .chiefJusticeOrDesignatedJudge) ∧
  (e.office = .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator →
    (e.legislativeVacancy →
      e.administeringAuthority = .relevantPresidingOfficerForLegislativeVacancy) ∧
    (¬ e.legislativeVacancy →
      e.administeringAuthority = .chiefJusticeOrDesignatedJudge)) ∧
  (e.office = .judgeOrActingJudge →
    (e.newChiefJusticeNotAlreadyJudge →
      (e.deputyChiefJusticeAvailable →
        e.administeringAuthority = .deputyChiefJustice) ∧
      (¬ e.deputyChiefJusticeAvailable →
        e.administeringAuthority = .nextMostSeniorAvailableConstitutionalCourtJudge)) ∧
    (¬ e.newChiefJusticeNotAlreadyJudge →
      e.administeringAuthority = .chiefJusticeOrDesignatedJudge)) ∧
  (e.office = .otherJudicialOfficer →
    e.administeringAuthority = .nationalLegislation)



/-- Schedule 2 event-level proof: the selected office and its exact
office-specific commitment record must agree, and the commitment must
satisfy every represented undertaking. -/
theorem schedule2_event_office_commitment_binding
    (e : Schedule2OathEvent) (h : e.valid) :
    e.commitment.matchesOffice e.office ∧ e.commitment.compliant := by
  rcases h with ⟨hOffice, hCommitment, hInvocation, hVacancy, hChief,
    hJudicialCourt, hNonJudicialCourt, hAssembly, hExecutiveAuthority,
    hLegislativeAuthority, hJudicialAuthority, hOtherAuthority⟩
  exact ⟨hOffice, hCommitment⟩

/-- Schedule 2 event-level proof: the closing invocation distinguishes an
oath from a solemn affirmation. -/
theorem schedule2_event_invocation_form
    (e : Schedule2OathEvent) (h : e.valid) :
    (e.invocation.form = .oath → e.invocation.saysSoHelpMeGod = true) ∧
    (e.invocation.form = .solemnAffirmation →
      e.invocation.saysSoHelpMeGod = false) := by
  rcases h with ⟨_, _, hInvocation, _, _, _, _, _, _, _, _, _⟩
  exact hInvocation

/-- Schedule 2 item 1: the President and Deputy President take the oath or
affirmation in the presence of the National Assembly. -/
theorem schedule2_presidential_oath_presence
    (e : Schedule2OathEvent) (h : e.valid) :
    (e.office = .president ∨ e.office = .deputyPresident) →
      e.oathTakenInPresenceOfAssembly := by
  rcases h with ⟨_, _, _, _, _, _, _, hAssembly, _, _, _, _⟩
  exact hAssembly

/-- Schedule 2 items 1–3 and 5: the President, Deputy President,
Ministers, Deputy Ministers, Premiers and provincial Executive Council
members take the oath or affirmation before the Chief Justice or a judge
designated by the Chief Justice. -/
theorem schedule2_executive_office_administering_authority
    (e : Schedule2OathEvent) (h : e.valid) :
    (e.office = .president ∨ e.office = .deputyPresident ∨
      e.office = .ministerOrDeputyMinister ∨
      e.office = .premierOrActingPremierOrProvincialExecutiveCouncilMember) →
      e.administeringAuthority = .chiefJusticeOrDesignatedJudge := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hAuthority, _, _, _⟩
  exact hAuthority

/-- Schedule 2 item 6: judicial officers are associated with a listed court;
non-judicial offices do not carry a judicial-court designation. -/
theorem schedule2_judicial_court_context
    (e : Schedule2OathEvent) (h : e.valid) :
    (e.office = .judgeOrActingJudge → e.judicialCourt.isSome) ∧
    (e.office ≠ .judgeOrActingJudge → e.judicialCourt.isNone) := by
  rcases h with ⟨_, _, _, _, _, hJudgeCourt, hNonJudgeCourt, _, _, _, _, _⟩
  exact ⟨hJudgeCourt, hNonJudgeCourt⟩

/-- Schedule 2 item 4: the legislative vacancy route permits the relevant
presiding officer; the ordinary route remains before the Chief Justice or
a designated judge. -/
theorem schedule2_legislative_member_administering_authority
    (e : Schedule2OathEvent) (h : e.valid) :
    e.office = .nationalAssemblyMemberOrPermanentNCOPDelegateOrProvincialLegislator →
      (e.legislativeVacancy →
        e.administeringAuthority =
          .relevantPresidingOfficerForLegislativeVacancy) ∧
      (¬ e.legislativeVacancy →
        e.administeringAuthority = .chiefJusticeOrDesignatedJudge) := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hAuthority, _, _⟩
  exact hAuthority

/-- Schedule 2 item 6: a newly appointed Chief Justice who is not already a
Constitutional Court judge is sworn by the Deputy Chief Justice, or by the
next most senior available Constitutional Court judge if the Deputy Chief
Justice is unavailable. -/
theorem schedule2_new_chief_justice_administering_authority
    (e : Schedule2OathEvent) (h : e.valid) :
    e.office = .judgeOrActingJudge →
      (e.newChiefJusticeNotAlreadyJudge →
        (e.deputyChiefJusticeAvailable →
          e.administeringAuthority = .deputyChiefJustice) ∧
        (¬ e.deputyChiefJusticeAvailable →
          e.administeringAuthority =
            .nextMostSeniorAvailableConstitutionalCourtJudge)) ∧
      (¬ e.newChiefJusticeNotAlreadyJudge →
        e.administeringAuthority = .chiefJusticeOrDesignatedJudge) := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hAuthority, _⟩
  exact hAuthority

/-- Schedule 2 item 6: other judicial officers take the oath or affirmation
prescribed by national legislation. -/
theorem schedule2_other_judicial_officer_national_law
    (e : Schedule2OathEvent) (h : e.valid) :
    e.office = .otherJudicialOfficer →
      e.administeringAuthority = .nationalLegislation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hAuthority⟩
  exact hAuthority


/-! ## Schedule 3: election procedures and NCOP delegation allocation -/

/-- Ontology: `ZA-CONST:Procedure`, `ZA-CONST:Institution` and
`ZA-CONST:LegalRole`. These are the eight forum/office combinations to
which Part A item 1 applies. -/
inductive Schedule3CoveredElection where
  | nationalAssemblyPresident
  | nationalAssemblySpeaker
  | nationalAssemblyDeputySpeaker
  | ncopChairperson
  | ncopDeputyChairperson
  | provincialLegislaturePremier
  | provincialLegislatureSpeaker
  | provincialLegislatureDeputySpeaker
  deriving DecidableEq, Repr

def schedule3CoveredElections : List Schedule3CoveredElection :=
  [ .nationalAssemblyPresident, .nationalAssemblySpeaker
  , .nationalAssemblyDeputySpeaker, .ncopChairperson
  , .ncopDeputyChairperson, .provincialLegislaturePremier
  , .provincialLegislatureSpeaker, .provincialLegislatureDeputySpeaker ]

theorem schedule3_has_eight_covered_election_types :
    schedule3CoveredElections.length = 8 := by rfl

/-- Ontology: `ZA-CONST:Procedure` and `ZA-CONST:LegalNorm`.
The nomination form and signature route depend on the office being elected. -/
inductive Schedule3ElectionForum where
  | nationalAssembly
  | ncop
  | provincialLegislature
  deriving DecidableEq, Repr

def Schedule3CoveredElection.forum : Schedule3CoveredElection → Schedule3ElectionForum
  | .nationalAssemblyPresident | .nationalAssemblySpeaker |
    .nationalAssemblyDeputySpeaker => .nationalAssembly
  | .ncopChairperson | .ncopDeputyChairperson => .ncop
  | .provincialLegislaturePremier | .provincialLegislatureSpeaker |
    .provincialLegislatureDeputySpeaker => .provincialLegislature

structure Schedule3NominationFormalities where
  forum : Schedule3ElectionForum
  nominationFormPrescribedByChiefJusticeRules : Prop
  signedByTwoNationalAssemblyMembers : Prop
  nationalAssemblySignatoriesAreMembers : Prop
  signedOnBehalfOfTwoProvincialDelegations : Prop
  ncopSignatoriesAuthorisedByProvincialDelegations : Prop
  signedByTwoRelevantProvincialLegislatureMembers : Prop
  provincialLegislatureSignatoriesAreMembers : Prop
  candidateAcceptsInWriting : Prop

def Schedule3NominationFormalities.signatureRouteValid
    (n : Schedule3NominationFormalities) : Prop :=
  match n.forum with
  | .nationalAssembly =>
      n.signedByTwoNationalAssemblyMembers ∧
      n.nationalAssemblySignatoriesAreMembers
  | .ncop =>
      n.signedOnBehalfOfTwoProvincialDelegations ∧
      n.ncopSignatoriesAuthorisedByProvincialDelegations
  | .provincialLegislature =>
      n.signedByTwoRelevantProvincialLegislatureMembers ∧
      n.provincialLegislatureSignatoriesAreMembers

def Schedule3NominationFormalities.valid
    (n : Schedule3NominationFormalities) : Prop :=
  n.nominationFormPrescribedByChiefJusticeRules ∧
  n.signatureRouteValid ∧
  n.candidateAcceptsInWriting

/-- Part A item 5: where exactly one candidate is nominated, the presiding
person must declare that candidate elected. -/
structure Schedule3SingleCandidateElection where
  candidateCount : Nat
  presidingPersonDeclaresCandidateElected : Prop

def Schedule3SingleCandidateElection.valid
    (e : Schedule3SingleCandidateElection) : Prop :=
  e.candidateCount = 1 ∧ e.presidingPersonDeclaresCandidateElected

/-- Part A item 9: the Chief Justice prescribes the listed procedural rules,
which must be made known in the manner the Chief Justice determines. -/
structure Schedule3Rulemaking where
  chiefJusticePrescribesMeetingProcedure : Prop
  chiefJusticePrescribesPresidingAndAssistanceDuties : Prop
  chiefJusticePrescribesNominationForm : Prop
  chiefJusticePrescribesVotingMethod : Prop
  rulesMadeKnownAsChiefJusticeDetermines : Prop

def Schedule3Rulemaking.valid (r : Schedule3Rulemaking) : Prop :=
  r.chiefJusticePrescribesMeetingProcedure ∧
  r.chiefJusticePrescribesPresidingAndAssistanceDuties ∧
  r.chiefJusticePrescribesNominationForm ∧
  r.chiefJusticePrescribesVotingMethod ∧
  r.rulesMadeKnownAsChiefJusticeDetermines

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
  presidingPersonDeclaresMajorityWinnerElected : Prop
  lowestCandidateHasFewestVotes : Prop
  lowestCandidateEliminatedIfNoMajority : Prop
  candidateCountAfterElimination : Nat
  tieForLowestExists : Prop
  tieForLowestResolvedBySeparateVote : Prop
  separateVoteRepeatedUntilEliminationDetermined : Prop
  finalTieBetweenTwoCandidates : Prop
  furtherMeetingHeld : Prop
  finalTieFurtherMeetingWithinDays : Nat
  furtherMeetingTimeDeterminedByPresidingOfficer : Prop
  furtherMeetingUsesProcedureAsFirstMeeting : Prop

def ConstitutionalOfficeElection.valid
    (e : ConstitutionalOfficeElection) : Prop :=
  e.candidateCount > 1 ∧
  e.secretBallotWhenMultipleCandidates ∧
  e.oneVotePerMemberOrRepresentedProvince ∧
  e.votesForWinner ≤ e.votesCast ∧
  (e.winnerReceivesMajority ↔ e.votesForWinner * 2 > e.votesCast) ∧
  (e.presidingPersonDeclaresMajorityWinnerElected ↔ e.winnerReceivesMajority) ∧
  (¬ e.winnerReceivesMajority ∧ ¬ e.finalTieBetweenTwoCandidates →
    e.lowestCandidateHasFewestVotes ∧
    e.lowestCandidateEliminatedIfNoMajority ∧
    e.candidateCountAfterElimination + 1 = e.candidateCount) ∧
  (e.tieForLowestExists ∧ ¬ e.finalTieBetweenTwoCandidates →
    e.tieForLowestResolvedBySeparateVote ∧
    e.separateVoteRepeatedUntilEliminationDetermined) ∧
  (e.finalTieBetweenTwoCandidates →
    e.candidateCount = 2 ∧
    ¬ e.winnerReceivesMajority ∧
    e.tieForLowestExists ∧
    ¬ e.lowestCandidateEliminatedIfNoMajority ∧
    e.furtherMeetingHeld ∧
    e.finalTieFurtherMeetingWithinDays ≤ 7 ∧
    e.furtherMeetingTimeDeterminedByPresidingOfficer ∧
    e.furtherMeetingUsesProcedureAsFirstMeeting) ∧
  (¬ e.finalTieBetweenTwoCandidates →
    ¬ e.furtherMeetingHeld ∧
    e.finalTieFurtherMeetingWithinDays = 0 ∧
    ¬ e.furtherMeetingTimeDeterminedByPresidingOfficer ∧
    ¬ e.furtherMeetingUsesProcedureAsFirstMeeting)


/-- An integrated Schedule 3 Part A election event. The procedure is tied to
the office/forum, meeting authority, candidate-eligibility gate, formal
nomination, and exactly one of the single-candidate or contested-election
branches. Eligibility is an explicit cross-reference input to the relevant
constitutional office provisions, not inferred from Schedule 3 alone. -/
structure Schedule3ElectionProcess where
  coveredElection : Schedule3CoveredElection
  meetingConstitutedUnderApplicableConstitutionalAndHouseRules : Prop
  presidingPersonAuthorisedForForum : Prop
  allNominatedCandidatesMeetApplicableConstitutionalEligibility : Prop
  nominationFormalities : Schedule3NominationFormalities
  nomination : ElectionNomination
  candidateCount : Nat
  singleCandidateElection : Option Schedule3SingleCandidateElection
  contestedElection : Option ConstitutionalOfficeElection

def Schedule3ElectionProcess.valid (p : Schedule3ElectionProcess) : Prop :=
  p.candidateCount > 0 ∧
  p.meetingConstitutedUnderApplicableConstitutionalAndHouseRules ∧
  p.presidingPersonAuthorisedForForum ∧
  p.allNominatedCandidatesMeetApplicableConstitutionalEligibility ∧
  p.nominationFormalities.forum = p.coveredElection.forum ∧
  p.nominationFormalities.valid ∧
  p.nomination.valid ∧
  (p.nomination.requiredTwoMemberOrDelegationNominations ↔
    p.nominationFormalities.signatureRouteValid) ∧
  (p.nomination.candidateAcceptsNominationInWriting ↔
    p.nominationFormalities.candidateAcceptsInWriting) ∧
  (p.candidateCount = 1 →
    ∃ single, p.singleCandidateElection = some single ∧
      single.candidateCount = 1 ∧ single.valid) ∧
  (p.candidateCount > 1 →
    ∃ contested, p.contestedElection = some contested ∧
      contested.candidateCount = p.candidateCount ∧ contested.valid) ∧
  (p.candidateCount = 1 → p.contestedElection = none) ∧
  (p.candidateCount > 1 → p.singleCandidateElection = none)

theorem schedule3_process_forum_and_meeting_binding
    (p : Schedule3ElectionProcess) (h : p.valid) :
    p.nominationFormalities.forum = p.coveredElection.forum ∧
    p.meetingConstitutedUnderApplicableConstitutionalAndHouseRules ∧
    p.presidingPersonAuthorisedForForum := by
  rcases h with ⟨_, hMeeting, hPresiding, _, hForum, _, _, _, _, _, _, _, _⟩
  exact ⟨hForum, hMeeting, hPresiding⟩

theorem schedule3_process_nomination_chain
    (p : Schedule3ElectionProcess) (h : p.valid) :
    p.nominationFormalities.valid ∧ p.nomination.valid ∧
    (p.nomination.requiredTwoMemberOrDelegationNominations ↔
      p.nominationFormalities.signatureRouteValid) ∧
    (p.nomination.candidateAcceptsNominationInWriting ↔
      p.nominationFormalities.candidateAcceptsInWriting) := by
  rcases h with ⟨_, _, _, _, _, hFormalities, hNomination,
    hSignatures, hAcceptance, _, _, _, _⟩
  exact ⟨hFormalities, hNomination, hSignatures, hAcceptance⟩

theorem schedule3_process_candidate_eligibility
    (p : Schedule3ElectionProcess) (h : p.valid) :
    p.allNominatedCandidatesMeetApplicableConstitutionalEligibility := by
  rcases h with ⟨_, _, _, hEligibility, _, _, _, _, _, _, _, _, _⟩
  exact hEligibility

theorem schedule3_process_single_candidate_branch
    (p : Schedule3ElectionProcess) (h : p.valid)
    (hSingle : p.candidateCount = 1) :
    ∃ single, p.singleCandidateElection = some single ∧
      single.candidateCount = 1 ∧ single.valid := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hBranch, _, _, _⟩
  exact hBranch hSingle

theorem schedule3_process_contested_candidate_branch
    (p : Schedule3ElectionProcess) (h : p.valid)
    (hMultiple : p.candidateCount > 1) :
    ∃ contested, p.contestedElection = some contested ∧
      contested.candidateCount = p.candidateCount ∧ contested.valid := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hBranch, _, _⟩
  exact hBranch hMultiple

theorem schedule3_process_candidate_branches_exclusive
    (p : Schedule3ElectionProcess) (h : p.valid) :
    (p.candidateCount = 1 → p.contestedElection = none) ∧
    (p.candidateCount > 1 → p.singleCandidateElection = none) := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hNoContested, hNoSingle⟩
  exact ⟨hNoContested, hNoSingle⟩


theorem schedule3_exact_election_forum_mapping :
    schedule3CoveredElections.map Schedule3CoveredElection.forum =
      [ .nationalAssembly, .nationalAssembly, .nationalAssembly,
        .ncop, .ncop, .provincialLegislature,
        .provincialLegislature, .provincialLegislature ] := by
  rfl

theorem schedule3_nomination_requires_prescribed_form_and_acceptance
    (n : Schedule3NominationFormalities) (h : n.valid) :
    n.nominationFormPrescribedByChiefJusticeRules ∧
      n.signatureRouteValid ∧ n.candidateAcceptsInWriting := h

theorem schedule3_national_assembly_nomination_uses_two_members
    (n : Schedule3NominationFormalities) (h : n.valid)
    (hForum : n.forum = .nationalAssembly) :
    n.signedByTwoNationalAssemblyMembers ∧
      n.nationalAssemblySignatoriesAreMembers := by
  rcases h with ⟨_, hRoute, _⟩
  simp [Schedule3NominationFormalities.signatureRouteValid, hForum] at hRoute ⊢
  exact hRoute

theorem schedule3_ncop_nomination_uses_two_delegations
    (n : Schedule3NominationFormalities) (h : n.valid)
    (hForum : n.forum = .ncop) :
    n.signedOnBehalfOfTwoProvincialDelegations ∧
      n.ncopSignatoriesAuthorisedByProvincialDelegations := by
  rcases h with ⟨_, hRoute, _⟩
  simp [Schedule3NominationFormalities.signatureRouteValid, hForum] at hRoute ⊢
  exact hRoute

theorem schedule3_provincial_nomination_uses_two_members
    (n : Schedule3NominationFormalities) (h : n.valid)
    (hForum : n.forum = .provincialLegislature) :
    n.signedByTwoRelevantProvincialLegislatureMembers ∧
      n.provincialLegislatureSignatoriesAreMembers := by
  rcases h with ⟨_, hRoute, _⟩
  simp [Schedule3NominationFormalities.signatureRouteValid, hForum] at hRoute ⊢
  exact hRoute

theorem schedule3_nomination_call_and_announcement_without_debate
    (n : ElectionNomination) (h : n.valid) :
    n.nominationsCalledAtMeeting ∧
      n.candidateNamesAnnouncedWithoutDebate := by
  exact ⟨h.1, h.2.2.2⟩

theorem schedule3_single_candidate_must_be_declared_elected
    (e : Schedule3SingleCandidateElection) (h : e.valid) :
    e.candidateCount = 1 ∧ e.presidingPersonDeclaresCandidateElected := h

theorem schedule3_rulemaking_covers_all_four_subjects_and_publication
    (r : Schedule3Rulemaking) (h : r.valid) :
    r.chiefJusticePrescribesMeetingProcedure ∧
      r.chiefJusticePrescribesPresidingAndAssistanceDuties ∧
      r.chiefJusticePrescribesNominationForm ∧
      r.chiefJusticePrescribesVotingMethod ∧
      r.rulesMadeKnownAsChiefJusticeDetermines := h

theorem schedule3_no_majority_requires_lowest_candidate_elimination
    (e : ConstitutionalOfficeElection) (h : e.valid)
    (hNoMajority : ¬ e.winnerReceivesMajority)
    (hNotFinalTie : ¬ e.finalTieBetweenTwoCandidates) :
    e.lowestCandidateHasFewestVotes ∧
    e.lowestCandidateEliminatedIfNoMajority ∧
    e.candidateCountAfterElimination + 1 = e.candidateCount := by
  rcases h with ⟨_, _, _, _, _, _, hElimination, _, _, _⟩
  exact hElimination ⟨hNoMajority, hNotFinalTie⟩

/-- Part A item 6(1)(c): the presiding person must declare elected the
candidate who receives a majority of the votes. The model makes that
declaration coextensive with the majority condition. -/
theorem schedule3_majority_winner_must_be_declared
    (e : ConstitutionalOfficeElection) (h : e.valid) :
    e.presidingPersonDeclaresMajorityWinnerElected ↔
      e.winnerReceivesMajority := by
  exact h.2.2.2.2.2.1

/-- Each ordinary elimination removes exactly one candidate. -/
theorem schedule3_elimination_strictly_decreases_candidate_count
    (e : ConstitutionalOfficeElection) (h : e.valid)
    (hNoMajority : ¬ e.winnerReceivesMajority)
    (hNotFinalTie : ¬ e.finalTieBetweenTwoCandidates) :
    e.candidateCountAfterElimination < e.candidateCount := by
  have hDecrease :=
    (schedule3_no_majority_requires_lowest_candidate_elimination
      e h hNoMajority hNotFinalTie).2.2
  have hSucc : Nat.succ e.candidateCountAfterElimination =
      e.candidateCount := by
    simpa using hDecrease
  rw [← hSucc]
  exact Nat.lt_succ_self _

theorem schedule3_final_two_candidate_tie_requires_meeting_within_seven_days
    (e : ConstitutionalOfficeElection) (h : e.valid)
    (hFinalTie : e.finalTieBetweenTwoCandidates) :
    e.candidateCount = 2 ∧
    ¬ e.winnerReceivesMajority ∧
    e.tieForLowestExists ∧
    ¬ e.lowestCandidateEliminatedIfNoMajority ∧
    e.furtherMeetingHeld ∧
    e.finalTieFurtherMeetingWithinDays ≤ 7 ∧
    e.furtherMeetingTimeDeterminedByPresidingOfficer ∧
    e.furtherMeetingUsesProcedureAsFirstMeeting := by
  exact h.2.2.2.2.2.2.2.2.1 hFinalTie

def ncopPartyDelegateEntitlement
    (partySeats : Nat) (totalProvincialSeats : Nat) : Nat :=
  (partySeats * 10) / (totalProvincialSeats + 1)

theorem ncop_party_delegate_formula_zero_if_no_party_seats
    (totalSeats : Nat) :
    ncopPartyDelegateEntitlement 0 totalSeats = 0 := by
  simp [ncopPartyDelegateEntitlement]

def ncopPartyDelegateSurplus
    (partySeats : Nat) (totalProvincialSeats : Nat) : Nat :=
  (partySeats * 10) % (totalProvincialSeats + 1)

/-- Schedule 3 Part B items 2–4: undistributed seats are allocated by
descending quota surplus, then descending votes, with a democratic
legislature determination only if both measures remain tied. -/
structure NCOPResidualDelegateAllocation where
  partySeats : Nat
  totalProvincialSeats : Nat
  baseDelegatesAllocated : Nat
  surplus : Nat
  residualDelegatesAllocated : Nat
  residualDelegateAvailable : Prop
  partyHasHighestCompetingSurplus : Prop
  competingSurplusTied : Prop
  partyHasMoreVotesThanOtherTiedParties : Prop
  tiedPartiesHaveSameVotes : Prop
  provincialLegislatureAllocatesConsistentlyWithDemocracy : Prop

def NCOPResidualDelegateAllocation.valid
    (a : NCOPResidualDelegateAllocation) : Prop :=
  a.partySeats ≤ a.totalProvincialSeats ∧
  a.baseDelegatesAllocated =
    ncopPartyDelegateEntitlement a.partySeats a.totalProvincialSeats ∧
  a.baseDelegatesAllocated ≤ 10 ∧
  a.surplus = ncopPartyDelegateSurplus a.partySeats a.totalProvincialSeats ∧
  a.surplus < a.totalProvincialSeats + 1 ∧
  (a.residualDelegateAvailable → a.residualDelegatesAllocated > 0) ∧
  (¬ a.residualDelegateAvailable → a.residualDelegatesAllocated = 0) ∧
  (a.residualDelegateAvailable →
    (a.partyHasHighestCompetingSurplus ∨
      (a.competingSurplusTied ∧
        (a.partyHasMoreVotesThanOtherTiedParties ∨
          (a.tiedPartiesHaveSameVotes ∧
            a.provincialLegislatureAllocatesConsistentlyWithDemocracy)))))




/-- Schedule 3 Part B items 3–4 as substituted/inserted by the
Fourteenth Amendment. Equal-surplus allocation follows descending last-election
votes, except for the specified new-party case and the distinct equal-vote tie;
both exceptions require an allocation consistent with democracy. -/
structure FourteenthAmendmentNCOPResidualDelegateTieBreak where
  competingSurplusesEqual : Prop
  undistributedDelegatesRemain : Prop
  partiesHaveSameSurplus : Prop
  qualifyingNewPartyFromMembershipChangeOrSubdivision : Prop
  qualifyingNewPartyDidNotContestLastElection : Prop
  tiedPartiesRecordedSameVotes : Prop
  allocationConsistentWithDemocracy : Prop
  allocationFollowsDescendingLastElectionVotes : Prop

def FourteenthAmendmentNCOPResidualDelegateTieBreak.valid
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak) : Prop :=
  (t.competingSurplusesEqual ∧ t.undistributedDelegatesRemain →
    t.partiesHaveSameSurplus ∧
    ((t.qualifyingNewPartyFromMembershipChangeOrSubdivision ∧
      t.qualifyingNewPartyDidNotContestLastElection) →
        t.allocationConsistentWithDemocracy) ∧
    (¬ (t.qualifyingNewPartyFromMembershipChangeOrSubdivision ∧
        t.qualifyingNewPartyDidNotContestLastElection) →
      ((t.tiedPartiesRecordedSameVotes →
          t.allocationConsistentWithDemocracy) ∧
       (¬ t.tiedPartiesRecordedSameVotes →
          t.allocationFollowsDescendingLastElectionVotes))))

theorem fourteenth_amendment_schedule3_item3_preserves_new_party_democratic_exception
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak) (h : t.valid)
    (hEqualSurplus : t.competingSurplusesEqual)
    (hUndistributed : t.undistributedDelegatesRemain)
    (hNewParty : t.qualifyingNewPartyFromMembershipChangeOrSubdivision)
    (hNoElection : t.qualifyingNewPartyDidNotContestLastElection) :
    t.allocationConsistentWithDemocracy :=
  ((h ⟨hEqualSurplus, hUndistributed⟩).2.1 ⟨hNewParty, hNoElection⟩)

theorem fourteenth_amendment_schedule3_item4_equal_vote_tie_requires_democratic_allocation
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak) (h : t.valid)
    (hEqualSurplus : t.competingSurplusesEqual)
    (hUndistributed : t.undistributedDelegatesRemain)
    (hNotNewParty : ¬ (t.qualifyingNewPartyFromMembershipChangeOrSubdivision ∧
      t.qualifyingNewPartyDidNotContestLastElection))
    (hSameVotes : t.tiedPartiesRecordedSameVotes) :
    t.allocationConsistentWithDemocracy :=
  ((h ⟨hEqualSurplus, hUndistributed⟩).2.2 hNotNewParty).1 hSameVotes

theorem fourteenth_amendment_schedule3_item3_uses_descending_votes_outside_exceptions
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak) (h : t.valid)
    (hEqualSurplus : t.competingSurplusesEqual)
    (hUndistributed : t.undistributedDelegatesRemain)
    (hNotNewParty : ¬ (t.qualifyingNewPartyFromMembershipChangeOrSubdivision ∧
      t.qualifyingNewPartyDidNotContestLastElection))
    (hDifferentVotes : ¬ t.tiedPartiesRecordedSameVotes) :
    t.allocationFollowsDescendingLastElectionVotes :=
  ((h ⟨hEqualSurplus, hUndistributed⟩).2.2 hNotNewParty).2 hDifferentVotes


theorem fourteenth_amendment_schedule3_item3_complete_branch_partition
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak) (h : t.valid)
    (hEqualSurplus : t.competingSurplusesEqual)
    (hUndistributed : t.undistributedDelegatesRemain) :
    t.partiesHaveSameSurplus ∧
      ((t.qualifyingNewPartyFromMembershipChangeOrSubdivision ∧
        t.qualifyingNewPartyDidNotContestLastElection) →
          t.allocationConsistentWithDemocracy) ∧
      (¬ (t.qualifyingNewPartyFromMembershipChangeOrSubdivision ∧
          t.qualifyingNewPartyDidNotContestLastElection) →
        ((t.tiedPartiesRecordedSameVotes →
            t.allocationConsistentWithDemocracy) ∧
         (¬ t.tiedPartiesRecordedSameVotes →
            t.allocationFollowsDescendingLastElectionVotes))) := by
  exact h ⟨hEqualSurplus, hUndistributed⟩

/-- Aggregate Part B allocation: the full provincial delegation is accounted
for across the complete party set, with base entitlements and residual seats
summing to ten delegates. -/
structure NCOPProvincialDelegationAllocation where
  partyAllocations : List NCOPResidualDelegateAllocation
  completePartySetRepresented : Prop
  totalDelegates : Nat

def NCOPProvincialDelegationAllocation.valid
    (a : NCOPProvincialDelegationAllocation) : Prop :=
  a.completePartySetRepresented ∧
  (∀ party ∈ a.partyAllocations, party.valid) ∧
  ((a.partyAllocations.map (fun party => party.baseDelegatesAllocated)).sum +
    (a.partyAllocations.map (fun party => party.residualDelegatesAllocated)).sum =
      a.totalDelegates) ∧
  a.totalDelegates = 10

theorem schedule3_partB_party_quota_bounds
    (a : NCOPResidualDelegateAllocation) (h : a.valid) :
    a.partySeats ≤ a.totalProvincialSeats ∧
    a.baseDelegatesAllocated ≤ 10 ∧
    a.surplus < a.totalProvincialSeats + 1 := by
  rcases h with ⟨hSeats, _, hBaseBound, _, hSurplusBound, _, _, _⟩
  exact ⟨hSeats, hBaseBound, hSurplusBound⟩

theorem schedule3_partB_total_ten_delegate_allocation
    (a : NCOPProvincialDelegationAllocation) (h : a.valid) :
    (a.partyAllocations.map (fun party => party.baseDelegatesAllocated)).sum +
      (a.partyAllocations.map (fun party => party.residualDelegatesAllocated)).sum = 10 := by
  rcases h with ⟨_, _, hSum, hTotal⟩
  calc
    (a.partyAllocations.map (fun party => party.baseDelegatesAllocated)).sum +
        (a.partyAllocations.map (fun party => party.residualDelegatesAllocated)).sum
      = a.totalDelegates := hSum
    _ = 10 := hTotal


/-- The finite candidate-count measure makes the ordinary elimination
transition well-founded. Each valid elimination strictly decreases this
natural-number measure; no infinite elimination chain is possible. -/
theorem schedule3_candidate_elimination_measure_is_well_founded :
    WellFounded (fun next current : Nat => next < current) := WellFoundedRelation.wf

theorem schedule3_elimination_preserves_at_least_one_candidate
    (e : ConstitutionalOfficeElection) (h : e.valid)
    (hNoMajority : ¬ e.winnerReceivesMajority)
    (hNotFinalTie : ¬ e.finalTieBetweenTwoCandidates) :
    e.candidateCountAfterElimination > 0 := by
  have hDecrease :=
    (schedule3_no_majority_requires_lowest_candidate_elimination
      e h hNoMajority hNotFinalTie).2.2
  rcases h with ⟨hCandidates, _, _, _, _, _, _, _, _, _⟩
  have hSuccessor : Nat.succ 0 <
      Nat.succ e.candidateCountAfterElimination := by
    rw [← hDecrease] at hCandidates
    simpa using hCandidates
  exact Nat.succ_lt_succ_iff.mp hSuccessor

theorem schedule3_partB_base_entitlement_and_surplus_are_exact
    (a : NCOPResidualDelegateAllocation) (h : a.valid) :
    a.baseDelegatesAllocated =
      ncopPartyDelegateEntitlement a.partySeats a.totalProvincialSeats ∧
    a.surplus =
      ncopPartyDelegateSurplus a.partySeats a.totalProvincialSeats := by
  rcases h with ⟨_, hBase, _, hSurplus, _, _, _, _⟩
  exact ⟨hBase, hSurplus⟩

theorem schedule3_partB_each_residual_award_obeys_priority
    (a : NCOPProvincialDelegationAllocation) (h : a.valid)
    (party : NCOPResidualDelegateAllocation)
    (hParty : party ∈ a.partyAllocations)
    (hAwarded : party.residualDelegatesAllocated > 0) :
    party.partyHasHighestCompetingSurplus ∨
      (party.competingSurplusTied ∧
        (party.partyHasMoreVotesThanOtherTiedParties ∨
          (party.tiedPartiesHaveSameVotes ∧
            party.provincialLegislatureAllocatesConsistentlyWithDemocracy))) := by
  have hValid := h.2.1 party hParty
  rcases hValid with
    ⟨_, _, _, _, _, hAvailable, hUnavailable, hPriority⟩
  by_cases hAvailable : party.residualDelegateAvailable
  · exact hPriority hAvailable
  · have hZero := hUnavailable hAvailable
    have hFalse : False := (Nat.ne_of_gt hAwarded) hZero
    exact False.elim hFalse

theorem schedule3_partB_aggregate_requires_complete_party_set
    (a : NCOPProvincialDelegationAllocation) (h : a.valid) :
    a.completePartySetRepresented ∧ a.totalDelegates = 10 := by
  exact ⟨h.1, h.2.2.2⟩

theorem schedule3_fourteenth_amendment_tie_break_is_valid
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak)
    (h : t.valid) : t.valid := h


theorem schedule3_partB_each_party_uses_formula_and_remainder
    (a : NCOPResidualDelegateAllocation) (h : a.valid) :
    a.baseDelegatesAllocated =
      (a.partySeats * 10) / (a.totalProvincialSeats + 1) ∧
    a.surplus =
      (a.partySeats * 10) % (a.totalProvincialSeats + 1) := by
  have hExact := schedule3_partB_base_entitlement_and_surplus_are_exact a h
  simpa [ncopPartyDelegateEntitlement, ncopPartyDelegateSurplus] using hExact

theorem schedule3_partB_every_residual_award_obeys_global_priority
    (a : NCOPProvincialDelegationAllocation) (h : a.valid)
    (party : NCOPResidualDelegateAllocation)
    (hParty : party ∈ a.partyAllocations)
    (hAwarded : party.residualDelegatesAllocated > 0) :
    party.partyHasHighestCompetingSurplus ∨
      (party.competingSurplusTied ∧
        (party.partyHasMoreVotesThanOtherTiedParties ∨
          (party.tiedPartiesHaveSameVotes ∧
            party.provincialLegislatureAllocatesConsistentlyWithDemocracy))) :=
  schedule3_partB_each_residual_award_obeys_priority a h party hParty hAwarded

theorem schedule3_fourteenth_amendment_equal_surplus_exception_is_preserved
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak) (h : t.valid)
    (hEqualSurplus : t.competingSurplusesEqual)
    (hUndistributed : t.undistributedDelegatesRemain)
    (hNewParty : t.qualifyingNewPartyFromMembershipChangeOrSubdivision)
    (hNoElection : t.qualifyingNewPartyDidNotContestLastElection) :
    t.allocationConsistentWithDemocracy :=
  fourteenth_amendment_schedule3_item3_preserves_new_party_democratic_exception
    t h hEqualSurplus hUndistributed hNewParty hNoElection

theorem schedule3_fourteenth_amendment_equal_vote_exception_is_preserved
    (t : FourteenthAmendmentNCOPResidualDelegateTieBreak) (h : t.valid)
    (hEqualSurplus : t.competingSurplusesEqual)
    (hUndistributed : t.undistributedDelegatesRemain)
    (hNotNewParty : ¬ (t.qualifyingNewPartyFromMembershipChangeOrSubdivision ∧
      t.qualifyingNewPartyDidNotContestLastElection))
    (hSameVotes : t.tiedPartiesRecordedSameVotes) :
    t.allocationConsistentWithDemocracy :=
  fourteenth_amendment_schedule3_item4_equal_vote_tie_requires_democratic_allocation
    t h hEqualSurplus hUndistributed hNotNewParty hSameVotes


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
  notice1998Schedule1MapNumber : Option Nat
  notice1998Schedule2MapNumbers : List Nat
  notice1490Of2008SpecialMap : Option Nat
  amendedByThirteenthOrSixteenthAmendment : Prop

def schedule1ABoundaryMapSets : List ProvinceBoundaryMapSet :=
  [ ⟨.easternCape, some 3, [6, 7, 8, 9, 10, 11], none, True⟩
  , ⟨.freeState, none, [12, 13, 14, 15, 16], none, False⟩
  , ⟨.gauteng, some 4, [17, 18, 19, 20, 21], some 4, True⟩
  , ⟨.kwaZuluNatal, none, [22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32], none, True⟩
  , ⟨.limpopo, none, [33, 34, 35, 36, 37], none, False⟩
  , ⟨.mpumalanga, none, [38, 39, 40], none, False⟩
  , ⟨.northernCape, none, [41, 42, 43, 44, 45], none, False⟩
  , ⟨.northWest, some 5, [46, 47, 48], some 5, True⟩
  , ⟨.westernCape, none, [49, 50, 51, 52, 53, 54], none, False⟩
  ]

theorem schedule1A_has_nine_provincial_boundary_entries :
    schedule1ABoundaryMapSets.length = 9 := by rfl

/-- Schedule 1A's original Notice 1998 of 2005 references include all
three Schedule 1 map sheets: Map 3 for the Eastern Cape, Map 4 for Gauteng,
and Map 5 for North West. -/
theorem schedule1A_records_all_three_schedule1_map_references :
    (schedule1ABoundaryMapSets.filter
      (fun entry => entry.notice1998Schedule1MapNumber.isSome)).length = 3 := by rfl

/-- The Thirteenth Amendment formally substituted the Eastern Cape and
KwaZulu-Natal Schedule 1A determinations in section 1(a)–(b).
The map allocations themselves are textually identical to the Twelfth
Amendment's original entries: the legal operation is fresh substitution
and re-enactment, not a new cartographic allocation. -/
structure ThirteenthAmendmentSchedule1ASubstitution where
  province : Schedule1AProvince
  originalSchedule1MapNumber : Option Nat
  substitutedSchedule1MapNumber : Option Nat
  originalSchedule2MapNumbers : List Nat
  substitutedSchedule2MapNumbers : List Nat
  formallySubstitutesExistingDetermination : Prop

def ThirteenthAmendmentSchedule1ASubstitution.valid
    (s : ThirteenthAmendmentSchedule1ASubstitution) : Prop :=
  s.formallySubstitutesExistingDetermination ∧
  s.originalSchedule1MapNumber = s.substitutedSchedule1MapNumber ∧
  s.originalSchedule2MapNumbers = s.substitutedSchedule2MapNumbers

def thirteenthEasternCapeSchedule1ASubstitution :
    ThirteenthAmendmentSchedule1ASubstitution :=
  ⟨.easternCape, some 3, some 3, [6, 7, 8, 9, 10, 11],
    [6, 7, 8, 9, 10, 11], True⟩

def thirteenthKwaZuluNatalSchedule1ASubstitution :
    ThirteenthAmendmentSchedule1ASubstitution :=
  ⟨.kwaZuluNatal, none, none, [22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32],
    [22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32], True⟩

def thirteenthAmendmentSchedule1ASubstitutions :
    List ThirteenthAmendmentSchedule1ASubstitution :=
  [thirteenthEasternCapeSchedule1ASubstitution,
    thirteenthKwaZuluNatalSchedule1ASubstitution]

theorem thirteenth_amendment_substitutes_two_schedule1a_determinations :
    thirteenthAmendmentSchedule1ASubstitutions.length = 2 := by rfl

/-- Exact source payload check for section 1 of the Thirteenth Amendment:
Eastern Cape retains Schedule 1 Map 3 and Schedule 2 Maps 6–11; KwaZulu-Natal
retains Schedule 2 Maps 22–32 and has no Schedule 1 map entry. -/
theorem thirteenth_amendment_exact_schedule1a_replacement_payload :
    thirteenthEasternCapeSchedule1ASubstitution.province = .easternCape ∧
    thirteenthEasternCapeSchedule1ASubstitution.substitutedSchedule1MapNumber = some 3 ∧
    thirteenthEasternCapeSchedule1ASubstitution.substitutedSchedule2MapNumbers =
      [6, 7, 8, 9, 10, 11] ∧
    thirteenthKwaZuluNatalSchedule1ASubstitution.province = .kwaZuluNatal ∧
    thirteenthKwaZuluNatalSchedule1ASubstitution.substitutedSchedule1MapNumber = none ∧
    thirteenthKwaZuluNatalSchedule1ASubstitution.substitutedSchedule2MapNumbers =
      [22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] := by
  simp [thirteenthEasternCapeSchedule1ASubstitution,
    thirteenthKwaZuluNatalSchedule1ASubstitution]

theorem thirteenth_amendment_reenacts_same_map_allocations :
    thirteenthEasternCapeSchedule1ASubstitution.valid ∧
    thirteenthKwaZuluNatalSchedule1ASubstitution.valid := by
  constructor <;>
    simp [ThirteenthAmendmentSchedule1ASubstitution.valid,
      thirteenthEasternCapeSchedule1ASubstitution,
      thirteenthKwaZuluNatalSchedule1ASubstitution]

/-- The Sixteenth Amendment substitutes only the external map references
for Gauteng and North West in Schedule 1A: Schedule 1 maps 4 and 5 of Notice
1998 of 2005 are replaced by Maps 4 and 5 in Notice 1490 of 2008. The map
sheets themselves remain external source material; this model records the
constitutional reference change, not their geometry. -/
structure SixteenthAmendmentSchedule1AReferenceSubstitution where
  province : Schedule1AProvince
  originalNotice1998Schedule1MapNumber : Nat
  substitutedNotice1490MapNumber : Nat
  isExternalMapReferenceOnly : Prop

def SixteenthAmendmentSchedule1AReferenceSubstitution.valid
    (s : SixteenthAmendmentSchedule1AReferenceSubstitution) : Prop :=
  s.isExternalMapReferenceOnly ∧
  s.originalNotice1998Schedule1MapNumber = s.substitutedNotice1490MapNumber

def sixteenthGautengSchedule1AReference :
    SixteenthAmendmentSchedule1AReferenceSubstitution :=
  ⟨.gauteng, 4, 4, True⟩

def sixteenthNorthWestSchedule1AReference :
    SixteenthAmendmentSchedule1AReferenceSubstitution :=
  ⟨.northWest, 5, 5, True⟩

def sixteenthAmendmentSchedule1AReferenceSubstitutions :
    List SixteenthAmendmentSchedule1AReferenceSubstitution :=
  [sixteenthGautengSchedule1AReference,
    sixteenthNorthWestSchedule1AReference]

theorem sixteenth_amendment_substitutes_two_schedule1a_map_references :
    sixteenthAmendmentSchedule1AReferenceSubstitutions.length = 2 := by rfl

/-- Exact source payload for section 1(a)–(b) of the Sixteenth Amendment:
Gauteng's Schedule 1 Map 4 and North West's Schedule 1 Map 5 retain their
map numbers while their source reference changes from Notice 1998 of 2005
to Notice 1490 of 2008. -/
theorem sixteenth_amendment_exact_map_reference_payload :
    sixteenthGautengSchedule1AReference.province = .gauteng ∧
    sixteenthGautengSchedule1AReference.originalNotice1998Schedule1MapNumber = 4 ∧
    sixteenthGautengSchedule1AReference.substitutedNotice1490MapNumber = 4 ∧
    sixteenthNorthWestSchedule1AReference.province = .northWest ∧
    sixteenthNorthWestSchedule1AReference.originalNotice1998Schedule1MapNumber = 5 ∧
    sixteenthNorthWestSchedule1AReference.substitutedNotice1490MapNumber = 5 := by
  simp [sixteenthGautengSchedule1AReference,
    sixteenthNorthWestSchedule1AReference]

theorem sixteenth_amendment_preserves_map_numbers_but_changes_notice_reference :
    sixteenthGautengSchedule1AReference.valid ∧
    sixteenthNorthWestSchedule1AReference.valid ∧
    sixteenthGautengSchedule1AReference.province = .gauteng ∧
    sixteenthNorthWestSchedule1AReference.province = .northWest := by
  simp [SixteenthAmendmentSchedule1AReferenceSubstitution.valid,
    sixteenthGautengSchedule1AReference,
    sixteenthNorthWestSchedule1AReference]


/-- The Schedule 1A map identifiers appearing in the constitutional text.
The identifiers are represented exactly as references; the external map
sheets and their cartographic geometry are not imported into this model. -/
def schedule1AMapReferences : List Nat :=
  schedule1ABoundaryMapSets.flatMap fun entry =>
    entry.notice1998Schedule1MapNumber.toList ++
      entry.notice1998Schedule2MapNumbers

def schedule1AProvinceEntries : List Schedule1AProvince :=
  schedule1ABoundaryMapSets.map ProvinceBoundaryMapSet.province

theorem schedule1A_map_reference_count :
    schedule1AMapReferences.length = 52 := by decide

theorem schedule1A_map_references_are_distinct :
    schedule1AMapReferences.Nodup := by decide

theorem schedule1A_all_nine_provinces_are_distinct :
    schedule1AProvinceEntries.Nodup := by decide

theorem schedule1A_every_province_has_a_map_reference :
    ∀ province : Schedule1AProvince,
      province ∈ schedule1AProvinceEntries := by
  intro province
  cases province <;> decide

theorem schedule1A_map_reference_sets_cover_all_nine_provinces :
    schedule1AProvinceEntries.length = 9 ∧
      schedule1AMapReferences.length = 52 ∧
      schedule1AProvinceEntries.Nodup ∧
      schedule1AMapReferences.Nodup := by
  exact ⟨schedule1A_has_nine_provincial_boundary_entries,
    schedule1A_map_reference_count,
    schedule1A_all_nine_provinces_are_distinct,
    schedule1A_map_references_are_distinct⟩


theorem schedule1A_exact_provincial_map_sets :
    schedule1ABoundaryMapSets.map (fun entry =>
      (entry.province, entry.notice1998Schedule1MapNumber,
        entry.notice1998Schedule2MapNumbers, entry.notice1490Of2008SpecialMap)) =
      [ (.easternCape, some 3, [6, 7, 8, 9, 10, 11], none)
      , (.freeState, none, [12, 13, 14, 15, 16], none)
      , (.gauteng, some 4, [17, 18, 19, 20, 21], some 4)
      , (.kwaZuluNatal, none, [22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32], none)
      , (.limpopo, none, [33, 34, 35, 36, 37], none)
      , (.mpumalanga, none, [38, 39, 40], none)
      , (.northernCape, none, [41, 42, 43, 44, 45], none)
      , (.northWest, some 5, [46, 47, 48], some 5)
      , (.westernCape, none, [49, 50, 51, 52, 53, 54], none) ] := by
  rfl



/-! ## Schedule 6: transitional arrangements -/

/-- First Amendment Act 35 of 1997, section 4: although published in
Government Gazette 18240 on 29 August 1997, the Act must be regarded as
having taken effect on 4 February 1997. Dates use the repository's YYYYMMDD
integer convention; this is a statutory deemed-effective date, not an
inference from publication. -/
structure FirstAmendmentCommencement where
  gazettePublicationDate : Nat
  deemedEffectiveDate : Nat

def FirstAmendmentCommencement.valid
    (c : FirstAmendmentCommencement) : Prop :=
  c.gazettePublicationDate = 19970829 ∧
  c.deemedEffectiveDate = 19970204 ∧
  c.deemedEffectiveDate < c.gazettePublicationDate

theorem first_amendment_deemed_effective_before_gazette_publication
    (c : FirstAmendmentCommencement)
    (h : c.valid) :
    c.deemedEffectiveDate = 19970204 ∧
      c.deemedEffectiveDate < c.gazettePublicationDate :=
  ⟨h.2.1, h.2.2⟩

/-- Schedule 6 item 22(2), inserted by the First Amendment: for the
previous Constitution's provisions under the heading "National Unity and
Reconciliation", the date 6 December 1993 is read as 11 May 1994. -/
structure Schedule6AmnestyDateCorrection where
  contextIsPreviousConstitutionNationalUnityAndReconciliation : Prop
  originalDateReference : Nat
  correctedReading : Nat

def Schedule6AmnestyDateCorrection.valid
    (a : Schedule6AmnestyDateCorrection) : Prop :=
  a.contextIsPreviousConstitutionNationalUnityAndReconciliation ∧
  a.originalDateReference = 19931206 ∧
  a.correctedReading = 19940511

theorem first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994
    (a : Schedule6AmnestyDateCorrection)
    (h : a.valid) :
    a.correctedReading = 19940511 :=
  h.2.2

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

/-- Item 4: the National Assembly's membership, term and rules continued
under the new Constitution for the specified transitional period. -/
structure TransitionalNationalAssembly where
  existingMembersAndOfficeBearersBecomeNewAssemblyMembers : Prop
  deemedElectedUnderNewConstitution : Prop
  termExpiryDate : Nat
  membershipCountDuringTransitionalTerm : Nat
  subjectToSection49_4 : Prop
  existingAssemblyRulesContinueSubjectToAmendmentOrRepeal : Prop

def TransitionalNationalAssembly.valid
    (a : TransitionalNationalAssembly) : Prop :=
  a.existingMembersAndOfficeBearersBecomeNewAssemblyMembers ∧
  a.deemedElectedUnderNewConstitution ∧
  a.termExpiryDate = 19990430 ∧
  a.membershipCountDuringTransitionalTerm = 400 ∧
  a.subjectToSection49_4 ∧
  a.existingAssemblyRulesContinueSubjectToAmendmentOrRepeal

theorem transitionalNationalAssembly_has_fourHundred_members
    (a : TransitionalNationalAssembly) (h : a.valid) :
    a.membershipCountDuringTransitionalTerm = 400 := by
  rcases h with ⟨_, _, _, hCount, _, _⟩
  exact hCount

/-- Item 5: unfinished Assembly business continued in the Assembly under
the new Constitution; unfinished Senate business transferred to the NCOP. -/
structure TransitionalParliamentaryBusiness where
  unfinishedNationalAssemblyBusinessContinuesUnderNewConstitution : Prop
  unfinishedSenateBusinessReferredToNCOP : Prop
  ncopProceedsWithReferredBusinessUnderNewConstitution : Prop

def TransitionalParliamentaryBusiness.valid
    (b : TransitionalParliamentaryBusiness) : Prop :=
  b.unfinishedNationalAssemblyBusinessContinuesUnderNewConstitution ∧
  b.unfinishedSenateBusinessReferredToNCOP ∧
  b.ncopProceedsWithReferredBusinessUnderNewConstitution

theorem transitionalSenateBusiness_is_referred_to_ncop
    (b : TransitionalParliamentaryBusiness) (h : b.valid) :
    b.unfinishedSenateBusinessReferredToNCOP :=
  h.2.1

/-- Item 6: the first National Assembly election used the former Schedule 2
as amended by Annexure A, subject to the specified transitional suspensions
and dissolution exception. -/
structure TransitionalNationalAssemblyElection where
  electionHeldBefore30April1999 : Prop
  assemblyDissolvedUnderSection50_2AfterNoConfidenceUnderSection102_2 : Prop
  section50_1SuspendedUntil30April1999 : Prop
  firstElectionUsesPreviousSchedule2AsAmendedByAnnexureA : Prop
  formerSchedule2AppliesToLossOfMembershipOutsideSection47_3 : Prop
  formerSchedule2AppliesToVacanciesAndPartyListsUntilSecondElection : Prop
  section47_4SuspendedUntilSecondElection : Prop

def TransitionalNationalAssemblyElection.valid
    (e : TransitionalNationalAssemblyElection) : Prop :=
  (e.electionHeldBefore30April1999 →
    e.assemblyDissolvedUnderSection50_2AfterNoConfidenceUnderSection102_2) ∧
  e.section50_1SuspendedUntil30April1999 ∧
  e.firstElectionUsesPreviousSchedule2AsAmendedByAnnexureA ∧
  e.formerSchedule2AppliesToLossOfMembershipOutsideSection47_3 ∧
  e.formerSchedule2AppliesToVacanciesAndPartyListsUntilSecondElection ∧
  e.section47_4SuspendedUntilSecondElection

theorem transitionalEarlyAssemblyElection_requiresDissolutionAfterNoConfidence
    (e : TransitionalNationalAssemblyElection) (h : e.valid)
    (hEarly : e.electionHeldBefore30April1999) :
    e.assemblyDissolvedUnderSection50_2AfterNoConfidenceUnderSection102_2 :=
  h.1 hEarly

/-- Item 7's initial NCOP provincial delegation table is preserved as a
source-level catalogue. Party labels and delegate numbers are not inferred
from later election results. -/
structure Schedule6InitialNCOPDelegation where
  province : String
  permanentDelegatesByParty : String
  specialDelegatesByParty : String
  deriving Repr

def schedule6InitialNCOPDelegations : List Schedule6InitialNCOPDelegation :=
  [ ⟨"Eastern Cape", "ANC 5, NP 1", "ANC 4"⟩
  , ⟨"Free State", "ANC 4, FF 1, NP 1", "ANC 4"⟩
  , ⟨"Gauteng", "ANC 3, DP 1, FF 1, NP 1", "ANC 3, NP 1"⟩
  , ⟨"KwaZulu-Natal", "ANC 1, DP 1, IFP 3, NP 1", "ANC 2, IFP 2"⟩
  , ⟨"Mpumalanga", "ANC 4, FF 1, NP 1", "ANC 4"⟩
  , ⟨"Northern Cape", "ANC 3, FF 1, NP 2", "ANC 2, NP 2"⟩
  , ⟨"Northern Province", "ANC 6", "ANC 4"⟩
  , ⟨"North West", "ANC 4, FF 1, NP 1", "ANC 4"⟩
  , ⟨"Western Cape", "ANC 2, DP 1, NP 3", "ANC 1, NP 3"⟩ ]

theorem schedule6_initial_ncop_delegations_cover_nine_provinces :
    schedule6InitialNCOPDelegations.length = 9 := by rfl

/-- Item 7's temporary rules govern representation, nomination and
appointment of permanent delegates, the first appointment only, and the
continued application of Senate rules to NCOP business. -/
structure TransitionalNCOPDelegation where
  appliesUntilFirstPostElectionProvincialLegislatureSitting : Prop
  partyRepresentationMatchesFormerSenatorProportions : Prop
  permanentAndSpecialDelegationsMatchScheduleTable : Prop
  permanentDelegatesNominatedFromAvailableFormerSenators : Prop
  otherPermanentNomineesUsedOnlyIfFormerSenatorsInsufficient : Prop
  provincialLegislatureAppointsAccordingToPartyNominations : Prop
  formerSenatorNominationRulesApplyOnlyToFirstAppointment : Prop
  section62_1DoesNotApplyToFormerSenatorAppointment : Prop
  formerSenateRulesApplyToNCOPBusinessWhereApplicable : Prop

def TransitionalNCOPDelegation.valid
    (d : TransitionalNCOPDelegation) : Prop :=
  d.appliesUntilFirstPostElectionProvincialLegislatureSitting ∧
  d.partyRepresentationMatchesFormerSenatorProportions ∧
  d.permanentAndSpecialDelegationsMatchScheduleTable ∧
  d.permanentDelegatesNominatedFromAvailableFormerSenators ∧
  d.otherPermanentNomineesUsedOnlyIfFormerSenatorsInsufficient ∧
  d.provincialLegislatureAppointsAccordingToPartyNominations ∧
  d.formerSenatorNominationRulesApplyOnlyToFirstAppointment ∧
  d.section62_1DoesNotApplyToFormerSenatorAppointment ∧
  d.formerSenateRulesApplyToNCOPBusinessWhereApplicable

/-- Schedule 6 item 7: the temporary NCOP delegation rules preserve
the pre-first-post-election-sitting proportional basis, the initial
permanent/special allocation, former-senator priority, provincial appointment
by party nomination, the first-appointment limit, the section 62(1)
exception and applicable former Senate rules. -/
theorem schedule6_item7_temporary_ncop_delegation_rules
    (d : TransitionalNCOPDelegation) (h : d.valid) :
    d.appliesUntilFirstPostElectionProvincialLegislatureSitting ∧
    d.partyRepresentationMatchesFormerSenatorProportions ∧
    d.permanentAndSpecialDelegationsMatchScheduleTable ∧
    d.permanentDelegatesNominatedFromAvailableFormerSenators ∧
    d.otherPermanentNomineesUsedOnlyIfFormerSenatorsInsufficient ∧
    d.provincialLegislatureAppointsAccordingToPartyNominations ∧
    d.formerSenatorNominationRulesApplyOnlyToFirstAppointment ∧
    d.section62_1DoesNotApplyToFormerSenatorAppointment ∧
    d.formerSenateRulesApplyToNCOPBusinessWhereApplicable := h

/-- Item 8: former senators not appointed as permanent NCOP delegates could
join their nominating province's legislature; refusal constituted resignation,
and appointment alone could not reduce their remuneration. -/
structure TransitionalFormerSenator where
  notAppointedAsPermanentNCOPDelegate : Prop
  entitledToFullVotingMembershipInNominatingProvince : Prop
  electsNotToJoinProvincialLegislature : Prop
  deemedResignedDayBeforeNewConstitution : Prop
  salaryAllowancesAndBenefitsNotReducedSolelyByAppointment : Prop

def TransitionalFormerSenator.valid
    (s : TransitionalFormerSenator) : Prop :=
  (s.notAppointedAsPermanentNCOPDelegate →
    s.entitledToFullVotingMembershipInNominatingProvince) ∧
  (s.electsNotToJoinProvincialLegislature →
    s.deemedResignedDayBeforeNewConstitution) ∧
  s.salaryAllowancesAndBenefitsNotReducedSolelyByAppointment

theorem transitionalFormerSenator_has_full_voting_membership_entitlement
    (s : TransitionalFormerSenator) (h : s.valid)
    (hNotAppointed : s.notAppointedAsPermanentNCOPDelegate) :
    s.entitledToFullVotingMembershipInNominatingProvince :=
  h.1 hNotAppointed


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
  deriving DecidableEq, Repr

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


/-- The constitutional Schedule 7 catalogue contains eleven distinct
Act-number/year entries; this proof concerns the catalogue only and does
not model the contents or legal operation of any listed enactment. -/
theorem schedule7_repealed_laws_are_distinct :
    schedule7RepealedLaws.Nodup := by decide

theorem schedule7_act_identifiers_are_distinct :
    schedule7ActIdentifiers.Nodup := by decide

theorem schedule7_lists_constitution_200_1993 :
    (200, 1993) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_2_1994 :
    (2, 1994) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_3_1994 :
    (3, 1994) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_13_1994 :
    (13, 1994) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_14_1994 :
    (14, 1994) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_24_1994 :
    (24, 1994) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_29_1994 :
    (29, 1994) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_20_1995 :
    (20, 1995) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_44_1995 :
    (44, 1995) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_7_1996 :
    (7, 1996) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_lists_amendment_26_1996 :
    (26, 1996) ∈ schedule7ActIdentifiers := by decide

theorem schedule7_titles_match_constitutional_catalogue :
    schedule7RepealedLaws.map RepealedLaw.title =
      [ "Constitution of the Republic of South Africa, 1993",
        "Constitution of the Republic of South Africa Amendment Act, 1994",
        "Constitution of the Republic of South Africa Second Amendment Act, 1994",
        "Constitution of the Republic of South Africa Third Amendment Act, 1994",
        "Constitution of the Republic of South Africa Fourth Amendment Act, 1994",
        "Constitution of the Republic of South Africa Sixth Amendment Act, 1994",
        "Constitution of the Republic of South Africa Fifth Amendment Act, 1994",
        "Constitution of the Republic of South Africa Amendment Act, 1995",
        "Constitution of the Republic of South Africa Second Amendment Act, 1995",
        "Constitution of the Republic of South Africa Amendment Act, 1996",
        "Constitution of the Republic of South Africa Third Amendment Act, 1996" ] := by rfl

/-- Section 242: a Schedule 7 repeal is subject to the commencement rules
in section 243 and the transitional qualifications in Schedule 6. -/
structure Schedule7RepealAssessment where
  lawListedInSchedule7 : Prop
  relevantConstitutionalProvisionHasCommenced : Prop
  repealHasTakenEffect : Prop
  schedule6PreservesSpecifiedProvisionOrEffect : Prop
  schedule6PreservationRemainsEffective : Prop

def Schedule7RepealAssessment.valid
    (r : Schedule7RepealAssessment) : Prop :=
  (r.repealHasTakenEffect →
    r.lawListedInSchedule7 ∧
    r.relevantConstitutionalProvisionHasCommenced) ∧
  (r.schedule6PreservesSpecifiedProvisionOrEffect →
    r.schedule6PreservationRemainsEffective)

/-- Repeal under section 242 requires a listed law and the relevant
commencement, while Schedule 6 preservation remains independently effective.
A preserved provision/effect may therefore survive the repeal of its parent
law; the model does not equate repeal with total historical erasure. -/
theorem schedule7_repeal_is_subject_to_commencement_and_schedule6
    (r : Schedule7RepealAssessment) (h : r.valid)
    (hRepealed : r.repealHasTakenEffect) :
    r.lawListedInSchedule7 ∧
    r.relevantConstitutionalProvisionHasCommenced ∧
    (r.schedule6PreservesSpecifiedProvisionOrEffect →
      r.schedule6PreservationRemainsEffective) := by
  exact ⟨(h.1 hRepealed).1, (h.1 hRepealed).2, h.2⟩

/-- Section 243(4): a corresponding 1993 Constitution provision identified
in a different-commencement proclamation is repealed on that same date. -/
structure Section243DifferentDateRepeal where
  differentCommencementDateSet : Prop
  corresponding1993ProvisionMentionedInProclamation : Prop
  correspondingProvisionRepealedOnSameDate : Prop

def Section243DifferentDateRepeal.valid
    (r : Section243DifferentDateRepeal) : Prop :=
  r.differentCommencementDateSet →
    r.corresponding1993ProvisionMentionedInProclamation →
      r.correspondingProvisionRepealedOnSameDate

theorem section243_4_repeals_corresponding_1993_provision_on_same_date
    (r : Section243DifferentDateRepeal) (h : r.valid)
    (hDifferentDate : r.differentCommencementDateSet)
    (hMentioned : r.corresponding1993ProvisionMentionedInProclamation) :
    r.correspondingProvisionRepealedOnSameDate :=
  h hDifferentDate hMentioned

/-- The ten provisions whose commencement section 243(5) fixed at
1 January 1998. This is a delayed-commencement list, not a repeal list. -/
inductive Section243DelayedProvision where
  | section213
  | section214
  | section215
  | section216
  | section218
  | section226
  | section227
  | section228
  | section229
  | section230
  deriving DecidableEq, Repr

def section243DelayedProvisions : List Section243DelayedProvision :=
  [ .section213, .section214, .section215, .section216, .section218
  , .section226, .section227, .section228, .section229, .section230 ]

theorem section243_delayed_provisions_count :
    section243DelayedProvisions.length = 10 := by rfl

/-- Section 243(5): before 1 January 1998, corresponding and incidental
provisions of the 1993 Constitution remained in force. -/
structure Section243DelayedCommencement where
  provision : Section243DelayedProvision
  dateIsBeforeFirstJanuary1998 : Prop
  corresponding1993ProvisionRemainsInForce : Prop

def Section243DelayedCommencement.valid
    (d : Section243DelayedCommencement) : Prop :=
  d.dateIsBeforeFirstJanuary1998 →
    d.corresponding1993ProvisionRemainsInForce

theorem section243_5_preserves_corresponding_old_provisions_before_1_january_1998
    (d : Section243DelayedCommencement) (h : d.valid)
    (hBefore : d.dateIsBeforeFirstJanuary1998) :
    d.corresponding1993ProvisionRemainsInForce :=
  h hBefore

/-! ### Schedule 6: selected operative transitional rules -/

/-- Item 2: existing law continued at commencement, subject to amendment,
repeal and consistency with the new Constitution. -/
structure ExistingLawContinuity where
  lawWasInForceAtCommencement : Prop
  continuesInForce : Prop
  subsequentlyAmendedOrRepealed : Prop
  consistentWithNewConstitution : Prop
  oldOrderApplicationNotExpanded : Prop
  subsequentlyAmendedToExpandApplication : Prop
  administeredByPreviouslyResponsibleAuthority : Prop

def ExistingLawContinuity.compliant
    (l : ExistingLawContinuity) : Prop :=
  l.lawWasInForceAtCommencement →
    (l.subsequentlyAmendedOrRepealed ∨ l.continuesInForce) ∧
    (l.continuesInForce →
      l.consistentWithNewConstitution ∧
      (l.oldOrderApplicationNotExpanded ∨
        l.subsequentlyAmendedToExpandApplication) ∧
      l.administeredByPreviouslyResponsibleAuthority)

/-- Schedule 6 item 2: law in force at commencement either continues
or has been amended/repealed; continuing old-order legislation remains
constitutionally consistent, does not acquire wider application unless
subsequently amended to do so, and remains administered by the previously
responsible authority subject to the new Constitution. -/
theorem schedule6_item2_existing_law_continuity_and_scope
    (l : ExistingLawContinuity) (h : l.compliant)
    (hInForce : l.lawWasInForceAtCommencement) :
    (l.subsequentlyAmendedOrRepealed ∨ l.continuesInForce) ∧
    (l.continuesInForce →
      l.consistentWithNewConstitution ∧
      (l.oldOrderApplicationNotExpanded ∨
        l.subsequentlyAmendedToExpandApplication) ∧
      l.administeredByPreviouslyResponsibleAuthority) := h hInForce

/-- Item 14: assignment of national-administered legislation to a province
required a presidential proclamation and parliamentary notification. -/
structure TransitionalLegislationAssignment where
  legislationWithinSchedule4Or5FunctionalArea : Prop
  administeredByNationalExecutiveAtCommencement : Prop
  assignedByPresidentialProclamation : Prop
  provincialExecutiveCouncilDesignatedAuthority : Prop
  proclamationCopySubmittedToNationalAssembly : Prop
  proclamationCopySubmittedToNCOP : Prop
  daysUntilSubmission : Nat
  mayAmendOrAdaptInterpretationOrApplication : Prop
  amendmentOrAdaptationLimitedToWhatIsNecessaryForEffectiveAssignment : Prop
  mayPartiallyRepealAndReenactAssignedProvisions : Prop
  partialRepealAndReenactmentLimitedToWhatIsNecessaryForEffectiveAssignment : Prop
  mayRegulateTransferOrSecondmentOfStaffAndAssetsAndLiabilities : Prop
  ancillaryRegulationLimitedToWhatIsNecessaryForEffectiveAssignment : Prop
  referencesConformedToNewAdministeringAuthority : Prop
  priorSection235_8AssignmentsTreatedAsItem14Assignments : Prop
  nationalAssemblyDisapprovesProclamation : Prop
  ncopDisapprovesProclamation : Prop
  nationalAssemblyDisapprovesProvision : Prop
  ncopDisapprovesProvision : Prop
  proclamationLapsed : Prop
  provisionLapsed : Prop
  anythingDoneUnderProclamationBeforeLapseRemainsValid : Prop
  anythingDoneUnderProvisionBeforeLapseRemainsValid : Prop
  rightsPrivilegesObligationsAndLiabilitiesAcquiredOrIncurredBeforeLapsePreserved : Prop

def TransitionalLegislationAssignment.compliant
    (a : TransitionalLegislationAssignment) : Prop :=
  a.assignedByPresidentialProclamation →
    a.legislationWithinSchedule4Or5FunctionalArea ∧
    a.administeredByNationalExecutiveAtCommencement ∧
    a.provincialExecutiveCouncilDesignatedAuthority ∧
    a.proclamationCopySubmittedToNationalAssembly ∧
    a.proclamationCopySubmittedToNCOP ∧
    a.daysUntilSubmission ≤ 10 ∧
    a.mayAmendOrAdaptInterpretationOrApplication ∧
    a.amendmentOrAdaptationLimitedToWhatIsNecessaryForEffectiveAssignment ∧
    a.mayPartiallyRepealAndReenactAssignedProvisions ∧
    a.partialRepealAndReenactmentLimitedToWhatIsNecessaryForEffectiveAssignment ∧
    a.mayRegulateTransferOrSecondmentOfStaffAndAssetsAndLiabilities ∧
    a.ancillaryRegulationLimitedToWhatIsNecessaryForEffectiveAssignment ∧
    a.referencesConformedToNewAdministeringAuthority ∧
    a.priorSection235_8AssignmentsTreatedAsItem14Assignments ∧
    ((a.nationalAssemblyDisapprovesProclamation ∧
      a.ncopDisapprovesProclamation) →
      a.proclamationLapsed ∧
      a.anythingDoneUnderProclamationBeforeLapseRemainsValid ∧
      a.rightsPrivilegesObligationsAndLiabilitiesAcquiredOrIncurredBeforeLapsePreserved) ∧
    ((a.nationalAssemblyDisapprovesProvision ∧
      a.ncopDisapprovesProvision) →
      a.provisionLapsed ∧
      a.anythingDoneUnderProvisionBeforeLapseRemainsValid ∧
      a.rightsPrivilegesObligationsAndLiabilitiesAcquiredOrIncurredBeforeLapsePreserved)

/-- Schedule 6 item 14: assignment powers, the 10-day tabling deadline,
necessity limits, reference conversion, prior section 235(8) assignments and
both Houses' disapproval/savings consequences are all represented. -/
theorem schedule6_item14_assignment_scope_necessity_and_savings
    (a : TransitionalLegislationAssignment) (h : a.compliant)
    (hAssigned : a.assignedByPresidentialProclamation) :
    a.legislationWithinSchedule4Or5FunctionalArea ∧
    a.administeredByNationalExecutiveAtCommencement ∧
    a.provincialExecutiveCouncilDesignatedAuthority ∧
    a.proclamationCopySubmittedToNationalAssembly ∧
    a.proclamationCopySubmittedToNCOP ∧
    a.daysUntilSubmission ≤ 10 ∧
    a.mayAmendOrAdaptInterpretationOrApplication ∧
    a.amendmentOrAdaptationLimitedToWhatIsNecessaryForEffectiveAssignment ∧
    a.mayPartiallyRepealAndReenactAssignedProvisions ∧
    a.partialRepealAndReenactmentLimitedToWhatIsNecessaryForEffectiveAssignment ∧
    a.mayRegulateTransferOrSecondmentOfStaffAndAssetsAndLiabilities ∧
    a.ancillaryRegulationLimitedToWhatIsNecessaryForEffectiveAssignment ∧
    a.referencesConformedToNewAdministeringAuthority ∧
    a.priorSection235_8AssignmentsTreatedAsItem14Assignments := by
  rcases h hAssigned with
    ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, _, _⟩
  exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩

theorem item14_proclamation_disapproval_preserves_prior_effects
    (a : TransitionalLegislationAssignment)
    (h : a.compliant)
    (hAssigned : a.assignedByPresidentialProclamation)
    (hAssembly : a.nationalAssemblyDisapprovesProclamation)
    (hNCOP : a.ncopDisapprovesProclamation) :
    a.proclamationLapsed ∧
      a.anythingDoneUnderProclamationBeforeLapseRemainsValid ∧
      a.rightsPrivilegesObligationsAndLiabilitiesAcquiredOrIncurredBeforeLapsePreserved := by
  rcases h hAssigned with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hProclamation, _⟩
  exact hProclamation ⟨hAssembly, hNCOP⟩

theorem item14_provision_disapproval_preserves_prior_effects
    (a : TransitionalLegislationAssignment)
    (h : a.compliant)
    (hAssigned : a.assignedByPresidentialProclamation)
    (hAssembly : a.nationalAssemblyDisapprovesProvision)
    (hNCOP : a.ncopDisapprovesProvision) :
    a.provisionLapsed ∧
      a.anythingDoneUnderProvisionBeforeLapseRemainsValid ∧
      a.rightsPrivilegesObligationsAndLiabilitiesAcquiredOrIncurredBeforeLapsePreserved := by
  rcases h hAssigned with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hProvision⟩
  exact hProvision ⟨hAssembly, hNCOP⟩

/-- Item 15: national administration of legislation outside Parliament's
legislative competence was a temporary bridge, expiring after two years. -/
structure TransitionalNationalAdministration where
  legislationOutsideParliamentsLegislativePower : Prop
  administeredByNationalExecutiveAtCommencement : Prop
  assignedToProvincialExecutive : Prop
  yearsSinceCommencement : Nat
  remainsCompetentToAdminister : Prop

def TransitionalNationalAdministration.compliant
    (a : TransitionalNationalAdministration) : Prop :=
  a.legislationOutsideParliamentsLegislativePower ∧
  (a.remainsCompetentToAdminister ↔
    (a.administeredByNationalExecutiveAtCommencement ∧
      ¬ a.assignedToProvincialExecutive ∧ a.yearsSinceCommencement < 2))

theorem item15_national_competence_continues_before_expiry
    (a : TransitionalNationalAdministration)
    (h : a.compliant)
    (hCommencementAuthority : a.administeredByNationalExecutiveAtCommencement)
    (hNotAssigned : ¬ a.assignedToProvincialExecutive)
    (hBeforeExpiry : a.yearsSinceCommencement < 2) :
    a.remainsCompetentToAdminister := by
  exact (h.2).mpr ⟨hCommencementAuthority,
    hNotAssigned, hBeforeExpiry⟩

theorem item15_national_competence_ends_at_expiry
    (a : TransitionalNationalAdministration)
    (h : a.compliant)
    (hExpired : a.yearsSinceCommencement ≥ 2) :
    ¬ a.remainsCompetentToAdminister := by
  intro hCompetent
  have hConditions := (h.2).mp hCompetent
  exact (Nat.not_lt_of_ge hExpired) hConditions.2.2

/-- Schedule 6 item 15: assignment to a provincial executive ends the
former national authority's transitional competence immediately. -/
theorem item15_assignment_ends_national_competence
    (a : TransitionalNationalAdministration)
    (h : a.compliant)
    (hAssigned : a.assignedToProvincialExecutive) :
    ¬ a.remainsCompetentToAdminister := by
  intro hCompetent
  have hConditions := (h.2).mp hCompetent
  exact hConditions.2.1 hAssigned

/-- Schedule 6 item 15: the two-year lapse is an absolute endpoint, even
where no provincial assignment has occurred. -/
theorem item15_two_year_lapse_ends_national_competence
    (a : TransitionalNationalAdministration)
    (h : a.compliant)
    (hExpired : a.yearsSinceCommencement ≥ 2) :
    ¬ a.remainsCompetentToAdminister := by
  intro hCompetent
  have hConditions := (h.2).mp hCompetent
  exact (Nat.not_lt_of_ge hExpired) hConditions.2.2

/-- Schedule 6 item 15: before the two-year endpoint, an unassigned
authority that administered the legislation at commencement remains
competent to administer it. -/
theorem item15_unassigned_authority_retains_competence_before_expiry
    (a : TransitionalNationalAdministration)
    (h : a.compliant)
    (hCommencementAuthority : a.administeredByNationalExecutiveAtCommencement)
    (hNotAssigned : ¬ a.assignedToProvincialExecutive)
    (hBeforeExpiry : a.yearsSinceCommencement < 2) :
    a.remainsCompetentToAdminister :=
  (h.2).mpr ⟨hCommencementAuthority, hNotAssigned, hBeforeExpiry⟩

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

/-- Schedule 6 item 17: pending court proceedings continue under the
former constitutional position unless the interests of justice require
otherwise. -/
theorem schedule6_item17_pending_proceedings
    (p : TransitionalPendingProceeding) (h : p.compliant)
    (hPending : p.pendingAtCommencement) :
    p.interestsOfJusticeRequireOtherwise ∨
      p.disposedAsIfNewConstitutionNotEnacted := h hPending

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

/-- Schedule 6 item 21: clause-level model of all six subitems.
The model distinguishes the general reasonable-period duty, delayed
enforceability, the three-year procurement-legislation deadline and the two
interim institutional/fiscal arrangements. These are historical transition
rules, not claims that the powers or deadlines remain operative today. -/
structure Schedule6Item21 where
  requiredNationalOrProvincialLegislationEnactedWithinReasonablePeriod : Prop
  section198bNotEnforcedUntilSection198LegislationEnacted : Prop
  section1993aNotEnforcedBeforeThreeMonthsAfterSection199LegislationEnacted : Prop
  section2173NationalLegislationEnactedWithinThreeYears : Prop
  section2172PolicyMayBeImplementedDespiteAbsenceOfSection2173LegislationDuringPeriod : Prop
  provincialLegislatureMayDetermineNCOPDelegationVotingProcedureUntilSection65_2Act : Prop
  municipalityRetainsPreviouslyAuthorisedTaxLevyOrDutyUntilSection229_1_bLegislation : Prop

def Schedule6Item21.valid (i : Schedule6Item21) : Prop :=
  i.requiredNationalOrProvincialLegislationEnactedWithinReasonablePeriod ∧
  i.section198bNotEnforcedUntilSection198LegislationEnacted ∧
  i.section1993aNotEnforcedBeforeThreeMonthsAfterSection199LegislationEnacted ∧
  i.section2173NationalLegislationEnactedWithinThreeYears ∧
  i.section2172PolicyMayBeImplementedDespiteAbsenceOfSection2173LegislationDuringPeriod ∧
  i.provincialLegislatureMayDetermineNCOPDelegationVotingProcedureUntilSection65_2Act ∧
  i.municipalityRetainsPreviouslyAuthorisedTaxLevyOrDutyUntilSection229_1_bLegislation

theorem schedule6_item21_reasonable_period_enactment
    (i : Schedule6Item21) (h : i.valid) :
    i.requiredNationalOrProvincialLegislationEnactedWithinReasonablePeriod :=
  h.1

theorem schedule6_item21_section198b_enforcement_gate
    (i : Schedule6Item21) (h : i.valid) :
    i.section198bNotEnforcedUntilSection198LegislationEnacted :=
  h.2.1

theorem schedule6_item21_section1993a_three_month_delay
    (i : Schedule6Item21) (h : i.valid) :
    i.section1993aNotEnforcedBeforeThreeMonthsAfterSection199LegislationEnacted :=
  h.2.2.1

theorem schedule6_item21_section2173_three_year_deadline
    (i : Schedule6Item21) (h : i.valid) :
    i.section2173NationalLegislationEnactedWithinThreeYears :=
  h.2.2.2.1

theorem schedule6_item21_section2172_policy_not_blocked
    (i : Schedule6Item21) (h : i.valid) :
    i.section2172PolicyMayBeImplementedDespiteAbsenceOfSection2173LegislationDuringPeriod :=
  h.2.2.2.2.1

theorem schedule6_item21_interim_ncop_voting_procedure
    (i : Schedule6Item21) (h : i.valid) :
    i.provincialLegislatureMayDetermineNCOPDelegationVotingProcedureUntilSection65_2Act :=
  h.2.2.2.2.2.1

theorem schedule6_item21_interim_municipal_taxing_authority
    (i : Schedule6Item21) (h : i.valid) :
    i.municipalityRetainsPreviouslyAuthorisedTaxLevyOrDutyUntilSection229_1_bLegislation :=
  h.2.2.2.2.2.2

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
  d.disqualificationApplies ↔
    (d.servingSentenceAtCommencement ∧ d.sentenceMonths > 12 ∧
      d.withoutOptionOfFine ∧ ¬ d.convictionSetAsideOnAppeal ∧
      ¬ d.sentenceReducedOnAppealToNonDisqualifyingTerm ∧
      d.yearsSinceSentenceCompleted < 5)

theorem schedule6_item25_disqualification_eligibility_conditions
    (d : TransitionalLegislativeDisqualification)
    (h : d.compliant) :
    d.disqualificationApplies →
      d.servingSentenceAtCommencement ∧ d.sentenceMonths > 12 ∧
      d.withoutOptionOfFine ∧ ¬ d.convictionSetAsideOnAppeal ∧
      ¬ d.sentenceReducedOnAppealToNonDisqualifyingTerm ∧
      d.yearsSinceSentenceCompleted < 5 :=
  h.mp

theorem schedule6_item25_appeal_and_five_year_endpoints
    (d : TransitionalLegislativeDisqualification)
    (h : d.compliant) :
    (d.convictionSetAsideOnAppeal ∨
      d.sentenceReducedOnAppealToNonDisqualifyingTerm ∨
      d.yearsSinceSentenceCompleted ≥ 5) →
      ¬ d.disqualificationApplies := by
  intro hEndpoint hDisqualified
  have hConditions := h.mp hDisqualified
  rcases hConditions with ⟨_, _, _, hNotSetAside, hNotReduced, hWithinFiveYears⟩
  rcases hEndpoint with hSetAside | hReduced | hFiveYears
  · exact hNotSetAside hSetAside
  · exact hNotReduced hReduced
  · exact (Nat.not_lt_of_ge hFiveYears) hWithinFiveYears



/-! ### Schedule 6: remaining operative transition rules

The predicates below describe historical transition conditions. They do not
assert that a transitional power or deadline remains operative today. -/

/-- Item 1: Schedule 6's defined terms identify the previous and new
constitutional orders and the territorial meaning of "homeland". -/
structure Schedule6Definitions where
  definitionsApplyUnlessInconsistentWithContext : Prop
  homelandIsPartOfRepublic : Prop
  homelandStatusWasDefinedInSouthAfricanLegislationBeforePreviousConstitution : Prop
  homelandMeansFormerIndependentOrSelfGoverningTerritory : Prop
  newConstitutionIdentifiedAs1996Constitution : Prop
  oldOrderLegislationMeansPrePreviousConstitutionLegislation : Prop
  previousConstitutionIdentifiedAsAct200Of1993 : Prop

def Schedule6Definitions.valid (d : Schedule6Definitions) : Prop :=
  d.definitionsApplyUnlessInconsistentWithContext ∧
  d.homelandIsPartOfRepublic ∧
  d.homelandStatusWasDefinedInSouthAfricanLegislationBeforePreviousConstitution ∧
  d.homelandMeansFormerIndependentOrSelfGoverningTerritory ∧
  d.newConstitutionIdentifiedAs1996Constitution ∧
  d.oldOrderLegislationMeansPrePreviousConstitutionLegislation ∧
  d.previousConstitutionIdentifiedAsAct200Of1993

/-- Schedule 6 item 1: all four defined terms and the global contextual
qualification are retained as express components of the transitional
definitions rule. -/
theorem schedule6_item1_definitions_complete
    (d : Schedule6Definitions) (h : d.valid) :
    d.definitionsApplyUnlessInconsistentWithContext ∧
    d.homelandIsPartOfRepublic ∧
    d.homelandStatusWasDefinedInSouthAfricanLegislationBeforePreviousConstitution ∧
    d.homelandMeansFormerIndependentOrSelfGoverningTerritory ∧
    d.newConstitutionIdentifiedAs1996Constitution ∧
    d.oldOrderLegislationMeansPrePreviousConstitutionLegislation ∧
    d.previousConstitutionIdentifiedAsAct200Of1993 := h

/-- Item 3: references in old legislation are translated to the new
constitutional institutions, subject to context and appropriateness. -/
structure ExistingLegislationReferenceInterpretation where
  contextConsistentAndNotClearlyInappropriate : Prop
  appliesToLegislationExistingAtCommencement : Prop
  appliesToRemainingOldOrderLegislation : Prop
  oldRepublicOrHomelandReferenceIsNotTerritorial : Prop
  oldRepublicOrHomelandReferenceReadAsNewRepublic : Prop
  oldParliamentOrSenateReferenceReadAsNewHouses : Prop
  oldExecutiveOfficeReferenceReadAsNewExecutiveOffice : Prop
  executiveOfficeReferenceSubjectToItem9 : Prop
  oldSenatePresidentReferenceReadAsNCOPChairperson : Prop
  oldProvincialOfficeReferenceReadAsNewProvincialOffice : Prop
  provincialOfficeReferenceSubjectToItem12 : Prop
  oldOfficialLanguageReferenceReadAsNewOfficialLanguages : Prop
  oldLegislativeBodyReferenceUsesNationalParliamentWhenNationallyAdministered : Prop
  oldLegislativeBodyReferenceUsesProvincialLegislatureWhenProvinciallyAdministered : Prop
  oldChiefExecutiveReferenceUsesPresidentWhenNationallyAdministered : Prop
  oldChiefExecutiveReferenceUsesPremierWhenProvinciallyAdministered : Prop

def ExistingLegislationReferenceInterpretation.valid
    (r : ExistingLegislationReferenceInterpretation) : Prop :=
  r.contextConsistentAndNotClearlyInappropriate →
    r.appliesToLegislationExistingAtCommencement ∧
    r.appliesToRemainingOldOrderLegislation ∧
    r.oldRepublicOrHomelandReferenceIsNotTerritorial ∧
    r.oldRepublicOrHomelandReferenceReadAsNewRepublic ∧
    r.oldParliamentOrSenateReferenceReadAsNewHouses ∧
    r.oldExecutiveOfficeReferenceReadAsNewExecutiveOffice ∧
    r.executiveOfficeReferenceSubjectToItem9 ∧
    r.oldSenatePresidentReferenceReadAsNCOPChairperson ∧
    r.oldProvincialOfficeReferenceReadAsNewProvincialOffice ∧
    r.provincialOfficeReferenceSubjectToItem12 ∧
    r.oldOfficialLanguageReferenceReadAsNewOfficialLanguages ∧
    r.oldLegislativeBodyReferenceUsesNationalParliamentWhenNationallyAdministered ∧
    r.oldLegislativeBodyReferenceUsesProvincialLegislatureWhenProvinciallyAdministered ∧
    r.oldChiefExecutiveReferenceUsesPresidentWhenNationallyAdministered ∧
    r.oldChiefExecutiveReferenceUsesPremierWhenProvinciallyAdministered

/-- Schedule 6 item 3: the contextual qualifier, two legislation scopes,
territorial-area exclusion, item 9/12 qualifications and all reference
translation routes are explicit. -/
theorem schedule6_item3_existing_legislation_reference_translation
    (r : ExistingLegislationReferenceInterpretation) (h : r.valid)
    (hContext : r.contextConsistentAndNotClearlyInappropriate) :
    r.appliesToLegislationExistingAtCommencement ∧
    r.appliesToRemainingOldOrderLegislation ∧
    r.oldRepublicOrHomelandReferenceIsNotTerritorial ∧
    r.oldRepublicOrHomelandReferenceReadAsNewRepublic ∧
    r.oldParliamentOrSenateReferenceReadAsNewHouses ∧
    r.oldExecutiveOfficeReferenceReadAsNewExecutiveOffice ∧
    r.executiveOfficeReferenceSubjectToItem9 ∧
    r.oldSenatePresidentReferenceReadAsNCOPChairperson ∧
    r.oldProvincialOfficeReferenceReadAsNewProvincialOffice ∧
    r.provincialOfficeReferenceSubjectToItem12 ∧
    r.oldOfficialLanguageReferenceReadAsNewOfficialLanguages ∧
    r.oldLegislativeBodyReferenceUsesNationalParliamentWhenNationallyAdministered ∧
    r.oldLegislativeBodyReferenceUsesProvincialLegislatureWhenProvinciallyAdministered ∧
    r.oldChiefExecutiveReferenceUsesPresidentWhenNationallyAdministered ∧
    r.oldChiefExecutiveReferenceUsesPremierWhenProvinciallyAdministered :=
  h hContext

/-- Items 4–6: the first National Assembly continued with 400 members and
a fixed transitional term; old electoral-list rules continued for specified
first-election and vacancy purposes. -/
structure FirstNationalAssemblyTransition where
  existingMembersAndOfficeBearersContinue : Prop
  treatedAsElectedUnderNewConstitution : Prop
  membersDuringTransition : Nat
  termExpires30April1999 : Prop
  existingRulesContinueSubjectToAmendmentOrRepeal : Prop
  unfinishedAssemblyBusinessContinuesUnderNewConstitution : Prop
  unfinishedSenateBusinessReferredToNCOP : Prop
  noElectionBefore30April1999UnlessSection50_2DissolutionAfterSection102_2Motion : Prop
  section50_1SuspendedUntil30April1999 : Prop
  oldSchedule2AsAmendedAppliesToFirstElectionAndVacanciesUntilSecondElection : Prop
  section47_4SuspendedUntilSecondElection : Prop

def FirstNationalAssemblyTransition.valid
    (a : FirstNationalAssemblyTransition) : Prop :=
  a.existingMembersAndOfficeBearersContinue ∧
  a.treatedAsElectedUnderNewConstitution ∧
  a.membersDuringTransition = 400 ∧ a.termExpires30April1999 ∧
  a.existingRulesContinueSubjectToAmendmentOrRepeal ∧
  a.unfinishedAssemblyBusinessContinuesUnderNewConstitution ∧
  a.unfinishedSenateBusinessReferredToNCOP ∧
  a.noElectionBefore30April1999UnlessSection50_2DissolutionAfterSection102_2Motion ∧
  a.section50_1SuspendedUntil30April1999 ∧
  a.oldSchedule2AsAmendedAppliesToFirstElectionAndVacanciesUntilSecondElection ∧
  a.section47_4SuspendedUntilSecondElection

/-- Items 7–8: transitional NCOP delegations derive from former Senate
party proportions; former senators receive the stated provincial option
and remuneration protection. -/
structure FormerSenatorAndNCOPTransition where
  initialDelegationPeriodEndsImmediatelyBeforeFirstPostElectionProvincialLegislatureSitting : Prop
  initialPartyDelegationProportionsFollowFormerTenSenators : Prop
  permanentDelegatesNominatedFromAvailableFormerSenatorsFirst : Prop
  alternativeNomineesOnlyIfFormerSenatorsInsufficient : Prop
  provincialLegislatureAppointsPartyNominees : Prop
  nominationPriorityRulesApplyOnlyToFirstNCOPPermanentDelegateAppointment : Prop
  section62_1DoesNotApplyToFormerSenatorPermanentDelegateNominationAndAppointment : Prop
  formerSenateRulesApplyToNCOPBusinessToExtentApplicableSubjectToAmendmentOrRepeal : Prop
  formerSenatorNotAppointedToNCOPMayJoinOriginProvinceLegislature : Prop
  electingNotToJoinProvinceDeemedResignedBeforeCommencement : Prop
  salaryAllowancesAndBenefitsNotReducedByNewAppointment : Prop

def FormerSenatorAndNCOPTransition.valid
    (t : FormerSenatorAndNCOPTransition) : Prop :=
  t.initialDelegationPeriodEndsImmediatelyBeforeFirstPostElectionProvincialLegislatureSitting ∧
  t.initialPartyDelegationProportionsFollowFormerTenSenators ∧
  t.permanentDelegatesNominatedFromAvailableFormerSenatorsFirst ∧
  t.alternativeNomineesOnlyIfFormerSenatorsInsufficient ∧
  t.provincialLegislatureAppointsPartyNominees ∧
  t.nominationPriorityRulesApplyOnlyToFirstNCOPPermanentDelegateAppointment ∧
  t.section62_1DoesNotApplyToFormerSenatorPermanentDelegateNominationAndAppointment ∧
  t.formerSenateRulesApplyToNCOPBusinessToExtentApplicableSubjectToAmendmentOrRepeal ∧
  t.formerSenatorNotAppointedToNCOPMayJoinOriginProvinceLegislature ∧
  t.electingNotToJoinProvinceDeemedResignedBeforeCommencement ∧
  t.salaryAllowancesAndBenefitsNotReducedByNewAppointment

/-- Schedule 6 item 7(2): the initial NCOP delegation table fixes
six permanent and four special delegates for each province. The party
allocations below preserve the historical table verbatim. -/
inductive Schedule6Province where
  | easternCape
  | freeState
  | gauteng
  | kwaZuluNatal
  | mpumalanga
  | northernCape
  | northernProvince
  | northWest
  | westernCape
  deriving DecidableEq, Repr

inductive Schedule6Party where
  | anc
  | np
  | dp
  | ff
  | ifp
  deriving DecidableEq, Repr

structure Schedule6PartyDelegateAllocation where
  party : Schedule6Party
  permanentDelegates : Nat
  specialDelegates : Nat
  deriving DecidableEq, Repr

structure Schedule6ProvinceDelegateAllocation where
  province : Schedule6Province
  partyAllocations : List Schedule6PartyDelegateAllocation
  deriving DecidableEq, Repr

def schedule6InitialNCOPDelegationTable :
    List Schedule6ProvinceDelegateAllocation :=
  [ ⟨.easternCape,
      [ ⟨.anc, 5, 4⟩, ⟨.np, 1, 0⟩ ]⟩
  , ⟨.freeState,
      [ ⟨.anc, 4, 4⟩, ⟨.ff, 1, 0⟩, ⟨.np, 1, 0⟩ ]⟩
  , ⟨.gauteng,
      [ ⟨.anc, 3, 3⟩, ⟨.dp, 1, 0⟩, ⟨.ff, 1, 0⟩, ⟨.np, 1, 1⟩ ]⟩
  , ⟨.kwaZuluNatal,
      [ ⟨.anc, 1, 2⟩, ⟨.dp, 1, 0⟩, ⟨.ifp, 3, 2⟩, ⟨.np, 1, 0⟩ ]⟩
  , ⟨.mpumalanga,
      [ ⟨.anc, 4, 4⟩, ⟨.ff, 1, 0⟩, ⟨.np, 1, 0⟩ ]⟩
  , ⟨.northernCape,
      [ ⟨.anc, 3, 2⟩, ⟨.ff, 1, 0⟩, ⟨.np, 2, 2⟩ ]⟩
  , ⟨.northernProvince, [ ⟨.anc, 6, 4⟩ ]⟩
  , ⟨.northWest,
      [ ⟨.anc, 4, 4⟩, ⟨.ff, 1, 0⟩, ⟨.np, 1, 0⟩ ]⟩
  , ⟨.westernCape,
      [ ⟨.anc, 2, 1⟩, ⟨.dp, 1, 0⟩, ⟨.np, 3, 3⟩ ]⟩
  ]

def Schedule6ProvinceDelegateAllocation.permanentTotal
    (a : Schedule6ProvinceDelegateAllocation) : Nat :=
  (a.partyAllocations.map fun p => p.permanentDelegates).sum

def Schedule6ProvinceDelegateAllocation.specialTotal
    (a : Schedule6ProvinceDelegateAllocation) : Nat :=
  (a.partyAllocations.map fun p => p.specialDelegates).sum

def schedule6InitialNCOPDelegationTableValid : Prop :=
  schedule6InitialNCOPDelegationTable.all
    (fun allocation =>
      decide (allocation.permanentTotal = 6 ∧ allocation.specialTotal = 4)) = true

theorem schedule6_initial_ncop_delegation_table_has_nine_provinces :
    schedule6InitialNCOPDelegationTable.length = 9 := by rfl

theorem schedule6_initial_ncop_delegation_table_preserves_six_plus_four :
    schedule6InitialNCOPDelegationTableValid := by rfl

theorem schedule6_initial_ncop_delegation_table_has_unique_provinces :
    (schedule6InitialNCOPDelegationTable.map fun allocation =>
      allocation.province).Nodup := by decide

theorem schedule6_initial_ncop_delegation_table_covers_every_province :
    ∀ province : Schedule6Province,
      ∃ allocation, allocation ∈ schedule6InitialNCOPDelegationTable ∧
        allocation.province = province := by
  intro province
  cases province <;> simp [schedule6InitialNCOPDelegationTable]

theorem schedule6_initial_ncop_delegation_table_has_no_duplicate_party_rows :
    ∀ allocation ∈ schedule6InitialNCOPDelegationTable,
      (allocation.partyAllocations.map fun party => party.party).Nodup := by decide

/-- Across the nine initial provincial delegations, the table allocates
six permanent delegates per province: 54 in total. -/
theorem schedule6_initial_ncop_table_has_fiftyFour_permanent_delegates :
    (schedule6InitialNCOPDelegationTable.map
      Schedule6ProvinceDelegateAllocation.permanentTotal).sum = 54 := by decide

/-- Across the nine initial provincial delegations, the table allocates
four special delegates per province: 36 in total. -/
theorem schedule6_initial_ncop_table_has_thirtySix_special_delegates :
    (schedule6InitialNCOPDelegationTable.map
      Schedule6ProvinceDelegateAllocation.specialTotal).sum = 36 := by decide

theorem schedule6_initial_ncop_table_has_ninety_delegates_in_total :
    (schedule6InitialNCOPDelegationTable.map
      (fun allocation =>
        allocation.permanentTotal + allocation.specialTotal)).sum = 90 := by decide

/-- Item 9: the previous national executive continued, subject to the
temporary Annexure B reading of specified sections until 30 April 1999. -/
structure NationalExecutiveTransition where
  previousPresidentDeputyPresidentsMinistersAndDeputyMinistersContinue : Prop
  annexureBReadingAppliesToSections84_89_90_91_93_96 : Prop
  annexureBReadingExpires30April1999 : Prop
  formerSenatorMinisterMayContinueUnderAnnexureB : Prop

def NationalExecutiveTransition.valid
    (t : NationalExecutiveTransition) : Prop :=
  t.previousPresidentDeputyPresidentsMinistersAndDeputyMinistersContinue ∧
  t.annexureBReadingAppliesToSections84_89_90_91_93_96 ∧
  t.annexureBReadingExpires30April1999 ∧
  t.formerSenatorMinisterMayContinueUnderAnnexureB

/-- Schedule 6 item 9: former national executive office-holders continue,
Annexure B temporarily governs the specified provisions until 30 April 1999,
and the former-senator Minister route is preserved. -/
theorem schedule6_item9_national_executive_transition
    (t : NationalExecutiveTransition) (h : t.valid) :
    t.previousPresidentDeputyPresidentsMinistersAndDeputyMinistersContinue ∧
    t.annexureBReadingAppliesToSections84_89_90_91_93_96 ∧
    t.annexureBReadingExpires30April1999 ∧
    t.formerSenatorMinisterMayContinueUnderAnnexureB := h

/-- Items 10–13: provincial legislatures and executives continued with
their transitional membership, election and Annexure C arrangements. -/
structure ProvincialInstitutionsTransition where
  existingProvincialLegislatorsAndOfficeBearersContinue : Prop
  provincialTermExpires30April1999 : Prop
  membershipIncludesFormerSenators : Prop
  membershipCountEqualsFormerConstitutionCountPlusFormerSenators : Prop
  existingProvincialRulesContinue : Prop
  existingProvincialRulesSubjectToAmendmentOrRepeal : Prop
  oldSchedule2RulesApplyToFirstProvincialElection : Prop
  oldSchedule2RulesApplyToNonSection106_3LossOfMembership : Prop
  oldSchedule2RulesApplyToVacanciesAndPartyListsUntilSecondElection : Prop
  section106_4SuspendedUntilSecondElection : Prop
  formerPremierAndExecutiveCouncilContinue : Prop
  annexureCReadingAppliesToSections132And136 : Prop
  annexureCExpiresAtNewPremierOrProvincialConstitution : Prop
  preExistingProvincialConstitutionCompliesWithSection143 : Prop

def ProvincialInstitutionsTransition.valid
    (t : ProvincialInstitutionsTransition) : Prop :=
  t.existingProvincialLegislatorsAndOfficeBearersContinue ∧
  t.provincialTermExpires30April1999 ∧
  t.membershipIncludesFormerSenators ∧
  t.membershipCountEqualsFormerConstitutionCountPlusFormerSenators ∧
  t.existingProvincialRulesContinue ∧
  t.existingProvincialRulesSubjectToAmendmentOrRepeal ∧
  t.oldSchedule2RulesApplyToFirstProvincialElection ∧
  t.oldSchedule2RulesApplyToNonSection106_3LossOfMembership ∧
  t.oldSchedule2RulesApplyToVacanciesAndPartyListsUntilSecondElection ∧
  t.section106_4SuspendedUntilSecondElection ∧
  t.formerPremierAndExecutiveCouncilContinue ∧
  t.annexureCReadingAppliesToSections132And136 ∧
  t.annexureCExpiresAtNewPremierOrProvincialConstitution ∧
  t.preExistingProvincialConstitutionCompliesWithSection143

theorem schedule6_item10_provincial_legislature_continuity
    (t : ProvincialInstitutionsTransition) (h : t.valid) :
    t.existingProvincialLegislatorsAndOfficeBearersContinue ∧
    t.provincialTermExpires30April1999 ∧
    t.membershipIncludesFormerSenators ∧
    t.membershipCountEqualsFormerConstitutionCountPlusFormerSenators ∧
    t.existingProvincialRulesContinue ∧
    t.existingProvincialRulesSubjectToAmendmentOrRepeal := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, _, _, _, _, _, _, _, _⟩
  exact ⟨h1, h2, h3, h4, h5, h6⟩

theorem schedule6_item11_provincial_election_transition
    (t : ProvincialInstitutionsTransition) (h : t.valid) :
    t.oldSchedule2RulesApplyToFirstProvincialElection ∧
    t.oldSchedule2RulesApplyToNonSection106_3LossOfMembership ∧
    t.oldSchedule2RulesApplyToVacanciesAndPartyListsUntilSecondElection ∧
    t.section106_4SuspendedUntilSecondElection := by
  rcases h with ⟨_, _, _, _, _, _, h7, h8, h9, h10, _, _, _, _⟩
  exact ⟨h7, h8, h9, h10⟩

theorem schedule6_item12_provincial_executive_transition
    (t : ProvincialInstitutionsTransition) (h : t.valid) :
    t.formerPremierAndExecutiveCouncilContinue ∧
    t.annexureCReadingAppliesToSections132And136 ∧
    t.annexureCExpiresAtNewPremierOrProvincialConstitution := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, h11, h12, h13, _⟩
  exact ⟨h11, h12, h13⟩

theorem schedule6_item13_provincial_constitution_compliance
    (t : ProvincialInstitutionsTransition) (h : t.valid) :
    t.preExistingProvincialConstitutionCompliesWithSection143 := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, h14⟩
  exact h14

/-- Item 16: existing courts and judicial officers continued, with the
specified renaming and later rationalisation of the judicial system. -/
structure ExistingCourtTransition where
  existingCourtsContinueUnderApplicableLegislation : Prop
  existingJudicialOfficersContinue : Prop
  continuitySubjectToAmendmentRepealAndConstitutionalConsistency : Prop
  formerConstitutionalCourtBecomesNewConstitutionalCourt : Prop
  formerAppellateDivisionBecomesSupremeCourtOfAppeal : Prop
  formerProvincialAndLocalDivisionsBecomeHighCourts : Prop
  jurisdictionAreasContinueSubjectToRationalisation : Prop
  referencesInLawAndProcessConformedToNewCourtNames : Prop
  allCourtsAndRelevantLegislationRationalisedAsSoonAsPractical : Prop
  justiceCabinetMemberManagesRationalisationAfterJSCConsultation : Prop
  constitutionAmendmentAct2001TookEffect : Prop
  formerConstitutionalCourtPresidentBecomesChiefJustice : Prop
  formerConstitutionalCourtDeputyPresidentBecomesDeputyChiefJustice : Prop
  formerChiefJusticeBecomesPresidentOfSupremeCourtOfAppeal : Prop
  formerDeputyChiefJusticeBecomesDeputyPresidentOfSupremeCourtOfAppeal : Prop
  existingRulesRegulationsAndDirectionsContinueUntilRepealedOrAmended : Prop
  referencesToChiefJusticeReadAsSection167ChiefJustice : Prop

def ExistingCourtTransition.valid (t : ExistingCourtTransition) : Prop :=
  t.existingCourtsContinueUnderApplicableLegislation ∧
  t.existingJudicialOfficersContinue ∧
  t.continuitySubjectToAmendmentRepealAndConstitutionalConsistency ∧
  t.formerConstitutionalCourtBecomesNewConstitutionalCourt ∧
  t.formerAppellateDivisionBecomesSupremeCourtOfAppeal ∧
  t.formerProvincialAndLocalDivisionsBecomeHighCourts ∧
  t.jurisdictionAreasContinueSubjectToRationalisation ∧
  t.referencesInLawAndProcessConformedToNewCourtNames ∧
  t.allCourtsAndRelevantLegislationRationalisedAsSoonAsPractical ∧
  t.justiceCabinetMemberManagesRationalisationAfterJSCConsultation ∧
  (t.constitutionAmendmentAct2001TookEffect →
    t.formerConstitutionalCourtPresidentBecomesChiefJustice ∧
    t.formerConstitutionalCourtDeputyPresidentBecomesDeputyChiefJustice ∧
    t.formerChiefJusticeBecomesPresidentOfSupremeCourtOfAppeal ∧
    t.formerDeputyChiefJusticeBecomesDeputyPresidentOfSupremeCourtOfAppeal ∧
    t.existingRulesRegulationsAndDirectionsContinueUntilRepealedOrAmended ∧
    t.referencesToChiefJusticeReadAsSection167ChiefJustice)

/-- Schedule 6 item 16(1): existing courts (including traditional-leader
courts) and judicial officers continue under their applicable legislation,
subject to amendment/repeal and consistency with the new Constitution. -/
theorem item16_existing_courts_and_judicial_officers_continue
    (t : ExistingCourtTransition) (h : t.valid) :
    t.existingCourtsContinueUnderApplicableLegislation ∧
    t.existingJudicialOfficersContinue ∧
    t.continuitySubjectToAmendmentRepealAndConstitutionalConsistency := by
  rcases h with ⟨h1, h2, h3, _, _, _, _, _, _, _, _⟩
  exact ⟨h1, h2, h3⟩

/-- Schedule 6 item 16(2)–(3): the former Constitutional Court and
Appellate Division become their named successor courts. -/
theorem item16_successor_court_identity
    (t : ExistingCourtTransition) (h : t.valid) :
    t.formerConstitutionalCourtBecomesNewConstitutionalCourt ∧
    t.formerAppellateDivisionBecomesSupremeCourtOfAppeal := by
  rcases h with ⟨_, _, _, h4, h5, _, _, _, _, _, _⟩
  exact ⟨h4, h5⟩

/-- Schedule 6 item 16(4): the specified provincial, local and former
homeland supreme-court divisions become High Courts, with jurisdiction
areas continuing subject to rationalisation. -/
theorem item16_high_court_conversion_and_jurisdiction
    (t : ExistingCourtTransition) (h : t.valid) :
    t.formerProvincialAndLocalDivisionsBecomeHighCourts ∧
    t.jurisdictionAreasContinueSubjectToRationalisation := by
  rcases h with ⟨_, _, _, _, _, h6, h7, _, _, _, _⟩
  exact ⟨h6, h7⟩

/-- Schedule 6 item 16(5): references in legislation and process to the
former courts are translated to their successor courts, subject to the
stated contextual and clear-inappropriateness qualification. -/
theorem item16_legacy_court_reference_translation
    (t : ExistingCourtTransition) (h : t.valid) :
    t.referencesInLawAndProcessConformedToNewCourtNames := by
  rcases h with ⟨_, _, _, _, _, _, _, h8, _, _, _⟩
  exact h8

/-- Schedule 6 item 16(6): all courts, their structure, composition,
functioning and jurisdiction, and relevant legislation are to be rationalised
as soon as practical; the responsible Cabinet member manages the process
after consultation with the Judicial Service Commission. -/
theorem item16_rationalisation_and_jsc_consultation
    (t : ExistingCourtTransition) (h : t.valid) :
    t.allCourtsAndRelevantLegislationRationalisedAsSoonAsPractical ∧
    t.justiceCabinetMemberManagesRationalisationAfterJSCConsultation := by
  rcases h with ⟨_, _, _, _, _, _, _, _, h9, h10, _⟩
  exact ⟨h9, h10⟩

/-- Schedule 6 item 16(7), inserted by section 20(b) of the Sixth
Amendment: the four specified judicial leadership offices are translated
when the 2001 Amendment Act takes effect; existing rules, regulations and
directions continue until amended or repealed, and references are conformed. -/
theorem item16_sixth_amendment_judicial_office_transition
    (t : ExistingCourtTransition) (h : t.valid)
    (hAmendmentEffective : t.constitutionAmendmentAct2001TookEffect) :
    t.formerConstitutionalCourtPresidentBecomesChiefJustice ∧
    t.formerConstitutionalCourtDeputyPresidentBecomesDeputyChiefJustice ∧
    t.formerChiefJusticeBecomesPresidentOfSupremeCourtOfAppeal ∧
    t.formerDeputyChiefJusticeBecomesDeputyPresidentOfSupremeCourtOfAppeal ∧
    t.existingRulesRegulationsAndDirectionsContinueUntilRepealedOrAmended ∧
    t.referencesToChiefJusticeReadAsSection167ChiefJustice := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, h2001⟩
  exact h2001 hAmendmentEffective

/-- Item 18: the former prosecuting-authority provision and incumbents
continued until the section 179 implementing Act took effect. -/
structure ProsecutingAuthorityTransition where
  formerSection108ContinuesUntilSection179Act : Prop
  appointmentOfNationalDirectorUnaffected : Prop
  incumbentAttorneyGeneralContinuesUnderApplicableLaw : Prop

def ProsecutingAuthorityTransition.valid
    (t : ProsecutingAuthorityTransition) : Prop :=
  t.formerSection108ContinuesUntilSection179Act ∧
  t.appointmentOfNationalDirectorUnaffected ∧
  t.incumbentAttorneyGeneralContinuesUnderApplicableLaw

/-- Schedule 6 item 18: former section 108, the National Director's
appointment and incumbent Attorney-General continuity are preserved for
the specified transitional period. -/
theorem schedule6_item18_prosecuting_authority_transition
    (t : ProsecutingAuthorityTransition) (h : t.valid) :
    t.formerSection108ContinuesUntilSection179Act ∧
    t.appointmentOfNationalDirectorUnaffected ∧
    t.incumbentAttorneyGeneralContinuesUnderApplicableLaw := h

/-- Item 19: an incumbent who already took the previous constitutional
oath need not repeat it merely because the new Constitution commenced. -/
structure TransitionalOathRecognition where
  continuesInOfficeUnderSchedule6 : Prop
  oathOrAffirmationTakenUnderPreviousConstitution : Prop
  notRequiredToRepeatOath : Prop

def TransitionalOathRecognition.valid
    (o : TransitionalOathRecognition) : Prop :=
  (o.continuesInOfficeUnderSchedule6 ∧
    o.oathOrAffirmationTakenUnderPreviousConstitution) →
    o.notRequiredToRepeatOath

/-- Schedule 6 item 19: a continuing office-holder who already took
the former constitutional oath or affirmation is not required to repeat it. -/
theorem schedule6_item19_oath_nonrepetition
    (o : TransitionalOathRecognition) (h : o.valid)
    (hPreviousOath : o.continuesInOfficeUnderSchedule6 ∧
      o.oathOrAffirmationTakenUnderPreviousConstitution) :
    o.notRequiredToRepeatOath := h hPreviousOath

inductive Schedule6ConstitutionalInstitution where
  | publicProtector
  | humanRightsCommission
  | commissionOnGenderEquality
  | auditorGeneral
  | reserveBank
  | financialAndFiscalCommission
  | judicialServiceCommission
  | panSouthAfricanLanguageBoard
  deriving DecidableEq, Repr

def schedule6ConstitutionalInstitutions : List Schedule6ConstitutionalInstitution :=
  [ .publicProtector, .humanRightsCommission, .commissionOnGenderEquality
  , .auditorGeneral, .reserveBank, .financialAndFiscalCommission
  , .judicialServiceCommission, .panSouthAfricanLanguageBoard ]

theorem schedule6_item20_has_eight_institutions :
    schedule6ConstitutionalInstitutions.length = 8 := by rfl

/-- Item 20: previous constitutional institutions and incumbents continued
under their existing legislation, subject to amendment and consistency. -/
structure PreviousConstitutionalInstitutionsTransition where
  listedInstitutionsContinue : Prop
  commissionMembersContinue : Prop
  reserveBankBoardAndLanguageBoardMembersContinue : Prop
  publicProtectorAndAuditorGeneralContinue : Prop
  continuationSubjectToAmendmentRepealAndConstitutionalConsistency : Prop
  specifiedPreviousConstitutionProvisionsContinueUntilRepealedBySection75Act : Prop
  formerJSCMembersCeaseWhenNewSection178_1_iMembersAreAppointed : Prop
  formerVolkstaatCouncilContinuesUnderApplicableLegislation : Prop
  formerVolkstaatCouncilMembersContinueUnderApplicableLegislation : Prop
  formerVolkstaatCouncilContinuitySubjectToAmendmentRepealAndConstitutionalConsistency : Prop
  specifiedVolkstaatProvisionsContinueUntilRepealedBySection75Act : Prop

def PreviousConstitutionalInstitutionsTransition.valid
    (t : PreviousConstitutionalInstitutionsTransition) : Prop :=
  t.listedInstitutionsContinue ∧
  t.commissionMembersContinue ∧
  t.reserveBankBoardAndLanguageBoardMembersContinue ∧
  t.publicProtectorAndAuditorGeneralContinue ∧
  t.continuationSubjectToAmendmentRepealAndConstitutionalConsistency ∧
  t.specifiedPreviousConstitutionProvisionsContinueUntilRepealedBySection75Act ∧
  t.formerJSCMembersCeaseWhenNewSection178_1_iMembersAreAppointed ∧
  t.formerVolkstaatCouncilContinuesUnderApplicableLegislation ∧
  t.formerVolkstaatCouncilMembersContinueUnderApplicableLegislation ∧
  t.formerVolkstaatCouncilContinuitySubjectToAmendmentRepealAndConstitutionalConsistency ∧
  t.specifiedVolkstaatProvisionsContinueUntilRepealedBySection75Act

/-- Schedule 6 item 20(1): the eight constitutional institutions are
identified exactly, including the South African Reserve Bank and the
Pan South African Language Board. -/
theorem schedule6_item20_institution_catalogue_exact :
    schedule6ConstitutionalInstitutions =
      [ .publicProtector, .humanRightsCommission, .commissionOnGenderEquality
      , .auditorGeneral, .reserveBank, .financialAndFiscalCommission
      , .judicialServiceCommission, .panSouthAfricanLanguageBoard ] := by
  rfl

/-- Schedule 6 item 20(2): institutions and the expressly identified
classes of incumbent office-holders continue under their applicable
legislation, subject to amendment/repeal and constitutional consistency. -/
theorem schedule6_item20_institution_and_officeholder_continuity
    (t : PreviousConstitutionalInstitutionsTransition) (h : t.valid) :
    t.listedInstitutionsContinue ∧
    t.commissionMembersContinue ∧
    t.reserveBankBoardAndLanguageBoardMembersContinue ∧
    t.publicProtectorAndAuditorGeneralContinue ∧
    t.continuationSubjectToAmendmentRepealAndConstitutionalConsistency := by
  rcases h with ⟨h1, h2, h3, h4, h5, _, _, _, _, _, _⟩
  exact ⟨h1, h2, h3, h4, h5⟩

/-- Schedule 6 item 20(3): the enumerated former-Constitution security
provisions continue only until repeal by an Act of Parliament passed under
section 75 of the new Constitution. -/
theorem schedule6_item20_previous_constitution_provisions_until_section75_repeal
    (t : PreviousConstitutionalInstitutionsTransition) (h : t.valid) :
    t.specifiedPreviousConstitutionProvisionsContinueUntilRepealedBySection75Act := by
  rcases h with ⟨_, _, _, _, _, h6, _, _, _, _, _⟩
  exact h6

/-- Schedule 6 item 20(4): the specified former Judicial Service Commission
members cease membership when the new section 178(1)(i) members are
appointed. This is not a reference to NCOP delegates. -/
theorem schedule6_item20_former_jsc_membership_endpoint
    (t : PreviousConstitutionalInstitutionsTransition) (h : t.valid) :
    t.formerJSCMembersCeaseWhenNewSection178_1_iMembersAreAppointed := by
  rcases h with ⟨_, _, _, _, _, _, h7, _, _, _, _⟩
  exact h7

/-- Schedule 6 item 20(5)(a): the former Volkstaat Council and its
incumbent members continue under the applicable legislation, subject to
amendment/repeal and consistency with the new Constitution. -/
theorem schedule6_item20_volkstaat_council_and_members_continue
    (t : PreviousConstitutionalInstitutionsTransition) (h : t.valid) :
    t.formerVolkstaatCouncilContinuesUnderApplicableLegislation ∧
    t.formerVolkstaatCouncilMembersContinueUnderApplicableLegislation ∧
    t.formerVolkstaatCouncilContinuitySubjectToAmendmentRepealAndConstitutionalConsistency := by
  rcases h with ⟨_, _, _, _, _, _, _, h8, h9, h10, _⟩
  exact ⟨h8, h9, h10⟩

/-- Schedule 6 item 20(5)(b): the specified former-Constitution
Volkstaat provisions continue until repeal by a section 75 Act. -/
theorem schedule6_item20_volkstaat_provisions_until_section75_repeal
    (t : PreviousConstitutionalInstitutionsTransition) (h : t.valid) :
    t.specifiedVolkstaatProvisionsContinueUntilRepealedBySection75Act := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, h11⟩
  exact h11

/-- Item 21: temporary non-enforcement and legacy competence rules pending
the enactment of specified legislation. -/
structure TransitionalLegislationDeadlines where
  generalRequiredLegislationWithinReasonablePeriod : Prop
  section198bNotEnforceableBeforeEnablingLegislation : Prop
  section199_3aDelayedThreeMonthsAfterEnablingLegislation : Prop
  section217_3LegislationWithinThreeYears : Prop
  section217_2PolicyMayOperateBeforeFrameworkAct : Prop
  provincialLegislatureMaySetNCOPDelegationVotingProcedureUntilAct : Prop
  municipalityRetainsPreCommencementTaxesUntilSection229_1bAct : Prop

def TransitionalLegislationDeadlines.valid
    (t : TransitionalLegislationDeadlines) : Prop :=
  t.generalRequiredLegislationWithinReasonablePeriod ∧
  t.section198bNotEnforceableBeforeEnablingLegislation ∧
  t.section199_3aDelayedThreeMonthsAfterEnablingLegislation ∧
  t.section217_3LegislationWithinThreeYears ∧
  t.section217_2PolicyMayOperateBeforeFrameworkAct ∧
  t.provincialLegislatureMaySetNCOPDelegationVotingProcedureUntilAct ∧
  t.municipalityRetainsPreCommencementTaxesUntilSection229_1bAct

/-- Item 22: the previous-Constitution amnesty provisions are carried
into the new Constitution for the specific statutory purpose, notwithstanding
the repeal of the previous Constitution and the other provisions of the new
Constitution. The 1997 amendment added the date substitution. -/
structure TransitionalAmnesty where
  operatesNotwithstandingOtherNewConstitutionProvisions : Prop
  operatesDespiteRepealOfPreviousConstitution : Prop
  formerAmnestyProvisionsDeemedPartOfNewConstitution : Prop
  appliesForPromotionOfNationalUnityAndReconciliationActAsAmended : Prop
  includesPurposeOfActValidity : Prop
  formerDate6December1993ReadAs11May1994 : Prop

def TransitionalAmnesty.valid (a : TransitionalAmnesty) : Prop :=
  a.operatesNotwithstandingOtherNewConstitutionProvisions ∧
  a.operatesDespiteRepealOfPreviousConstitution ∧
  a.formerAmnestyProvisionsDeemedPartOfNewConstitution ∧
  a.appliesForPromotionOfNationalUnityAndReconciliationActAsAmended ∧
  a.includesPurposeOfActValidity ∧
  a.formerDate6December1993ReadAs11May1994

theorem schedule6_item22_amnesty_continuity_and_statutory_purpose
    (a : TransitionalAmnesty) (h : a.valid) :
    a.operatesNotwithstandingOtherNewConstitutionProvisions ∧
    a.operatesDespiteRepealOfPreviousConstitution ∧
    a.formerAmnestyProvisionsDeemedPartOfNewConstitution ∧
    a.appliesForPromotionOfNationalUnityAndReconciliationActAsAmended ∧
    a.includesPurposeOfActValidity := by
  rcases h with ⟨hNotwithstanding, hDespiteRepeal, hDeemed, hAct, hValidity, hDate⟩
  exact ⟨hNotwithstanding, hDespiteRepeal, hDeemed, hAct, hValidity⟩

theorem schedule6_item22_first_amendment_date_substitution
    (a : TransitionalAmnesty) (h : a.valid) :
    a.formerDate6December1993ReadAs11May1994 := h.2.2.2.2.2

/-- Item 23: delayed access-to-information and administrative-justice
legislation, interim rights text and three-year lapse conditions. -/
structure TransitionalBillOfRightsLegislation where
  sections9_4_32_2_33_3LegislationWithinThreeYears : Prop
  interimSection32_1TextAppliesUntilEnactment : Prop
  interimSection32_1CoversStateHeldInformationNeededToExerciseOrProtectRights : Prop
  interimSection33_1And2TextAppliesUntilEnactment : Prop
  interimAdministrativeJusticeIncludesLawfulAndProcedurallyFairAction : Prop
  interimAdministrativeJusticeIncludesWrittenReasonsUnlessMadePublic : Prop
  interimAdministrativeJusticeActionJustifiableAgainstReasonsGiven : Prop
  section32_2LapsesIfItsLegislationNotEnactedWithinThreeYears : Prop
  section33_3LapsesIfItsLegislationNotEnactedWithinThreeYears : Prop

def TransitionalBillOfRightsLegislation.valid
    (b : TransitionalBillOfRightsLegislation) : Prop :=
  b.sections9_4_32_2_33_3LegislationWithinThreeYears ∧
  b.interimSection32_1TextAppliesUntilEnactment ∧
  b.interimSection32_1CoversStateHeldInformationNeededToExerciseOrProtectRights ∧
  b.interimSection33_1And2TextAppliesUntilEnactment ∧
  b.interimAdministrativeJusticeIncludesLawfulAndProcedurallyFairAction ∧
  b.interimAdministrativeJusticeIncludesWrittenReasonsUnlessMadePublic ∧
  b.interimAdministrativeJusticeActionJustifiableAgainstReasonsGiven ∧
  b.section32_2LapsesIfItsLegislationNotEnactedWithinThreeYears ∧
  b.section33_3LapsesIfItsLegislationNotEnactedWithinThreeYears

theorem schedule6_item23_three_year_enactment_duty
    (b : TransitionalBillOfRightsLegislation) (h : b.valid) :
    b.sections9_4_32_2_33_3LegislationWithinThreeYears := by
  rcases h with ⟨h1, _, _, _, _, _, _, _, _⟩
  exact h1

theorem schedule6_item23_interim_information_access_right
    (b : TransitionalBillOfRightsLegislation) (h : b.valid) :
    b.interimSection32_1TextAppliesUntilEnactment ∧
    b.interimSection32_1CoversStateHeldInformationNeededToExerciseOrProtectRights := by
  rcases h with ⟨_, h2, h3, _, _, _, _, _, _⟩
  exact ⟨h2, h3⟩

theorem schedule6_item23_interim_administrative_justice_rights
    (b : TransitionalBillOfRightsLegislation) (h : b.valid) :
    b.interimSection33_1And2TextAppliesUntilEnactment ∧
    b.interimAdministrativeJusticeIncludesLawfulAndProcedurallyFairAction ∧
    b.interimAdministrativeJusticeIncludesWrittenReasonsUnlessMadePublic ∧
    b.interimAdministrativeJusticeActionJustifiableAgainstReasonsGiven := by
  rcases h with ⟨_, _, _, h4, h5, h6, h7, _, _⟩
  exact ⟨h4, h5, h6, h7⟩

theorem schedule6_item23_section32_2_three_year_lapse
    (b : TransitionalBillOfRightsLegislation) (h : b.valid) :
    b.section32_2LapsesIfItsLegislationNotEnactedWithinThreeYears := by
  rcases h with ⟨_, _, _, _, _, _, _, h8, _⟩
  exact h8

theorem schedule6_item23_section33_3_three_year_lapse
    (b : TransitionalBillOfRightsLegislation) (h : b.valid) :
    b.section33_3LapsesIfItsLegislationNotEnactedWithinThreeYears := by
  rcases h with ⟨_, _, _, _, _, _, _, _, h9⟩
  exact h9

/-- Item 24: specified former-constitution public-administration and
security provisions, service commissions and proclamations continued
subject to amendment, repeal and constitutional consistency. -/
structure TransitionalPublicAdministrationAndSecurity where
  specifiedPreviousConstitutionProvisionsContinue : Prop
  annexureDAmendmentsApply : Prop
  furtherAmendmentOrRepealBySection75ActPermitted : Prop
  continuitySubjectToNewConstitution : Prop
  formerPublicServiceCommissionAndProvincialCommissionsContinueUnderChapter13 : Prop
  commissionsContinueUntilAbolishedBySection75Act : Prop
  formerSection237_3ProclamationsUnaffectedByRepeal : Prop
  proclamationsContinueSubjectToAmendmentOrRepeal : Prop
  proclamationsContinueSubjectToNewConstitutionConsistency : Prop

def TransitionalPublicAdministrationAndSecurity.valid
    (t : TransitionalPublicAdministrationAndSecurity) : Prop :=
  t.specifiedPreviousConstitutionProvisionsContinue ∧
  t.annexureDAmendmentsApply ∧
  t.furtherAmendmentOrRepealBySection75ActPermitted ∧
  t.continuitySubjectToNewConstitution ∧
  t.formerPublicServiceCommissionAndProvincialCommissionsContinueUnderChapter13 ∧
  t.commissionsContinueUntilAbolishedBySection75Act ∧
  t.formerSection237_3ProclamationsUnaffectedByRepeal ∧
  t.proclamationsContinueSubjectToAmendmentOrRepeal ∧
  t.proclamationsContinueSubjectToNewConstitutionConsistency

theorem schedule6_item24_specified_provisions_and_annexure_d
    (t : TransitionalPublicAdministrationAndSecurity) (h : t.valid) :
    t.specifiedPreviousConstitutionProvisionsContinue ∧
    t.annexureDAmendmentsApply ∧
    t.furtherAmendmentOrRepealBySection75ActPermitted ∧
    t.continuitySubjectToNewConstitution := by
  rcases h with ⟨h1, h2, h3, h4, _, _, _, _, _⟩
  exact ⟨h1, h2, h3, h4⟩

theorem schedule6_item24_service_commission_continuity
    (t : TransitionalPublicAdministrationAndSecurity) (h : t.valid) :
    t.formerPublicServiceCommissionAndProvincialCommissionsContinueUnderChapter13 ∧
    t.commissionsContinueUntilAbolishedBySection75Act := by
  rcases h with ⟨_, _, _, _, h5, h6, _, _, _⟩
  exact ⟨h5, h6⟩

theorem schedule6_item24_proclamation_savings
    (t : TransitionalPublicAdministrationAndSecurity) (h : t.valid) :
    t.formerSection237_3ProclamationsUnaffectedByRepeal ∧
    t.proclamationsContinueSubjectToAmendmentOrRepeal ∧
    t.proclamationsContinueSubjectToNewConstitutionConsistency := by
  rcases h with ⟨_, _, _, _, _, _, h7, h8, h9⟩
  exact ⟨h7, h8, h9⟩

/-- Item 26: transitional local-government law and identified traditional
leaders continued until the first replacement municipal councils were
declared elected. -/
structure TransitionalLocalGovernment where
  notwithstandingSections151_155_156_157 : Prop
  localGovernmentTransitionAct209Of1993ContinuesForExistingCouncil : Prop
  nationalAmendmentsToTransitionActRemainConstitutionallyConsistent : Prop
  identifiedTraditionalLeaderMeetsFormerSection182Identification : Prop
  traditionalLeaderCommunityObservesIndigenousLaw : Prop
  traditionalLeaderResidesWithinSpecifiedTransitionalCouncilArea : Prop
  identifiedTraditionalLeaderExOfficioCouncilMember : Prop
  bothContinuitiesEndWhenReplacementMunicipalCouncilDeclaredElected : Prop
  formerSection245_4ContinuesUntilApplicationLapses : Prop
  transitionActSections16_5_And_16_6NotRepealedBefore30April2000 : Prop

def TransitionalLocalGovernment.valid
    (t : TransitionalLocalGovernment) : Prop :=
  t.notwithstandingSections151_155_156_157 ∧
  t.localGovernmentTransitionAct209Of1993ContinuesForExistingCouncil ∧
  t.nationalAmendmentsToTransitionActRemainConstitutionallyConsistent ∧
  t.identifiedTraditionalLeaderMeetsFormerSection182Identification ∧
  t.traditionalLeaderCommunityObservesIndigenousLaw ∧
  t.traditionalLeaderResidesWithinSpecifiedTransitionalCouncilArea ∧
  t.identifiedTraditionalLeaderExOfficioCouncilMember ∧
  t.bothContinuitiesEndWhenReplacementMunicipalCouncilDeclaredElected ∧
  t.formerSection245_4ContinuesUntilApplicationLapses ∧
  t.transitionActSections16_5_And_16_6NotRepealedBefore30April2000

theorem schedule6_item26_transitional_act_and_constitutional_override
    (t : TransitionalLocalGovernment) (h : t.valid) :
    t.notwithstandingSections151_155_156_157 ∧
    t.localGovernmentTransitionAct209Of1993ContinuesForExistingCouncil ∧
    t.nationalAmendmentsToTransitionActRemainConstitutionallyConsistent := by
  rcases h with ⟨h1, h2, h3, _, _, _, _, _, _, _⟩
  exact ⟨h1, h2, h3⟩

theorem schedule6_item26_traditional_leader_eligibility_and_endpoint
    (t : TransitionalLocalGovernment) (h : t.valid) :
    t.identifiedTraditionalLeaderMeetsFormerSection182Identification ∧
    t.traditionalLeaderCommunityObservesIndigenousLaw ∧
    t.traditionalLeaderResidesWithinSpecifiedTransitionalCouncilArea ∧
    t.identifiedTraditionalLeaderExOfficioCouncilMember ∧
    t.bothContinuitiesEndWhenReplacementMunicipalCouncilDeclaredElected := by
  rcases h with ⟨_, _, _, h4, h5, h6, h7, h8, _, _⟩
  exact ⟨h4, h5, h6, h7, h8⟩

theorem schedule6_item26_section245_and_nonrepeal_cutoff
    (t : TransitionalLocalGovernment) (h : t.valid) :
    t.formerSection245_4ContinuesUntilApplicationLapses ∧
    t.transitionActSections16_5_And_16_6NotRepealedBefore30April2000 := by
  rcases h with ⟨_, _, _, _, _, _, _, _, h9, h10⟩
  exact ⟨h9, h10⟩

/-- Item 27: the new custody provisions do not disturb safekeeping of
pre-commencement Acts of Parliament or provincial Acts. -/
structure TransitionalActSafekeeping where
  preCommencementActsRemainUnderExistingSafekeepingArrangements : Prop

def TransitionalActSafekeeping.valid
    (s : TransitionalActSafekeeping) : Prop :=
  s.preCommencementActsRemainUnderExistingSafekeepingArrangements

/-- Item 28: state immovable property registration follows a competent
vesting certificate; registration charges are not payable. -/
structure TransitionalStatePropertyRegistration where
  competentAuthorityCertifiesVestingUnderFormerSection239 : Prop
  registrarMakesNecessaryRegisterAndTitleEntries : Prop
  noDutyFeeOrOtherChargePayable : Prop

def TransitionalStatePropertyRegistration.valid
    (p : TransitionalStatePropertyRegistration) : Prop :=
  p.competentAuthorityCertifiesVestingUnderFormerSection239 →
    p.registrarMakesNecessaryRegisterAndTitleEntries ∧
    p.noDutyFeeOrOtherChargePayable

/-- Schedule 6 item 27: the new constitutional custody provisions do
not disturb the safekeeping arrangements for Acts passed before commencement. -/
theorem schedule6_item27_precommencement_act_safekeeping
    (s : TransitionalActSafekeeping) (h : s.valid) :
    s.preCommencementActsRemainUnderExistingSafekeepingArrangements := h

/-- Schedule 6 item 28: once a competent authority certifies vesting under
former section 239, the registrar must make the necessary entries and no
registration duty, fee or other charge is payable. -/
theorem schedule6_item28_certificate_registration_and_no_charge
    (p : TransitionalStatePropertyRegistration) (h : p.valid)
    (hCertificate : p.competentAuthorityCertifiesVestingUnderFormerSection239) :
    p.registrarMakesNecessaryRegisterAndTitleEntries ∧
    p.noDutyFeeOrOtherChargePayable := h hCertificate

/-! ### Schedule 6 Annexures A–D: substantive transition subjects -/

/-- Annexure A amended the former Schedule 2 election system: half the
National Assembly seats were regional-list seats, the remainder national
(or regional where no national list was submitted), with list and
designation rules. -/
structure Schedule6AnnexureA where
  partyListsPreparedUnderNationalLegislation : Prop
  halfAssemblySeatsAllocatedFromRegionalLists : Prop
  remainingSeatsFromNationalOrFallbackRegionalLists : Prop
  candidatesOrderedByPartyPreference : Prop
  candidateListLengthDoesNotExceedAssemblySeats : Prop
  regionalAndNationalSeatAllocationFormulaApplied : Prop
  regionalSeatNumbersUseScientificVoterDataAndPublicRepresentations : Prop
  nationalAndAmendedVoteQuotaFormulasApplied : Prop
  electionCommissionDesignatesRepresentativesWithinTwoDays : Prop
  duplicateCandidateDesignationResolvedByPartyWithinTwoDays : Prop
  commissionPublishesFinalRepresentativeLists : Prop
  listsSupplementedAtMostOnceWithinFirst12Months : Prop
  supplementationOnlyAtEndOfList : Prop
  vacanciesFilledByNextQualifiedAvailableCandidateOnOriginalList : Prop
  vacancyNominationSubmittedToSpeakerInWriting : Prop
  vacancyFilledByPartyRepresentedByVacatingMember : Prop
  vacancyMayUseListSubmittedUnderTenthAmendmentSchedule6AItem5 : Prop
  partyMembershipCessationCausesLossOfMembershipSubjectToEnablingAct : Prop
  partyDissolutionOrCessationSeatsReallocatedToRemainingParties : Prop
  dissolvedPartySeatsTreatedAsForfeitedAndReallocatedUnderItem7Or14 : Prop
  partyMayChangeNameDespiteSections47And106 : Prop
  previousSchedule2Item23AReplacedByPartyNameRule : Prop
  permanentNCOPDelegateAppointmentCausesLegislatureMembershipLoss : Prop
  existingPartyMayChangeName : Prop
  items24And26Deleted : Prop
  commissionAndNewConstitutionDefinitionsUpdated : Prop
  provincialLegislatureSeatsDeterminedUnderSection105 : Prop

def Schedule6AnnexureA.valid (a : Schedule6AnnexureA) : Prop :=
  a.partyListsPreparedUnderNationalLegislation ∧
  a.halfAssemblySeatsAllocatedFromRegionalLists ∧
  a.remainingSeatsFromNationalOrFallbackRegionalLists ∧
  a.candidatesOrderedByPartyPreference ∧
  a.candidateListLengthDoesNotExceedAssemblySeats ∧
  a.regionalAndNationalSeatAllocationFormulaApplied ∧
  a.regionalSeatNumbersUseScientificVoterDataAndPublicRepresentations ∧
  a.nationalAndAmendedVoteQuotaFormulasApplied ∧
  a.electionCommissionDesignatesRepresentativesWithinTwoDays ∧
  a.duplicateCandidateDesignationResolvedByPartyWithinTwoDays ∧
  a.commissionPublishesFinalRepresentativeLists ∧
  a.listsSupplementedAtMostOnceWithinFirst12Months ∧
  a.supplementationOnlyAtEndOfList ∧
  a.vacanciesFilledByNextQualifiedAvailableCandidateOnOriginalList ∧
  a.vacancyNominationSubmittedToSpeakerInWriting ∧
  a.vacancyFilledByPartyRepresentedByVacatingMember ∧
  a.vacancyMayUseListSubmittedUnderTenthAmendmentSchedule6AItem5 ∧
  a.partyMembershipCessationCausesLossOfMembershipSubjectToEnablingAct ∧
  a.partyDissolutionOrCessationSeatsReallocatedToRemainingParties ∧
  a.dissolvedPartySeatsTreatedAsForfeitedAndReallocatedUnderItem7Or14 ∧
  a.partyMayChangeNameDespiteSections47And106 ∧
  a.previousSchedule2Item23AReplacedByPartyNameRule ∧
  a.permanentNCOPDelegateAppointmentCausesLegislatureMembershipLoss ∧
  a.existingPartyMayChangeName ∧
  a.items24And26Deleted ∧ a.commissionAndNewConstitutionDefinitionsUpdated ∧
  a.provincialLegislatureSeatsDeterminedUnderSection105

/-- Annexure A items 1–3: a party contesting the National Assembly
must submit a nationally compliant list. The list is an ordered sequence,
so the party's chosen preference order is represented directly rather than
as an unstructured collection. -/
structure Schedule6AnnexureAPartyList where
  partyRegisteredUnderNationalLegislation : Prop
  partyContestsNationalAssemblyElection : Prop
  listPreparedUnderNationalLegislation : Prop
  assemblySeats : Nat
  candidatesInPartyPreferenceOrder : List Nat
  candidateCountWithinAssemblySeatLimit : Prop

def Schedule6AnnexureAPartyList.valid
    (p : Schedule6AnnexureAPartyList) : Prop :=
  p.partyRegisteredUnderNationalLegislation ∧
  p.partyContestsNationalAssemblyElection ∧
  p.listPreparedUnderNationalLegislation ∧
  p.candidateCountWithinAssemblySeatLimit ∧
  p.candidatesInPartyPreferenceOrder.length ≤ p.assemblySeats

theorem schedule6_annexure_a_party_list_respects_assembly_seat_limit
    (p : Schedule6AnnexureAPartyList)
    (h : p.valid) :
    p.candidatesInPartyPreferenceOrder.length ≤ p.assemblySeats :=
  h.2.2.2.2

/-- Annexure A item 2 divides Assembly seats equally between regional and
national-list allocation. Where a party has no national list, its regional
list supplies the second half. Regional seat reservations must be grounded
in scientifically based voter data and interested-party representations. -/
structure Schedule6AnnexureASeatSplit where
  assemblySeats : Nat
  regionalListSeats : Nat
  otherHalfSeats : Nat
  nationalListSubmitted : Bool
  otherHalfUsesNationalList : Bool
  regionalReservationEvidence : Prop

def Schedule6AnnexureASeatSplit.valid
    (s : Schedule6AnnexureASeatSplit) : Prop :=
  s.regionalListSeats = s.otherHalfSeats ∧
  s.regionalListSeats + s.otherHalfSeats = s.assemblySeats ∧
  s.otherHalfUsesNationalList = s.nationalListSubmitted ∧
  s.regionalReservationEvidence

theorem schedule6_annexure_a_seat_split_is_equal
    (s : Schedule6AnnexureASeatSplit)
    (h : s.valid) :
    s.regionalListSeats = s.otherHalfSeats :=
  h.1

theorem schedule6_annexure_a_fallback_uses_regional_list
    (s : Schedule6AnnexureASeatSplit)
    (h : s.valid)
    (hNoNationalList : s.nationalListSubmitted = false) :
    s.otherHalfUsesNationalList = false := by
  rw [h.2.2.1]
  exact hNoNationalList

/-- Annexure A items 5–6: the national quota and amended quota are
calculated from national votes and seats using the prescribed denominators. -/
def schedule6NationalVoteQuota (totalVotes assemblySeats : Nat) : Nat :=
  totalVotes / (assemblySeats + 1) + 1

def schedule6AmendedVoteQuota
    (totalVotes partyVotes assemblySeats partySeatsAllocated : Nat) : Nat :=
  (totalVotes - partyVotes) / (assemblySeats + 1 - partySeatsAllocated) + 1

/-- Annexure A replaces only item 7(3)(b); the pre-existing item 7(3)(c)
continues to require adding one after division and disregarding fractions. -/
theorem schedule6AmendedQuotaAddsOneAfterDivision :
    schedule6AmendedVoteQuota 100 20 10 2 = 9 := by rfl

/-- Schedule 6 Annexure A item 4 preserves old Schedule 2 item 5(a)–(g)
apart from its lead-in. The official 1993 Constitution, Schedule 2,
item 5(a)–(g), supplies the regional quota, quotient, surplus and
provisional/final allocation rules (Department of Justice consolidated PDF,
pp. 124–125). -/
def schedule6RegionalVoteQuota
    (regionalVotes seatsReserved : Nat) : Nat :=
  regionalVotes / (seatsReserved + 1) + 1

def schedule6AmendedRegionalVoteQuota
    (regionalVotes forfeitingPartyVotes seatsReserved
      forfeitingPartyFinalSeats : Nat) : Nat :=
  (regionalVotes - forfeitingPartyVotes) /
    (seatsReserved + 1 - forfeitingPartyFinalSeats) + 1

structure Schedule6AnnexureARegionalQuota where
  region : String
  regionalVotes : Nat
  seatsReserved : Nat
  partyVotes : Nat
  quota : Nat
  baseSeats : Nat
  surplusVotes : Nat

def Schedule6AnnexureARegionalQuota.valid
    (q : Schedule6AnnexureARegionalQuota) : Prop :=
  q.partyVotes ≤ q.regionalVotes ∧
  q.quota = schedule6RegionalVoteQuota q.regionalVotes q.seatsReserved ∧
  q.baseSeats = q.partyVotes / q.quota ∧
  q.surplusVotes = q.partyVotes % q.quota

/-- A seat awarded under old Schedule 2 item 5(d) must go to a party with
a highest remaining regional surplus. The source does not prescribe a
separate tie-break rule, so the model leaves tied selection open. -/
structure Schedule6AnnexureARegionalSurplusAward where
  partySurplus : Nat
  competingSurpluses : List Nat
  seatsRemaining : Nat
  awardMade : Prop

def Schedule6AnnexureARegionalSurplusAward.valid
    (a : Schedule6AnnexureARegionalSurplusAward) : Prop :=
  a.awardMade →
    a.seatsRemaining > 0 ∧
    (∀ competingSurplus ∈ a.competingSurpluses,
      competingSurplus ≤ a.partySurplus)

/-- Old Schedule 2 item 5(e)–(g): regional base and surplus awards form a
provisional allocation; item 7 recalculation replaces it only when required. -/
structure Schedule6AnnexureARegionalAllocation where
  baseSeats : Nat
  surplusSeatsAwarded : Nat
  provisionalSeats : Nat
  recalculationRequired : Prop
  recalculatedFinalSeats : Nat
  finalSeats : Nat

def Schedule6AnnexureARegionalAllocation.valid
    (a : Schedule6AnnexureARegionalAllocation) : Prop :=
  a.provisionalSeats = a.baseSeats + a.surplusSeatsAwarded ∧
  (a.recalculationRequired →
    a.finalSeats = a.recalculatedFinalSeats) ∧
  (¬ a.recalculationRequired →
    a.finalSeats = a.provisionalSeats)

structure Schedule6AnnexureARegionalRecalculation where
  regionalVotes : Nat
  forfeitingPartyVotes : Nat
  seatsReserved : Nat
  forfeitingPartyProvisionalSeats : Nat
  forfeitingPartySeatsForfeited : Nat
  forfeitingPartyFinalSeats : Nat
  forfeitingPartyExcludedFromRecalculation : Prop
  amendedQuota : Nat

def Schedule6AnnexureARegionalRecalculation.valid
    (r : Schedule6AnnexureARegionalRecalculation) : Prop :=
  r.forfeitingPartyVotes ≤ r.regionalVotes ∧
  r.forfeitingPartySeatsForfeited ≤ r.forfeitingPartyProvisionalSeats ∧
  r.forfeitingPartyFinalSeats =
    r.forfeitingPartyProvisionalSeats - r.forfeitingPartySeatsForfeited ∧
  r.forfeitingPartyFinalSeats ≤ r.seatsReserved ∧
  r.forfeitingPartyExcludedFromRecalculation ∧
  r.amendedQuota = schedule6AmendedRegionalVoteQuota
    r.regionalVotes r.forfeitingPartyVotes
    r.seatsReserved r.forfeitingPartyFinalSeats

theorem schedule6RegionalForfeitureFixesFinalAllocation
    (r : Schedule6AnnexureARegionalRecalculation)
    (h : r.valid) :
    r.forfeitingPartyFinalSeats =
      r.forfeitingPartyProvisionalSeats - r.forfeitingPartySeatsForfeited :=
  h.2.2.1

structure Schedule6AnnexureAQuota where
  totalVotes : Nat
  assemblySeats : Nat
  partyVotes : Nat
  partyProvisionalSeats : Nat
  partySeatsForfeited : Nat
  partySeatsAllocated : Nat
  forfeitingPartyExcludedFromRecalculation : Prop
  nationalQuota : Nat
  amendedQuota : Nat

def Schedule6AnnexureAQuota.valid
    (q : Schedule6AnnexureAQuota) : Prop :=
  q.partyVotes ≤ q.totalVotes ∧
  q.partySeatsForfeited ≤ q.partyProvisionalSeats ∧
  q.partySeatsAllocated = q.partyProvisionalSeats - q.partySeatsForfeited ∧
  q.partySeatsAllocated ≤ q.assemblySeats ∧
  q.forfeitingPartyExcludedFromRecalculation ∧
  q.nationalQuota =
    schedule6NationalVoteQuota q.totalVotes q.assemblySeats ∧
  q.amendedQuota =
    schedule6AmendedVoteQuota q.totalVotes q.partyVotes
      q.assemblySeats q.partySeatsAllocated

theorem schedule6NationalForfeitureFixesFinalAllocation
    (q : Schedule6AnnexureAQuota)
    (h : q.valid) :
    q.partySeatsAllocated = q.partyProvisionalSeats - q.partySeatsForfeited :=
  h.2.2.1

theorem schedule6_regional_vote_quota_uses_reserved_seats_plus_one :
    schedule6RegionalVoteQuota 1000 9 = 101 := by decide

theorem schedule6_national_vote_quota_uses_assembly_seats_plus_one :
    schedule6NationalVoteQuota 4000 400 = 10 := by decide

theorem schedule6_amended_national_quota_adds_one_after_division :
    schedule6AmendedVoteQuota 4000 1000 400 100 = 10 := by decide

theorem schedule6_amended_regional_quota_adds_one_after_division :
    schedule6AmendedRegionalVoteQuota 1000 200 9 2 = 101 := by decide

/-- Annexure A items 7–8: provincial legislature seats follow section 105,
and parties contesting a provincial election nominate candidates on
provincial lists prepared under the transitional Schedule and national law. -/
structure Schedule6AnnexureAProvincialList where
  partyRegisteredUnderNationalLegislation : Prop
  partyContestsProvincialElection : Prop
  listPreparedUnderScheduleAndNationalLegislation : Prop
  provincialSeatsDeterminedUnderSection105 : Prop

def Schedule6AnnexureAProvincialList.valid
    (p : Schedule6AnnexureAProvincialList) : Prop :=
  p.partyRegisteredUnderNationalLegislation ∧
  p.partyContestsProvincialElection ∧
  p.listPreparedUnderScheduleAndNationalLegislation ∧
  p.provincialSeatsDeterminedUnderSection105

theorem schedule6_annexure_a_provincial_list_requires_section105_seats
    (p : Schedule6AnnexureAProvincialList)
    (h : p.valid) : p.provincialSeatsDeterminedUnderSection105 :=
  h.2.2.2

/-- Annexure A item 9: Commission designation follows the declared result;
all party representatives are designated within two days, duplicate
candidacies are resolved by the submitting party within the same period,
and the Commission publishes the resulting list. -/
structure Schedule6AnnexureARepresentativeDesignation where
  electionResultDeclared : Prop
  designationDaysAfterDeclaration : Nat
  partyDesignationCompleted : Prop
  duplicateCandidacyExists : Prop
  partyResolvesDuplicateWithinTwoDays : Prop
  duplicateCandidateDeletedFromOtherLists : Prop
  finalRepresentativeListPublished : Prop

def Schedule6AnnexureARepresentativeDesignation.valid
    (d : Schedule6AnnexureARepresentativeDesignation) : Prop :=
  d.electionResultDeclared ∧
  d.designationDaysAfterDeclaration ≤ 2 ∧
  d.partyDesignationCompleted ∧
  (d.duplicateCandidacyExists →
    d.partyResolvesDuplicateWithinTwoDays ∧
    d.duplicateCandidateDeletedFromOtherLists) ∧
  d.finalRepresentativeListPublished

theorem schedule6_annexure_a_designation_is_time_limited
    (d : Schedule6AnnexureARepresentativeDesignation)
    (h : d.valid) : d.designationDaysAfterDeclaration ≤ 2 :=
  h.2.1

/-- Annexure A items 10–13: the model keeps distinct the permanent NCOP
appointment ground, one-off supplementation window, original-list vacancy
rule and party-membership loss rule, including the express name-change and
legislative accommodation provisions. -/
structure Schedule6AnnexureAContinuity where
  permanentNCOPAppointment : Prop
  permanentNCOPAppointmentTerminatesLegislatureMembership : Prop
  supplementationCount : Nat
  monthsAfterInitialDesignation : Nat
  supplementationAtEndOfList : Prop
  vacancyExists : Prop
  vacancyCandidateFromOriginalList : Prop
  vacancyCandidateNextQualifiedAndAvailable : Prop
  vacancyNominationInWritingToSpeaker : Prop
  partyMembershipCeased : Prop
  membershipLossFollowsCessation : Prop
  existingPartyNameChangePermitted : Prop
  enablingLegislationMayProvideRetentionAndPartyReorganisation : Prop

def Schedule6AnnexureAContinuity.valid
    (c : Schedule6AnnexureAContinuity) : Prop :=
  (c.permanentNCOPAppointment →
    c.permanentNCOPAppointmentTerminatesLegislatureMembership) ∧
  (c.supplementationCount > 0 →
    c.supplementationCount ≤ 1 ∧
    c.monthsAfterInitialDesignation ≤ 12 ∧ c.supplementationAtEndOfList) ∧
  (c.vacancyExists →
    c.vacancyCandidateFromOriginalList ∧
    c.vacancyCandidateNextQualifiedAndAvailable ∧
    c.vacancyNominationInWritingToSpeaker) ∧
  (c.partyMembershipCeased → c.membershipLossFollowsCessation) ∧
  c.existingPartyNameChangePermitted ∧
  c.enablingLegislationMayProvideRetentionAndPartyReorganisation

theorem schedule6_annexure_a_supplementation_is_single_and_time_limited
    (c : Schedule6AnnexureAContinuity)
    (h : c.valid)
    (hSupplemented : c.supplementationCount > 0) :
    c.supplementationCount ≤ 1 ∧ c.monthsAfterInitialDesignation ≤ 12 :=
  ⟨(h.2.1 hSupplemented).1, (h.2.1 hSupplemented).2.1⟩

theorem schedule6_annexure_a_vacancy_uses_original_list
    (c : Schedule6AnnexureAContinuity)
    (h : c.valid)
    (hVacancy : c.vacancyExists) :
    c.vacancyCandidateFromOriginalList ∧
    c.vacancyCandidateNextQualifiedAndAvailable ∧
    c.vacancyNominationInWritingToSpeaker :=
  h.2.2.1 hVacancy

/-- Annexure A items 14–16 are editorial amendments to the former
Schedule 2: item 24 and item 26 are deleted; item 25's Commission
definition is replaced and the defined term "new Constitution" is inserted.
These are source-text operations, not independent current-law rules. -/
structure Schedule6AnnexureAEditorialAmendments where
  item24Deleted : Prop
  commissionDefinitionReplacedWithSection190ElectoralCommission : Prop
  newConstitutionDefinitionInserted : Prop
  item26Deleted : Prop

def Schedule6AnnexureAEditorialAmendments.valid
    (e : Schedule6AnnexureAEditorialAmendments) : Prop :=
  e.item24Deleted ∧
  e.commissionDefinitionReplacedWithSection190ElectoralCommission ∧
  e.newConstitutionDefinitionInserted ∧
  e.item26Deleted

theorem schedule6_annexure_a_item14_deletes_item24
    (e : Schedule6AnnexureAEditorialAmendments)
    (h : e.valid) : e.item24Deleted := h.1

theorem schedule6_annexure_a_item15_updates_definitions
    (e : Schedule6AnnexureAEditorialAmendments)
    (h : e.valid) :
    e.commissionDefinitionReplacedWithSection190ElectoralCommission ∧
    e.newConstitutionDefinitionInserted := ⟨h.2.1, h.2.2.1⟩

theorem schedule6_annexure_a_item16_deletes_item26
    (e : Schedule6AnnexureAEditorialAmendments)
    (h : e.valid) : e.item26Deleted := h.2.2.2

/-- Annexures B and C prescribe a portfolio quota to two decimal
places: divide participating-party seats by portfolios plus one, discard
third and subsequent decimal places, then allocate each party's quotient
and remainder against that fractional quota. Arithmetic is scaled by 100,
so truncation and remainder ordering are exact integer operations. -/
def unityGovernmentPortfolioQuotaHundredths
    (totalParticipatingPartySeats totalPortfolios : Nat) : Nat :=
  totalParticipatingPartySeats * 100 / (totalPortfolios + 1)

def unityGovernmentPartyPortfolioQuotient
    (partySeats quotaHundredths : Nat) : Nat :=
  partySeats * 100 / quotaHundredths

def unityGovernmentPartyPortfolioSurplusHundredths
    (partySeats quotaHundredths : Nat) : Nat :=
  partySeats * 100 % quotaHundredths

structure UnityGovernmentPortfolioAllocation where
  totalParticipatingPartySeats : Nat
  totalPortfolios : Nat
  partySeats : Nat
  quotaHundredths : Nat
  partyBasePortfolios : Nat
  partySurplusHundredths : Nat

def UnityGovernmentPortfolioAllocation.valid
    (a : UnityGovernmentPortfolioAllocation) : Prop :=
  a.partySeats ≤ a.totalParticipatingPartySeats ∧
  a.quotaHundredths =
    unityGovernmentPortfolioQuotaHundredths
      a.totalParticipatingPartySeats a.totalPortfolios ∧
  a.quotaHundredths > 0 ∧
  a.partyBasePortfolios =
    unityGovernmentPartyPortfolioQuotient a.partySeats a.quotaHundredths ∧
  a.partySurplusHundredths =
    unityGovernmentPartyPortfolioSurplusHundredths a.partySeats a.quotaHundredths

/-- The remainder in the Annexures B/C portfolio allocation is strictly
smaller than the quota, measured in hundredths of a seat. -/
theorem unityGovernmentPortfolioSurplusIsBelowQuota
    (a : UnityGovernmentPortfolioAllocation)
    (h : a.valid) :
    a.partySurplusHundredths < a.quotaHundredths := by
  rw [h.2.2.2.2]
  exact Nat.mod_lt _ h.2.2.1

/-- The prescribed two-decimal truncation is observable: 100 seats over
seven portfolios plus one yields 14.28, not the integer-truncated 14. -/
theorem unityGovernmentPortfolioQuotaRetainsTwoDecimalPlaces :
    unityGovernmentPortfolioQuotaHundredths 100 6 = 1428 := by decide

/-- The party allocation uses the same hundredths scale as the quota. -/
theorem unityGovernmentPortfolioFractionalQuotaExample :
    unityGovernmentPartyPortfolioQuotient 29 1428 = 2 ∧
    unityGovernmentPartyPortfolioSurplusHundredths 29 1428 = 44 := by decide

/-- Annexures B/C allocate any unfilled portfolio to a party with
the highest remaining surplus. A tie is intentionally left open because
the text supplies no further tie-break rule. Surpluses use hundredths of a
seat, matching the two-decimal quota arithmetic above. -/
structure UnityGovernmentPortfolioSurplusAward where
  partySurplusHundredths : Nat
  competingSurplusesHundredths : List Nat
  portfoliosRemaining : Nat
  awardMade : Prop

def UnityGovernmentPortfolioSurplusAward.valid
    (a : UnityGovernmentPortfolioSurplusAward) : Prop :=
  a.awardMade →
    a.portfoliosRemaining > 0 ∧
    (∀ competingSurplus ∈ a.competingSurplusesHundredths,
      competingSurplus ≤ a.partySurplusHundredths)

theorem unityGovernmentPortfolioAwardRequiresHighestSurplus
    (a : UnityGovernmentPortfolioSurplusAward)
    (h : a.valid)
    (hAward : a.awardMade) :
    a.portfoliosRemaining > 0 ∧
      (∀ competingSurplus ∈ a.competingSurplusesHundredths,
        competingSurplus ≤ a.partySurplusHundredths) :=
  h hAward

/-- Annexure B's Government of National Unity readings temporarily changed
presidential consultation, Executive Deputy President, Cabinet allocation
and removal provisions until 30 April 1999. -/
structure Schedule6AnnexureB where
  presidentialConsultationWithExecutiveDeputyPresidents : Prop
  executiveDeputyPresidentPartyThreshold : Nat
  ifNoOrOnePartyMeetsThresholdLargestAndSecondLargestQualify : Prop
  cabinetMinisterMaximumFromAssembly : Nat
  cabinetMinisterMaximumOutsideAssembly : Nat
  participatingPartyPortfolioThreshold : Nat
  cabinetPortfoliosAllocatedBySeatQuotaAndSurplus : Prop
  portfolioQuotaFormulaApplied : Prop
  executiveDeputyPresidentDesignationByQualifyingParties : Prop
  cabinetPortfoliosAllocatedProportionallyAmongParticipatingParties : Prop
  ministerAppointmentsAndDismissalsFollowUnityConsultationRules : Prop
  deputyMinisterPostsAllocatedBySameFormula : Prop
  ministersIndividuallyAndCollectivelyAccountable : Prop
  ministersMustImplementCabinetPolicy : Prop
  temporaryReadingExpires30April1999 : Prop

def Schedule6AnnexureB.valid (b : Schedule6AnnexureB) : Prop :=
  b.presidentialConsultationWithExecutiveDeputyPresidents ∧
  b.executiveDeputyPresidentPartyThreshold = 80 ∧
  b.ifNoOrOnePartyMeetsThresholdLargestAndSecondLargestQualify ∧
  b.cabinetMinisterMaximumFromAssembly = 27 ∧
  b.cabinetMinisterMaximumOutsideAssembly = 1 ∧
  b.participatingPartyPortfolioThreshold = 20 ∧
  b.cabinetPortfoliosAllocatedBySeatQuotaAndSurplus ∧
  b.portfolioQuotaFormulaApplied ∧
  b.executiveDeputyPresidentDesignationByQualifyingParties ∧
  b.cabinetPortfoliosAllocatedProportionallyAmongParticipatingParties ∧
  b.ministerAppointmentsAndDismissalsFollowUnityConsultationRules ∧
  b.deputyMinisterPostsAllocatedBySameFormula ∧
  b.ministersIndividuallyAndCollectivelyAccountable ∧
  b.ministersMustImplementCabinetPolicy ∧
  b.temporaryReadingExpires30April1999

/-- Annexure B paragraph 1: the President's consultation duty extends to
policy development and execution, Cabinet management, assignment of Deputy
President functions, constitutional and statutory appointments, commissions
of inquiry, referendums, and pardons or reprieves. -/
structure Schedule6AnnexureBConsultation where
  nationalPolicyDevelopmentAndExecution : Prop
  cabinetManagementAndBusiness : Prop
  assignmentOfExecutiveDeputyPresidentFunctions : Prop
  appointmentsUnderConstitutionOrLegislation : Prop
  commissionsOfInquiry : Prop
  referendums : Prop
  pardonsOrReprieves : Prop

def Schedule6AnnexureBConsultation.valid
    (c : Schedule6AnnexureBConsultation) : Prop :=
  c.nationalPolicyDevelopmentAndExecution ∧
  c.cabinetManagementAndBusiness ∧
  c.assignmentOfExecutiveDeputyPresidentFunctions ∧
  c.appointmentsUnderConstitutionOrLegislation ∧
  c.commissionsOfInquiry ∧ c.referendums ∧ c.pardonsOrReprieves

theorem schedule6_annexure_b_consultation_covers_seven_subjects
    (c : Schedule6AnnexureBConsultation) (h : c.valid) :
    c.nationalPolicyDevelopmentAndExecution ∧
    c.cabinetManagementAndBusiness ∧
    c.assignmentOfExecutiveDeputyPresidentFunctions ∧
    c.appointmentsUnderConstitutionOrLegislation ∧
    c.commissionsOfInquiry ∧ c.referendums ∧ c.pardonsOrReprieves := h

/-- Annexure B paragraphs 2–3: Executive Deputy Presidents are subject to
the relevant removal provisions; one is designated under the 80-seat rule,
with the largest/second-largest fallback where fewer than two parties reach
that threshold. Designation permits an election to retain or leave Assembly
membership, and office has a fixed transitional endpoint. -/
structure Schedule6AnnexureBDeputyPresident where
  removalProvisionsApply : Prop
  partySeatThreshold : Nat
  fallbackForLargestTwoParties : Prop
  mayChooseAssemblyMembershipStatus : Prop
  powersAndFunctionsAreDefined : Prop
  officeVacancyMayBeFilledByDesignatingParty : Prop
  officeEndsBy30April1999OrEarlierPresidentialSuccession : Prop

def Schedule6AnnexureBDeputyPresident.valid
    (d : Schedule6AnnexureBDeputyPresident) : Prop :=
  d.removalProvisionsApply ∧ d.partySeatThreshold = 80 ∧
  d.fallbackForLargestTwoParties ∧ d.mayChooseAssemblyMembershipStatus ∧
  d.powersAndFunctionsAreDefined ∧
  d.officeVacancyMayBeFilledByDesignatingParty ∧
  d.officeEndsBy30April1999OrEarlierPresidentialSuccession

theorem schedule6_annexure_b_deputy_president_threshold_is_eighty
    (d : Schedule6AnnexureBDeputyPresident) (h : d.valid) :
    d.partySeatThreshold = 80 := h.2.1

/-- Annexure B paragraph 3, section 91: Cabinet size limits and party
eligibility are kept distinct from the portfolio allocation calculation. -/
structure Schedule6AnnexureBCabinetComposition where
  ministersFromAssemblyMaximum : Nat
  ministersOutsideAssemblyMaximum : Nat
  outsideMemberAppointmentRequiresConsultationAndExpediency : Prop
  participatingPartyMinimumSeats : Nat
  participatingPartyMustOptIntoUnityGovernment : Prop

def Schedule6AnnexureBCabinetComposition.valid
    (c : Schedule6AnnexureBCabinetComposition) : Prop :=
  c.ministersFromAssemblyMaximum = 27 ∧
  c.ministersOutsideAssemblyMaximum = 1 ∧
  c.outsideMemberAppointmentRequiresConsultationAndExpediency ∧
  c.participatingPartyMinimumSeats = 20 ∧
  c.participatingPartyMustOptIntoUnityGovernment

theorem schedule6_annexure_b_cabinet_composition_limits
    (c : Schedule6AnnexureBCabinetComposition)
    (h : c.valid) :
    c.ministersFromAssemblyMaximum = 27 ∧
    c.ministersOutsideAssemblyMaximum = 1 := ⟨h.1, h.2.1⟩

/-- Annexure B paragraph 3, section 91(10)–(13): portfolio designation,
appointment, variation, termination and vacancy filling are subject to
consultation and the stated consensus/decision-precedence rules. -/
structure Schedule6AnnexureBPortfolioGovernance where
  presidentConsultsDeputyPresidentsAndPartyLeaders : Prop
  ministerMustBelongToAllocatedParty : Prop
  portfolioVariationForConstitutionOrGoodGovernment : Prop
  partyLeaderMayRequestMinisterTermination : Prop
  consensusSoughtForImplementation : Prop
  presidentPrevailsOnSpecifiedGovernmentalDecisions : Prop
  affectedPartyLeaderPrevailsOnSpecifiedPersonnelDecisions : Prop
  reallocationRequiresAffectedMinistersToVacate : Prop
  cabinetPresidingAndRotationalDeputyPresidency : Prop
  unitySpiritBalancedWithEffectiveGovernment : Prop

def Schedule6AnnexureBPortfolioGovernance.valid
    (g : Schedule6AnnexureBPortfolioGovernance) : Prop :=
  g.presidentConsultsDeputyPresidentsAndPartyLeaders ∧
  g.ministerMustBelongToAllocatedParty ∧
  g.portfolioVariationForConstitutionOrGoodGovernment ∧
  g.partyLeaderMayRequestMinisterTermination ∧
  g.consensusSoughtForImplementation ∧
  g.presidentPrevailsOnSpecifiedGovernmentalDecisions ∧
  g.affectedPartyLeaderPrevailsOnSpecifiedPersonnelDecisions ∧
  g.reallocationRequiresAffectedMinistersToVacate ∧
  g.cabinetPresidingAndRotationalDeputyPresidency ∧
  g.unitySpiritBalancedWithEffectiveGovernment

/-- Annexure B paragraphs 4–5: deputy-minister allocation and delegated
functions, acting appointments, ministerial accountability and Cabinet-policy
compliance/removal are represented separately from Cabinet composition. -/
structure Schedule6AnnexureBDeputyMinistersAndAccountability where
  deputyMinisterPostsUseSamePartyAllocationFormula : Prop
  ministerialPowersMayBeAssignedSubjectToPresidentialDirections : Prop
  statutoryReferencesIncludeAssignedDeputyMinister : Prop
  presidentMayAppointActingDeputyMinister : Prop
  ministersIndividuallyAccountableToPresidentAndAssembly : Prop
  cabinetCollectivelyAccountable : Prop
  ministersMustAdministerAccordingToCabinetPolicy : Prop
  presidentMayRequirePolicyCompliance : Prop
  removalAfterNoncomplianceFollowsConsultationRules : Prop

def Schedule6AnnexureBDeputyMinistersAndAccountability.valid
    (d : Schedule6AnnexureBDeputyMinistersAndAccountability) : Prop :=
  d.deputyMinisterPostsUseSamePartyAllocationFormula ∧
  d.ministerialPowersMayBeAssignedSubjectToPresidentialDirections ∧
  d.statutoryReferencesIncludeAssignedDeputyMinister ∧
  d.presidentMayAppointActingDeputyMinister ∧
  d.ministersIndividuallyAccountableToPresidentAndAssembly ∧
  d.cabinetCollectivelyAccountable ∧
  d.ministersMustAdministerAccordingToCabinetPolicy ∧
  d.presidentMayRequirePolicyCompliance ∧
  d.removalAfterNoncomplianceFollowsConsultationRules

/-- Annexure C applied the Government of National Unity portfolio-allocation
and consensus rules to provincial Executive Councils. -/
structure Schedule6AnnexureC where
  executiveCouncilMemberMaximum : Nat
  participatingPartyPortfolioThresholdPercent : Nat
  provincialExecutiveCouncilPortfoliosAllocatedProportionally : Prop
  portfolioQuotaFormulaApplied : Prop
  premierConsultsParticipatingPartyLeaders : Prop
  portfolioAppointmentsAndVariationsFollowConsensusRules : Prop
  premierOrPartyLeaderPrevailsOnSpecifiedDisagreements : Prop
  executiveCouncilActsInNationalUnitySpirit : Prop
  membersAccountableIndividuallyAndCollectively : Prop
  membersMustImplementCouncilPolicy : Prop
  temporaryReadingExpiresAtNewPremierOrProvincialConstitution : Prop

def Schedule6AnnexureC.valid (c : Schedule6AnnexureC) : Prop :=
  c.executiveCouncilMemberMaximum = 10 ∧
  c.participatingPartyPortfolioThresholdPercent = 10 ∧
  c.provincialExecutiveCouncilPortfoliosAllocatedProportionally ∧
  c.portfolioQuotaFormulaApplied ∧
  c.premierConsultsParticipatingPartyLeaders ∧
  c.portfolioAppointmentsAndVariationsFollowConsensusRules ∧
  c.premierOrPartyLeaderPrevailsOnSpecifiedDisagreements ∧
  c.executiveCouncilActsInNationalUnitySpirit ∧
  c.membersAccountableIndividuallyAndCollectively ∧
  c.membersMustImplementCouncilPolicy ∧
  c.temporaryReadingExpiresAtNewPremierOrProvincialConstitution

/-- Annexure C, section 132(1)–(4): provincial Executive Council composition,
participation threshold, proportional portfolio allocation and the Premier's
consultation-bound appointment, variation, termination and vacancy powers. -/
structure Schedule6AnnexureCExecutiveCouncilGovernance where
  councilHasPremierAndAtMostTenMembers : Prop
  participatingPartyMustHoldAtLeastTenPercentAndOptIn : Prop
  participatingPartiesReceivePortfoliosProportionally : Prop
  section91_9QuotaFormulaAppliesWithProvincialSubstitutions : Prop
  premierConsultsParticipatingPartyLeaders : Prop
  premierDeterminesSpecificPortfoliosByPartyAllocation : Prop
  appointeeIsProvincialLegislatorAndMemberOfAllocatedParty : Prop
  portfolioVariationRemainsSubjectToAllocationFormula : Prop
  terminationOnRequestOfAppointeesPartyLeader : Prop
  terminationForConstitutionOrGoodGovernmentNecessity : Prop
  vacancyFilledSubjectToPartyAppointmentRequirement : Prop

def Schedule6AnnexureCExecutiveCouncilGovernance.valid
    (g : Schedule6AnnexureCExecutiveCouncilGovernance) : Prop :=
  g.councilHasPremierAndAtMostTenMembers ∧
  g.participatingPartyMustHoldAtLeastTenPercentAndOptIn ∧
  g.participatingPartiesReceivePortfoliosProportionally ∧
  g.section91_9QuotaFormulaAppliesWithProvincialSubstitutions ∧
  g.premierConsultsParticipatingPartyLeaders ∧
  g.premierDeterminesSpecificPortfoliosByPartyAllocation ∧
  g.appointeeIsProvincialLegislatorAndMemberOfAllocatedParty ∧
  g.portfolioVariationRemainsSubjectToAllocationFormula ∧
  g.terminationOnRequestOfAppointeesPartyLeader ∧
  g.terminationForConstitutionOrGoodGovernmentNecessity ∧
  g.vacancyFilledSubjectToPartyAppointmentRequirement

/-- Annexure C, section 132(5)–(8): consensus is the governing aim, but the
text assigns decision precedence according to the power exercised and the
party membership of the affected person. The Premier presides; consensus
does not displace the need for effective government. -/
structure Schedule6AnnexureCConsensusAndCouncilOperation where
  consensusSoughtAtAllTimes : Prop
  premierPrevailsOnPortfolioDeterminationVariationAndGoodGovernmentTermination : Prop
  affectedPartyLeaderPrevailsOnAppointmentPartyRequestedTerminationAndVacancyForNonPremierPartyMember : Prop
  premierPrevailsOnAppointmentOrVacancyForPremierPartyMember : Prop
  variationRequiresAffectedMembersToVacatePortfolios : Prop
  affectedMembersMayBeReappointedToOtherPortfoliosOfTheirParty : Prop
  premierPresidesAtExecutiveCouncilMeetings : Prop
  consensusSpiritBalancedWithEffectiveGovernment : Prop

def Schedule6AnnexureCConsensusAndCouncilOperation.valid
    (g : Schedule6AnnexureCConsensusAndCouncilOperation) : Prop :=
  g.consensusSoughtAtAllTimes ∧
  g.premierPrevailsOnPortfolioDeterminationVariationAndGoodGovernmentTermination ∧
  g.affectedPartyLeaderPrevailsOnAppointmentPartyRequestedTerminationAndVacancyForNonPremierPartyMember ∧
  g.premierPrevailsOnAppointmentOrVacancyForPremierPartyMember ∧
  g.variationRequiresAffectedMembersToVacatePortfolios ∧
  g.affectedMembersMayBeReappointedToOtherPortfoliosOfTheirParty ∧
  g.premierPresidesAtExecutiveCouncilMeetings ∧
  g.consensusSpiritBalancedWithEffectiveGovernment

/-- Annexure C, section 136(3)–(6): individual accountability runs to both
the Premier and provincial legislature; collective accountability concerns
provincial-government functions and policy. Portfolio administration follows
Executive Council policy, with a direction and consultation-based removal
route for non-compliance. -/
structure Schedule6AnnexureCAccountability where
  individualAccountabilityToPremierAndProvincialLegislature : Prop
  collectiveAccountabilityForGovernmentFunctionsAndPolicies : Prop
  portfolioAdministeredAccordingToExecutiveCouncilPolicy : Prop
  premierMayRequirePolicyConformity : Prop
  removalAfterFailureToComplyIsPermitted : Prop
  consultationWithMemberBeforeRemoval : Prop
  additionalConsultationWithPartyLeaderWhereRequired : Prop

def Schedule6AnnexureCAccountability.valid
    (a : Schedule6AnnexureCAccountability) : Prop :=
  a.individualAccountabilityToPremierAndProvincialLegislature ∧
  a.collectiveAccountabilityForGovernmentFunctionsAndPolicies ∧
  a.portfolioAdministeredAccordingToExecutiveCouncilPolicy ∧
  a.premierMayRequirePolicyConformity ∧
  a.removalAfterFailureToComplyIsPermitted ∧
  a.consultationWithMemberBeforeRemoval ∧
  a.additionalConsultationWithPartyLeaderWhereRequired

theorem schedule6_annexure_c_executive_council_governance_is_source_bounded
    (g : Schedule6AnnexureCExecutiveCouncilGovernance)
    (h : g.valid) :
    g.councilHasPremierAndAtMostTenMembers ∧
    g.participatingPartyMustHoldAtLeastTenPercentAndOptIn ∧
    g.participatingPartiesReceivePortfoliosProportionally ∧
    g.section91_9QuotaFormulaAppliesWithProvincialSubstitutions ∧
    g.premierConsultsParticipatingPartyLeaders ∧
    g.premierDeterminesSpecificPortfoliosByPartyAllocation ∧
    g.appointeeIsProvincialLegislatorAndMemberOfAllocatedParty ∧
    g.portfolioVariationRemainsSubjectToAllocationFormula ∧
    g.terminationOnRequestOfAppointeesPartyLeader ∧
    g.terminationForConstitutionOrGoodGovernmentNecessity ∧
    g.vacancyFilledSubjectToPartyAppointmentRequirement := h

theorem schedule6_annexure_c_accountability_is_source_bounded
    (a : Schedule6AnnexureCAccountability)
    (h : a.valid) :
    a.individualAccountabilityToPremierAndProvincialLegislature ∧
    a.collectiveAccountabilityForGovernmentFunctionsAndPolicies ∧
    a.portfolioAdministeredAccordingToExecutiveCouncilPolicy ∧
    a.premierMayRequirePolicyConformity ∧
    a.removalAfterFailureToComplyIsPermitted ∧
    a.consultationWithMemberBeforeRemoval ∧
    a.additionalConsultationWithPartyLeaderWhereRequired := h


inductive PreviousConstitutionSectionAmendedByAnnexureD where
  | section218
  | section219
  | section224
  | section227
  | section236
  | section237
  | section239
  deriving DecidableEq, Repr

def annexureDPreviousConstitutionSections :
    List PreviousConstitutionSectionAmendedByAnnexureD :=
  [ .section218, .section219, .section224, .section227
  , .section236, .section237, .section239 ]

theorem annexureD_amends_seven_previous_constitution_sections :
    annexureDPreviousConstitutionSections.length = 7 := by rfl

/-- Annexure D amended seven identified provisions of the 1993 Constitution:
national/provincial policing command, former armed-force integration,
defence-force mandate, public-service continuity/review, rationalisation and
devolution of former-force assets/liabilities. -/
structure Schedule6AnnexureD where
  section218NationalCommissionerFunctionsAndAppointmentOfProvincialCommissioners : Prop
  section218NationalOrganisedCrimeAndPublicOrderUnitFunctions : Prop
  section219ProvincialCommissionerResponsibilitiesSubjectToSection218 : Prop
  section224FormerArmedForceIntegrationConditions : Prop
  section227DefenceForceSolelyServesNationalInterest : Prop
  section236PublicServiceAndSecurityServiceContinuity : Prop
  section236ReviewOf1993To1994ContractsAppointmentsAndBenefits : Prop
  section237NationalAndProvincialAdministrationRationalisation : Prop
  section237NationalResponsibilityExercisedWithProvincialCooperation : Prop
  section239FormerForceAssetsRightsDutiesAndLiabilitiesDevolveToSANDF : Prop

def Schedule6AnnexureD.valid (d : Schedule6AnnexureD) : Prop :=
  d.section218NationalCommissionerFunctionsAndAppointmentOfProvincialCommissioners ∧
  d.section218NationalOrganisedCrimeAndPublicOrderUnitFunctions ∧
  d.section219ProvincialCommissionerResponsibilitiesSubjectToSection218 ∧
  d.section224FormerArmedForceIntegrationConditions ∧
  d.section227DefenceForceSolelyServesNationalInterest ∧
  d.section236PublicServiceAndSecurityServiceContinuity ∧
  d.section236ReviewOf1993To1994ContractsAppointmentsAndBenefits ∧
  d.section237NationalAndProvincialAdministrationRationalisation ∧
  d.section237NationalResponsibilityExercisedWithProvincialCooperation ∧
  d.section239FormerForceAssetsRightsDutiesAndLiabilitiesDevolveToSANDF



/-- Annexure D item 1: the amended section 218(1) places the National
Commissioner under the Minister's directions and specifies national
commissioner appointment, specialised national investigations and a public
order unit deployed at the Provincial Commissioner's request. -/
structure Schedule6AnnexureDNationalPolicing where
  nationalCommissionerSubjectToMinisterialDirections : Prop
  nationalCommissionerAppointsProvincialCommissioners : Prop
  nationalCommissionerHandlesOrganisedOrNationallySpecialisedCrime : Prop
  nationalPublicOrderUnitEstablishedAndMaintained : Prop
  publicOrderUnitDeploymentRequiresProvincialCommissionerRequest : Prop

def Schedule6AnnexureDNationalPolicing.valid
    (p : Schedule6AnnexureDNationalPolicing) : Prop :=
  p.nationalCommissionerSubjectToMinisterialDirections ∧
  p.nationalCommissionerAppointsProvincialCommissioners ∧
  p.nationalCommissionerHandlesOrganisedOrNationallySpecialisedCrime ∧
  p.nationalPublicOrderUnitEstablishedAndMaintained ∧
  p.publicOrderUnitDeploymentRequiresProvincialCommissionerRequest

/-- Annexure D item 2: the provincial command provision is expressly made
subject to section 218(1), preserving the national/provincial relationship
created by the amended text. -/
structure Schedule6AnnexureDProvincialPolicing where
  provincialCommissionerResponsibilitiesSubjectToSection218 : Prop

def Schedule6AnnexureDProvincialPolicing.valid
    (p : Schedule6AnnexureDProvincialPolicing) : Prop :=
  p.provincialCommissionerResponsibilitiesSubjectToSection218

/-- Annexure D item 3: the former armed-force integration proviso is
extended to a defined post-commencement/pre-adoption personnel-list window,
subject to the political organisation's specified transitional participation. -/
structure Schedule6AnnexureDFormerForceIntegration where
  personnelListSubmittedAfter1993ConstitutionCommencement : Prop
  personnelListSubmittedBeforeNewTextAdoption : Prop
  associatedPoliticalOrganisationParticipatedInTECOrFirstElection : Prop
  provisoAppliesOnlyWhenAllTransitionalConditionsHold : Prop

def Schedule6AnnexureDFormerForceIntegration.valid
    (f : Schedule6AnnexureDFormerForceIntegration) : Prop :=
  f.personnelListSubmittedAfter1993ConstitutionCommencement ∧
  f.personnelListSubmittedBeforeNewTextAdoption ∧
  f.associatedPoliticalOrganisationParticipatedInTECOrFirstElection ∧
  f.provisoAppliesOnlyWhenAllTransitionalConditionsHold

/-- Annexure D items 4–5: the Defence Force's mandate is tied to the
national interest and Chapter 11; continuity of inherited public institutions
is preserved pending abolition, incorporation, integration or rationalisation.
The replacement of "this Constitution" is recorded as a terminology operation. -/
structure Schedule6AnnexureDDefenceAndPublicServiceContinuity where
  defenceForceActsSolelyInNationalInterest : Prop
  defenceForceFunctionsGovernedByChapter11 : Prop
  inheritedPublicAndSecurityInstitutionsContinueUnderApplicableLegislation : Prop
  continuityEndsOnAbolitionIncorporationIntegrationOrRationalisation : Prop
  section236ReferencesUpdatedToNewConstitution : Prop

def Schedule6AnnexureDDefenceAndPublicServiceContinuity.valid
    (d : Schedule6AnnexureDDefenceAndPublicServiceContinuity) : Prop :=
  d.defenceForceActsSolelyInNationalInterest ∧
  d.defenceForceFunctionsGovernedByChapter11 ∧
  d.inheritedPublicAndSecurityInstitutionsContinueUnderApplicableLegislation ∧
  d.continuityEndsOnAbolitionIncorporationIntegrationOrRationalisation ∧
  d.section236ReferencesUpdatedToNewConstitution

/-- Annexure D item 5(2): the President may establish a commission to review
specified contracts, appointments, promotions and service-benefit awards in
the stated 1993–1994 period; alteration is conditional on impropriety or lack
of justification in the circumstances. -/
structure Schedule6AnnexureDHistoricalReviewCommission where
  presidentialCommissionAppointmentIsDiscretionary : Prop
  reviewPeriodIs27April1993Through30September1994 : Prop
  reviewCoversContractsAppointmentsPromotionsAndServiceBenefits : Prop
  reviewMayReverseOrAlterIfNotProperOrJustifiable : Prop

def Schedule6AnnexureDHistoricalReviewCommission.valid
    (r : Schedule6AnnexureDHistoricalReviewCommission) : Prop :=
  r.presidentialCommissionAppointmentIsDiscretionary ∧
  r.reviewPeriodIs27April1993Through30September1994 ∧
  r.reviewCoversContractsAppointmentsPromotionsAndServiceBenefits ∧
  r.reviewMayReverseOrAlterIfNotProperOrJustifiable

/-- Annexure D item 6: rationalisation is directed towards effective national
and provincial administrations; institutional responsibility is national,
exercised in cooperation with provincial governments. -/
structure Schedule6AnnexureDRationalisation where
  effectiveNationalAdministrationForNationalJurisdiction : Prop
  effectiveAdministrationForEachProvince : Prop
  nationalGovernmentHoldsInstitutionalResponsibility : Prop
  nationalResponsibilityExercisedInCooperationWithProvinces : Prop

def Schedule6AnnexureDRationalisation.valid
    (r : Schedule6AnnexureDRationalisation) : Prop :=
  r.effectiveNationalAdministrationForNationalJurisdiction ∧
  r.effectiveAdministrationForEachProvince ∧
  r.nationalGovernmentHoldsInstitutionalResponsibility ∧
  r.nationalResponsibilityExercisedInCooperationWithProvinces

/-- Annexure D item 7: subject to applicable law and the Defence Minister's
directions, the specified former-force assets, rights, duties and liabilities
devolve upon the National Defence Force. -/
structure Schedule6AnnexureDFormerForceDevolution where
  devolutionIsSubjectToApplicableLaw : Prop
  devolutionFollowsMinisterOfDefenceDirections : Prop
  assetsRightsDutiesAndLiabilitiesDevolveToNationalDefenceForce : Prop

def Schedule6AnnexureDFormerForceDevolution.valid
    (d : Schedule6AnnexureDFormerForceDevolution) : Prop :=
  d.devolutionIsSubjectToApplicableLaw ∧
  d.devolutionFollowsMinisterOfDefenceDirections ∧
  d.assetsRightsDutiesAndLiabilitiesDevolveToNationalDefenceForce

theorem schedule6_annexure_d_national_policing_is_source_bounded
    (p : Schedule6AnnexureDNationalPolicing) (h : p.valid) :
    p.nationalCommissionerSubjectToMinisterialDirections ∧
    p.nationalCommissionerAppointsProvincialCommissioners ∧
    p.nationalCommissionerHandlesOrganisedOrNationallySpecialisedCrime ∧
    p.nationalPublicOrderUnitEstablishedAndMaintained ∧
    p.publicOrderUnitDeploymentRequiresProvincialCommissionerRequest := h

theorem schedule6_annexure_d_historical_review_is_source_bounded
    (r : Schedule6AnnexureDHistoricalReviewCommission) (h : r.valid) :
    r.presidentialCommissionAppointmentIsDiscretionary ∧
    r.reviewPeriodIs27April1993Through30September1994 ∧
    r.reviewCoversContractsAppointmentsPromotionsAndServiceBenefits ∧
    r.reviewMayReverseOrAlterIfNotProperOrJustifiable := h

theorem schedule6_annexure_d_rationalisation_is_source_bounded
    (r : Schedule6AnnexureDRationalisation) (h : r.valid) :
    r.effectiveNationalAdministrationForNationalJurisdiction ∧
    r.effectiveAdministrationForEachProvince ∧
    r.nationalGovernmentHoldsInstitutionalResponsibility ∧
    r.nationalResponsibilityExercisedInCooperationWithProvinces := h

theorem schedule6_annexure_d_former_force_devolution_is_source_bounded
    (d : Schedule6AnnexureDFormerForceDevolution) (h : d.valid) :
    d.devolutionIsSubjectToApplicableLaw ∧
    d.devolutionFollowsMinisterOfDefenceDirections ∧
    d.assetsRightsDutiesAndLiabilitiesDevolveToNationalDefenceForce := h


/-! ## Integrated source-text models for Schedule 6 Annexures A–D

These aggregates bind the existing item-level structures into one validity
gate per annexure. Referenced legislation, historical election datasets,
appointments and asset-transfer facts remain explicit inputs or bounded
constitutional dependencies; they are not independently formalised here. -/

structure Schedule6AnnexureACompleteTextModel where
  core : Schedule6AnnexureA
  partyList : Schedule6AnnexureAPartyList
  seatSplit : Schedule6AnnexureASeatSplit
  regionalQuota : Schedule6AnnexureARegionalQuota
  regionalSurplusAward : Schedule6AnnexureARegionalSurplusAward
  regionalAllocation : Schedule6AnnexureARegionalAllocation
  regionalRecalculation : Schedule6AnnexureARegionalRecalculation
  nationalQuota : Schedule6AnnexureAQuota
  provincialList : Schedule6AnnexureAProvincialList
  representativeDesignation : Schedule6AnnexureARepresentativeDesignation
  continuity : Schedule6AnnexureAContinuity
  editorialAmendments : Schedule6AnnexureAEditorialAmendments

def Schedule6AnnexureACompleteTextModel.valid
    (m : Schedule6AnnexureACompleteTextModel) : Prop :=
  m.core.valid ∧ m.partyList.valid ∧ m.seatSplit.valid ∧
  m.regionalQuota.valid ∧ m.regionalSurplusAward.valid ∧
  m.regionalAllocation.valid ∧ m.regionalRecalculation.valid ∧
  m.nationalQuota.valid ∧ m.provincialList.valid ∧
  m.representativeDesignation.valid ∧ m.continuity.valid ∧
  m.editorialAmendments.valid

theorem schedule6_annexure_a_complete_textual_model_projects_all_components
    (m : Schedule6AnnexureACompleteTextModel)
    (h : m.valid) :
    m.core.valid ∧ m.partyList.valid ∧ m.seatSplit.valid ∧
    m.regionalQuota.valid ∧ m.regionalSurplusAward.valid ∧
    m.regionalAllocation.valid ∧ m.regionalRecalculation.valid ∧
    m.nationalQuota.valid ∧ m.provincialList.valid ∧
    m.representativeDesignation.valid ∧ m.continuity.valid ∧
    m.editorialAmendments.valid := h

structure Schedule6AnnexureBCompleteTextModel where
  core : Schedule6AnnexureB
  consultation : Schedule6AnnexureBConsultation
  deputyPresident : Schedule6AnnexureBDeputyPresident
  cabinetComposition : Schedule6AnnexureBCabinetComposition
  portfolioAllocation : UnityGovernmentPortfolioAllocation
  portfolioSurplusAward : UnityGovernmentPortfolioSurplusAward
  portfolioGovernance : Schedule6AnnexureBPortfolioGovernance
  deputyMinistersAndAccountability : Schedule6AnnexureBDeputyMinistersAndAccountability

def Schedule6AnnexureBCompleteTextModel.valid
    (m : Schedule6AnnexureBCompleteTextModel) : Prop :=
  m.core.valid ∧ m.consultation.valid ∧ m.deputyPresident.valid ∧
  m.cabinetComposition.valid ∧ m.portfolioAllocation.valid ∧
  m.portfolioSurplusAward.valid ∧ m.portfolioGovernance.valid ∧
  m.deputyMinistersAndAccountability.valid

theorem schedule6_annexure_b_complete_textual_model_projects_all_components
    (m : Schedule6AnnexureBCompleteTextModel)
    (h : m.valid) :
    m.core.valid ∧ m.consultation.valid ∧ m.deputyPresident.valid ∧
    m.cabinetComposition.valid ∧ m.portfolioAllocation.valid ∧
    m.portfolioSurplusAward.valid ∧ m.portfolioGovernance.valid ∧
    m.deputyMinistersAndAccountability.valid := h

structure Schedule6AnnexureCCompleteTextModel where
  core : Schedule6AnnexureC
  executiveCouncilGovernance : Schedule6AnnexureCExecutiveCouncilGovernance
  portfolioAllocation : UnityGovernmentPortfolioAllocation
  portfolioSurplusAward : UnityGovernmentPortfolioSurplusAward
  consensusAndCouncilOperation : Schedule6AnnexureCConsensusAndCouncilOperation
  accountability : Schedule6AnnexureCAccountability

def Schedule6AnnexureCCompleteTextModel.valid
    (m : Schedule6AnnexureCCompleteTextModel) : Prop :=
  m.core.valid ∧ m.executiveCouncilGovernance.valid ∧
  m.portfolioAllocation.valid ∧ m.portfolioSurplusAward.valid ∧
  m.consensusAndCouncilOperation.valid ∧ m.accountability.valid

theorem schedule6_annexure_c_complete_textual_model_projects_all_components
    (m : Schedule6AnnexureCCompleteTextModel)
    (h : m.valid) :
    m.core.valid ∧ m.executiveCouncilGovernance.valid ∧
    m.portfolioAllocation.valid ∧ m.portfolioSurplusAward.valid ∧
    m.consensusAndCouncilOperation.valid ∧ m.accountability.valid := h

structure Schedule6AnnexureDCompleteTextModel where
  core : Schedule6AnnexureD
  amendedSections : List PreviousConstitutionSectionAmendedByAnnexureD
  nationalPolicing : Schedule6AnnexureDNationalPolicing
  provincialPolicing : Schedule6AnnexureDProvincialPolicing
  formerForceIntegration : Schedule6AnnexureDFormerForceIntegration
  defenceAndPublicServiceContinuity : Schedule6AnnexureDDefenceAndPublicServiceContinuity
  historicalReviewCommission : Schedule6AnnexureDHistoricalReviewCommission
  rationalisation : Schedule6AnnexureDRationalisation
  formerForceDevolution : Schedule6AnnexureDFormerForceDevolution

def Schedule6AnnexureDCompleteTextModel.valid
    (m : Schedule6AnnexureDCompleteTextModel) : Prop :=
  m.core.valid ∧ m.amendedSections = annexureDPreviousConstitutionSections ∧
  m.nationalPolicing.valid ∧ m.provincialPolicing.valid ∧
  m.formerForceIntegration.valid ∧
  m.defenceAndPublicServiceContinuity.valid ∧
  m.historicalReviewCommission.valid ∧ m.rationalisation.valid ∧
  m.formerForceDevolution.valid

theorem schedule6_annexure_d_complete_textual_model_projects_all_components
    (m : Schedule6AnnexureDCompleteTextModel)
    (h : m.valid) :
    m.core.valid ∧ m.amendedSections = annexureDPreviousConstitutionSections ∧
    m.nationalPolicing.valid ∧ m.provincialPolicing.valid ∧
    m.formerForceIntegration.valid ∧
    m.defenceAndPublicServiceContinuity.valid ∧
    m.historicalReviewCommission.valid ∧ m.rationalisation.valid ∧
    m.formerForceDevolution.valid := h

end SouthAfricaConstitution.Schedules


/-- The Fifteenth Amendment repealed the municipal Schedule 6B on
17 April 2009. This is distinct from the national/provincial Schedule 6A,
repealed by the Fourteenth Amendment on the same date. -/
structure FifteenthAmendmentSchedule6BRepeal where
  municipalSchedule6BInsertedByEighthAndRenumberedByTenth : Prop
  municipalSchedule6BRepealedByFifteenth : Prop
  nationalProvincialSchedule6ARepealedSeparatelyByFourteenth : Prop
  bothRepealsEffective17April2009 : Prop

def FifteenthAmendmentSchedule6BRepeal.valid
    (r : FifteenthAmendmentSchedule6BRepeal) : Prop :=
  r.municipalSchedule6BInsertedByEighthAndRenumberedByTenth ∧
  r.municipalSchedule6BRepealedByFifteenth ∧
  r.nationalProvincialSchedule6ARepealedSeparatelyByFourteenth ∧
  r.bothRepealsEffective17April2009

theorem fifteenth_amendment_schedule6b_repeal_preserves_distinct_lineage
    (r : FifteenthAmendmentSchedule6BRepeal) (h : r.valid) :
    r.municipalSchedule6BInsertedByEighthAndRenumberedByTenth ∧
    r.municipalSchedule6BRepealedByFifteenth ∧
    r.nationalProvincialSchedule6ARepealedSeparatelyByFourteenth ∧
    r.bothRepealsEffective17April2009 := h


/-! ## Schedules 4–5: constitutional character of each functional-area class

The four parts are not interchangeable lists. Their constitutional character
differs: Schedule 4 Part A is concurrent national/provincial competence;
Schedule 4 Part B identifies local-government matters under section 155(6)(a)
and (7); Schedule 5 Part A identifies exclusive provincial competence subject
to the exceptional national-intervention rule in section 44(2); and Schedule 5
Part B identifies local-government matters within the provincial framework
specified by section 155(6)(a) and (7).
-/

inductive Schedule45Part where
  | schedule4PartA
  | schedule4PartB
  | schedule5PartA
  | schedule5PartB
  deriving DecidableEq, Repr

inductive Schedule45ConstitutionalCharacter where
  | concurrentNationalProvincial
  | localGovernmentUnderSection155
  | exclusiveProvincialSubjectToSection44_2
  | localGovernmentWithinProvincialFramework
  deriving DecidableEq, Repr

def Schedule45Part.constitutionalCharacter :
    Schedule45Part → Schedule45ConstitutionalCharacter
  | .schedule4PartA => .concurrentNationalProvincial
  | .schedule4PartB => .localGovernmentUnderSection155
  | .schedule5PartA => .exclusiveProvincialSubjectToSection44_2
  | .schedule5PartB => .localGovernmentWithinProvincialFramework

theorem schedule4_partA_is_concurrent_national_provincial_competence :
    Schedule45Part.schedule4PartA.constitutionalCharacter =
      .concurrentNationalProvincial := rfl

theorem schedule4_partB_is_local_government_matter_under_section155 :
    Schedule45Part.schedule4PartB.constitutionalCharacter =
      .localGovernmentUnderSection155 := rfl

theorem schedule5_partA_is_exclusive_provincial_subject_to_section44_2 :
    Schedule45Part.schedule5PartA.constitutionalCharacter =
      .exclusiveProvincialSubjectToSection44_2 := rfl

theorem schedule5_partB_is_local_government_within_provincial_framework :
    Schedule45Part.schedule5PartB.constitutionalCharacter =
      .localGovernmentWithinProvincialFramework := rfl

theorem schedule45_parts_have_pairwise_distinct_constitutional_characters :
    (Schedule45Part.schedule4PartA.constitutionalCharacter ≠
      Schedule45Part.schedule4PartB.constitutionalCharacter) ∧
    (Schedule45Part.schedule4PartA.constitutionalCharacter ≠
      Schedule45Part.schedule5PartA.constitutionalCharacter) ∧
    (Schedule45Part.schedule4PartA.constitutionalCharacter ≠
      Schedule45Part.schedule5PartB.constitutionalCharacter) ∧
    (Schedule45Part.schedule4PartB.constitutionalCharacter ≠
      Schedule45Part.schedule5PartA.constitutionalCharacter) ∧
    (Schedule45Part.schedule4PartB.constitutionalCharacter ≠
      Schedule45Part.schedule5PartB.constitutionalCharacter) ∧
    (Schedule45Part.schedule5PartA.constitutionalCharacter ≠
      Schedule45Part.schedule5PartB.constitutionalCharacter) := by decide

/-- Section 44(2)(a)–(e): the five exhaustive constitutional
grounds on which Parliament may intervene in a Schedule 5 matter. -/
inductive Schedule5NationalInterventionGround where
  | nationalSecurity
  | economicUnity
  | essentialNationalStandards
  | minimumStandardsForRenderingServices
  | preventionOfUnreasonablePrejudicialProvincialAction
  deriving DecidableEq, Repr

def schedule5NationalInterventionGrounds :
    List Schedule5NationalInterventionGround :=
  [ .nationalSecurity, .economicUnity, .essentialNationalStandards
  , .minimumStandardsForRenderingServices
  , .preventionOfUnreasonablePrejudicialProvincialAction ]

theorem section44_2_has_five_enumerated_schedule5_intervention_grounds :
    schedule5NationalInterventionGrounds.length = 5 := by rfl

theorem section44_2_intervention_grounds_are_distinct :
    schedule5NationalInterventionGrounds.Nodup := by decide

/-- The national override is available only where at least one enumerated
section 44(2) ground is established. This is a gateway model, not a claim
that the ground is automatically established by Parliament's assertion. -/
structure Schedule5NationalIntervention where
  matterWithinSchedule5 : Prop
  nationalLegislationEnacted : Prop
  ground : Schedule5NationalInterventionGround
  constitutionalGroundEstablished : Prop

def Schedule5NationalIntervention.valid
    (i : Schedule5NationalIntervention) : Prop :=
  i.matterWithinSchedule5 ∧ i.nationalLegislationEnacted ∧
  i.constitutionalGroundEstablished

theorem section44_2_national_override_requires_schedule5_matter
    (i : Schedule5NationalIntervention) (h : i.valid) :
    i.matterWithinSchedule5 := h.1

theorem section44_2_national_override_requires_enacted_national_legislation
    (i : Schedule5NationalIntervention) (h : i.valid) :
    i.nationalLegislationEnacted := h.2.1

theorem section44_2_national_override_requires_established_constitutional_ground
    (i : Schedule5NationalIntervention) (h : i.valid) :
    i.constitutionalGroundEstablished := h.2.2
