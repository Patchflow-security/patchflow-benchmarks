# Benchmark Methodology

## Goals

PatchFlow produces useful, explainable, low-noise findings on real
repositories. It is fast enough for CI. It catches known vulnerable patterns.
It does not drown developers in false positives. It compares reasonably
against Semgrep, CodeQL, Trivy, Gitleaks, and OSV-Scanner.

## Repo selection

Three categories:

1. **Intentionally vulnerable** — safe, designed-for-testing projects
   (Juice Shop, WebGoat, DVWA, NodeGoat, RailsGoat). Measure recall, explain
   output, fix hints, SARIF quality. Publish everything.

2. **Historical vulnerable versions** — old tagged releases with known CVEs.
   Validate SCA and known-CVE detection against realistic code structure.
   Publish known/historical issues only.

3. **Clean mature open-source** — reputable, active, mature projects. Measure
   false positives, performance, developer noise. **Never publish per-finding
   detail.** Anonymize or responsibly disclose.

## How PatchFlow is invoked

PatchFlow is invoked as a **real subprocess** (`patchflow scan run --json`) so
the benchmark measures actual CLI behavior: startup time, exit codes, SARIF
generation, cache behavior. This avoids the trap of benchmarking internal APIs
that may diverge from the shipped binary.

- **Cold run**: `.patchflow/cache/` is removed before scanning so OSV/SAST
  caches start empty.
- **Warm run**: the cache populated by the cold run is reused to measure cache
  speedup: `(cold - warm) / cold * 100`.

## Comparison tools

Each tool runs with its native JSON output and best-effort parsing:

| Tool | Invocation | Output |
| --- | --- | --- |
| semgrep | `semgrep --json --quiet --config auto` | results[] length |
| trivy | `trivy fs --format json` | sum of Vulnerabilities[] |
| gitleaks | `gitleaks detect --report-format json` | findings array length |
| osv-scanner | `osv-scanner scan --format json` | sum of vulnerabilities |

Tools that exit 1 when findings are found are treated as successful runs (the
exit code signals "findings present", not a failure). Exit codes >= 2 are
treated as real errors.

## Metrics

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

## LOC counting

LOC counts non-blank lines in scannable source files, excluding vendor and
build directories (node_modules, vendor, .git, dist, build, target, ...).
Comment lines are counted because they reflect real file size a scanner must
process.

## SARIF validation

A SARIF file is valid when:

- It is well-formed JSON.
- `version` is `2.1.0`.
- There is at least one entry in `runs`.
- Each run has a non-empty `tool.driver.name`.
- `results` is present (may be empty for clean repos).

## Reproducibility

- All repos are pinned to a ref (tag or commit).
- Clones are shallow (`--depth 1`).
- Raw tool output is archived under `results/<YYYY-MM>/raw/`.
- Tool versions and exact commands are recorded.
- Hardware is recorded in the summary.

## What PatchFlow is NOT claiming

PatchFlow CLI is not trying to replace every specialized scanner. It gives
developers one local-first workflow for actionable security findings,
explainable results, baselines, CI exit codes, and SARIF integration.
