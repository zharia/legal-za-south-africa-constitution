#!/usr/bin/env python3
"""Check the Constitution-only Section 7(2) duty representation."""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RIGHTS = ROOT / "SouthAfricaConstitution" / "Rights.lean"
REQUIRED = (
    "inductive StateDuty",
    "respect",
    "protect",
    "promote",
    "fulfil",
    "structure Section7DutyContent",
    "respectCriterion",
    "protectCriterion",
    "promoteCriterion",
    "fulfilCriterion",
    "def Section7DutyContent.dischargeCriterion",
    "theorem section7_four_duties_are_exact_and_distinct",
    "theorem section7_duty_catalogue_preserves_source_order",
    "theorem section7_duty_content_keeps_each_criterion_opaque",
)
EXCLUDED = (
    "Carmichele",
    "Dawood",
    "Sonke Gender Justice",
    "Grootboom",
    "Treatment Action Campaign",
    "National Health Act",
    "POPIA",
)


def main() -> None:
    source = RIGHTS.read_text(encoding="utf-8")
    missing = [anchor for anchor in REQUIRED if anchor not in source]
    if missing:
        raise SystemExit(f"Section 7(2) text model missing anchors: {missing}")
    found = [term for term in EXCLUDED if term in source]
    if found:
        raise SystemExit(f"External authority/statute found in Section 7(2) model: {found}")
    print("Section 7(2) models the four constitutional duty verbs as distinct, with detailed content left opaque.")


if __name__ == "__main__":
    main()
