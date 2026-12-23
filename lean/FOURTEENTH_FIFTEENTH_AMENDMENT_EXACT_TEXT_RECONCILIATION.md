# Fourteenth and Fifteenth Amendments — exact-text and commencement reconciliation

**Audit date:** 23 December 2026  
**Official amendment sources:**
- Fourteenth Amendment Act of 2008, GG 31791, 9 January 2009: https://justice.gov.za/legislation/acts/const14th_2008gg.pdf
- Fifteenth Amendment Act of 2008, GG 31792, 9 January 2009: https://justice.gov.za/legislation/acts/const15th_2008gg.pdf

**Official commencement sources:**
- Proclamation R21 of 2009, GG 32130, 16 April 2009: https://www.gov.za/sites/default/files/gcis_document/201409/3213021rg9071.pdf
- Proclamation R22 of 2009, GG 32130, 16 April 2009: https://www.gov.za/sites/default/files/gcis_document/201409/3213022rg9071.pdf

Both proclamations independently fix **17 April 2009** as the commencement date of their respective entire Acts. Gazette publication (9 January 2009) and commencement (17 April 2009) are separate events.

## Fourteenth Amendment — Act sections 1–7

| Act section | PDF page index / source lines | Constitutional target | Replay | Existing Lean target |
|---|---|---|---|---|
| 1 | p. 1, lines 31–46 | Substitute s 61(2): post-election allocation within 30 days; permanent/special delegate split under national legislation; permanent appointments on party nominations; omit former party-composition-change paragraph (b). | A14-01 | `FourteenthAmendmentNCOPPostElectionRule.valid`; `fourteenth_amendment_ncop_allocation_is_post_election_only` |
| 2 | p. 2, lines 53–61 | Substitute s 62(3): permanent delegate term expires immediately before the first sitting after the next provincial election; remove former party-change endpoint. | A14-02 | `fourteenth_amendment_restores_electoral_delegate_term_endpoint` |
| 3 | p. 2, lines 62–67 | Remove the opening “Subject to Schedule 6A” qualification from s 105(1). | A14-03 | `FourteenthAmendmentNationalProvincialFloorCrossingRepeal.valid` |
| 4 | p. 2, lines 68–79 | Substitute s 106(3), including removal of the Schedule 6A party-change exception in paragraph (c). | A14-04 | `FourteenthAmendmentNationalProvincialFloorCrossingRepeal.valid` |
| 5(a) | pp. 2–3, lines 80–106 | Substitute Schedule 3 Part B item 3, including descending vote order and the separate democratic allocation rule for qualifying parties that did not participate in the last election. | A14-05 | `FourteenthAmendmentNCOPResidualDelegateTieBreak.valid`; `fourteenth_amendment_schedule3_item3_preserves_new_party_democratic_exception` |
| 5(b) | p. 3, lines 107–112 | Insert Schedule 3 Part B item 4 for equal-surplus parties with equal recorded votes; allocation must be consistent with democracy. | A14-06 | `fourteenth_amendment_schedule3_item4_equal_vote_tie_requires_democratic_allocation` |
| 6 | p. 3, lines 113–115 | Repeal the national/provincial Schedule 6A inserted by the Tenth Amendment. | A14-07 | `FourteenthAmendmentNationalProvincialFloorCrossingRepeal.valid` |

Section 7 is the short-title and commencement clause; it delegates the commencement date to presidential proclamation.

## Fifteenth Amendment — Act sections 1–6

