# Airlock — Pre-Launch Checklist

Your runbook from "launch-ready MVP" to "public launch." Do the phases in order.
Don't add features (Trivy, SSH bastions, multi-cluster switch) until after launch —
those become `good first issue`s that attract contributors.

Legend: `[ ]` you do it · `⚠` credibility-critical · `🤖` an AI agent can do it

---

## Phase A — Prove it's green (do first)

- [x] ~~**Resolve the Tauri version discrepancy.**~~ RESOLVED, then **upgraded to Tauri v2**
  (2026-09-19): v1.6 couldn't build on Ubuntu 24.04 (needs WebKit 4.0, not packaged); v2 uses
  the installed WebKit 4.1. Stack is now `tauri = "2"`, `@tauri-apps/api ^2.11.1`, v2-format
  `tauri.conf.json` + `capabilities/`, v2 Rust APIs. See `docs/PROJECT_STATE.md` DECISION LOG.
  (The old "do not migrate before launch" note is superseded — the migration was required to
  keep the desktop build green on the current host.)
- [x] `⚠` **Verify `vault_get_status`.** IPC failures now render an explicit unavailable state;
  the UI never presents fabricated secrets or performs a local delete after a failed backend
  operation. See `docs/RELEASE_READINESS.md` for the remaining desktop click-through.
- [x] **Commit `Cargo.lock`.** `Cargo.lock` is tracked and included in dependency audit inputs.
- [ ] Run the full quality gate locally, exactly as CI does:
  ```bash
  cargo fmt --all -- --check
  cargo clippy --workspace -- -D warnings
  cargo test --workspace --verbose
  cd src-ui && npm ci && npm test && npm run build && cd ..
  ```
- [ ] **Run the desktop app against the lab and confirm the north-star flow *in the UI*,**
  not just the CLI:
  ```bash
  bash lab/scripts/setup-lab.sh
  bash lab/scripts/break-checkout-api.sh
  cargo run --package airlock-desktop      # (or your desktop bin name)
  ```
  In the app: open `checkout-api` → run `why` → see the causal timeline → click Approve →
  confirm the patch applies and the action lands in the audit ledger. This is the demo; it
  must be flawless.
- [ ] Confirm the CLI quickstart in the README actually works verbatim (`cargo run --bin airlock -- status`,
  `-- why checkout-api`, `-- audit-log`). Fix any bin/package name drift.

## Phase B — Launch hygiene (~1 day)

- [x] `⚠` **Secret-scan the entire git history** before the repo is public. The high-signal scan
  found only intentionally synthetic test fixtures and documentation examples; it did not find a
  live credential. Re-run a dedicated scanner such as Gitleaks before each public release.
  ```bash
  # pick one
  docker run --rm -v "$(pwd):/repo" zricethezav/gitleaks:latest detect -s /repo -v
  # or
  trufflehog git file://. --only-verified
  ```
  If anything is found: rewrite history (`git filter-repo`) or start a fresh repo with a clean
  initial commit. Rotate any real credential that was ever committed.
- [x] **Confirm the public GitHub repository and metadata target.** The project is published at
  `rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE`; README, contribution, and issue links point to
  that repository. Organization migration remains optional and must update all links together.
- [ ] Confirm the huge installers are NOT tracked: `git ls-files | grep -E '\.deb$'` returns nothing.
  (`.gitignore` covers `*.deb` — just verify none were committed earlier.)
- [ ] Push; confirm **CI goes green** on the real repo. A green badge on launch day matters.
- [x] Add `SECURITY.md`, issue/PR templates, `CODEOWNERS`, and a contribution
  agreement (DCO recommended — see `docs/CLA.md`). Do this *before* the first outside PR.
- [ ] Turn on branch protection for `main` (require CI + 1 review).
- [ ] Add repo topics/description and a social preview image so shares look intentional.

## Phase C — The launch asset (~half day)

- [ ] **Record the north-star demo GIF** (see `docs/launch/demo-gif-script.md`). This single
  asset outperforms everything else. Put it at the very top of the README, replacing the ASCII.
- [ ] Add 8–12 well-scoped `good first issue`s from your deferred features (Trivy ingest, SSH
  bastion tab, multi-cluster switcher, more redaction patterns, Windows/macOS packaging).

## Phase D — Launch (spread over several days)

- [ ] Day 1: **Show HN** (`docs/launch/show-hn.md`) — understated, technical, honest about
  what works today vs. what's coming. Be online all day to answer.
- [ ] Day 2: **r/rust** (`docs/launch/reddit-rust.md`) — lead with the Tauri + kube-rs architecture.
- [ ] Day 3: **r/kubernetes** (`docs/launch/reddit-kubernetes.md`) — lead with the incident workflow.
- [ ] Day 4+: **r/devops**, the CNCF/Kubernetes Slack, and a **dev.to + LinkedIn** build-in-public
  post (`docs/launch/devto-linkedin-devlog.md`) to your existing audience.
- [ ] Submit PRs to Awesome-Kubernetes / Awesome-SRE / Awesome-Rust lists.
- [ ] Respond to every issue/PR within 24h for the first two weeks. The first 10 contributors
  come because you made it easy and replied fast.

---

## Deferred to post-launch (write these up as issues, don't build them now)
- PKI/Ed25519 signing to replace the `EXPLICIT_HUMAN_APPROVED_V1` constant-string approval token.
- Trivy / vulnerability posture ingestion.
- SSH bastion sessions + multi-cluster quick-switch.
- [x] CI jobs compile `airlock-desktop` and the full workspace (install WebKit 4.1 libraries).
- Signed release binaries for Linux/macOS/Windows.
- [x] **Tauri v1.6 → v2 upgrade** — **DONE 2026-09-19** (`emit_all`→`emit`,
  `get_window`→`get_webview_window`, UI import `@tauri-apps/api/tauri`→`@tauri-apps/api/core`,
  `tauri.conf.json` allowlist→capabilities). Done deliberately with the desktop crate compiling
  and booting headlessly; interactive click-through still pending a display.
- [x] CI job compiles `airlock-desktop` (install `libwebkit2gtk-4.1-dev` + the other WebKit 4.1
  dev packages).

## Definition of "launched"
Repo public · CI green · demo GIF at top of README · Show HN posted · first external issue
answered. Everything after that is momentum, not blockers.
