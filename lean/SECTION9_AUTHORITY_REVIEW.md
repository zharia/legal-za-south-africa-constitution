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


## 7. Later authority integration and model corrections (23 December 2026)

### 7.1 Mahlangu — the rationality stage is claim-dependent

**Authority:** *Mahlangu and Another v Minister of Labour and Others* [2020] ZACC 24, paras 72–93 and 152–157.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2020/24.html).

The judgment makes an important route distinction. Where the equality claim invokes both section 9(1) and section 9(3), the full Harksen sequence includes the preliminary rationality inquiry. Where the claim is confined to section 9(3), which is directed to unfair discrimination, that preliminary section 9(1) rationality stage is inapposite. The former model's undifferentiated presentation of the rationality limb risked suggesting that it was compulsory in every unfair-discrimination claim.

The code now introduces `HarksenClaimBasis` with two explicit routes and proofs:
- `section9_one_and_three_claim_includes_rationality_inquiry`;
- `section9_three_only_claim_omits_preliminary_rationality_inquiry`.

*Mahlangu* also contains an explicit intersectionality analysis of the compounded and qualitatively distinct effects of race, sex and gender discrimination affecting domestic workers (paras 73–93). The new `MahlanguIntersectionalImpactAssessment` requires multiple pleaded grounds to be preserved, their interaction to be assessed, structural or historical disadvantage to be considered, and impact on the affected person and group to be considered. This is an assessment discipline, not a presumption that every multi-ground claim succeeds.

**Opinion qualification:** the register records the rationality-route proposition at para 157 separately from the intersectionality analysis at paras 73–93. The precise attribution and precedential status of each passage must be retained when the judgment's multiple opinions are fully audited. No broader unanimous-ratio claim is made.

### 7.2 Daniels — vertical and horizontal equality

**Authority:** *Daniels v Scribante and Another* [2017] ZACC 13, paras 158–159.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2017/13.html).

The Court states that section 9 is enforceable vertically and horizontally. It describes the duty imposed by section 9(4) on private persons as negative: the corresponding duty is not to unfairly discriminate. Horizontal application to natural and juristic persons remains governed by section 8(2), which asks whether and to what extent the right applies in light of the nature of the right and the duty.

The new `DanielsHorizontalEqualityPrinciple` records vertical application, horizontal application, the negative character of the private-person duty, and the section 8(2) condition for juristic-person application. This does not make all rights horizontally applicable in the same way, nor does it collapse the State's section 9(3) obligation into the private-person duty under section 9(4).

### 7.3 Pillay — the statutory cause of action is not interchangeable with a direct constitutional claim

**Authority:** *MEC for Education: KwaZulu-Natal and Others v Pillay* [2007] ZACC 21, paras 39–41, 69–72 and 138–139.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2007/21.html).

The Court identifies the Promotion of Equality and Prevention of Unfair Discrimination Act 4 of 2000 (PEPUDA / the Equality Act) as the legislation contemplated by section 9(4). It holds that a claim brought under that Act must be determined within the Act's statutory framework unless the Act itself is challenged. The judgment also discusses the statutory definition of discrimination, the section 14 fairness factors, reasonable accommodation and the Equality Court's remedial powers.

The code now distinguishes:
- `PillayEqualityActRoute`: a claim under the Equality Act, the absence or presence of a direct challenge to the Act, and the requirement to decide an unchallenged statutory claim within its statutory framework;
- `EqualityActSection14Assessment`: separate statutory inputs for context, dignity, complainant impact/disadvantage, systemic character, purpose and efficacy, less restrictive means, and reasonable accommodation.

This statutory fairness model is not silently substituted for the constitutional Harksen test. Nor does this tranche purport to encode the complete Act, all procedure, jurisdiction, remedies or amendments.

### 7.4 King — section 36 remains a qualified question

**Authority:** *King N.O. and Others v De Jager and Others* [2021] ZACC 4, paras 132–141 and 199–200.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2021/4.html).

The Court states that section 9(4) prohibits every person, including a testator, from unfairly discriminating against another person. At paras 140–141, it notes that section 36 justification requires a law of general application and expresses doubt whether unfair discrimination expressly prohibited by section 9(4) could itself be justified under section 36 without creating constitutional conflict. The Court also identifies the Equality Act as the legislation contemplated by section 9(4).

The new `KingSection36Observation` records the caution and, crucially, records that the Court expressed doubt rather than announcing a final, universal holding. No theorem says that section 9(4) can never be limited. The precise scope of section 36 in relation to the different kinds of section 9 claims remains for further authority review. *Qwelane* demonstrates that section 36 can be relevant where the challenged Equality Act provision limits a different right, such as freedom of expression; that is not the same question as justifying the unfair discrimination prohibited by section 9(4).

### 7.5 Actor scope and the meaning of "person"

The earlier concern about mutually exclusive actor routes is narrowed, but not eliminated:
- Section 9(3) expressly addresses the State.
- *Daniels* identifies section 9(4)'s negative duty on private persons and grounds horizontal application in section 8(2).
- *King* describes section 9(4) as prohibiting every person, including a testator.
- Section 8(2) expressly refers to natural and juristic persons and makes horizontal applicability dependent on the right and duty.

The existing state/non-State actor routing is retained as a distinction between the State prohibition and private-person horizontal duty, not as a claim that a public entity can never also be a juristic person or that every juristic person is bound identically. A future refinement should model the actor's constitutional capacity and the section 8(2) applicability question, rather than infer the answer solely from the word "juristic". No unsupported blanket overlap rule is introduced in this tranche.

### 7.6 PEPUDA currency limitation

The South African Government's Act page identifies PEPUDA as Act 4 of 2000, records commencement provisions and lists amendments. It points to a consolidated version updated to 3 April 2024. That is useful statutory provenance, but it is not proof that no later amendment or relevant commencement instrument exists as at this review date. The statutory model therefore remains limited to the provisions discussed in *Pillay* and is not labelled current-law complete.

**Official Act record:** [South African Government — Promotion of Equality and Prevention of Unfair Discrimination Act 4 of 2000](https://www.gov.za/documents/promotion-equality-and-prevention-unfair-discrimination-act).

### 7.7 Updated acceptance position

The four new authority records are linked to bounded Lean models. All five Section 9 clause audit rows and remediation rows now carry the new authority anchors. All five remain PARTIAL / HISTORICAL_SOURCE_ONLY.

The next acceptance gate is a fresh full Lean build and every repository guard. Legal work still outstanding includes full opinion-level treatment of *Mahlangu*, the precise section 8(2) application to different juristic and public entities, PEPUDA's post-April-2024 statutory currency and complete operation, section 36's boundaries, later treatment of *King*, and evidence-dependent application. Independent South African legal review remains necessary before any clause is marked complete.
