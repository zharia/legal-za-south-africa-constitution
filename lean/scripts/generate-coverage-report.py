#!/usr/bin/env python3
"""Generate a candid summary of clause-index and review status."""

from __future__ import annotations

import argparse
import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
COVERAGE = ROOT / "CLAUSE_COVERAGE.tsv"
UNNUMBERED_REGISTER = ROOT / "UNNUMBERED_TEXT_REGISTER.tsv"
REVIEWS = ROOT / "CLAUSE_REVIEW_LOG.tsv"
CHAPTER14_REVIEWS = ROOT / "CHAPTER14_REVIEW_LOG.tsv"
CHAPTER1_AUDIT = ROOT / "CHAPTER1_CLAUSE_AUDIT.tsv"
CHAPTER2_AUDIT = ROOT / "CHAPTER2_CLAUSE_AUDIT.tsv"
CHAPTER3_AUDIT = ROOT / "CHAPTER3_CLAUSE_AUDIT.tsv"
CHAPTER4_AUDIT = ROOT / "CHAPTER4_CLAUSE_AUDIT.tsv"
CHAPTER5_AUDIT = ROOT / "CHAPTER5_CLAUSE_AUDIT.tsv"
CHAPTER6_AUDIT = ROOT / "CHAPTER6_CLAUSE_AUDIT.tsv"
CHAPTER7_AUDIT = ROOT / "CHAPTER7_CLAUSE_AUDIT.tsv"
CHAPTER8_AUDIT = ROOT / "CHAPTER8_CLAUSE_AUDIT.tsv"
CHAPTER9_AUDIT = ROOT / "CHAPTER9_CLAUSE_AUDIT.tsv"
CHAPTER10_AUDIT = ROOT / "CHAPTER10_CLAUSE_AUDIT.tsv"
CHAPTER11_AUDIT = ROOT / "CHAPTER11_CLAUSE_AUDIT.tsv"
CHAPTER13_AUDIT = ROOT / "CHAPTER13_CLAUSE_AUDIT.tsv"
CHAPTER12_AUDIT = ROOT / "CHAPTER12_CLAUSE_AUDIT.tsv"
CHAPTER14_AUDIT = ROOT / "CHAPTER14_CLAUSE_AUDIT.tsv"
OUTPUT = ROOT / "COVERAGE_REPORT.md"


def read_tsv(path: Path) -> list[dict[str, str]]:
    lines = [line for line in path.read_text(encoding="utf-8").splitlines()
             if line and not line.startswith("#")]
    return list(csv.DictReader(lines, delimiter="\t"))


