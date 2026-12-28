# Constitutional Amendment Register

## Controlling scope

This register covers only the eighteen enacted constitutional Amendment Acts and the provisions by which they alter the Constitution. It does not audit ordinary Acts, separate commencement proclamations, notices, errata, regulations, judicial decisions, commentary or administrative practice. A reference printed in an Amendment Act or in the Constitution is recorded only as text; the referenced material is not examined.

The source manifest contains one source per Amendment Act: the Act's own Gazette PDF. Separate commencement instruments are deliberately excluded. Where an Amendment Act's own text expressly supplies a commencement date, that textual rule may be recorded. Where the Act delegates commencement to a separate instrument, or supplies no date in its own text, commencement remains unresolved in this project. No default rule or external instrument is used to fill the gap.

## Enacted constitutional Amendment Acts

| # | Constitutional Amendment Act | Act identifier | Gazette publication | Text effects |
|---:|---|---|---|---:|
| 1 | Constitution First Amendment Act | 35 of 1997 | 1997-08-29 | 3 |
| 2 | Constitution Second Amendment Act | 65 of 1998 | 1998-10-07 | 7 |
| 3 | Constitution Third Amendment Act | 87 of 1998 | 1998-10-30 | 3 |
| 4 | Constitution Fourth Amendment Act | 3 of 1999 | 1999-03-19 | 2 |
| 5 | Constitution Fifth Amendment Act | 2 of 1999 | 1999-03-19 | 2 |
| 6 | Constitution Sixth Amendment Act | 34 of 2001 | 2001-11-21 | 20 |
| 7 | Constitution Seventh Amendment Act | 61 of 2001 | 2001-12-14 | 10 |
| 8 | Constitution Eighth Amendment Act | 18 of 2002 | 2002-06-20 | 7 |
| 9 | Constitution Ninth Amendment Act | 21 of 2002 | 2002-06-20 | 3 |
| 10 | Constitution Tenth Amendment Act | 2 of 2003 | 2003-03-19 | 6 |
| 11 | Constitution Eleventh Amendment Act | 3 of 2003 | 2003-04-11 | 4 |
| 12 | Constitution Twelfth Amendment Act | Not stated in title block of 2005 | 2005-12-23 | 5 |
| 13 | Constitution Thirteenth Amendment Act | 23 of 2007 | 2007-12-14 | 2 |
| 14 | Constitution Fourteenth Amendment Act | Not stated in title block of 2008 | 2009-01-09 | 7 |
| 15 | Constitution Fifteenth Amendment Act | Not stated in title block of 2008 | 2009-01-09 | 5 |
| 16 | Constitution Sixteenth Amendment Act | Not stated in title block of 2009 | 2009-03-26 | 2 |
| 17 | Constitution Seventeenth Amendment Act | Not stated in title block of 2012 | 2013-02-01 | 11 |
| 18 | Constitution Eighteenth Amendment Act | 3 of 2023 | 2023-07-27 | 2 |

## Amendment-text replay

The amendment replay (AMENDMENT_REPLAY.tsv) contains 101 source-to-Lean effect records. Each record identifies the constitutional provision altered, the type of textual change, the operative amendment text, its relationship to later constitutional amendments, and its Lean declaration anchors.

The replay is ordered by the enacted amendment sequence. It is not a claim that every amendment became operative on its Gazette publication date. The effective_date field remains unresolved wherever the Amendment Act text alone does not establish the date.

## Formalisation meaning

- **Text-modelled:** the amendment's change to the Constitution is represented and linked to Lean declarations.
- **Commencement unresolved:** the date on which that textual change took effect is not determined from the Amendment Act text alone.
- **Historical text:** an earlier constitutional wording is retained as an amendment state when a later constitutional Amendment Act changes or repeals it.
- **Bounded dependency:** a constitutional reference to national legislation, a notice, map or other external material is represented only as the reference appearing in the constitutional text.

A successful Lean build establishes the checked formal propositions relative to the model's definitions and premises. It does not establish commencement, factual implementation, legal advice or the contents of any external material.
