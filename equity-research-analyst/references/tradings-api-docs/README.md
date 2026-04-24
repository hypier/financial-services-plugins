# tradings-api Documentation Snapshot

This directory is a snapshot of the [tradings-api](https://github.com/hypier/tradings-api) API documentation, bundled with the `equity-research` plugin as offline reference material for skills executing equity research tasks.

## Directory Structure

```
tradings-api-docs/
├── README.md                 # This file
├── openapi.json              # Full OpenAPI 3.0 specification (60 endpoints)
└── examples/                 # Grouped curl call examples + JSON response samples
    ├── 01-price-data.md           # Candlestick data
    ├── 02-quote-data.md           # Real-time quotes
    ├── 03-market-search.md        # Market search
    ├── 04-technical-analysis.md   # Technical analysis
    ├── 05-leaderboards.md         # Leaderboards / screeners
    ├── 06-news.md                 # News (856 KB, multi-market samples)
    ├── 07-metadata.md             # Metadata (exchanges / languages / columnsets)
    ├── 08-calendar.md             # Earnings / dividend / IPO / economic calendar (1.1 MB, rich samples)
    ├── 09-logo.md                 # Logo image proxy
    ├── 10-mcp.md                  # MCP JWT token
    ├── 11-websocket.md            # WebSocket description
    ├── 12-market-data.md          # ⭐ Market data (TTM / quarterly / annual / analyst / credit ratings)
    ├── 13-ideas.md                # Community investment ideas
    ├── 14-world-economy.md        # Global economic indicators
    ├── 15-token.md                # JWT token generation
    └── 16-health.md               # Health check
```

## How to Use

When a skill executes it should:

1. **First read** `../tradings-api.md` (the parent-level usage handbook) to get the "report scenario → endpoint" mapping
2. **Look up on demand** `openapi.json` or `examples/XX-*.md` for exact field definitions and response samples
3. **Call the API** via Claude's Bash tool using `curl` (or via an MCP tool invocation)

## Upstream Source

- Source project: `https://github.com/hypier/tradings-api`
- Snapshot origin:
  - `openapi.json` ← `container_src/openapi.json`
  - `examples/` ← `docs/rapid/split/` (with `.DS_Store` removed)
- Generation timestamp: see the `Generated At` field at the top of each `examples/*.md`
- API version: see `info.version` in `openapi.json`

## Updating the Snapshot

When the upstream API evolves, run the bundled sync script (requires a local clone of `tradings-api`):

```bash
./scripts/sync-tradings-api-docs.sh /path/to/tradings-api
```

Or, manually:

```bash
PLUGIN_REF="/path/to/equity-research/references/tradings-api-docs"
TRADINGS_API="/path/to/tradings-api"

cp "$TRADINGS_API/container_src/openapi.json" "$PLUGIN_REF/openapi.json"
rsync -a --exclude='.DS_Store' \
  "$TRADINGS_API/docs/rapid/split/" \
  "$PLUGIN_REF/examples/"
```

## Authentication & Configuration

This plugin does **not** ship any `tradings-api` credentials. End users must provide their own:

- **RapidAPI (recommended for external users)**: sign up at `https://rapidapi.com`, subscribe to the TradingView Data 1 service, and export:
  ```bash
  export RAPIDAPI_KEY="your_key_here"
  ```

The `YOUR_RAPIDAPI_KEY` placeholder in the examples must be replaced with a real key, or injected via the `$RAPIDAPI_KEY` environment variable.
