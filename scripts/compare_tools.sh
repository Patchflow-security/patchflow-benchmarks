#!/usr/bin/env bash
# compare_tools.sh — run comparison tools standalone against a repo for
# side-by-side inspection. This is a helper for manual triage; the main
# benchmark runs comparison tools automatically via `patchflow benchmark run`.
#
# Usage:
#   ./scripts/compare_tools.sh <repo-path> <output-dir>
set -euo pipefail

REPO="${1:?repo path required}"
OUT="${2:?output dir required}"
mkdir -p "$OUT"

run_tool() {
  local name="$1"; shift
  if ! command -v "$name" >/dev/null 2>&1; then
    echo "  $name: not installed, skipping"
    return
  fi
  echo "  running $name..."
  "$@" 2>"$OUT/$name.stderr" || true
}

echo "Comparing tools against: $REPO"
run_tool semgrep semgrep --json --quiet --config auto --output "$OUT/semgrep.json" "$REPO"
run_tool trivy  trivy fs --quiet --format json --output "$OUT/trivy.json" "$REPO"
run_tool gitleaks gitleaks detect --source "$REPO" --report-format json --report-path "$OUT/gitleaks.json" --no-banner
run_tool osv-scanner osv-scanner scan --recursive --format json --output "$OUT/osv-scanner.json" "$REPO"

echo "Done. Results in $OUT/"
