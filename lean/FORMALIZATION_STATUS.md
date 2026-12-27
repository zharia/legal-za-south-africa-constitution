# Formalisation status and audit checklist

> **Controlling plan:** [Golden Path](GOLDEN_PATH.md). The sole active objective is a faithful, source-traceable Lean formalisation of the Constitution of the Republic of South Africa, 1996, and its enacted constitutional amendments.

## Scope

In scope:

- the Constitution's Preamble, chapters, sections, subsections, paragraphs, unnumbered operative text, schedules, annexures and express transitional provisions;
- the eighteen enacted constitutional amendment Acts and their exact amendment instructions;
- commencement proclamations and errata that directly establish when constitutional amendments take effect;
- express savings, repeal and transitional provisions contained in the Constitution or its constitutional amendment instruments; and
- provision-by-provision source lineage and Lean representation of the resulting constitutional text.

Out of scope: ordinary Acts of Parliament, subordinate legislation, unrelated Gazette notices, judicial decisions, case-law interpretation, legal commentary, administrative practice, policy and factual compliance. A constitutional reference to an external law is recorded as a bounded dependency only; it does not authorise research or formalisation of that law. Proposed amendment Bills are not operative constitutional amendments.

## Latest verified baseline

Exact-head Lean workflow [9940](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52168714923) passed on commit `08492cb62c98ed5e88198e06364c86354cf10e45`. All 37 Lean targets and repository guards passed.

- Canonical semantic inventory: **1,700 records — 1,292 MODELLED, 328 PARTIAL, 80 UNASSESSED**.
- Numbered clause inventory: **1,579 records — 1,251 MODELLED, 328 PARTIAL**.
- Unnumbered source register: 124 source spans, comprising 44 source-to-model reconciled spans (three overlap numbered audit spans), 78 amendment/commencement notes, one structural caption and one superseded placeholder.
- Chapter 6: **288/288 numbered clauses MODELLED**.
- Chapter 7: **103/103 source-audit records MODELLED**.
- Chapter 8: **62 MODELLED / 62 PARTIAL**. Sections 165–172 are verified and closed. Section 173 is now source-to-model reconciled and its proof set is enforced by the unnumbered-text validator.
- Amendment replay: **101 effects across eighteen enacted constitutional amendment Acts**. The 18 amendment Act PDFs have recorded SHA-256 hashes. The replay is not yet an exhaustive provision-by-provision final-text concordance.
- Six known source-heading defects remain explicit in the pinned corpus. They are not silently corrected from the Lean model or a later transcription.

## Latest completed source unit — Section 173

Section 173 is unnumbered operative text in `en/08.md:141`, substituted by the Seventeenth Amendment. It remains an unnumbered source-register record (U077); no artificial numbered subclauses were created.

The model identifies exactly the Constitutional Court, Supreme Court of Appeal and High Court of South Africa. It represents separately each court's inherent power to protect and regulate its own process and to develop the common law. Exercise of either power requires consideration of the interests of justice. Positive witnesses cover the three courts and both powers; negative witnesses reject exercise of either power without the required consideration. Possession of the power is not modelled as a duty to exercise it in every case.

The code, U077 proof trace and validator passed workflow 9940. Section 174 is next in constitutional order.

## Remaining work — ordered

1. Continue the sequential source-to-model pass from Section 174 through Section 243, including every unnumbered operative span.
2. Reconcile the full constitutional schedules and annexures at item/paragraph level, preserving historical schedules and transitional effects as historical states.
3. Complete the provision-by-provision concordance for all 101 amendment replay effects, including interactions between successive amendments to the same target.
4. Reconcile all amendment commencement clauses and directly relevant proclamations/errata. Preserve the Eighteenth Amendment commencement-date source discrepancy as unresolved until the constitutional amendment records themselves establish a determinate date.
5. Reconcile the pinned historical English corpus, the enacted amendment wording and the resulting constitutional text without silently rewriting the pinned corpus.
6. Close every remaining source-to-model gap with clause/item-specific declarations and positive/negative proofs where the text supplies meaningful boundaries.
7. Run the complete Lean build and every source, amendment, schedule, clause, unnumbered-text, coverage and dependency validator. Keep generated reports reproducible and audit/queue parity exact.
8. Publish a final report distinguishing source coverage, amendment lineage, semantic representation, kernel-checked proofs and unresolved textual conflicts.

## Completion rule

A provision is not complete merely because a Lean declaration exists or a build passes. Its complete operative constitutional wording, actors, modalities, conditions, exceptions, internal cross-references and temporal effects must be represented and source-traced. An amendment effect is not complete merely because it appears in the replay: its exact target and resulting constitutional wording must be reconciled. Do not promote a record beyond the evidence in its audit.

