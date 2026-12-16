# Incremental sync

How to keep an up-to-date copy: load everything once, then fetch only the changes.

1. **First load:** `GET /v1/data/tenders?limit=500`, then follow `next_cursor` while `has_more` is true. Save the last `next_cursor`.
2. **Every 10 minutes:** `GET /v1/data/tenders?cursor=…&status=any&limit=500`, again while `has_more`. Upsert rows by `id`: a tender that changed comes again with its new state, e.g. `closed_by_deadline`. Save the new `next_cursor`.
3. **`status=any`** so that closed and cancelled tenders also come through as changes. Rows you never had that are no longer open can be skipped.

No gaps and no duplicates: a change that is still being written is held back until it is committed, so the cursor never jumps over it. If a request breaks off, repeat it with the same cursor.

Working scripts: [curl](../examples/curl/sync.sh), [Python](../examples/python/sync.py), [JavaScript](../examples/javascript/sync.mjs).

## Purchases under Prozorro frameworks

Purchases of chosen frameworks, for example twice a day:

```
GET /v1/data/tenders?framework=UA-F-2021-09-09-000001-b&procedure=priceQuotation&status=any
```

From the second run on, send the saved `cursor`; the loop is the same as above. A first pull without a cursor returns every purchase of the framework that Radar holds.

Every row has `frameworks` (in the CSV a column of the same name). For a price quotation each item also carries:

| Field | CSV column | What it is |
|---|---|---|
| `catalog_profile` | `item_profiles` | The Prozorro Market catalogue position the buyer picked. |
| `catalog_category` | `item_categories` | Its catalogue category (sometimes the buyer picks only the category). |
| `catalog_products` | `item_products` | The catalogue products a supplier may bid with: the active products of that category that meet the buyer's requirements. Names are comma-separated in the CSV. |

The CSV columns `items`, `item_profiles` and `item_categories` keep the same order. `bid_url` is the tender's page on a bidding platform, where a bid can be submitted right away.

## CSV export

Add `format=csv` and the same rows come as CSV: flat columns, comma-separated, a header row, UTF-8 with BOM (Excel opens it as is). The cursor comes in the `X-Next-Cursor` and `X-Has-More` headers, so the sync works the same way.

Working scripts: [curl](../examples/curl/csv_export.sh), [Python](../examples/python/csv_export.py), [JavaScript](../examples/javascript/csv_export.mjs).
