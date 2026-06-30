#!/usr/bin/env bash
# run_benchmark.sh — execute a PatchFlow benchmark suite.
#
# Usage:
#   ./scripts/run_benchmark.sh [benchmark.yaml] [--no-tools] [--no-warm]
#
# Defaults to ./benchmark.yaml. Builds the patchflow binary if missing or out of date.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CLI_DIR="${PATCHFLOW_CLI_DIR:-$(cd "$ROOT_DIR/../patchflow-cli" 2>/dev/null && pwd)}"

DEFAULT_CONFIG="$ROOT_DIR/benchmark.yaml"

# Parse positional/flag arguments. The first non-option argument is the config
# file; everything else (including flags) is forwarded to the benchmark command.
CONFIG=""
EXTRA_ARGS=()
for arg in "$@"; do
  if [[ -z "$CONFIG" && "$arg" != --* ]]; then
    CONFIG="$arg"
  else
    EXTRA_ARGS+=("$arg")
  fi
done
CONFIG="${CONFIG:-$DEFAULT_CONFIG}"

if [[ -z "$CLI_DIR" || ! -d "$CLI_DIR" ]]; then
  echo "ERROR: patchflow-cli directory not found. Set PATCHFLOW_CLI_DIR." >&2
  exit 2
fi

# Build the binary if it is missing or older than any Go source file in the CLI.
BINARY="$CLI_DIR/patchflow"
if [[ ! -x "$BINARY" ]] || find "$CLI_DIR" -name '*.go' -newer "$BINARY" -print -quit 2>/dev/null | grep -q .; then
  echo "Building patchflow binary..."
  (cd "$CLI_DIR" && go build -o patchflow .)
fi

echo "Running benchmark: $CONFIG"
cd "$ROOT_DIR"
"$BINARY" benchmark run "$CONFIG" "${EXTRA_ARGS[@]}"
