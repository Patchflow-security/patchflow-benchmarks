# PatchFlow CLI Benchmark Report

**Suite:** patchflow-historical-benchmark  
**Date:** 2026-06-26  
**PatchFlow version:** 0.1.0  
**Hardware:** darwin/arm64  

## Summary

| Metric | Value |
| --- | --- |
| Repos scanned | 6 |
| Total LOC | 387,330 |
| Total findings | 921 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 921 |
| Average scan time | 4.856s |
| Cache warm speedup | 0.0% |
| SARIF valid | 6/6 |
| Average recall | 100.0% |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| express-old | historical-vulnerable | javascript | 14,405 | 210 | 57 | 1.964s | 1.964s | 0% | valid | 0 |
| lodash-old | historical-vulnerable | javascript | 43,468 | 61 | 32 | 7.692s | 7.692s | 0% | valid | 0 |
| log4j-old | historical-vulnerable | java | 301,385 | 3001 | 670 | 14.38s | 14.38s | 0% | valid | 0 |
| requests-old | historical-vulnerable | python | 8,596 | 109 | 131 | 3.185s | 3.185s | 0% | valid | 0 |
| urllib3-old | historical-vulnerable | python | 16,641 | 96 | 29 | 1.647s | 1.647s | 0% | valid | 0 |
| go-jwt-old | historical-vulnerable | go | 2,835 | 34 | 2 | 268ms | 268ms | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 81 |
| medium | 766 |
| low | 73 |
| info | 1 |

## Recall (known-vulnerable repos)

| Repo | Expected | Detected | Missed | Recall |
| --- | --- | --- | --- | --- |
| express-old | 2 | 2 | 0 | 100% |
| lodash-old | 3 | 3 | 0 | 100% |
| log4j-old | 3 | 3 | 0 | 100% |
| requests-old | 2 | 2 | 0 | 100% |
| urllib3-old | 2 | 2 | 0 | 100% |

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
