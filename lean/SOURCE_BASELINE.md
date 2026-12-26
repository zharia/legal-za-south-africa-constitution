# Source baseline and amendment discrepancies

## Source corpus under formalisation

- Repository: https://github.com/zharia/south-africa-constitution
- Directory: en/
- Branch at initial project creation: master
- Corpus provenance: the parent README describes the conversion and quality
  assurance process and records a 2016 status date.
- Status: historical English-language text corpus; not assumed to be a
  consolidated statement of all amendments currently in force.

## Confirmed discrepancy: section 6 — Languages

The English source file en/01.md lists eleven official languages in section
6(1), omitting South African Sign Language. It also includes "sign language"
as a separate category in section 6(5)(a)(iii).

The Constitution Eighteenth Amendment Act 3 of 2023 amended:
- section 6(1), adding South African Sign Language to the list of official
  languages; and
- section 6(5)(a), replacing the former list so that it refers to all official
  languages and the Khoi, Nama and San languages, without the former separate
  "sign language" subparagraph.

The Amendment Act was assented to on 19 July 2023, with commencement
deferred to a date fixed by presidential proclamation. Proclamation Notice
321 of 2026 was published in Government Gazette 54901 on **26 June 2026** and
states that the Act commences "with immediate effect". The South African
Government's notice catalogue classifies P321 under 26 June 2026. Erratum
Notice 324 (Gazette 54933, 2 July 2026) corrects omitted signature details
and says that the proclamation was signed at Pretoria on **26 March 2026**.
The Department of Justice Acts index separately records commencement as
26 March 2026.

The signature date, Gazette publication date, proclamation wording and DOJ index entry are recorded as separate documentary facts. This source-only audit does not select an effective date and does not apply any external interpretive rule. The post-amendment section 6 wording is maintained as a distinct textual state; its date-indexed activation remains qualified by the source record.

### Eighteenth Amendment commencement — source facts only

The active constitutional-text audit records the documentary dates without applying external interpretive material:
- Act 3 of 2023 was assented to on 19 July 2023 and published on 27 July 2023.
- Section 2 defers commencement to a date fixed by presidential proclamation in the Gazette.
- Proclamation 321 was published in Gazette 54901 on 26 June 2026 and states commencement "with immediate effect".
- Erratum 324 states that Proclamation 321 was signed at Pretoria on 26 March 2026.
- The Department of Justice Acts index records commencement as 26 March 2026.

The signature date, publication date, proclamation wording and index entry are retained as separate facts. The effective-date field remains unresolved; this audit does not select 26 March or 26 June and does not use judicial decisions or external interpretation to decide the question.

### Formalisation treatment

- Preserve en/01.md unchanged as the supplied source corpus.
- Model the amended twelve-language list in Lean as the post-Eighteenth-Amendment textual state; keep its date-indexed activation separate from the text itself.
- Keep the historical source wording and current amended rule distinguishable.
- Do not silently rewrite the corpus or attribute the amended wording to the
  old source file.
- Continue the amendment audit across every chapter and schedule.

## Primary sources

1. Constitution Eighteenth Amendment Act 3 of 2023, Government Gazette 49041,
   27 July 2023:
   https://www.justice.gov.za/constitution/docs/2023-003-Constitution18thAmendment-gg49041-GoN3730-27Jul2023.pdf
2. Proclamation Notice 321 of 2026, Government Gazette 54901, published 26 June 2026:
   https://www.gov.za/sites/default/files/gcis_document/202607/54901gon321.pdf
3. Erratum Notice 324 of 2026, Government Gazette 54933, 2 July 2026:
   https://justice.gov.za/legislation/notices/2026/20260702-g54933-gon324-Constitution-18th-Amendment-Act-commencement.pdf
4. Department of Justice Acts index (records commencement 26 March 2026):
   https://www.justice.gov.za/legislation/acts/acts_full.html
5. Department of Justice Chapter 1 webpage (still reproduces pre-amendment section 6, text as at 7 May 2026):
   https://www.justice.gov.za/constitution/chp01.html

## Outstanding baseline work

- [x] Pin the exact Git commit and blob hashes for every English source file in `SOURCE_MANIFEST.tsv`; the manifest records the 33-file corpus and baseline commit `e728526be40f3daec1f36ac4c5e1cc3d1fc5ea49`, and `check-source-baseline.sh` verifies each Git blob ID in CI.
- [x] Add a controlled source-baseline refresh procedure in `scripts/update-source-baseline.sh`. It requires an explicit `--reviewed` acknowledgement, a clean committed English source tree, and the `master` branch; it regenerates the manifest from the exact HEAD tree without changing the source corpus.
- [ ] Compare all sections against the consolidated Constitution as amended.
- [ ] Check all amendment Acts and commencement proclamations, including
  amendments that have been enacted but not commenced.
