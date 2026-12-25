# Preamble source-to-model audit

**Status:** source-bounded textual model expanded; exact-head CI pending.  
**Source:** `en/0-5-preamble.md`, pinned in `SOURCE_MANIFEST.tsv` (SHA-1 `19cc25be59394fd75bf412f705ee5031a6034ce1`).  
**Lean source:** `SouthAfricaConstitution.lean`, namespace `SouthAfricaConstitution`.

## Source spans and model coverage

| Source span | Constitutional content | Lean representation |
|---|---|---|
| Lines 11–19 | The people of South Africa speak; four acknowledgements concerning past injustice, those who suffered for justice and freedom in the land, those who worked to build and develop the country, and belonging/unity in diversity. | `PreamblePeopleDeclaration`, `PreambleAcknowledgement`, `PreambleAcknowledgementDetail`, `preambleAcknowledgements`, `preambleAcknowledgementDetails`. |
| Lines 21–26 | Adoption by the people through freely elected representatives; adoption of this Constitution as the Republic's supreme law; four purpose bullets. | `PreambleAdoption`, `PreamblePurpose`, `PreamblePurposeDetail`, `preamblePurposes`, `preamblePurposeDetailsByGroup`. |
| Lines 28–34 | Seven closing invocations, including the English and multilingual forms. | `PreambleClosingInvocation`, `preambleClosingInvocations`. |

## Completeness checks represented in Lean

- Four acknowledgement categories are distinct; their five atomic content details are distinct and separately enumerated. The final acknowledgement is not collapsed: belonging to all who live in South Africa and unity in diversity are separate details.
- The four purpose bullets remain four groups. Their nine atomic components are grouped 2, 3, 2 and 2, with a duplicate-free flattened catalogue.
- The adoption record preserves the people as adopting actor, the freely elected representative route, the adopted constitutional instrument, its supreme-law status, all four purpose groups and all nine purpose details.
- The seven closing invocations are distinct and source-ordered. Their enumeration is descriptive; it does not manufacture an enforceable duty or validity condition.

## Explicit limits

The model records the Preamble's own textual declarations and purposes. It does not decide contested meanings of "the people", "democratic values", "social justice", "fundamental human rights", "equally protected by law", "the potential of each person" or South Africa's "rightful place". Those remain interpretive propositions requiring legal authority and context. The acknowledgements are not factual findings about every present resident, and the closing invocation is not treated as an independently enforceable legal command.

**Completion gate:** exact-head Lean build and repository guards; source-span and declaration-link review; then proceed to the earliest remaining Chapter 1 PARTIAL provision. The Preamble is not certified as legally current or independently reviewed by this audit.
