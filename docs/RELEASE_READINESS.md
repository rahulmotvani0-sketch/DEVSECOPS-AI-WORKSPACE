# Airlock Release Readiness

**Last reviewed:** 2026-12-13  
**Target:** first public Linux release, version `0.1.0`  
**Current decision:** NOT READY — release infrastructure is present, but no tagged release has
passed it yet.

This is an evidence checklist for the native desktop application. A checkbox is only complete
when the linked command, CI run, or GitHub source proves it. “The code exists” is not release
evidence.

## Automated gates

- [x] Rust formatting: `cargo fmt --all -- --check`
- [x] Rust lint: `cargo clippy --workspace -- -D warnings`
- [x] Rust tests: `cargo test --workspace`
- [x] UI tests: `cd src-ui && npm test`
- [x] UI build: `cd src-ui && npm run build`
- [ ] Desktop crate build in GitHub Actions: `.github/workflows/ci.yml` added; first green run
      is still required.
- [ ] Linux bundle build: `.github/workflows/release.yml` added; first tag-triggered green run
      is still required.
- [ ] Production dependency audit: `cd src-ui && npm audit --omit=dev` is currently clean on
      this checkout; keep it as a CI/release check.
- [x] Cargo dependency audit: `cargo audit` passes on this checkout with zero vulnerabilities;
      it reports unmaintained/yanked dependency warnings that remain visible in CI and must be
      reviewed during dependency updates.

## Release evidence

- [ ] `src-tauri/tauri.conf.json` version, release tag, and generated bundle version match.
- [ ] A signed or otherwise verified commit is tagged `v0.1.0`.
- [ ] GitHub Actions CI is green for that tag.
- [ ] Linux `.deb` and `.AppImage` artifacts are attached to the GitHub release.
- [ ] Fresh-machine installation and launch are recorded for the published artifacts.
- [ ] Checksums are published beside the artifacts.
- [ ] `CHANGELOG.md` contains the exact user-visible changes for the tag.
- [ ] Release notes link to the known limitations and security policy.

## Security and trust evidence

- [x] Human-gated mutation paths fail closed when Tauri IPC rejects.
- [x] Vault errors never create, reveal, copy, or locally delete synthetic secrets.
- [x] Offline/demo findings are labeled in the UI.
- [x] Full security audit was re-run after the current UI fallback remediation; the high-signal
      Rust and npm checks pass, with the remaining warnings recorded rather than hidden.
- [ ] Desktop click-through covers terminal, security remediation, vault unavailable state, and
      SSH/SFTP host-key trust against a controlled lab target.
- [ ] GitHub branch protection, required CI checks, and CODEOWNERS are configured.
- [ ] OpenSSF Scorecard has a first published result; it must not be described as an OpenSSF
      criticality score.

## Community evidence

- [x] Issue and pull-request templates exist.
- [x] Code of Conduct and Security Policy exist.
- [x] Candidate good-first issue briefs are documented in
      [`docs/community/good-first-issues.md`](community/good-first-issues.md).
- [x] Monthly source-system metrics workflow exists and uploads an immutable run artifact.
- [ ] At least one outside issue or pull request is received and handled publicly.
- [ ] At least one outside contributor has a merged pull request.
- [ ] Release downloads and dependent repositories are measured from GitHub/package registries.
- [ ] Maintainer response-time evidence is collected from issue and PR timestamps.

## Go / no-go

The first release is **NOT READY** until the automated desktop build, tagged bundle, fresh-machine
install, security click-through, and release artifact checks are green. Community metrics are not
required to publish a first release, but they must be reported honestly and separately from release
quality. A release cannot manufacture Claude for Open Source eligibility; only real usage and
contributions can do that.
