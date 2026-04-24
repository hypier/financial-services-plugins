# Token

- Source: `openapi.json`
- Generated At: `2026-04-21T18:58:33+08:00`
- Live Requests: `enabled`

## Generate JWT Token

`POST /api/token/generate`

### Request

```bash
curl --request POST \
	--url 'https://tradingview-data1.p.rapidapi.com/api/token/generate' \
	--header 'Content-Type: application/json' \
	--header 'x-rapidapi-host: tradingview-data1.p.rapidapi.com' \
	--header 'x-rapidapi-key: YOUR_RAPIDAPI_KEY' \
	--data '{}'
```

### Response

HTTP `200`

```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzY3NjkxNDYsImV4cCI6MTc3Njc3MDk0Niwic291cmNlIjoid3Mtand0IiwidXNlcklkIjoidXNlcl8xNzc2NzY5MTQ2Mjk0X2Z5MXNidjFkMCJ9.ieQF23_rDrpQ5s-uOkB71WeGZRYxJnxgqHuIiu3bmdo",
  "expiresIn": "30 minutes",
  "expiresAt": 1776770946000,
  "wsUrl": "ws://localhost:8080",
  "sseUrl": "https://ws.tradingviewapi.com/sse/stream",
  "sseExample": "curl --location 'https://ws.tradingviewapi.com/sse/stream?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3NzY3NjkxNDYsImV4cCI6MTc3Njc3MDk0Niwic291cmNlIjoid3Mtand0IiwidXNlcklkIjoidXNlcl8xNzc2NzY5MTQ2Mjk0X2Z5MXNidjFkMCJ9.ieQF23_rDrpQ5s-uOkB71WeGZRYxJnxgqHuIiu3bmdo&symbols=BINANCE:BTCUSDT,BINANCE:ETHUSDT'"
}
```
