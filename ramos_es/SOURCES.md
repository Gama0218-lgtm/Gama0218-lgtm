# Historical / Identity Data Sources

These are the external archives the `ramos-historical-evidence` and
`ramos-identity-analysis` indices will be populated from. They are
documented here (rather than buried in a script) so the provenance of
every claim-to-source link traces back to a citable, named source.

Linguistic-integrity note: the same rules apply to ingested archival
text — no normalization, lowercasing, or stripping of accents. Spanish
surnames must keep their accents (`Peña`, `Núñez`, `Martínez`); ranks
keep their abbreviations; unit designations keep their punctuation.

## Vietnam Casualty Databases

| Source | URL | Use |
| ------ | --- | --- |
| The Wall — USA (interactive search) | https://www.thewall-usa.com/index.asp#search | Name → service number → unit → date validation |
| Coffelt Database | https://www.coffeltdatabase.org/search.php | Combat-area casualty cross-reference |
| NARA AAD Military Databases | https://www.archives.gov/research/military/veterans/aad.html | DCAS, Combat Area Casualties, POW/MIA, awards |
| Duke Combat Area Casualties Dataset | https://library.duke.edu/data/sources/cac-vietnam | Research-oriented mirror of NARA data |
| Vietnam Veterans Memorial Fund | https://www.vvmf.org/wof-search/ | Memorial wall validation |
| The Virtual Wall | https://www.virtualwall.org/iAlpha.htm | Alphabetical casualty index |

## Hispanic / Latino Military Recognition

| Source | URL | Use |
| ------ | --- | --- |
| CMOHS — Hispanic/Latino Recipients | https://www.cmohs.org/recipients/lists/hispanic-latino-recipients/page/4 | Medal of Honor recipient cross-reference for surname-validation studies |

## Genealogy / Surname Origin

| Source | URL | Use |
| ------ | --- | --- |
| Geneanet | https://en.geneanet.org/create-your-family-tree/ | Supplemental Hispanic-lineage signal; non-definitive on its own |

## Methodology

### Record-level Provenance

Each ingested record carries:

- `source` — keyword identifier (e.g. `coffelt`, `nara_aad`, `vvmf`)
- `source_url` — original record URL
- `source_record_id` — the source's native ID, kept verbatim
- `text_hash` — SHA-256 of the original cited text
- `ingestion_timestamp` — when the record entered our pipeline
- `pipeline_version` — pipeline release identifier

Cross-reference links live in `ramos-citation-network`, where each
claim is connected to the manuscript paragraph (`manuscript_doc_id`)
AND the supporting evidence document (`source_doc_id`). A claim that
contradicts evidence carries `support_relation: "contradicts"` and
the conflicting `source_doc_id` is recorded in `contradiction_with`.

### Ingestion Order

Sources are ingested in a fixed sequence so the highest-authority
record establishes the canonical identity and later sources enrich or
corroborate it.

| Phase | Index target | Sources (in order) | Rationale |
| ----- | ------------ | ------------------ | --------- |
| 1 | `ramos-historical-evidence` | NARA AAD → Duke CAC → Coffelt Database | NARA is the federal record of origin; Duke is a research-formatted mirror; Coffelt adds combat-area context. |
| 2 | `ramos-historical-evidence` | The Wall-USA → VVMF → Virtual Wall | Memorial databases validate name ↔ service-number ↔ panel/line mappings against the federal baseline. |
| 3 | `ramos-identity-analysis` | CMOHS Hispanic/Latino Recipients → Geneanet | CMOHS provides confirmed-identity anchors for surname-validation calibration; Geneanet supplies supplemental lineage signal. |

Within each phase, a source document is only created if no document
with the same `doc_id` (deterministic hash of source + service number
+ surname + date) already exists — the `bulk_ingest.py` idempotency
guarantee.

### Deduplication Across Overlapping Databases

NARA AAD, Duke CAC, and the memorial-wall databases contain substantial
record overlap. The pipeline resolves this through a three-step process:

1. **Canonical key generation.** Each record is hashed on
   `(service_number, surname_normalized, casualty_date)` to produce a
   deterministic `doc_id`. "Normalized" here means ASCII-folded *only
   for matching purposes* — the stored document retains full Unicode
   (Peña stays Peña, Núñez stays Núñez) per the linguistic-integrity
   constraint.
2. **Source-priority merge.** When a later source presents a record
   whose `doc_id` matches an existing document, the pipeline performs
   a field-level merge:
   - NARA AAD fields are authoritative for service number, branch,
     rank, casualty date, and home-of-record state.
   - Memorial databases are authoritative for panel/line/wall-position.
   - Coffelt is authoritative for combat-area designation.
   - Conflicting values are stored in a `conflicts[]` array for manual
     adjudication.
3. **Audit trail.** Every merge event writes a line to a side-car
   `..._merge_audit.jsonl` (one file per ingestion run, written next
   to the input JSON — the same naming pattern used by the manuscript's
   `..._chapter_audit.json`) with the source pair, field(s) affected,
   and resolution (auto-merge vs. flagged-for-review).

### Confidence-Tier Assignment (CB-HSIVF)

Each identity-analysis record receives a confidence tier under the
CB-HSIVF (Convergence-Based Hispanic/Surname Identity Validation
Framework) system:

| Tier | Criteria |
| ---- | -------- |
| **VERIFIED**     | NARA record + CMOHS confirmed recipient + at least one memorial-wall match |
| **CONVERGENT**   | NARA record + BISG posterior ≥ 0.80 + at least one secondary-source corroboration |
| **PROBABLE**     | NARA record + BISG posterior ≥ 0.50 + surname present in Geneanet Hispanic-lineage index |
| **PLAUSIBLE**    | NARA record + BISG posterior ≥ 0.30 OR surname match alone without geographic corroboration |
| **DEMONSTRATION**| Illustrative or pedagogical use only; not counted in population estimates |

Tier assignment is computed by `enrich_metadata.py` during pipeline
Phase 3 and stored in the `confidence_tier` field of
`ramos-identity-analysis`.

### Surname-Validation Workflow

The pipeline links identity-analysis records to BISG classification
(Bayesian Improved Surname Geocoding) through the following chain:

```
NARA surname + home-of-record ZIP
        │
        ▼
   BISG classifier (surname × geography → posterior probability)
        │
        ├──→ posterior ≥ 0.80 → check CMOHS anchor list → VERIFIED or CONVERGENT
        │
        ├──→ posterior 0.50–0.79 → check Geneanet lineage signal → PROBABLE
        │
        ├──→ posterior 0.30–0.49 → flag for manual review → PLAUSIBLE
        │
        └──→ posterior < 0.30   → excluded from Hispanic/Latino estimate
```

CMOHS recipients function as gold-standard anchors: their ethnicity is
independently confirmed, so they calibrate the BISG classifier's
surname-geography interaction for the Vietnam-era population. Geneanet
provides a weaker but still informative signal — presence in
Hispanic-lineage trees elevates confidence but is never sufficient
alone to reach CONVERGENT or VERIFIED.

### Closing Principle

Conclusions are produced by the researcher. The engine produces the
evidence that survives scrutiny.
