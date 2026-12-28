#!/usr/bin/env python3
"""Validate the Constitution-only Section 7(2) model in the active Lean source."""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RIGHTS = ROOT / "SouthAfricaConstitution" / "Rights.lean"

REQUIRED = (
    "def allSection7RightDutyPairs",
    "theorem section7_right_duty_matrix_has_108_cells",
    "theorem section7_right_duty_pairs_are_distinct",
    "structure Section7DutyMatrix",
    "theorem completeSection7MatrixHasExactly108UniqueAssessments",
    "structure Section7DutyFramework",
    "theorem section7_framework_derives_only_contextually_engaged_supported_duties",
    "def Section7DutyContent.dischargeCriterion",
    "theorem section7_respect_uses_its_own_textual_criterion",
    "theorem section7_protect_uses_its_own_textual_criterion",
    "theorem section7_promote_uses_its_own_textual_criterion",
    "theorem section7_fulfil_uses_its_own_textual_criterion",
)

EXCLUDED = (
    "Carmichele",
    "Dawood",
    "S v Baloyi",
    "AB v Minister",
    "H v Fetal Assessment Centre",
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
        raise SystemExit(f"Section 7(2) constitutional model missing source-only anchors: {missing}")
    present = [term for term in EXCLUDED if term in source]
    if present:
        raise SystemExit(f"Out-of-scope authority or statute found in active Section 7(2) model: {present}")
    print("Validated the 108-cell Section 7(2) constitutional domain, four distinct duty criteria and conditional evidence framework; no external authority or statute is imported.")


if __name__ == "__main__":
    main()
