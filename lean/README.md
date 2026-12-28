# Constitution of the Republic of South Africa, 1996 — formal model

This directory contains the source-bounded Lean 4 formalisation of the Constitution and the provisions of enacted constitutional Amendment Acts that alter it.

## Accepted status — 28 December 2026

**SOURCE-TO-MODEL FORMALISATION COMPLETE; EXACT-HEAD CI PASSED.**

The latest exact-head Lean verification is commit `20d5960ed3297771e915520ebeaaf5ff6c3beb0b` ([workflow 52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286)); all build and repository-validation steps passed. Subsequent commits reconciled Markdown documentation and the public navigation index/workflow only; they did not alter Lean sources, formalisation data or validators. The latest public-site build and deployment passed on `ead378008bd3c351f72c3b7b42f23868b94c70a0` ([Pages workflow 52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429)). The explorer now has 244 unique section entries and a regression validator.

- 1,579/1,579 numbered constitutional clauses MODELLED; zero PARTIAL.
- 41 standalone unnumbered operative text spans MODELLED; zero PARTIAL.
- Combined inventory: 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED.
- 239 Chapter 2 audit rows MODELLED / 0 PARTIAL.
- 18 enacted constitutional Amendment Acts source-validated; 101 amendment effects linked to Lean declarations.
- Ten schedules and four annexures covered.
- All 33 Lean targets and the source, amendment-lineage, coverage, ontology, chapter, schedule, annexure and scope validators passed.

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder—not missing operative constitutional provisions.

## Exclusive source boundary

Only the Constitution itself—the Preamble, chapters, numbered and unnumbered operative text, schedules, annexures and transitional provisions—and provisions of enacted constitutional Amendment Acts that amend it may supply model content or proof premises.

Ordinary legislation, subordinate legislation, regulations, proclamations, notices, errata, separate commencement instruments, judgments, case law, policy, administrative practice and external commentary are excluded. References in constitutional text to another law or instrument remain opaque textual dependencies. Their contents and operation are not modelled.

## Residual source qualifications

- Four commencement records are established by Amendment Act text; 97 dates remain unresolved where the Amendment Act text does not establish them.
- Six pinned English source-heading defects and three pinned text-to-amendment discrepancies remain explicitly registered.
- Open-textured standards and fact-sensitive application remain explicit inputs. Formalisation does not import external legal tests to close those gaps.

These are disclosed source and interpretation boundaries, not outstanding operative-clause coverage or a reason to reopen the completed acceptance gate.

## Active model architecture

- `SouthAfricaConstitution.lean`: constitutional foundation, Preamble and general provisions.
- `SouthAfricaConstitution/Rights.lean`: Bill of Rights.
- `SouthAfricaConstitution/Government.lean`: Chapter 3.
- `SouthAfricaConstitution/Parliament.lean`: Chapter 4.
- `SouthAfricaConstitution/Executive.lean`: Chapter 5.
- `SouthAfricaConstitution/Provinces.lean`: Chapter 6.
- `SouthAfricaConstitution/LocalGovernment.lean`: Chapter 7.
- `SouthAfricaConstitution/Judiciary.lean`: Chapter 8.
- `SouthAfricaConstitution/Chapter9.lean`: Chapter 9.
- `SouthAfricaConstitution/PublicAdministration.lean`: Chapter 10.
- `SouthAfricaConstitution/SecurityServices.lean`: Chapter 11.
- `SouthAfricaConstitution/TraditionalLeadership.lean`: Chapter 12.
- `SouthAfricaConstitution/Finance.lean`: Chapter 13.
- `SouthAfricaConstitution/GeneralProvisions.lean`: Chapter 14.
- `SouthAfricaConstitution/Schedules.lean`: schedules and annexures.

## Source and amendment integrity

- `SOURCE_MANIFEST.tsv` pins the constitutional text corpus.
- `SOURCE_BASELINE.md` records the pinned text and identified transcription discrepancies.
- `AMENDMENT_SOURCE_MANIFEST.tsv` pins the enacted constitutional Amendment Act texts.
- `AMENDMENT_REPLAY.tsv` records the 101 constitutional amendment effects.
- `UNNUMBERED_TEXT_REGISTER.tsv`, chapter audits and schedule audits record source coverage.

A commencement date not established by the Amendment Act text remains unresolved. No separate commencement instrument may be consulted to fill the gap.

## Build and trust boundary

From this directory:

```sh
lake build
```

A successful build establishes Lean compilation and the configured checks. It does not, by itself, establish that an interpretation is legally correct or that factual premises are true. See [BUILD_AND_TRUST.md](BUILD_AND_TRUST.md).

## Maintenance handoff

Read [WORKSTREAM_HANDOFF.md](WORKSTREAM_HANDOFF.md), [GOLDEN_PATH.md](GOLDEN_PATH.md), [PROGRESS.md](PROGRESS.md), [FORMALIZATION_STATUS.md](FORMALIZATION_STATUS.md), [COVERAGE_REPORT.md](COVERAGE_REPORT.md) and [SCOPE_AUDIT.md](SCOPE_AUDIT.md).

After acceptance, work is restricted to demonstrable constitutional source-transcription corrections, improvements to existing proofs, amendment-lineage integrity, validator maintenance and documentation consistency. Do not reopen completed source-to-model coverage or expand beyond the Constitution and its enacted amendments.
