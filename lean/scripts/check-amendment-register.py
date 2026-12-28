#!/usr/bin/env python3
"""Validate the Constitution-only amendment replay.

Only the eighteen enacted constitutional Amendment Acts and the constitutional
text they alter are in scope. Separate commencement instruments, ordinary Acts,
court decisions, notices and external legal material are not retrieved,
audited or used to establish commencement.
"""
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EXPECTED_IDS = (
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


def fail(message: str) -> None:
    raise SystemExit("Constitutional amendment validation failed: " + message)


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream, delimiter="\t"))


def main() -> None:
    manifest = read_tsv(ROOT / "AMENDMENT_SOURCE_MANIFEST.tsv")
    ids = [row["instrument_id"] for row in manifest]
    if ids != [f"A{i:02d}" for i in range(1, 19)]:
        fail("the source manifest must contain the eighteen constitutional Amendment Acts in order")
    by_act = {row["instrument_id"]: row for row in manifest}
    for row in manifest:
        if not row["official_primary_source_url"].startswith("https://"):
            fail(f"{row['instrument_id']} lacks its Amendment Act source")
        if not row["official_primary_source_url"].lower().split("?", 1)[0].endswith(".pdf"):
            fail(f"{row['instrument_id']} source must be the Amendment Act PDF")
        if len(row["sha256"]) != 64 or any(c not in "0123456789abcdef" for c in row["sha256"]):
            fail(f"{row['instrument_id']} lacks a recorded Amendment Act SHA-256")
        if row["commencement_source"].strip():
            fail(f"{row['instrument_id']} contains an out-of-scope separate commencement source")

    replay = read_tsv(ROOT / "AMENDMENT_REPLAY.tsv")
    actual_ids = [row["instrument_id"] for row in replay]
    if actual_ids != EXPECTED_IDS:
        fail(f"expected the ordered {len(EXPECTED_IDS)} constitutional amendment effects")
    root_source = (ROOT / "SouthAfricaConstitution.lean").read_text(encoding="utf-8")
    root_modules = re.findall(
        r"^import SouthAfricaConstitution\\.(.+)$", root_source, re.MULTILINE
    )
    lean_sources = "\\n".join(
        (ROOT / "SouthAfricaConstitution" / (module.replace(".", "/") + ".lean"))
        .read_text(encoding="utf-8")
        for module in root_modules
    )
    lean_sources += "\\n" + root_source
    for row in replay:
        act_id = row["instrument_id"].split("-")[0]
        if row["primary_source"] != by_act[act_id]["official_primary_source_url"]:
            fail(f"{row['instrument_id']} must cite only its own constitutional Amendment Act")
        for field in ("target", "change_kind", "operative_effect", "subsequent_history", "lean_anchor", "replay_disposition", "remaining_work"):
            if not row[field].strip():
                fail(f"{row['instrument_id']} lacks {field}")
        anchors = [x.strip().split(":")[-1].strip() for x in row["lean_anchor"].split(";")]
        for anchor in anchors:
            if anchor and re.search(
                rf"(?<![A-Za-z0-9_']){re.escape(anchor)}(?![A-Za-z0-9_'])",
                lean_sources,
            ) is None:
                fail(f"{row['instrument_id']} references missing Lean identifier {anchor}")
        if "UNRESOLVED" in row["effective_date"] or "not established" in row["effective_date"].lower():
            if "commencement" not in row["effective_date"].lower():
                fail(f"{row['instrument_id']} leaves the commencement status unexplained in its effective_date field")

    if len(replay) != 101:
        fail(f"expected 101 constitutional amendment effects, found {len(replay)}")
    print("Validated all 18 constitutional Amendment Act sources and 101 source-to-Lean amendment effects; no separate commencement instruments or external legal sources are used.")


if __name__ == "__main__":
    main()
