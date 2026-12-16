# Endpoints

Base URL: `https://metadani.com/v1/data`

Every answer is JSON in UTF-8. Lists come as an object with a `data` field. List parameters can be repeated or comma-separated.

## Tenders

`GET /tenders`

Search and export tenders. The order is always (`updated_at`, `id`) ascending, so the cursor never skips a change.

| Parameter | Description |
|---|---|
| `q` | Free text, word forms included. An exact phrase goes in quotes, `-word` excludes. |
| `cpv` | CPV codes or 2–8 digit prefixes (`45` — construction, `4526` — roofing works). |
| `country` | ISO 3166-1 alpha-2 country: `UA`, `PL`, `GB`…; `EU` — EU tenders from TED. |
| `source` | Source codes from `/sources`. |
| `group` | Company group slugs from `/buyer-groups`. |
| `buyer` | Buyer: EDRPOU, national id or Radar buyer id. |
| `framework` | Purchases made under a Prozorro framework: its public id `UA-F-…`, the framework uuid or its agreement uuid, see `/frameworks`. Repeat or comma-separate, up to 50. An unknown value: 400 `unknown_framework`. Send `status=any` to get every status, not only the open ones. |
| `procedure` | Procedure as the source names it, e.g. `priceQuotation` (Prozorro Market). Not case sensitive; repeat or comma-separate. |
| `status` | `open` (default) — a supplier can still bid and the deadline has not passed; `any` — every status; or specific statuses, see below. |
| `value_min`, `value_max` | Expected value from / to, in the tender's own currency. |
| `deadline_from`, `deadline_to` | Bid deadline from / to, ISO 8601 date-time. |
| `updated_since` | ISO 8601: only tenders created or changed at or after this moment. |
| `cursor` | Opaque cursor from the previous answer's `next_cursor`. |
| `limit` | Page size, 1–500, default 100. |
| `lang` | Language of CPV names, procedure labels and source names: `uk` (default), `ru`, `en`. |
| `format` | `json` (default) or `csv`. |

### Status values

`planned`, `active`, `enquiry`, `tendering`, `auction`, `qualification`, `awarded`, `complete`, `cancelled`, `unsuccessful`, `closed_by_deadline`, `withdrawn_from_hub`, `notice`, `non_competitive`.

`status` is on Radar's common scale, the same for every source. `status_source` carries the status exactly as the source gives it.

## One tender

`GET /tenders/{id}`

The full record by `id`. Unknown id: 404 `tender_not_found`. No parameters.

```json
{
  "id": "0d6f4f7e-1c3b-4a51-9b7e-5b9b1f0c2a11",
  "number": "UA-2026-10-11-000337-a",
  "title": "Капітальний ремонт покрівлі",
  "title_translated": "Major roof repair",
  "description": "…",
  "language": "uk",
  "status": "tendering",
  "status_source": "active.tendering",
  "procedure": { "code": "aboveThreshold", "label": "Відкриті торги з особливостями" },
  "buyer": { "name": "Київська міська рада", "edrpou": "22883141", "scheme": "UA-EDR", "region": "Київ", "locality": "Київ" },
  "country": "UA",
  "region": "Київ",
  "source": { "code": "prozorro", "name": "Prozorro" },
  "url": "https://prozorro.gov.ua/tender/UA-2026-10-11-000337-a",
  "also_on": [{ "source": "smarttender", "url": "https://smarttender.biz/…" }],
  "cpv": { "main": { "code": "45261000", "name": "Покрівельні роботи" }, "extra": [{ "code": "45262000", "name": "…" }] },
  "value": { "amount": 1250000.0, "currency": "UAH", "vat_included": true },
  "time_zone": "Europe/Kyiv",
  "published_at": { "local": "2026-10-11T10:15:00+03:00", "utc": "2026-10-11T07:15:00Z" },
  "submission_start": { "local": "2026-10-11T10:15:00+03:00", "utc": "2026-10-11T07:15:00Z" },
  "enquiry_end": null,
  "submission_deadline": { "local": "2026-10-21T00:00:00+03:00", "utc": "2026-10-20T21:00:00Z" },
  "auction_at": null,
  "lots": [],
  "items": [],
  "documents": [],
  "frameworks": [{ "id": "UA-F-2021-09-09-000001-b", "agreement_id": "e8af31ca3ef64fb092526bfb985dc74d", "title": "Канцелярське приладдя" }],
  "radar_url": "https://app.metadani.com/uk/app/tenders/0d6f4f7e-1c3b-4a51-9b7e-5b9b1f0c2a11",
  "first_seen_at": "2026-10-11T07:16:40Z",
  "updated_at": "2026-10-11T19:31:02.123456Z"
}
```

