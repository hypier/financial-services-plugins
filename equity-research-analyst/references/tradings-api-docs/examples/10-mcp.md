# MCP

- Source: `openapi.json`
- Generated At: `2026-04-21T18:58:33+08:00`
- Live Requests: `enabled`

## Generate MCP JWT Token

`POST /api/mcp/generate`

### Request

```bash
curl --request POST \
	--url 'https://tradingview-data1.p.rapidapi.com/api/mcp/generate' \
	--header 'Content-Type: application/json' \
	--header 'x-rapidapi-host: tradingview-data1.p.rapidapi.com' \
	--header 'x-rapidapi-key: YOUR_RAPIDAPI_KEY' \
	--data '{}'
```

### Response

HTTP `400`

```json
{
  "success": false,
  "error": "Invalid type parameter. Must be 1 (30 minutes), 2 (15 days), or 3 (30 days)"
}
```
