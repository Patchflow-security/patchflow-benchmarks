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
| Total findings | 3256 |
| Confirmed true positives | 0 |
| False positives | 0 |
| Unknown / unreviewed | 3256 |
| Average scan time | 3.829s |
| Cache warm speedup | 0.0% |
| SARIF valid | 18/18 |
| Average recall | 98.3% |

## Per-repository results

| Repo | Type | Language | LOC | Files | Findings | Cold | Warm | Speedup | SARIF | Exit |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| juice-shop | intentionally-vulnerable | javascript | 121,851 | 1058 | 288 | 8.6s | 8.6s | 0% | valid | 0 |
| webgoat | intentionally-vulnerable | java | 90,585 | 629 | 247 | 10.722s | 10.722s | 0% | valid | 0 |
| nodegoat | intentionally-vulnerable | javascript | 33,074 | 119 | 61 | 1.554s | 1.554s | 0% | valid | 0 |
| railsgoat | intentionally-vulnerable | ruby | 12,300 | 588 | 182 | 18.056s | 18.056s | 0% | valid | 0 |
| dvwa | intentionally-vulnerable | php | 12,515 | 201 | 148 | 956ms | 956ms | 0% | valid | 0 |
| vulnerable-flask-app | intentionally-vulnerable | python | 772 | 40 | 148 | 3.056s | 3.056s | 0% | valid | 0 |
| owasp-benchmark-java | intentionally-vulnerable | java | 433,825 | 5674 | 882 | 4.328s | 4.328s | 0% | valid | 0 |
| dvna | intentionally-vulnerable | javascript | 5,091 | 57 | 72 | 4.315s | 4.315s | 0% | valid | 0 |
| crapi | intentionally-vulnerable | java | 84,008 | 539 | 216 | 4.516s | 4.516s | 0% | valid | 0 |
| bwapp | intentionally-vulnerable | php | 42,025 | 208 | 563 | 716ms | 716ms | 0% | valid | 0 |
| xvwa | intentionally-vulnerable | php | 11,099 | 64 | 58 | 964ms | 964ms | 0% | valid | 0 |
| kubernetes-goat | intentionally-vulnerable | yaml | 12,071 | 132 | 53 | 1.644s | 1.644s | 0% | valid | 0 |
| dvga | intentionally-vulnerable | python | 45,371 | 139 | 158 | 5.031s | 5.031s | 0% | valid | 0 |
| ysoserial | intentionally-vulnerable | java | 6,089 | 138 | 82 | 2.244s | 2.244s | 0% | valid | 0 |
| ssrf-lab | intentionally-vulnerable | php | 1,496 | 15 | 11 | 119ms | 119ms | 0% | valid | 0 |
| terragoat | intentionally-vulnerable | hcl | 2,166 | 39 | 20 | 97ms | 97ms | 0% | valid | 0 |
| dvfa | intentionally-vulnerable | python | 527 | 15 | 11 | 75ms | 75ms | 0% | valid | 0 |
| vulnerable-node | intentionally-vulnerable | javascript | 3,449 | 37 | 56 | 1.937s | 1.937s | 0% | valid | 0 |

### Findings by severity

| Severity | Count |
| --- | --- |
| high | 1635 |
| medium | 1498 |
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
| owasp-benchmark-java | 10 | 7 | 3 | 70% |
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
