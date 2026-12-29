# DOR graph data — Claude layer (December 29, 2026)

Companion to `dor-model-feed.json` and `dor-relational-graph.json`. Every figure here is public record; the consumer node carries only the dates of the records requests and the January 12, 2027 meeting.

## Files

| File | What it is |
|---|---|
| `dor-graph-money-authority-pressure.json` | Claude's graph: 30 nodes, 46 edges. Each node has `his_id` (the matching id in `dor-relational-graph.json`), facts, evidence tag and the hand-laid x,y. Each edge has `kind` (money, authority, pressure, unknown), label and tag. |
| `dor-graph-merged.json` | Union of the feed graph (28 nodes, 19 edges) and the Claude graph. Feed ids are kept where the two overlap; Claude-only nodes are prefixed `C_`. 39 nodes, 69 edges. `id_map` joins the two. |
| `dor-graph-merged.cypher` | Neo4j import of the merged graph (MERGE on `Entity.id`; relationship type = relation; properties kind, status, origin). |
| `dor-graph-nodes.csv`, `dor-graph-links.csv` | Flat tables of the Claude graph. |
| `dor-graph-lucid-import.json` | Lucid Standard Import of the Claude graph (two pages: diagram and link table). |
| `dor-relational-graph.html` | Self-contained interactive page (click a box to light up its edges). |
| `dor-accountability-metrics.csv` | 45 metric rows with source and tag. |
| `dor-money-and-disputes-by-year.csv` | Federal award, reallotment asked/received, General Fund, hearings and CAP counts by year. |
| `dor-disputes-by-issue.csv` | RSA-227 problem categories. |
| `dor-consumers-served-san-diego-county-2014-2024.csv` | CHHS open data: consumers served by county, SFY 2014–2024. |

## Tags

CONFIRMED = document in hand, cited. PROBABLE = strong support, source named. UNVERIFIED = lead only. DO NOT USE = contradicted by a primary source. Discrepancies between sources are leads, not findings.

## Crosscheck against the feed and the investigation brief

1. **$725.6M federal, 2025-26.** Schedule 9 of the 2026 Budget Act shows federal funds of $465.8M (actual 2024-25), $725.6M (estimated 2025-26) and $477.8M (estimated 2026-27). The 2025-26 jump matches the Section 28.00 +$250M federal spending *authority* (the feed's `fy2025_26_federal_authority_swing_usd` agrees). It is not cash RSA sent: reallotment received for FFY 2025 was $64.0M. Actual 2025-26 spending arrives with the January 10, 2027 Governor's Budget.
2. **$580.9M total, 2026-27.** Matches the 5160 budget detail (477.836 + 84.691 + 11.380 + 3.667 + 3.361). The brief cites "RSA-17 / state budget"; the source is the state budget. RSA-17 has not been obtained.
3. **"Hearing requests rose 3.8x, 2021–2025."** The ledger series from RSA-722 is 65 (FY 2020) to 128 (FY 2025), about 2x. Check the RSA-722 table year by year before this number is used anywhere.
4. **"$0 of unspent federal funds returned to RSA."** The dataset's own `public_records_targets` lists RSA-17 as `not_obtained`. Tag UNVERIFIED until RSA-17 is in hand. For context, California is a net *receiver* of reallotment: asked $60M/$70M/$100M and got $29.3M/$64.0M/$40.3M in FFY 2024–2026 (RSA reallotment table; the RSA award pages still show $0 for those years, a discrepancy to ask RSA about).
5. **$2,185.50 stipend figure.** The feed tags it `unverified`; the brief lists it as CONFIRMED. Use the feed's tag until the payment log is reconciled line by line.
6. **Names not on the primary source.** Carol Asch (VR Employment) and Debra Cooper (CalHHS assistant secretary) do not appear on DOR's executive team page or the CalHHS org chart updated October 1, 2026. DO NOT USE.
7. **$66M one-time General Fund, 2026-27.** Not in the Schedule 9 General Fund line at the June Budget Act ($84.7M). The second package dates it to August 2026. Check the November 2026 Assembly floor report.
8. **`mark_merkel_sanctions`.** The feed's own uncertainties say no verified record establishes this person's identity or role. Keep unidentified private individuals out of the data.
9. **Executive names.** The feed, the second package and the Claude graph agree on all ten DOR executives (DOR executive team page, December 2026).