| Act section | PDF page index / source lines | Constitutional target | Replay | Existing Lean target |
|---|---|---|---|---|
| 1 | p. 1, lines 32–39 | Remove the opening “Subject to Schedule 6A” qualification from s 46(1). | A15-01 | `FifteenthAmendmentNationalAssemblyFloorCrossing.valid` |
| 2 | pp. 1–2, lines 40–53 | Substitute s 47(3), including removal of the Schedule 6A party-change exception in paragraph (c). | A15-02 | `fifteenth_amendment_removes_national_assembly_party_departure_exception` |
| 3 | p. 2, lines 54–60 | Remove the opening “Subject to Schedule 6A” qualification from s 157(1). The enacted words are retained exactly, notwithstanding the distinct Schedule 6B lineage. | A15-03 | `FifteenthAmendmentMunicipalCouncilRules.valid`; `fifteenth_amendment_removes_section157_schedule_qualification` |
| 4 | p. 2, lines 61–65 | Insert s 158(3): municipal-council vacancies must be filled in terms of national legislation. | A15-04 | `fifteenth_amendment_requires_national_legislation_for_municipal_vacancies` |
| 5 | p. 2, lines 66–70 | Repeal municipal Schedule 6B, inserted by the Eighth Amendment and renumbered by the Tenth Amendment. | A15-05 | `FifteenthAmendmentSchedule6BRepeal.valid`; `fifteenth_amendment_schedule6b_repeal_preserves_distinct_lineage` |

Section 6 is the short-title and commencement clause; it delegates the commencement date to presidential proclamation.

## Schedule lineage and exact-text cautions

The two repeals are separate and must not be merged:
- Fourteenth Amendment section 6 repeals the national/provincial Schedule 6A.
- Fifteenth Amendment section 5 repeals the municipal Schedule 6B.

Both proclamations set 17 April 2009, but each Act has its own proclamation and commencement clause.

The Fifteenth Amendment's section 3 removes the words “Subject to Schedule 6A” from section 157(1). That is the wording enacted in the Gazette. The municipal schedule had been renumbered Schedule 6B by the Tenth Amendment, and the Fifteenth Amendment separately repeals Schedule 6B in section 5. The replay preserves the literal section 157(1) wording and keeps the two targets separate; it does not silently substitute “Schedule 6B” into section 3.

## Model-coverage assessment

The existing Lean structures capture the principal conditions and distinctions:
- section 61(2)'s 30-day post-election allocation and party-nomination requirements;
- section 62(3)'s ordinary electoral term endpoint;
- the Fourteenth Amendment's Schedule 6A repeal and section 105/106 changes;
- Schedule 3's separate item 3 and item 4 tie-break rules;
- the Fifteenth Amendment's sections 46/47, 157/158 and municipal Schedule 6B repeal.

These are structured predicates and theorem consequences, not verbatim source-text encodings. No exact equality claim is made. The existing checker guards several critical distinctions, but full clause-level source-to-Lean equality remains outstanding.

## Verification checklist

- [x] Map all A14-01–A14-07 replay rows to the official Act source spans and Lean targets.
- [x] Map all A15-01–A15-05 replay rows to the official Act source spans and Lean targets.
- [x] Verify Proclamation R21 and R22 independently fix 17 April 2009.
- [x] Record both official proclamation PDFs in the source manifest and replay rows.
- [x] Preserve separate national/provincial Schedule 6A and municipal Schedule 6B repeal lineages.
- [x] Preserve the literal section 157(1) “Schedule 6A” wording.
- [ ] Add automated full-text equality checks for the complete replacement/insertion clauses.
- [ ] Acquire and hash the official amendment and proclamation PDF bytes.


## Literal source-payload equality

Added theorem `fourteenth_fifteenth_sixteenth_exact_source_payloads` in the root Lean module. Its ordered list covers the A14 replacements in sections 61(2), 62(3), 105(1), 106(3), Schedule 3 Part B items 3 and 4, and repeal of Schedule 6A; A15 sections 46(1), 47(3), 157(1), 158(3) and repeal of Schedule 6B; and the four old/new map-reference strings for A16. The Schedule 3 item 3 payload was checked against the official Gazette page image because its PDF text layer has OCR punctuation defects. This theorem proves equality with the authored literals; independent automated extraction comparison remains separate.
