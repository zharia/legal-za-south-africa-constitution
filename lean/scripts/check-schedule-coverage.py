#!/usr/bin/env python3
"""Validate the schedule and annexure source inventory against the English corpus."""

from __future__ import annotations

import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REGISTER = ROOT / "lean" / "SCHEDULE_COVERAGE.tsv"
ENGLISH = ROOT / "en"
TERMS = ROOT / "ontology" / "TERMS.tsv"
COLUMNS = [
    "source_file", "document_title", "document_kind", "source_line_count",
    "source_presence_status", "model_mapping_status", "semantic_status",
    "legal_currency_status", "ontology_ids", "notes",
]
EXPECTED = {
    *(f"en/schedule-{suffix}.md" for suffix in ("1", "1a", "2", "3", "4", "5", "6", "6a", "6b", "7")),
    *(f"en/z-annexure-{letter}.md" for letter in "abcd"),
}
MAPPING_STATUSES = {
    "CANDIDATE_ONLY", "TARGETED_SOURCE_REGISTER", "CATALOGUE_MODELLED",
    "TARGETED_HISTORICAL_MODEL", "REPEALED_SOURCE_ONLY", "SOURCE_ONLY",
    "CLAUSE_AUDIT_MODELLED", "CLAUSE_AUDIT_PARTIAL",
}
CURRENCY_STATUSES = {
    "NOT_A_CURRENT_LAW_AUDIT", "HISTORICAL_REPEALED_SOURCE",
    "HISTORICAL_TRANSITIONAL_SOURCE", "HISTORICAL_SOURCE_ONLY",
}


