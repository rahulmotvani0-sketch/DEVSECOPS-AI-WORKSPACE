# Community Evidence Ledger

This document records observable adoption and contribution evidence for Airlock. It deliberately
does not turn repository size, local commits, or planned issues into community metrics.

## Current source-system snapshot

**Observed:** 2026-12-13  
**Repository:** [`rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE`](https://github.com/rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE)  
**Visibility:** public  
**Default branch:** `main`

| Metric | Observed value | Source / interpretation |
| --- | ---: | --- |
| Published GitHub releases | 0 | GitHub Releases page; no tag-triggered release exists yet |
| Merged pull requests | 0 | GitHub PR search for this repository |
| Open GitHub issues | 0 | GitHub issue search at snapshot time |
| External contributors | 0 observed | No merged PR history is visible in this repository |
| Release downloads | 0 observed | No published release assets exist |

These values describe this repository only. They do not make a claim about the maintainer’s work
in other repositories, package registries, or private communities. They also are not eligibility
claims for Claude for Open Source.

## Repeatable collection

Run from the repository root with an authenticated GitHub CLI:

```bash
bash scripts/collect-community-evidence.sh \
  --repo rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE \
  --output community-evidence.json
jq . community-evidence.json
```

The scheduled workflow [community-evidence.yml](../.github/workflows/community-evidence.yml)
collects the same source-system snapshot monthly and uploads it as a workflow artifact. It does
not commit generated numbers into the repository or claim that zero means no activity elsewhere.

## Evidence needed before an application

- A real tagged release with downloadable artifacts and GitHub download counts.
- Merged pull requests from people outside the maintainer account, with review and response
  history.
- Real issue participation and maintainer response-time measurements.
- Dependent repositories or package downloads, measured at the relevant registry.
- If applying through another qualifying route, links to the maintainer’s qualifying activity in
  the actual recognized project or external repositories.

Planned issues, generated test users, self-downloads, and local commit counts are not substitutes
for these measurements.
