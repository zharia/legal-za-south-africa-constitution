# Constitutional text and amendment audit chronology

This file records dated source-to-model reconciliation work for the Constitution and its enacted constitutional amendments only. Historical entries describe the state at their recorded checkpoint; the accepted consolidated position is maintained in `FORMALIZATION_STATUS.md`, `COVERAGE_REPORT.md` and `SCOPE_AUDIT.md`.


## 28 December 2026 — Sections 202–204 source reconciliation

Section 202's two numbered records and Section 203's six numbered records now have clause-specific Lean proofs. The model preserves the presidential Commander-in-Chief and Military Command appointment duties, Cabinet-directed command under presidential authority, presidential declaration, parliamentary notice and all specified seven-day conditions. Section 204 is an unnumbered operative-text record (U091), now linked to a dedicated civilian defence secretariat structure and compliance theorem; it is deliberately separate from the Section 200 defence-force mandate. Chapter 11 stands 36 MODELLED / 36 PARTIAL. All work remains confined to the Constitution and enacted constitutional amendments; no external legislation or instrument is audited. Exact-head CI pending.


## 28 December 2026 — Section 205 source-to-model update

Section 205 has been supplied with its three clause-level Lean source proofs. The model covers multi-sphere structure, conditional local operation, the national-legislation mandate and its effectiveness/provincial requirements, and the exact four enumerated police-service objects. No external legislation or instrument has been expanded or audited. Exact-head verification is pending.


## 28 December 2026 — Chapter 11 closure and next constitutional source unit

Chapter 11 is now 72/72 MODELLED at numbered-clause level. The 14 formerly partial records in Sections 207–210 already had clause-specific source proofs; the audit validator now requires them and the canonical coverage/remediation/reporting infrastructure has been reconciled. Section 205's conditional local-sphere treatment and all three subsection requirements are also represented and tested. Global semantic totals: 1,573 MODELLED / 47 PARTIAL / 80 UNASSESSED; numbered totals: 1,532 MODELLED / 47 PARTIAL. Remaining partial numbered clauses are in Chapters 1, 2 and 4. Next task: Section 6(5).


## 28 December 2026 — Section 6(5) and Eighteenth Amendment reconciliation

Section 6(5)'s eight records have been promoted to MODELLED. The model separately captures the Board's establishment, both subsections' full language domains and distinct duties, and the Eighteenth Amendment's deletion of the former separate sign-language limb. A concrete change-set witness now proves the amended section 6(1)/6(5)(a) state. The commencement evidence remains represented without resolving the date discrepancy. Chapter 1: 24/24 MODELLED. Chapter 11: 72/72 MODELLED. Global: 1,581 MODELLED / 39 PARTIAL / 80 UNASSESSED; numbered: 1,540 MODELLED / 39 PARTIAL. Remaining partials are in Chapter 2 (13) and Chapter 4 (26). Next: Section 37.


## 28 December 2026 — Chapter 2/Section 37 close-out

The thirteen remaining Section 37 records have been promoted to MODELLED with exact source-proof gates. This closes Chapter 2 at 239/239 numbered records. The model captures the complete text of Section 37(2), (4), (4)(b), (5), (6)(a)–(h) and (7), while leaving undefined constitutional standards as predicates. No implementing Acts, international instruments or case law have been formalised. Global semantic totals: 1,594 MODELLED / 26 PARTIAL / 80 UNASSESSED; numbered totals: 1,553 MODELLED / 26 PARTIAL. Remaining numbered PARTIAL records are confined to Chapter 4.


## 28 December 2026 — scope boundary and current exact-head CI

The active scope is the Constitution and the text of its eighteen enacted constitutional Amendment Acts only. All 1,579 numbered clauses are classified MODELLED; all 14 schedule/annexure units are covered; the amendment replay has 101 effect records. The 80 remaining unassessed semantic records are non-operative annotations/caption/superseded placeholder, not operative clauses. Ninety-seven commencement dates remain unresolved where the Amendment Act itself does not establish them.

Removed judicial-overlay proof references from the Section 231 and Section 72 audits and aligned the Section 231 review log with the surviving constitutional model. Exact-head workflow 10514 is running on commit `f4913f4d4106442b0339a4d9472846573aa910c1`; success is not yet asserted. Remaining final audit: amendment payload concordance, imported-module premise review and boundary ledger.


