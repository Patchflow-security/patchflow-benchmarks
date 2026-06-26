#!/usr/bin/env bash
# run_benchmark.sh — execute a PatchFlow benchmark suite.
#
# Usage:
#   ./scripts/run_benchmark.sh [benchmark.yaml] [--no-tools] [--no-warm]
#
# Defaults to ./benchmark.yaml. Builds the patchflow binary if missing.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CLI_DIR="${PATCHFLOW_CLI_DIR:-$(cd "$ROOT_DIR/../patchflow-cli" 2>/dev/null && pwd)}"

CONFIG="${1:-$ROOT_DIR/benchmark.yaml}"
shift || true
EXTRA_ARGS="$*"

if [[ -z "$CLI_DIR" || ! -d "$CLI_DIR" ]]; then
  echo "ERROR: patchflow-cli directory not found. Set PATCHFLOW_CLI_DIR." >&2
  exit 2
fi

# Build the binary if the patched binary is missing or older than main.go.
BINARY="$CLI_DIR/patchflow"
if [[ ! -x "$BINARY" ]] || [[ "$CLI_DIR/main.go" -nt "$BINARY" ]]; then
  echo "Building patchflow binary..."
  (cd "$CLI_DIR" && go build -o patchflow .)
fi

echo "Running benchmark: $CONFIG"
cd "$ROOT_DIR"
"$BINARY" benchmark run "$CONFIG" $EXTRA_ARGS
