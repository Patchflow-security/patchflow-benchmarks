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

## What PatchFlow is NOT claiming

PatchFlow CLI is not trying to replace every specialized scanner. It gives
developers one local-first workflow for actionable security findings,
explainable results, baselines, CI exit codes, and SARIF integration.
