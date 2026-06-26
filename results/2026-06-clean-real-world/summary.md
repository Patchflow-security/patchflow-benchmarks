# PatchFlow CLI Benchmark Report

**Suite:** patchflow-fp-benchmark  
**Date:** 2026-06-26  
**PatchFlow version:** 0.1.0  
**Hardware:** darwin/arm64  

## Summary

| Metric | Value |
| --- | --- |
| Repos scanned | 10 |
| Total LOC | 719,890 |
| Total findings | 1065 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 1065 |
| Average scan time | 11.978s |
| Cache warm speedup | 0.0% |
| SARIF valid | 10/10 |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| cobra | clean-real-world | go | 13,752 | 43 | 32 | 5.288s | 5.288s | 0% | valid | 0 |
| zap | clean-real-world | go | 21,605 | 152 | 53 | 2.326s | 2.326s | 0% | valid | 0 |
| cli | clean-real-world | go | 147,147 | 703 | 451 | 18.688s | 18.688s | 0% | valid | 0 |
| gin | clean-real-world | go | 15,869 | 99 | 85 | 7.474s | 7.474s | 0% | valid | 0 |
| fasthttp | clean-real-world | go | 38,149 | 136 | 283 | 7.666s | 7.666s | 0% | valid | 0 |
| requests | clean-real-world | python | 9,378 | 48 | 18 | 15.349s | 15.349s | 0% | valid | 0 |
| flask | clean-real-world | python | 14,190 | 120 | 24 | 50.26s | 50.26s | 0% | valid | 0 |
| django | clean-real-world | python | 409,203 | 3289 | 104 | 4.492s | 4.492s | 0% | valid | 0 |
| lodash | clean-real-world | javascript | 49,565 | 34 | 15 | 6.791s | 6.791s | 0% | valid | 0 |
| chalk | clean-real-world | javascript | 1,032 | 16 | 0 | 1.45s | 1.45s | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 154 |
| medium | 440 |
| low | 471 |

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
