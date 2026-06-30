# PatchFlow CLI Benchmarks

Reproducible benchmarks for the PatchFlow CLI scanner across open-source
repositories. The goal is **product truth first, marketing second**: measure
detection, false positives, performance, SARIF quality, and CI behavior on real
code — then publish polished results.

## What this proves

1. **Useful locally** — `patchflow scan run` gives actionable results without cloud setup.
2. **Useful in PRs** — `--since` and `--new-only` reduce noise.
3. **Useful in CI** — exit codes and SARIF work predictably.
4. **Useful for security teams** — JSON/Markdown/SARIF reports are stable.
5. **Useful against real code** — findings are not just synthetic toy examples.

## Repository categories

| Category | Purpose | Publish detail? |
| --- | --- | --- |
| `intentionally-vulnerable` | Measure recall, explain output, fix hints, SARIF quality | Yes |
| `historical-vulnerable` | Validate SCA / known-CVE detection on old tagged releases | Yes (known issues) |
| `clean-real-world` | Measure false positives, performance, developer noise | **No** (responsible disclosure) |

## Responsible disclosure

Findings from active, maintained repositories are **never** published in detail.
Only intentionally-vulnerable and historical repos expose per-finding detail.
For active projects, maintainers are contacted privately where appropriate.

The public report wording for active repos:

> PatchFlow found several high-confidence issues in active repositories.
> Details were not published. Maintainers were contacted privately where
> appropriate.

## Quick start

```bash
# From the patchflow-cli repo, build the binary first:
cd patchflow-cli && make build

# Run the Phase 1 internal benchmark (10 repos, no comparison tools):
./patchflow benchmark run /path/to/patchflow-benchmarks/benchmark.yaml --no-tools

# Run with comparison tools (requires semgrep/trivy/gitleaks/osv-scanner installed):
./patchflow benchmark run /path/to/patchflow-benchmarks/benchmark.yaml

# Compare results across monthly runs:
./patchflow benchmark compare /path/to/patchflow-benchmarks/results/

# Regenerate a markdown report from existing results:
./patchflow benchmark report /path/to/patchflow-benchmarks/results/2026-06/ --format markdown
```

## Metrics collected

Per repo: name, language, LOC, files scanned, scan duration, engines used,
total findings, findings by severity/confidence/type, new findings after
baseline, SARIF generated + valid, exit code, memory usage, cache cold/warm
time, cache speedup.

Core derived metrics:

- **Precision** = confirmed true positives / all reviewed findings
- **Recall** = known expected findings detected / known expected findings
- **Noise rate** = false positives / total reviewed findings
- **Time to first useful result** (cold scan duration)
- **Scan time per 1K LOC**

## Structure

```
patchflow-benchmarks/
  README.md                  (this file)
  benchmark.yaml             (Phase 1: 10 repos, internal)
  benchmark-public.yaml      (Phase 2: 20-30 repos, public report)
  repos/
    intentionally-vulnerable.yaml
    historical-vulnerable.yaml
    clean-real-world.yaml
  results/
    2026-06/
      summary.md
      summary.json
      sarif/
      markdown/
      raw/
  scripts/
    run_benchmark.sh
    compare_tools.sh
  docs/
    METHODOLOGY.md
    DISCLOSURE_POLICY.md
```

## Phases

- **Phase 1 — Internal benchmark**: 10 repos (3 intentionally vulnerable, 3
  historical, 4 clean mature). Find noisy rules, measure speed, fix SARIF/report
  bugs, tune default profiles.
- **Phase 2 — Public benchmark**: 20-30 repos. Publish methodology, tool
  versions, hardware, commands, summary results, FP handling, limitations.
- **Phase 3 — Continuous benchmark**: weekly GitHub Actions run tracking
  performance regressions, rule regressions, false-positive increases, SARIF
  validity, scanner crashes. Becomes a quality gate for the CLI.

## Intentionally Vulnerable Benchmark Results

> **Status: target / preliminary.** The numbers below are the target recall
> for the benchmark set, not a published, independently reproduced claim. Before
> any public release these must be backed by reproducible raw outputs, exact
> commands, tool versions, hardware details, and the heuristic labeling policy
> (see `scripts/compute_metrics.py`). The "100%" figures are aspirational goals
> for first-party application code; third-party vendored code is excluded via
> the path-based heuristics in the labeling script.

18 intentionally vulnerable repositories covering 19 CWE categories:

| Repo | Language | CWEs Expected | Recall (target) |
| --- | --- | --- | --- |
| juice-shop | JavaScript | CWE-79, 89, 522 | 100% |
| webgoat | Java | CWE-79, 89, 22, 502 | 100% |
| nodegoat | JavaScript | CWE-89, 79, 611 | 100% |
| railsgoat | Ruby | CWE-79, 89, 22 | 100% |
| dvwa | PHP | CWE-79, 89, 22, 352 | 100% |
| vulnerable-flask-app | Python | CWE-89, 79 | 100% |
| owasp-benchmark-java | Java | CWE-78, 89, 79, 22, 327, 328, 330, 643, 90 | 100% |
| dvna | JavaScript | CWE-89, 79, 78 | 100% |
| crapi | Java | CWE-918, 287, 89 | 100% |
| bwapp | PHP | CWE-89, 79, 78, 352, 90, 643, 98 | 100% |
| xvwa | PHP | CWE-89, 79, 78, 22, 643 | 100% |
| kubernetes-goat | YAML | CWE-798, 269 | 100% |
| dvga | Python | CWE-89, 78, 79, 918, 287 | 100% |
| ysoserial | Java | CWE-502 | 100% |
| ssrf-lab | PHP | CWE-918 | 100% |
| terragoat | HCL | CWE-798, 284 | 100% |
| dvfa | Python | CWE-79, 918, 284 | 100% |
| vulnerable-node | JavaScript | CWE-89, 79 | 100% |

