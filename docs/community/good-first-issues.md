# Good First Issue Briefs for Airlock

These are candidate issue briefs, not contribution counts. Publish a brief as a GitHub issue only
when the maintainer has confirmed that the scope is still open. A published issue is community
infrastructure; it is not evidence of an external contributor until somebody else works on and
merges it.

---

### 1. `test(ui)`: Add component tests for unavailable backend states
- **Module**: `src-ui`
- **Scope**: Test Security, Vault, and AI investigation error states without mounting a real Tauri window.
- **Skills**: React, TypeScript, Vitest
- **Acceptance Criteria**: IPC rejection never creates a proposal, secret, resolved finding, or success toast.

---

### 2. `test(desktop)`: Exercise SSH host-key trust against the lab target
- **Module**: `src-ui`, `crates/airlock-conn`, `lab/`
- **Scope**: Document and automate probe → reject-unverified → trust → SFTP list/read → close.
- **Skills**: Rust, Tauri IPC, SSH/SFTP
- **Acceptance Criteria**: Capture the fail-closed host-key state and link the test evidence without exposing credentials.

---

### 3. `docs`: Reconcile the wiring audit after a desktop click-through
- **Module**: `docs/WIRING_AUDIT.md`, `docs/PROJECT_STATE.md`
- **Scope**: Replace stale status claims with commands, screenshots, or explicit preview labels.
- **Skills**: Technical writing, Tauri tracing
- **Acceptance Criteria**: Every listed UI surface has current invoke evidence or says Preview/Not assessed.

---

### 4. `ci`: Add macOS and Windows desktop build jobs
- **Module**: `.github/workflows/ci.yml`
- **Scope**: Extend the existing Linux Tauri build with native dependency/install checks for the other supported desktop targets.
- **Skills**: GitHub Actions, Rust, Tauri
- **Acceptance Criteria**: Each job builds the desktop crate from a clean checkout and records its artifact or failure reason.

---

### 5. `security`: Add a cargo-audit job with a pinned advisory database policy
- **Module**: `.github/workflows/`, `Cargo.lock`
- **Scope**: Run dependency advisory checks and document how accepted risks are reviewed.
- **Skills**: Rust supply-chain security, GitHub Actions
- **Acceptance Criteria**: A clean run or an explicit, reviewed advisory report is attached to the workflow.

---

### 6. `perf(ui)`: Split the main bundle without changing the native IPC boundary
- **Module**: `src-ui/vite.config.*`, lazy-loaded views
- **Scope**: Reduce the current Vite chunk warning while keeping all assets bundled for offline desktop use.
- **Skills**: Vite, React, Tauri
- **Acceptance Criteria**: Build warning is removed or documented with before/after bundle evidence.

---

### 7. `docs`: Add a reproducible release verification transcript
- **Module**: `docs/`, release workflow artifacts
- **Scope**: Record tag, CI run, checksums, install command, and first launch result for one Linux release.
- **Skills**: Release engineering, technical writing
- **Acceptance Criteria**: A reader can reproduce the verification from a clean machine and see the exact artifact hashes.

---

### 8. `community`: Improve the contributor setup for a clean machine
- **Module**: `CONTRIBUTING.md`, lab scripts
- **Scope**: Validate the documented setup on a clean Ubuntu runner and fix only reproducible blockers.
- **Skills**: Rust, Node.js, Linux packaging
- **Acceptance Criteria**: The transcript includes tool versions, commands, failures, and final green verification.

---

### 9. `test(core)`: Fuzz the DLP redactor with arbitrary Unicode
- **Module**: `crates/airlock-core`
- **Scope**: Add property-based tests proving the redactor never panics and never returns known secret literals.
- **Skills**: Rust, `proptest`
- **Acceptance Criteria**: 10,000 iterations pass and the test corpus contains no real credentials.
