#!/usr/bin/env python3
"""Validate the nine-province section 161 enactment inventory."""

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "SECTION161_PROVINCIAL_LEGISLATION.tsv"
EXPECTED_PROVINCES = {
    "Eastern Cape", "Free State", "Gauteng", "KwaZulu-Natal", "Limpopo",
    "Mpumalanga", "Northern Cape", "North West", "Western Cape",
}
EXPECTED_FIELDS = {
    "province", "identified_provincial_enactment", "act_number_year",
    "privilege_provision", "enactment_evidence", "commencement_status",
    "amendment_status", "inventory_status", "source_urls", "unresolved_work",
}
ALLOWED_STATUSES = {
    "NOT_IDENTIFIED_IN_REVIEW",
    "HISTORICAL_ENACTMENT_CURRENT_STATUS_UNVERIFIED",
    "IDENTIFIED_ENACTMENT_COMMENCEMENT_VERIFIED_AMENDMENT_HISTORY_OPEN",
}


def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\\t")
        if reader.fieldnames is None or set(reader.fieldnames) != EXPECTED_FIELDS:
            raise SystemExit("Invalid section 161 provincial register header")
        rows = list(reader)

    names = [row["province"] for row in rows]
    if len(rows) != 9 or set(names) != EXPECTED_PROVINCES or len(set(names)) != 9:
        raise SystemExit("Section 161 register must contain exactly one row for each of the nine provinces")

    for line, row in enumerate(rows, start=2):
        if any(not value.strip() for value in row.values()):
            raise SystemExit(f"Section 161 register line {line} has an empty field")
        if row["inventory_status"] not in ALLOWED_STATUSES:
            raise SystemExit(f"Section 161 register line {line} has an unknown inventory status")
        if "https://" not in row["source_urls"]:
            raise SystemExit(f"Section 161 register line {line} has no source URL")
        if row["inventory_status"] == "NOT_IDENTIFIED_IN_REVIEW" and "NOT IDENTIFIED" not in row["identified_provincial_enactment"]:
            raise SystemExit(f"Section 161 register line {line} overstates an unverified province")
        if row["inventory_status"] != "NOT_IDENTIFIED_IN_REVIEW" and row["identified_provincial_enactment"] == "NOT IDENTIFIED IN THIS REVIEW":
            raise SystemExit(f"Section 161 register line {line} has inconsistent enactment status")

    print("Validated section 161 provincial legislation register: nine provinces; no unverified absence treated as proof of non-enactment.")


if __name__ == "__main__":
    main()
