# EXCLUDED FROM CONSTITUTIONAL FORMALISATION

Preserved for provenance only. This historical research artefact is not an admissible source, active model, ontology mapping, proof premise, CI input or completion criterion.

Original path: `lean/SCHEDULE6_HISTORICAL_SOURCE.md`.

---

# Schedule 6 — historical electoral formula source audit

**Status:** source identified; selected formulas transcribed; full Schedule 6 audit remains incomplete.

## Primary historical source

The Department of Justice and Constitutional Development hosts the official English text of the Interim Constitution of 1993:

- [Constitution of the Republic of South Africa, Act 200 of 1993 (official DOJ PDF)](https://www.justice.gov.za/legislation/constitution/history/interim/interim.pdf)
- Schedule 2, *System for Election of National Assembly and Provincial Legislatures*, printed pages 124–128 (PDF pages 124–128).

This is a historical source. It is not the current electoral system. Its relevance here is that Schedule 6 to the 1996 Constitution preserves and amends specified provisions of the repealed Constitution for the transitional electoral arrangements.

## Amendment chain

The 1996 Constitution's Schedule 6 Annexure A makes targeted changes to the 1993 Schedule 2:

| 1996 Annexure A provision | Effect on 1993 Schedule 2 |
|---|---|
| Item 4 | Changes the lead-in to item 5 to allocate seats referred to in new item 2(a) per region. |
| Item 5 | Changes item 6's lead-in to allocate new item 2(b) seats nationally and replaces item 6(a)'s national quota formula. |
| Item 6 | Replaces only item 7(3)(b), the denominator portion of the national recalculation formula. |
| Item 7 | Replaces item 10 with the number of seats in each provincial legislature as determined under section 105 of the 1996 Constitution. |

The replacement of item 7(3)(b) does **not** repeal item 7(3)(c). The pre-existing paragraph (c), which adds one after division while disregarding fractions, remains part of the amended-quota calculation. The same structure appears in regional recalculation under item 7(2)(b)–(c).

## Formula transcription

For non-negative integer vote and seat inputs within the source formula's valid domain, the quota expressions are represented with integer division (fractional parts discarded) followed by the prescribed increment:

| Formula | Source |
|---|---|
| Regional quota: \(\lfloor V_r/(S_r+1)\rfloor+1\) | 1993 Schedule 2 item 5(a)–(b) |
| Regional amended quota: \(\lfloor(V_r-V_f)/(S_r+1-S_f)\rfloor+1\) | 1993 Schedule 2 item 7(2)(b)–(c) |
| National quota: \(\lfloor V_n/(S_n+1)\rfloor+1\) | 1996 Annexure A item 5(b), replacing 1993 Schedule 2 item 6(a) |
| National amended quota: \(\lfloor(V_n-V_f)/(S_n+1-S_f)\rfloor+1\) | 1996 Annexure A item 6 replaces item 7(3)(b); retained 1993 item 7(3)(c) supplies the final increment |

The Lean definitions are in `SouthAfricaConstitution/Schedules.lean`:
- `schedule6RegionalVoteQuota`
- `schedule6AmendedRegionalVoteQuota`
- `schedule6NationalVoteQuota`
- `schedule6AmendedVoteQuota`

Regression theorems check representative arithmetic, including the retained post-division increment for the amended national quota.

The Lean structures `Schedule6AnnexureAQuota` and `Schedule6AnnexureARegionalRecalculation` also connect the forfeiting party's provisional allocation, the number of seats forfeited and its final allocation. They require the final allocation to equal provisional seats minus forfeited seats, constrain the final allocation to the relevant Assembly/region, and explicitly exclude the forfeiting party from the recalculation.

## Remaining source and model work

- Complete the end-to-end allocation chain: base-seat calculation, surplus award ordering, provisional totals, list-size forfeiture, recalculation, final allocation and repetition until all seats are allocated. Quotient/surplus calculations and the forfeiting-party final-seat relation are represented, but the complete iterative allocation process is not yet formalised.
- Audit the remaining old Schedule 2 items as preserved/amended by Schedule 6 Annexure A, including provincial legislature quota and recalculation under old items 13–14.
- Validate every formula's input domain explicitly; natural-number subtraction must not silently stand in for a legally impossible or undefined input.
- Model the complete temporal operation of Schedule 6, distinguishing expired transition rules from provisions with continuing effect.
- Complete Annexures B–D and the associated transitional cross-references.

No formula in this file should be interpreted as describing the current proportional-representation system. Independent legal review and a complete instrument-level amendment audit remain outstanding.