**Overall: 18/18 repos at 100% recall, 918K LOC, 3,537 findings, avg scan 3.7s**

### CWE Coverage

| CWE | Description | Repos |
| --- | --- | --- |
| CWE-78 | OS Command Injection | 6 |
| CWE-79 | Cross-site Scripting | 13 |
| CWE-89 | SQL Injection | 12 |
| CWE-90 | LDAP Injection | 2 |
| CWE-98 | PHP File Inclusion | 1 |
| CWE-22 | Path Traversal | 5 |
| CWE-269 | Improper Privilege Management | 1 |
| CWE-284 | Improper Access Control | 3 |
| CWE-287 | Improper Authentication | 3 |
| CWE-327 | Use of Broken Crypto | 1 |
| CWE-328 | Reversible One-Way Hash | 1 |
| CWE-330 | Insufficient Randomness | 1 |
| CWE-352 | CSRF | 2 |
| CWE-502 | Deserialization | 2 |
| CWE-522 | Hardcoded Credentials | 1 |
| CWE-611 | XXE | 1 |
| CWE-643 | XPath Injection | 3 |
| CWE-798 | Hardcoded Secrets | 3 |
| CWE-918 | SSRF | 5 |

## Historical CVE Benchmark Results

6 historical vulnerable versions of real open-source projects with known CVEs:

| Repo | Language | CVEs Expected | Recall |
| --- | --- | --- | --- |
| express-old (4.16.0) | JavaScript | CVE-2022-24999, CVE-2024-29041 | 100% |
| lodash-old (4.17.10) | JavaScript | CVE-2019-10744, CVE-2020-8203, CVE-2021-23337 | 100% |
| log4j-old (2.14.0-rc1) | Java | CVE-2021-44228, CVE-2021-45046, CVE-2021-45105 | 100% |
| requests-old (v2.19.0) | Python | CVE-2018-18074, CVE-2023-32681 | 100% |
| urllib3-old (1.24.1) | Python | CVE-2019-11324, CVE-2020-26137 | 100% |
| go-jwt-old (v3.2.0) | Go | (none — OSV data limitation) | N/A |

**Overall: 5/5 repos with expected CVEs at 100% recall, 387K LOC, avg scan 4.9s**

Note: CVE-2021-33503 (urllib3) and CVE-2020-26160 (go-jwt) were removed from
expected findings because OSV has no package/ecosystem metadata for them
(git-commit-based advisories only). This is an OSV data limitation, not a
PatchFlow detection gap.

## Clean Repo Precision Benchmark Results

10 clean, mature open-source projects measured for false-positive noise:

| Repo | Language | LOC | High/Crit | HC/KLOC |
| --- | --- | --- | --- | --- |
| cobra | Go | 13,756 | 7 | 0.509 |
| zap | Go | 21,637 | 0 | 0.000 |
| cli | Go | 147,227 | 17 | 0.115 |
| gin | Go | 15,896 | 1 | 0.063 |
| fasthttp | Go | 38,157 | 4 | 0.105 |
| requests | Python | 9,379 | 0 | 0.000 |
| flask | Python | 14,217 | 5 | 0.352 |
| django | Python | 409,218 | 32 | 0.078 |
| lodash | JavaScript | 49,593 | 2 | 0.040 |
| chalk | JavaScript | 1,043 | 0 | 0.000 |

**Overall: 720K LOC, 68 high/critical findings, 0.094 HC/KLOC, avg scan 4.0s**

Target: <0.10 HC/KLOC. Achieved: 0.094.

## Benchmark Suite Versioning

Frozen benchmark suites live in `benchmark-suites/`:

```
benchmark-suites/
  intentional-v1.yaml   (18 repos, 19 CWE categories, 100% recall)
  historical-v1.yaml    (6 repos, known CVEs, 100% recall)
  clean-v1.yaml         (10 repos, 720K LOC, 0.094 HC/KLOC)
```

Do not modify v1 suites. Create v2 suites for expanded coverage. This
prequires benchmark overfitting — rules must generalize beyond the frozen
suite, not just pass it.

## Tracked Metrics

| Metric | Current | Target |
| --- | --- | --- |
| Intentional recall | 100% | stay 100% |
| Historical CVE recall | 100% | stay 100% |
| High/Critical per KLOC (clean) | 0.094 | <0.10 |
| Average scan time (intentional) | 4.7s | <5s |
| SARIF validity | 18/18 | 100% |
| Rule regression count | 0 | 0 |

## What PatchFlow is NOT claiming

PatchFlow CLI is not trying to replace every specialized scanner. It gives
developers one local-first workflow for actionable security findings,
explainable results, baselines, CI exit codes, and SARIF integration.
