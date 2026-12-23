# Section 12 — cross-clause integration review

**Date:** 23 December 2026  
**Status:** first structural cross-review recorded; no Section 12 clause status promoted. All relevant Chapter 2 clause rows remain `PARTIAL / HISTORICAL_SOURCE_ONLY`.

## Purpose and scope

This review checks that the Section 12 models do not collapse distinct constitutional routes into one another. It covers sections 7, 8, 35, 36, 37, 38, 39 and, for police-specific positive protection, section 205(3). It is an integration audit, not a complete doctrinal opinion or source-currency certification.

## 1. Section 7(2): State duties

Section 7(2) separately identifies the duties to respect, protect, promote and fulfil. The repository's `StateDuty` catalogue correctly distinguishes respect as negative and protect/promote/fulfil as positive, while leaving content right- and context-specific.

**Section 12 interaction**
- Section 12(1)(c)'s positive protection against private violence is a concrete application of the State's protective obligation, read with the right itself.
- Direct State non-infliction and positive State protection against a third party are different routes.
- The positive-protection record now explicitly records whether the section 7(2) protect duty has been considered.

**Boundary:** section 7(2) does not itself turn every private person into a State duty-bearer. Horizontal application remains governed by section 8(2).

## 2. Section 8(1)–(2): institutional and horizontal application

The existing model:
- binds law and the named public institutional classes under section 8(1);
- recognises private natural and juristic persons under section 8(2);
- requires the nature of the right and duty to be considered; and
- avoids assuming that every private person is bound in every matter or to the same extent.

The Section 12(1)(c) non-infliction route requires the relevant section 8(1) or section 8(2) route. The positive State-protection assessment is separate: the perpetrator may be private while the alleged omission is that of a State institution.

**Outstanding integration:** the generic section 8(2) applicability assessment is not yet connected by a theorem to every Section 12 private-perpetrator fact pattern. The nature-of-right/nature-of-duty analysis and the extent of horizontal application remain legal inputs. Do not import a majority/dissent proposition from *Daniels* (a section 9 case) as a settled section 12 rule.

## 3. Section 35: arrest, detention and accused-person safeguards

Sections 12(1)(a) and 12(1)(b) are not substitutes for section 35:
- section 12(1)(a) protects against arbitrary deprivation of freedom;
- section 12(1)(b) protects against detention without trial;
- section 35 supplies distinct rights concerning arrest, detention and fair-trial process.

The model already keeps the substantive and procedural facets of section 12(1)(a) separate and does not equate pre-trial custody with detention without trial merely because trial has not concluded. It records section 35 safeguards as a separate assessment dimension.

**Outstanding integration:** a section 35 safeguard (or court order) must not be treated as automatically proving substantive just cause under section 12(1)(a), nor as resolving the legal characterisation under section 12(1)(b). Conversely, a section 12 finding does not mechanically determine every section 35 issue.

Section 37 emergency-detention safeguards are a separate regime and must not be merged with ordinary section 35 protections.

## 4. Section 36: limitations

The repository's general `LimitationAssessment` records:
- a law of general application;
- an open and democratic society based on human dignity, equality and freedom;
- reasonableness and justifiability; and
- the relevant section 36(1) factors actually taken into account.

The five listed factors are not five automatic hurdles in every case. The model correctly preserves the constitutional word "including" and permits additional relevant factors.

**Section 12 interaction**
- The Section 12(2)(b) assessment keeps a lawful basis separate from section 36 justification.
- The Section 12(2)(a) and (b) structures now carry a typed `LimitationAssessment` instance and derive the justification predicate from `LimitationAssessment.permitted`. This prevents a free-standing boolean from bypassing the general section 36 structure. The typed link does not itself determine which factors are relevant or whether the facts satisfy the assessment.
- Section 12(2)(a)'s minority three-part formulation keeps its interference inquiry distinct from the subsequent limitation/justification question.

**Remaining work:** identify the applicable limitation route and evidence in each case; do not assume that every factual interference is a limitation by a law of general application or that all five listed factors are invariably relevant. The typed model link is structural, not a completed legal assessment.

## 5. Section 37: emergency derogation and non-derogable extents

The detailed model maps exactly three Section 12 extents in section 37(5):
- section 12(1)(d): freedom from torture;
- section 12(1)(e): freedom from cruel, inhuman or degrading treatment or punishment; and
- section 12(2)(c): protection against medical or scientific experimentation without informed consent.

