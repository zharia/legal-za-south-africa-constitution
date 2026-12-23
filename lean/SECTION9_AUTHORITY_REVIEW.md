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

The judgment contains separate opinions and the attribution is decisive. Victor AJ's majority judgment is paragraphs 1–131; Jafta J's dissent is paragraphs 132–182; Mhlantla J separately concurs. The intersectionality analysis at paragraphs 73–93 is in Victor AJ's majority. The route distinction at paragraph 157—full Harksen sequence for a combined section 9(1)/(3) claim, but no preliminary rationality stage for a section 9(3)-only claim—is in Jafta J's dissent. It must not be attributed to the Court as a unanimous or majority holding. It is retained as a dissenting interpretive proposition pending an audit of later majority treatment.

The code now introduces `MahlanguJaftaDissentClaimBasis`, explicitly labelled as Jafta J's dissent, with two routes and proofs:
- `section9_one_and_three_claim_includes_rationality_inquiry`;
- `section9_three_only_claim_omits_preliminary_rationality_inquiry`.

*Mahlangu* also contains an explicit intersectionality analysis of the compounded and qualitatively distinct effects of race, sex and gender discrimination affecting domestic workers (paras 73–93). The new `MahlanguIntersectionalImpactAssessment` requires multiple pleaded grounds to be preserved, their interaction to be assessed, structural or historical disadvantage to be considered, and impact on the affected person and group to be considered. This is an assessment discipline, not a presumption that every multi-ground claim succeeds.

**Opinion qualification:** the rationality-route proposition at para 157 is dissenting reasoning; the intersectionality analysis at paras 73–93 is in Victor AJ's majority judgment. The register and validator now enforce this distinction. The dissent's route formulation is not treated as a majority rule merely because it appears in the same reported judgment.

### 7.2 Daniels — vertical and horizontal equality

**Authority:** *Daniels v Scribante and Another* [2017] ZACC 13, paras 158–159.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2017/13.html).

Daniels contains materially different majority and dissenting approaches. Madlanga J's majority at paragraphs 38–41 explains that section 8(2) requires a contextual inquiry. The nature of the right, its history and purpose, the potential for invasion by private persons, the risk of negating its essential content, and the nature of the duty all matter. A positive duty's character is relevant but not dispositive; the majority does not rule out positive obligations on private actors in principle. Jafta J's dissent at paragraphs 156–162 accepts horizontal application but rejects positive duties on private persons. Paragraphs 158–159, often cited for the proposition that equality applies horizontally and section 9(4) imposes only a negative duty, are part of that dissent—not the majority.

The code now separates `DanielsMadlangaMajorityHorizontalApplication` from `DanielsJaftaDissentHorizontalEqualityPrinciple`. The former records the majority's contextual section 8(2) factors and the non-dispositive character of a positive duty; the latter preserves the dissent's narrower negative-duty-only position. The express negative prohibition in section 9(4) is grounded in the constitutional text itself, not attributed to the dissent as if it were the majority's ratio.

### 7.3 Pillay — the statutory cause of action is not interchangeable with a direct constitutional claim

**Authority:** *MEC for Education: KwaZulu-Natal and Others v Pillay* [2007] ZACC 21, paras 39–41, 69–72 and 138–139.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2007/21.html).

The Court identifies the Promotion of Equality and Prevention of Unfair Discrimination Act 4 of 2000 (PEPUDA / the Equality Act) as the legislation contemplated by section 9(4). *Pillay* holds that a claim actually brought under that Act must be determined within the Act's statutory framework. That proposition must not be inflated into an assertion that every private equality dispute has only one possible route: *King* later contains separate reasoning on the relationship between the Act and common-law public policy in testamentary cases. The judgment also discusses the statutory definition of discrimination, the section 14 fairness factors, reasonable accommodation and the Equality Court's remedial powers.

The code now distinguishes:
- `PillayEqualityActRoute`: a claim under the Equality Act, the absence or presence of a direct challenge to the Act, and the requirement to decide an unchallenged statutory claim within its statutory framework;
- `EqualityActSection14Assessment`: separate statutory inputs for context, dignity, complainant impact/disadvantage, systemic character, purpose and efficacy, less restrictive means, and reasonable accommodation.

