#!/usr/bin/env python3
"""Check internal consistency of the pinned amendment/current-law snapshot.

This is not an online freshness check. It prevents contradictory repository
metadata; authoritative external status still requires periodic human review.
"""

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def require(path: str, phrases: list[str]) -> None:
    content = (ROOT / path).read_text(encoding="utf-8")
    for phrase in phrases:
        if phrase not in content:
            raise SystemExit(f"{path} is missing required amendment-baseline marker: {phrase}")


def reject(path: str, phrases: list[str]) -> None:
    content = (ROOT / path).read_text(encoding="utf-8")
    for phrase in phrases:
        if phrase in content:
            raise SystemExit(f"{path} still contains obsolete amendment model marker: {phrase}")


def check_instrument_audit_coverage() -> None:
    content = (ROOT / "AMENDMENT_REGISTER.md").read_text(encoding="utf-8")
    table_start = content.index("## Enacted amendment Acts")
    table_end = content.index("## Pending amendment Bills", table_start)
    table = content[table_start:table_end]
    rows = [line for line in table.splitlines() if line.startswith("| ") and line.split("|")[1].strip().isdigit()]
    if len(rows) != 18:
        raise SystemExit(f"AMENDMENT_REGISTER.md must contain 18 enacted amendment rows; found {len(rows)}")
    for number, row in enumerate(rows, start=1):
        if not row.split("|")[1].strip() == str(number):
            raise SystemExit(f"AMENDMENT_REGISTER.md enacted amendment numbering is not contiguous at row {number}")
        if "Provision-level audit complete:" not in row:
            raise SystemExit(f"AMENDMENT_REGISTER.md amendment {number} lacks an explicit provision-level audit status")
    for heading in (
        "Completed instrument audits: First to Fifth Amendments",
        "Completed instrument audits: Sixth to Eleventh Amendments",
        "Completed instrument audits: Twelfth to Seventeenth Amendments",
        "Completed instrument audit: Eighteenth Amendment Act 3 of 2023",
    ):
        if heading not in content:
            raise SystemExit(f"AMENDMENT_REGISTER.md is missing audit detail section: {heading}")
    print("Validated provision-level source-audit coverage for all 18 enacted constitutional amendment instruments.")


