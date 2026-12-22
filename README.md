# Metadani Tender Radar — data API and MCP server

Tender data from Ukraine and Europe in one format: Prozorro, Ukrainian commercial platforms and company procurement portals, the EU's TED, national portals of France, Poland, Spain, Italy, Bulgaria, Moldova and the United Kingdom, UN and donor procurement.

This repository holds the documentation, the OpenAPI schema and working client examples for the [Metadani](https://metadani.com/en) data API and its MCP server.

Українською: [README.uk.md](README.uk.md)

## What you get

- **One record format for every source.** Number, title, buyer with its company id, CPV, expected value, deadlines in the buyer's time zone and in UTC, status, link to the original.
- **Duplicates merged.** A tender published on several platforms is one record that lists every place it appeared (`also_on`).
- **Incremental sync without gaps.** Results are ordered by `(updated_at, id)`; a cursor never skips a change.
- **JSON or CSV.** The same rows as flat CSV (UTF-8 with BOM, opens in Excel).
- **MCP server.** The same data for AI assistants: search tenders and open one inside a conversation.

Live numbers (sources, open tenders, countries) are on the [coverage page](https://metadani.com/en/coverage).

## Quick start

```bash
export RADAR_API_KEY="rdr_live_…"

curl -H "Authorization: Bearer $RADAR_API_KEY" \
  "https://metadani.com/v1/data/tenders?cpv=4526&country=UA&limit=100"
```

That returns open roofing tenders in Ukraine. Python and JavaScript versions are in [examples/](examples/).

A key is created by the company's owner or admin in Tender Radar: Settings → «API». The API comes with a subscription — [request access](https://metadani.com/en/contact?product=api).

## Documentation

| Topic | File |
|---|---|
| Authentication, first request | [docs/quickstart.md](docs/quickstart.md) |
| Endpoints, parameters, tender fields | [docs/endpoints.md](docs/endpoints.md) |
| Keeping an up-to-date copy | [docs/incremental-sync.md](docs/incremental-sync.md) |
| Limits and errors | [docs/limits-and-errors.md](docs/limits-and-errors.md) |
| MCP server for AI assistants | [docs/mcp.md](docs/mcp.md) |
| Sources by country | [docs/sources.md](docs/sources.md) |
| OpenAPI 3 schema | [openapi/openapi.json](openapi/openapi.json) |

The schema is also served live, without a key: `https://metadani.com/v1/data/openapi.json`.

## Examples

| | curl | Python | JavaScript |
|---|---|---|---|
| First request | [first_request.sh](examples/curl/first_request.sh) | [first_request.py](examples/python/first_request.py) | [first_request.mjs](examples/javascript/first_request.mjs) |
| Incremental sync | [sync.sh](examples/curl/sync.sh) | [sync.py](examples/python/sync.py) | [sync.mjs](examples/javascript/sync.mjs) |
| CSV export | [csv_export.sh](examples/curl/csv_export.sh) | [csv_export.py](examples/python/csv_export.py) | [csv_export.mjs](examples/javascript/csv_export.mjs) |

## Endpoints at a glance

Base URL: `https://metadani.com/v1/data`

| Method | Path | What it returns |
|---|---|---|
| GET | `/tenders` | Search and export tenders |
| GET | `/tenders/{id}` | One tender, full record |
| GET | `/sources` | Every source: country, schedule, last run, open tenders |
| GET | `/buyer-groups` | Company groups (holdings) with their members |
| GET | `/cpv` | CPV codes with names in Ukrainian, English, Russian |
| GET | `/frameworks` | Prozorro frameworks |
| GET | `/usage` | Your key, limits and today's usage |
| GET | `/openapi.json` | OpenAPI 3 schema, no key needed |

## Open data reports

Monthly snapshots of public procurement notices built from the same data, published on Zenodo under CC BY 4.0:

- [Public procurement notices in Europe, 1–20 December 2026](https://doi.org/10.5281/zenodo.25477775). Notices by country, CPV division and week, values and time to deadline for 39 European countries, Moldova and Ukraine. DOI: `10.5281/zenodo.25477775`. Mirrors: [Hugging Face](https://huggingface.co/datasets/metadani/europe-procurement-notices-2026-12), [Kaggle](https://www.kaggle.com/datasets/metadani/public-procurement-notices-in-europe-dec-2026).

## About Metadani

Metadani (ТОВ «Метадані») is a tender search, procurement analytics and tender CRM platform for suppliers in Ukraine and Europe.

- [Tender Radar](https://metadani.com/en/radar) — tender search across all sources in one feed, alerts by CPV and keywords
- [Analytics](https://metadani.com/en/analytics) — Prozorro market analytics: buyers, winning unit prices, competitors
- [Open tender pages](https://metadani.com/en/tenders) — free, no account
- [Guides](https://metadani.com/en/guides) — how to find and win tenders

## License

The examples and documentation in this repository are under the [MIT License](LICENSE). Access to the API itself is governed by your subscription.