- [ ] Record each discrepancy with source section, amending instrument,
  commencement date and formalisation treatment.
- [ ] Complete a provision-by-provision concordance between the pinned source corpus, all enacted Amendment Acts, and the resulting constitutional text.

## Confirmed discrepancy: Chapter 2 limitation heading

The supplied `en/02.md` labels the limitation-of-rights provision as section
26. The text is section 36(1)–(2): section 26 concerns housing, and the same
Chapter 2 file already refers to section 36 in sections 7(3) and 8(3)(b).
The Lean model uses the constitutional section number 36 and preserves the
source corpus unchanged. This is a source-corpus numbering error, not a
substantive amendment.


## Additional discrepancy: official consolidated text remains stale

The Department of Justice's 2026 thirtieth-anniversary consolidated PDF and
its Chapter 1 webpage (text as at 7 May 2026) still reproduce the former
eleven-language section 6(1) and separate "sign language" wording in section
6(5), despite the Eighteenth Amendment having commenced by 26 June 2026 at the
latest. The amendments page, by contrast,
lists the Eighteenth Amendment among the enacted Acts and is marked "Text as
at Thursday, 3 December, 2026". These pages are internally inconsistent.
The model follows the commenced Amendment Act and Proclamation/erratum, not
the stale Chapter 1 transcription or commemorative PDF.

- 2026 commemorative consolidated PDF:
  https://justice.gov.za/constitution/docs/30y-2026/SAConstitution-30yearsAnniversary-Eng-2026.pdf
- Proclamation Notice 321, Gazette 54901, published 26 June 2026:
  https://www.gov.za/sites/default/files/gcis_document/202607/54901gon321.pdf
- Erratum Notice 324, Gazette 54933, 2 July 2026:
  https://justice.gov.za/legislation/notices/2026/20260702-g54933-gon324-Constitution-18th-Amendment-Act-commencement.pdf
- Department of Justice Acts index (lists commencement as 26 March 2026):
  https://www.justice.gov.za/legislation/acts/acts_full.html
- Department of Justice amendments page (still lists eighteen enacted Acts and Bills 19–25; text as at 3 December 2026, rechecked 22 December 2026):
  https://www.justice.gov.za/constitution/amendments.html
- Parliament Bills Before Parliament, 11 December 2026:
  https://www.parliament.gov.za/storage/app/media/Docs/bbp/01ls62wghjbl5osvllwndzs4nugnmnyl3l.pdf
- Parliament Order Paper 66–2026, 10 December 2026:
  https://www.parliament.gov.za/storage/app/media/Docs/order_pap/01pv5mf2gtehzitettwje3h6evgaxeruox.pdf
- Constitution Twenty-Fifth Amendment Bill B37-2026:
  https://www.justice.gov.za/legislation/bills/2026-B37-Constitution_25th_AB-PrivateMembersBill.pdf

## Amendment inventory

The Department of Justice amendments page, marked "Text as at 3 December
2026" and rechecked on 22 December 2026, still lists eighteen enacted
Amendment Acts and separately lists the Nineteenth through Twenty-Fifth
Amendment proposals as Bills/draft Bills. The Twenty-Fifth Amendment Bill
(B37-2026), introduced 2 December 2026, proposes repeal of section 235; the
Justice page lists it as a Bill and Parliament's 10 December Order Paper lists
it as referred to the Joint Tagging Mechanism. B13-2026 remains listed as a
Bill by Justice; Parliament's tracker stage display and its 11 December Bills
Before Parliament list are not consistent about its latest stage. No Gazette
enactment/commencement instrument for either B13-2026 or B37-2026 was
identified. Each remains a Bill and it is not an enacted amendment; neither proposal is treated as operative law. The enacted
amendment inventory and pending proposals are tracked in
`AMENDMENT_REGISTER.md`; individual textual effects and commencement dates
still require chronological model replay and textual reconciliation.


## Additional section-heading defects in the supplied Markdown

The section-level index in `PROVISION_COVERAGE.md` identifies three further
numbering defects and three headings with omitted section numbers:

- The Speaker and Deputy Speaker provision is section 52, but its heading in
  `en/04.md` is labelled 53. Section 53 (Decisions) is also present.
- The Broadcasting Authority provision is section 192, but its heading in
  `en/09.md` is labelled 193. Section 193 (Appointments) is also present.
- Section 95 (Oath or affirmation), section 146 (Conflicts between national
  and provincial legislation) and section 226 (Provincial Revenue Funds)
  have headings without their section numbers in the supplied Markdown.
- The limitation-of-rights heading defect described above is a second
  occurrence of the number 26; the actual section 26 (Housing) is present.

The Lean model and coverage index use the constitutional section numbers.
The original Markdown files remain unchanged and their Git object IDs are
pinned in the source manifest.


## Historical source: Schedule 6 Annexure A regional allocation formula

