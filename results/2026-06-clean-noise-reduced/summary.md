# PatchFlow CLI Benchmark Report

**Suite:** patchflow-fp-benchmark  
**Date:** 2026-06-26  
**PatchFlow version:** 0.1.0  
**Hardware:** darwin/arm64  

## Summary

| Metric | Value |
| --- | --- |
| Repos scanned | 10 |
| Total LOC | 720,123 |
| Total findings | 1080 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 1080 |
| Average scan time | 4.034s |
| Cache warm speedup | 0.0% |
| SARIF valid | 10/10 |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| cobra | clean-real-world | go | 13,756 | 47 | 32 | 1.342s | 1.342s | 0% | valid | 0 |
| zap | clean-real-world | go | 21,637 | 184 | 53 | 3.058s | 3.058s | 0% | valid | 0 |
| cli | clean-real-world | go | 147,227 | 783 | 451 | 15.902s | 15.902s | 0% | valid | 0 |
| gin | clean-real-world | go | 15,896 | 126 | 85 | 3.386s | 3.386s | 0% | valid | 0 |
| fasthttp | clean-real-world | go | 38,157 | 144 | 283 | 3.736s | 3.736s | 0% | valid | 0 |
| requests | clean-real-world | python | 9,379 | 49 | 14 | 799ms | 799ms | 0% | valid | 0 |
| flask | clean-real-world | python | 14,217 | 147 | 24 | 1.926s | 1.926s | 0% | valid | 0 |
| django | clean-real-world | python | 409,218 | 3304 | 120 | 3.388s | 3.388s | 0% | valid | 0 |
| lodash | clean-real-world | javascript | 49,593 | 62 | 18 | 5.957s | 5.957s | 0% | valid | 0 |
| chalk | clean-real-world | javascript | 1,043 | 27 | 0 | 843ms | 843ms | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 68 |
| medium | 424 |
| low | 148 |
| info | 440 |

## Responsible disclosure

PatchFlow found issues in active, maintained repositories. Details were **not**
published. Maintainers were contacted privately where appropriate. Only
intentionally-vulnerable and historical repos expose per-finding detail.

## Limitations

- Recall not computed: no repos declared expected_findings.
- Precision/noise not computed: no triaged findings. Run `benchmark triage` or supply a review file.

## Methodology

- PatchFlow is invoked as a real subprocess (`patchflow scan run --json`) so the
  benchmark measures actual CLI behavior including startup, exit codes, and SARIF.
- Cold runs clear `.patchflow/cache/`; warm runs reuse it to measure cache speedup.
- LOC counts non-blank lines in scannable source files, excluding vendor/build dirs.
- SARIF validity checks the 2.1.0 schema, run presence, and driver name.
- Comparison tools run with their native JSON output and best-effort parsing.
- Tool versions and exact commands are recorded in `raw/` for reproducibility.
