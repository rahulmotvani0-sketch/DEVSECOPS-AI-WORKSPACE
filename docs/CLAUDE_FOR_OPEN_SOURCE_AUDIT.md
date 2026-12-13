# Claude for Open Source — Eligibility and Readiness Audit

**Audit date:** 2026-12-13  
**Repository audited:** `rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE`  
**Program page:** [Claude for Open Source](https://claude.com/contact-sales/claude-for-oss)

## Executive finding

Airlock has a credible security and architecture story, but the repository does not currently
show evidence that it meets one of the program's measurable ecosystem thresholds. The program
is primarily a recognition program for existing open-source impact; adding another UI feature
or renaming the repository cannot create that impact.

Apply now only if the maintainer has qualifying activity outside this repository or can explain
a real ecosystem dependency that is not visible in the current metrics. Otherwise, first make the
public project truthful and usable, then build real adoption and external contribution history.
Do not manufacture downloads, dependent packages, automated PRs, fake users, or fabricated
security metrics.

## Current criteria vs. evidence

Anthropic currently lists these routes: maintainers/library authors, recognized-project core
contributors, active contributors, community builders, and critical infrastructure. The page
also says people who do not quite fit may apply and explain how the ecosystem depends on their
work.

| Route | Current evidence | Assessment |
| --- | --- | --- |
| Maintainer/library author | This is a native desktop application with twelve workspace crates, all at `0.1.0`; one public release now exists, but no package-registry download history or dependent-repository evidence is present. | **Not evidenced** |
| Core contributor | This route depends on the maintainer's personal status in a recognized foundation/language project, not on Airlock's code. | **Cannot determine from this repo** |
| Active contributor | This repository has no merged pull requests visible in its GitHub PR collection. Contributions to repositories the maintainer does not own must be audited from the maintainer's GitHub activity. | **Not evidenced here** |
| Community builder | Local Git history has 40 commits and one author; GitHub reports no merged PRs for this repo, so there is no evidence of 20 external contributors with merged PRs in the last 12 months. | **Not met by current repo evidence** |
| Critical infrastructure | The repo is public with one observed commit author, one tag, one release, protected `main`, and a green OpenSSF Scorecard workflow. No OpenSSF criticality score or ecosystem-dependency evidence is established. | **Not evidenced; likely not yet** |

Repository observations are a snapshot, not a claim about the maintainer's complete GitHub
history. The public repository is [here](https://github.com/rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE),
with [one published release](https://github.com/rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE/releases/tag/v0.1.0)
and [no visible pull requests](https://github.com/rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE/pulls).

## P0 blockers before using Airlock as evidence

These are more important than adding features because they affect trust in the application and
contradict the project's own invariants.

1. **Resolved 2026-12-13:** `src-ui/src/components/DevSecOpsSecurityView.tsx` no longer turns an
   `agent_approve` IPC failure into `ApprovedAndExecuted`, a resolved finding, or a success
   message. Finding status changes now update local state only after the backend returns the
   updated finding; the UI requires a backend-confirmed execution status.
2. **Resolved 2026-12-13:** `src-ui/src/components/VaultView.tsx` no longer substitutes fabricated
   vault contents after IPC errors, reports browser fallback writes as OS Keychain writes, or
   locally removes a secret after a failed delete. Failures render an explicit unavailable state
   and never reveal or copy a synthetic secret. Regression coverage lives in
   `src-ui/src/security/securityTruth.test.ts`.
3. **Resolved 2026-12-13:** public README, contribution, issue-template, launch, and checklist
   links now target `rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE`; the README identifies Tauri v2
   and Rust stable without claiming an unverified minimum compiler version.
4. **Partially resolved 2026-12-13:** the stale Tauri v1 arg-convention wording in
   `docs/WIRING_AUDIT.md` was corrected. A broader wiring-audit reconciliation and fresh desktop
   evidence are still required before calling the documentation fully current.
5. **Resolved in the current checkout:** `npm audit --omit=dev --audit-level=high` reports no
   high-severity production vulnerabilities after the dependency lockfile was refreshed. Keep
   the security workflow green and re-run the audit for every release; this is not evidence that
   the application is vulnerability-free.

## Changes that improve eligibility honestly

### Phase 1 — public truth and release hygiene

- Keep repository URLs, CI badges, issue-template links, security contact details, and Tauri
  version references synchronized; the first metadata cleanup was completed 2026-12-13.
- Fix the two P0 fallback/success paths above and add regression tests that assert IPC rejection
  cannot become success or plaintext secret output.
- Update the wiring audit and handoff state from a fresh desktop click-through; remove stale
  claims rather than adding optimistic status language.
- Keep CI split into a Rust library test gate and a dedicated native desktop build gate; both are
  green on the release commit, and local verification still runs `cargo test --workspace`.
- Add a reproducible release workflow and publish a real, manually verified `v0.1.0` with checksums
  and installation instructions. The release is now public; the tag is evidence of maintenance,
  not evidence of adoption by itself.
- Add dependency update and OpenSSF Scorecard workflows. They now have green public runs on the
  release commit. Scorecard improves security transparency but is not the same thing as the
  program's OpenSSF criticality score; do not claim one as the other.

### Phase 2 — real users and real maintainership

- Ship a usable installer or documented local build that a third party can run without the
  maintainer's machine-specific setup.
- Publish a narrow, honest north-star demo and label every offline/mock fallback. Ask real users
  to report issues and document what works on Linux, macOS, and Windows.
- Create 8–12 genuinely useful good-first issues, keep the contribution path current, enable DCO
  enforcement and branch protection, and respond to outside issues/PRs consistently.
- Track evidence from GitHub, release downloads, package registries, and user feedback. Do not
  put counters in the README until the source and measurement window are clear.

### Phase 3 — choose a genuine qualifying route

- If Airlock becomes a reusable library, extract a stable security component only when the product
  needs it (for example, a policy, redaction, or audit library), publish it with semver/docs/
  examples, and let dependent repos and downloads grow organically. Do not split crates merely
  to chase a threshold.
- If the maintainer already has 100 merged PRs in other people's repositories, 20 external
  contributors to another repo, or recognized-foundation status, gather those links and apply
  under that personal route; changing Airlock will not create the qualification.
- If pursuing critical infrastructure, measure the official OpenSSF criticality score and work
  on the underlying signals—age, contributors, organizations, release cadence, issue activity,
  and genuine dependents. The [OpenSSF criticality project](https://github.com/ossf/criticality_score)
  describes the score as an influence/importance measure, not a security badge.

## Recommended application posture

The strongest honest application today is a **stretch application**, not a claim of threshold
qualification:

> Airlock is an Apache-2.0 native DevSecOps cockpit whose security-critical behavior lives in a
> Rust core: mutations require a human approval, secrets are redacted before UI/AI exposure,
> cloud AI is policy-gated, and operations are recorded in a hash-chained ledger. The project is
> early and does not yet claim the program's numerical adoption thresholds. We are applying under
> the program's “doesn't quite fit” invitation because the project targets a neglected problem—
> safe, offline-capable operations tooling for sensitive and air-gapped environments—and we are
> actively building a public contributor and user community. Evidence: [repository], [CI],
> [release], [security policy], and [demo].

Replace every bracketed item with a real link and add exact time-windowed numbers only after
checking GitHub/registry data. If there is no external evidence yet, the better move is to spend
the next cycle on release quality and community activity, then re-apply with a stronger record.

## Evidence checklist before submission

- [ ] Exact program route selected; personal qualifying activity linked if applicable.
- [ ] Public repository identity, README, CI, SECURITY.md, and contribution links are correct.
- [ ] P0 fallback/success issues fixed and covered by tests.
- [ ] Desktop build and north-star flow verified on a clean environment.
- [x] First tagged release published with checksums and installation path.
- [ ] Release downloads, dependents, package downloads, external contributors, and merged PRs
      measured over a stated period; no estimates presented as facts.
- [ ] OpenSSF criticality score checked separately from OpenSSF Scorecard.
- [ ] Application names the limitations and asks for consideration under the program's
      “doesn't quite fit” language rather than asserting an unsupported threshold.