def check_chronological_replay_matrix() -> None:
    path = ROOT / "AMENDMENT_REPLAY.tsv"
    with path.open(encoding="utf-8", newline="") as stream:
        rows = list(csv.DictReader(stream, delimiter="\t"))
    expected_ids = (
        [f"A01-{n:02d}" for n in range(1, 4)]
        + [f"A02-{n:02d}" for n in range(1, 8)]
        + [f"A03-{n:02d}" for n in range(1, 4)]
        + [f"A04-{n:02d}" for n in range(1, 3)]
        + [f"A05-{n:02d}" for n in range(1, 3)]
        + [f"A06-{n:02d}" for n in range(1, 21)]
        + [f"A07-{n:02d}" for n in range(1, 11)]
        + [f"A08-{n:02d}" for n in range(1, 8)]
        + [f"A09-{n:02d}" for n in range(1, 4)]
        + [f"A10-{n:02d}" for n in range(1, 7)]
        + [f"A11-{n:02d}" for n in range(1, 5)]
        + [f"A12-{n:02d}" for n in range(1, 6)]
        + [f"A13-{n:02d}" for n in range(1, 3)]
        + [f"A14-{n:02d}" for n in range(1, 8)]
        + [f"A15-{n:02d}" for n in range(1, 6)]
        + [f"A16-{n:02d}" for n in range(1, 3)]
        + [f"A17-{n:02d}" for n in range(1, 12)]
        + [f"A18-{n:02d}" for n in range(1, 3)]
    )
    actual_ids = [row.get("instrument_id", "") for row in rows]
    if actual_ids != expected_ids:
        raise SystemExit(
            "AMENDMENT_REPLAY.tsv must contain the ordered 101-effect replay "
            "for Amendments 1–18; found " + str(actual_ids)
        )
    required = (
        "act", "gazette_date", "effective_date", "target", "change_kind",
        "operative_effect", "subsequent_history", "lean_anchor",
        "replay_disposition", "remaining_work", "primary_source",
    )
    for row in rows:
        missing = [field for field in required if not row.get(field, "").strip()]
        if missing:
            raise SystemExit(
                f"AMENDMENT_REPLAY.tsv {row['instrument_id']} lacks fields: {missing}"
            )
        if not row["primary_source"].startswith("https://"):
            raise SystemExit(
                f"AMENDMENT_REPLAY.tsv {row['instrument_id']} lacks an HTTPS primary source"
            )
        if row["replay_disposition"] == "PARTIAL_MODEL_GAP" and not row["remaining_work"].strip():
            raise SystemExit(
                f"AMENDMENT_REPLAY.tsv {row['instrument_id']} has an unqualified model gap"
            )

    # Seventh Amendment commencement is deliberately split: sections 1, 2, 3,
    # 5, 6, 8, 9 and 10 commenced on 26 April 2002; sections 4 and 7 on
    # 1 December 2003. The Gazette publication date is not the effective date.
    by_id = {row["instrument_id"]: row for row in rows}
    for number in (1, 2, 3, 5, 6, 8, 9, 10):
        row = by_id[f"A07-{number:02d}"]
        if row["effective_date"] != "2002-04-26":
            raise SystemExit(f"{row['instrument_id']} has an incorrect commencement date")
    for number in (4, 7):
        row = by_id[f"A07-{number:02d}"]
        if row["effective_date"] != "2003-12-01":
            raise SystemExit(f"{row['instrument_id']} must retain the delayed 1 December 2003 commencement")
    for row in rows:
        if row["instrument_id"].startswith("A07-") and row["gazette_date"] != "2001-12-14":
            raise SystemExit(f"{row['instrument_id']} has an incorrect Gazette publication date")


    require("SouthAfricaConstitution/LocalGovernment.lean", [
        "EighthAmendmentCouncilMembershipLoss.valid",
        "EighthAmendmentCouncilPartyChange.valid",
        "participatingCouncillorsCeasedOriginalPartyDuringWindow",
        "eighth_amendment_party_change_requires_ten_percent",
        "EighthAmendmentCouncilPartyReorganisation.valid",
        "departingSubdivisionCouncillorsLeftOriginalPartyDuringWindow",
        "eighth_amendment_party_reorganisation_requires_ten_percent",
        "EighthAmendmentCouncilWindow.valid",
        "EighthAmendmentCouncilPostWindowTransition.valid",
        "EighthAmendmentHistoricalVacancyRule.valid",
        "EighthAmendmentScheduleAmendmentRoute.valid",
        "EighthAmendmentScheduleLineage.valid",
        "eighth_amendment_schedule_is_historical_not_current",
    ])

    by_id = {row["instrument_id"]: row for row in rows}
    for row in rows:
        if row["instrument_id"].startswith("A08-") and (
            row["gazette_date"] != "2002-06-20" or row["effective_date"] != "2002-06-20"
        ):
            raise SystemExit(f"{row['instrument_id']} must record 20 June 2002 publication/commencement")
    if "first 15 days immediately following commencement" not in by_id["A08-06"]["operative_effect"]:
        raise SystemExit("A08-06 must preserve its text-defined fifteen-day initial transition")
    if "court order" in by_id["A08-06"]["operative_effect"].lower():
        raise SystemExit("A08-06 must not import a judicial overlay into the constitutional text model")
    if "Fifteenth Amendment" not in by_id["A08-07"]["subsequent_history"]:
        raise SystemExit("A08-07 must preserve the Schedule 6B repeal lineage")

    # Ninth Amendment: all three effects commenced on Gazette publication
    # day under Interpretation Act 13(1), and were later superseded by the
    # Fourteenth Amendment with effect from 17 April 2009.
    for number in (1, 2, 3):
        row = by_id[f"A09-{number:02d}"]
        if row["gazette_date"] != "2002-06-20" or row["effective_date"] != "2002-06-20":
            raise SystemExit(f"{row['instrument_id']} must record 20 June 2002 publication/commencement")
        if "Fourteenth Amendment" not in row["subsequent_history"] or "17 April 2009" not in row["subsequent_history"]:
            raise SystemExit(f"{row['instrument_id']} must preserve Fourteenth Amendment supersession and its 17 April 2009 commencement")
        if "3213021rg9071.pdf" not in row["primary_source"]:
            raise SystemExit(f"{row['instrument_id']} must cite Proclamation R21 of 2009 for the Fourteenth Amendment commencement date")
    if "within 30 days" not in by_id["A09-01"]["operative_effect"]:
        raise SystemExit("A09-01 must preserve the 30-day NCOP reallocation deadline")
    if "day before" not in by_id["A09-02"]["operative_effect"]:
        raise SystemExit("A09-02 must preserve the precise replacement-appointment term endpoint")
    if "manner consistent with democracy" not in by_id["A09-03"]["operative_effect"]:
        raise SystemExit("A09-03 must preserve the special democratic allocation route")

    require("SouthAfricaConstitution/Parliament.lean", [
        "NinthAmendmentProvincialCompositionChangeCause",
        "NinthAmendmentNCOPReallocation.valid",
        "NinthAmendmentNCOPReplacementDelegateTerm.valid",
        "NinthAmendmentNCOPResidualDelegateTieBreak.valid",
        "ninth_amendment_section61_reallocation_requires_30_day_recalculation",
        "ninth_amendment_section62_term_ends_before_replacement_appointments",
        "ninth_amendment_schedule3_new_party_tie_requires_democratic_allocation",
        "NinthAmendmentNCOPRuleLineage.valid",
        "ninth_amendment_rule_lineage_is_historical",
    ])

    # Tenth Amendment: the six effect rows all commenced on 20 March 2003
    # under Proclamation R22; the two Schedule 6A lineages were later repealed
    # separately by the Fourteenth and Fifteenth Amendments.
    for number in range(1, 7):
        row = by_id[f"A10-{number:02d}"]
        if row["gazette_date"] != "2003-03-19" or row["effective_date"] != "2003-03-20":
            raise SystemExit(f"{row['instrument_id']} must record Gazette 19 March and commencement 20 March 2003")
        if "Fourteenth Amendment" not in row["subsequent_history"] or "17 April 2009" not in row["subsequent_history"]:
            raise SystemExit(f"{row['instrument_id']} must preserve the Fourteenth Amendment repeal date")
        if "justice.gov.za/legislation/constitution/amendments.html" not in row["primary_source"]:
            raise SystemExit(f"{row['instrument_id']} must cite the official Justice commencement chronology")
    if "Fifteenth Amendment" not in by_id["A10-06"]["subsequent_history"]:
        raise SystemExit("A10-06 must preserve the separate municipal Schedule 6B repeal by the Fifteenth Amendment")
    if "10%" not in by_id["A10-03"]["operative_effect"]:
        raise SystemExit("A10-03 must preserve the ten-per-cent threshold")
    if "without that threshold" not in by_id["A10-03"]["operative_effect"]:
        raise SystemExit("A10-03 must preserve the merger/subdivision threshold distinction")
    if "21 March–4 April 2003" not in by_id["A10-05"]["operative_effect"]:
        raise SystemExit("A10-05 must preserve the initial 15-day transition dates")
    if "Act 22 of 2002" not in by_id["A10-06"]["operative_effect"]:
        raise SystemExit("A10-06 must preserve repeal of Act 22 of 2002")
    if "UDM v President (No 2)" not in by_id["A10-06"]["subsequent_history"] or "4 October 2002" not in by_id["A10-06"]["subsequent_history"]:
        raise SystemExit("A10-06 must distinguish the prior invalidation of Act 22 from the later Tenth Amendment")
    if "ZACC/2002/21.html" not in by_id["A10-06"]["primary_source"]:
        raise SystemExit("A10-06 must cite UDM v President (No 2) for the predecessor Act 22 history")

    require("SouthAfricaConstitution/Parliament.lean", [
        "TenthAmendmentLegislatureComposition.valid",
        "TenthAmendmentMembershipLoss.valid",
        "tenth_amendment_qualifying_party_change_preserves_membership",
        "TenthAmendmentPartyChangeRetention.valid",
        "tenth_amendment_party_change_requires_ten_percent",
        "TenthAmendmentPartyReorganisation.valid",
        "tenth_amendment_reorganisation_threshold_distinguishes_merger",
        "tenth_amendment_merger_is_not_subject_to_ten_percent_threshold",
        "TenthAmendmentOrdinaryWindowAndSafeguards.valid",
        "TenthAmendmentPostWindowReconstitution.valid",
        "TenthAmendmentInitialTransition.valid",
        "tenth_amendment_initial_window_has_no_ten_percent_threshold",
        "TenthAmendmentConsequentialTransition.valid",
        "TenthAmendmentScheduleLineage.valid",
        "tenth_amendment_schedule_lineage_is_historical",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "formerSchedule6AInsertedByTenthAmendmentAndRepealedByFourteenth",
        "formerSchedule6BRenumberedAndRepealedByFifteenth",
        "vacancyFilledByPartyRepresentedByVacatingMember",
        "vacancyMayUseListSubmittedUnderTenthAmendmentSchedule6AItem5",
        "dissolvedPartySeatsTreatedAsForfeitedAndReallocatedUnderItem7Or14",
        "partyMayChangeNameDespiteSections47And106",
        "previousSchedule2Item23AReplacedByPartyNameRule",
    ])

    # Eleventh Amendment: the four operative constitutional amendments
    # commenced together on 11 July 2003 under Proclamation R53, Gazette 25206.
    for number in range(1, 5):
        row = by_id[f"A11-{number:02d}"]
        if row["gazette_date"] != "2003-04-11" or row["effective_date"] != "2003-07-11":
            raise SystemExit(f"{row['instrument_id']} must record Gazette 11 April and commencement 11 July 2003")
        if "justice.gov.za/legislation/constitution/amendments.html" not in row["primary_source"]:
            raise SystemExit(f"{row['instrument_id']} must cite the official Justice amendment chronology")
    if "includes any provision affecting" not in by_id["A11-01"]["operative_effect"]:
        raise SystemExit("A11-01 must preserve the section 76(4)(b) 'includes any provision' scope")
    if "14 days" not in by_id["A11-02"]["operative_effect"] or "180 days" not in by_id["A11-02"]["operative_effect"]:
        raise SystemExit("A11-02 must preserve the section 100 notice and NCOP approval periods")
    if "Limpopo" not in by_id["A11-03"]["operative_effect"] or "Northern Province" not in by_id["A11-03"]["operative_effect"]:
        raise SystemExit("A11-03 must preserve the province-name substitution")
    if "admitted inability" not in by_id["A11-04"]["operative_effect"]:
        raise SystemExit("A11-04 must preserve the section 139 admitted-inability recovery route")

    require("SouthAfricaConstitution/Executive.lean", [
        "NationalProvincialIntervention.procedurallyValid",
        "section100_assumed_responsibility_requires_written_notice_within_14_days",
        "section100_intervention_continuing_after_180_days_requires_ncop_approval",
    ])
    require("SouthAfricaConstitution/Parliament.lean", [
        "Section76Applicability.required",
        "section76_chapter13_bill_with_provincial_financial_provision_uses_section76",
    ])
    require("SouthAfricaConstitution/Provinces.lean", [
        "EleventhAmendmentProvinceName",
        "eleventh_amendment_renames_northern_province_to_limpopo",
        "ProvincialLocalGovernmentIntervention.valid",
        "section139_dissolution_requires_immediate_notice_and_14_day_period",
        "section139_national_executive_must_intervene_if_province_fails",
        "Section139RecoveryPlanTrigger i) ∧",
        "i.dissolutionNoticeIsWritten ∧",
        "i.dissolutionNoticeReceivedByMunicipalCouncil ∧",
        "i.daysFromMunicipalCouncilReceiptUntilDissolutionEffective = 14",
        "i.recoveryPlanAimsToSecureBasicServicesOrFinancialCommitments ∧",
        "i.subsection4Or5WrittenNotice ∧",
    ])

    # Twelfth Amendment: section 103(3) commenced on publication, while
    # the remaining provisions commenced on 1 March 2006 under Proclamation R8.
    if by_id["A12-01"]["gazette_date"] != "2005-12-23" or by_id["A12-01"]["effective_date"] != "2006-03-01":
        raise SystemExit("A12-01 must distinguish Gazette publication from 1 March 2006 commencement")
    if by_id["A12-02"]["gazette_date"] != "2005-12-23" or by_id["A12-02"]["effective_date"] != "2005-12-23":
        raise SystemExit("A12-02 section 103(3) must retain its 23 December 2005 commencement")
    for number in (3, 4, 5):
        row = by_id[f"A12-{number:02d}"]
        if row["gazette_date"] != "2005-12-23" or row["effective_date"] != "2006-03-01":
            raise SystemExit(f"{row['instrument_id']} must record commencement on 1 March 2006")
    if "Thirteenth Amendment" not in by_id["A12-05"]["subsequent_history"]:
        raise SystemExit("A12-05 must preserve the subsequent Thirteenth Amendment correction")

    require("SouthAfricaConstitution/Provinces.lean", [
        "TwelfthAmendmentCommencement.valid",
        "twelfth_amendment_preserves_split_commencement",
        "section103_transfer_waits_for_amendment",
    ])
    require("SouthAfricaConstitution/LocalGovernment.lean", [
        "FormerInterprovincialMunicipalAreaFramework.valid",
        "twelfth_amendment_replay_preserves_former_section155_6a_conditions",
        "FormerInterprovincialWardBoundaryRule.valid",
        "twelfth_amendment_replay_preserves_former_section157_4b_ward_limit",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "notice1998Schedule1MapNumber : Option Nat",
        "schedule1A_records_all_three_schedule1_map_references",
    ])
    # Thirteenth Amendment: source-to-model coverage is limited to the
    # operative amendment Act and the Twelfth Amendment comparator text.
    for number in (1, 2):
        row = by_id[f"A13-{number:02d}"]
        if row["gazette_date"] != "2007-12-14" or row["effective_date"] != "2007-12-14":
            raise SystemExit(f"{row['instrument_id']} must record publication and commencement on 14 December 2007")
    if "textually identical" not in by_id["A13-01"]["operative_effect"] or "Map 3" not in by_id["A13-01"]["operative_effect"]:
        raise SystemExit("A13-01 must distinguish fresh Eastern Cape re-enactment from a new map allocation")
    if "textually identical" not in by_id["A13-02"]["operative_effect"] or "Maps 22–32" not in by_id["A13-02"]["operative_effect"]:
        raise SystemExit("A13-02 must distinguish fresh KwaZulu-Natal re-enactment from a new map allocation")

    require("SouthAfricaConstitution/Schedules.lean", [
        "ThirteenthAmendmentSchedule1ASubstitution.valid",
        "thirteenthAmendmentSchedule1ASubstitutions",
        "thirteenth_amendment_substitutes_two_schedule1a_determinations",
        "thirteenth_amendment_reenacts_same_map_allocations",
    ])
    # Fourteenth Amendment: Gazette publication and proclamation commencement
    # are distinct. Proclamation R21 (GG 32130) fixed 17 April 2009.
    for number in range(1, 8):
        row = by_id[f"A14-{number:02d}"]
        if row["gazette_date"] != "2009-01-09" or row["effective_date"] != "2009-04-17":
            raise SystemExit(f"{row['instrument_id']} must record Gazette 9 January and commencement 17 April 2009")
        if "const14th_2008gg.pdf" not in row["primary_source"]:
            raise SystemExit(f"{row['instrument_id']} must cite the official Fourteenth Amendment Gazette")
    if "party-composition-change" not in by_id["A14-01"]["operative_effect"] or "30 days" not in by_id["A14-01"]["operative_effect"]:
        raise SystemExit("A14-01 must preserve the post-election-only 30-day section 61(2) route")
    if "first sitting" not in by_id["A14-02"]["operative_effect"]:
        raise SystemExit("A14-02 must preserve the ordinary section 62(3) term endpoint")
    if "Schedule 6A" not in by_id["A14-03"]["operative_effect"] or "Schedule 6A" not in by_id["A14-04"]["operative_effect"]:
        raise SystemExit("A14-03/A14-04 must remove the national/provincial Schedule 6A qualifications")
    if "same number of votes" not in by_id["A14-06"]["operative_effect"] or "democracy" not in by_id["A14-06"]["operative_effect"]:
        raise SystemExit("A14-06 must preserve the equal-vote democratic tie-break")
    if "Schedule 6A" not in by_id["A14-07"]["target"] or "Fifteenth Amendment" not in by_id["A14-07"]["subsequent_history"]:
        raise SystemExit("A14-07 must distinguish national/provincial Schedule 6A from municipal Schedule 6B")

    require("SouthAfricaConstitution/Parliament.lean", [
        "FourteenthAmendmentNationalProvincialFloorCrossingRepeal.valid",
        "FourteenthAmendmentNCOPPostElectionRule.valid",
        "fourteenth_amendment_ncop_allocation_is_post_election_only",
        "fourteenth_amendment_removes_party_change_reallocation",
        "fourteenth_amendment_restores_electoral_delegate_term_endpoint",
        "fourteenth_amendment_repeals_national_provincial_floor_crossing",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "FourteenthAmendmentNCOPResidualDelegateTieBreak.valid",
        "fourteenth_amendment_schedule3_item3_preserves_new_party_democratic_exception",
        "fourteenth_amendment_schedule3_item4_equal_vote_tie_requires_democratic_allocation",
        "fourteenth_amendment_schedule3_item3_uses_descending_votes_outside_exceptions",
    ])
    # Fifteenth Amendment: Gazette publication and proclamation commencement
    # are distinct. Proclamation R22 (GG 32130) fixed 17 April 2009.
    for number in range(1, 6):
        row = by_id[f"A15-{number:02d}"]
        if row["gazette_date"] != "2009-01-09" or row["effective_date"] != "2009-04-17":
            raise SystemExit(f"{row['instrument_id']} must record Gazette 9 January and commencement 17 April 2009")
        if "const15th_2008gg.pdf" not in row["primary_source"] or "constitution-fifteenth-amendment-act-commencement" not in row["primary_source"]:
            raise SystemExit(f"{row['instrument_id']} must cite the official Act and Proclamation R22")
    if "Schedule 6A" not in by_id["A15-01"]["operative_effect"] or "Fourteenth Amendment" not in by_id["A15-01"]["subsequent_history"]:
        raise SystemExit("A15-01 must preserve the consequential removal after the Fourteenth Amendment")
    if "Schedule 6A" not in by_id["A15-02"]["operative_effect"] or "Fourteenth Amendment" not in by_id["A15-02"]["subsequent_history"]:
        raise SystemExit("A15-02 must preserve the residual section 47 party-departure exception removal")
    if "Schedule 6A" not in by_id["A15-03"]["operative_effect"] or "renumbered Schedule 6B" not in by_id["A15-03"]["subsequent_history"]:
        raise SystemExit("A15-03 must preserve the enacted Schedule 6A wording and distinct Schedule 6B lineage")
    if "national legislation" not in by_id["A15-04"]["operative_effect"]:
        raise SystemExit("A15-04 must preserve the national-legislation vacancy rule")
    if "Schedule 6B" not in by_id["A15-05"]["target"] or "Fourteenth Amendment" not in by_id["A15-05"]["subsequent_history"]:
        raise SystemExit("A15-05 must distinguish municipal Schedule 6B from national/provincial Schedule 6A")

    require("SouthAfricaConstitution/Parliament.lean", [
        "FifteenthAmendmentNationalAssemblyFloorCrossing.valid",
        "fifteenth_amendment_removes_national_assembly_schedule6a_qualification",
        "fifteenth_amendment_removes_national_assembly_party_departure_exception",
    ])
    require("SouthAfricaConstitution/LocalGovernment.lean", [
        "FifteenthAmendmentMunicipalCouncilRules.valid",
        "fifteenth_amendment_removes_section157_schedule_qualification",
        "fifteenth_amendment_requires_national_legislation_for_municipal_vacancies",
        "fifteenth_amendment_repeals_municipal_schedule6b",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "FifteenthAmendmentSchedule6BRepeal.valid",
        "fifteenth_amendment_schedule6b_repeal_preserves_distinct_lineage",
    ])

    # Sixteenth Amendment: only the Gauteng and North West Schedule 1A
    # external map references change; the map numbers remain 4 and 5.
    for number in (1, 2):
        row = by_id[f"A16-{number:02d}"]
        if row["gazette_date"] != "2009-03-26" or row["effective_date"] != "2009-04-03":
            raise SystemExit(f"{row['instrument_id']} must record Gazette 26 March and commencement 3 April 2009")
        if "const16th_2009gg.pdf" not in row["primary_source"] or "3209120rg9065.pdf" not in row["primary_source"]:
            raise SystemExit(f"{row['instrument_id']} must cite the official Act and Proclamation R20")
    if "Gauteng" not in by_id["A16-01"]["target"] or "Map No. 4" not in by_id["A16-01"]["operative_effect"] or "Notice 1490 of 2008" not in by_id["A16-01"]["operative_effect"]:
        raise SystemExit("A16-01 must preserve the exact Gauteng Schedule 1A reference substitution")
    if "North West" not in by_id["A16-02"]["target"] or "Map No. 5" not in by_id["A16-02"]["operative_effect"] or "Notice 1490 of 2008" not in by_id["A16-02"]["operative_effect"]:
        raise SystemExit("A16-02 must preserve the exact North West Schedule 1A reference substitution")
    require("SouthAfricaConstitution/Schedules.lean", [
        "SixteenthAmendmentSchedule1AReferenceSubstitution.valid",
        "sixteenth_amendment_substitutes_two_schedule1a_map_references",
        "sixteenth_amendment_preserves_map_numbers_but_changes_notice_reference",
    ])
    # Seventeenth Amendment: exact commencement and Act/proclamation
    # provenance, plus all eleven operative Chapter 8 effects.
    for number in range(1, 12):
        row = by_id[f"A17-{number:02d}"]
        if row["gazette_date"] != "2013-02-01" or row["effective_date"] != "2013-08-23":
            raise SystemExit(f"{row['instrument_id']} must record Gazette 1 February and commencement 23 August 2013")
        if "const17th_2013gg36128no72.pdf" not in row["primary_source"] or "20130822-gg36774-nor35-const17th-commence.pdf" not in row["primary_source"]:
            raise SystemExit(f"{row['instrument_id']} must cite the official Act and Proclamation R35")
    require("SouthAfricaConstitution/Judiciary.lean", [
        "SeventeenthAmendmentJudicialRestructuring.valid",
        "seventeenth_amendment_judicial_restructuring_effects",
    ])
    print(
        "Validated chronological amendment replay for 101 effects across all "
        "Eighteen enacted constitutional amendment Acts; full provision-by-provision text concordance remains open."
    )



