# Quick start

## Authentication

Every request carries the organisation's key in the `Authorization: Bearer rdr_live_…` header. A key belongs to the company, not a person: give it to a service or an integration.

1. Keys are created by the company's owner or admin in Tender Radar: Settings → «API».
2. The full key is shown once, right after it is created. Keep it in a secrets manager or an environment variable.
3. Only a hash of the key is stored, so it cannot be shown again. Lost a key? Revoke it and create a new one.
4. A revoked key stops working at once. Give each integration its own key (up to 10 active).

The API comes with a subscription. [Request access](https://metadani.com/en/contact?product=api): the volume and the price are agreed, the subscription is switched on for your organisation, and the owner or an admin creates a key right away.

## Base URL

```
https://metadani.com/v1/data
```

Every answer is JSON in UTF-8. Lists come as an object with a `data` field. List parameters can be repeated or comma-separated.

## First request

Open roofing tenders in Ukraine. The key is read from the `RADAR_API_KEY` environment variable.

### curl

```bash
curl -H "Authorization: Bearer $RADAR_API_KEY" \
  "https://metadani.com/v1/data/tenders?cpv=4526&country=UA&limit=100"
```

### Python

```python
import os
import httpx

API = "https://metadani.com/v1/data"
headers = {"Authorization": f"Bearer {os.environ['RADAR_API_KEY']}"}

r = httpx.get(f"{API}/tenders", params={"cpv": "4526", "country": "UA", "limit": 100}, headers=headers)
r.raise_for_status()
for tender in r.json()["data"]:
    print(tender["number"], tender["title"], tender["submission_deadline"])
```

### JavaScript

```javascript
const API = "https://metadani.com/v1/data";
const headers = { Authorization: `Bearer ${process.env.RADAR_API_KEY}` };

const params = new URLSearchParams({ cpv: "4526", country: "UA", limit: "100" });
const res = await fetch(`${API}/tenders?${params}`, { headers });
if (!res.ok) throw new Error(`${res.status} ${(await res.json()).code}`);
const { data } = await res.json();
for (const t of data) console.log(t.number, t.title, t.submission_deadline);
```

## The answer

```json
{
  "data": [
    {
      "id": "0d6f4f7e-1c3b-4a51-9b7e-5b9b1f0c2a11",
      "number": "UA-2026-10-11-000337-a",
      "title": "Капітальний ремонт покрівлі",
      "status": "tendering",
      "source": { "code": "prozorro", "name": "Prozorro" },
      "value": { "amount": 1250000.0, "currency": "UAH", "vat_included": true },
      "submission_deadline": { "local": "2026-10-21T00:00:00+03:00", "utc": "2026-10-20T21:00:00Z" },
      "updated_at": "2026-10-11T19:31:02.123456Z"
    }
  ],
  "next_cursor": "eyJ1IjoiMjAyNi0xMC0xMVQxOTozMTowMi4xMjM0NTZaIiwiaSI6IjZmMWMifQ",
  "has_more": true,
  "as_of": "2026-10-11T19:40:00Z"
}
```

The record above is shortened. Every field of a tender is described in [endpoints.md](endpoints.md#tender-fields).

## Next

- [Endpoints and parameters](endpoints.md)
- [Keep an up-to-date copy](incremental-sync.md)
- [Connect an AI assistant through MCP](mcp.md)