def fail(message: str) -> None:
    print(f"Schedule coverage validation failed: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> None:
    with REGISTER.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames != COLUMNS:
            fail("unexpected schedule coverage header")
        rows = list(reader)

    paths = [row["source_file"] for row in rows]
    if len(paths) != len(set(paths)):
        fail("duplicate schedule/annexure source file")
    if set(paths) != EXPECTED:
        fail(
            f"schedule/annexure inventory differs from English source files; "
            f"missing={sorted(EXPECTED - set(paths))}, extra={sorted(set(paths) - EXPECTED)}"
        )

    with TERMS.open(encoding="utf-8", newline="") as handle:
        term_rows = list(csv.DictReader(handle, delimiter="\t"))
    known_ids = {row["id"] for row in term_rows}

    schedule1_audit = ROOT / "lean" / "SCHEDULE1_CLAUSE_AUDIT.tsv"
    with schedule1_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\t")
        expected_audit_columns = [
            "clause_path", "source_file", "source_line_start", "source_line_end",
            "coverage_class", "lean_declarations", "operative_rule_assessment",
            "unresolved_gap", "legal_currency_status",
        ]
        if audit_reader.fieldnames != expected_audit_columns:
            fail("unexpected Schedule 1 clause-audit header")
        audit_rows = list(audit_reader)
    if len(audit_rows) != 6 or {row["clause_path"] for row in audit_rows} != {str(i) for i in range(1, 7)}:
        fail("Schedule 1 clause audit must cover its six numbered items exactly once")
    schedules_source = (ROOT / "lean" / "SouthAfricaConstitution" / "Schedules.lean").read_text(encoding="utf-8")
    root_source = (ROOT / "lean" / "SouthAfricaConstitution.lean").read_text(encoding="utf-8")
    required_schedule1_by_item = {
        "1": {"FlagGeometry.valid", "schedule1_item1_rectangularity_and_proportion"},
        "2": {"schedule1_has_six_named_flag_colours", "schedule1_flag_colours_are_distinct"},
        "3": {"FlagGeometry.valid", "schedule1_item3_y_band_geometry"},
        "4": {"FlagGeometry.valid", "schedule1_item4_edging_specification"},
        "5": {"FlagGeometry.valid", "schedule1_item5_black_hoist_triangle"},
        "6": {"FlagGeometry.valid", "schedule1_item6_horizontal_band_specification"},
    }
    for audit in audit_rows:
        item = int(audit["clause_path"])
        if audit["source_file"] != "en/schedule-1.md" or audit["source_line_start"] != str(item + 6) or audit["source_line_end"] != str(item + 6):
            fail(f"Schedule 1 item {item} has an incorrect source span")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"Schedule 1 item {item} overstates its status")
        declarations = set(audit["lean_declarations"].split("; "))
        required = required_schedule1_by_item[audit["clause_path"]] | {
            "schedule1_textual_flag_geometry_is_valid",
            "schedule1_textual_flag_geometry_has_exact_ratios",
        }
        if not required.issubset(declarations):
            fail(f"Schedule 1 item {item} lacks its exact textual flag-geometry proof set")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source and declaration not in root_source:
                fail(f"Schedule 1 item {item} references a missing Lean declaration: {declaration}")

    schedule2_audit = ROOT / "lean" / "SCHEDULE2_CLAUSE_AUDIT.tsv"
    with schedule2_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\t")
        if audit_reader.fieldnames != expected_audit_columns:
            fail("unexpected Schedule 2 clause-audit header")
        schedule2_rows = list(audit_reader)
    expected_schedule2_spans = [(10, 22), (24, 36), (38, 44), (46, 54), (56, 62), (64, 74)]
    if len(schedule2_rows) != 6 or {row["clause_path"] for row in schedule2_rows} != {str(i) for i in range(1, 7)}:
        fail("Schedule 2 clause audit must cover its six numbered items exactly once")
    for audit, span in zip(sorted(schedule2_rows, key=lambda row: int(row["clause_path"])), expected_schedule2_spans):
        item = int(audit["clause_path"])
        if audit["source_file"] != "en/schedule-2.md" or (int(audit["source_line_start"]), int(audit["source_line_end"])) != span:
            fail(f"Schedule 2 item {item} has an incorrect source span")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"Schedule 2 item {item} overstates its semantic or currency status")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"Schedule 2 item {item} references a missing Lean declaration: {declaration}")

    schedule3_audit = ROOT / "lean" / "SCHEDULE3_CLAUSE_AUDIT.tsv"
    with schedule3_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\t")
        if audit_reader.fieldnames != expected_audit_columns:
            fail("unexpected Schedule 3 clause-audit header")
        schedule3_rows = list(audit_reader)
    expected_schedule3_spans = {
        "A.1": (12, 17), "A.2": (19, 21), "A.3": (23, 30),
        "A.4": (32, 34), "A.5": (36, 38), "A.6": (40, 45),
        "A.7": (47, 50), "A.8": (52, 55), "A.9": (57, 64),
        "B.1": (68, 68), "B.2": (69, 69), "B.3": (70, 70), "B.4": (75, 75),
    }
    if len(schedule3_rows) != len(expected_schedule3_spans) or {row["clause_path"] for row in schedule3_rows} != set(expected_schedule3_spans):
        fail("Schedule 3 clause audit must cover all nine Part A and four Part B items exactly once")
    for audit in schedule3_rows:
        item = audit["clause_path"]
        if audit["source_file"] != "en/schedule-3.md" or (int(audit["source_line_start"]), int(audit["source_line_end"])) != expected_schedule3_spans[item]:
            fail(f"Schedule 3 item {item} has an incorrect source span")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"Schedule 3 item {item} must be modelled at constitutional-text scope")
        declarations = set(audit["lean_declarations"].split("; "))
        required_by_item = {
            "A.1": {"schedule3_has_eight_covered_election_types", "schedule3_exact_election_forum_mapping", "schedule3_process_forum_and_meeting_binding"},
            "A.2": {"schedule3_process_nomination_chain", "schedule3_nomination_call_and_announcement_without_debate"},
            "A.3": {"schedule3_nomination_requires_prescribed_form_and_acceptance", "schedule3_national_assembly_nomination_uses_two_members", "schedule3_ncop_nomination_uses_two_delegations", "schedule3_provincial_nomination_uses_two_members"},
            "A.4": {"schedule3_nomination_call_and_announcement_without_debate"},
            "A.5": {"schedule3_process_single_candidate_branch", "schedule3_process_candidate_branches_exclusive", "schedule3_single_candidate_must_be_declared_elected"},
            "A.6": {"schedule3_process_contested_candidate_branch", "schedule3_majority_winner_must_be_declared"},
            "A.7": {"schedule3_elimination_strictly_decreases_candidate_count", "schedule3_candidate_elimination_measure_is_well_founded", "schedule3_elimination_preserves_at_least_one_candidate"},
            "A.8": {"schedule3_final_two_candidate_tie_requires_meeting_within_seven_days"},
            "A.9": {"schedule3_rulemaking_covers_all_four_subjects_and_publication"},
            "B.1": {"schedule3_partB_party_quota_bounds", "schedule3_partB_each_party_uses_formula_and_remainder"},
            "B.2": {"schedule3_partB_total_ten_delegate_allocation", "schedule3_partB_aggregate_requires_complete_party_set", "schedule3_partB_each_residual_award_obeys_priority"},
            "B.3": {"fourteenth_amendment_schedule3_item3_complete_branch_partition", "schedule3_fourteenth_amendment_equal_surplus_exception_is_preserved"},
            "B.4": {"fourteenth_amendment_schedule3_item4_equal_vote_tie_requires_democratic_allocation", "schedule3_fourteenth_amendment_equal_vote_exception_is_preserved"},
        }
        missing = required_by_item[item] - declarations
        if missing:
            fail(f"Schedule 3 item {item} lacks exact constitutional proof declarations: {sorted(missing)}")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"Schedule 3 item {item} references a missing Lean declaration: {declaration}")
        if item == "A.6" and "schedule3_majority_winner_must_be_declared" not in audit["lean_declarations"].split("; "):
            fail("Schedule 3 item A.6 must bind a majority winner to the presiding person's declaration")
        if item == "A.7" and "schedule3_elimination_strictly_decreases_candidate_count" not in audit["lean_declarations"].split("; "):
            fail("Schedule 3 item A.7 must prove strict candidate-count decrease on ordinary elimination")
        if item == "A.8" and "schedule3_final_two_candidate_tie_requires_meeting_within_seven_days" not in audit["lean_declarations"].split("; "):
            fail("Schedule 3 item A.8 must bind the final-two tie to the seven-day further-meeting exception")

    schedule45_audit = ROOT / "lean" / "SCHEDULE45_CLAUSE_AUDIT.tsv"
    with schedule45_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\t")
        if audit_reader.fieldnames != expected_audit_columns:
            fail("unexpected Schedule 4/5 clause-audit header")
        schedule45_rows = list(audit_reader)
    expected_schedule45_counts = {
        "4.A": 33, "4.B": 15, "5.A": 12, "5.B": 23,
    }
    if len(schedule45_rows) != 83:
        fail(f"Schedule 4/5 audit must contain 83 functional areas, found {len(schedule45_rows)}")
    grouped_counts: dict[str, int] = {key: 0 for key in expected_schedule45_counts}
    for audit in schedule45_rows:
        item = audit["clause_path"]
        group = ".".join(item.split(".")[:2])
        if group not in grouped_counts:
            fail(f"unknown Schedule 4/5 clause path: {item}")
        grouped_counts[group] += 1
        source = ROOT / audit["source_file"]
        try:
            start_line, end_line = int(audit["source_line_start"]), int(audit["source_line_end"])
        except ValueError:
            fail(f"invalid Schedule 4/5 source span for {item}")
        source_lines = source.read_text(encoding="utf-8").splitlines()
        if start_line != end_line or start_line < 1 or start_line > len(source_lines) or not source_lines[start_line - 1].lstrip().startswith("*"):
            fail(f"Schedule 4/5 item {item} does not point to one source list item")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"Schedule 4/5 item {item} must be modelled at exact catalogue scope")
        required_by_group = {
            "4.A": {"schedule4_partA_has_thirtyThree_areas", "schedule4_partA_catalogue_contains_every_area", "schedule4_partA_catalogue_is_duplicate_free"},
            "4.B": {"schedule4_partB_has_fifteen_areas", "schedule4_partB_catalogue_contains_every_area", "schedule4_partB_catalogue_is_duplicate_free"},
            "5.A": {"schedule5_partA_has_twelve_areas", "schedule5_partA_catalogue_contains_every_area", "schedule5_partA_catalogue_is_duplicate_free"},
            "5.B": {"schedule5_partB_has_twentyThree_areas", "schedule5_partB_catalogue_contains_every_area", "schedule5_partB_catalogue_is_duplicate_free", "schedule5_partB_is_local_government_within_provincial_framework"},
        }
        declarations = set(audit["lean_declarations"].split("; "))
        required = required_by_group[group] | {
            "schedule45_catalogue_cardinalities_are_exact",
            "schedule45_all_four_catalogues_are_duplicate_free",
            "schedule45_scope_requires_positive_description_and_no_exclusion",
            "schedule45_express_exclusion_defeats_listed_scope",
            "schedule45_express_boundary_catalogue_is_complete",
        }
        if not required.issubset(declarations):
            fail(f"Schedule 4/5 item {item} lacks exhaustive catalogue and qualification proofs")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"Schedule 4/5 item {item} references a missing Lean declaration: {declaration}")
    if grouped_counts != expected_schedule45_counts:
        fail(f"Schedule 4/5 part counts differ from the source inventory: {grouped_counts}")

    schedule6_audit = ROOT / "lean" / "SCHEDULE6_CLAUSE_AUDIT.tsv"
    with schedule6_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\t")
        if audit_reader.fieldnames != expected_audit_columns:
            fail("unexpected Schedule 6 clause-audit header")
        schedule6_rows = list(audit_reader)
    if len(schedule6_rows) != 32:
        fail(f"Schedule 6 audit must contain 28 items and four annexures, found {len(schedule6_rows)}")
    schedule6_source = (ROOT / "en" / "schedule-6.md").read_text(encoding="utf-8").splitlines()
    schedule6_headings = [
        (int(match.group(1)), index + 1)
        for index, line in enumerate(schedule6_source)
        if (match := __import__("re").match(r"^##\s+(\d+)\.", line.strip()))
    ]
    if [number for number, _ in schedule6_headings] != list(range(1, 29)):
        fail("Schedule 6 source headings do not enumerate items 1–28")
    expected_fully_modelled_items = set(range(1, 29)) - {7, 14} | {7, 14}
    for index, (number, start_line) in enumerate(schedule6_headings):
        end_line = (schedule6_headings[index + 1][1] - 1) if index < 27 else len(schedule6_source)
        audit = next((row for row in schedule6_rows if row["clause_path"] == f"6.{number}"), None)
        if audit is None or audit["source_file"] != "en/schedule-6.md" or (int(audit["source_line_start"]), int(audit["source_line_end"])) != (start_line, end_line):
            fail(f"Schedule 6 item {number} has an incorrect or missing source span")
        expected_status = "MODELLED" if number in expected_fully_modelled_items else "PARTIAL"
        if audit["coverage_class"] != expected_status or audit["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"Schedule 6 item {number} overstates its semantic or currency status")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"Schedule 6 item {number} references a missing Lean declaration: {declaration}")
    for letter in "ABCD":
        audit = next((row for row in schedule6_rows if row["clause_path"] == f"6.Annexure.{letter}"), None)
        source_file = f"en/z-annexure-{letter.lower()}.md"
        source_path = ROOT / source_file
        source_count = len(source_path.read_text(encoding="utf-8").splitlines())
        if audit is None or audit["source_file"] != source_file or (int(audit["source_line_start"]), int(audit["source_line_end"])) != (1, source_count):
            fail(f"Schedule 6 Annexure {letter} has an incorrect or missing source span")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "HISTORICAL_TRANSITIONAL_SOURCE":
            fail(f"Schedule 6 Annexure {letter} must be MODELLED at constitutional source-text scope")
        complete_model = f"Schedule6Annexure{letter}CompleteTextModel.valid"
        if complete_model not in audit["lean_declarations"].split("; "):
            fail(f"Schedule 6 Annexure {letter} lacks its integrated complete text model")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"Schedule 6 Annexure {letter} references a missing Lean declaration: {declaration}")

    schedule1a_audit = ROOT / "lean" / "SCHEDULE1A_CLAUSE_AUDIT.tsv"
    with schedule1a_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\t")
        if audit_reader.fieldnames != expected_audit_columns:
            fail("unexpected Schedule 1A clause-audit header")
        schedule1a_rows = list(audit_reader)
    s1a_source = (ROOT / "en" / "schedule-1a.md").read_text(encoding="utf-8").splitlines()
    province_headings = [
        (line.strip(), index + 1)
        for index, line in enumerate(s1a_source)
        if line.strip().startswith("## The Province")
    ]
    if len(province_headings) != 9 or len(schedule1a_rows) != 9:
        fail("Schedule 1A audit must cover all nine provincial map groups")
    for index, (heading, start_line) in enumerate(province_headings):
        end_line = province_headings[index + 1][1] - 1 if index < 8 else len(s1a_source)
        audit = next((row for row in schedule1a_rows if row["clause_path"] == f"1A.{index + 1}"), None)
        if audit is None or audit["source_file"] != "en/schedule-1a.md" or (int(audit["source_line_start"]), int(audit["source_line_end"])) != (start_line, end_line):
            fail(f"Schedule 1A province group {index + 1} has an incorrect source span")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"Schedule 1A province group {index + 1} must be modelled at constitutional-reference level")
        required_map_proofs = {"schedule1A_map_reference_count", "schedule1A_map_references_are_distinct", "schedule1A_all_nine_provinces_are_distinct", "schedule1A_every_province_has_a_map_reference", "schedule1A_map_reference_sets_cover_all_nine_provinces", "schedule1A_exact_provincial_map_sets"}
        if not required_map_proofs.issubset(set(audit["lean_declarations"].split("; "))):
            fail(f"Schedule 1A province group {index + 1} lacks exact constitutional map-reference proofs")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"Schedule 1A province group {index + 1} references a missing Lean declaration: {declaration}")

    schedule6ab_audit = ROOT / "lean" / "SCHEDULE6AB_CLAUSE_AUDIT.tsv"
    with schedule6ab_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\\t")
        schedule6ab_columns = [
            "clause_path", "source_file", "source_line_start", "source_line_end",
            "amendment_replay_record", "coverage_class", "lean_declarations",
            "operative_rule_assessment", "unresolved_gap", "legal_currency_status",
        ]
        if audit_reader.fieldnames != schedule6ab_columns:
            fail("unexpected historical Schedule 6A/6B item-audit header")
        schedule6ab_rows = list(audit_reader)
    expected_6ab_spans = {
        "6A.1": ("en/schedule-6a.md", 14, 16),
        "6A.2": ("en/schedule-6a.md", 18, 20),
        "6A.3": ("en/schedule-6a.md", 22, 24),
        "6A.4": ("en/schedule-6a.md", 26, 28),
        "6A.5": ("en/schedule-6a.md", 30, 32),
        "6A.6": ("en/schedule-6a.md", 34, 36),
        "6B.1": ("en/schedule-6b.md", 14, 16),
        "6B.2": ("en/schedule-6b.md", 18, 20),
        "6B.3": ("en/schedule-6b.md", 22, 24),
        "6B.4": ("en/schedule-6b.md", 26, 28),
        "6B.5": ("en/schedule-6b.md", 30, 32),
        "6B.6": ("en/schedule-6b.md", 34, 36),
        "6B.7": ("en/schedule-6b.md", 38, 40),
        "6B.8": ("en/schedule-6b.md", 42, 44),
        "6B.9.deleted": ("en/schedule-6b.md", 46, 48),
    }
    lifecycle = {
        "6A.lifecycle": ("en/schedule-6a.md", 5, 8, "formerSchedule6AInsertedByTenthAmendmentAndRepealedByFourteenth"),
        "6B.lifecycle": ("en/schedule-6b.md", 5, 8, "formerSchedule6BRenumberedAndRepealedByFifteenth"),
    }
    if len(schedule6ab_rows) != 17 or {row["clause_path"] for row in schedule6ab_rows} != set(expected_6ab_spans) | set(lifecycle):
        fail("historical Schedule 6A/6B audit must cover six Schedule 6A items, eight Schedule 6B items, the deleted municipal item 9 and both lifecycle records")
    local_government_source = (ROOT / "lean" / "SouthAfricaConstitution" / "LocalGovernment.lean").read_text(encoding="utf-8")
    parliament_source = (ROOT / "lean" / "SouthAfricaConstitution" / "Parliament.lean").read_text(encoding="utf-8")
    amendment_replay_source = (ROOT / "lean" / "AMENDMENT_REPLAY.tsv").read_text(encoding="utf-8").splitlines()
    replay_ids = {line.split("\t", 1)[0] for line in amendment_replay_source[1:] if line.strip()}
    for clause, (source_file, start_line, end_line) in expected_6ab_spans.items():
        audit = next(row for row in schedule6ab_rows if row["clause_path"] == clause)
        if audit["source_file"] != source_file or (int(audit["source_line_start"]), int(audit["source_line_end"])) != (start_line, end_line):
            fail(f"historical schedule item {clause} has an incorrect source span")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "HISTORICAL_REPEALED_SOURCE":
            fail(f"historical schedule item {clause} must be MODELLED as historical constitutional text")
        if not set(audit["amendment_replay_record"].split("; ")).issubset(replay_ids):
            fail(f"historical schedule item {clause} references an unknown constitutional amendment replay record")
        declarations = audit["lean_declarations"].split("; ")
        for declaration in declarations:
            if not any(declaration in source for source in (schedules_source, local_government_source, parliament_source)):
                fail(f"historical schedule item {clause} references a missing Lean declaration: {declaration}")
    required_6ab = {
        "6A.1": {"TenthAmendmentLegislature", "tenth_amendment_schedule6a_legislature_definition_is_exhaustive"},
        "6A.2": {"TenthAmendmentPartyChangeRetention.valid", "tenth_amendment_party_change_requires_ten_percent"},
        "6A.3": {"TenthAmendmentPartyReorganisation.valid", "tenth_amendment_merger_is_not_subject_to_ten_percent_threshold"},
        "6A.4": {"TenthAmendmentOrdinaryWindowAndSafeguards.valid"},
        "6A.5": {"TenthAmendmentPostWindowReconstitution.valid"},
        "6A.6": {"TenthAmendmentInitialTransition.valid", "tenth_amendment_initial_window_has_no_ten_percent_threshold"},
        "6B.1": {"EighthAmendmentCouncilMembershipLoss.valid"},
        "6B.2": {"EighthAmendmentCouncilPartyChange.valid", "eighth_amendment_party_change_requires_ten_percent"},
        "6B.3": {"EighthAmendmentCouncilPartyReorganisation.valid", "eighth_amendment_party_reorganisation_requires_ten_percent"},
        "6B.4": {"EighthAmendmentCouncilWindow.valid"},
        "6B.5": {"EighthAmendmentCouncilPostWindowTransition.valid"},
        "6B.6": {"EighthAmendmentCouncilPostWindowTransition.valid"},
        "6B.7": {"EighthAmendmentInitialTransitionText.valid", "eighth_amendment_initial_transition_preserves_item7_text"},
        "6B.8": {"EighthAmendmentHistoricalVacancyRule.valid"},
        "6B.9.deleted": {"EighthAmendmentScheduleAmendmentRoute.valid", "TenthAmendmentScheduleLineage.valid", "tenth_amendment_schedule_lineage_is_historical"},
    }
    for clause, required in required_6ab.items():
        audit = next(row for row in schedule6ab_rows if row["clause_path"] == clause)
        if not required.issubset(set(audit["lean_declarations"].split("; "))):
            fail(f"historical schedule item {clause} lacks its constitutional rule proof set")
    for clause, (source_file, start_line, end_line, constructor) in lifecycle.items():
        audit = next(row for row in schedule6ab_rows if row["clause_path"] == clause)
        if audit["source_file"] != source_file or (int(audit["source_line_start"]), int(audit["source_line_end"])) != (start_line, end_line):
            fail(f"historical Schedule {clause} lifecycle source span is incorrect")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "HISTORICAL_REPEALED_SOURCE":
            fail(f"historical Schedule {clause} lifecycle must be MODELLED")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"historical Schedule {clause} references a missing lifecycle declaration: {declaration}")
        if constructor not in audit["lean_declarations"]:
            fail(f"historical Schedule {clause} lifecycle constructor is not linked")

    schedule7_audit = ROOT / "lean" / "SCHEDULE7_CLAUSE_AUDIT.tsv"
    with schedule7_audit.open(encoding="utf-8", newline="") as handle:
        audit_reader = csv.DictReader(handle, delimiter="\t")
        if audit_reader.fieldnames != expected_audit_columns:
            fail("unexpected Schedule 7 clause-audit header")
        schedule7_rows = list(audit_reader)
    schedule7_source = (ROOT / "en" / "schedule-7.md").read_text(encoding="utf-8").splitlines()
    table_lines = [
        (index + 1, line.strip())
        for index, line in enumerate(schedule7_source)
        if line.strip().startswith("| Act No.")
    ]
    if len(table_lines) != 11 or len(schedule7_rows) != 11:
        fail("Schedule 7 audit must cover all eleven repealed-law entries")
    for index, (source_line, _) in enumerate(table_lines):
        audit = next((row for row in schedule7_rows if row["clause_path"] == f"7.{index + 1}"), None)
        if audit is None or audit["source_file"] != "en/schedule-7.md" or (int(audit["source_line_start"]), int(audit["source_line_end"])) != (source_line, source_line):
            fail(f"Schedule 7 entry {index + 1} has an incorrect source span")
        if audit["coverage_class"] != "MODELLED" or audit["legal_currency_status"] != "NOT_A_CURRENT_LAW_AUDIT":
            fail(f"Schedule 7 entry {index + 1} must be MODELLED at exact constitutional catalogue scope")
        required_schedule7 = {
            "schedule7_has_eleven_repealed_laws",
            "schedule7_act_identifier_count",
            "schedule7_repealed_laws_are_distinct",
            "schedule7_act_identifiers_are_distinct",
            "schedule7_titles_match_constitutional_catalogue",
            [
                "schedule7_lists_constitution_200_1993",
                "schedule7_lists_amendment_2_1994",
                "schedule7_lists_amendment_3_1994",
                "schedule7_lists_amendment_13_1994",
                "schedule7_lists_amendment_14_1994",
                "schedule7_lists_amendment_24_1994",
                "schedule7_lists_amendment_29_1994",
                "schedule7_lists_amendment_20_1995",
                "schedule7_lists_amendment_44_1995",
                "schedule7_lists_amendment_7_1996",
                "schedule7_lists_amendment_26_1996",
            ][index],
        }
        declarations = set(audit["lean_declarations"].split("; "))
        if not required_schedule7.issubset(declarations):
            fail(f"Schedule 7 entry {index + 1} lacks exact catalogue membership and uniqueness proofs")
        for declaration in audit["lean_declarations"].split("; "):
            if declaration not in schedules_source:
                fail(f"Schedule 7 entry {index + 1} references a missing Lean declaration: {declaration}")

    for line, row in enumerate(rows, start=2):
        path = ROOT / row["source_file"]
        if not path.is_file():
            fail(f"line {line}: source file missing: {row['source_file']}")
        actual_lines = len(path.read_text(encoding="utf-8").splitlines())
        try:
            recorded_lines = int(row["source_line_count"])
        except ValueError:
            fail(f"line {line}: invalid source_line_count")
        if actual_lines != recorded_lines:
            fail(
                f"line {line}: {row['source_file']} has {actual_lines} lines, "
                f"register records {recorded_lines}"
            )
        if row["source_presence_status"] != "PRESENT":
            fail(f"line {line}: source file must be marked PRESENT")
        if row["model_mapping_status"] not in MAPPING_STATUSES:
            fail(f"line {line}: unknown model_mapping_status")
        if row["source_file"] == "en/schedule-1.md":
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail("Schedule 1 must be MODELLED with all six textual flag specifications linked")
        elif row["source_file"] == "en/schedule-2.md":
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail("Schedule 2 must remain MODELLED with its six-item clause audit linked")
        elif row["source_file"] == "en/schedule-3.md":
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail("Schedule 3 must be MODELLED with its thirteen-item clause audit linked")
        elif row["source_file"] in {"en/schedule-4.md", "en/schedule-5.md"}:
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail(f"{row['source_file']} must be MODELLED with its exhaustive catalogue audit linked")
        elif row["source_file"] == "en/schedule-6.md":
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail("Schedule 6 must be MODELLED with its 28-item clause audit linked")
        elif row["source_file"].startswith("en/z-annexure-"):
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail(f"{row['source_file']} must be MODELLED with its integrated Schedule 6 annexure model linked")
        elif row["source_file"] == "en/schedule-1a.md":
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail("Schedule 1A must be MODELLED at constitutional map-reference level")
        elif row["source_file"] == "en/schedule-7.md":
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail("Schedule 7 must be MODELLED at exact constitutional catalogue scope")
        elif row["source_file"] in {"en/schedule-6a.md", "en/schedule-6b.md"}:
            if row["semantic_status"] != "MODELLED" or row["model_mapping_status"] != "CLAUSE_AUDIT_MODELLED":
                fail(f"{row['source_file']} must be MODELLED with its historical item-level audit linked")
        elif row["semantic_status"] != "UNASSESSED":
            fail(
                f"line {line}: schedule-level semantic status must remain UNASSESSED "
                "until a dedicated item-level audit is complete"
            )
        if row["legal_currency_status"] not in CURRENCY_STATUSES:
            fail(f"line {line}: unknown legal_currency_status")
        ids = row["ontology_ids"].split(";")
        if any(identifier not in known_ids for identifier in ids):
            fail(f"line {line}: unknown ontology identifier")
        if not row["document_title"].strip() or not row["notes"].strip():
            fail(f"line {line}: title and scope note are required")

    schedule_count = sum(row["document_kind"] == "schedule" for row in rows)
    annexure_count = sum(row["document_kind"] == "annexure" for row in rows)
    if (schedule_count, annexure_count) != (10, 4):
        fail(f"expected ten schedules and four annexures, found {(schedule_count, annexure_count)}")
    print(
        f"Validated {len(rows)} schedule/annexure source files "
        f"({schedule_count} schedules, {annexure_count} annexures); "
        "Schedules 1 and 2 have six MODELLED items each; Schedule 1A has nine MODELLED map-reference groups; Schedule 3 has thirteen MODELLED items; Schedules 4 and 5 have 48 and 35 MODELLED catalogue entries respectively. All fourteen schedule and annexure source files have bounded audits. Schedule 6 has 28 MODELLED items and Annexures A–D have four MODELLED integrated text models; Schedules 6A/6B have six and eight item-level historical constitutional models respectively, plus the Tenth Amendment's deletion of original municipal item 9 and separate lifecycle proofs."
    )


if __name__ == "__main__":
    main()
