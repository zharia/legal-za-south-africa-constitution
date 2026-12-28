#!/usr/bin/env python3
"""Validate exact parity of the unnumbered constitutional text remediation queue."""

from pathlib import Path
import csv

ROOT = Path(__file__).resolve().parents[1]
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
QUEUE = ROOT / "UNNUMBERED_TEXT_REMEDIATION_QUEUE.tsv"


def rows(path: Path):
    lines = [line for line in path.read_text(encoding="utf-8").splitlines()
             if line and not line.startswith("#")]
    return list(csv.DictReader(lines, delimiter="\t"))


def main():
    partial = {
        (r["section"], r["source_file"], r["source_line_start"], r["source_line_end"])
        for r in rows(COVERAGE)
        if r["record_type"] == "clause" and r["clause_path"] == "text"
        and r["semantic_assessment"] == "PARTIAL"
    }
    queue = rows(QUEUE)
    queued = {
        (r["section"], r["source_file"], r["source_line_start"], r["source_line_end"])
        for r in queue
    }
    if len(queue) != len(queued):
        raise SystemExit("Duplicate unnumbered remediation queue key")
    if queued != partial:
        raise SystemExit(f"Unnumbered remediation queue mismatch: missing={sorted(partial-queued)}, extra={sorted(queued-partial)}")
    for i, row in enumerate(queue, start=2):
        for field in ("source_text", "required_remediation", "completion_gate"):
            if not row[field].strip():
                raise SystemExit(f"Empty {field} at unnumbered remediation queue line {i}")
        if row["work_status"] not in {"OPEN", "IN_PROGRESS", "BLOCKED", "DONE"}:
            raise SystemExit(f"Invalid work_status at unnumbered remediation queue line {i}")
    print(f"Validated {len(queue)} unnumbered PARTIAL constitutional text spans.")


if __name__ == "__main__":
    main()
