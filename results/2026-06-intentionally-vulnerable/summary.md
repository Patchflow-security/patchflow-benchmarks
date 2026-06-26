# PatchFlow CLI Benchmark Report

**Suite:** patchflow-benchmark-v1-intentionally-vulnerable  
**Date:** 2026-06-26  
**PatchFlow version:** 0.1.0  
**Hardware:** darwin/arm64  

## Summary

| Metric | Value |
| --- | --- |
| Repos scanned | 6 |
| Total LOC | 270,352 |
| Total findings | 549 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 549 |
| Average scan time | 7.196s |
| Cache warm speedup | 0.0% |
| SARIF valid | 6/6 |
| Average recall | 30.6% |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| juice-shop | intentionally-vulnerable | javascript | 121,638 | 845 | 110 | 8.939s | 8.939s | 0% | valid | 0 |
| webgoat | intentionally-vulnerable | java | 90,541 | 585 | 160 | 10.242s | 10.242s | 0% | valid | 0 |
| nodegoat | intentionally-vulnerable | javascript | 33,037 | 82 | 16 | 1.444s | 1.444s | 0% | valid | 0 |
| railsgoat | intentionally-vulnerable | ruby | 11,878 | 166 | 123 | 18.654s | 18.654s | 0% | valid | 0 |
| dvwa | intentionally-vulnerable | php | 12,514 | 200 | 25 | 1.92s | 1.92s | 0% | valid | 0 |
| vulnerable-flask-app | intentionally-vulnerable | python | 744 | 12 | 115 | 1.98s | 1.98s | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 104 |
| medium | 433 |
| low | 12 |

## Recall (known-vulnerable repos)

| Repo | Expected | Detected | Missed | Recall |
| --- | --- | --- | --- | --- |
| juice-shop | 4 | 1 | 3 | 25% |
| webgoat | 4 | 2 | 2 | 50% |
| nodegoat | 3 | 0 | 3 | 0% |
| railsgoat | 3 | 1 | 2 | 33% |
| dvwa | 4 | 1 | 3 | 25% |
| vulnerable-flask-app | 2 | 1 | 1 | 50% |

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
