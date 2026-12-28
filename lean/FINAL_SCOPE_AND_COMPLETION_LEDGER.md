# Constitutional formalisation ledger — source-to-model completion

**Status:** SOURCE-TO-MODEL FORMALISATION COMPLETE — exact-head Lean CI PASSED; current-head Pages deployment PASSED.

## Sole admissible sources

- Constitution of the Republic of South Africa, 1996.
- Provisions of enacted constitutional Amendment Acts that amend the Constitution.

No ordinary legislation, regulations, proclamations, separate commencement instruments, notices, errata, judgments, case law, policies, administrative practice or external commentary may supply model content or proof premises. External references within constitutional text remain opaque.

## Final source-to-model inventory

| Measure | Result |
|---|---:|
| Numbered constitutional clauses | 1,579 |
| Numbered clauses MODELLED | 1,579 |
| Numbered clauses PARTIAL | 0 |
| Clause/text records MODELLED | 1,620 |
| Clause/text records PARTIAL | 0 |
| Clause/text records UNASSESSED | 80 |
| Standalone unnumbered operative text spans | 41 MODELLED |
| Chapter 2 audit rows | 239 MODELLED / 0 PARTIAL |
| Enacted constitutional Amendment Acts | 18 |
| Ordered amendment effects | 101 |
| Schedules | 10/10 |
| Annexures | 4/4 |

The 80 UNASSESSED records are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder. They are not missing operative constitutional provisions. U123, the Section 24(1) lead-in, is included within its numbered clause and is not counted twice.

## Scope corrections retained

The former detailed-rights and interpretation modules, case-law/current-law/health-consent/commencement research registers, and external-authority matrices remain preserved under `archive/excluded-legal-research/`. They are not active imports, proof premises, ontology mappings or CI inputs. The active Bill of Rights model is derived from constitutional text and enacted constitutional amendments alone.

The amendment replay contains 101 ordered effects across 18 enacted constitutional Amendment Acts. Four commencement records are established by Amendment Act text; 97 dates remain unresolved where the Amendment Act text does not establish them. No separate commencement instrument is consulted. Six pinned English source-heading defects and three pinned text-to-amendment discrepancies remain explicitly recorded rather than silently rewritten.

## Acceptance and subsequent work

The source-to-model formalisation is complete: no PARTIAL operative constitutional clause remains. Exact-head Lean CI passed on `ed12da619e94e4f51a3eeaf3f8bee48c0ae73046` ([run 52319107333](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319107333)). The only later commit to current `master` changes `pages/project.md`; no Lean input or validator changed. The current-head Pages build and deployment passed ([run 52319187888](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52319187888)).

Thereafter, work is restricted to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance. No expansion into ordinary legislation, external instruments or case law is permitted.
