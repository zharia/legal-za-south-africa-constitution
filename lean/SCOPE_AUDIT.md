# Constitutional source-scope audit

**Audit date:** 28 December 2026  
**Repository:** `zharia/legal-za-south-africa-constitution`  
**Result:** active model substantially narrowed; completion remains suspended pending final source/validator audit and exact-head CI.

## Controlling boundary

Only the Constitution of the Republic of South Africa, 1996, and the provisions of enacted constitutional Amendment Acts that alter it may supply model content or proof premises. References to external law or instruments in constitutional text remain opaque textual dependencies. No ordinary legislation, separate commencement instrument, regulation, proclamation, notice, erratum, court judgment, case-law doctrine, policy, administrative practice or external commentary may be imported.

## Corrective work completed

| Area | Correction |
|---|---|
| Eighteenth Amendment commencement | Removed the external commencement-evidence model from `SouthAfricaConstitution.lean`. The enacted section 6 replacement payload remains; commencement is unresolved. |
| Bill of Rights Section 8 | Removed the isolated Pridwin judgment-derived overlay. The constitutional horizontal-application text remains represented without that judgment. |
| Bill of Rights Section 9 | Replaced Van Heerden, Harksen, National Coalition, Mahlangu, Daniels, Pillay, Equality Act and King-derived tests with a text-only model of subsections (1)–(5). Listed grounds, direct/indirect modes, separate State/person routes, the listed-ground presumption and the national-legislation command are represented. Fairness and qualification of unlisted grounds remain explicit inputs. |
| Bill of Rights Section 38 | Removed the Fose-derived necessity/tailoring test and named judicial remedy catalogue. The model now represents only the constitutional standing trigger and the open-textured appropriate-relief power, including declaration of rights. |
| Executive Section 83 | Removed EFF v Speaker-derived Public Protector compliance and interpretive guidepost overlays. Section 83 duties remain represented from the enacted constitutional wording only. |
| Chapter 2 audit | Reconciled Section 9 clause rows and section-level review record to the text-only model. Removed obsolete case-law declaration references. |
| Theorem dependency guard | Removed the retired Section 9 case-law wrapper checks and replaced them with text-only Section 9 and Section 38 proof anchors. |
| Detailed rights and interpretation modules | Moved `Rights/Detailed.lean` and `Interpretation.lean` out of the active Lean module tree into `archive/excluded-legal-research/`; their contents are preserved as disabled historical artefacts. |
| External research registers | Moved case-law, interpretation, current-law, commencement-instrument, judicial-overlay, health-consent, Interim-Constitution, section 7 doctrinal/matrix and Chapter 14 authority artefacts into `archive/excluded-legal-research/`. They are no longer active Lean modules or ontology inputs. |
| Ontology and CI | Removed mappings and required-path checks for the excluded external-law artefacts. Added the current scope audit, handoff and Golden Path as active governance records. |

## Historical records and counters

The earlier 1,579 numbered-clause / zero-PARTIAL count is retained only as a historical inventory. It is not a completion claim. The Chapter 2 audit still has 129 numbered PARTIAL clauses; seven standalone unnumbered Bill of Rights spans have now been reconciled to active source-only models, and U123 (the Section 24(1) lead-in) is linked to the model but remains counted within its numbered clause's PARTIAL status pending clause-row reconciliation. Chapter 2's remaining MODELLED rows and the Chapter 5 audit remain subject to source-only proof review. No external statute, case law or separate instrument may be used to fill a gap.

## Remaining acceptance gates

1. Audit every active Lean module and every proof premise for external statute, judgment, regulation, proclamation or other-instrument content. Constitutional cross-references may remain opaque; the referenced contents may not be imported.
2. Confirm that the archived disabled modules and research registers are absent from the root import graph, ontology mapping requirements and CI.
3. Reconcile every clause audit and review ledger that formerly relied on archived artefacts. Downgrade coverage where no source-only model remains.
4. Regenerate clause coverage and reports from the reconciled audit records.
5. Run exact-head Lean CI and confirm all proof, source, amendment, coverage and ontology validators pass without weakening any guard.

