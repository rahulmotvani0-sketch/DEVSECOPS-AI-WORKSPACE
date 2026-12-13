# Airlock — UI Wiring Audit

Static audit of every desktop UI surface: is each feature actually wired to the Rust
backend, or showing hardcoded/demo data? Reviewed 2026-12-13 by tracing `invoke()` calls in
`src-ui` against the registered Tauri commands in `src-tauri/src/main.rs`.

**Note on method:** this is a *static* audit (code trace), not a runtime test — nobody clicked
the buttons. "Live" means the code path calls a real backend command; final confirmation still
needs the app running against the lab. To truly verify, run it (or link a shell so Claude can).

**Headline:** the core desktop paths are wired, while several discovery and browser-preview
surfaces still use explicitly labeled fallback data. The UI now fails closed on remediation,
vault, RAG, and copilot IPC errors; a fresh desktop click-through remains required for SSH/SFTP
and packaged-release evidence.

---

## 1. Status by surface

| Surface | Status | Evidence |
| :--- | :--- | :--- |
| Kubernetes Explorer | 🟢 **Wired** | `k8s_*` invokes in `KubernetesExplorer.tsx`; fallback behavior must remain labeled |
| Observability | 🟢 **Wired** | `obs_*` invokes in `ObservabilityView.tsx` |
| Terminal | 🟢 **Wired** | `terminal_*` invokes in `TerminalView.tsx`; browser shell is a demo path |
| Window controls | 🟢 **Wired** | `window_*` in `DevSecOpsHeader.tsx` / `Header.tsx` |
| Approval → patch (`execute_action`) | 🟢 **Fail-closed** | `App.tsx` requires a successful backend `ExecutionOutcome` before changing UI state |
| AI Investigation ("why") | 🟠 **Wired + fallback** | `App.tsx` calls `analyze_service_why`; fallback diagnostic is labeled as offline demo data |
| Copilot chat | 🟠 **Wired + unavailable state** | `DevSecOpsCopilotPanel.tsx` calls `analyze_service_why`; IPC failure creates no investigation |
| Audit Ledger panel | 🟢 **Wired** | `App.tsx` calls `get_audit_logs` and refreshes after patch attempts |
| Overview dashboard | 🟠 **Wired + preview data** | `DevSecOpsOverviewView.tsx` calls `get_system_status` / `get_resource_tree`; no-backend state is labeled |
| Security findings | 🟠 **Wired + labeled fallback** | `findings_list`, `discovery_run`, `ai_run_tool`, and `agent_approve` are connected |
| IaC reviewer | 🟠 **Wired + labeled fallback** | `findings_list` / `discovery_run` are connected; failed proposals no longer fabricate commands |
| Incidents / Deployments | 🟡 **Preview** | Static product-preview surfaces; not counted as live telemetry |

### Backend command coverage
The previously dead-ended commands `analyze_service_why`, `get_audit_logs`, `get_system_status`,
`get_resource_tree`, `evaluate_policy`, and `vault_get_status` now have UI call sites. Static
coverage does not prove runtime success: each path still needs a desktop click-through and a
captured result against the lab or a controlled local environment.

---

## 2. Critical bug (fixed this pass)

`App.tsx › handleExecutePatch` sent `token: 'HUMAN_APPROVAL_PROD_TOKEN_89412'`, but
`airlock-core::ExecutionEngine` accepts only `'EXPLICIT_HUMAN_APPROVED_V1'`. Effect: the real
`execute_action` call always failed the security gate, the `catch` swallowed it, and the UI
still set `isPatched = true` and showed "APPROVED & EXECUTED". **The core promise of the
product — a human-approved mutation actually reaching the backend — was never exercised.**

- ✅ Token corrected.
- ✅ `execute_action` rejection and a false `ExecutionOutcome.success` leave the finding and
  manifest unchanged; the UI displays an explicit failure.
- ✅ Security, Vault, RAG, Copilot, and IaC remediation paths no longer create synthetic backend
  proposals, secrets, or success states after IPC failure.
- ⚠️ Runtime SSH/SFTP and packaged-release click-through evidence is still missing.

---

## 3. Remaining wiring and evidence punch-list

Tauri v2 convention here: **JS keys are camelCase**, mapped to Rust snake_case (confirmed:
`k8s_get_pod_logs` Rust `pod_name`/`tail_lines` ← JS `podName`/`tailLines`).

### 3.1 Desktop runtime verification
Run the lab and capture evidence for terminal, Security, Vault, AI remediation, and audit ledger.
The SSH/SFTP sequence remains unverified on a real desktop window.

### 3.2 Preview-surface boundaries
Incidents and Deployments remain preview surfaces. They must keep preview/demo labels until a
backend source is implemented; do not use their static values as release or adoption evidence.

### 3.3 Release verification
Use `docs/RELEASE_READINESS.md` and the tagged release workflow. A static invoke trace is not a
release certificate.

---

## 4. Priority order

1. ✅ **Fix the approval token and fail-closed UI** (done).
2. ✅ **Wire the investigation, copilot, audit, overview, policy, findings, and IaC commands** (static trace complete).
3. ✅ **Label fallback/unavailable states** for security-sensitive surfaces (done).
4. **Exercise SSH/SFTP and packaged desktop paths** against controlled targets.
5. **Keep Incidents and Deployments labeled as previews** until their backend sources exist.

## 5. How to actually verify (not static)
Run against the lab and click through:
```bash
bash lab/scripts/setup-lab.sh && bash lab/scripts/break-checkout-api.sh
cargo run --package airlock-desktop
```
Then: open Investigation → confirm the timeline is live or explicitly unavailable; approve the
patch → confirm success only after the backend accepts it; open the Audit Ledger → confirm the
new entry appears with a real hash chain. Record the result in `docs/PROJECT_STATE.md` and the
release readiness checklist.
