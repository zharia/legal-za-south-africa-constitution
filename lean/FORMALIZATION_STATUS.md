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

Exact-head Lean workflow [10059](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/52173441173) passed on commit `b8a7607c2e44343dc37de1d20bb2a7f8b0e4ad5d`. All 37 Lean targets and repository guards passed.

- Canonical semantic inventory: **1,700 records — 1,332 MODELLED, 288 PARTIAL, 80 UNASSESSED**.
- Numbered clause inventory: **1,579 records — 1,291 MODELLED, 288 PARTIAL**.
- Unnumbered source register: 124 source spans, comprising 44 source-to-model reconciled spans (three overlap numbered audit spans), 78 amendment/commencement notes, one structural caption and one superseded placeholder.
- Chapter 6: **288/288 numbered clauses MODELLED**.
- Chapter 7: **103/103 source-audit records MODELLED**.
- Chapter 8: **102 MODELLED / 22 PARTIAL**. Sections 165–178 are verified and closed. Section 173 is separately reconciled as unnumbered operative-text record U077. Section 179 is next.
- Amendment replay: **101 effects across eighteen enacted constitutional amendment Acts**. The 18 amendment Act PDFs have recorded SHA-256 hashes. The replay is not yet an exhaustive provision-by-provision final-text concordance.
- Six known source-heading defects remain explicit in the pinned corpus. They are not silently corrected from the Lean model or a later transcription.

## Latest completed source units

### Section 173

Section 173 is unnumbered operative text in `en/08.md:141`, substituted by the Seventeenth Amendment. It remains an unnumbered source-register record (U077); no artificial numbered subclauses were created.

The model identifies exactly the Constitutional Court, Supreme Court of Appeal and High Court of South Africa. It represents separately each court's inherent power to protect and regulate its own process and to develop the common law. Exercise of either power requires consideration of the interests of justice. Positive witnesses cover the three courts and both powers; negative witnesses reject exercise of either power without the required consideration. Possession of the power is not modelled as a duty to exercise it in every case.

### Section 174

All eleven numbered records are MODELLED. The model covers qualifications and fitness, Constitutional Court citizenship, broad racial/gender-composition consideration (without inventing a quota), distinct senior-appointment consultation routes, the JSC's exact three-extra-names nominee list, the conditional reasons/supplementation sequence, the continuous four-prior-judge minimum, JSC advice for other-court judges, the five fair-process categories for other judicial officers, and Schedule 2 oath/affirmation before judicial functions.

The Sixth Amendment Act 34 of 2001, section 13, substituted subsections (3) and (4); section 18 substituted Schedule 2. The current source wording and amendment replay are reconciled. The Judiciary module imports the in-repository Schedules module to prove the section 174(8) cross-reference. The contents of the national legislation mentioned for other judicial officers remain outside scope.

Exact-head workflow 9975 passed the full build and all repository guards, including the Section 174 clause-specific proof sets, amendment replay, canonical coverage, generated report and remediation-queue parity.

### Section 175

Both numbered records are MODELLED against the Seventeenth Amendment's complete section 9 substitution. Subsection (1) preserves the President's permissive acting senior-court appointment power, conditioned on vacancy/absence, the justice Cabinet member's recommendation and the Chief Justice's concurrence; the section 174(4) prior-appointment requirement applies only to an acting Deputy Chief Justice. Subsection (2)'s mandatory wording is preserved: when an acting appointment to another court is needed, the justice Cabinet member must appoint after consulting that court's senior judge. The need for an appointment is an external factual input, not an invented constitutional condition.

The proof set includes positive and negative witnesses for missing recommendation, missing concurrence, the restricted Deputy Chief Justice eligibility condition, missing ministerial authority and missing senior-judge consultation. Exact-head workflow 9999 passed all 37 Lean targets and repository guards, including Chapter 8, amendment replay, canonical coverage, report reproducibility and queue parity.

### Section 176

All three numbered records are MODELLED. Subsection (1), substituted by section 15 of the Sixth Amendment, is represented as a non-renewable Constitutional Court term ending at the earlier of 12 years or age 70, subject to extension by an Act of Parliament. Subsection (2) represents other judges' continued tenure until discharge from active service under an Act, with the Act retained as a bounded dependency. Subsection (3)'s prohibition on reducing salaries, allowances and benefits is modelled independently of the term calculation.

The model now proves non-renewability, both earlier-ending boundaries, the statutory-extension exception and a negative beyond-both-limits case without extension. It also has positive states for other judges both before and after statutory discharge, and a separate remuneration reduction countermodel. The remuneration field was removed from the Constitutional Court term predicate to prevent conflating subsections (1) and (3).

Exact-head workflow 10016 passed all 37 Lean targets and repository guards. No later enacted amendment to section 176 is identified in the Seventeenth Amendment.

### Section 177

All five numbered records are MODELLED. The JSC's three grounds—incapacity, gross incompetence and gross misconduct—are represented as alternatives, each with an independent positive witness; removal without any ground is rejected. The National Assembly threshold is two-thirds of all members, with 267/400 sufficient and 266/400 insufficient. A qualifying resolution makes presidential removal mandatory. Suspension is a separate discretionary power, available only during a pending subsection (1) procedure and on JSC advice; advice does not compel suspension.

The clause-specific validator requires the ground, threshold, mandatory-removal and suspension proof sets. Exact-head workflow 10037 passed all 37 Lean targets and repository guards.

### Section 178

All nineteen numbered records are MODELLED. The model covers the Commission's full membership, the exact numerical and provincial/opposition thresholds, the two professional nomination routes, tenure/replacement rules, powers and functions, advisory and non-appointment sitting rules, majority decision requirement, automatic deputy alternates and optional alternates.

The Second, Sixth and Seventeenth Amendment effects are reconciled as distinct historical states. A material source-audit omission was corrected: subsection (8) includes five alternate categories, including the Judge President designated under subsection (1)(c). The model now has an explicit Judge President alternate witness and rejects designation in the wrong manner or without temporary inability. Exact-head workflow 10059 passed all 37 Lean targets and repository guards.

## Remaining work — ordered

1. Continue the sequential source-to-model pass from Section 175 through Section 243, including every unnumbered operative span.
2. Reconcile the full constitutional schedules and annexures at item/paragraph level, preserving historical schedules and transitional effects as historical states.
3. Complete the provision-by-provision concordance for all 101 amendment replay effects, including interactions between successive amendments to the same target.
4. Reconcile all amendment commencement clauses and directly relevant proclamations/errata. Preserve the Eighteenth Amendment commencement-date source discrepancy as unresolved until the constitutional amendment records themselves establish a determinate date.
5. Reconcile the pinned historical English corpus, the enacted amendment wording and the resulting constitutional text without silently rewriting the pinned corpus.
6. Close every remaining source-to-model gap with clause/item-specific declarations and positive/negative proofs where the text supplies meaningful boundaries.
7. Run the complete Lean build and every source, amendment, schedule, clause, unnumbered-text, coverage and dependency validator. Keep generated reports reproducible and audit/queue parity exact.
8. Publish a final report distinguishing source coverage, amendment lineage, semantic representation, kernel-checked proofs and unresolved textual conflicts.

## Completion rule

A provision is not complete merely because a Lean declaration exists or a build passes. Its complete operative constitutional wording, actors, modalities, conditions, exceptions, internal cross-references and temporal effects must be represented and source-traced. An amendment effect is not complete merely because it appears in the replay: its exact target and resulting constitutional wording must be reconciled. Do not promote a record beyond the evidence in its audit.

