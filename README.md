# South Africa's Constitution — made explorable and formally inspectable

**Status — 28 December 2026:** Constitution-only source-to-model formalisation is complete. Lean CI passed on verification commit `ed12da619e94e4f51a3eeaf3f8bee48c0ae73046` ([workflow 52319107333](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319107333)). The Lean verification run is an exact-head check on `ed12da619e94e4f51a3eeaf3f8bee48c0ae73046` ([run 52319107333](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319107333)). Subsequent commits reconciled repository documentation and public-site copy only; no Lean source, source manifest, model, audit data or validator changed. The latest public-site content checkpoint `c40aee0c567a72a6ecb57a348fdd0687e96c9907` built and deployed through [Pages workflow 52321823291](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52321823291). GitHub Pages built, passed rendered-asset checks and deployed successfully on the current head ([workflow 52319187888](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319187888)).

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

The exact-head Lean verification is `ed12da619e94e4f51a3eeaf3f8bee48c0ae73046` ([run 52319107333](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319107333)). All commits after the cited Lean verification are documentation and public-site content changes; no Lean source, model, validator or formalisation input changed. The latest Pages content checkpoint and deployment are recorded in the progress chronology.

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

Formalisation acceptance is complete. Further work is limited to demonstrable corrections to the constitutional source transcription, improvements to existing constitutional proofs, amendment-lineage integrity, and validator/documentation maintenance. Do not expand the project into ordinary Acts, separate commencement instruments, regulations, proclamations, notices, judgments, case law, policies or administrative practice.
