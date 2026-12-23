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
    expected_ids = {
        "HC-001", "HC-002", "HC-003", "HC-004", "HC-005", "HC-006", "HC-007", "HC-008", "HC-009", "HC-010", "GUIDE-MINOR-001", "DELEGATION-001",
        "REG-001", "GUIDE-001", "CASE-001", "CASE-002", "CASE-003", "CASE-004",
    }
    if len(rows) != 18:
        raise SystemExit(f"Expected eighteen health-consent sources, found {len(rows)}")
    ids = [row["authority_id"] for row in rows]
    if len(set(ids)) != len(ids):
        raise SystemExit("Duplicate health-consent authority ID")
    if set(ids) != expected_ids:
        missing = sorted(expected_ids - set(ids))
        unexpected = sorted(set(ids) - expected_ids)
        raise SystemExit(f"Health-consent authority IDs mismatch; missing={missing}, unexpected={unexpected}")
    for line, row in enumerate(rows, start=2):
        if any(not row[field].strip() for field in FIELDS):
            raise SystemExit(f"Health-consent register line {line} has an empty required field")
        expected_status = "TARGETED_SCOPE_REVIEW" if row["authority_id"] in {"HC-004", "HC-005", "HC-007", "HC-008", "HC-009", "HC-010", "DELEGATION-001"} else "INITIAL_SOURCE_REVIEW"
        if row["integration_status"] != expected_status:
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
    if "reg 4.1" not in by_id["REG-001"]["provisions_or_pinpoints"] or "three risk routes" not in by_id["REG-001"]["proposition_recorded"] or "does not replace s 71" not in by_id["REG-001"]["limitations"]:
        raise SystemExit("R.719 minor eligibility routes must remain distinct from s 71 consent gates")
    minor_guidance = by_id["GUIDE-MINOR-001"]
    if "s 92(a)" not in minor_guidance["provisions_or_pinpoints"] or "fully registered" not in minor_guidance["proposition_recorded"] or "does not amend the Act" not in minor_guidance["limitations"]:
        raise SystemExit("Minor ministerial-consent guidance must preserve delegation and legal-status limits")
    if "does not amend NHA ss 11 or 71" not in by_id["HC-004"]["proposition_recorded"] or "2 September 2013" not in by_id["HC-004"]["proposition_recorded"] or "1 September 2014" not in by_id["HC-004"]["proposition_recorded"]:
        raise SystemExit("The 2013 amendment's scope and staged commencement must remain explicit")
    if "does not amend NHA ss 11 or 71" not in by_id["HC-005"]["proposition_recorded"] or "enacted but not yet operative" not in by_id["HC-005"]["proposition_recorded"] or "To be proclaimed" not in by_id["HC-005"]["proposition_recorded"]:
        raise SystemExit("The NHI Act's future NHA amendments and proclamation-dependent commencement must remain distinct")
    if "reasonable person" not in by_id["CASE-001"]["proposition_recorded"] or "not a s 12(2)(c)" not in by_id["CASE-001"]["model_link"]:
        raise SystemExit("Castell must remain a treatment-disclosure authority, not an experimentation holding")
    if "unnecessary to decide the correctness" not in by_id["CASE-002"]["proposition_recorded"] or "Not authority approving or overruling" not in by_id["CASE-002"]["limitations"]:
        raise SystemExit("Broude must preserve its express non-decision on Castell")
    if "no allegation" not in by_id["CASE-003"]["proposition_recorded"] or "did not decide a s 12(2)(c)" not in by_id["CASE-003"]["limitations"]:
        raise SystemExit("Oliver must remain a negative boundary example, not a s 12(2)(c) merits holding")
    ab = by_id["CASE-004"]
    if "Khampepe J's minority reasons" not in ab["proposition_recorded"] or "para 66" not in ab["proposition_recorded"] or "majority does not determine" not in ab["proposition_recorded"] or "not binding ratio" not in ab["limitations"]:
        raise SystemExit("AB must preserve the minority-only s 12(2)(c) observation and the majority's non-decision")
    children = by_id["HC-006"]
    if "s 129(1)–(10)" not in children["provisions_or_pinpoints"] or "not a general research-participation pathway" not in children["proposition_recorded"] or "must not be treated as a general consent exception" not in children["limitations"]:
        raise SystemExit("Children Act treatment-consent provisions must not be conflated with research consent")
    delegation = by_id["DELEGATION-001"]
    if "s 92(a)(ii)" not in delegation["provisions_or_pinpoints"] or "Medical Research Council Ethics Committee" not in delegation["proposition_recorded"] or "not evidence of an unrestricted delegation" not in delegation["limitations"]:
        raise SystemExit("The MRC delegation instrument must remain bounded to its named REC and conditions")
    current_hrec = by_id["HC-010"]
    if "23 October 2026" not in current_hrec["citation_or_instrument"] or "SAMRC-HREC as Registered" not in current_hrec["proposition_recorded"] or "Registration alone is not proof" not in current_hrec["limitations"]:
        raise SystemExit("Current NHREC registration must not be conflated with continuing delegated authority")
    if "lists SAMRC-HREC as Registered" not in delegation["limitations"] or "does not itself evidence current compliance" not in delegation["limitations"]:
        raise SystemExit("MRC delegation record must distinguish current registration from continuing delegated authority")
    current_children = by_id["HC-007"]
    if "updated to 28 may 2025" not in current_children["citation_or_instrument"].lower() or "s 129 is limited to medical treatment" not in current_children["proposition_recorded"].lower() or "no provision in ss 129–134" not in current_children["limitations"].lower():
        raise SystemExit("Current consolidated Children's Act source must preserve the treatment/research boundary")
    popia = by_id["HC-008"]
    if "s 35(1)(d)" not in popia["provisions_or_pinpoints"] or "not consent to participation" not in popia["proposition_recorded"] or "s 4(5)" not in popia["proposition_recorded"] or "not automatically special personal information" not in popia["proposition_recorded"] or "both the s 27 and s 35 regimes" not in popia["proposition_recorded"] or "does not itself waive NHA s 71 consent" not in popia["limitations"] or "does not model" not in popia["limitations"] or "s 27(2)" not in popia["proposition_recorded"] or "s 35(2)" not in popia["proposition_recorded"] or "Gazette notice" not in popia["proposition_recorded"] or "both statutory regimes" not in popia["proposition_recorded"]:
        raise SystemExit("POPIA child special-data processing must preserve the combined s 27/s 35 requirements and remain distinct from NHA participant consent")
    commencement = by_id["HC-009"]
    if "1 March 2012" not in commencement["proposition_recorded"] or "s 71" not in commencement["provisions_or_pinpoints"]:
        raise SystemExit("NHA s 71 commencement proclamation must remain explicit")
    guideline = by_id["GUIDE-001"]
    if "s 35(1)(d)" not in guideline["proposition_recorded"] or "no statutory exception is assumed" not in guideline["limitations"]:
        raise SystemExit("Guideline/POPIA tension must be recorded without assuming statutory override")
    print("Validated eighteen health-consent and human-research sources, including current Children's Act text, POPIA research-processing bases, s 71 commencement, the bounded MRC delegation instrument and constitutional authority; no source is represented as a completed s 12(2)(c) constitutional test.")


if __name__ == "__main__":
    main()
