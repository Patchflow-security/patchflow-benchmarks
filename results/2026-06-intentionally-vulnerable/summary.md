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
| Total findings | 915 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 915 |
| Average scan time | 6.666s |
| Cache warm speedup | 0.0% |
| SARIF valid | 6/6 |
| Average recall | 86.1% |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| juice-shop | intentionally-vulnerable | javascript | 121,638 | 845 | 171 | 7.099s | 7.099s | 0% | valid | 0 |
| webgoat | intentionally-vulnerable | java | 90,541 | 585 | 255 | 12.766s | 12.766s | 0% | valid | 0 |
| nodegoat | intentionally-vulnerable | javascript | 33,037 | 82 | 51 | 2.033s | 2.033s | 0% | valid | 0 |
| railsgoat | intentionally-vulnerable | ruby | 11,878 | 166 | 165 | 15.049s | 15.049s | 0% | valid | 0 |
| dvwa | intentionally-vulnerable | php | 12,514 | 200 | 138 | 1.692s | 1.692s | 0% | valid | 0 |
| vulnerable-flask-app | intentionally-vulnerable | python | 744 | 12 | 135 | 1.358s | 1.358s | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 324 |
| medium | 567 |
| low | 24 |

## Recall (known-vulnerable repos)

| Repo | Expected | Detected | Missed | Recall |
| --- | --- | --- | --- | --- |
| juice-shop | 4 | 2 | 2 | 50% |
| webgoat | 4 | 4 | 0 | 100% |
| nodegoat | 3 | 2 | 1 | 67% |
| railsgoat | 3 | 3 | 0 | 100% |
| dvwa | 4 | 4 | 0 | 100% |
| vulnerable-flask-app | 2 | 2 | 0 | 100% |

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
