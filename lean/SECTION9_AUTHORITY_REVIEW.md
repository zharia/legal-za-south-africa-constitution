# Section 9 equality — foundational authority review

**Review date:** 23 December 2026  
**Scope:** Initial bounded integration of *Harksen v Lane*, *Minister of Finance v Van Heerden* and *National Coalition for Gay and Lesbian Equality v Minister of Justice*.  
**Status:** Targeted authority propositions modelled; Section 9 clause rows remain PARTIAL / HISTORICAL_SOURCE_ONLY.

## 1. Method and boundary

The constitutional text remains the primary source. Judicial decisions are recorded as interpretive authority, with their court, date, pinpoint paragraphs, legal status and limitations. A Lean declaration proves only that a conclusion follows from the declared premises. It does not prove that a court would accept the premises, that a factual record establishes them, or that the model exhausts the law.

The three decisions are not interchangeable:
- *Harksen* supplies an analytical sequence for differentiation, discrimination and unfairness, but construed the interim Constitution's section 8.
- *Van Heerden* supplies the majority's distinct internal test for remedial measures under final Constitution section 9(2).
- *National Coalition* articulates substantive equality and the rejection of uniformity as equality's measure; it arose under the interim Constitution but expressly discusses section 9 of the 1996 Constitution.

## 2. Harksen v Lane NO and Others — [1997] ZACC 12

**Pinpoints:** paras 46–54.  
**Primary record:** [Constitutional Court collection](https://collections.concourt.org.za/items/99bd7140-7fbb-4295-839e-80cfe6faa22b).

The decision separates three inquiries:

1. **Differentiation and rationality:** where a measure differentiates between people or categories, the initial question is whether the differentiation bears a rational connection to a legitimate governmental purpose. Absence of that connection violates the equality-before-law guarantee construed in Harksen under interim Constitution section 8(1).
2. **Discrimination:** discrimination on a specified ground is established by the ground. For an unspecified ground, the inquiry is objective: whether the ground rests on attributes or characteristics with the potential to impair fundamental human dignity or to affect persons adversely in a comparably serious manner.
3. **Unfairness:** listed-ground discrimination is presumed unfair, although fairness may be established. For an unspecified ground, the complainant must establish unfairness. The inquiry focuses primarily on the impact on the complainant and others in the complainant's situation.

The model adds:
- `HarksenDifferentiationAssessment`, which keeps differentiation and rational connection distinct;
- `HarksenGroundAssessment`, which distinguishes listed grounds from the objective threshold for an unspecified ground; and
- `HarksenUnspecifiedGroundUnfairnessAssessment`, which keeps complainant proof and impact assessment visible.

**Lineage qualification:** Harksen interpreted the interim Constitution. Its analytical sequence is not silently relabelled as a judgment directly construing final Constitution section 9. Later decisions, including *Rafoneke* [2022] ZACC 29 para 70, expressly use the Harksen sequence in section 9 analysis. The formal model records that lineage; it does not turn contextual unfairness into a mechanically decidable test.

## 3. Minister of Finance v Van Heerden — [2004] ZACC 3

**Pinpoints:** paras 28, 33, 37–44.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2004/3.html).

The main judgment identifies three cumulative requirements for a measure to fall within section 9(2):
1. it targets persons or categories disadvantaged by unfair discrimination;
2. it is designed to protect or advance those persons or categories; and
3. it promotes the achievement of equality.

The majority rejected a strict necessity requirement. The means need not be shown to be indispensable or the only available route; the judgment accepts a reasonable likelihood of achieving the equality objective. A measure that satisfies section 9(2) is part of the substantive equality framework, not an exception presumptively tested as unfair discrimination under section 9(3).

The model adds `VanHeerdenSection9TwoAssessment` with the three cumulative limbs. A separate diagnostic field records strict necessity, but it is deliberately excluded from the internal test. A witness proves that the three-limb test can be satisfied without a strict-necessity finding.

**Opinion qualification:** the formalisation follows Moseneke J's main judgment at paras 37–44. It does not merge the separate concurrence's reasoning into the majority or decide whether any actual programme qualifies.

## 4. National Coalition for Gay and Lesbian Equality v Minister of Justice — [1998] ZACC 15

**Pinpoints:** paras 60–62 and 132–133.  
**Primary record:** [Constitutional Court collection](https://collections.concourt.org.za/items/2705e5a7-8acc-4628-a8c2-45ab90d5218f).

The judgment describes equality as substantive rather than merely formal. Equality is not uniformity: it requires equal concern and respect while recognising difference. Difference is not to be used as a basis for exclusion, marginalisation, stigma or punishment. The reasons expressly discuss section 9 of the 1996 Constitution.

The model adds `NationalCoalitionSubstantiveEqualityPrinciple` as a bounded record of these propositions. It is not a complete adjudicative test and does not purport to decide every claim involving difference, dignity or group disadvantage.

## 5. Formalisation and verification status

New declarations and proofs are in `Rights.lean`. The three decisions are entered in `CASE_LAW_REGISTER.tsv` with pinpoint paragraphs, primary-source links, integration status and explicit limitations. The case-law validator now requires all three records and their model anchors. Section 9 clause-audit and remediation rows link the relevant declarations.

All five Section 9 clause rows remain **PARTIAL / HISTORICAL_SOURCE_ONLY**. No current-law certification, factual finding, legal-advice conclusion or independent counsel review is claimed.

The repository's Lean toolchain is pinned to Lean 4.37.1. This environment could not clone the repository or run `lake build` because GitHub network access was unavailable, and no workflow-dispatch capability was available. The new Lean code and validators therefore remain **uncompiled and unexecuted in this tranche**. A green workflow must be observed before this work is marked verified.

## 6. Outstanding Section 9 authority questions

1. **Actor overlap:** the current actor model routes State conduct to section 9(3) and non-State conduct to section 9(4). The text's use of "the State" and "no person" must be examined before treating these routes as mutually exclusive. The meaning of "person", including juristic persons and organs of state, requires authority-based treatment.
2. **Intersectionality and impact:** integrate later authority such as *Mahlangu* [2020] ZACC 24 and *Qwelane* [2021] ZACC 22, preserving their distinct contexts and reasoning.
3. **Section 36:** determine how, and whether, a section 36 limitation analysis can apply to an established unfair-discrimination finding without contradicting the express prohibition in section 9(4). *King NO v De Jager* [2021] ZACC 4 is a material authority to review.
4. **Section 9(4) legislation:** review the Promotion of Equality and Prevention of Unfair Discrimination Act 4 of 2000 and *Pillay* [2007] ZACC 21. Distinguish enactment of legislation from its adequacy, interpretation, implementation and enforcement.
5. **Multi-ground claims:** represent intersectional and cumulative effects without reducing the claimant to one ground or assuming that each ground operates independently.
6. **Section 9(1):** further authority is required on equal protection and benefit, differentiation, comparators, and the relationship between rationality and unfair discrimination.

The next milestone is to resolve these interpretive questions and strengthen the section 9(3)–(4) actor model before any Section 9 row can be considered for semantic closure.
