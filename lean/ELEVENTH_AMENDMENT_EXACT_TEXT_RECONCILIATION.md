# Eleventh Amendment exact-text reconciliation — Act 3 of 2003

**Audit date:** 23 December 2026  
**Primary source:** Government Gazette 24744, 11 April 2003, Act 3 of 2003.  
**Official source:** https://www.justice.gov.za/legislation/acts/const11th-2003gg.pdf

This tranche reconciles the four constitutional targets in sections 1–4 of the Act against the Gazette text and the existing replay/Lean links. Gazette page references below are the printed Gazette page numbers, not PDF viewer page indices.

| Act section | Gazette pages / source lines | Exact constitutional instruction | Replay row | Existing Lean target |
|---|---|---|---|---|
| 1 | p. 3; lines 46–50 | Substitute s 76(4)(b): “envisaged in Chapter 13, and which includes any provision affecting the financial interests of the provincial sphere of government.” The deleted word “affects” and inserted phrase “includes any provision affecting” are explicit amendment notation. | A11-01 | `Parliament.lean`: `Section76Applicability.required`; `section76_chapter13_bill_with_provincial_financial_provision_uses_section76` |
| 2(a)–(c) | pp. 3–4; lines 51–78 | Amend s 100 heading; replace the subsection (1) chapeau so the executive-obligation trigger refers to the Constitution or legislation; replace subsection (2) with written NCOP notice within 14 days, termination on disapproval within 180 days or failure to approve by period-end, and regular NCOP review/recommendations. | A11-02 | `Executive.lean`: `NationalProvincialIntervention.procedurallyValid`; `section100_assumed_responsibility_requires_written_notice_within_14_days`; `section100_intervention_continuing_after_180_days_requires_ncop_approval` |
| 3 | p. 4; lines 79–83 | Substitute s 103(1)(g): “[Northern Province] Limpopo”. | A11-03 | `Provinces.lean`: `Province.limpopo`; `EleventhAmendmentProvinceName`; `eleventh_amendment_renames_northern_province_to_limpopo` |
| 4 | pp. 4–8; lines 84–159 | Substitute the whole of s 139(1)–(8), including ordinary intervention, exceptional dissolution, separate notice/termination controls, budget intervention, recovery plans, seven-day notice, national fallback, and the implementation clause. | A11-04 | `Provinces.lean`: `ProvincialLocalGovernmentIntervention.valid` and the `section139_*` theorem anchors |

## Section 139(5) precision finding

The Gazette text at printed pp. 6–7 (source lines 136–143) establishes two distinct conditions:

1. The recovery-plan dissolution route in s 139(5)(b) applies if the Municipal Council **cannot or does not approve legislative measures**, including a budget or revenue-raising measures, **necessary to give effect to the recovery plan**.
2. If the Council is not dissolved under paragraph (b), s 139(5)(c) permits provincial assumption of recovery-plan implementation only **to the extent that the municipality cannot or does not otherwise implement the recovery plan**.

The previous model used the broader field `municipalityFailsToAdoptRecoveryMeasures` and did not encode the limiting extent condition in paragraph (c). That representation was broader than the enacted text. The model has therefore been narrowed to an explicit `councilCannotOrDoesNotApproveNecessaryRecoveryLegislativeMeasures` trigger and an explicit `recoveryImplementationLimitedToMunicipalInabilityOrNonImplementation` condition.

This is a semantic correction, not merely a naming change. It prevents a general implementation shortfall from being treated as the constitutional trigger for dissolution and prevents the provincial implementation fallback from being modelled as unlimited.

## Scope and remaining work

- The source-to-replay target mapping for all four Eleventh Amendment provisions is now explicit.
- The s 139(5)(b) trigger and s 139(5)(c) extent limitation have been corrected in the Lean structure and are exposed by dedicated Lean theorem anchors.
- This does not establish verbatim equality between every consolidated constitutional clause and the Lean model. The model remains a structured representation of selected conditions, not a source-text encoding.
- Exact clause-by-clause equality checks, source PDF hashes and official-domain commencement-proclamation copies remain outstanding.
- No judicial decisions, commentary, ordinary implementing legislation or subordinate instruments were used.


## Verification — 23 December 2026

The corrected model, proof anchors and aligned A11-04 replay row passed the integrated Lean workflow [51368108271](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368108271) on commit `d4e45f6ca40c5d372973189aefb4f6fa129a534a`. All 37 build jobs completed successfully; the repository guards, including the amendment-register and exact remediation-queue checks, passed. The existing unrelated unused-variable warning in `Rights/Detailed.lean` remains non-fatal. Deployment workflow [51368109503](https://github.com/zharia/legal-za-south-africa-constitution/actions/runs/51368109503) passed its pre-check; the deploy job was skipped because `master` is not an authorised deployment branch. No publication is claimed.
