# Limits and errors

## Limits

- 120 requests per minute per key.
- 100,000 tender rows per day per organisation (UTC day).
- Up to 500 rows per page.

Both limits can be raised for your organisation — [write to us](https://metadani.com/en/contact?product=api).

## Rate-limit headers

Every answer carries the current state of the limits:

| Header | Description |
|---|---|
| `X-RateLimit-Limit` | Requests per minute for this key. |
| `X-RateLimit-Remaining` | Requests left in the current minute. |
| `X-RateLimit-Reset` | Seconds until the minute window resets. |
| `X-RateLimit-Rows-Limit` | Rows per day for the organisation. |
| `X-RateLimit-Rows-Remaining` | Rows left today. |
| `Retry-After` | Only on a 429: seconds to wait before retrying. |

## Errors

The error body is always the same: `code` for programs, `message` and `detail` for people.

```json
{
  "code": "invalid_api_key",
  "message": "Unknown API key",
  "detail": "Check the Authorization header"
}
```

A validation error (422) has the standard body where `detail` lists the fields.

| Status | Code | What happened |
|---|---|---|
| 401 | `missing_api_key` | No `Authorization: Bearer` header. |
| 401 | `invalid_api_key` | Unknown key. |
| 401 | `api_key_revoked` | The key was revoked. |
| 402 | `api_plan_required` | The organisation has no active API subscription. |
| 400 | `invalid_cursor` | The cursor is damaged or not from this API. |
| 400 | `unknown_framework` | A value of the `framework` parameter is not a known framework; the message names it. |
| 404 | `tender_not_found` | No tender with this id. |
| 422 | — | A parameter is invalid. |
| 429 | `rate_limited` | Too many requests per minute; retry after `Retry-After`. |
| 429 | `daily_rows_exceeded` | The daily row limit is used up; it resets at midnight UTC. |
