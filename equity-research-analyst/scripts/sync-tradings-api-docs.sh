#!/usr/bin/env bash
# Sync the tradings-api documentation snapshot into this plugin.
#
# Usage:
#   ./scripts/sync-tradings-api-docs.sh [path to tradings-api repo]
#
# Default path: ../../tradings-api (assumes both repos live side by side)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_DIR="$(dirname "$SCRIPT_DIR")"
REF_DIR="$PLUGIN_DIR/references/tradings-api-docs"

TRADINGS_API="${1:-$PLUGIN_DIR/../../tradings-api}"

if [[ ! -d "$TRADINGS_API" ]]; then
  echo "❌ tradings-api directory not found: $TRADINGS_API" >&2
  echo "   Usage: $0 [path to tradings-api repo]" >&2
  exit 1
fi

SRC_OPENAPI="$TRADINGS_API/container_src/openapi.json"
SRC_SPLIT="$TRADINGS_API/docs/rapid/split/"

if [[ ! -f "$SRC_OPENAPI" ]]; then
  echo "❌ openapi.json not found: $SRC_OPENAPI" >&2
  exit 1
fi
if [[ ! -d "$SRC_SPLIT" ]]; then
  echo "❌ split directory not found: $SRC_SPLIT" >&2
  exit 1
fi

mkdir -p "$REF_DIR/examples"

echo "📥 Copying openapi.json"
cp "$SRC_OPENAPI" "$REF_DIR/openapi.json"

echo "📥 Syncing examples/ (excluding .DS_Store)"
rsync -a --delete --exclude='.DS_Store' "$SRC_SPLIT" "$REF_DIR/examples/"

echo ""
echo "✅ Sync complete"
echo "   openapi.json: $(wc -c < "$REF_DIR/openapi.json" | tr -d ' ') bytes"
echo "   examples/:    $(find "$REF_DIR/examples" -type f -name '*.md' | wc -l | tr -d ' ') markdown files"
