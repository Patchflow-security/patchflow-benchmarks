# PatchFlow CLI Benchmark Report

**Suite:** patchflow-benchmark-v1-test-two  
**Date:** 2026-06-26  
**PatchFlow version:** 0.1.0  
**Hardware:** darwin/arm64  

## Summary

| Metric | Value |
| --- | --- |
| Repos scanned | 2 |
| Total LOC | 47,537 |
| Total findings | 178 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 178 |
| Average scan time | 2.374s |
| Cache warm speedup | 0.0% |
| SARIF valid | 2/2 |
| Average recall | 100.0% |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dvga | intentionally-vulnerable | python | 45,371 | 139 | 158 | 4.651s | 4.651s | 0% | valid | 0 |
| terragoat | intentionally-vulnerable | hcl | 2,166 | 39 | 20 | 97ms | 97ms | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 63 |
| medium | 98 |
| low | 17 |

## Recall (known-vulnerable repos)

| Repo | Expected | Detected | Missed | Recall |
| --- | --- | --- | --- | --- |
| dvga | 5 | 5 | 0 | 100% |
| terragoat | 2 | 2 | 0 | 100% |

## Limitations

- Precision/noise not computed: no triaged findings. Run `benchmark triage` or supply a review file.

## Methodology

- PatchFlow is invoked as a real subprocess (`patchflow scan run --json`) so the
  benchmark measures actual CLI behavior including startup, exit codes, and SARIF.
- Cold runs clear `.patchflow/cache/`; warm runs reuse it to measure cache speedup.
- LOC counts non-blank lines in scannable source files, excluding vendor/build dirs.
- SARIF validity checks the 2.1.0 schema, run presence, and driver name.
- Comparison tools run with their native JSON output and best-effort parsing.
- Tool versions and exact commands are recorded in `raw/` for reproducibility.