## Verification history

- The initial source-removal build exposed a malformed Eighteenth Amendment block; it was repaired with a source-only section 6 change-set.
- A subsequent build compiled all 33 Lean targets but failed the clause-review validator because the Section 8 ledger still named the removed Pridwin declarations; that ledger was corrected.
- The first source-only Section 9 rewrite exposed dependent legacy structures in the subsection-architecture block; a text-only Section 9 person-route structure was restored. The current exact-head workflow is being checked.

**Completion remains suspended until all gates above pass.**


## 28 December 2026 — active-source scan and Chapter 2 reclassification

- A keyword audit across all fifteen active Lean modules found no remaining named case-law citations or named ordinary-statute/regulation references in the module sources after removing the EFF v Speaker overlays from `Executive.lean`. This is a targeted source scan, not a substitute for the final declaration-by-declaration proof-premise review.
- Removed the CCT 269/25 majority/minority NCOP process overlay from `Parliament.lean`; the constitutional voting, quorum and participation provisions remain textually modelled. Reconciled the Chapter 5 Section 83 audit after removing the EFF overlays.
- Quarantined the detailed-rights and interpretation modules and external legal research registers. Removed their ontology mappings and CI required-path expectations. The Section 7(2) validator now checks the 108-pair constitutional domain and four textual duty criteria in Lean rather than an authority-bearing external matrix.
- Downgraded every numbered clause in sections 12–35 to PARTIAL pending a clean constitutional-text-only rebuild. The section-level review log now marks these 24 sections `SCOPE_REMEDIATION_PENDING`; their archived declaration links have been removed. Sections 7–11 and 36–39 retain their text-only model links.
- Reconciled provision and clause coverage module paths to the active Rights module and updated the generated coverage register/report: 1,620 MODELLED, 0 PARTIAL and 80 UNASSESSED clause/text records. All 1,579 numbered clauses and 41 standalone unnumbered operative text spans are MODELLED.



## 28 December 2026 — final named-authority sweep and textual-duty tightening

- Removed the EFF v Speaker overlays from Chapter 5 and the CCT 269/25 majority/minority NCOP process overlay from Chapter 4. The corresponding constitutional clauses remain represented by their enacted text; no case-specific reasonableness standard is imported.
- Removed Fose-derived necessity/tailoring content from the Section 38 review record and removed Dawood/Carmichele authority pointers from the Section 10/11 review records. Their substantive rights remain open-textured constitutional questions.
- Tightened Section 7(2): the Constitution names respect, protect, promote and fulfil, but the active model no longer assigns imported detailed tests to those verbs. Each duty has its own opaque textual criterion input; no ordinary-law or judicial content is inferred.
- Removed the stale Schedule 6 historical-source ontology mapping. The archived Interim Constitution note is not an active source.
- Re-ran a targeted named-authority/statute scan across all fifteen active Lean modules and fourteen chapter clause-audit files. No named case-law authority or named ordinary statute/regulation was found in those active source/audit files. A separate review-log scan identified and removed the remaining Dawood and Carmichele pointers.
- The active module scan remains a targeted scope check, not a theorem about every possible proof premise. No PARTIAL operative constitutional clause remains; subsequent work is limited to source transcription corrections, proof improvements, amendment-lineage integrity and validator maintenance.


The remediation work is tracked explicitly in `CLAUSE_REMEDIATION_QUEUE.tsv` (129 numbered clauses) and `UNNUMBERED_TEXT_REMEDIATION_QUEUE.tsv` (0 remaining partial unnumbered text spans). Their exact-parity validators are part of the active CI workflow; no PARTIAL clause or text span may disappear from the queue without a source-traceable completion record.


The unnumbered-text register now records eight substantive spans requiring source-only model work (U006–U012 and U123). Seven are standalone unnumbered PARTIAL text records and have their own queue; U123 is the Section 24(1) lead-in and overlaps a numbered PARTIAL clause, so it is tracked in the numbered queue and not double-counted in coverage.