This statutory fairness model is not silently substituted for the constitutional Harksen test. Nor does this tranche purport to encode the complete Act, all procedure, jurisdiction, remedies or amendments.

### 7.4 King — section 36 remains a qualified question

**Authority:** *King N.O. and Others v De Jager and Others* [2021] ZACC 4, paras 132–141 and 199–200.  
**Primary record:** [SAFLII judgment](https://www3.saflii.org/za/cases/ZACC/2021/4.html).

The Court states that section 9(4) prohibits every person, including a testator, from unfairly discriminating against another person. At paras 140–141, it notes that section 36 justification requires a law of general application and expresses doubt whether unfair discrimination expressly prohibited by section 9(4) could itself be justified under section 36 without creating constitutional conflict. The Court also identifies the Equality Act as the legislation contemplated by section 9(4).

The new `KingSection36Observation` records Jafta J's majority caution and, crucially, preserves its non-final formulation. No theorem says that section 9(4) can never be limited. The precise scope of section 36 in relation to the different kinds of section 9 claims remains for further authority review.

*King* also exposes a material route distinction:
- Jafta J's majority at paragraph 41 holds that the Equality Act does not codify the common-law public-policy standard or the limits of freedom of testation; a common-law public-policy route is not barred merely because the Equality Act gives effect to section 9.
- Victor AJ's separate concurrence at paragraphs 191–200 treats the Equality Act as the benchmark for private equality conduct and applies constitutional subsidiarity where the Act is unchallenged and gives effect to the right.

These propositions are not merged. The new `KingJaftaMajorityCommonLawRoute` and `KingVictorConcurrenceSubsidiarityRoute` preserve their separate opinion sources. The common-law route is tied to the specific public-policy/freedom-of-testation context and is not a general licence to circumvent statutory causes of action. *Qwelane* demonstrates that section 36 can be relevant where the challenged Equality Act provision limits a different right, such as freedom of expression; that is not the same question as justifying the unfair discrimination prohibited by section 9(4).

### 7.5 Actor scope and the meaning of "person"

The earlier actor model was too exclusive: it made State status and section 9(4) person status mutually exclusive by construction. The model has now been corrected. Actor capacity is represented through independent fields, so that:
- Section 9(3) expressly addresses State conduct.
- Section 9(4) uses the wider phrase “No person”; *King* confirms that it reaches a testator.
- The actor record can carry State capacity and section 9(4) person status independently; the two prohibition sources may overlap where the legal classification supports both.
- Natural-person and juristic-person status are separately recorded, while section 8(2) applicability remains its own contextual input.

The old mutually exclusive `state` / `nonStatePerson` enum and single-valued `prohibitionSource` have been replaced by `DiscriminationActor` capacity fields and `DiscriminationClaim.prohibitionSources`. A State route and a section 9(4) person route can now both be present; the model does not assert that every State entity necessarily satisfies the latter classification. Section 8(2) applicability is not inferred solely from natural/juristic status. The legal classification and applicability findings remain explicit inputs for the relevant case.

### 7.6 PEPUDA currency limitation

The South African Government's Act page identifies PEPUDA as Act 4 of 2000, records commencement provisions and lists amendments. It points to a consolidated version updated to 3 April 2024. That is useful statutory provenance, but it is not proof that no later amendment or relevant commencement instrument exists as at this review date. The statutory model therefore remains limited to the provisions discussed in *Pillay* and is not labelled current-law complete.

**Official Act record:** [South African Government — Promotion of Equality and Prevention of Unfair Discrimination Act 4 of 2000](https://www.gov.za/documents/promotion-equality-and-prevention-unfair-discrimination-act).

### 7.7 Updated acceptance position

The four new authority records are linked to bounded Lean models. All five Section 9 clause audit rows and remediation rows now carry the new authority anchors. All five remain PARTIAL / HISTORICAL_SOURCE_ONLY.

The full Lean build and configured repository guards have since passed on commit `209b81ccaa059ef90a6755ffeb5a8460c24097b1` (run [51191042169](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51191042169)). This is verification of the checked model and registers, not semantic closure. The next acceptance gate remains clause-by-clause source-to-model review, beginning with the next unresolved operative condition in constitutional order; legal work still outstanding includes the precise section 8(2) application to different juristic and public entities, section 36's boundaries, later treatment and evidence-dependent application. Independent South African legal review remains necessary before any clause is marked complete.


## 8. Critical opinion-attribution and actor-capacity correction (23 December 2026)

A review of the complete reported judgments identified two attribution defects in the previous tranche. They have been corrected in the formal model, register, validator, clause audit and remediation queue.

### 8.1 *Mahlangu*: paragraph 157 is Jafta J's dissent

The judgment identifies Victor AJ's majority judgment as paragraphs 1–131, Jafta J's dissent as paragraphs 132–182, and Mhlantla J's concurrence as paragraphs 183–196. The route-specific rationality formulation at paragraph 157 is therefore **Jafta J's dissent**, not the majority's holding. By contrast, the intersectionality analysis at paragraphs 73–93 appears in Victor AJ's majority judgment.

The Lean type is renamed `MahlanguJaftaDissentClaimBasis`; the declarations explicitly identify the dissent. The case-law register now records separate pinpoints and limitations. The validator requires the dissent attribution. The route-specific proposition remains available for analysis, but it is not treated as binding majority ratio.

### 8.2 *Daniels*: paragraphs 158–159 are Jafta J's dissent

The same opinion-level audit corrects the previous treatment of *Daniels*. Madlanga J's majority reasoning at paragraphs 38–41 treats section 8(2) horizontal application as contextual. It weighs the nature, history and purpose of the right, the potential for private invasion, the risk of negating the right's essential content, and the nature of the duty. A positive duty is relevant but not dispositive; the majority does not categorically exclude positive obligations on private actors.

Paragraphs 158–159, which state that equality is horizontally enforceable and that section 9(4)'s private-person duty is negative, are in Jafta J's dissent (paragraphs 156–162). The prior model incorrectly presented those paragraphs as the Court's undifferentiated holding.

The code now separates `DanielsMadlangaMajorityHorizontalApplication` from `DanielsJaftaDissentHorizontalEqualityPrinciple`. The majority model captures the contextual section 8(2) factors. The dissent model preserves the narrower negative-duty-only view without elevating it to the controlling majority position. Section 9(4)'s express negative prohibition is independently grounded in its own text.

### 8.3 Actor capacity: section 9(3) and section 9(4) are not exclusive actor labels

The prior `DiscriminationActor` enum forced every actor into either `state` or `nonStatePerson`, and `prohibitionSource` returned exactly one subsection. That was too rigid for the text: section 9(3) addresses the State, while section 9(4) says “No person”. The model now records State capacity, natural-person status, juristic-person status, section 9(4) person classification and section 8(2) applicability as separate inputs.

`DiscriminationClaim.prohibitionSources` can represent both constitutional routes for one actor where the legal classification supports both. This is a modelling correction, not a holding that every organ of state or public entity necessarily falls within section 9(4)'s “person” category. That interpretive question remains open to authority-based resolution.

### 8.4 PEPUDA source currency

The South African Government's official Act page currently identifies PEPUDA as Act 4 of 2000, lists the amendments including the Judicial Matters Amendment Act 15 of 2023, and links to a consolidated text updated to 3 April 2024. The official page is useful provenance, but the consolidated text is not current through the review date of 23 December 2026. No later amendment was identified in the official listing checked for this tranche, but the page's update date does not prove the absence of a later Gazette, commencement notice or amendment. The model therefore remains expressly non-current-law-complete.

Sources: [Official Act page](https://www.gov.za/documents/promotion-equality-and-prevention-unfair-discrimination-act); [Mahlangu judgment](https://www3.saflii.org/za/cases/ZACC/2020/24.html); [Daniels judgment](https://www3.saflii.org/za/cases/ZACC/2017/13.html).

### 8.5 Acceptance position

The register now separates majority and dissenting propositions for both *Mahlangu* and *Daniels*. The validator checks those attributions. The five Section 9 audit records and queue entries now point to the corrected declarations. All five remain PARTIAL / HISTORICAL_SOURCE_ONLY. The next acceptance gate is a fresh complete Lean build and all configured repository guards; no pass is claimed before the workflow completes.


## 9. *King*: majority and concurrence on statutory subsidiarity

The opinion-level audit of *King* requires more than the earlier section 36 qualification. The reported judgment identifies Mhlantla J's minority at paragraphs 1–88, Jafta J's majority at paragraphs 89–163, and Victor AJ's separate concurrence at paragraphs 164–246.

Jafta J's majority at paragraph 41 states that the Equality Act does not codify the common-law public-policy standard or the limits of freedom of testation, and that the common-law route is not barred merely because the Equality Act gives effect to section 9. This is specific to the common-law public-policy challenge to a testamentary provision; it is not a general permission to evade a statutory cause of action.

Victor AJ's concurrence at paragraphs 191–200 takes a distinct approach: for private equality conduct, the Equality Act is the benchmark, and constitutional subsidiarity prevents circumvention where the Act is unchallenged and gives effect to the right. This concurrence must not be folded into Jafta J's majority reasoning.

The Lean model now separates:
- `KingJaftaMajorityCommonLawRoute`: the majority's common-law public-policy route;
- `KingVictorConcurrenceSubsidiarityRoute`: the concurrence's Equality Act benchmark and subsidiarity reasoning;
- `KingSection36Observation`: Jafta J's majority's hypothetical, non-final section 36 caution.

The register and validator require all three model anchors and preserve the opinion limitations. This also qualifies the earlier *Pillay* statutory-route model: a claim brought under the Equality Act must be dealt with under that Act, but *King* does not support a universal proposition that the Act extinguishes every distinct common-law public-policy route.


## 8. Formalisation audit correction — prohibition-source eligibility (23 December 2026)

A source-to-model review identified a defect in the shared generic claim adapter. Before this correction, DiscriminationClaim.prohibited required only that discrimination occurred and was unfair. It did not require that the discriminator fell within either constitutional prohibition route. Consequently, an abstract actor with neither State capacity under section 9(3) nor person status under section 9(4) could satisfy the generic predicate if the two factual/evaluative inputs were supplied.

The adapter now derives its route list from the independent actor-capacity inputs and requires that list to be non-empty before a generic claim can be classified as prohibited. The negative theorem section9_no_prohibition_without_prohibition_source states the general constraint, while section9_claim_without_actor_route_is_not_prohibited supplies a concrete witness with discrimination and unfairness inputs true but neither actor route present. The listed-ground conversion theorem is correspondingly conditional on an applicable route: section 9(5)'s unfairness presumption does not itself create the actor/source jurisdiction for a prohibition.

This is a formalisation correction, not a new legal proposition. It makes the generic adapter respect the source structure already represented by sections 9(3) and 9(4). It does not resolve the meaning of "person", the possible overlap between State and person capacities, or whether a real actor falls within either category. The specialised Section9ThreeStateClaim and Section9FourPersonClaim models remain separately typed route-specific representations.

The five Section 9 clause audit rows, targeted review-log declaration anchors, remediation queue, selected theorem-dependency guard and existing ontology mapping were updated. All five rows remain PARTIAL / HISTORICAL_SOURCE_ONLY and all five remediation items remain OPEN.

**Verification status:** full Lean CI passed on the final code and documentation commit `209b81ccaa059ef90a6755ffeb5a8460c24097b1` (run [51191042169](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51191042169)). All 37 Lean targets and configured repository guards passed, including the Section 9 review log, Chapter 2 clause audit, theorem-dependency guard, ontology validator and remediation-queue parity. The preceding CI failures exposed and led to correction of a proof projection mismatch, a missing documentation anchor and a missing concrete negative-test guard. CI acceptance verifies the encoded artefacts; it does not establish legal correctness or close the five Section 9 clause audits.


## 10. Section 9(1)–(2) semantic formalisation audit (23 December 2026)

### 10.1 Section 9(1): three independent guarantees

The source says everyone is equal before the law and has the right to equal protection and benefit of the law. The existing model already carried three distinct predicates and universal projection theorems, but its so-called distinct-limb theorem merely unfolded a conjunction. That was insufficient to test non-substitutability. Three concrete counterexample theorems now show that each limb can hold while the other two fail. The universal projection theorems remain, and the clause audit expressly distinguishes formal scope from the unresolved substantive meaning of each guarantee.

### 10.2 Section 9(2): normative inclusion versus achieved enjoyment

The first sentence is now represented as a normative inclusion: full and equal enjoyment of every right and freedom forms part of equality's content. It is no longer modelled as an implication that requires factual full and equal enjoyment as a precondition for inclusion. A negative witness proves that the normative inclusion can hold while actual enjoyment is not established. This avoids turning the content of the right into a factual-compliance assertion.

### 10.3 Section 9(2): measure beneficiaries, form, qualification and permission

The earlier beneficiary-kind enum was unused by the qualification predicate. It is replaced with an operative parameterised beneficiary type: either one person or a non-empty category of persons. Measure form is explicitly either legislative or another measure. For each target beneficiary, the model requires both disadvantage arising from unfair discrimination and that the person falls within the measure's design to protect or advance.

Qualification, constitutional permission and actual adoption are now distinct. The measure's qualification predicate is its beneficiary-specific design/disadvantage proof; a separate permission proposition follows through an explicit permission rule; actual adoption is represented independently. Separate witnesses establish that a category may contain multiple persons, an individual beneficiary contains only the named person, and a qualifying, permitted measure need not actually be adopted. The redundant stored qualification proof was removed: qualification is derived directly from the beneficiary, disadvantage and design predicates. This preserves the permissive 'may be taken' modality and does not turn it into an obligation to adopt every qualifying measure.

The Van Heerden internal three-limb assessment remains separate from the bare textual model. It continues to require the disadvantaged target, protective/advancement design and reasonable likelihood of promoting equality; strict necessity remains outside that test. Neither the text model nor the doctrinal model establishes that a real measure satisfies those conditions without evidence.

### 10.4 Traceability and remaining limits

The Section 9(1) and 9(2) clause-audit rows, review-log anchors, remediation queue and theorem-dependency guard were updated. The new negative and distinction witnesses are guarded by CI. Both rows remain PARTIAL / HISTORICAL_SOURCE_ONLY and OPEN. Outstanding work includes the substantive meaning and application of each equality guarantee; validation of the person and rights/freedoms domains; evidence that real beneficiaries meet the disadvantage and design criteria; the contextual Van Heerden effects assessment; and remedies, section 36 and current-law application. No authority corpus was expanded.

**Verification:** full Lean CI passed on commit `00912c2b64858d9e551a6a24ad31ee1d50a5045f` (run [51250835852](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51250835852)). All 37 Lean targets compiled and all configured source, coverage, ontology, review-log, Chapter 2 audit, remediation-queue and repository guards passed. The paired deployment pre-check passed, but the actual deployment job was skipped; no deployment is claimed. The audit remains semantically partial and is not a legal-completeness certification.


## 11. Section 9(3) formalisation audit — 23 December 2026

The pinned clause says that the State may not unfairly discriminate directly or indirectly against anyone on one or more grounds, including the listed grounds. The existing model had a direct/indirect mode, a non-empty ground list and an open-ended ground constructor. The audit found that `discriminationOccurred` was nevertheless an unconstrained proposition, not linked to the pleaded grounds. A claim could therefore assert discrimination without a qualifying ground assessment.

The revised `Section9ThreeStateClaim` carries a `HarksenGroundAssessment` for each pleaded ground. `assessmentsMatchGrounds` requires exact correspondence between the assessment-ground list and the pleaded grounds. `discriminationOccurred` is derived from at least one assessment that satisfies the listed-ground or analogous-ground test. The analogous-ground test retains the dignity/comparable-serious-impact threshold. The new proofs establish matching assessment coverage, the requirement for a qualifying assessment, representability of both direct and indirect modes, and a negative example where an unlisted attribute fails the objective threshold.

Unfairness remains a separate evaluative proposition. Section 9(5)'s listed-ground presumption remains separately modelled and is not yet integrated into this State-claim type. The dedicated State rule supplies a claim for every person, but does not classify real institutions or prove real-world conduct. Evidence of differentiation, analogous-ground qualification and unfairness remains external.

The Section 9(3) audit row, review-log anchors, remediation-queue mirror, theorem-dependency documentation and CI guard were updated. No authority corpus or subject matter was expanded. All five Section 9 rows remain PARTIAL / HISTORICAL_SOURCE_ONLY and OPEN.

**Verification:** full Lean CI passed on commit `9f9978c0c8dcd0c0dece058a22270ae98f6e6aec` (run [51253043791](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51253043791)). All 37 Lean targets compiled; the review-log, Chapter 2 audit, theorem-dependency and remediation-queue guards passed. The deployment pre-check passed, but the actual deployment job was skipped. This verifies the checked artefacts, not the completeness of the substantive discrimination or unfairness law.
