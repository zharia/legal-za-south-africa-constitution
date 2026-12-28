#!/usr/bin/env python3
"""Check the Constitution-only Section 7(2) duty representation."""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RIGHTS = ROOT / "SouthAfricaConstitution" / "Rights.lean"
REQUIRED = (
    "inductive StateDuty where",
    "| respect",
    "| protect",
    "| promote",
    "| fulfil",
    "structure Section7DutyContent where",
    "respectCriterion : Prop",
    "protectCriterion : Prop",
    "promoteCriterion : Prop",
    "fulfilCriterion : Prop",
    "def Section7DutyContent.dischargeCriterion",
    "section7_four_duties_are_exact_and_distinct",
    "section7_duty_catalogue_preserves_source_order",
    "section7_respect_uses_its_own_textual_criterion",
    "section7_protect_uses_its_own_textual_criterion",
    "section7_promote_uses_its_own_textual_criterion",
    "section7_fulfil_uses_its_own_textual_criterion",
)
EXCLUDED = (
    "Carmichele",
    "Dawood",
    "Sonke Gender Justice",
    "Grootboom",
    "Treatment Action Campaign",
    "National Health Act",
    "POPIA",
    "DutyPolarity",
    "section7_respect_is_negative",
    "section7_protect_promote_fulfil_are_positive",
)


def main() -> None:
    source = RIGHTS.read_text(encoding="utf-8")
    missing = [anchor for anchor in REQUIRED if anchor not in source]
    if missing:
        raise SystemExit(f"Section 7(2) text model missing anchors: {missing}")
    found = [term for term in EXCLUDED if term in source]
    if found:
        raise SystemExit(f"Non-textual duty classification or external authority/statute found: {found}")
    print("Section 7(2) models the four constitutional duty verbs as distinct, source-ordered and semantically opaque.")


if __name__ == "__main__":
    main()
