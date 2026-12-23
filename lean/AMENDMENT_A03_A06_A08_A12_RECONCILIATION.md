# Amendment source reconciliation tranche: A03, A06, A08 and A12

**Audit date:** 23 December 2026  
**Branch:** `master`  
**Purpose:** record a further source-level pass over early amendment instruments and correct the boundary between enacted amendment text and subsequent judicial operation. This is not a complete semantic certification or independent PDF-to-Lean literal diff.

## A03 — Act 87 of 1998: cross-provincial municipal framework

The official Gazette PDF was reviewed through its short title and both operative sections. It inserts section 155(6A), with the following cumulative structure: the ordinary section 155(3)(b) criteria cannot be fulfilled without a cross-provincial municipal boundary; the provinces concerned concur; provincial executives are authorised by national legislation; and national legislation may establish an agreed municipality, frame provincial executive authority and provide for boundary redetermination if a province withdraws support. Section 2 substitutes section 157(4): paragraph (a) requires independent ward delimitation where the electoral system includes ward representation; paragraph (b) bars a ward in a section 155(6A) municipality from crossing the relevant provincial boundary.

The Twelfth Amendment later deletes section 155(6A) and section 157(4)(b), while retaining the independent-authority limb in section 157(4)(a). The replay's three-way distinction is therefore correct: two historical provisions are repealed; the independent-authority rule remains. The companion Cross-boundary Municipalities Laws Repeal and Related Matters Act 23 of 2005 is a separate statutory event and must not be attributed to the Twelfth Amendment's constitutional deletions.

**Citation/title anomaly retained:** Act 87's own Gazette cover and section 3 short title call it the *Second Amendment Act, 1998*. The official amendment chronology and the later Twelfth Amendment's cross-references call it the *Third Amendment Act of 1998*. The replay's “Third Amendment Act 87 of 1998” is the chronology/cross-reference label; the Gazette short title is not silently rewritten. This is a bibliographic alias discrepancy, not a different instrument.

## A06 — Act 34 of 2001: operative clause and transition review

The official eight-page Gazette instrument was reviewed across sections 1–21, including its full Schedule 2 replacement and Schedule 6 item 16 transition. The review confirms the replay's principal distinctions:

- Sections 1–10 update first-sitting and presiding authorities, executive participation, Deputy Minister limits, provincial sitting/election authorities and the 30-day vacancy-election rules.
- Sections 11–16 establish the 2001 judicial-office architecture, including Constitutional Court and SCA composition, appointment routes, acting-judge concurrence, tenure, and the JSC changes. Section 16 must be read as a set of three distinct substitutions: section 178(1)(b), section 178(1)(k), and section 178(7).
- Section 17 inserts section 230A. The municipal borrowing permission remains subject to national legislation; current-expenditure borrowing is limited to fiscal-year bridging necessity; a Council may bind itself and a future Council; and relevant national legislation may be enacted only after FFC recommendations have been considered.
- Section 18 replaces Schedule 2 with six office-specific oath/affirmation items. The judicial-officer item includes the special oath route for a person appointed Chief Justice who is not already a judge, and the national-legislation route for judicial officers other than judges.
- Section 19 replaces Schedule 3 Part A item 9 with Chief Justice rulemaking requirements and a publication/making-known condition.
- Section 20 deletes Schedule 6 item 16(2)(b) and (3)(b), inserts item 16(7), converts the incumbent judicial offices, continues existing rules/directions until amended or repealed, and provides a qualified construction rule for legal/process references.

**Source-quality qualification:** the DOJ PDF text layer contains OCR corruption in several lines (including section 86, section 93, parts of Schedule 2 and Schedule 3). The Gazette page remains the primary source; OCR text is not treated as a verified literal transcript. Image-level review is required before any source-payload equality claim is made for affected passages.

## A08 — Act 18 of 2002: enacted Schedule 6A text separated from court overlay

The enacted Act inserts Schedule 6A and makes section 157(1) subject to it, while changing section 157(3) to the general proportional-representation formulation. The Schedule's items 1–6 establish the default loss rule, route-specific retention exceptions, merger/subdivision distinctions, ordinary September windows, procedural safeguards and post-window Council reconstitution. Item 7 is a separate once-off transition: during the first 15 days immediately following commencement of the Schedule, specified councillors and parties may change membership/reorganise without the ordinary 10% rule; item 7(2) applies the identified procedural, continuity and reconstitution provisions to that initial period. Items 8 and 9 concern vacancies and the Schedule amendment route.

