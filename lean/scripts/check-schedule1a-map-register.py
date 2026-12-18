#!/usr/bin/env python3
"""Validate the operative map-sheet inventory for Constitution Schedule 1A."""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "SCHEDULE_1A_MAP_REGISTER.tsv"
EXPECTED = {
    "Eastern Cape": [3, 6, 7, 8, 9, 10, 11],
    "Free State": [12, 13, 14, 15, 16],
    "Gauteng": [4, 17, 18, 19, 20, 21],
    "KwaZulu-Natal": [22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32],
    "Limpopo": [33, 34, 35, 36, 37],
    "Mpumalanga": [38, 39, 40],
    "Northern Cape": [41, 42, 43, 44, 45],
    "North West": [5, 46, 47, 48],
    "Western Cape": [49, 50, 51, 52, 53, 54],
}

def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as handle:
        rows = list(csv.DictReader(handle, delimiter="\\t"))
    if len(rows) != 52:
        raise SystemExit(f"Schedule 1A register must contain 52 operative map references; found {len(rows)}")
    seen: set[tuple[str, int]] = set()
    by_province: dict[str, list[int]] = {name: [] for name in EXPECTED}
    for row in rows:
        province = row["province"]
        number = int(row["map_number"])
        key = (province, number)
        if key in seen:
            raise SystemExit(f"Duplicate Schedule 1A map reference: {province} map {number}")
        seen.add(key)
        if province not in by_province:
            raise SystemExit(f"Unexpected province in Schedule 1A register: {province}")
        by_province[province].append(number)
        if not row["operative_source"] or not row["gazette_or_instrument"]:
            raise SystemExit(f"Missing legal source for {province} map {number}")
        if row["geometry_status"] != "RASTER_SOURCE_IDENTIFIED_VECTOR_GEOMETRY_NOT_YET_VALIDATED":
            raise SystemExit(f"Geometry status must remain explicit for {province} map {number}")
    for province, expected in EXPECTED.items():
        actual = sorted(by_province[province])
        if actual != expected:
            raise SystemExit(f"{province}: expected map references {expected}, found {actual}")
    for province, number in (("Gauteng", 4), ("North West", 5)):
        row = next(r for r in rows if r["province"] == province and int(r["map_number"]) == number)
        if row["operative_source"] != "Notice 1490 of 2008":
            raise SystemExit(f"{province} map {number} must use the Sixteenth Amendment replacement reference")
    print("Validated 52 operative Schedule 1A map references across all nine provinces; raster sources indexed, vector geometry not certified.")

if __name__ == "__main__":
    main()
