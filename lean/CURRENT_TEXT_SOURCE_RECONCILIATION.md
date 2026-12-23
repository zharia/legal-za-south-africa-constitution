# Current constitutional text — source reconciliation

**Audit date:** 23 December 2026  
**Scope:** source status and textual currency only. No judicial decisions or legal interpretations are considered.

## Source comparison

| Source | Source date/status stated by source | Text coverage | Audit result |
|---|---|---|---|
| Pinned repository English corpus, baseline commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49` | Historical project baseline | Constitution as transcribed through the Seventeenth Amendment | Retain as immutable historical source; apply amendments through separate replay |
| DOJ chapter 1 HTML | Explicitly says text as at 5 July 2021 | Sections 1–6; section 6 retains the eleven-language list and separate sign-language limb | Stale for the Eighteenth Amendment |
| DOJ 2026 Constitution anniversary PDF | 2026 anniversary publication; amendment list through the Seventeenth Amendment | Consolidated snapshot through the Seventeenth Amendment | Not a post-Eighteenth-Amendment consolidation |
| Juta-hosted annotated Constitution PDF (`1996-108.pdf`) | Download stamp 28 May 2025 | Annotated Constitution through the Seventeenth Amendment; Eighteenth Amendment listed as pending proclamation | Not current after the 2026 commencement records |
| DOJ amendments index | Page says text as at 3 December 2026; lists First through Eighteenth Amendment Acts separately from Bills | Instrument chronology and links, not a consolidated provision-by-provision text | Use as an instrument inventory, not as proof that the chapter HTML or PDF text is current |
| DOJ Acts administered index | Current page lists the Eighteenth Amendment Act with commencement 26 March 2026 | Act inventory and commencement label | Record as an official index fact; preserve the proclamation/erratum source dates separately |
| Eighteenth Amendment Act 3 of 2023, GG 49041 | Assented 19 July 2023; Gazette dated 27 July 2023 | Exact replacement wording for s 6(1) and s 6(5)(a); s 2 provides proclamation-based commencement | Primary source for the amended words |

## Findings

1. No single official consolidated Constitution text located in this audit demonstrably incorporates the Eighteenth Amendment's replacement wording after the 2026 commencement record.
2. The DOJ chapter 1 HTML is explicitly dated 5 July 2021 and retains the pre-amendment wording of s 6(1) and s 6(5)(a).
3. The 2026 anniversary PDF is not current merely by virtue of its publication year; its amendment list stops at the Seventeenth Amendment.
4. The Juta-hosted annotated text has a 28 May 2025 download stamp, marks the Eighteenth Amendment as pending proclamation, and retains the pre-amendment wording in s 6.
5. The DOJ amendments index lists eighteen enacted Amendment Acts as at 3 December 2026. This is a chronology/index and must not be mistaken for a complete consolidated constitutional text.
6. The DOJ Acts index records the Eighteenth Amendment's commencement as 26 March 2026. Proclamation 321 is published in Gazette 54901 on 26 June 2026 and states "with immediate effect"; Erratum 324 states that it was signed on 26 March 2026. The date facts are recorded separately. No interpretive conclusion is made in this audit.
7. The resulting s 6(1) and s 6(5)(a) replacement text is recorded in `SECTION6_EIGHTEENTH_AMENDMENT_CONCORDANCE.md`.

## Primary source URLs

- DOJ amendments index (18 Acts; page date 3 December 2026): https://justice.gov.za/constitution/amendments.html
- DOJ Acts administered index (Eighteenth Amendment commencement label): https://justice.gov.za/legislation/acts/acts_full.html
- DOJ chapter 1 HTML (text as at 5 July 2021): https://justice.gov.za/constitution/chp01.html
- DOJ 2026 anniversary Constitution PDF: https://justice.gov.za/constitution/docs/30y-2026/SAConstitution-30yearsAnniversary-Eng-2026.pdf
- Juta-hosted annotated Constitution: https://justice.gov.za/legislation/acts/1996-108.pdf
- Eighteenth Amendment Act 3 of 2023, GG 49041: https://justice.gov.za/constitution/docs/2023-003-Constitution18thAmendment-gg49041-GoN3730-27Jul2023.pdf
- Proclamation 321, GG 54901: https://www.gov.za/sites/default/files/gcis_document/202607/54901gon321.pdf
- Erratum 324, GG 54933: https://justice.gov.za/legislation/notices/2026/20260702-g54933-gon324-Constitution-18th-Amendment-Act-commencement.pdf

## Remaining source work

- [ ] Acquire exact PDF bytes for all eighteen primary Amendment Act Gazette texts and compute SHA-256 values. The manifest currently records verified URLs/document identities where checked; hashes are explicitly uncomputed.
- [ ] Reconcile the official Gazette number, Act number (where printed), assent date, publication date and commencement instrument for every row in `AMENDMENT_SOURCE_MANIFEST.tsv`.
- [ ] Acquire the official commencement proclamations and errata for all Acts whose commencement was deferred or staggered.
- [ ] Identify any official post-2026 consolidated text if one is subsequently published; do not infer its existence from a chronology page.
- [ ] Extend provision-level concordances from section 6 to every target in the 101-effect replay, including schedules and express transitional provisions.
