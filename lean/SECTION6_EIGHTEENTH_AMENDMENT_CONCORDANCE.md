# Section 6 amendment concordance — Eighteenth Amendment

**Audit date:** 23 December 2026  
**Historical source:** `en/01.md`, blob `2b257a9cdb6235f20658ca029d9020984790cb8d`  
**Amending instrument:** Constitution Eighteenth Amendment Act 3 of 2023, GG 49041, 27 July 2023  
**Official Act text:** https://www.gov.za/sites/default/files/gcis_document/202307/49041-27-7-consteighteenthamendac32023.pdf

## Scope and operative instructions

Section 1(a) substitutes Constitution section 6(1) with this ordered list of twelve official languages:

> Sepedi, Sesotho, Setswana, siSwati, Tshivenda, Xitsonga, Afrikaans, South African Sign Language, English, isiNdebele, isiXhosa and isiZulu.

Section 1(b) substitutes section 6(5)(a). The Pan South African Language Board must promote, and create conditions for, the development and use of:
- all official languages; and
- the Khoi, Nama and San languages.

The previous separate sign-language subparagraph (iii) is deleted. The statutory change is therefore not merely the addition of South African Sign Language to section 6(1); the Board's section 6(5)(a) duty now covers it through the category “all official languages”, while the separate sign-language limb is removed.

## Source-to-model checks

- [x] The exact ordered twelve-language list is represented by `officialLanguages`.
- [x] `official_languages_exact_eighteenth_amendment_order` proves the complete list equality by reflexivity.
- [x] `official_languages_count` proves twelve entries.
- [x] `official_languages_are_distinct` proves no duplicate language entries.
- [x] `south_african_sign_language_is_official` proves explicit membership.
- [x] `LanguageBoardDevelopmentDuty` separates promotion and condition-creation duties for both statutory language groups.
- [x] `eighteenth_amendment_section6_5_a_exact_duty_groups` exposes all four duty components.
- [x] The former separate sign-language limb is separately recorded as removed in `EighteenthAmendmentSection6ChangeSet`.
- [x] `eighteenth_amendment_section6_1_exact_source_text` proves literal source-payload equality for the full section 6(1) replacement, including order, capitalisation and punctuation.
- [x] `eighteenth_amendment_section6_5_a_exact_source_text` proves literal source-payload equality for section 6(5)(a), including the em dash, subparagraph markers, punctuation, source indentation and the square-bracketed deleted limb.
- [ ] Compare the Lean string payloads mechanically against extracted official PDF text as a separate source-ingestion check; the Lean reflexivity proofs establish the authored literal, not independent extraction from the PDF.
- [ ] Acquire and hash the original Gazette PDF. Direct binary retrieval is not available in this execution environment; the official PDF URL and a reproducible hash procedure remain to be supplied.

## Commencement evidence — distinct dates, no inferred conclusion

Section 2 says the Act comes into operation on a date fixed by the President by proclamation in the Gazette. The official record now permits the following facts to be stated separately:

| Fact | Date | Primary source |
|---|---|---|
| Assent | 19 July 2023 | Act, GG 49041 |
| Act Gazette publication | 27 July 2023 | GG 49041 |
| Proclamation 321 Gazette publication | 26 June 2026 | GG 54901 |
| Proclamation 321 signature | 26 March 2026 | Erratum 324, GG 54933 |
| Erratum publication | 2 July 2026 | GG 54933 |
| Wording of Proclamation 321 | “with immediate effect” | R321, GG 54901 |
| DOJ Acts index entry | 26 March 2026 | DOJ Constitution amendments index |

Official sources:
- Proclamation 321, GG 54901: https://www.gov.za/sites/default/files/gcis_document/202607/54901gon321.pdf
- Erratum 324, GG 54933: https://justice.gov.za/legislation/notices/2026/20260702-g54933-gon324-Constitution-18th-Amendment-Act-commencement.pdf
- DOJ Acts index: https://www.justice.gov.za/legislation/constitution/amendments.html

**Audit treatment:** Proclamation 321's printed text says “with immediate effect” but its printed execution date is blank. Erratum 324 supplies the signature date as 26 March 2026. The proclamation was published in the Gazette on 26 June 2026. The DOJ index lists 26 March 2026 as commencement. These are distinct source facts. This audit does not equate signature with Gazette publication or decide the legal effect of the words “immediate effect”; no calendar effective date is inferred from those records.

## Boundaries

This concordance concerns the enacted Act and commencement instruments only. It does not rely on case law, commentary or external legal interpretation.
