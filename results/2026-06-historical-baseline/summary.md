# PatchFlow CLI Benchmark Report

**Suite:** patchflow-historical-benchmark  
**Date:** 2026-06-26  
**PatchFlow version:** 0.1.0  
**Hardware:** darwin/arm64  

## Summary

| Metric | Value |
| --- | --- |
| Repos scanned | 6 |
| Total LOC | 386,913 |
| Total findings | 928 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 928 |
| Average scan time | 5.707s |
| Cache warm speedup | 0.0% |
| SARIF valid | 6/6 |
| Average recall | 77.8% |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| express-old | historical-vulnerable | javascript | 14,356 | 161 | 57 | 2.855s | 2.855s | 0% | valid | 0 |
| lodash-old | historical-vulnerable | javascript | 43,440 | 33 | 32 | 8.335s | 8.335s | 0% | valid | 0 |
| log4j-old | historical-vulnerable | java | 301,114 | 2730 | 670 | 15.668s | 15.668s | 0% | valid | 0 |
| requests-old | historical-vulnerable | python | 8,532 | 45 | 138 | 4.845s | 4.845s | 0% | valid | 0 |
| urllib3-old | historical-vulnerable | python | 16,636 | 91 | 29 | 2.262s | 2.262s | 0% | valid | 0 |
| go-jwt-old | historical-vulnerable | go | 2,835 | 34 | 2 | 277ms | 277ms | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 88 |
| medium | 766 |
| low | 74 |

## Recall (known-vulnerable repos)

| Repo | Expected | Detected | Missed | Recall |
| --- | --- | --- | --- | --- |
| express-old | 2 | 2 | 0 | 100% |
| lodash-old | 3 | 3 | 0 | 100% |
| log4j-old | 3 | 3 | 0 | 100% |
| requests-old | 2 | 2 | 0 | 100% |
| urllib3-old | 3 | 2 | 1 | 67% |
| go-jwt-old | 1 | 0 | 1 | 0% |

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