The supplied 1996 text of Schedule 6 Annexure A, item 4, changes the lead-in to
item 5 of Schedule 2 to the previous Constitution; it does not replace the
regional allocation paragraphs themselves. Those paragraphs therefore require
the 1993 Constitution, Act 200 of 1993, Schedule 2, item 5(a)–(g).

The Department of Justice's official consolidated copy of the 1993 Constitution
contains that Schedule 2 text on PDF pages 124–125:

- https://www.justice.gov.za/legislation/constitution/history/interim/interim.pdf#page=124

The preserved regional method is:

1. Determine the regional quota as the regional vote total divided by the
   reserved regional seats plus one, then add one after disregarding fractions.
2. Determine each party's base seats by dividing its regional votes by that
   quota.
3. Allocate unfilled seats in sequence of the highest remaining party surpluses.
4. Aggregate the base and surplus awards into provisional regional and national
   allocations; item 5(g) makes them final unless item 7 requires recalculation.
5. Item 7 recalculates regional allocations after a party forfeits seats for
   insufficient candidate lists. Its amended regional quota also adds one
   after the integer division. The national recalculation in item 7(3) follows
   the same quotient-plus-one pattern.

The 1993 Schedule 2 item 2 regional seat table is not hard-coded into the
current Annexure A model: Annexure A item 2 replaced that fixed proposed
determination with Commission-determined regional seat numbers for the next
election, based on scientifically based voter data and representations. The
Lean model therefore treats the number of reserved seats as an input rather
than reusing superseded historical counts.


### Chapter 9 source-heading correction

The pinned English Chapter 9 file labels the Broadcasting Authority heading as section 193, duplicating the following Appointments heading. The provision is constitutionally section 192. The generated source index assigns the Broadcasting Authority text to section 192 and preserves the source's `193` label as an explicit misnumbering note; the single operative sentence remains unnumbered source text and is not fabricated into a subsection. Section 193 remains Appointments. This source correction does not itself establish current-law amendment currency.


### Chapter 13 section 226 heading omission (not a source gap)

The pinned English Chapter 13 source contains the full section 226 operative text at `en/13.md` lines 167–174, under the unnumbered heading "Provincial Revenue Funds". The section number is omitted from the heading; the text itself is present. The source also contains the section 226 amendment and commencement notes at lines 176 and 179. The coverage index maps the heading by its unique title to constitutional section 226, and `CHAPTER13_CLAUSE_AUDIT.tsv` contains eight operative clause rows for section 226. Two associated amendment/commencement metadata spans are tracked separately. No section 226 text is reconstructed from `Finance.lean` or another derivative model.

An earlier statement in this file that section 226's heading and body were absent was incorrect and is superseded by this source-line audit. Section 226 is a heading-number omission, not a missing-provision gap. This correction does not establish current-law currency.



### Primary-source verification of heading anomalies (22 December 2026)

The six heading defects above have now been checked against the Department of Justice's official chapter pages. The constitutional section numbers are confirmed as follows:

- Section 36 — Limitation of rights: https://www.justice.gov.za/legislation/constitution/chp02.html
- Section 52 — Speaker and Deputy Speaker: https://www.justice.gov.za/legislation/constitution/chp04.html
- Section 95 — Oath or affirmation: https://www.justice.gov.za/legislation/constitution/chp05.html
- Section 146 — Conflicts between national and provincial legislation: https://www.justice.gov.za/legislation/constitution/chp06.html
- Section 192 — Independent Authority to Regulate Broadcasting: https://www.justice.gov.za/legislation/constitution/chp09.html
- Section 226 — Provincial Revenue Funds: https://www.justice.gov.za/legislation/constitution/chp13.html

The supplied Markdown headings remain unchanged. The coverage index and formalisation use the constitutionally correct section numbers. Any later transcription correction must follow the controlled source-baseline refresh procedure in `scripts/update-source-baseline.sh`, including its explicit `--reviewed` acknowledgement and regenerated source manifest; no source file or pinned Git object has been silently rewritten.


### Section 169(2) Seventeenth Amendment transcription discrepancy (26 December 2026)

The pinned English consolidated source at en/08.md is intentionally preserved, including its wording "one or two more seats in a Division" and "a seat with a Division". The enacted Constitution Seventeenth Amendment Act, 2012 (Act 72 of 2013), s 5, GG 36128, 1 February 2013, states "one or more seats in a Division" and "a seat within a Division" in the substituted s 169(2). The official consolidated DOJ Chapter 8 HTML/PDF repeats the differing transcription. The model follows the enacted amendment instrument for the substituted provision; it does not silently rewrite the pinned source file. This remains a source-transcription discrepancy in the provenance record, not a doctrinal resolution. See SEVENTEENTH_AMENDMENT_EXACT_TEXT_RECONCILIATION.md and the official Act PDF: https://www.justice.gov.za/legislation/acts/const17th_2013gg36128no72.pdf.
