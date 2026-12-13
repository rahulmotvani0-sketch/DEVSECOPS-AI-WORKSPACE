# Airlock Release Readiness

**Last reviewed:** 2026-12-13  
**Target:** first public Linux release, version `0.1.0`  
**Current decision:** CONDITIONALLY READY — `v0.1.0` is published with verified CI, security,
Scorecard, checksums, `.deb`, and `.AppImage` evidence. Fresh-machine installation and controlled
desktop click-through evidence remain open.

This is an evidence checklist for the native desktop application. A checkbox is only complete
when the linked command, CI run, or GitHub source proves it. “The code exists” is not release
evidence.

## Automated gates

- [x] Rust formatting: `cargo fmt --all -- --check`
- [x] Rust lint: `cargo clippy --workspace -- -D warnings`
- [x] Rust tests: `cargo test --workspace`
- [x] UI tests: `cd src-ui && npm test`
- [x] UI build: `cd src-ui && npm run build`
- [x] Desktop crate build in GitHub Actions: the `Tauri Desktop Build` job is green on the
      release commit.
- [x] Linux bundle build: the tag-triggered `Release Airlock` run is green for `v0.1.0`.
- [ ] Production dependency audit: `cd src-ui && npm audit --omit=dev` is currently clean on
      this checkout; keep it as a CI/release check.
- [x] Cargo dependency audit: `cargo audit` passes on this checkout with zero vulnerabilities;
      it reports unmaintained/yanked dependency warnings that remain visible in CI and must be
      reviewed during dependency updates.

## Release evidence

- [x] `src-tauri/tauri.conf.json` version, release tag, and generated bundle version match.
- [x] An annotated, CI-verified commit is tagged `v0.1.0`; this is not claimed as a cryptographic
      signature.
- [x] GitHub Actions CI, dependency security, and OpenSSF Scorecard are green for the tagged
      commit.
- [x] Linux `.deb` and `.AppImage` artifacts are attached to the GitHub release.
- [ ] Fresh-machine installation and launch are recorded for the published artifacts.
- [x] Checksums are published beside the artifacts.
- [x] `CHANGELOG.md` contains the exact user-visible changes for the tag.
- [x] Release notes identify the release artifacts, checksum file, known limitations, and security
      policy.

## Security and trust evidence

- [x] Human-gated mutation paths fail closed when Tauri IPC rejects.
- [x] Vault errors never create, reveal, copy, or locally delete synthetic secrets.
- [x] Offline/demo findings are labeled in the UI.
- [x] Full security audit was re-run after the current UI fallback remediation; the high-signal
      Rust and npm checks pass, with the remaining warnings recorded rather than hidden.
- [ ] Desktop click-through covers terminal, security remediation, vault unavailable state, and
      SSH/SFTP host-key trust against a controlled lab target.
- [x] GitHub branch protection, required CI checks, and CODEOWNERS are configured.
- [x] OpenSSF Scorecard has a green published workflow result; it is not described as an OpenSSF
      criticality score.

## Community evidence

- [x] Issue and pull-request templates exist.
- [x] Code of Conduct and Security Policy exist.
- [x] Candidate good-first issue briefs are documented in
      [`docs/community/good-first-issues.md`](community/good-first-issues.md).
- [x] Monthly source-system metrics workflow exists and uploads an immutable run artifact.
- [ ] At least one outside issue or pull request is received and handled publicly.
- [ ] At least one outside contributor has a merged pull request.
- [x] Release downloads and dependent repositories are measured from GitHub/package registries;
      the current snapshot records zero downloads and no dependent-repository claim is made.
- [ ] Maintainer response-time evidence is collected from issue and PR timestamps.

## Go / no-go

The automated desktop build, tagged bundle, security checks, and release artifact checks are green.
The release remains **conditionally ready** until a clean-machine install and controlled desktop
security/SSH/SFTP click-through are recorded. Community metrics are reported separately from
release quality. A release cannot manufacture Claude for Open Source eligibility; only real usage
and contributions can do that.
