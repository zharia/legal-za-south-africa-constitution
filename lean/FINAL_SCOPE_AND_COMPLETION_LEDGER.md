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

The amendment replay contains 101 ordered effects across 18 enacted constitutional Amendment Acts. Four commencement records are established by Amendment Act text; 97 dates remain unresolved where the Amendment Act text does not establish them. No separate commencement instrument is consulted. The three text-to-amendment discrepancies are reconciled in the active model through the enacted amendment payloads; their historical transcription differences remain recorded. All six heading anomalies are normalized in the explorer without rewriting the pinned source. The explorer index contains 244 unique entries (1–243 plus 230A), enforced by Pages CI.

## Acceptance and subsequent work

The source-to-model formalisation is complete: no PARTIAL operative constitutional clause remains. Exact-head Lean CI passed on `20d5960ed3297771e915520ebeaaf5ff6c3beb0b` ([run 52322097286](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52322097286)). Subsequent repository commits changed documentation and public navigation data/workflow only; no Lean input or validator changed. The public-site build and deployment passed on site-content commit `ead378008bd3c351f72c3b7b42f23868b94c70a0` ([Pages workflow 52323984429](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52323984429)).

Thereafter, work is restricted to demonstrable source-transcription corrections, improvements to existing constitutional proofs, amendment-lineage integrity and validator maintenance. No expansion into ordinary legislation, external instruments or case law is permitted.
