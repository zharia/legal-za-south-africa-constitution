#!/usr/bin/env python3
"""Validate bounded Constitutional Court authority integration statuses."""

from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "CASE_LAW_REGISTER.tsv"
EXPECTED = {
    "case_name", "neutral_citation", "court", "judgment_date",
    "constitutional_provisions", "pinpoint_paragraphs",
    "proposition_recorded", "primary_source_url", "integration_status",
    "model_link", "limitations",
}


def main() -> None:
    with PATH.open(encoding="utf-8", newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if reader.fieldnames is None or set(reader.fieldnames) != EXPECTED:
            raise SystemExit("Invalid case-law register header")
        rows = list(reader)

    if len(rows) != 35:
        raise SystemExit(f"Expected thirty-five authority records, found {len(rows)}")
    citations = set()
    for line, row in enumerate(rows, start=2):
        if any(not row[field].strip() for field in EXPECTED):
            raise SystemExit(f"Case-law register line {line} has an empty required field")
        if row["court"] != "Constitutional Court":
            raise SystemExit(f"Case-law register line {line} has an unexpected court")
        allowed_statuses = {"INITIAL_REFERENCE_ONLY", "TARGETED_PROPOSITION_MODELLED", "INTERPRETIVE_LINEAGE_MODELLED"}
        if row["integration_status"] not in allowed_statuses:
            raise SystemExit(f"Case-law register line {line} has an unknown integration status")
        if not row["primary_source_url"].startswith("https://"):
            raise SystemExit(f"Case-law register line {line} has an invalid source URL")
        if row["neutral_citation"] in citations:
            raise SystemExit(f"Duplicate neutral citation: {row['neutral_citation']}")
        citations.add(row["neutral_citation"])

    by_citation = {row["neutral_citation"]: row for row in rows}
    eff_2016 = by_citation.get("[2016] ZACC 11")
    if eff_2016 is None or eff_2016["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "section83_binding_public_protector_remedial_action_must_be_obeyed" not in eff_2016["model_link"] or "section83_c_has_no_general_trigger_test" not in eff_2016["model_link"]:
        raise SystemExit("EFF v Speaker section 83(b) and 83(c) propositions must be linked to the bounded model")
    if "not encoded as cumulative elements or a universal trigger test" not in eff_2016["limitations"]:
        raise SystemExit("EFF section 83(c) guideposts must retain their case-specific, non-exhaustive status")
    doctors = by_citation.get("[2006] ZACC 11")
    if doctors is None or "129" not in doctors["pinpoint_paragraphs"]:
        raise SystemExit("Doctors for Life must retain the two-component participation-duty pinpoint")
    hyundai = by_citation.get("[2000] ZACC 12")
    if hyundai is None or hyundai["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "hyundai_prefers_reasonably_available_constitutional_meaning" not in hyundai["model_link"]:
        raise SystemExit("Hyundai section 39(2) interpretive proposition must be linked to its bounded model")
    du_toit = by_citation.get("[2005] ZACC 9")
    if du_toit is None or du_toit["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "section25DoesNotRequireEveryListedFactorInEveryCase" not in du_toit["model_link"]:
        raise SystemExit("Du Toit section 25(3) proposition must be linked to its bounded model")
    recent = by_citation.get("[2026] ZACC 44")
    if recent is None or "Majiedt J" not in recent["pinpoint_paragraphs"] or "Kollapen J" not in recent["pinpoint_paragraphs"]:
        raise SystemExit("The 2026 consolidated public-participation authority must preserve both judgments")
    if "bhf_information_sufficiency_is_subject_matter_specific" not in recent["model_link"] or "bhf_parliament_not_bound_to_adopt_public_submissions" not in recent["model_link"] or "bhf_received_public_submission_must_be_considered" not in recent["model_link"]:
        raise SystemExit("The 2026 unanimous information-sufficiency and no-duty-to-adopt holdings must link to their bounded formalisation")
    if recent["integration_status"] != "TARGETED_PROPOSITION_MODELLED":
        raise SystemExit("The unanimous CCT 251/25 information holding must retain targeted, not full, integration status")
    if "118(1)(a)" not in recent["constitutional_provisions"]:
        raise SystemExit("The 2026 Premier application must retain the provincial-legislature participation provision")
    if "PremierNCOPMajorityAssessment.reasonable" not in recent["model_link"] or "PremierNCOPMinorityAssessment.unreasonable" not in recent["model_link"]:
        raise SystemExit("The 2026 CCT 269/25 majority and minority analyses must have separate formal models")
    if "Majiedt J's first judgment remains minority reasoning" not in recent["limitations"]:
        raise SystemExit("The 2026 register must preserve the binding majority outcome and distinct minority reasoning")
    grootboom = by_citation.get("[2000] ZACC 19")
    if grootboom is None or grootboom["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "GrootboomHousingProgramme.compliant" not in grootboom["model_link"]:
        raise SystemExit("Grootboom housing-programme proposition must be linked to its bounded model")
    tac = by_citation.get("[2002] ZACC 15")
    if tac is None or tac["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "TACMotherToChildTransmissionProgramme.compliant" not in tac["model_link"]:
        raise SystemExit("Treatment Action Campaign proposition must be linked to its bounded model")
    du_toit = by_citation.get("[2005] ZACC 9")
    if du_toit is None or du_toit["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "section25DoesNotRequireEveryListedFactorInEveryCase" not in du_toit["model_link"]:
        raise SystemExit("Du Toit section 25(3) relevance proposition must be linked to its bounded model")
    mazibuko = by_citation.get("[2009] ZACC 28")
    if mazibuko is None or mazibuko["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "MazibukoWaterPolicyAssessment.reasonable" not in mazibuko["model_link"] or "MazibukoJudicialReviewApproach.consistentWithJudgment" not in mazibuko["model_link"]:
        raise SystemExit("Mazibuko section 27 reasonableness and judicial-role propositions must be linked to separate models")
    law_society = by_citation.get("[2018] ZACC 51")
    if law_society is None or law_society["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "section231_no_signature_undermining_existing_access_right" not in law_society["model_link"] or "Cameron and Froneman JJ" not in law_society["limitations"]:
        raise SystemExit("Law Society section 231(1) majority constraint must be linked and separate concurring reasons preserved")
    hsf = by_citation.get("[2014] ZACC 32")
    if hsf is None or hsf["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "HSFInstitutionalIndependenceAssessment.majorityAdequate" not in hsf["model_link"] or "Cameron J" not in hsf["limitations"]:
        raise SystemExit("HSF majority adequate-independence proposition must remain distinct from Cameron J's concurrence")
    glenister = by_citation.get("[2011] ZACC 6")
    if glenister is None or glenister["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "GlenisterSection7Assessment.valid" not in glenister["model_link"] or "glenister_no_valid_assessment_without_international_law_consideration" not in glenister["model_link"]:
        raise SystemExit("Glenister section 7(2) anti-corruption independence proposition must link to its separated mechanism/assessment model")
    juma = by_citation.get("[2011] ZACC 13")
    if juma is None or juma["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "section29_basic_education_is_immediately_realisable" not in juma["model_link"] or "section29_further_education_is_progressively_available_and_accessible" not in juma["model_link"]:
        raise SystemExit("Juma Musjid basic/further education distinction must link to separate realisation modes")
    pridwin = by_citation.get("[2020] ZACC 12")
    if pridwin is None or pridwin["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "pridwin_no_duty_to_establish_or_maintain_independent_school" not in pridwin["model_link"] or "pridwin_voluntary_provider_must_not_diminish_basic_education" not in pridwin["model_link"] or "pridwin_voluntary_provider_has_no_positive_duty_to_continue" not in pridwin["model_link"]:
        raise SystemExit("AB v Pridwin private-school negative-duty distinction must link to its bounded model")
    sonke = by_citation.get("[2020] ZACC 26")
    if sonke is None or sonke["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "StateDuty.polarity" not in sonke["model_link"]:
        raise SystemExit("Sonke section 7(2) duty-polarity proposition must be linked to the model")
    if doctors["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "doctors_for_life_assembly_requires_meaningful_opportunity" not in doctors["model_link"] or "doctors_for_life_ncop_requires_meaningful_opportunity" not in doctors["model_link"]:
        raise SystemExit("Doctors for Life two-part participation proposition must be linked to the model")
    if recent is None or recent["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "bhf_information_sufficiency_is_subject_matter_specific" not in recent["model_link"]:
        raise SystemExit("BHF CCT 251/25 information-threshold proposition must be linked to its model")
    fose = by_citation.get("[1997] ZACC 6")
    if fose is None or fose["integration_status"] != "INTERPRETIVE_LINEAGE_MODELLED" or "Interim Constitution s 7(4)(a)" not in fose["constitutional_provisions"] or "not as a direct interpretation" not in fose["proposition_recorded"] or "Section38RemedyAssessment" not in fose["model_link"]:
        raise SystemExit("Fose must retain its interim-Constitution remedial lineage qualification")
    harksen = by_citation.get("[1997] ZACC 12")
    if harksen is None or harksen["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "HarksenGroundAssessment" not in harksen["model_link"] or "interim Constitution" not in harksen["limitations"]:
        raise SystemExit("Harksen discrimination sequence must be model-linked and retain its interim-Constitution lineage")
    van_heerden = by_citation.get("[2004] ZACC 3")
    if van_heerden is None or van_heerden["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "VanHeerdenSection9TwoAssessment" not in van_heerden["model_link"] or "Moseneke J's main judgment" not in van_heerden["limitations"]:
        raise SystemExit("Van Heerden's three-limb section 9(2) majority test must be model-linked")
    national_coalition = by_citation.get("[1998] ZACC 15")
    if national_coalition is None or national_coalition["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "NationalCoalitionSubstantiveEqualityPrinciple" not in national_coalition["model_link"] or "interim Constitution" not in national_coalition["limitations"]:
        raise SystemExit("National Coalition's substantive-equality proposition must be model-linked and historically qualified")
    mahlangu = by_citation.get("[2020] ZACC 24")
    if mahlangu is None or mahlangu["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "MahlanguJaftaDissentClaimBasis" not in mahlangu["model_link"] or "MahlanguIntersectionalImpactAssessment" not in mahlangu["model_link"] or "Jafta J's dissent" not in mahlangu["limitations"]:
        raise SystemExit("Mahlangu must preserve the majority intersectionality analysis and identify the rationality-route proposition as Jafta J's dissent")
    daniels = by_citation.get("[2017] ZACC 13")
    if daniels is None or "section 8(2)" not in daniels["limitations"].casefold():
        raise SystemExit("Daniels must preserve contextual section 8(2) applicability limits")
    if daniels is None or daniels["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "DanielsMadlangaMajorityHorizontalApplication" not in daniels["model_link"] or "DanielsJaftaDissentHorizontalEqualityPrinciple" not in daniels["model_link"] or "Jafta J's narrower negative-duty-only position is dissenting reasoning" not in daniels["limitations"]:
        raise SystemExit("Daniels majority and dissent must have separate horizontal-application models")
    pillay = by_citation.get("[2007] ZACC 21")
    if pillay is None or pillay["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "PillayEqualityActRoute" not in pillay["model_link"] or "EqualityActSection14Assessment" not in pillay["model_link"]:
        raise SystemExit("Pillay's Equality Act statutory route and fairness framework must be linked")
    king = by_citation.get("[2021] ZACC 4")
    if king is None or king["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or "KingSection36Observation" not in king["model_link"] or "KingJaftaMajorityCommonLawRoute" not in king["model_link"] or "KingVictorConcurrenceSubsidiarityRoute" not in king["model_link"]:
        raise SystemExit("King must preserve the majority common-law route, section 36 caution and separate concurrence subsidiarity model")
    if "hypothetical and expressed as doubt" not in king["limitations"] or "separate concurrence" not in king["limitations"]:
        raise SystemExit("King's section 36 caution and separate Victor AJ concurrence must retain their opinion-level limits")
    chonco = by_citation.get("[2009] ZACC 25")
    if chonco is None or chonco["integration_status"] != "TARGETED_PROPOSITION_MODELLED":
        raise SystemExit("Chonco must retain targeted, bounded integration status")
    if "paras 27–41" not in chonco["pinpoint_paragraphs"] or "reasonably necessary" not in chonco["proposition_recorded"]:
        raise SystemExit("Chonco must preserve the narrow auxiliary-power and assigned-function pinpoints")
    if "Section84PardonDecisionDoctrine" not in chonco["model_link"] or "section84_and_section85_functionary_modes_are_distinct" not in chonco["model_link"]:
        raise SystemExit("Chonco's pardon and Section 84/85 functionary-boundary propositions must link to the model")
    if "no right to a pardon outcome" not in chonco["proposition_recorded"] or "President" not in chonco["proposition_recorded"]:
        raise SystemExit("Chonco's no-entitlement/right-to-decision and presidential responsibility holdings must remain explicit")
    if "not the full judgment" not in chonco["limitations"]:
        raise SystemExit("Chonco must retain a bounded-integration limitation")
    targeted = sum(row["integration_status"] == "TARGETED_PROPOSITION_MODELLED" for row in rows)
    lineage = sum(row["integration_status"] == "INTERPRETIVE_LINEAGE_MODELLED" for row in rows)
    initial = sum(row["integration_status"] == "INITIAL_REFERENCE_ONLY" for row in rows)
    carmichele = by_citation.get("[2001] ZACC 22")
    if carmichele is None or carmichele["integration_status"] != "INITIAL_REFERENCE_ONLY" or "11" not in carmichele["constitutional_provisions"] or "44" not in carmichele["pinpoint_paragraphs"] or "life / protect" not in carmichele["model_link"]:
        raise SystemExit("Carmichele must remain a bounded initial authority pointer for the section 11 protect inquiry")
    dawood = by_citation.get("[2000] ZACC 8")
    if dawood is None or dawood["integration_status"] != "INITIAL_REFERENCE_ONLY" or "10" not in dawood["constitutional_provisions"] or "35" not in dawood["pinpoint_paragraphs"] or "humanDignity / respect" not in dawood["model_link"]:
        raise SystemExit("Dawood must remain a bounded initial authority pointer for the section 10 respect inquiry")
    baloyi = by_citation.get("[1999] ZACC 19")
    if baloyi is None or baloyi["integration_status"] != "INITIAL_REFERENCE_ONLY" or "12(1)(c)" not in baloyi["constitutional_provisions"] or "11" not in baloyi["pinpoint_paragraphs"] or "freedomAndSecurityOfPerson / protect" not in baloyi["model_link"]:
        raise SystemExit("Baloyi must remain a bounded initial authority pointer for the section 12 protect inquiry")
    ab = by_citation.get("[2016] ZACC 43")
    if ab is None or ab["integration_status"] != "INITIAL_REFERENCE_ONLY" or "12(2)" not in ab["constitutional_provisions"] or "Khampepe J (minority) 63–69, especially para 66" not in ab["pinpoint_paragraphs"] or "Nkabinde J (majority) 307–318" not in ab["pinpoint_paragraphs"]:
        raise SystemExit("AB v Minister of Social Development must preserve separate majority/minority section 12(2) pinpoints")
    if "not binding ratio" not in ab["limitations"] or "no section 7(2) duty cell assigned" not in ab["model_link"] or "does not define medical or scientific experiment or informed consent" not in ab["limitations"]:
        raise SystemExit("AB v Minister of Social Development must preserve the minority-only s 12(2)(c) observation and unresolved experiment/consent definitions")
    if "section 12(2)(c)" not in ab["proposition_recorded"] or "majority does not determine the meaning" not in ab["proposition_recorded"]:
        raise SystemExit("AB v Minister of Social Development must distinguish the minority s 12(2)(c) observation from the majority's s 12(2)(a) holding")
    h_fetal = by_citation.get("[2014] ZACC 34")
    if h_fetal is None or h_fetal["integration_status"] != "INITIAL_REFERENCE_ONLY" or "12(2)(a)" not in h_fetal["constitutional_provisions"] or "12(2)(b)" not in h_fetal["constitutional_provisions"] or "59" not in h_fetal["pinpoint_paragraphs"] or "80" not in h_fetal["pinpoint_paragraphs"]:
        raise SystemExit("H v Fetal Assessment Centre must remain a bounded section 12(2)(a)-(b) contextual authority pointer")
    if "no section 7(2) duty cell assigned" not in h_fetal["model_link"] or "not a holding" not in h_fetal["limitations"]:
        raise SystemExit("H v Fetal Assessment Centre must not be represented as a section 7(2) duty or direct section 12 infringement holding")
    section22_authorities = {
        "[2005] ZACC 3": "section22_choice_impairing_regulation_requires_section36",
        "[2017] ZACC 26": "section22_effective_limit_establishes_choice_impact",
        "[2022] ZACC 29": "TradeOccupationProfessionRight",
        "[2023] ZACC 42": "Section22ChoiceImpactEvidence",
        "[2026] ZACC 19": "lean/CURRENT_LAW_SOURCE_AUDIT.md",
    }
    for citation, required_link in section22_authorities.items():
        authority = by_citation.get(citation)
        if authority is None or authority["integration_status"] != "TARGETED_PROPOSITION_MODELLED" or required_link not in authority["model_link"]:
            raise SystemExit(f"Section 22 authority {citation} must retain its bounded model/current-law link")
    if (targeted, lineage, initial) != (27, 1, 7):
        raise SystemExit(f"Unexpected bounded case-law integration counts: {(targeted, lineage, initial)}")
    print(f"Validated {len(rows)} Constitutional Court authority records: {targeted} targeted propositions modelled, {lineage} interpretive-lineage model, {initial} initial references; none is represented as fully integrated.")


if __name__ == "__main__":
    main()
