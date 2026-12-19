#!/usr/bin/env python3
"""Validate the separate health-consent / human-research source register.

This register intentionally sits outside CASE_LAW_REGISTER.tsv, which is
reserved for Constitutional Court authorities. It records mixed authority
types without implying equal precedential weight.
"""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "HEALTH_CONSENT_AUTHORITY_REGISTER.tsv"
FIELDS = {
    "authority_id", "authority_name", "authority_type", "citation_or_instrument",
    "date", "provisions_or_pinpoints", "proposition_recorded",
    "primary_source_url", "integration_status", "model_link", "limitations",
}


def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames is None or set(reader.fieldnames) != FIELDS:
            raise SystemExit("Invalid health-consent authority register header")
        rows = list(reader)
    if len(rows) != 8:
        raise SystemExit(f"Expected eight health-consent sources, found {len(rows)}")
    ids = [row["authority_id"] for row in rows]
    if len(set(ids)) != len(ids):
        raise SystemExit("Duplicate health-consent authority ID")
    for line, row in enumerate(rows, start=2):
        if any(not row[field].strip() for field in FIELDS):
            raise SystemExit(f"Health-consent register line {line} has an empty required field")
        if row["integration_status"] != "INITIAL_SOURCE_REVIEW":
            raise SystemExit(f"Unexpected integration status on line {line}")
        if not row["primary_source_url"].startswith("https://"):
            raise SystemExit(f"Invalid primary source URL on line {line}")
    by_id = {row["authority_id"]: row for row in rows}
    if "s 6(1)" not in by_id["HC-001"]["provisions_or_pinpoints"] or "s 7(1)–(3)" not in by_id["HC-001"]["provisions_or_pinpoints"] or "s 8(1)" not in by_id["HC-001"]["provisions_or_pinpoints"]:
        raise SystemExit("Ordinary-treatment consent framework must retain ss 6–8")
    if "s 11(1)–(2)" not in by_id["HC-002"]["provisions_or_pinpoints"] or "distinct from" not in by_id["HC-002"]["limitations"]:
        raise SystemExit("Experimental-purpose health services must remain distinct from s 71 research")
    if "s 71(1)–(3)" not in by_id["HC-003"]["provisions_or_pinpoints"] or "s 73(1)–(2)" not in by_id["HC-003"]["provisions_or_pinpoints"]:
        raise SystemExit("Human-subject research consent and ethics-committee provisions must remain linked")
    if "reasonable person" not in by_id["CASE-001"]["proposition_recorded"] or "not a s 12(2)(c)" not in by_id["CASE-001"]["model_link"]:
        raise SystemExit("Castell must remain a treatment-disclosure authority, not an experimentation holding")
    if "unnecessary to decide the correctness" not in by_id["CASE-002"]["proposition_recorded"] or "Not authority approving or overruling" not in by_id["CASE-002"]["limitations"]:
        raise SystemExit("Broude must preserve its express non-decision on Castell")
    if "no allegation" not in by_id["CASE-003"]["proposition_recorded"] or "did not decide a s 12(2)(c)" not in by_id["CASE-003"]["limitations"]:
        raise SystemExit("Oliver must remain a negative boundary example, not a s 12(2)(c) merits holding")
    print("Validated eight distinct health-consent and human-research sources; no source is represented as a completed s 12(2)(c) constitutional test.")


if __name__ == "__main__":
    main()
