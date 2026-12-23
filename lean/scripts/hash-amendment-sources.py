#!/usr/bin/env python3
"""Retrieve official amendment Gazette PDFs and emit reproducible SHA-256 records.

This is a provenance utility, not a source-content validator. It deliberately
does not treat HTTP success alone as proof: each response must begin with the
PDF signature. Failed retrievals are reported and left un-hashed.
"""
from __future__ import annotations

import csv
import hashlib
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "AMENDMENT_SOURCE_MANIFEST.tsv"
OUTPUT = ROOT / "AMENDMENT_SOURCE_HASH_RESULTS.tsv"
OFFICIAL_HOSTS = ("justice.gov.za", "www.justice.gov.za", "gov.za", "www.gov.za")


def candidates():
    seen = set()
    with MANIFEST.open(encoding="utf-8", newline="") as stream:
        for row in csv.DictReader(stream, delimiter="\t"):
            url = row["official_primary_source_url"].strip()
            if url and url not in seen:
                seen.add(url)
                yield row["instrument_id"], "ACT", url
            for source in row.get("commencement_source", "").split(";"):
                source = source.strip()
                if not source or source in seen:
                    continue
                host = source.split("/", 3)[2] if "://" in source else ""
                if not any(host == allowed or host.endswith("." + allowed) for allowed in OFFICIAL_HOSTS):
                    continue
                if not source.lower().split("?", 1)[0].endswith(".pdf"):
                    continue
                seen.add(source)
                yield row["instrument_id"], "COMMENCEMENT", source


def main() -> int:
    results = []
    for instrument, kind, url in candidates():
        request = urllib.request.Request(
            url,
            headers={"User-Agent": "constitution-source-audit/1.0 (+https://github.com/zharia/legal-za-south-africa-constitution)"},
        )
        try:
            with urllib.request.urlopen(request, timeout=45) as response:
                content = response.read()
                final_url = response.geturl()
            if not content.startswith(b"%PDF-"):
                raise ValueError(f"response is not a PDF (final URL: {final_url})")
            digest = hashlib.sha256(content).hexdigest()
            status = "SHA256_VERIFIED"
            print(f"{status}\t{instrument}\t{kind}\t{digest}\t{url}")
            results.append((instrument, kind, status, digest, url, final_url, str(len(content))))
        except (urllib.error.URLError, TimeoutError, ValueError, OSError) as exc:
            message = str(exc).replace("\t", " ").replace("\n", " ")
            print(f"RETRIEVAL_FAILED\t{instrument}\t{kind}\t\t{url}\t{message}")
            results.append((instrument, kind, "RETRIEVAL_FAILED", "", url, "", message))

    with OUTPUT.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(("instrument_id", "source_kind", "status", "sha256", "source_url", "final_url", "bytes_or_error"))
        writer.writerows(results)

    verified = sum(row[2] == "SHA256_VERIFIED" for row in results)
    failed = len(results) - verified
    print(f"SUMMARY\tverified={verified}\tfailed={failed}\tresults={OUTPUT.name}")
    if "GITHUB_STEP_SUMMARY" in __import__("os").environ:
        with open(__import__("os").environ["GITHUB_STEP_SUMMARY"], "a", encoding="utf-8") as summary:
            summary.write("## Official amendment source SHA-256 retrieval\n\n")
            summary.write(f"- Verified PDF binaries: **{verified}**\n- Retrieval failures: **{failed}**\n")
            summary.write(f"- Detailed results: `{OUTPUT.name}`\n")
            summary.write("\n| Instrument | Kind | Status | SHA-256 | Source URL |\n|---|---|---|---|---|\n")
            for instrument, kind, status, digest, url, _, _ in results:
                summary.write(f"| {instrument} | {kind} | {status} | `{digest or '—'}` | {url} |\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
