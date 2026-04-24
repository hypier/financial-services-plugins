# Health

- Source: `openapi.json`
- Generated At: `2026-04-21T18:58:33+08:00`
- Live Requests: `enabled`

## Health Check

`GET /health`

### Request

```bash
curl --request GET \
	--url 'https://tradingview-data1.p.rapidapi.com/health' \
	--header 'x-rapidapi-host: tradingview-data1.p.rapidapi.com' \
	--header 'x-rapidapi-key: YOUR_RAPIDAPI_KEY'
```

### Response

HTTP `200`

```json
{
  "success": true,
  "data": {
    "status": "ok",
    "timestamp": 1776769146526,
    "charts": 1,
    "quoteSessions": 4,
    "authenticated": false
  },
  "msg": "Success"
}
```