## Tender fields

| Field | Description |
|---|---|
| `id` | Permanent id of the record in Radar (UUID). Upsert your rows by it. |
| `number` | The tender's number at the source, e.g. `UA-2026-10-11-000337-a`. |
| `title` · `title_translated` · `description` · `language` | Title and description in the original language; a translation of a foreign tender's title when there is one. |
| `status` · `status_source` | Status on Radar's common scale, and the status as the source gives it. |
| `procedure` | Procedure type: code and label. |
| `buyer` | Buyer: name, EDRPOU or national id, region, locality. |
| `cpv` | Main CPV code with its name, plus extra codes. |
| `value` | Expected value, currency and whether VAT is included. |
| `published_at` · `submission_deadline` · `enquiry_end` · `auction_at` | Dates and deadlines: the buyer's local time (`local`) and UTC (`utc`); `time_zone` is the buyer's time zone. |
| `source` · `url` · `also_on` | Source, link to the original and the other platforms that publish the same tender. |
| `lots` · `items` · `documents` | Lots, items and documents, when the source publishes them. |
| `frameworks` | Prozorro frameworks the purchase was made under. |
| `radar_url` · `first_seen_at` · `updated_at` | The tender in Radar, when it was first seen and when the record last changed. |

## Sources

`GET /sources`

Every source: code, country, segment, polling schedule, last successful run, status and number of open tenders. The codes go into the `source` parameter. Parameter: `lang`.

```json
{
  "data": [
    {
      "code": "prozorro",
      "name": "Prozorro",
      "country": "UA",
      "segment": "ua_public",
      "kind": "api",
      "schedule_minutes": 5,
      "last_success_at": "2026-10-11T19:35:00Z",
      "status": "ok",
      "open_tenders": 18950
    }
  ]
}
```

## Company groups

`GET /buyer-groups`

Buyer groups (holdings) with their members and company ids. The slugs go into the `group` parameter. Parameter: `lang`.

```json
{
  "data": [
    {
      "slug": "metinvest",
      "name": "Метінвест",
      "aliases": ["Metinvest"],
      "members": [{ "edrpou": "00191000", "name": "ПрАТ «ММК ім. Ілліча»" }]
    }
  ]
}
```

## CPV codes

`GET /cpv`

CPV codes with their names. Parameters: `q` (part of a name or a code), `lang`, `limit`.

```json
{
  "data": [
    {
      "code": "45261000",
      "name": "Покрівельні роботи",
      "names": { "uk": "Покрівельні роботи", "en": "Roofing works", "ru": "Кровельные работы" }
    }
  ]
}
```

## Prozorro frameworks

`GET /frameworks`

Prozorro frameworks («qualifications») with their public id `UA-F-…`, title, CPV code and status. The `id` goes into the `framework` parameter of `/tenders`. Parameter: `q` — part of the title, the `UA-F-…` id or the CPV code.

```json
{
  "data": [
    {
      "id": "UA-F-2021-09-09-000001-b",
      "title": "Канцелярське приладдя",
      "cpv": "30190000-7",
      "status": "active",
      "agreement_id": "e8af31ca3ef64fb092526bfb985dc74d",
      "framework_id": "637e11983d9c496b8b7d495d8dbf3407"
    }
  ]
}
```

## Usage

`GET /usage`

Your key, its limits, how many requests and rows were used today and the state of your access. No parameters.

```json
{
  "org": "ТОВ «Альфа»",
  "key": { "name": "ERP sync", "prefix": "rdr_live_ab12cd" },
  "limits": { "requests_per_minute": 120, "rows_per_day": 100000, "max_page": 500 },
  "today": { "requests": 14, "rows": 1200, "rows_remaining": 98800 },
  "subscription": { "status": "active", "plan": "api", "trial_until": null }
}
```

## OpenAPI schema

`GET /openapi.json`

OpenAPI 3 schema of the data API only; no key needed. Generate a client for your language from it. A copy is kept in [openapi/openapi.json](../openapi/openapi.json).