# CI compares this generated artifact byte-for-byte with the checked-in report.
def render() -> str:
    rows = read_tsv(COVERAGE)
    sections = [r for r in rows if r["record_type"] == "section"]
    clauses = [r for r in rows if r["record_type"] == "clause"]
    unnumbered_classes = Counter(
        r["semantic_assessment"] for r in clauses if r["clause_path"] == "text"
    )
    unnumbered_rows = read_tsv(UNNUMBERED_REGISTER)
    reviews = read_tsv(REVIEWS)
    chapter14_reviews = read_tsv(CHAPTER14_REVIEWS)
    chapter1_audit = read_tsv(CHAPTER1_AUDIT)
    chapter2_audit = read_tsv(CHAPTER2_AUDIT)
    chapter3_audit = read_tsv(CHAPTER3_AUDIT)
    chapter4_all_audit = read_tsv(CHAPTER4_AUDIT)
    chapter4_unnumbered_spans = {
        ("67", "en/04.md", "295", "295"),
        ("81", "en/04.md", "513", "513"),
        ("82", "en/04.md", "517", "517"),
    }
    chapter4_unnumbered = [
        r for r in chapter4_all_audit
        if (r["section"], r["source_file"], r["source_line_start"], r["source_line_end"])
        in chapter4_unnumbered_spans
    ]
    observed_unnumbered_spans = {
        (r["section"], r["source_file"], r["source_line_start"], r["source_line_end"])
        for r in chapter4_unnumbered
    }
    if observed_unnumbered_spans != chapter4_unnumbered_spans or len(chapter4_unnumbered) != 3:
        raise SystemExit(
            "Sections 67, 81 and 82 unnumbered operative provisions must remain "
            "in the Chapter 4 audit exactly once each"
        )
    chapter4_audit = [
        r for r in chapter4_all_audit if r not in chapter4_unnumbered
    ]
    chapter5_audit = read_tsv(CHAPTER5_AUDIT)
    chapter6_audit = read_tsv(CHAPTER6_AUDIT)
    chapter7_audit = read_tsv(CHAPTER7_AUDIT)
    chapter8_audit = read_tsv(CHAPTER8_AUDIT)
    chapter9_audit = read_tsv(CHAPTER9_AUDIT)
    chapter10_audit = read_tsv(CHAPTER10_AUDIT)
    chapter11_audit = read_tsv(CHAPTER11_AUDIT)
    chapter13_audit = read_tsv(CHAPTER13_AUDIT)
    chapter12_audit = read_tsv(CHAPTER12_AUDIT)
    chapter14_audit = read_tsv(CHAPTER14_AUDIT)
    chapter_audits = [
        ("Chapter 1", chapter1_audit), ("Chapter 2", chapter2_audit),
        ("Chapter 3", chapter3_audit), ("Chapter 4", chapter4_audit),
        ("Chapter 5", chapter5_audit), ("Chapter 6", chapter6_audit),
        ("Chapter 7", chapter7_audit), ("Chapter 8", chapter8_audit),
        ("Chapter 9", chapter9_audit), ("Chapter 10", chapter10_audit),
        ("Chapter 11", chapter11_audit), ("Chapter 12", chapter12_audit),
        ("Chapter 13", chapter13_audit), ("Chapter 14", chapter14_audit),
    ]
    numbered_classes = Counter(
        row["coverage_class"] for _, audit in chapter_audits for row in audit
    )
    partial_by_chapter = ", ".join(
        f"{classes['PARTIAL']} {name}" for name, audit in chapter_audits
        if (classes := Counter(row["coverage_class"] for row in audit))["PARTIAL"]
    )
    modelled_by_chapter = ", ".join(
        f"{classes['MODELLED']} {name}" for name, audit in chapter_audits
        if (classes := Counter(row["coverage_class"] for row in audit))["MODELLED"]
    )
    chapters5to13_partial = sum(
        Counter(row["coverage_class"] for row in audit)["PARTIAL"]
        for _, audit in chapter_audits[4:13]
    )
    if len(chapter1_audit) != 24:
        raise SystemExit(f"Expected 24 Chapter 1 clause audit rows, found {len(chapter1_audit)}")
    chapter1_classes = Counter(r["coverage_class"] for r in chapter1_audit)
    if chapter1_classes != Counter({"MODELLED": 16, "PARTIAL": 8}):
        raise SystemExit(f"Unexpected Chapter 1 clause audit classification: {chapter1_classes}")
    if len(chapter2_audit) != 239:
        raise SystemExit(f"Expected 239 Chapter 2 clause audit rows, found {len(chapter2_audit)}")
    chapter2_classes = Counter(r["coverage_class"] for r in chapter2_audit)
    if chapter2_classes != Counter({"MODELLED": 226, "PARTIAL": 13}):
        raise SystemExit(f"Unexpected Chapter 2 clause audit classification: {chapter2_classes}")
    if len(chapter3_audit) != 22:
        raise SystemExit(f"Expected 22 Chapter 3 clause audit rows, found {len(chapter3_audit)}")
    chapter3_classes = Counter(r["coverage_class"] for r in chapter3_audit)
    if chapter3_classes != Counter({"MODELLED": 22}):
        raise SystemExit(f"Unexpected Chapter 3 clause audit classification: {chapter3_classes}")
    if len(chapter4_audit) != 320:
        raise SystemExit(f"Expected 320 Chapter 4 clause audit rows, found {len(chapter4_audit)}")
    chapter4_classes = Counter(r["coverage_class"] for r in chapter4_audit)
    if chapter4_classes != Counter({"MODELLED": 294, "PARTIAL": 26}):
        raise SystemExit(f"Unexpected Chapter 4 clause audit classification: {chapter4_classes}")
    if len(chapter5_audit) != 97:
        raise SystemExit(f"Expected 97 Chapter 5 clause audit rows, found {len(chapter5_audit)}")
    chapter5_classes = Counter(r["coverage_class"] for r in chapter5_audit)
    if chapter5_classes != Counter({"MODELLED": 97, "PARTIAL": 0}):
        raise SystemExit(f"Unexpected Chapter 5 clause audit classification: {chapter5_classes}")
    if len(chapter6_audit) != 288:
        raise SystemExit(f"Expected 288 Chapter 6 clause audit rows, found {len(chapter6_audit)}")
    chapter6_classes = Counter(r["coverage_class"] for r in chapter6_audit)
    if chapter6_classes != Counter({"MODELLED": 288, "PARTIAL": 0}):
        raise SystemExit(f"Unexpected Chapter 6 clause audit classification: {chapter6_classes}")
    if len(chapter7_audit) != 103:
        raise SystemExit(f"Expected 103 Chapter 7 clause audit rows, found {len(chapter7_audit)}")
    chapter7_classes = Counter(r["coverage_class"] for r in chapter7_audit)
    if chapter7_classes != Counter({"MODELLED": 103, "PARTIAL": 0}):
        raise SystemExit(f"Unexpected Chapter 7 clause audit classification: {chapter7_classes}")
    if len(chapter8_audit) != 124:
        raise SystemExit(f"Expected 124 Chapter 8 clause audit rows, found {len(chapter8_audit)}")
    chapter8_classes = Counter(r["coverage_class"] for r in chapter8_audit)
    if chapter8_classes != Counter({"MODELLED": 32, "PARTIAL": 92}):
        raise SystemExit(f"Unexpected Chapter 8 clause audit classification: {chapter8_classes}")
    if len(chapter9_audit) != 84:
        raise SystemExit(f"Expected 84 Chapter 9 clause audit rows, found {len(chapter9_audit)}")
    chapter9_classes = Counter(r["coverage_class"] for r in chapter9_audit)
    if chapter9_classes != Counter({"PARTIAL": 84}):
        raise SystemExit(f"Unexpected Chapter 9 clause audit classification: {chapter9_classes}")
    if len(chapter10_audit) != 63:
        raise SystemExit(f"Expected 63 Chapter 10 clause audit rows, found {len(chapter10_audit)}")
    chapter10_classes = Counter(r["coverage_class"] for r in chapter10_audit)
    if chapter10_classes != Counter({"PARTIAL": 63}):
        raise SystemExit(f"Unexpected Chapter 10 clause audit classification: {chapter10_classes}")
    if len(chapter11_audit) != 72:
        raise SystemExit(f"Expected 72 Chapter 11 clause audit rows, found {len(chapter11_audit)}")
    chapter11_classes = Counter(r["coverage_class"] for r in chapter11_audit)
    if chapter11_classes != Counter({"PARTIAL": 72}):
        raise SystemExit(f"Unexpected Chapter 11 clause audit classification: {chapter11_classes}")
    if len(chapter13_audit) != 112:
        raise SystemExit(f"Expected 112 Chapter 13 clause audit rows, found {len(chapter13_audit)}")
    chapter13_classes = Counter(r["coverage_class"] for r in chapter13_audit)
    if chapter13_classes != Counter({"MODELLED": 112, "PARTIAL": 0}):
        raise SystemExit(f"Unexpected Chapter 13 clause audit classification: {chapter13_classes}")
    if len(chapter12_audit) != 7:
        raise SystemExit(f"Expected seven Chapter 12 clause audit rows, found {len(chapter12_audit)}")
    chapter12_classes = Counter(r["coverage_class"] for r in chapter12_audit)
    if chapter12_classes != Counter({"MODELLED": 7}):
        raise SystemExit(f"Unexpected Chapter 12 clause audit classification: {chapter12_classes}")
    if len(chapter14_audit) != 24:
        raise SystemExit(f"Expected 24 Chapter 14 clause audit rows, found {len(chapter14_audit)}")
    chapter14_classes = Counter(r["coverage_class"] for r in chapter14_audit)
    if chapter14_classes != Counter({"MODELLED": 24, "PARTIAL": 0, "UNMODELLED": 0}):
        raise SystemExit(f"Unexpected Chapter 14 clause audit classification: {chapter14_classes}")
    if {int(r["section"]) for r in chapter14_reviews} != set(range(231, 244)):
        raise SystemExit("Expected targeted Chapter 14 review entries for sections 231–243")
    if any(r["legal_currency_status"] != "HISTORICAL_SOURCE_ONLY" for r in chapter14_reviews):
        raise SystemExit("Chapter 14 review log must remain historical-source-only")
    all_reviews = reviews + chapter14_reviews

    if len(sections) != 243:
        raise SystemExit(f"Expected 243 section records, found {len(sections)}")
    if len(clauses) != 1700:
        raise SystemExit(f"Expected 1,700 clause/text records, found {len(clauses)}")
    if len({r["section"] for r in sections}) != 243:
        raise SystemExit("Section index contains duplicate or missing section numbers")
    if any(r["semantic_assessment"] != "UNASSESSED" for r in sections):
        raise SystemExit("Section heading records must remain UNASSESSED")
    if Counter(r["semantic_assessment"] for r in clauses) != Counter({"MODELLED": 1262, "PARTIAL": 358, "UNASSESSED": 80}):
        raise SystemExit("Clause assessment counts differ from the Chapter 14 audit baseline")

    by_source = Counter(r["source_file"] for r in clauses)
    reviewed_sections = sorted({r["section"] for r in all_reviews}, key=int)
    mapping = Counter(r["source_mapping_status"] for r in clauses)
    statuses = Counter(r["semantic_assessment"] for r in clauses)
    # This table describes the supplementary register itself, not only the
    # standalone text rows in CLAUSE_COVERAGE.tsv. Three registered markers
    # overlap numbered clause-audit spans and therefore do not create extra
    # clause/text rows, but they remain distinct source-register records.
    unnumbered_statuses = Counter(r["review_status"] for r in unnumbered_rows)
    expected_unnumbered_statuses = Counter({
        "SOURCE_METADATA_CLASSIFIED": 78,
        "MODEL_SCOPE_RECONCILED": 44,
        "SOURCE_STRUCTURE_LINKED": 1,
        "HISTORICAL_SUPERSEDED": 1,
    })
    if unnumbered_statuses != expected_unnumbered_statuses:
        raise SystemExit(f"Unexpected unnumbered-source classification: {unnumbered_statuses}")

    lines = [
        "# Clause coverage and review status",
        "",
        "Generated from CLAUSE_COVERAGE.tsv, the section review logs, and the Chapter 1, Chapter 2, Chapter 3, Chapter 4, Chapter 5, Chapter 6, Chapter 7, Chapter 8, Chapter 9, Chapter 10, Chapter 11, Chapter 12, Chapter 13 and Chapter 14 numbered-clause audits.",
        "This report distinguishes source indexing from semantic legal review.",
        "",
        "## Indexed source corpus",
        "",
        "| Measure | Count |",
        "|---|---:|",
        f"| Constitutional section headings | {len(sections):,} |",
        f"| Numbered clause and unnumbered text records | {len(clauses):,} |",
        f"| Bill of Rights targeted review entries | {len(reviews):,} |",
        f"| Chapter 14 targeted review entries | {len(chapter14_reviews):,} |",
        f"| Total targeted section-level model review entries | {len(all_reviews):,} |",
        f"| Sections with at least one targeted review entry | {len(reviewed_sections):,} |",
        "",
        "## Clause records by source chapter",
        "",
        "| Source | Clause/text records |",
        "|---|---:|",
    ]
    for source in sorted(by_source):
        lines.append(f"| {source} | {by_source[source]:,} |")

    lines += [
        "",
        "## Semantic assessment status",
        "",
        "| Status | Clause/text records |",
        "|---|---:|",
    ]
    for status, count in sorted(statuses.items()):
        lines.append(f"| {status} | {count:,} |")

    lines += [
        "",
        "## Source mapping status",
        "",
        "| Status | Clause/text records |",
        "|---|---:|",
    ]
    for status, count in sorted(mapping.items()):
        lines.append(f"| {status} | {count:,} |")

    lines += [
        "",
        "## Unnumbered-source classification",
        "",
        "| Classification | Records |",
        "|---|---:|",
    ]
    for status, count in sorted(unnumbered_statuses.items()):
        lines.append(f"| {status} | {count:,} |")
    lines += [
        "",
        "All 124 unnumbered source spans are individually classified: 78 amendment/commencement provenance notes, 44 model-scope-reconciled operative spans, one structural table caption and one deleted historical placeholder. Three of the 44 model-scope records overlap numbered clause-audit spans and retain their audit status there; the remaining 41 standalone unnumbered-source records comprise 40 MODELLED and one PARTIAL. The 80 UNASSESSED records are metadata, structure or superseded-source records rather than unmodelled operative rules.",
    ]

    lines += [
        "",
        "## Chapter 1 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter1_classes['MODELLED']} |",
        f"| Partially modelled | {chapter1_classes['PARTIAL']} |",
        "",
        "The five section 1 records, all five section 3 records and section 6(1) are MODELLED at source-bounded textual scope. Section 3 proves one common South African citizenship for every person classified as a citizen; equal entitlement and equal subjection for every citizen pair as distinct limbs; and the national-legislation duty to provide for acquisition, loss and restoration, with an independent omission countermodel for each subject. Statutory grounds, dual-nationality consequences, the substantive catalogue of citizenship rights/duties and individual status evidence remain external. Section 6(1) separately preserves the eleven-language historical list and the twelve-language Eighteenth Amendment replacement, proving ordered preservation and the one-entry addition of South African Sign Language. The amendment's legal commencement date remains unresolved; the model does not select the signature date, Gazette publication date or index entry as legally controlling. Section 6(2) now models all four independent requirements—practical measures, positive measures, elevation of status and advancement of use—universally over the indigenous-language domain, with a separate omission countermodel for each. Section 6(3) now preserves its two-branch structure: each national/provincial government must consider all five listed factors and use at least two distinct official languages; every municipality must consider both resident language usage and preferences. The five considerations and both municipal limbs are separately projected, with municipal omission countermodels. Section 6(4) separately requires both legislative and other measures for every national/provincial-government and official-language pair; it preserves the subsection (2) duty and requires parity of esteem and equitable treatment for every official language. Independent countermodels reject omission of legislative measures, other measures, parity and equitable treatment. The other eight section 6 records remain PARTIAL pending further clause-specific work.",
        "",
        "## Chapter 2 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter2_classes['MODELLED']} |",
        f"| Partially modelled | {chapter2_classes['PARTIAL']} |",
        "",
        "Two hundred and twenty-six Chapter 2 records are MODELLED at source-bounded textual scope: sections 7(1)–(3), with section 7(2) represented as a total 108-pair conditional duty framework; section 8(1)–(4), including the section 8(3) court-application trigger and its distinct mandatory/permissive responses; all five section 9 subsections; all ten section 12 source records; all five section 14 privacy records; all ten section 15 religious-freedom records; all nine section 16 source records; all eight section 19 political-rights records; and all four section 21 movement/passport records; section 23 separately formalises universal fair-labour-practice entitlement, each worker/employer/organisation right, collective-bargaining entitlement and the conditional statutory options for bargaining regulation and union-security recognition; section 24 separately models both universal environmental rights, both reasonable-measure forms, all three measure aims, and the justifiable development qualification. Section 35(3) now has a parent-level universal theorem requiring every accused person to have all 17 enumerated fair-trial rights. Section 36(1) formalises the five expressly listed proportionality considerations and requires every factor assessed as relevant—including additional relevant factors—to be considered, without turning irrelevant factors into automatic hurdles. The parent assessment separately requires a law of general application, an open and democratic society based on dignity, equality and freedom, reasonableness and justifiability, and a complete relevance assessment. Section 36(2) preserves the two alternative authorisation routes and prohibits an actual limitation lacking either route; actual limitation, evidential weighting and proportionality remain case-specific legal inputs. Section 35(1) now has a parent-level theorem requiring every arrested person to receive all six distinct arrested-stage rights in paragraphs (a)–(f), preserving their separation from detained-person rights. Section 35(4) universally requires information required by section 35 to be communicated in a language each recipient understands, with a boundary excluding unrelated information. Section 35(5) requires exclusion where evidence was obtained in violation of a Bill of Rights right and either statutory consequence is established; the two grounds are independently modelled, and the absence of the trigger is not treated as proof of admissibility. Section 35(1)(d) now has positive boundary witnesses for the ordinary 48-hour limit and the exceptional first-ordinary-court-day endpoint, while promptness remains an explicit predicate. Section 35(2) now has a parent-level theorem projecting all six detained-person guarantees to every detained person, including sentenced prisoners. Section 35(4) has a scope-boundary witness limiting its language duty to information required under section 35. Section 35(1)(a)–(c) separately models the arrested person's right to remain silent, prompt notice of that right and its consequences, and the prohibition on compelled confessions or admissions that may be used in evidence; the notice content elements have separate omission countermodels, promptness has its own countermodel, and the usable-statement prohibition retains a non-usable-statement boundary witness. Section 35(1)(e) separately requires that at each arrested person's first court appearance at least one of three outcomes occurs: charge, information about the reason for continued detention, or release. An all-absent countermodel rejects omission of every outcome, while a no-appearance boundary witness preserves the duty's trigger. Section 35(1)(f) separately requires release whenever the interests of justice permit it and requires every imposed release condition to be reasonable; independent countermodels reject denial of required release and unreasonable conditions. Section 35(2)(a) expressly includes sentenced prisoners within the class entitled to be informed of the reason for detention, and requires that notice promptly; a countermodel rejects delayed notice to a sentenced prisoner. Section 35(2)(b) separately requires every detained person, including every sentenced prisoner, to be able to choose and consult a legal practitioner and to be informed promptly of that right; independent countermodels reject denial of choice, denial of consultation and late information. Section 35(2)(c) conditionally requires State-funded practitioner assignment, at State expense, and prompt notice where substantial injustice would otherwise result; separate countermodels reject omission of assignment, State expense and prompt notice, while a boundary witness preserves the trigger. Section 35(2)(d) requires every detained person to be able personally to challenge detention lawfulness before a court, and requires release when detention is unlawful; separate countermodels reject denial of personal court access and continued unlawful detention. Section 35(2)(e) requires dignified detention conditions for every detainee, including sentenced prisoners, with exercise and the specified State-funded minimums of accommodation, nutrition, reading material and medical treatment; the model separately projects each minimum and rejects their omission. Section 35(2)(f) requires communication and visits for each of four distinct existing protected relationships—spouse/partner, next of kin, chosen religious counsellor and chosen medical practitioner; countermodels reject denial of communication or visits, while a boundary witness does not invent a visitor relationship. Section 35(3)(a) requires every accused person to receive notice of the charge with sufficient detail to answer it; separate countermodels reject missing notice and insufficient detail. Section 35(3)(b) requires both adequate time and adequate facilities to prepare a defence; separate countermodels reject insufficiency of either limb. Section 35(3)(c) requires every accused person's trial to be public and before an ordinary court; separate countermodels reject a non-public trial and a non-ordinary court. Section 35(3)(d) requires the trial to begin and conclude without unreasonable delay, with separate countermodels for unreasonable delay at each stage. Section 35(3)(e) requires every accused person to be able to be present at trial; an exclusion countermodel rejects that omission. Section 35(3)(f) requires every accused person to be able to choose and be represented by a legal practitioner and to receive prompt notice of that right; separate countermodels reject denial of choice, representation and prompt notice, distinct from conditional State-funded assignment. Section 35(3)(g) conditionally requires State-funded legal-practitioner assignment, State expense and prompt notice where substantial injustice would otherwise result; independent countermodels test each duty and a no-trigger witness preserves the condition. Section 35(3)(h) preserves three separate guarantees for every accused person—presumption of innocence, silence and freedom from compelled testimony—with a countermodel for omission of each. Section 35(3)(i) requires the ability to adduce and challenge evidence; separate countermodels reject denial of either limb. Section 35(3)(j) prohibits compelling any accused person to give self-incriminating evidence; a countermodel rejects compulsion, while a compliant boundary witness confirms that the rule does not prohibit all voluntary testimony. Section 35(3)(k) preserves the understood-language / interpretation-if-not-practicable alternative: a countermodel rejects failure to interpret when needed, and a compliant boundary witness shows no separate interpretation duty where the trial is already in an understood, practicable language. Section 35(3)(l) prohibits retroactive conviction unless the conduct was an offence under national or international law at the time, with a compliant offence-at-time boundary witness. Section 35(3)(m) prohibits retrial after prior acquittal or conviction, with separate countermodels and a no-prior-adjudication boundary witness. Section 35(3)(n) selects the least severe punishment only when the prescribed punishment changes, with a countermodel and unchanged-punishment boundary witness. Section 35(3)(o) guarantees appeal to, or review by, a higher court; a countermodel rejects absence of both routes, while a review-only witness preserves the disjunctive alternative. Sections 37(1)(a)–(b) separately model the qualifying-threat and necessity conditions for every actual declaration and countermodels reject declarations lacking either condition. Sections 37(6) and 37(8) are also MODELLED at source-bounded textual scope: the eight safeguards are conditional on the precise detention trigger, and the international-conflict exception requires both non-citizenship and conflict causation while preserving subsections (6)–(7) safeguards otherwise. Section 38(1) integrates all five standing bases, corresponding capacity facts, competent-court access and appropriately tailored relief for the same alleged infringement or threat. Each of the five standing-basis subclauses now has its own required-capacity projection and negative countermodel, plus a positive witness showing that the basis can support an approach when its facts, alleged infringement/threat and competent-court access are established. Section 39(3) preserves additional rights only to the extent of consistency with the Bill of Rights, including mixed consistent/inconsistent portions. Section 25 separately models deprivation and expropriation conditions, just-and-equitable compensation with an open-ended relevant-circumstances domain, property/public-interest scope, alternative tenure and restitution remedies, land-reform protections, section 36-qualified departures and Parliament's subsection (9) enactment duty. Section 26 separately models universal access to adequate housing, both reasonable measure forms within available resources, progressive realisation, court-order and relevant-circumstances safeguards, and the independent prohibition on arbitrary-eviction legislation. Section 27 separately models universal access to health care (including reproductive care), sufficient food, sufficient water and social security; conditional appropriate social assistance; per-right measure duties and progressive realisation; and the universal prohibition on refusal of emergency medical treatment. Section 28 separately models all thirteen universal child-right categories, conditional work/detention/legal-representation/armed-conflict safeguards, the best-interests principle and the under-18 definition. Section 29 separately models universal basic/adult-basic and further-education rights with immediate versus progressive realisation; the person-indexed language-of-choice right and its public-institution/reasonable-practicability triggers; the State's five-part alternatives inquiry; the independent-institution right with own-expense, non-discrimination, registration and comparable-standards conditions; and subsidy non-preclusion without a positive funding duty. Section 31 separately models the community-member non-denial right with other members, the three distinct culture/religion/language activities, twelve association/other-civil-society actions (form, join and maintain each category), and subsection (2)'s exercise-only consistency condition against every Bill of Rights provision. Section 32 separately models the unconditional-purpose State-held information route, the rights-purpose-qualified third-party route, the mandatory national-legislation duty, and optional but reasonable burden-alleviation measures. Section 33 separately models action-triggered legality/reasonableness/fairness, adverse-effect-triggered written reasons, mandatory national legislation, the court or qualified independent/impartial tribunal review route, the State duty and efficient-administration requirement. Section 19(1)(b) separately represents participation in party activities and recruitment of members; subsection (2) preserves free/fair/regular election qualities; subsection (3) distinguishes adult-citizen voting, secret ballot, candidacy and conditional office-holding. Section 21 separately preserves universal movement/departure rights and citizen-only entry/remain/reside/passport rights. Sections 7(2) and 8(2) keep actual contextual engagement, evidence sufficiency and case-specific applicability as external inputs rather than unassessed constitutional text. The other 13 Chapter 2 records remain PARTIAL pending clause-specific semantics, current-law amendment provenance and binding-precedent integration.",
        "",
        "## Chapter 3 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter3_classes['MODELLED']} |",
        "",
        "Chapter 3 sections 40–41 are MODELLED at source-bounded clause scope. Section 40 preserves all three sphere relationships and both universal subsection (2) duties. Section 41 applies all eight principal duties and six cooperation mechanisms to every sphere and organ of state; section 41(2) separately requires an Act of Parliament to provide both intergovernmental structures and dispute-settlement mechanisms, with independent omission countermodels; section 41(3) separately enforces reasonable settlement effort and exhaustion of other remedies before court proceedings, with independent countermodels; section 41(4) preserves the conditional remittal power and requires return to the organs involved. The meaning and application of open-textured duties, adequacy of legislation, precedent and factual compliance remain external.",
        "",
        "## Chapter 4 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter4_classes['MODELLED']} |",
        f"| Partially modelled | {chapter4_classes['PARTIAL']} |",
        "",
        "Chapter 4 sections 42–47 and 49–53, sections 55–59 and 63, section 64(6)–(7), sections 65(1)–(2), sections 69(1)(a)–(d), and sections 70(1)(a)–(b) and 70(2)(a)–(c) are MODELLED at source-bounded clause scope. Section 42 preserves the two distinct Houses, their legislative participation, the National Assembly's election, purposes and four listed means, the NCOP's representative purpose and non-exhaustive 'mainly' qualifier, the President's permissive extraordinary-sitting power, and the exclusive Cape Town/default versus statutory alternative seat routes. Section 43 proves the one-to-one allocation of legislative authority to Parliament, provincial legislatures and Municipal Councils, including the separate section 44, 104 and 156 cross-references. Section 44 preserves the separate National Assembly and NCOP powers, Schedule 5 intervention's permissive modality, subject-matter/procedure/necessity constraints and five grounds, the two alternative Schedule 4 incidental-legislation bases, and Parliament's exercise-triggered constitutional constraints. Section 45(1) composes the joint rules committee mandate with all four required matters: legislative-process facilitation and time-limit power; joint committees with both Houses represented to consider and report on referred sections 74/75 Bills; annual constitutional review; and regulation of all four named committee bodies. Independent omission countermodels cover the parent mandate and each child duty. Section 45(2) proves exact privilege/immunity parity for Cabinet members, Assembly members and NCOP delegates, with a separate omission countermodel for each class. Section 46(1) preserves the 350–400 membership range and every electoral-system condition: elected women and men, prescription by national legislation, the national common voters roll, minimum voting age 18, and general proportional representation. Independent omission countermodels test each condition, and positive witnesses establish both permitted membership boundaries. Section 46(2) links the Act-provided membership formula to an actual composition, preserves the constitutional range and rejects a formula/application mismatch without inventing statutory inputs or calculation rules. Section 47 separately models citizenship and voting qualification; all five disqualification categories; both State-service exceptions; the cumulative criminal-disqualification test with its strict twelve-month boundary, foreign-conduct equivalence and five-year sunset; the subsection (2) candidacy exception and national-law conditions; all three subsection (3) membership-loss triggers, including the rule-qualified absence condition; and the subsection (4) national-legislation vacancy route. Each operative limb has a distinct witness or countermodel. Current statutory interpretation, factual classification, procedure and electoral-law application remain external. The unnumbered operative text in section 48 separately models the oath/affirmation duty for every Assembly member: faithfulness to the Republic and obedience to the Constitution are both required, oath and affirmation are alternatives, Schedule 2 conformity is mandatory, and the declaration must precede the first Assembly function. Countermodels reject late performance, incomplete declarations and non-Schedule-2 form; positive witnesses establish both permitted modes. Section 49 models the exact five-year Assembly term; the two separate section 49(2) triggers and their independent 90-day clocks, mandatory presidential call/date/proclamation duties and permissive proclamation timing; the two separate section 49(3) repeat-election triggers and deadlines; and Assembly competence from the exact dissolution/expiry day through the day before successor polling. Exact 90-day witnesses, four-year/91-day countermodels, omitted-duty countermodels and caretaker boundary witnesses guard these rules. Section 50 separately models the President's dissolution duty after a majority of the total Assembly membership resolves to dissolve and at least three years have elapsed; the majority denominator is total membership, not votes cast. The refined temporal model distinguishes two years from the exact three-year threshold, and the vote model distinguishes exactly half from a strict majority. The Acting President's separate duty requires both a presidential vacancy and failure to elect a new President within 30 days; its clock distinguishes day 29 from day 30 and has a no-vacancy boundary. Section 52(1) formalises mandatory election of both presiding officers from Assembly members, with separate omission and ineligible-member countermodels. Section 52(2) distinguishes the Chief Justice/designated-judge route for the Speaker election from the Speaker's role in the Deputy Speaker election. Section 52(4) models the majority-of-total-membership presence quorum for a removal resolution, including the 200/400 failure and 201/400 success boundaries, and keeps the quorum conditional on adoption of a resolution. Section 52(5) preserves the Assembly's permissive authority to elect additional presiding officers. Section 52(3) now formalises the incorporation of Schedule 3 Part A for both the Speaker and Deputy Speaker elections, with independent omission countermodels; the detailed Schedule 3 process retains its own PARTIAL audit status for unresolved iterative procedure, actual Chief Justice rules and meeting evidence. Section 53(1) keeps three distinct rules: more than half of all Assembly members present for Bill/amendment votes; at least one third for other questions; and a majority of votes cast for deciding questions, subject to constitutional exceptions. Boundary witnesses establish 51/100 for the Bill quorum, 34/100 for the one-third quorum and 51/100 votes cast for a majority; countermodels reject 50/100, 33/100 and a tie respectively. Section 53(2) requires a deciding vote by the presiding member on a tie and prohibits deliberative voting except where the question requires support of at least two-thirds of all members. A positive exact two-thirds witness, a below-threshold countermodel and a direct theorem linking an actual deliberative vote to the exception guard that rule. Section 54's unnumbered operative text models the President and any Cabinet member or Deputy Minister who is not an Assembly member as eligible to attend and speak, subject to Assembly rules and orders, while prohibiting their vote; the model preserves permissive participation and separately rejects voting. Section 55(1) preserves the Assembly's permissive powers to consider, pass, amend or reject legislation before it and to initiate or prepare legislation subject to the money-Bill exclusion. Positive witnesses establish the listed powers and non-money initiative; a countermodel rejects money-Bill initiative without inventing a definition of money Bill. Section 55(2) models mandatory accountability mechanisms for every national-sphere executive organ and oversight of national executive authority (including implementation of legislation) and every organ of state. The target domains remain open types; positive universal witnesses and omission countermodels guard the duties. Institutional classification, mechanism adequacy, intensity of oversight, enforcement and factual compliance remain external. Section 56(1) preserves four separate permissive powers: summoning any person for evidence on oath/affirmation or document production; requiring reports from any person or institution; compulsion only under national legislation or Assembly rules/orders and only to enforce a paragraph (a) summons or paragraph (b) report; and receiving petitions, representations or submissions from interested persons or institutions. Positive witnesses cover both summons alternatives, lawful compulsion and all submission types. A countermodel establishes that lawful authority alone is insufficient without the required paragraph (a)/(b) connection. Section 57(1) preserves the Assembly's permissive authority over internal arrangements, proceedings and procedures, and its business rule-making power subject to four distinct due-regard considerations. Section 58 models freedom of speech for Cabinet members, Deputy Ministers and Assembly members in the Assembly and its committees, subject to rules and orders; civil/criminal, arrest/imprisonment and damages immunities for protected parliamentary material and causally resulting revelations; the permissive national-legislation route for additional privileges; and the direct charge against the National Revenue Fund for payable Assembly-member salaries, allowances and benefits. Open-domain universal witnesses and omission countermodels test the beneficiary classes and derivative immunity. The boundary of protected proceedings/material, causation, privilege limits, statutory additions and remuneration entitlements remain external. Section 61 preserves each represented party's entitlement under Schedule 3 Part B without inventing its formula; requires the provincial legislature, within 30 days after election-result declaration, to determine each party's permanent/special split under national legislation and appoint permanent delegates according to party nominations; requires national legislation to secure every represented minority party's participation in both components consistently with democracy; and requires special-delegate designation from provincial-legislature members with the concurrence of the Premier and entitled party leaders when designation is required. Positive witnesses and countermodels cover the exact day-30/day-31 boundary, nomination conformity, both minority components, democratic consistency and concurrence. Paragraph 61(2)(b) remains explicitly omitted in the pinned source and is not reconstructed; subsection 61(2) therefore remains PARTIAL. The Schedule 3 formula, implementing law, minority-party classification and actual appointments remain external. Section 60 models one ten-member NCOP delegation for each of the nine constitutionally named provinces, with four special and six permanent delegates. The four special places are one Premier/designated-legislature-member place plus three other special delegates; the six permanent appointments retain the section 61(2) cross-reference. The Premier heads the delegation when available; if unavailable, a member of that province's delegation designated by the Premier heads it. The closed province type, duplicate-free catalogue, positive full-composition witness, duplicate-province countermodel and positive witnesses for both Premier fallback branches guard these rules. Current delegate identities, appointment validity, unavailability and designation facts remain external. Section 59 models the universal public-involvement duty across Assembly and committee processes, mandatory open business and public sittings, and the reasonable-measures permissions for public/media access regulation, searching any person and (where appropriate) refusal of entry or removal. The public/media committee-exclusion prohibition is conditional on reasonableness and justification in an open and democratic society. Positive witnesses and countermodels test compliant participation, reasonable measures, justified exclusion and non-exclusion. The sufficiency of participation, reasonableness, appropriateness and factual application remain external. Section 57(2) models mandatory rules-and-orders provisions for all six committee attributes, participation by every represented minority party in Assembly and committee proceedings consistently with democracy, proportionate financial and administrative assistance for every represented party enabling both party and leader to function effectively, and recognition of the largest opposition party's leader. Positive witnesses cover the powers and duties; open-domain universal models and omission countermodels guard the party guarantees. The allocation formula, minority-party classification, democratic consistency, committee design and leadership disputes remain external. Section 63(1) separately models the Council's permissive authority to determine sitting times, durations and recess periods, including compliant non-exercise and rejection of unauthorised exercise. Section 63(2) models the President's permissive power to summon an extraordinary sitting at any time for special business, with positive and negative witnesses. Section 63(3) universally requires every off-seat sitting to have at least one listed ground and to be provided for in Council rules and orders; separate countermodels reject either omission. Section 64(6) preserves the Council's discretionary power to remove the Chairperson or a Deputy Chairperson, with a compliant non-exercise witness, an authorised exercise witness and a countermodel rejecting removal outside the corresponding authority. Section 64(7) preserves the discretionary power to elect additional presiding officers only from delegates, under Council rules and orders, to assist the principal presiding officers; positive and negative witnesses guard those conditions. Section 65(1) now models the ordinary NCOP decision rule separately from constitutional exceptions: one vote per province through its delegation head and at least five affirmative provinces. A positive exact five-of-nine witness and the existing four-of-nine countermodel establish the strict threshold; the exception branch is not forced to use the ordinary rule. Its two operative subclauses are separately MODELLED: section 65(1)(a) covers the one-vote-per-province/delegation-head rule, and section 65(1)(b) covers the computed five-vote threshold with positive and negative boundary witnesses. Section 65(2) now universally requires an Act passed under section 76(1) or (2) to provide a uniform procedure for conferring voting authority on every provincial delegation; the model includes both a compliant uniform witness and an omitted-delegation countermodel. Section 66(1) now universally models Cabinet members' and Deputy Ministers' permission to attend and speak in the Council and the prohibition on voting, with a positive witness and independent omission countermodels for attendance and speaking. Section 66(2) now models the Council's discretionary attendance power across all four listed executive actor classes and both Council/committee venues; an exercise witness, non-exercise witness and actor/venue countermodels preserve its exact scope. Section 68(1)(a) now has a positive five-power witness and independent omission countermodels for consider, pass, amend, propose amendments and reject. Section 68(1)(b) has separate positive witnesses for Schedule 4 and section 76(3) routes and countermodels prohibiting money-Bill initiation and preparation. Section 69(1)(c) now requires every compulsion to enforce an existing summons or report requirement against a person or institution and to rest on national legislation or Council rules and orders; countermodels reject missing prerequisites and a positive witness establishes the statutory-authority route. Section 69(1) now models all four powers: summons for evidence/documents, report requirements, narrowly bounded compulsion and receipt of petitions, representations and submissions. Separate universal predicates preserve person, institution and interested-submitter classes; positive witnesses, independent omission countermodels and the permissive nature of the powers are represented. Section 72(1)(a) now universally covers every Council and committee process, with a positive witness and an omission countermodel. The Doctors for Life meaningful-opportunity standard is separate: both the opportunity and measures enabling its use have positive and omission witnesses. Section 72(1)(b) now has a positive witness and omission countermodels for open Council business and public sittings; reasonable access regulation and person-search witnesses; and separate appropriate refusal/removal witnesses. Unreasonable regulation/search and refusal/removal without appropriateness are independently rejected. The permissive access power remains compliant when not exercised. Section 72(2) now has a positive witness for justified committee exclusion, an independent countermodel rejecting unjustified exclusion, and a no-exclusion witness showing when the justification condition is not triggered. Section 73(1) now proves the universal permission for any Bill to be introduced in the National Assembly, with a positive witness, an omission countermodel and an explicit distinction between permission and a duty to introduce. Section 73(2) now has a positive ordinary-Bill witness using an Assembly member, plus distinct positive finance-minister witnesses for money Bills and section 214 Bills; wrong-introducer countermodels remain in place. Section 73(3) now has a positive NCOP-eligibility witness for a section 76(3) Bill outside both excluded categories, alongside independent money-Bill and section 214 exclusion countermodels. Section 73(4) now has a positive eligible NCOP introduction by a Council member and a countermodel for an unauthorised introducer. Section 73(5) now has a positive witness discharging both inter-House referral duties and independent countermodels for omission of either referral. Section 74 is now MODELLED across all 25 clause records: category-specific 75% and two-thirds Assembly thresholds; six-of-nine NCOP approval; all six subject-matter triggers; connected-matters restriction; advance Gazette publication for public comment and provincial views; conditional NCOP public debate; typed public/provincial comment sources with Speaker and Chairperson tabling duties; separate sitting/recess 30-day clocks; affected-province approval for a Bill or relevant part; and both assent-referral routes. Exact-boundary witnesses and isolated omission countermodels guard the thresholds and process duties. The historical-source status remains unchanged; factual classification, procedural rules, evidence, current-law reconciliation and precedent remain external. Section 75 is now MODELLED across all 14 clause records: ordinary-Bill eligibility and NCOP referral; all three Council dispositions; mandatory assent after an unamended Council passage; Assembly reconsideration after rejection or amendments; consideration of Council amendments; exclusive pass-again/discontinue outcomes; mandatory assent after Assembly passage; the section 65 override; one vote per delegate; one-third quorum; majority voting and presiding-delegate tie resolution. Positive route witnesses, exact-quorum and tie-break witnesses, and isolated route/voting countermodels guard the model. Section 76 is now MODELLED across all 50 numbered clause records. Its model distinguishes subsection (1) and subsection (2) applicability and initial House routes; all three receiving-House dispositions; amendment return, rejection and dual-version mediation referrals; all three mediation-agreement outcomes; the 30-day deadline; the Assembly-only two-thirds fallback under subsection (1); the distinct paragraph (i)/(j) Bill versions; subsection (2)'s narrower lapse rule and absence of an imported two-thirds fallback; the no-express-lapse case for Council non-passage under subsection (2)(g); presidential-assent conditions; the subsection (3)–(5) Bill classes; and the section 42(6) voting thresholds. Integrated witnesses bind initial referral, originating House, mediated version and assent; independent countermodels reject missing referral, mismatched origin, wrong version, missing assent and wrong fallback. Actual classification, vote/referral evidence, current-law and commencement reconciliation remain external. Section 71(2) now proves both sides of its conditional rule: additional privileges are optional, but any actual prescription must be by national legislation; positive, non-prescription and invalid-source witnesses guard the rule. Section 71(3) now has a universal direct-charge rule, a positive qualifying remuneration witness and a countermodel rejecting a qualifying payment not charged to the National Revenue Fund. Section 71(1)(c) now carries all three immunity heads to anything causally revealed from protected parliamentary material. The causal relation is explicit, and a positive witness plus three independent countermodels test each immunity category. Section 71(1)(b) now separately models the three protected-material forms and all three immunity categories: civil/criminal proceedings, arrest/imprisonment and damages. A positive witness and three independent omission countermodels guard the full immunity set. Section 71(1)(a) now universally protects freedom of speech for all six classes of protected NCOP participants, subject to Council rules and orders. A positive witness represents all six classes, and an omission countermodel rejects loss of the speech-freedom guarantee. Section 70(1)(a) now separates the Council's six permissive internal-control powers from their exercise, proving both compliant non-exercise and a positive witness exercising all six powers. Section 70(1)(b) now distinguishes permissive rule-making from the five mandatory due-regard considerations when rules are made. A positive all-five witness, a compliant no-rules witness and five independent omission countermodels protect the conditional duty. Section 70(2)(a) now universally requires six separate rule dimensions for every Council committee: establishment, composition, powers, functions, procedures and duration. A positive witness covers all six, and independent countermodels reject omission of each dimension. Section 70(2)(b) now universally requires participation by every province in Council proceedings, with the express democratic-consistency qualification; positive and omission witnesses cover both requirements. Section 70(2)(c) now requires each represented minority party to participate in both Council and committee proceedings whenever a matter is decided under section 75, consistently with democracy in both venues. A positive witness and four independent omission countermodels protect the separate requirements. Sections 77–80 are now MODELLED: section 77 separates Money Bill classification, permitted contents and procedure; section 78 composes the Mediation Committee's nine-plus-nine membership, proportional party representation, provincial designation and conjunctive voting thresholds; section 79 models initial assent, reconsideration, NCOP participation, unaccommodated reservations and Constitutional Court referral; and section 80 models Assembly-member standing, the one-third threshold, 30-day filing deadline, interim suspension and costs. The remaining 29 numbered records in sections 52–82 remain PARTIAL, including section 61(2)/(2)(b), which retains an explicit source gap.",
        "",
        "## Chapter 5 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter5_classes['MODELLED']} |",
        f"| Partially modelled | {chapter5_classes['PARTIAL']} |",
        "",
        "Chapter 5 source records in sections 83–102 are linked to the Executive model, including presidential powers, election and succession, Cabinet, executive accountability, assignments, provincial intervention and no-confidence procedures. Sections 83–102 are MODELLED at source-bounded textual scope. Section 83 preserves its two presidential titles and five affirmative duties, the integrated PresidentialOffice projection, independent omission countermodels, and bounded EFF v Speaker interpretation. Section 84 distinguishes expressly entrusted powers from auxiliary powers reasonably necessary to fulfil functions assigned by the Constitution or legislation; the two presidential-capacity assessments remain separate, and the eleven subsection (2) responsibilities do not exhaust subsection (1). Chonco [2009] ZACC 25 paras 29–41 is integrated as bounded interpretation: auxiliary powers are narrow, pardon applications require a rational, good-faith, lawful, diligent and timely decision, the final decision remains with the President, and preparatory advice does not convert the function into collective Section 85 action. Section 85's five executive-function classes are exhaustively enumerated and linked to their normative predicates; the national-legislation implementation exception is local to that duty, while the residual function is conditional on a constitutional or statutory source and is not compulsory. Section 86 models both first-sitting and vacancy elections, the candidate source category, the Chief Justice's presiding/designation and vacancy-scheduling roles, the 30-day boundary, and Schedule 3 Part A for single-candidate and contested presidential elections. Section 87 models the five-day assumption, cessation of Assembly membership, and the full Schedule 2 oath/affirmation alternatives. Section 88 models term commencement and termination, the two-term ceiling, and exclusion of the vacancy-filling partial period. Section 89 models the three exhaustive removal grounds, the two-thirds threshold, optional removal, and the distinct consequences for serious violation/misconduct. Section 90 models all four acting-President succession tiers, activation triggers, the Speaker's provisional endpoint, presidential powers, and same-period oath non-repetition. The Act-of-Parliament condition for referenda and the appointment-capacity exclusion remain explicit. Section 91 preserves Cabinet membership and presidential appointment, assignment and dismissal powers; the Deputy President's Assembly eligibility and assistance duties; the leader-of-government-business membership condition; unrestricted Assembly-selected Minister numbers; and the two-Minister outside-Assembly ceiling. Positive witnesses and countermodels guard the count partition and ceiling. Section 92 preserves conditional responsibility for assigned functions, collective and individual accountability to Parliament, constitutional conduct, and full, regular reports concerning matters under Cabinet members' control. Its model includes positive compliance and no-assignment witnesses and independent countermodels for each major omission. Section 93 models the President's appointment and dismissal powers; the assistance purpose attaching to actual appointments; unrestricted Assembly-selected Deputy Minister numbers; the two-person outside-Assembly ceiling; and parliamentary accountability conditional on outside-Assembly appointment. Positive witnesses and countermodels guard the numerical and conditional boundaries. Section 94 preserves the competence of the Cabinet, Deputy President, Ministers and Deputy Ministers after a National Assembly election until the next elected President assumes office. A parent-level projection, positive all-officeholder witness, endpoint witness, no-election boundary and early-cessation countermodel guard the rule. Section 95 binds the Deputy President, Ministers and Deputy Ministers to the correct Schedule 2 oath or solemn affirmation before beginning functions. It links office-specific commitments, invocation form and administering authority; witnesses cover a Minister's oath and the Deputy President's solemn affirmation, while a countermodel rejects beginning functions without prior completion. Section 96 covers the statutory ethics-code duty and the independent prohibitions on other paid work, inconsistent conduct, conflict-risk exposure, and use of position or entrusted information to enrich oneself or improperly benefit another person. Its subject domain includes the President, Deputy President, Ministers and Deputy Ministers. Positive compliance and independent countermodels cover all four position/information × self/third-party benefit combinations. Section 97 preserves both proclamation-based transfer routes: administration of legislation entrusted to another Cabinet member, and a statutory power/function entrusted to another member. The model distinguishes the two source/recipient pairings, rejects missing entrustment and missing proclamation, and explicitly preserves the permissive character of the power by allowing non-exercise. Section 98 preserves the source member's absence from office or inability to exercise the relevant function, requires that function to belong to that same member, and requires a different Cabinet-member recipient. A separate wrapper preserves the permissive power: non-exercise is valid and the conditions apply only to an actual assignment. Positive witnesses cover both triggers; countermodels reject missing triggers, non-Cabinet recipients and self-assignment. Section 99 models Act-based inter-sphere assignments to either a provincial Executive Council member or a Municipal Council. Actual assignments require agreement, consistency with the enabling Act and presidential proclamation. Positive witnesses cover both recipient classes; countermodels reject absence of an Act basis, agreement, statutory consistency and proclamation. A permissive wrapper preserves valid non-exercise. Section 100 models the permissive intervention power and non-exercise boundary; the constitutional/legislative obligation source and appropriate-steps trigger; separate directive-description limbs; the four assumption grounds, including the essential-national-standards OR minimum-service-standards alternatives; necessity; conditional 14-day NCOP notice; the 180-day approval/disapproval termination boundary; regular review; a recommendation power confined to continuing interventions but not compulsory to exercise; and permissive national process regulation. Positive witnesses and isolated countermodels guard the principal conditions and timing boundaries. Section 101 models the disjunctive writing triggers, countersignature only for written decisions concerning another Cabinet member's assigned function, accessibility of existing subordinate instruments, and the permissive legislative choice to specify tabling/approval controls with mandatory compliance once specified. A countermodel prevents extending the countersignature duty to an unwritten decision where neither writing trigger applies. Section 102 preserves the strict majority-of-all-members threshold, the upper bound on affirmative votes, and the mutually exclusive motion targets. A Cabinet-only motion requires reconstitution without importing the presidential-motion resignation consequences; a presidential motion separately requires resignation of the President, other Cabinet members and Deputy Ministers. Independent countermodels reject omission of each resignation, an over-counted vote and an unclassified motion target. All 97 numbered Chapter 5 records are MODELLED at source-bounded textual scope. Section 95 remains a missing source heading in the pinned corpus and is not silently reconstructed from the Lean model.",
        "",
        "## Chapter 6 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter6_classes['MODELLED']} |",
        f"| Partially modelled | {chapter6_classes['PARTIAL']} |",
        "",
        "Chapter 6 source records in sections 103–150 are linked to the Provinces model. Sections 103–150 account for 288 numbered records MODELLED at source-bounded textual scope. Sections 103–106 preserve provincial identity and legislative powers, electoral-system requirements, and provincial-legislature eligibility, including the integrated numeric criminal-disqualification rule. Section 107 links the prior oath/affirmation duty to the office-specific Schedule 2 commitment, form and administering-authority model. Section 108 models the five-year term, Premier's 90-day election duty, distinct presidential repeat-election triggers and independent deadline clocks, and caretaker competence through the day before polling; exact day-90/day-91 and court-set-aside-only witnesses guard the boundary. Section 109 models the Premier's majority-plus-three-years dissolution duty and the Acting Premier's vacancy-plus-30-day failure duty, with exact-half and day-29/day-30 counterexamples. Section 110 models the first-sitting 14-day deadline and designated-judge requirement, ordinary sitting/recess powers, the Premier's permissive extraordinary-sitting power for special business, and the legislature's ordinary sitting-place power; exact day-14/day-15 witnesses guard the first-sitting boundary. Section 111 models the Speaker/Deputy Speaker election triggers, distinct presiding authorities, Schedule 3 Part A nomination and candidate branches, strict-majority removal quorum, and other presiding-officer power. Section 112 models full-membership Bill quorum, one-third other-question quorum, majority-of-votes-cast decisions, the presiding member's tie-breaking duty and two-thirds deliberative-vote exception, with exact-half and one-third boundary witnesses. Section 113 models forum-specific permanent NCOP delegate attendance, speaking and non-voting rights, plus the legislature's separate attendance-requirement powers. Sections 114–115 model provincial legislative powers, non-money-Bill initiation, mandatory executive-accountability and oversight subjects, summons for evidence/documents, report requirements, limited compulsion and public-input powers. Section 116 models constitutional limits on internal arrangements, the five due-regard principles, committee framework, minority participation, proportional party assistance and opposition-leader recognition. Section 117 models freedom of speech and immunity across the enumerated liabilities and legislative materials, derivative disclosures, additional national-law privileges and direct Provincial Revenue Fund charges. Section 118 models public involvement, open legislative and committee sittings, reasonable access/security measures, and the justified committee-exclusion exception; the Doctors for Life meaningful-opportunity floor is identified as a doctrinal overlay rather than statutory text. Section 119 models the enumerated Bill introducer classes and the conditional finance-MEC requirement for money Bills. Section 120 models all four independent money-Bill classification grounds, the closed four-category ancillary catalogue, the prohibition on other matter and the mandatory provincial-Act amendment procedure; independent positive and negative witnesses guard each classification and scope boundary. Section 125 models Premier vesting and joint Executive Council exercise, all seven enumerated provincial executive-function classes, the distinct Schedule 4/5 capacity-qualified route and out-of-schedule Act-assignment route, national capacity-development assistance by both legislative and other measures for all subsection (2) functions, the NCOP referral/30-day dispute rule, exclusive provincial-legislation implementation subject to section 100, and compliance with the national and any adopted provincial constitution. Sections 121–124 model the Premier's assent/reconsideration sequence, constitutional challenge standing/support/time thresholds and discretionary relief, Act creation/publication/commencement, and signed-copy evidentiary status/custody. Positive witnesses, exhaustive function-category membership proofs, exception/capacity countermodels and exact day-30/day-31 witnesses guard these rules. Section 126 models the statutory-power/function assignment route from a provincial Executive Council member to a Municipal Council, including the enabling-Act basis, agreement, consistency requirement and Premier's proclamation as the effectiveness trigger; positive and isolated negative witnesses guard each condition. Section 127 models the Premier's source-based authority universe separately from its six enumerated responsibilities, proves the subsection (2) catalogue exhaustive and distinct, preserves the Bill decision cross-reference to section 121, and makes national-legislation compliance specific to the referendum function. Section 128 models the express candidate category separately from legislature membership, first-sitting and vacancy election occasions, Chief Justice date determination and the 30-day limit, designated-judge presiding, and the provincial Schedule 3 Part A procedure; isolated countermodels reject ineligible candidates, invalid election occasions, the wrong forum and an undesignated presiding judge. Section 129 models the Premier's five-day assumption deadline, the Premier-specific Schedule 2 office category and six executive-office commitments, both oath and solemn-affirmation forms, the correct administering authority, and the requirement that the oath or affirmation precede assumption; day-five/day-six, wrong-office and pre-oath witnesses guard the conditions. Section 130 models term commencement and termination, the two-term cap and vacancy-period exclusion, the adopted-resolution and two-thirds removal threshold, the closed three-ground catalogue, and subsection (4) consequences directly linked to the removal resolution. Exact two-thirds, below-threshold, no-resolution, serious-misconduct and inability-ground witnesses preserve the distinctions between the two barred grounds and paragraph (c). Section 131 models the absence/inability/vacancy trigger, the ordered Premier-designated / Executive-Council-designated / Speaker succession tiers, the Speaker's cessation on legislative designation, full Acting Premier powers, and the Schedule 2 oath or solemn affirmation before assumption. Positive witnesses cover all three tiers and both oath forms; bypass, non-member, missing-event and wrong-office countermodels guard the rules.  Section 132 models the five-to-ten MEC range, legislature membership, Premier appointment/dismissal, distinct member identity and individual allocation of powers/functions. Section 133 models assigned-function responsibility, individual and collective accountability, conditional compliance with a provincial constitution if passed, and full and regular reporting. Section 134 preserves the outgoing Executive Council's continuity until the newly elected Premier assumes office. Section 135 requires each MEC to swear or affirm the Schedule 2 commitment before performing functions, with the correct office category and administering authority. Section 136 models the national-legislation ethics-code requirement and individual prohibitions on other paid work, conduct inconsistent with office/conflict exposure, and improper use of position or entrusted information. Sections 137–138 model Premier-proclaimed transfers between distinct MECs and temporary assignments during absence or inability, with actor eligibility, function identity and trigger conditions. Section 139 models the complete provincial-intervention framework: the municipality's failure to fulfil constitutional/statutory executive obligations; directive and assumption-of-responsibility routes and all five purpose families; written notices and the 14-day, 28-day, seven-day and 180-day clocks; exceptional-circumstances dissolution with the Municipal Council receipt-based 14-day effect and the two authorised set-aside actors; mandatory budget intervention; the decomposed financial-crisis/breach/subject-matter and admitted-inability recovery-plan triggers; the recovery plan's constitutional aim, national-law preparation and necessity limit; dissolution/administrator/continued-functioning measures and the alternative provincial implementation route; and national substitution when the provincial executive fails. Positive and negative witnesses cover recipient-specific deadlines, writtenness, receipt, exact timing boundaries, both set-aside actors, all purpose alternatives, each recovery-plan route and the limits on intervention. Section 140 models Premier decisions in writing when taken under legislation or having legal consequences; countersignature by the assigned MEC for written decisions concerning that MEC's assigned function; public accessibility of subordinate instruments; and conditional tabling/approval duties where provincial legislation specifies them. Positive and negative witnesses test both writing triggers, the written-decision countersignature scope and its unwritten boundary, inaccessible instruments, and failures to table or obtain required approval. Section 141 models the two distinct no-confidence motions: a strict majority of all provincial legislature members is required; a motion against the Executive Council excluding the Premier requires the Premier to reconstitute the Council, while a motion against the Premier requires the Premier and all other Executive Council members to resign. Positive minimum-majority witnesses, exact-half and empty-legislature countermodels, exclusive-target proofs, and a countermodel rejecting Council reconstitution as a substitute for full resignation guard both branches. Section 142 models adoption of either a new provincial constitution or an amendment, requiring at least two-thirds of all provincial legislature members. The instrument type is explicit; exact two-thirds positive witnesses cover both forms, while below-threshold and empty-legislature countermodels guard the boundary. Section 143 keeps the unconditional national-Constitution consistency rule distinct from the conditional alternative-content permissions. It models both alternative provincial structures/procedures and, where applicable, a traditional monarch; each branch activates separate section 1 values, Chapter 3, Schedules 4 and 5 competence, and other-constitutional-powers predicates. Positive witnesses cover both alternatives, and independent countermodels reject inconsistency, section 1 values failure, Chapter 3 failure, Schedules 4/5 overreach and overreach beyond other constitutional powers. Section 144 models the Speaker's mandatory submission of a passed or amended provincial constitution to the Constitutional Court and the cumulative requirement for both certifications: compliance with the section 142 adoption procedure and whole-text compliance with section 143. Positive certification/effect witnesses and separate countermodels for missing Speaker submission, missing section 142 certification and missing section 143 certification guard the sequence. Section 145 models the Premier's mandatory assent and signature; Gazette publication; commencement on publication or a later constitutionally specified date; signed text as conclusive evidence; and post-publication custody with the Constitutional Court. Positive witnesses cover publication-day and later-date commencement; countermodels reject missing assent, nonpublication, missing commencement, an incorrect effective date, a later date before publication, non-conclusive signed text and failure to entrust the published text for safekeeping. Section 146 models the Schedule 4 scope gate; uniform national application and the three alternative subsection (2)(a)–(c) routes; the closed norms-and-standards/frameworks/national-policies instrument catalogue; all six subsection (2)(c) necessity purposes; the unreasonable-action and listed-harm tests in subsection (3), including separate economic/health/security prejudice and national-economic-policy impairment routes; the court's conditional NCOP due-regard duty; provincial precedence only when neither subsection (2) nor (3) applies; the delegated-legislation-only NCOP approval gate; primary-Act exclusions; the 30-day deemed-approval rule after referral; and rejection reasons forwarded to the referring authority within 30 days. Exact day-29/day-30/day-31, no-referral, wrong-recipient, missing-approval and no-precedence countermodels guard the boundaries. The Section 146 heading remains absent from the pinned English source and is recorded as a source-structure defect, not reconstructed. Section 147 distinguishes national priority over a provincial-constitution provision where national legislation is constitutionally required/envisaged or enacted under section 44(2); it separately requires the Section 146 test for Schedule 4 conflicts; and it applies section 44(2) national priority to provincial legislation in Schedule 5. Positive witnesses cover all four routes, while negative witnesses reject denial of required priority, omitted Section 146 application, and treating Schedule 5 status alone as sufficient. Section 148 activates national-law precedence only for an unresolved dispute concerning a conflict between the relevant national and provincial laws/constitution; unrelated and resolvable disputes are countermodels. Section 149 preserves the displaced legislation's validity while making it inoperative only for as long as the conflict remains; invalidation, failure to make it inoperative while the conflict persists, and continued inoperability after the conflict ends are rejected. Section 150 requires a court to choose a reasonable conflict-avoiding interpretation when one is available, but imposes no such duty when none is available. Positive and negative witnesses cover all three rules. All 288 numbered Chapter 6 records are now MODELLED; no Chapter 6 numbered record remains PARTIAL. Section 146 remains a missing heading in the pinned corpus and is not silently reconstructed from the Lean model.",
        "",
        "## Chapter 7 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Partially modelled | {chapter7_classes['PARTIAL']} |",
        "",
        "Chapter 7 numbered clauses in sections 151–164 are linked to the LocalGovernment model. The audit covers municipal status and objects, developmental duties, establishment, powers and functions, councils, internal procedures, publication of by-laws and organised local government. Section 163 now has an explicit statutory-framework predicate for section 76 enactment, recognition of municipal organisations and the three required participation procedures. All 103 Chapter 7 records (Sections 151–160 and 162–163) are MODELLED with clause-specific positive/negative proof witnesses. Section 157(4)(b) is modelled as a deleted historical placeholder, not an operative rule. Sections 161 and 164 also have unnumbered operative-text records reconciled to MunicipalCouncilPrivilegeFramework.authorised and ResidualLocalGovernmentLegislation.authorisedPrescription; both are MODELLED at source-to-model scope.",
        "",
        "## Chapter 8 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Partially modelled | {chapter8_classes['PARTIAL']} |",
        "",
        "Chapter 8 sections 165–180 are linked to the Judiciary model, including judicial authority and independence, court structure and jurisdiction, constitutional remedies, appointments, tenure, removal, the Judicial Service Commission and the prosecuting authority. Sections 165–167 are MODELLED at clause level: Section 165 covers judicial authority and independence; Section 166 proves the exact five court categories and statutory routes; Section 167 proves the eleven-judge composition, eight-judge minimum panel, constitutional and qualified other-matter jurisdiction, six exclusive jurisdiction categories, final constitutional-decision subjects, invalidity-order confirmation, both direct routes with leave/interests safeguards, and the inclusive non-exhaustive constitutional-matter definition. The remaining 92 records in Sections 168–180 remain PARTIAL and HISTORICAL_SOURCE_ONLY; the audit does not establish exhaustive doctrine, statutory implementation, precedent or current-law currency.",
        "",
        "## Chapter 9 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Partially modelled | {chapter9_classes['PARTIAL']} |",
        "",
        "Chapter 9 numbered clauses in sections 181–194 are linked to the Chapter9 model, covering the Chapter 9 institutions, their functions and independence, Public Protector and Auditor-General tenure, human-rights and community commissions, Electoral Commission, broadcasting regulation, appointments and removal. All 84 numbered records remain PARTIAL and HISTORICAL_SOURCE_ONLY. Sections 183, 189 and 191 remain unnumbered source text; the Broadcasting Authority provision is indexed as unnumbered text under canonical section 192 because the source labels its heading 193.",
        "",
        "## Chapter 10 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Partially modelled | {chapter10_classes['PARTIAL']} |",
        "",
        "Chapter 10 sections 195–197 are linked to the PublicAdministration model, covering public-administration values and standards, the independent Public Service Commission and public-service organisation and employment. All 63 numbered records remain PARTIAL and HISTORICAL_SOURCE_ONLY; the audit does not establish exhaustive administrative-law doctrine, statutory implementation, precedent or current-law currency.",
        "",
        "## Chapter 11 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Partially modelled | {chapter11_classes['PARTIAL']} |",
        "",
        "Chapter 11 sections 198–210 are linked to the SecurityServices model, covering national-security principles, the defence force, police service, civilian secretariats, provincial policing responsibilities, intelligence services and oversight. All 72 numbered records remain PARTIAL and HISTORICAL_SOURCE_ONLY; the audit does not establish exhaustive security-law doctrine, statutory implementation, operational facts, precedent or current-law currency. Section 204 remains unnumbered source text and is not treated as a numbered clause.",
        "",
        "## Chapter 12 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter12_classes['MODELLED']} |",
        f"| Partially modelled | {chapter12_classes['PARTIAL']} |",
        "",
        "All seven Chapter 12 records (sections 211–212) are MODELLED at source-bounded textual scope. Section 211 preserves constitutional recognition, the conditional operation of traditional authorities, and the courts' duty to apply applicable customary law subject to the Constitution and specific legislation; positive and negative witnesses test the applicability trigger and constitutional boundary. Section 212 preserves the permissive local institutional role and its local-community subject condition, plus the distinct national/provincial house and national-only council establishment routes and specified subject matter. Current customary-law content, statutory implementation, applicability in particular disputes, factual status and doctrinal development remain external; all seven records remain HISTORICAL_SOURCE_ONLY.",
        "",
        "## Chapter 13 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter13_classes['MODELLED']} |",
        f"| Partially modelled | {chapter13_classes['PARTIAL']} |",
        "",
        f"Chapter 13 sections 213–230 are linked to the Finance model, covering the National Revenue Fund, equitable allocations, public budgets, treasury controls, procurement, guarantees, public-office remuneration, the Financial and Fiscal Commission, the Reserve Bank, provincial and municipal revenue and loans. Sections 213–230 and the distinct Section 230A municipal-loan provision ({chapter13_classes['MODELLED']} numbered clause records) are MODELLED at source-bounded textual scope. This includes the Section 227 provincial and local-government equitable-share entitlements and funding purpose, conditional and unconditional additional-allocation permissions, own-revenue non-deduction and no-compensation rules, prompt provincial transfer subject to the Section 216 stop, and the conditional provincial self-funding rule; the Section 228 own-tax and surcharge category exclusions, separate three-part prejudice restrictions, nationally imposed surcharge-base condition, mandatory national Act framework and conditional FFC recommendation consideration; conditional National Revenue Fund withdrawals; enactment-triggered allocation consultation and all ten allocation factors; complete budget content and mandatory budget-law framework; treasury measures and the transfer-stop process with its 120-day boundary and parliamentary safeguards; the optional procurement-preference policy within a mandatory national framework; level-specific guarantee conditions, Financial and Fiscal Commission pre-enactment consideration and annual reporting; all Section 219 remuneration categories and upper-limit groups, the independent recommendations commission, prior-consideration gates for legislative passage and each implementation actor, and the separate judge/constitutional-office frameworks; the Section 220 Commission's recommendation remit, recipients, independence, impartiality, statutory operation and relevant-factor duty; the Section 221 nine-member composition, appointment/consultation routes, legislatively required list-compilation participation, expertise, statutory tenure and limited removal grounds; Section 229 municipal property-rate and service-fee-surcharge permissions, the nationally authorised and locally appropriate residual-tax route, all four prohibited tax categories, the actual-exercise prejudice restriction, the permissive national regulatory power, the overlap-triggered division and all five mandatory criteria, conditional consultation and FFC recommendation consideration, and non-compulsory revenue sharing; and Section 230 provincial borrowing permissions, the capital/current distinction, the conjunctive necessity-for-bridging and within-fiscal-year conditions, conditional prior consideration of FFC recommendations on enactment of enabling legislation, and compliant no-borrowing/no-enactment witnesses; and Section 230A municipal borrowing permissions, the fiscal-year bridging limit on current-expenditure loans, the purpose-limited future-Council commitment and prior FFC consideration for enabling national legislation. The remaining {chapter13_classes['PARTIAL']} numbered records are PARTIAL. The canonical clause register preserves the distinct suffix-bearing provision_ref 230A and its own clause paths 1, 1.1, 1.2 and 2; section 230 remains provincial borrowing only. All records remain HISTORICAL_SOURCE_ONLY. Section 226 remains a missing heading in the pinned source; it is not silently reconstructed from the model. The audit does not establish exhaustive fiscal-law doctrine, statutory implementation, factual compliance, precedent or current-law currency.",
        "",
        "## Chapter 14 clause audit",
        "",
        "| Coverage class | Clauses |",
        "|---|---:|",
        f"| Modelled | {chapter14_classes['MODELLED']} |",
        f"| Partially modelled | {chapter14_classes['PARTIAL']} |",
        f"| Unmodelled | {chapter14_classes['UNMODELLED']} |",
        "",
        f"The generated source register incorporates all fourteen clause audits. Chapters 5–13 retain {chapters5to13_partial} PARTIAL numbered records. All remaining chapter records are classified in the clause-level summary below. All remain HISTORICAL_SOURCE_ONLY and do not establish current law.",
        "",
        "## Interpretation",
        "",
        f"- The {len(clauses):,} clause/text records are a navigational index into the pinned English Markdown snapshot.",
        "- Generated clause paths are inferred from Markdown list indentation and have not been editorially validated.",
        "- A Lean module mapping is not proof that the clause's complete legal meaning is formalised.",
        f"- The Chapter 1–14 audits classify {sum(len(audit) for _, audit in chapter_audits):,} numbered clauses: {numbered_classes['PARTIAL']} PARTIAL and {numbered_classes['MODELLED']} MODELLED; {len(clauses) - sum(len(audit) for _, audit in chapter_audits):,} standalone unnumbered text records are {unnumbered_classes['MODELLED']} MODELLED, {unnumbered_classes['PARTIAL']} PARTIAL and {unnumbered_classes['UNASSESSED']} UNASSESSED metadata/structural/superseded records. Three additional unnumbered Chapter 4 source markers overlap audited spans and are counted only once.",
        f"- By chapter, numbered clauses classified PARTIAL: {partial_by_chapter}; MODELLED: {modelled_by_chapter}. All are historical-source-only; legal-currency status is not implied.",
        f"- The {len(all_reviews):,} targeted review-log entries record selected section-level model refinements only; they do not certify exhaustive review of every subsection or paragraph within those sections.",
        f"- The {len(reviews):,} Bill of Rights entries, {len(chapter14_reviews):,} Chapter 14 entries, and all fourteen clause audit files are explicitly HISTORICAL_SOURCE_ONLY; none establishes current-law currency or factual compliance.",
        "- Current-law verification, amendment/commencement analysis, binding precedent integration and independent legal review remain separate tasks.",
        "",
        "## Targeted section review entries",
        "",
        ", ".join(str(section) for section in reviewed_sections) if reviewed_sections else "None.",
        "",
        "Generated by scripts/generate-coverage-report.py. Do not edit this file by hand.",
        "",
    ]
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    expected = render()
    if args.check:
        if not OUTPUT.exists():
            raise SystemExit("COVERAGE_REPORT.md is missing; run scripts/generate-coverage-report.py")
        actual = OUTPUT.read_text(encoding="utf-8")
        if actual != expected:
            print("BEGIN_GENERATED_COVERAGE_REPORT")
            print(expected, end="")
            print("END_GENERATED_COVERAGE_REPORT")
            expected_lines = expected.splitlines()
            actual_lines = actual.splitlines()
            first_difference = next(
                (index + 1 for index, pair in enumerate(
                    zip(expected_lines, actual_lines)
                ) if pair[0] != pair[1]),
                min(len(expected_lines), len(actual_lines)) + 1,
            )
            raise SystemExit(
                "COVERAGE_REPORT.md is stale; run scripts/generate-coverage-report.py "
                f"(expected {len(expected)} chars/{len(expected_lines)} lines, "
                f"found {len(actual)} chars/{len(actual_lines)} lines; "
                f"first differing line {first_difference})"
            )
        print("Clause coverage report is reproducible.")
        return
    OUTPUT.write_text(expected, encoding="utf-8")
    print(f"Generated {OUTPUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
