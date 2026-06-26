# Responsible Disclosure Policy

## Core rule

**Do not publish raw "vulns" from active repos.**

If PatchFlow finds something serious in a real active open-source project, do
not publish it in the benchmark report. Use this policy:

| Repo type | Publication |
| --- | --- |
| Intentionally vulnerable | Publish everything |
| Historical vulnerable | Publish known/historical issues |
| Active / maintained | **Anonymize or responsibly disclose** |

## Public report wording

For active maintained projects, the benchmark report uses this wording:

> PatchFlow found several high-confidence issues in active repositories.
> Details were not published. Maintainers were contacted privately where
> appropriate.

## Implementation

The benchmark config supports a per-repo `publish_detail` override. By default:

- `intentionally-vulnerable` → `publish_detail: true`
- `historical-vulnerable` → `publish_detail: true`
- `clean-real-world` → `publish_detail: false`

The markdown report generator respects this flag: per-finding detail tables are
only emitted for repos where `publish_detail` is true. Clean repos contribute
only aggregate counts (total findings, severity breakdown) and a disclosure
note — never file paths, line numbers, or rule IDs that could identify an
unpatched issue.

## Disclosure process

1. Run the benchmark against clean repos.
2. For any high-confidence finding in an active repo, record it privately in
   `results/<YYYY-MM>/private/` (gitignored).
3. Contact the maintainer via their preferred security channel (SECURITY.md,
   private advisory, security@ email).
4. Wait for a fix or a 90-day window before any public mention — and even then,
   only mention that issues were found, not the details.

## Why this matters

Publishing raw findings from active repos is irresponsible and damages
credibility. The benchmark exists to prove PatchFlow is useful and honest, not
to generate CVE-shaped press releases. Serious scanners disclose responsibly.
