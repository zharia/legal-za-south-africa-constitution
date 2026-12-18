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

The Amendment Act was assented to on 19 July 2023, but its commencement was
deferred to a date fixed by presidential proclamation. Proclamation Notice 321 of 2026 was published in Government Gazette
54901 on 26 June 2026 and states that the Act comes into operation immediately.
However, Erratum Notice 324 (Gazette 54933, 2 July 2026) states that the
proclamation was signed on 26 March 2026, and the Department of Justice Acts
index records 26 March 2026 as the commencement date. The date of publication,
the date stated in the erratum and the date in the Acts index are therefore
not consistently presented in the official record. The amended wording is
identified, but the precise commencement-date discrepancy remains flagged
for legal verification rather than silently resolved.

### Formalisation treatment

- Preserve en/01.md unchanged as the supplied source corpus.
- Model the amended twelve-language list in Lean as the current legal rule.
- Keep the historical source wording and current amended rule distinguishable.
- Do not silently rewrite the corpus or attribute the amended wording to the
  old source file.
- Continue the amendment audit across every chapter and schedule.

## Primary sources

1. Constitution Eighteenth Amendment Act 3 of 2023, Government Gazette 49041,
   27 July 2023:
   https://www.justice.gov.za/constitution/docs/2023-003-Constitution18thAmendment-gg49041-GoN3730-27Jul2023.pdf
2. Proclamation Notice 321 of 2026, Government Gazette 54901, 26 June 2026:
   https://www.gov.za/sites/default/files/gcis_document/202607/54901gon321.pdf
3. South African Government notice page:
   https://www.gov.za/documents/notices/constitution-eighteenth-amendment-act-commencement-act-26-jun-2026

## Outstanding baseline work

- [ ] Pin the exact Git commit and blob hashes for every English source file.
- [ ] Compare all sections against the consolidated Constitution as amended.
- [ ] Check all amendment Acts and commencement proclamations, including
  amendments that have been enacted but not commenced.
- [ ] Record each discrepancy with source section, amending instrument,
  commencement date and formalisation treatment.
- [ ] Obtain legal review of the consolidated baseline before describing the
  model as a formalisation of current South African constitutional law.

## Confirmed discrepancy: Chapter 2 limitation heading

The supplied `en/02.md` labels the limitation-of-rights provision as section
26. The text is section 36(1)–(2): section 26 concerns housing, and the same
Chapter 2 file already refers to section 36 in sections 7(3) and 8(3)(b).
The Lean model uses the constitutional section number 36 and preserves the
source corpus unchanged. This is a source-corpus numbering error, not a
substantive amendment.


## Additional discrepancy: official 2026 consolidated publication

The Department of Justice's 2026 thirtieth-anniversary consolidated PDF
continues to list only the First through Seventeenth Amendment Acts and
reproduces the former eleven-language section 6(1) and former separate
"sign language" wording in section 6(5). It therefore does not incorporate
the Eighteenth Amendment, notwithstanding the separately published
commencement notice and erratum. This is a material source-version conflict:
the PDF must not be treated as the current consolidated text for section 6.

- 2026 commemorative consolidated PDF:
  https://justice.gov.za/constitution/docs/30y-2026/SAConstitution-30yearsAnniversary-Eng-2026.pdf
- Proclamation Notice 321, Gazette 54901, 26 June 2026:
  https://www.gov.za/documents/notices/constitution-eighteenth-amendment-act-commencement-act-26-jun-2026
- Erratum Notice 324, Gazette 54933, 2 July 2026:
  https://www.justice.gov.za/legislation/notices/notice_list.html
- Department of Justice Acts index (lists the Eighteenth Amendment as commencing 26 March 2026):
  https://www.justice.gov.za/legislation/acts/acts_full.html

## Amendment inventory

The Department of Justice amendment index lists the First through Eighteenth
Amendment Acts. The Nineteenth Amendment appears as a Bill, not an enacted
Amendment Act, in the Justice constitutional amendments page. The enacted
amendment inventory is tracked in `AMENDMENT_REGISTER.md`; individual
commencement dates and textual effects still require instrument-level review.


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
