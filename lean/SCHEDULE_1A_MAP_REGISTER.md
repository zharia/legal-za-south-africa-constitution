# Schedule 1A map-sheet register

**Status:** the legal map-sheet index is complete; machine-usable vector geometry has not been validated.

Section 103(2) provides that provincial geographical areas comprise the sum of the indicated areas reflected in the maps referred to in Schedule 1A. The Schedule 1A list is therefore a legal source chain, not merely a convenient map gallery.

## Current operative map references

`SCHEDULE_1A_MAP_REGISTER.tsv` records all **52 operative map references** across the nine provinces. It identifies the province, map number, operative notice/schedule, Gazette reference and amendment provenance. The list follows the current Schedule 1A after the Twelfth, Thirteenth and Sixteenth Amendments.

| Province | Operative map references | Count |
|---|---|---:|
| Eastern Cape | Notice 1998 of 2005: Schedule 1 map 3; Schedule 2 maps 6–11 | 7 |
| Free State | Notice 1998 of 2005: Schedule 2 maps 12–16 | 5 |
| Gauteng | Notice 1490 of 2008: map 4; Notice 1998 of 2005: Schedule 2 maps 17–21 | 6 |
| KwaZulu-Natal | Notice 1998 of 2005: Schedule 2 maps 22–32 | 11 |
| Limpopo | Notice 1998 of 2005: Schedule 2 maps 33–37 | 5 |
| Mpumalanga | Notice 1998 of 2005: Schedule 2 maps 38–40 | 3 |
| Northern Cape | Notice 1998 of 2005: Schedule 2 maps 41–45 | 5 |
| North West | Notice 1490 of 2008: map 5; Notice 1998 of 2005: Schedule 2 maps 46–48 | 4 |
| Western Cape | Notice 1998 of 2005: Schedule 2 maps 49–54 | 6 |
| **Total** | | **52** |

## Amendment history

- **Twelfth Amendment Act of 2005:** inserted Schedule 1A, based on the maps republished in Notice 1998 of 2005 (Government Gazette 28189, 31 October 2005).
- **Thirteenth Amendment Act 23 of 2007:** substituted the Eastern Cape and KwaZulu-Natal map determinations.
- **Sixteenth Amendment Act of 2009:** substituted the Gauteng and North West map references with map 4 and map 5 in Notice 1490 of 2008 (Government Gazette 31663, 28 November 2008).

The operative reference is the amended Schedule 1A reference, not the superseded map 4/map 5 references in the 2005 notice. The register records the operative map chain and the relevant amendment history.

## Source hierarchy and limitations

1. **Constitution and amendments:** Schedule 1A as amended, read with section 103(2), is the controlling constitutional source.
2. **Gazette map notices:** Notice 1998 of 2005 and Notice 1490 of 2008 are the map instruments incorporated by Schedule 1A.
3. **Secondary GIS layers:** later MDB/Stats SA datasets may assist with comparison and quality control, but do not replace the Gazette map sheets or prove the legal boundary at the relevant historical date.

The Municipal Demarcation Board states that it has no mandate to demarcate provincial boundaries; provincial boundary changes are a constitutional-amendment competence. The Board's current municipal-boundary GIS should therefore not be represented as the constitutional source itself.

## Validation

`scripts/check-schedule1a-map-register.py` checks:

- exactly 52 operative references;
- coverage of all nine provinces and the map-number ranges listed above;
- no duplicate province/map pair;
- a source reference for every map; and
- the amended Notice 1490 of 2008 references for Gauteng map 4 and North West map 5.

This guard validates the **index**, not the geometry. Every map remains marked `RASTER_SOURCE_IDENTIFIED_VECTOR_GEOMETRY_NOT_YET_VALIDATED`. No polygon has been digitised or asserted as a certified legal boundary. The remaining GIS work is to obtain the underlying map sheets at adequate resolution, digitise their boundary linework with georeferencing metadata, compare the resulting polygons to the official map depictions, and obtain authoritative review before treating the geometry as legally reliable.

## Primary sources

- [Constitution of the Republic of South Africa — official Justice portal](https://www.justice.gov.za/constitution/)
- [Twelfth Amendment Act of 2005, GG 28364](https://www.justice.gov.za/legislation/acts/const12th-2005gg.pdf)
- [Thirteenth Amendment Act 23 of 2007, GG 30597](https://www.justice.gov.za/legislation/acts/const13th-2007gg.pdf)
- [Sixteenth Amendment Act of 2009, GG 32065](https://www.justice.gov.za/legislation/acts/const16th_2009gg.pdf)
- [Notice 1998 of 2005, GG 28189 — map sheets](https://www.gov.za/sites/default/files/gcis_document/201409/28189-p-8-130.pdf)
- [Municipal Demarcation Board — municipal boundaries and institutional mandate](https://www.demarcation.org.za/municipal-boundaries/)