**Replay correction:** A08-06 now describes only the enacted item 7 rule and links to the Schedule lineage model. The High Court suspension, Constitutional Court interim/final orders and deemed 8 October 2002 window are not amendment-text content. They are recorded separately in `AMENDMENT_JUDICIAL_OVERLAYS.tsv`. The existing Lean court-order structure remains a historical judicial overlay and is not accepted as evidence of the Act's wording or commencement clause. The Act's own final section is a short-title provision; no separate commencement clause appears in the instrument.

The Schedule's history remains distinct: Schedule 6A was renumbered Schedule 6B by the Tenth Amendment and the municipal schedule was repealed by the Fifteenth Amendment. Do not conflate it with the separate national/provincial Schedule 6A inserted by the Tenth Amendment and repealed by the Fourteenth Amendment.

## A12 — Act of 2005: map references and split commencement

The official Gazette text confirms that the Twelfth Amendment:
- substitutes section 103;
- deletes section 155(6A);
- deletes section 157(4)(b);
- inserts Schedule 1A; and
- provides split commencement in section 5.

Section 5(2) makes the new section 103(3) effective on publication of the Act. Section 5(1) leaves the rest of the Act to a date determined by presidential proclamation. The replay correctly keeps the immediate section 103(3) commencement distinct from the 1 March 2006 commencement of the main provincial-boundary changes.

The Gazette Schedule 1A enumerates map sheets by province, including Eastern Cape Map 3, Gauteng Map 4 and North West Map 5 from Schedule 1 to Notice 1998 of 2005, and the province-specific Map 6–54 references from Schedule 2 to that Notice. This verifies the constitutional schedule's map-reference list only. It does not verify the underlying map sheets, their geometry, georeferencing, boundary topology or the correctness of the external Notice's cartographic source data. Those remain separate evidence tasks.

## Replay and assurance changes

- A08-06's replay summary is now text-only; the judicial chronology has its own overlay register.
- A03's official short-title/chronology alias is recorded without normalising away the Gazette wording.
- A06 OCR limitations and the need for image-level checking are explicit.
- A12's Schedule 1A map-reference inventory is distinguished from external map-sheet and geometry verification.

## What remains open

1. Image-level verification of A06 passages affected by OCR, followed by any required correction to authored source payloads.
2. Independent PDF extraction and exact comparison against all amendment replay summaries and Lean source-payload literals. A reflexivity theorem proves equality to an authored literal, not that the literal was faithfully extracted from the Gazette.
3. Full semantic lineage for A06's judicial provisions through the Seventeenth Amendment and later text.
4. Verification of all underlying Notice 1998 of 2005 map sheets and Schedule 1A geometry.
5. A provision-by-provision audit of the remaining A07, A09, A10 and A11 effects.
6. The 1,555 PARTIAL clause records remain a substantive audit backlog; this tranche does not close them.
7. The Eighteenth Amendment commencement discrepancy remains separately qualified pending legal/source reconciliation. No conclusion is drawn from the DOJ index alone.

## Primary sources checked

- [Act 87 of 1998, Gazette 19411](https://www.gov.za/sites/default/files/a87-98.pdf)
- [Twelfth Amendment Act of 2005, Gazette 28364](https://www.justice.gov.za/legislation/acts/const12th-2005gg.pdf)
- [Sixth Amendment Act 34 of 2001, Gazette 22853](https://justice.gov.za/legislation/acts/const6th-2001gg.pdf)
- [Eighth Amendment Act 18 of 2002, Gazette 23542](https://www.justice.gov.za/legislation/acts/const8th-2002gg.pdf)
- [Tenth Amendment Act 2 of 2003, Gazette 24597](https://www.justice.gov.za/legislation/acts/const10th-2003gg.pdf)
- [Fourteenth Amendment Act, Gazette 31791](https://justice.gov.za/legislation/acts/const14th_2008gg.pdf)
- [Fifteenth Amendment Act, Gazette 31792](https://justice.gov.za/legislation/acts/const15th_2008gg.pdf)
- [UDM v President of the Republic of South Africa (No 2), [2002] ZACC 21](https://www3.saflii.org/za/cases/ZACC/2002/21.html) — judicial overlay only, not amendment text.
- [Government Notice R.138, Gazette 24301](https://www.gov.za/sites/default/files/gcis_document/201409/24301a0.pdf) — publication of the order, not an amendment instrument.