## 28 December 2026 — final formalisation verification

Exact-head workflow 10538 passed all 33 build jobs on commit `67305d5d69d5a3f0147ae1588a378a12796a2367`. The clause and schedule/annexure formalisation is complete: 1,579 numbered clauses MODELLED; zero PARTIAL; all ten schedules and four annexures covered. Eighteen constitutional Amendment Act sources and 101 amendment effects passed source-to-Lean validation. Unresolved commencement dates and pinned source-heading defects remain explicit limitations; no separate legal instrument or judicial source is imported.


## 28 December 2026 — exact-head completion verification (superseding checkpoint)

Exact-head Lean workflow [10544](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52268546497) passed on `master`, commit `9392909cd963240d6163d4382d39e13a0a1bbd0e`. The workflow's `head_sha` is identical to the current master commit. All 33 build jobs succeeded.

The completed source-to-model inventory is:

- 1,579/1,579 numbered constitutional clauses MODELLED; zero PARTIAL, across all fourteen chapters.
- All ten schedules and four annexures have bounded source-to-model coverage.
- All eighteen enacted constitutional Amendment Act sources and all 101 source-to-Lean amendment-effect records validate.
- All 124 unnumbered source spans are classified; all 243 canonical section records and the 1,700-record clause/text inventory validate.
- The canonical semantic inventory is 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. The 80 are non-operative amendment/commencement annotations, one structural caption and one superseded placeholder—not missing operative constitutional provisions.
- The amendment replay contains four commencement records established by Amendment Act text and 97 commencement dates that the Amendment Act texts do not establish. Those dates remain unresolved; no separate commencement instrument is consulted.
- Six pinned English source-heading defects remain explicitly registered. Canonical section identity and clause coverage remain intact; source text is not silently rewritten.

**Completion boundary:** this closes formalisation of the Constitution's operative clause content, schedules, annexures and enacted constitutional amendment effects at source-to-model level. It does not claim factual implementation, legal currency beyond the pinned constitutional sources, or case-specific application. The separate 108-cell Section 7(2) contextual duty-assessment matrix remains an application/evidence work queue, not a missing constitutional clause: all 108 contextual applicability/discharge outcomes remain unassessed and are not prerequisites for this source-to-model completion gate.

Scope is confined to the Constitution and its eighteen enacted constitutional Amendment Acts. Ordinary Acts, separate commencement instruments, regulations, proclamations/notices, case law, policies and administrative practice are excluded. No future work should expand into those sources to resolve the expressly recorded limitations.


## 28 December 2026 — current-head repository acceptance

The current `master` head `b09d8bbd6fc74b7d0d9e5b3c41a761e5a2b53315` passed exact-head Lean workflow [52315153875](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52315153875). All 33 Lean targets and the source, amendment-lineage, coverage, ontology, chapter, schedule/annexure and scope validators passed. The accepted source-to-model inventory remains 1,620 MODELLED / 0 PARTIAL / 80 UNASSESSED. No substantive formalisation gate remains open.


## 28 December 2026 — final source-discrepancy disposition and explorer reconciliation

The six pinned heading anomalies are now resolved for navigation: the explorer displays canonical sections 36, 52, 95, 146, 192 and 226, while preserving the original English source text and its source-manifest hashes. The Chapter 9 group heading is no longer misrepresented as a provision. The explorer contains 244 unique entries (canonical 1–243 plus separately indexed 230A), with a Pages CI regression test for the exact set and corrected titles.

The three pinned text-to-amendment discrepancies (section 6 / Eighteenth Amendment; section 169(2) / Seventeenth Amendment; Schedule 3 Part B item 3 / Fourteenth Amendment) are reconciled in the active model through their enacted Amendment Act payloads and the validated 101-effect replay. They remain provenance notes about the historical transcription, not missing operative model content. The 97 commencement dates not established by Amendment Act text remain intentionally unresolved under the absolute source boundary. The 80 UNASSESSED records remain non-operative annotations/structure/superseded placeholders. No formalisation or release acceptance task remains open.
