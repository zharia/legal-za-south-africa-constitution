# South Africa's Constitution — made explorable and formally inspectable

**Status — 28 December 2026:** Constitution-only source-to-model formalisation is complete. Exact-head Lean CI passed on `20d5960ed3297771e915520ebeaaf5ff6c3beb0b` ([run 52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286)). The latest public-site content checkpoint `ead378008bd3c351f72c3b7b42f23868b94c70a0` built, passed rendered-asset and explorer-index regression checks, and deployed successfully ([Pages run 52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429)). The deployed artifact contains 14 chapters and 244 unique section entries (1–243 plus 230A), with zero broken local references across 364 checked links/assets. Subsequent changes affect documentation and the public navigation index only; the constitutional model is unchanged.

The project covers only the Constitution of the Republic of South Africa, 1996, and provisions of enacted constitutional Amendment Acts that alter it. Ordinary legislation, subordinate instruments, separate commencement instruments, judgments, case law, policy and commentary are excluded. A reference in the Constitution to external law remains an opaque textual dependency; its contents are not modelled.

## Project

This repository brings together the constitutional source corpus, a public-facing explainer and explorer, and a Lean 4 formalisation. Its purpose is to make constitutional structure traceable and inspectable—not to replace legal interpretation, official publications or professional advice.

- **[Public website](https://zharia.github.io/legal-za-south-africa-constitution/)**
- **[Interactive constitutional explorer](https://zharia.github.io/legal-za-south-africa-constitution/explore/)**
- **[Lean formalisation](lean/)**
- **[Formalisation coverage report](lean/COVERAGE_REPORT.md)**
- **[Formalisation status](lean/FORMALIZATION_STATUS.md)**
- **[Scope audit](lean/SCOPE_AUDIT.md)**
- **[Progress chronology](lean/PROGRESS.md)**
- **[Milestones chronology](MILESTONES.md)**
- **[Constitutional Atlas — complete product specification and 16-week program increment](docs/CONSTITUTIONAL_ATLAS_PROGRAM_INCREMENT.md)**
- **[Constitutional Atlas user guide](docs/CONSTITUTIONAL_ATLAS_USER_GUIDE.md)**
- **[Constitutional Atlas data model and evidence rules](docs/CONSTITUTIONAL_ATLAS_DATA_MODEL.md)**
- **[Constitutional Atlas implementation log](docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md)**

## Accepted formalisation inventory

| Inventory | Accepted result |
|---|---:|
| Numbered constitutional clauses | 1,579 MODELLED / 0 PARTIAL |
| Standalone unnumbered operative text spans | 41 MODELLED / 0 PARTIAL |
| Combined clause/text records | 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED |
| Canonical sections | 243 |
| Canonical clause/text records | 1,700 |
| Chapter 2 audit rows | 239 MODELLED / 0 PARTIAL |
| Constitutional Amendment Acts | 18 source-validated |
| Amendment effects | 101 linked to Lean declarations |
| Schedules | 10/10 covered |
| Annexures | 4/4 covered |
| Lean build targets | 33 passed in the accepted workflow |

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing operative constitutional provisions. Of 124 unnumbered source spans, 41 standalone operative spans are modelled; the remaining records are classified as source metadata, structure or superseded material.

The accepted source-to-model inventory remains 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED, with all 1,579 numbered clauses and 41 standalone unnumbered operative spans modelled. See the progress chronology for release verification and maintenance boundaries.

## Source and amendment qualifications

- Four commencement records are established by the text of the relevant Amendment Acts. Ninety-seven commencement dates remain unresolved because the Amendment Act texts themselves do not establish them. No separate commencement instrument is consulted.
- Six pinned English source-heading defects and three pinned text-to-amendment discrepancies remain registered. The enacted amendment payloads are represented separately; the historical pinned transcription is not silently rewritten.
- The model preserves open-textured constitutional standards as explicit inputs rather than importing external legal tests.
- The source corpus is a pinned research snapshot, not a representation that this repository is the official or fully current consolidated publication.

For legal use, consult the [official Constitution portal](https://www.gov.za/constitution) and the [official constitutional text](https://www.gov.za/documents/constitution-republic-south-africa-1996).

## What Lean verification establishes

A successful Lean build establishes that the checked declarations and proofs are accepted by Lean's kernel under the configured toolchain and stated assumptions. It does not establish that every legal interpretation is correct, that factual premises are true, or that the model is authoritative law. Source coverage, model fidelity and proof validity are distinct questions; the reports preserve those distinctions.

## Build

With the pinned toolchain installed:

```sh
cd lean
lake build
```

The [Lean GitHub Actions workflow](.github/workflows/lean.yml) runs the build and repository validators. The [Pages workflow](.github/workflows/pages.yml) builds the standalone public site from `pages/`.

## Maintenance boundary

The accepted Lean formalisation remains complete and unchanged. The Constitutional Atlas 1.0.0 is implemented and deployed. It provides six ECharts views, 244 source-spanned section entries, 125 explicit textual references, 192 exact section 239 defined-term occurrences and the 18-Act / 101-effect amendment record. The legal data boundary remains the Constitution and enacted constitutional Amendment Acts only; no thematic or inferred associations are included. See the [Atlas user guide](docs/CONSTITUTIONAL_ATLAS_USER_GUIDE.md), [data model](docs/CONSTITUTIONAL_ATLAS_DATA_MODEL.md), [release notes](docs/CONSTITUTIONAL_ATLAS_RELEASE_NOTES.md) and [execution log](docs/CONSTITUTIONAL_ATLAS_EXECUTION_LOG.md). Do not expand the project into ordinary Acts, separate commencement instruments, regulations, proclamations, notices, judgments, case law, policies or administrative practice.

- **[Constitutional Atlas release notes](docs/CONSTITUTIONAL_ATLAS_RELEASE_NOTES.md)**
