# PatchFlow CLI Benchmark Report

**Suite:** patchflow-benchmark-v1-intentionally-vulnerable  
**Date:** 2026-06-26  
**PatchFlow version:** 0.1.0  
**Hardware:** darwin/arm64  

## Summary

| Metric | Value |
| --- | --- |
| Repos scanned | 18 |
| Total LOC | 918,314 |
| Total findings | 3537 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 3537 |
| Average scan time | 3.73s |
| Cache warm speedup | 0.0% |
| SARIF valid | 18/18 |
| Average recall | 100.0% |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| juice-shop | intentionally-vulnerable | javascript | 121,851 | 1058 | 288 | 6.973s | 6.973s | 0% | valid | 0 |
| webgoat | intentionally-vulnerable | java | 90,585 | 629 | 247 | 9.47s | 9.47s | 0% | valid | 0 |
| nodegoat | intentionally-vulnerable | javascript | 33,074 | 119 | 61 | 1.547s | 1.547s | 0% | valid | 0 |
| railsgoat | intentionally-vulnerable | ruby | 12,300 | 588 | 182 | 18.235s | 18.235s | 0% | valid | 0 |
| dvwa | intentionally-vulnerable | php | 12,515 | 201 | 148 | 927ms | 927ms | 0% | valid | 0 |
| vulnerable-flask-app | intentionally-vulnerable | python | 772 | 40 | 148 | 3.373s | 3.373s | 0% | valid | 0 |
| owasp-benchmark-java | intentionally-vulnerable | java | 433,825 | 5674 | 1160 | 4.788s | 4.788s | 0% | valid | 0 |
| dvna | intentionally-vulnerable | javascript | 5,091 | 57 | 72 | 2.88s | 2.88s | 0% | valid | 0 |
| crapi | intentionally-vulnerable | java | 84,008 | 539 | 219 | 5.044s | 5.044s | 0% | valid | 0 |
| bwapp | intentionally-vulnerable | php | 42,025 | 208 | 563 | 748ms | 748ms | 0% | valid | 0 |
| xvwa | intentionally-vulnerable | php | 11,099 | 64 | 58 | 1.002s | 1.002s | 0% | valid | 0 |
| kubernetes-goat | intentionally-vulnerable | yaml | 12,071 | 132 | 53 | 1.571s | 1.571s | 0% | valid | 0 |
| dvga | intentionally-vulnerable | python | 45,371 | 139 | 158 | 4.651s | 4.651s | 0% | valid | 0 |
| ysoserial | intentionally-vulnerable | java | 6,089 | 138 | 82 | 3.666s | 3.666s | 0% | valid | 0 |
| ssrf-lab | intentionally-vulnerable | php | 1,496 | 15 | 11 | 109ms | 109ms | 0% | valid | 0 |
| terragoat | intentionally-vulnerable | hcl | 2,166 | 39 | 20 | 97ms | 97ms | 0% | valid | 0 |
| dvfa | intentionally-vulnerable | python | 527 | 15 | 11 | 79ms | 79ms | 0% | valid | 0 |
| vulnerable-node | intentionally-vulnerable | javascript | 3,449 | 37 | 56 | 1.983s | 1.983s | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 1695 |
| medium | 1719 |
| low | 123 |

## Recall (known-vulnerable repos)

| Repo | Expected | Detected | Missed | Recall |
| --- | --- | --- | --- | --- |
| juice-shop | 4 | 4 | 0 | 100% |
| webgoat | 4 | 4 | 0 | 100% |
| nodegoat | 3 | 3 | 0 | 100% |
| railsgoat | 3 | 3 | 0 | 100% |
| dvwa | 4 | 4 | 0 | 100% |
| vulnerable-flask-app | 2 | 2 | 0 | 100% |
| owasp-benchmark-java | 9 | 9 | 0 | 100% |
| dvna | 3 | 3 | 0 | 100% |
| crapi | 3 | 3 | 0 | 100% |
| bwapp | 7 | 7 | 0 | 100% |
| xvwa | 5 | 5 | 0 | 100% |
| kubernetes-goat | 2 | 2 | 0 | 100% |
| dvga | 5 | 5 | 0 | 100% |
| ysoserial | 1 | 1 | 0 | 100% |
| ssrf-lab | 1 | 1 | 0 | 100% |
| terragoat | 2 | 2 | 0 | 100% |
| dvfa | 3 | 3 | 0 | 100% |
| vulnerable-node | 2 | 2 | 0 | 100% |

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
