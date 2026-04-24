# Streaming

- Source: `openapi.json`
- Generated At: `2026-04-21T18:58:33+08:00`
- Live Requests: `enabled`

## Open SSE Stream

`GET /sse/stream`

### Request

```bash
curl --request GET \
	--url 'https://tradingview-data1.p.rapidapi.com/sse/stream?symbols=NASDAQ%3AAAPL%2CBINANCE%3ABTCUSDT&type=quote' \
	--header 'x-rapidapi-host: tradingview-data1.p.rapidapi.com' \
	--header 'x-rapidapi-key: YOUR_RAPIDAPI_KEY' \
	--no-buffer
```
