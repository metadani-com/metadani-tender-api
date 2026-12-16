# Sources

Where the tenders come from. Every tender links to the original on its platform. The live list with the number of open tenders and the time of the last update per source is on the [coverage page](https://metadani.com/en/coverage) and in `GET /v1/data/sources`.

The list grows: new platforms are being connected. This page was written in December 2026.

## By country

| Country | Platforms |
|---|---|
| Ukraine | Prozorro; SmartTender, Zakupivli.Pro, E-Tender (commercial); Playtender; Tender.In.UA; procurement of Metinvest, Interpipe, Ferrexpo; about 90 company procurement portals on APS Tender (Kernel, NIBULON, Astarta, Kyivstar and others); NGO and donor tenders — Hromadskyi Prostir, Civil Society Home (ISAR Ednannia), UNDP Ukraine, UNGM, EBRD, GIZ Ukraine, UNICEF Ukraine |
| European Union | TED — tenders and contract awards |
| France | BOAMP |
| Poland | BZP |
| Spain | PLACSP |
| Italy | PVL |
| Bulgaria | CAIS EOP |
| Moldova | MTender |
| United Kingdom | Find a Tender, Contracts Finder |

## By kind

| Kind | Sources |
|---|---|
| Prozorro — Ukraine's public procurement | 1 |
| Ukrainian commercial platforms and company procurement portals | about 100 |
| European Union (TED) | 2 |
| National procurement systems of other countries | 8 |
| International organisations, the UN among them | 6 |

## Freshness

Each source is polled on its own schedule; the most frequent every 5 minutes. The `updated_at` field of a tender says when the record last changed, and `GET /v1/data/sources` gives `schedule_minutes`, `last_success_at` and `status` for every source.

## Filtering by source

```bash
# Tenders from Prozorro only
curl -H "Authorization: Bearer $RADAR_API_KEY" \
  "https://metadani.com/v1/data/tenders?source=prozorro&limit=100"

# EU tenders published on TED
curl -H "Authorization: Bearer $RADAR_API_KEY" \
  "https://metadani.com/v1/data/tenders?country=EU&limit=100"
```