def check_amendment_source_manifest() -> None:
    path = ROOT / "AMENDMENT_SOURCE_MANIFEST.tsv"
    with path.open(encoding="utf-8", newline="") as stream:
        rows = list(csv.DictReader(stream, delimiter="\t"))
    ids = [row["instrument_id"] for row in rows]
    if len(rows) != 18 or len(set(ids)) != 18:
        raise SystemExit("AMENDMENT_SOURCE_MANIFEST.tsv must contain 18 unique amendment source rows")
    expected = [f"A{i:02d}" for i in range(1, 19)]
    if ids != expected:
        raise SystemExit("AMENDMENT_SOURCE_MANIFEST.tsv IDs must be ordered A01 through A18")
    for row in rows:
        if not row["official_primary_source_url"].startswith("https://"):
            raise SystemExit(f"{row['instrument_id']} must have an HTTPS primary source URL")
        if row["sha_status"] != "NOT_COMPUTED" and not row["sha256"]:
            raise SystemExit(f"{row['instrument_id']} has a hash status without a SHA-256 value")
        if row["sha_status"] == "NOT_COMPUTED" and row["sha256"]:
            raise SystemExit(f"{row['instrument_id']} has an unverified SHA-256 value")
    if rows[-1]["commencement_status"] != (
        "SOURCE_DATE_DISCREPANCY: proclamation signature 2026-03-26; "
        "Gazette publication 2026-06-26; DOJ Acts index records 2026-03-26"
    ):
        raise SystemExit("A18 must preserve the three distinct Eighteenth Amendment commencement source facts")
    if any(row["sha_status"] != "SHA256_VERIFIED_2026-12-23" or len(row["sha256"]) != 64 for row in rows):
        raise SystemExit("All 18 Amendment Act PDFs must have recorded SHA-256 values")
    print("Validated 18 constitutional amendment source-manifest rows and 18 recorded Act PDF SHA-256 hashes.")

    commencement_path = ROOT / "AMENDMENT_COMMENCEMENT_SOURCE_HASHES.tsv"
    with commencement_path.open(encoding="utf-8", newline="") as stream:
        commencement_rows = list(csv.DictReader(stream, delimiter="\t"))
    if len(commencement_rows) != 6:
        raise SystemExit("AMENDMENT_COMMENCEMENT_SOURCE_HASHES.tsv must contain six instrument source rows")
    expected_commencement = {
        ("A14", "COMMENCEMENT"),
        ("A15", "COMMENCEMENT"),
        ("A16", "COMMENCEMENT"),
        ("A17", "COMMENCEMENT"),
        ("A18", "COMMENCEMENT"),
        ("A18", "ERRATUM"),
    }
    actual_commencement = {(row["instrument_id"], row["source_kind"]) for row in commencement_rows}
    if actual_commencement != expected_commencement:
        raise SystemExit("Commencement source hash register has missing, duplicate or unexpected instrument/source kinds")
    for row in commencement_rows:
        if not row["source_url"].startswith("https://") or not row["source_url"].lower().split("?", 1)[0].endswith(".pdf"):
            raise SystemExit(f"{row['instrument_id']} {row['source_kind']} must identify an official PDF URL")
        if row["status"].startswith("SHA256_VERIFIED"):
            if len(row["sha256"]) != 64 or any(ch not in "0123456789abcdef" for ch in row["sha256"]):
                raise SystemExit(f"{row['instrument_id']} {row['source_kind']} has an invalid SHA-256")
        elif row["status"] == "PENDING_HASH_RETRIEVAL":
            raise SystemExit(f"{row['instrument_id']} {row['source_kind']} is still missing a source hash")
        else:
            raise SystemExit(f"{row['instrument_id']} {row['source_kind']} has an unrecognised hash status")
    print("Validated six commencement/erratum PDF source records and all six SHA-256 hashes.")