The mapping deliberately does not mark all of section 12, section 12(1)(a)–(c), or section 12(2)(a)–(b) as non-derogable.

**Interpretive boundary:** non-derogability under section 37(5) concerns derogation in a state of emergency. It must not be paraphrased as a conclusion that the right is absolute or incapable of any limitation under the ordinary section 36 framework. The two provisions address different questions.

Sections 37(6)–(8) separately model emergency detention safeguards, repeated review, re-detention and the narrow international-armed-conflict substitution rule. Those safeguards are not ordinary section 35 rights.

## 6. Section 38: remedies

The repository separately models standing and appropriate relief under section 38. A constitutional infringement does not itself dictate damages as the only remedy.

For Section 12(1)(c), possible routes must remain distinct:
- public-law relief (including interdict, mandamus or appropriate structural relief where justified);
- delictual damages, requiring the relevant private-law elements;
- vicarious liability; and
- statutory or other accountability mechanisms.

The Section 12(1)(c) damages route separately records wrongfulness, negligence/fault, damage and causation in addition to the public-law duty/breach. A new typed `Section12PositiveProtectionRemedyAssessment` links public-law relief to the section 38 `Section38RemedyAssessment` necessity-and-tailoring test, while preserving delictual damages as a separate route. A proof witness shows that appropriate public-law relief does not itself imply damages liability. Alternative remedies/accountability remain part of the contextual review.

## 7. Section 39: interpretation and common-law development

The existing model correctly records that:
- section 39(1)(a) requires promotion of the values of an open and democratic society based on dignity, equality and freedom;
- section 39(1)(b) requires consideration of international law;
- section 39(1)(c) makes foreign-law consideration permissive; and
- section 39(2) governs interpretation of legislation and development of common or customary law.

*Carmichele* is a central example of section 39(2)'s role in developing the common law of delict in light of constitutional duties. The Section 12(1)(c) positive-protection assessment now records whether section 39(2) common-law development is implicated.

**Outstanding integration:** the model records that the issue was considered, but does not derive a specific common-law duty or wrongfulness outcome from section 39(2). That remains a judicial/legal determination.

## 8. Section 205(3): police mandate

Section 205(3) gives the police service constitutional objects including preventing, combating and investigating crime and protecting and securing inhabitants and their property. It is a specific institutional mandate, not a universal mandate for every State body.

The Section 12(1)(c) assessment now records whether section 205(3)'s applicability has been considered. *Van Eeden*, *F*, and *AK* are relevant police-protection authorities; *Rail Commuters Action Group* and *Mashongwa* show that positive protection can also arise from other institutional and statutory functions.

## 9. Model-level findings and remaining integration work

| Interface | Present treatment | Remaining issue |
|---|---|---|
| 7(2) ↔ 12(1)(c) | Separate positive State protection; explicit consideration flag | No case-specific duty derived automatically |
| 8(1)–(2) ↔ 12(1)(c) | Actor route requires relevant binding route | Connect contextual horizontal applicability to particular fact patterns |
| 35 ↔ 12(1)(a)–(b) | Distinct rights and safeguards recorded | No automatic inference from remand/order/safeguard to substantive lawfulness |
| 36 ↔ 12(2)(a)–(b) | Justification separate from interference | Typed link to full limitation assessment remains open |
| 37(5) ↔ 12 | Exact three-extent mapping proved | Preserve emergency derogation vs ordinary limitation distinction |
| 38 ↔ 12(1)(c) | Remedies and delictual elements separately modelled | Map public-law and private-law remedies to fact-sensitive routes |
| 39(1)–(2) ↔ 12(1)(c) | Interpretation duties and development task modelled | No automatic duty/wrongfulness conclusion |
| 205(3) ↔ 12(1)(c) | Applicability explicitly assessed | Police-specific mandate must not be generalised to all State actors |

## 10. Next work

1. Add a typed section 36 limitation-assessment link for Section 12(2)(b), and consider the same interface for other Section 12 limitation routes.
2. Add targeted theorem guards for the non-equivalence of sections 12(1)(a)/(b) and section 35 safeguards.
3. Complete source and fact-sensitive mapping of section 38 remedies to the Section 12 positive-duty route; the typed necessity/tailoring link is now in place, without assuming damages are the default remedy.
4. Complete section 8(2) horizontal-application review for private violence fact patterns.
5. Reconcile the source and commencement position for all statutory interfaces before any clause is promoted.
6. Keep all Section 12 statuses PARTIAL / HISTORICAL_SOURCE_ONLY until independent legal review.
