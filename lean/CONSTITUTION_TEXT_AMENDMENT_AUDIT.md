# Constitution text and amendment audit

**Audit date:** 23 December 2026  
**Working branch:** `master`  
**Scope:** the Constitution of the Republic of South Africa, 1996, and instruments that amend its text. This audit is confined to enacted constitutional text, amending Acts, commencement proclamations/errata, and express transitional or savings provisions in those instruments.

## Scope control

The active workstream does **not** research judicial decisions, precedent, legal commentary, statutory implementation, administrative practice, policy, or factual compliance. It does not develop independent constitutional interpretations. The object is the Constitution's text and its enacted amendment history.

For each constitutional provision or schedule, the audit must record:
1. the exact pinned source span and source version;
2. every amending Act that inserts, deletes, substitutes, renumbers or otherwise changes that span;
3. the enacted wording of each amendment instruction;
4. the commencement rule and verified commencement instrument/date, including staggered commencement;
5. express transitional, savings, repeal and consequential provisions in the Constitution or amending Act;
6. the resulting textual state and its trace to the Lean representation; and
7. unresolved source conflicts or missing primary instruments.

A Bill or draft Bill is not an enacted amendment and must not enter the operative replay. No judicial decision or external interpretive proposition is an input to this audit.

## Current repository baseline

The repository has a substantial historical source and model foundation, but the present source baseline is not yet a fully reconciled current constitutional text:

- The English source corpus contains 33 pinned Markdown files, anchored to baseline commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`. Its own source history reaches only the Seventeenth Amendment.
- The corpus is deliberately immutable under its current manifest. It must not be silently rewritten to resemble a later consolidated text.
- The source inventory records 243 section-heading records, 1,700 clause/text records, 124 unnumbered spans, and a separate 11-record Preamble audit. The Chapter 2 numbered-clause audit contains 239 records; the remediation queue is maintained at exact parity with its numbered audit.
- Six source-heading defects remain explicitly recorded: section 36 is mislabelled as section 26; section 52 is labelled 53; and the headings for sections 95, 146 and 226 omit their numbers; section 192 is labelled 193. These are transcription/indexing defects, not amendment effects. The pinned source files remain unchanged.
- The amendment replay contains 101 discrete effects across eighteen enacted Constitutional Amendment Acts. The replay is an event history; it is not, by itself, proof that every provision's final text has been reconstructed from the complete sequence of amendments.

## Eighteenth Amendment — source facts and open commencement record

The Eighteenth Amendment Act 3 of 2023:
- was assented to on 19 July 2023 and published in Gazette 49041 on 27 July 2023;
- section 1 substitutes section 6(1) to include South African Sign Language in the list of official languages;
- section 1 also substitutes section 6(5)(a), revising the Pan South African Language Board's stated language-development mandate; and
- section 2 provides for commencement on a date fixed by presidential proclamation in the Gazette.

The commencement records contain distinct dates:
- Proclamation Notice 321 of 2026 appears in Gazette 54901 published on 26 June 2026 and says that the Act commences "with immediate effect".
- Erratum Notice 324 of 2026, Gazette 54933, published 2 July 2026, supplies the omitted particulars and states that the President signed Proclamation 321 at Pretoria on 26 March 2026.
- The Department of Justice Acts index records commencement as 26 March 2026.
- The Gazette publication date for Proclamation 321 is 26 June 2026.

**Text-only treatment:** the signature date, Gazette publication date, operative words and official index entry are recorded as separate source facts. This audit does not decide whether the commencement date is 26 March or 26 June 2026, and does not invoke external interpretive material to resolve that question. The amended section 6 wording is recorded as an enacted amendment with commencement evidence attached; any date-sensitive historical replay must retain the unresolved date field rather than silently choosing one.

The historical `en/01.md` transcription remains unchanged. The current model's twelve-language representation is linked to the Eighteenth Amendment change record, not falsely attributed to the old transcription.

## Amendment inventory status

The current register records eighteen enacted constitutional amendment instruments, First through Eighteenth. The 101 replay rows record individual textual effects. This is a strong inventory baseline, but the following distinctions remain mandatory:

- an amendment instrument can be source-audited while one or more affected provisions remain unreconciled against later amendments;
- an amendment effect can be represented in Lean without proving that the entire resulting provision is complete;
- an express transitional or savings clause must be tracked independently from the permanent text change;
- repealed or superseded constitutional schedules remain part of the historical replay but must not be treated as current operative text; and
- proposed amendment Bills are excluded from the operative text and replay unless and until enactment and commencement are evidenced by the constitutional amendment instrument and its commencement record.

## Remaining work — ordered

### A. Establish the authoritative textual inputs
- [x] Inventory official primary-source URLs and Gazette identities for all eighteen enacted Amendment Acts in `AMENDMENT_SOURCE_MANIFEST.tsv`; the Fourth and Fifth Act source bytes still require re-fetch.
- [x] Compute and retain SHA-256 hashes for all 18 Amendment Act PDFs and all six registered commencement/erratum PDFs (24/24; zero retrieval failures). Repository Git-blob identity for external binaries and hashes for any separately registered map/schedule attachments remain distinct provenance tasks.
- [x] Compare available official/annotated constitutional text sources against the pinned corpus and record why none is a demonstrated post-Eighteenth-Amendment consolidated text (`CURRENT_TEXT_SOURCE_RECONCILIATION.md`).
- [x] Record the identified stale constitutional text sources and preserve the pinned corpus unchanged.
- [ ] Determine the precise source status of every official-language version used by the project; do not assume that an English text file is a verified translation of every other version.

### B. Complete the chronological textual replay
- [ ] For each of the 101 replay effects, verify the exact amending section and exact constitutional target (section, subsection, paragraph, schedule item or annexure); separate concordances cover A03/A12, A04/A05, A06–A11 and A18, and the A01–A12 declaration-reference pass is recorded in `AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.md`.
- [ ] Reconstruct each target's text in chronological order, including interactions where a later Act amends, deletes, renumbers or repeals an earlier amendment's target; the Third-to-Twelfth chain for ss 155 and 157 is documented.
- [ ] Verify all commencement clauses and proclamations, including staggered dates and any provisions commencing on publication.
- [ ] Extract and model express transitional, savings, validation, repeal and consequential provisions from each Amendment Act; the Sixth Amendment's Schedule 6 item 16(7) and Eighth Amendment Schedule 6A item 7 are now identified as separate transition records.
- [ ] Preserve superseded wording and schedule lineage as historical states; do not conflate identically numbered schedules from different periods.
- [ ] Resolve the Eighteenth Amendment date only from the constitutional amendment instrument and its official commencement records; until the source record itself is unambiguous, retain the discrepancy.

### C. Reconcile the final constitutional text with the model
- [ ] Produce a provision-by-provision and schedule-by-schedule final-text concordance against the complete amendment replay.
- [ ] Confirm that every Lean declaration representing amended text points to the correct source and amendment chain.
- [ ] Identify missing, duplicated, stale or over-broad model declarations; add textual structure before adding substantive proofs.
- [ ] Verify that all express actors, modal verbs, conditions, exceptions, cross-references, dates and numerical thresholds in the constitutional text are represented.
- [ ] Reconcile all source headings, unnumbered operative spans, schedules, annexures and transitional text with the coverage registers.
- [ ] Keep source coverage, amendment provenance, model coverage and proof status as separate dimensions.

### D. Verification and reporting
- [ ] Run all source, amendment replay, clause, schedule, unnumbered-text, ontology and theorem-dependency validators.
- [ ] Run the integrated Lean workflow and record the exact commit and run.
- [ ] Do not promote any provision to complete solely because its amendment rows exist or Lean compiles.
- [ ] Publish a dated report of covered text, unresolved textual conflicts and remaining proof obligations.

## Explicit exclusions

The following are outside this audit: judicial decisions and precedent; legal interpretations or tests not stated in the constitutional text; ordinary statutes and subordinate legislation; professional or occupational licensing regimes; policy and institutional-performance analysis; and fact-specific application. Legacy repository records on those topics are not evidence of completion of this constitutional-text workstream.


## A01–A12 declaration-reference reconciliation — 23 December 2026\n\nThe 72 non-empty replay effects for A01–A12 were checked against their referenced Lean modules; 207 declaration/field-leaf references were found in the named module text. A stale A06-08 type anchor was corrected to `ProvincialLegislatureSittings`. A01-01's temporal endpoint was sharpened to the Act's exact endpoint. The A02-03 historical s 178(7) wording was corrected to the Deputy President of the Constitutional Court, with a separate historical Lean structure; the Sixth Amendment's later office-title substitutions remain separately represented. The A02-04 category model was corrected to the four member classes expressly listed by s 178(8), including the President's appointees and excluding the Judge President category. A03-01 and A03-03 correctly remain without current operative declarations because A12 superseded the former provisions. A08-06 remains a scope exception because its anchor names a court-order-dependent model although the amendment-text audit excludes judicial decisions. This pass checks reference integrity and the identified A01/A02 Gazette clauses, not semantic completeness of all 72 effects. See `AMENDMENT_A01_A12_LINEAGE_RECONCILIATION.md` and its TSV register.\n\n## 2026 consolidated-text source check

The Department of Justice 2026 thirtieth-anniversary English Constitution PDF was inspected as a candidate consolidated source. Its title page lists amendments only through the Seventeenth Amendment, and its section 6 still contains the pre-Eighteenth-Amendment eleven-language list and a separate "sign language" limb in section 6(5)(a). It is therefore not a consolidated text incorporating the Eighteenth Amendment, notwithstanding its 2026 publication.

This confirms that the repository must not replace its pinned historical corpus with that PDF and label it current. The correct text chain for section 6 is the historical Constitution source plus the Eighteenth Amendment Act and its commencement record. The PDF remains useful as a consolidated snapshot through the Seventeenth Amendment, subject to its own source status.

Source inspected: Department of Justice, *The Constitution of the Republic of South Africa, 1996* (2026 anniversary PDF), pages 2 and 8:
https://justice.gov.za/constitution/docs/30y-2026/SAConstitution-30yearsAnniversary-Eng-2026.pdf


## 23 December 2026 — source inventory and section 6 concordance tranche

- Added `lean/AMENDMENT_SOURCE_MANIFEST.tsv` with one row for each of the eighteen enacted Amendment Acts, official primary-source URLs, Gazette identifiers/dates, commencement source/status fields, and explicit hash status. Hashes remain uncomputed; no hash value is fabricated.
- Added `lean/CURRENT_TEXT_SOURCE_RECONCILIATION.md`. It distinguishes the 2021 DOJ chapter HTML, 2026 anniversary PDF, 2025 Juta annotated text, the 2026 DOJ amendment index, and the DOJ Acts index. The first three are not a demonstrated post-Eighteenth-Amendment consolidated text; the index is an instrument chronology rather than the consolidated text itself.
- Added `lean/SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md`, which compares the pinned section 6 wording with both exact replacement instructions in Act 3 of 2023 and records the resulting text for s 6(1) and s 6(5)(a). The historical source remains unchanged.
- Verified the official DOJ amendments index lists First through Eighteenth Amendment Acts and links to the primary instrument PDFs. The DOJ chapter 1 page itself states text as at 5 July 2021 and retains the pre-amendment section 6 wording.
- The official DOJ Acts index records Eighteenth Amendment commencement as 26 March 2026. The proclamation/erratum record separately gives signature 26 March and Gazette publication 26 June 2026. These remain separately recorded source facts; this audit makes no interpretive determination.
- No source PDF hash could be computed in this tranche because binary downloads were unavailable in the working environment. The manifest records `NOT_COMPUTED` explicitly.
- No constitutional source transcription or Lean declaration changed. The next tranche is exact source-byte/hash acquisition, commencement-instrument completion, and provision-by-provision concordance for the remaining amendment targets.


## 23 December 2026 — Sixth-to-Eleventh Amendment concordance tranche

Added [Sixth-to-Eleventh Amendment concordance](SECTION51_230A_SCHEDULE6A_SIXTH_TO_ELEVENTH_CONCORDANCE.md). The official Gazette PDFs for Acts 34/2001, 61/2001, 18/2002, 21/2002, 2/2003 and 3/2003 were opened and their principal constitutional section/schedule targets inventoried. The concordance identifies the Sixth Amendment's express Schedule 6 transition/savings text, the Eighth-to-Tenth Amendment Schedule 6A/Schedule 6B renumbering, the Seventh Amendment's staggered commencement record, and proclamation-based commencement clauses in the Tenth and Eleventh Acts. It records the remaining exact-text, source-span, commencement-instrument, OCR and Lean-traceability tasks rather than treating this target inventory as complete formalisation.

The source manifest already contains the six official primary URLs; no PDF hashes were added because exact source bytes have not been acquired. No pinned constitutional transcription or Lean declaration changed in this tranche.


**Sixth Amendment commencement correction (23 December 2026):** the Gazette page image confirms that section 21 is only a short-title provision, notwithstanding the printed compound heading “Short title and commencement”. No express commencement sentence appears in the Act. The manifest has been corrected to separate Gazette publication (21 November 2001) from the DOJ chronology entry; no external commencement rule is used.

**Eleventh Amendment source-image check (23 December 2026):** the Gazette page images confirm section 2 amends s 100, section 3 amends s 103, section 4 substitutes s 139, and section 5 contains proclamation-based commencement. The section-number omission in OCR is not a source ambiguity after image inspection.


## 23 December 2026 — Seventh, Tenth and Eleventh Amendment commencement evidence

The commencement-instrument gap for this tranche has been closed at the instrument-identification and operative-text level.

- **Seventh Amendment (Act 61 of 2001):** Proclamation R32 of 2002, GG 23364 (26 April 2002), commences sections 1–3, 5–6 and 8–10 on 26 April 2002. Proclamation 77 of 2003, GG 25792 (1 December 2003), commences sections 4 and 7 on 1 December 2003. The two events are separately represented; no single commencement date is assigned to the entire Act.
- **Tenth Amendment (Act 2 of 2003):** Proclamation R22 of 2003, GG 24698 (20 March 2003), commences the entire Act on 20 March 2003.
- **Eleventh Amendment (Act 3 of 2003):** Proclamation R53 of 2003, GG 25206 (11 July 2003), commences the entire Act on 11 July 2003.

The exact Gazette issue identifiers, proclamation numbers, operative dates and section lists were cross-checked against the Gazette-text transcriptions linked in `SECTION51_230A_SCHEDULE6A_SIXTH_TO_ELEVENTH_CONCORDANCE.md`. Those transcriptions are hosted by Wikisource and are not official-domain downloads. The official-domain copy requirement and exact source-byte hashes therefore remain outstanding. This is a source-provenance limitation, not an unresolved commencement date.

No constitutional transcription or Lean declaration was changed. No judicial decision, external interpretation or ordinary implementing statute was used.


## Eleventh Amendment exact-text tranche — 23 December 2026

The Gazette text of Act 3 of 2003 was reconciled at printed pages 3–8 against replay effects A11-01 through A11-04 and their existing Lean targets. The four instructions are now mapped by Act section, Gazette page/source span, replay ID and Lean declaration in `lean/ELEVENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md`. The source text confirms the Eleventh Amendment's four targets: s 76(4)(b), s 100, s 103(1)(g) and replacement s 139(1)–(8). A material precision defect was found in the s 139(5) model: its recovery-plan dissolution trigger was broader than the enacted requirement for failure to approve necessary legislative measures, and the provincial implementation fallback lacked the express extent limitation. Both conditions have been made explicit in the Lean structure. This tranche does not claim verbatim equality or complete semantic coverage.


## Verification — 23 December 2026

The corrected model, proof anchors and aligned A11-04 replay row passed the integrated Lean workflow [51368108271](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368108271) on commit `d4e45f6ca40c5d372973189aefb4f6fa129a534a`. All 37 build jobs completed successfully; the repository guards, including the amendment-register and exact remediation-queue checks, passed. The existing unrelated unused-variable warning in `Rights/Detailed.lean` remains non-fatal. Deployment workflow [51368109503](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368109503) passed its pre-check; the deploy job was skipped because `master` is not an authorised deployment branch. No publication is claimed.


## Thirteenth Amendment — exact Schedule 1A reconciliation (23 December 2026)

Act 23 of 2007 section 1(a)–(b) formally substitutes the Eastern Cape and KwaZulu-Natal Schedule 1A determinations. The replacement lists are identical to the original Schedule 1A inserted by section 4 of the Twelfth Amendment: Eastern Cape uses Schedule 1 Map 3 and Schedule 2 Maps 6–11; KwaZulu-Natal uses Schedule 2 Maps 22–32 and no Schedule 1 map. The source-to-replay-to-Lean mapping and Gazette source spans are recorded in `lean/THIRTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md`. The new theorem `thirteenth_amendment_exact_schedule1a_replacement_payload` proves the exact map-reference payload. The Gazette image was inspected to resolve an OCR artefact in the extracted text (“Ma” for “Map”). This tranche uses only the Twelfth and Thirteenth Amendment Gazette texts; it does not rely on judicial decisions or explanatory memoranda. Exact whole-clause equality automation and source hashes remain outstanding.


## Scope correction — 23 December 2026

The amendment formalisation audit is restricted to the Constitution, amendment Acts, commencement instruments and expressly enacted transitional text. A CI guard had inadvertently required judicial-history and Bill-memorandum material for the Twelfth/Thirteenth Amendment entries. Those assertions and the corresponding ancillary Lean structures have been removed; A12-05/A13 replay history and sources now cite only the Twelfth and Thirteenth Amendment Acts. The statutory comparison of the Schedule 1A replacement map lists remains unchanged. This removes non-statutory material from the amendment acceptance path rather than weakening any enacted-text check.


## Fourteenth and Fifteenth Amendment exact-text reconciliation — 23 December 2026

Added `lean/FOURTEENTH_FIFTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md`. Every operative Act section in the Fourteenth Amendment (sections 1–6) and Fifteenth Amendment (sections 1–5) is mapped to official Gazette source spans, replay rows and existing Lean declarations. Commencement evidence is separately recorded: Proclamation R21/2009 and R22/2009, both in GG 32130 of 16 April 2009, independently fix 17 April 2009 as the date each entire Act comes into operation. The distinct national/provincial Schedule 6A and municipal Schedule 6B repeals remain separate. The literal section 157(1) “Schedule 6A” amendment wording is preserved. This is source-to-model mapping, not verbatim equality; full-text checks and source hashes remain open.


## Sixteenth Amendment — Schedule 1A reference reconciliation (23 December 2026)

Act 1(a)–(b) of the Sixteenth Amendment substitutes the Schedule 1 map references for Gauteng and North West: Map 4 and Map 5 respectively now refer to Notice 1490 of 2008 instead of Schedule 1 to Notice 1998 of 2005. The map numbers remain unchanged; only the external source reference changes. Replay rows A16-01/A16-02 map to sixteenthGautengSchedule1AReference and sixteenthNorthWestSchedule1AReference. The theorem sixteenth_amendment_exact_map_reference_payload proves the exact province/map-number payload. Official Proclamation R20/2009, GG 32091, fixes 3 April 2009 as commencement for the entire Act. See lean/SIXTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md. Full clause equality and source hashes remain outstanding.


## Seventeenth Amendment — exact source-to-model reconciliation (23 December 2026)

Added `lean/SEVENTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md`. All eleven effects from sections 1–10 are mapped to official Gazette source spans, replay rows and the corresponding Lean fields. Section 11 is separately recorded as a proclamation-based commencement clause. The DOJ consolidated amendment table identifies R35/GG36774 and 23 August 2013; the official proclamation binary remains unverified in this tranche. The Lean structure is a high-level predicate set, not verbatim text; sections 166, 167, 168, 169 and 175 require finer-grained modelling and exact-text checks. The preceding Sixteenth Amendment model/source increment passed exact-head CI [51370984406] on commit `45fa3c120681fa2c73220d773bad8ed73e0c99e6`.


## 23 December 2026 — Seventeenth section 167 / Eighteenth Amendment precision increment

Added a fine-grained Seventeenth Amendment section 167 structure with thirteen separate propositions and theorem `seventeenth_amendment_section167_exact_conditions`. This expands the prior summary field into the highest-court status, constitutional-matter jurisdiction, leave requirement and its three stated grounds, final jurisdiction determination, three constitutional-validity categories and three originating-court confirmation categories.

For the Eighteenth Amendment, added exact ordered-list equality for all twelve official languages and an exposed theorem for all four components of the section 6(5)(a) Board duty. The commencement chronology now distinguishes the R321 signature date (26 March 2026), its Gazette publication (26 June 2026), Erratum 324 publication (2 July 2026), the words “with immediate effect”, and the DOJ index entry. The proclamation's printed execution date is blank; this audit records the facts separately and does not infer a calendar commencement date. See `lean/SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md`.


## Seventeenth Amendment clauses 166, 168, 169 and 175 — detailed predicates

Added `SeventeenthAmendmentSections166168169175` with 23 separate propositions and theorem `seventeenth_amendment_sections166_168_169_175_conditions`. The conditions are mapped to official Act source spans: s166 lines 35–40; s168(3) lines 59–65; s169 lines 66–88; s175 lines 106–113. The predicates provide finer traceability than the former summary fields, but are not a verbatim encoding. Exact source equality and semantic checks of modal language, exceptions and cross-references remain outstanding.


## Eighteenth Amendment ledger guard compatibility note (23 December 2026)

The first exact-head run after expanding the commencement chronology built all 37 Lean targets successfully but failed the amendment-register guard because its canonical status field is deliberately fixed to `SOURCE_DATE_DISCREPANCY: proclamation signature 2026-03-26; Gazette publication 2026-06-26; DOJ Acts index records 2026-03-26`. Restored that canonical value and kept the fuller Erratum/signature/“immediate effect” chronology in the explanatory provenance field. The replay's canonical unresolved effective-date token was also restored. This correction preserves, rather than resolves, the source discrepancy.


## Eighteenth Amendment literal source payloads — 23 December 2026

Added `eighteenthAmendmentSection6_1SourceText` and `eighteenthAmendmentSection6_5_aSourceText` with the Gazette's replacement payloads, and reflexivity theorems `eighteenth_amendment_section6_1_exact_source_text` and `eighteenth_amendment_section6_5_a_exact_source_text`. The section 6(5)(a) literal retains its em dash, line breaks, indentation, punctuation and bracketed omission. These theorems prove equality with the authored Lean literals; independent PDF extraction comparison and source-file hashing remain separate outstanding provenance checks.


## Seventeenth Amendment literal replacement payloads — 23 December 2026

Added `seventeenthAmendmentSourcePayloads`, an ordered list of eleven replacement/insertion payloads, and theorem `seventeenth_amendment_exact_replacement_payloads`. Coverage: s165(6), s166(c),(e), s167(3),(5), s168(3), s169, s170, s172(2)(a), s173, s175 and s178(1)(k). The list preserves bracketed deletions and internal line breaks; it omits outer quotation marks and layout indentation. The theorem proves the list equals the authored literal, not independent equality with the PDF. PDF text extraction comparison and SHA-256 provenance remain open.


## Reproducible source-binary provenance — 23 December 2026

Added `lean/scripts/hash-amendment-sources.py` and `.github/workflows/amendment-source-hashes.yml`. The utility retrieves official Act PDFs and official commencement PDFs from the source manifest, confirms the response begins with the PDF signature, calculates SHA-256, and writes `AMENDMENT_SOURCE_HASH_RESULTS.tsv`. The dedicated workflow uploads this result as an artifact. Ordinary Lean CI is not made dependent on external Gazette availability. Hashes remain `NOT_COMPUTED` until a successful binary retrieval is recorded and reviewed.


## Source-binary provenance — hash tranche 1 (23 December 2026)

The dedicated hash workflow retrieved PDF binaries and verified their `%PDF-` signature before computing SHA-256. All 18 Amendment Act PDFs now have SHA-256 values in `AMENDMENT_SOURCE_MANIFEST.tsv`. Five commencement/erratum PDFs are hashed in `AMENDMENT_COMMENCEMENT_SOURCE_HASHES.tsv`: A14 R21, A15 R22, A16 R20, A18 R321 and A18 Erratum 324. Workflow run 51375827484 reported 23 successful binary verifications and one retrieval failure. The failure was A17 R35 because the previously recorded URL returned 404. The official DOJ notice index supplied the corrected URL, now in the manifest; its hash is pending a fresh run. The recorded hashes are source-byte provenance, not proof that the source text has been transcribed or semantically modelled completely.


## A14/A15/A16 literal source payloads — 23 December 2026

Added `fourteenthFifteenthSixteenthAmendmentSourcePayloads` and theorem `fourteenth_fifteenth_sixteenth_exact_source_payloads`. Sixteen entries cover A14 ss 61(2), 62(3), 105(1), 106(3), Schedule 3 Part B items 3 and 4, Schedule 6A repeal; A15 ss 46(1), 47(3), 157(1), 158(3), Schedule 6B repeal; and old/new A16 map references for Gauteng Map 4 and North West Map 5. The A15 s157 literal preserves its Schedule 6A text despite the distinct Schedule 6B repeal. A14 Schedule 3 item 3 was checked against the source page image to avoid the PDF text layer's OCR punctuation errors. Independent machine extraction comparison remains open.


## Registered amendment source hashes complete — 23 December 2026

The official-source hash workflow run 51377314203 retrieved 24 PDFs and verified the `%PDF-` signature for each before calculating SHA-256: all 18 Amendment Act PDFs and six commencement/erratum instruments (A14 R21, A15 R22, A16 R20, A17 R35, A18 Proclamation 321 and A18 Erratum 324). There were zero retrieval failures. The A17 R35 hash is `a9f8214849e0bf5662615cfdb89f338d0eafb23b1b45f3e09a511a76dce0a6cf`. `AMENDMENT_SOURCE_MANIFEST.tsv` and `AMENDMENT_COMMENCEMENT_SOURCE_HASHES.tsv` contain the values, and the CI guard rejects pending source hashes. This closes binary identity provenance for the 24 registered files; it does not certify text transcription completeness or semantic model completeness.


## Exact-head verification — 23 December 2026

Commit `423a51fe39d97499349fe77f4f8b7a7303d66e9e` passed exact-head Lean CI (workflow 51378343625): all 37 build targets and all repository guards succeeded. The guard verified all 18 Act hashes and all six commencement/erratum hashes. Dedicated hash workflow 51378343706 reported 24 verified PDFs and zero retrieval failures. The A14/A15/A16 16-entry source-payload theorem compiled and is required by CI.

This closes the registered source-binary provenance tranche and the selected exact-payload increments A13–A18. It does not close the full constitutional formalisation audit: the repository still reports 1,555 PARTIAL clause records and the amendment ledger still explicitly says full provision-by-provision text concordance and declaration-level lineage remain open.


## 27 December 2026 — Section 173 scope and proof checkpoint

The active audit remains confined to the Constitution and enacted constitutional amendments. Ordinary legislation, subordinate legislation, case law and unrelated instruments are excluded. Section 173 (an unnumbered operative span in `en/08.md:141`, amended by the Seventeenth Amendment) is the current source unit. Its three named courts, two distinct inherent powers and interests-of-justice condition are now represented by an enumerated court type, a source-bounded authority structure, explicit positive/negative proofs and a strengthened U077 register record. The unnumbered-text validator now enforces those proof anchors. Exact-head CI remains the acceptance gate; Section 174 follows only after it passes.


## 27 December 2026 — Section 173 verified; Section 174 next

- Section 173's unnumbered operative text was reconciled to the three named courts, their two distinct inherent powers and the interests-of-justice condition. Its source register, Lean proof anchors and validator passed exact-head workflow 9940 / run 52168714923 (37 Lean targets and repository guards).
- Section 173 is closed at source-bounded scope. Section 174 is next in constitutional order. The audit remains limited to the Constitution and enacted constitutional amendments.


## 27 December 2026 — Section 174 source-to-model work in progress

The eleven Section 174 numbered records are being reconciled to the current constitutional text and the Sixth Amendment's exact substitutions: section 13 substitutes subsections (3) and (4), and section 18 substitutes Schedule 2. The current model has been strengthened with clause-specific positive/negative proofs and a direct Section 174(8) link to Schedule 2 item 6. The first CI attempt found an unrecorded internal module dependency; the import-boundary validator and dependency documentation have been updated. Keep Section 174 provisional until the exact-head Lean workflow passes. This work remains confined to constitutional text and enacted constitutional amendments.


## 27 December 2026 — Section 174 verified; Section 175 next

The eleven Section 174 clause records are source-to-model reconciled and exact-head CI verified by workflow 9975 / run 52170304194 (37 Lean targets and all repository guards). The Sixth Amendment's section 13 and section 18 effects are reconciled; Schedule 2 is linked to section 174(8). Section 175, substituted by section 9 of the Seventeenth Amendment, is next. This work remains limited to the Constitution and enacted constitutional amendments.


## 27 December 2026 — Section 175 amendment-to-model checkpoint

The current Section 175 text is the Seventeenth Amendment's section 9 substitution. The two appointment routes are kept distinct. In particular, subsection (2)'s 'must appoint' is modelled as a mandatory duty when an acting appointment is needed, not as a discretionary permission; the need itself remains a factual input. The Section 175 audit and validator have been provisionally advanced, with exact-head CI pending. No ordinary implementing Act or case-law research is part of this task.


## 27 December 2026 — Section 175 verified; Section 176 next

The two Section 175 clause records passed exact-head workflow 9999 / run 52171231188. The model preserves the Seventeenth Amendment's two distinct appointment routes and the mandatory subsection (2) duty. Section 176 is next; its subsection (1) was substituted by the Sixth Amendment.


## 27 December 2026 — Section 176 source-to-model checkpoint

Section 176(1) is reconciled to section 15 of the Sixth Amendment. The current text has no later amendment identified in the Seventeenth Amendment. The term model now isolates the non-renewable earlier-of-12-years-or-age-70 rule and statutory extension from the separate salary/allowance/benefit protection. Section 176(2)'s Act reference remains a bounded dependency; no external Act is audited. Exact-head CI is pending.


## 27 December 2026 — Section 176 verified; Section 177 next

Section 176's three clauses passed exact-head workflow 10016 / run 52171769009. The Sixth Amendment's section 15 substitution is reconciled; no later Section 176 amendment is identified. Section 177 is next in constitutional order.


## 27 December 2026 — Section 177 source-to-model checkpoint

Section 177's five records are provisionally MODELLED. The model separates the three alternative JSC findings, the full-membership two-thirds threshold, the President's mandatory removal duty and the separate discretionary suspension power. The constitutional text is the source; no case-law definitions of the grounds are imported. Exact-head CI remains pending.


## 27 December 2026 — Section 177 verified; Section 178 next

Section 177's five clause records passed exact-head workflow 10037 / run 52172386233. The model preserves the three alternative JSC grounds, full-membership two-thirds threshold, mandatory presidential removal and discretionary suspension safeguards. Section 178 is next.


## 27 December 2026 — Section 178 source-to-model checkpoint

The nineteen Section 178 records are provisionally MODELLED. The current model and audit preserve all JSC membership categories, thresholds, professional appointment rules, tenure, powers, advisory rules, decision majority and alternates. A source-audit error was corrected: subsection (8) includes the Judge President designated under subsection (1)(c), making five alternate categories. The Second, Sixth and Seventeenth Amendment effects are reconciled; exact-head CI is pending.


## 27 December 2026 — Section 178 verified; Section 179 next

Section 178's nineteen clause records passed exact-head workflow 10059 / run 52173441173. The model preserves all JSC membership categories, exact thresholds, the professional appointment rules, tenure, powers, advisory/meeting rules, majority decisions and all five alternate categories. Section 179 is next.


## 27 December 2026 — Section 179 source-to-model checkpoint

The eighteen Section 179 records are provisionally MODELLED. The model covers the single NPA, NDPP appointment, prosecutorial powers, DPP qualifications and jurisdictions, independence, mandatory policy/directive duties, discretionary intervention/review, consultation and representations, ministerial final responsibility and residual national-legislation reservation. No constitutional amendment replay effect targets section 179. References to ordinary Acts are treated as bounded dependencies only. Exact-head CI remains pending.


## 27 December 2026 — Sections 179–180 provisionally reconciled

Section 179's eighteen numbered clauses and Section 180's four numbered clauses are now represented by clause-specific Lean proofs and audit records. Section 180's residual power is restricted to matters concerning administration of justice that are not dealt with in the Constitution; its three examples remain permissive and do not compel enactment. Chapter 8 stands provisionally at 124/124 MODELLED. The global report and exact-head CI remain pending. Scope is confined to constitutional text and enacted constitutional amendments.


## 27 December 2026 — Chapter 9 provisions 181–184

Sections 181, 182 and 184 have been provisionally reconciled to clause-specific Lean proofs, with Section 183 retained as unnumbered operative text U086. Chapter 9 now stands provisionally at 30 MODELLED / 54 PARTIAL. The next numbered constitutional unit is Section 185. All formalisation remains confined to constitutional text and enacted constitutional amendments.


## 28 December 2026 — Sections 179–180 verified

Sections 179 and 180 are closed at clause level. Exact-head workflow 10202 passed all 37 Lean targets and repository guards on commit `2644484d3eba6d2774cbfe4638e26eae23ddf96b`. Section 179's eighteen records model the NPA, NDPP and DPP constitutional structure, powers, conditions and safeguards. Section 180's four records model the residual legislative competence and all three permissive examples without converting permission into a duty. Chapter 8 is 124/124 MODELLED; Chapter 9 is 84/84 MODELLED. No ordinary implementing legislation or external instrument has been audited. The amendment replay validates 101 effects across all eighteen enacted constitutional amendment Acts; complete provision-by-provision concordance remains outstanding.


## 28 December 2026 — Section 196 commissioner formalisation

The Section 196 model now separately represents the constitutional "a woman or a man" eligibility description, citizenship, fitness/propriety and relevant knowledge/experience. The three removal grounds are explicit alternatives; independent witnesses and countermodels test incapacity, incompetence, absence of any listed ground, absence of a relevant committee finding, a below-majority resolution, and the separate national/provincial presidential-removal triggers. The Section 196 clause audit has been promoted across all 41 numbered records, with matching proof-enforcing validation, canonical coverage and remediation-queue updates. Lean proof workflow 10210 passed on commit 37b4d16636477a362db57e8314d025b1dfba182d; integrated audit/coverage CI remains pending. No external Act is audited.


## 28 December 2026 — Section 197 formalisation

Section 197 is now MODELLED across all four numbered records. The model separately represents the public service's existence within public administration for the Republic, statutory functioning and structure, loyal execution of lawful policies, regulated employment conditions, fair-pension entitlement and regulation, the two political-neutrality prohibitions, and each of the five provincial personnel responsibilities subject to its own-administration and uniform-norms boundaries. Former fields importing section 195's ability/objectivity/fairness and general non-discrimination wording were removed from the Section 197 model because they are not stated in that section. Positive and negative proof witnesses, clause-specific audit entries, coverage records, queue removal and validator/dependency guards are in place. Chapter 10 is 63/63 MODELLED. Workflow 10237 completed all 37 Lean targets and the Chapter 8–10 clause validators; the corrected report summary awaits exact-head CI. Section 198 is next.


## 28 December 2026 — Sections 198–199 source-to-proof reconciliation

Fifteen numbered records in Sections 198 and 199 now have clause-specific Lean proof declarations and have been promoted to MODELLED. Section 198 preserves the separate national-security principles and the exact citizen armed-conflict exception. Section 199 preserves the single defence-force/police-service requirements, constitutional intelligence-service establishment, the statutory boundaries, conduct and training duties, manifestly illegal order prohibition, both political-partisanship prohibitions and multi-party parliamentary oversight. The corresponding Chapter 11 audit, canonical coverage and remediation queue are synchronised. All records remain HISTORICAL_SOURCE_ONLY; this is not a current-law or factual-compliance audit. No external Acts or instruments have been examined.