def main() -> None:
    check_amendment_source_manifest()
    check_instrument_audit_coverage()
    check_chronological_replay_matrix()
    require("SOURCE_BASELINE.md", [
        "26 March 2026",
        "South African Sign Language",
        "B37-2026",
        "it is not an enacted amendment",
    ])
    require("AMENDMENT_REGISTER.md", [
        "B13-2026",
        "B37-2026",
        "not enacted Amendment Acts",
        "not treated as an operative constitutional amendment",
    ])
    require("SouthAfricaConstitution.lean", [
        "southAfricanSignLanguage",
        "EighteenthAmendmentSection6ChangeSet.valid",
        "eighteenth_amendment_section6_change_set",
        "eighteenth_amendment_section6_1_exact_source_text",
        "eighteenth_amendment_section6_5_a_exact_source_text",
        "seventeenth_amendment_exact_replacement_payloads",
        "fourteenth_fifteenth_sixteenth_exact_source_payloads",
        "EighteenthAmendmentCommencementEvidence.valid",
        "eighteenth_amendment_commencement_evidence_preserves_date_issue",
    ])
    with (ROOT / "AMENDMENT_REPLAY.tsv").open(encoding="utf-8", newline="") as stream:
        amendment_rows = list(csv.DictReader(stream, delimiter="\t"))
    amendment_by_id = {row["instrument_id"]: row for row in amendment_rows}
    for number in (1, 2):
        row = amendment_by_id[f"A18-{number:02d}"]
        if row["gazette_date"] != "2023-07-27" or row["effective_date"] != "UNRESOLVED: signature 2026-03-26 / Gazette publication 2026-06-26":
            raise SystemExit(f"{row['instrument_id']} must preserve the unresolved signature/publication date facts")
        for source_name in (
            "2023-003-Constitution18thAmendment-gg49041-GoN3730-27Jul2023.pdf",
            "54901gon321.pdf",
            "20260702-g54933-gon324-Constitution-18th-Amendment-Act-commencement.pdf",
        ):
            if source_name not in row["primary_source"]:
                raise SystemExit(f"{row['instrument_id']} must cite {source_name}")
        if "26 March 2026" not in row["subsequent_history"] or "26 June 2026" not in row["subsequent_history"] or "immediate effect" not in row["subsequent_history"]:
            raise SystemExit(f"{row['instrument_id']} must preserve both dated source facts and the proclamation's operative words")
        if "commencement" not in row["remaining_work"].lower() or "judicial" not in row["remaining_work"].lower():
            raise SystemExit(f"{row['instrument_id']} must keep commencement unresolved without external interpretation")
        if "Block v" in row["remaining_work"] or "Interpretation Act" in row["remaining_work"]:
            raise SystemExit(f"{row['instrument_id']} must not rely on judicial or external interpretive material")
    require("SouthAfricaConstitution/GeneralProvisions.lean", [
        "B37-2026",
        "not as an enacted amendment",
    ])
    require("SouthAfricaConstitution/Executive.lean", [
        "Schedule2PresidentOath",
        "administeredByChiefJusticeOrDesignatedJudge",
        "devoteToWellbeingOfRepublicAndAllItsPeople",
        "soHelpMeGodWhenOath",
        "first_amendment_schedule2_item1_covers_acting_president",
        "section90_four_previously_sworn_acting_president_does_not_repeat_oath",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "Schedule6AmnestyDateCorrection",
        "originalDateReference = 19931206",
        "correctedReading = 19940511",
        "first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994",
    ])
    require("SouthAfricaConstitution/LocalGovernment.lean", [
        "MunicipalCouncilContinuity",
        "section159_council_remains_competent_until_successor_declared",
    ])
    require("SouthAfricaConstitution/Judiciary.lean", [
        "section178_seven_deputy_chief_justice_acts_when_required",
        "section178_eight_alternate_requires_same_manner_and_temporary_inability",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "FirstAmendmentCommencement.valid",
        "first_amendment_deemed_effective_before_gazette_publication",
        "first_amendment_schedule6_amnesty_cutoff_reads_11_may_1994",
        "ncopPartyDelegateEntitlement",
        "NCOPResidualDelegateAllocation.valid",
    ])
    require("SouthAfricaConstitution/Finance.lean", [
        "FinancialAndFiscalCommissionComposition.valid",
        "section221_oneA_requires_both_list_compilation_participation_routes",
    ])
    require("SouthAfricaConstitution/PublicAdministration.lean", [
        "anActPrescribesAdditionalPowersOrFunctions",
        "section196_additional_statutory_powers_require_act_route",
        "section196_additional_functions_are_conditional",
    ])
    require("SouthAfricaConstitution/Judiciary.lean", [
        "section178_one_k_allows_each_officeholder_to_designate_alternate",
    ])
    require("SouthAfricaConstitution/Parliament.lean", [
        "Section51FirstSitting",
        "Section64ElectionPresidingAuthority",
        "section64_4_presiding_authority_for_elections",
    ])
    require("SouthAfricaConstitution/Executive.lean", [
        "DeputyMinisterAppointments",
        "section93_at_most_two_deputy_ministers_from_outside",
    ])
    require("SouthAfricaConstitution/Judiciary.lean", [
        "section167_composition_and_minimum_panel",
        "section168_sca_composition_is_statutorily_determined",
        "section174_senior_appointments_follow_consultation_routes",
        "section175_acting_constitutional_court_appointment_conditions",
        "section176_tenure_and_remuneration_protections",
    ])
    require("SouthAfricaConstitution/Finance.lean", [
        "structure MunicipalLoan",
        "def MunicipalLoan.valid",
    ])
    require("SouthAfricaConstitution/Schedules.lean", [
        "Schedule3Rulemaking",
        "item16_sixth_amendment_judicial_office_transition",
        "schedule2_has_six_numbered_items",
    ])

    require("SouthAfricaConstitution/Parliament.lean", [
        "section73_assembly_introduction_route",
        "section73_ncop_introduction_is_restricted",
        "section77_has_four_classification_subjects",
        "section77_has_four_permitted_matter_categories",
        "section77_money_bills_use_section75",
    ])
    require("SouthAfricaConstitution/Provinces.lean", [
        "section120_money_bill_classification_has_four_express_grounds",
        "section120_ancillary_matter_catalogue_is_closed_and_complete",
    ])
    require("SouthAfricaConstitution/LocalGovernment.lean", [
        "section163_requires_section76_national_legislation",
        "section163_requires_all_three_participation_procedures",
    ])
    require("SouthAfricaConstitution/Finance.lean", [
        "TreasuryTransferStopProcedure.valid",
        "ProcurementPreferencePolicy.valid",
        "FinancialAndFiscalCommissionComposition.valid",
        "section221_oneA_requires_both_list_compilation_participation_routes",
        "ProvincialRevenueFundControl.valid",
        "ProvincialTaxAndSurchargePower.valid",
        "ProvincialLoanFramework.valid",
        "MunicipalLoanFramework.valid",
    ])

    matrix = (ROOT / "AMENDMENT_REPLAY.tsv").read_text(encoding="utf-8")
    for gap_id in ("A06-02", "A06-03", "A06-04"):
        line = next(line for line in matrix.splitlines() if line.startswith(gap_id + "\t"))
        fields = line.split("\t")
        if fields[9] != "CURRENT_RULE_REPRESENTED":
            raise SystemExit(f"{gap_id} must be closed as CURRENT_RULE_REPRESENTED")
    require("SouthAfricaConstitution/Parliament.lean", [
        "Section52ElectionPresidingAuthority.valid",
        "section52_2_election_presiding_authorities",
        "Section54NonMemberExecutiveParticipation.valid",
        "section54_all_participation_conditions",
        "Section58FreedomOfSpeech.valid",
        "section58_1_a_freedom_of_speech",
        "Section58ProceedingsImmunity.valid",
        "section58_1_b_proceedings_immunity",
    ])
    require("SouthAfricaConstitution/Chapter9.lean", [
        "southAfricanHumanRightsCommission",
        "SouthAfricanHumanRightsCommissionFunctions",
        "mayReportMatterToSouthAfricanHumanRightsCommissionForInvestigation",
    ])
    reject("SouthAfricaConstitution/LocalGovernment.lean", [
        "CrossBoundaryMunicipality",
    ])
    print("Validated internal amendment baseline: 18 enacted Acts, 101 chronological effects, commencement qualification, and pending B13/B37 treatment.")


if __name__ == "__main__":
    main()
