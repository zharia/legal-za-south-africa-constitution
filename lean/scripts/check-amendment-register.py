#!/usr/bin/env python3
"""Check internal consistency of the pinned amendment/current-law snapshot.

This is not an online freshness check. It prevents contradictory repository
metadata; authoritative external status still requires periodic human review.
"""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def require(path: str, phrases: list[str]) -> None:
    content = (ROOT / path).read_text(encoding="utf-8")
    for phrase in phrases:
        if phrase not in content:
            raise SystemExit(f"{path} is missing required amendment-baseline marker: {phrase}")


def main() -> None:
    require("SOURCE_BASELINE.md", [
        "26 March 2026",
        "South African Sign Language",
        "B37-2026",
        "it is not an enacted amendment",
    ])
    require("AMENDMENT_REGISTER.md", [
        "B13-2026",
        "B37-2026",
        "not an enacted Act",
        "not treated as an operative constitutional amendment",
    ])
    require("SouthAfricaConstitution.lean", [
        "southAfricanSignLanguage",
    ])
    require("SouthAfricaConstitution/GeneralProvisions.lean", [
        "B37-2026",
        "not as an enacted amendment",
    ])
    print("Validated internal amendment baseline: Eighteenth Amendment commencement and pending B13/B37 treatment are consistent.")


if __name__ == "__main__":
    main()
