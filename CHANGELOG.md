# Changelog

All notable changes to Airlock will be documented here.

## [Unreleased]

No changes yet.

## [0.1.0] - 2026-12-13

### Security and truthfulness

- Removed fabricated remediation success after failed Tauri IPC calls.
- Removed fabricated vault secret output and local delete-on-error behavior.
- Added explicit unavailable-state handling for security UI fallbacks.
- Added UI regression tests for backend-confirmed execution and unavailable vault state.

### Release and community readiness

- Added desktop build verification to CI.
- Added dependency automation, OpenSSF Scorecard, tagged Linux release automation, and monthly
  source-system community evidence snapshots.
- Corrected public repository metadata and Tauri v2 references.

## Release policy

No numbered release is listed until a matching tag, CI run, and GitHub release exist. Release
downloads, contributors, dependents, and merged pull requests are measured from their source
systems; they are never estimated or manually inflated.
