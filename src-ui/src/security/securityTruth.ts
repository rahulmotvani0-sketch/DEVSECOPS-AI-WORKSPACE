import type { ToolProposal, VaultStatus } from '../types';

export const UNAVAILABLE_VAULT_STATUS: VaultStatus = {
  locked: true,
  active_vault: 'Unavailable',
  cipher: 'Unavailable',
  secrets_count: 0,
};

export const VAULT_UNAVAILABLE_MESSAGE = 'Credential vault unavailable. No secrets were loaded.';
export const REMEDIATION_UNAVAILABLE_MESSAGE =
  'Remediation service unavailable. No proposal was created.';
export const EXECUTION_UNCONFIRMED_MESSAGE =
  'Backend did not confirm execution. The finding remains unchanged.';

/** Only a backend-approved terminal status may produce execution-success UI. */
export function isBackendExecutionConfirmed(proposal: Pick<ToolProposal, 'status'>): boolean {
  return proposal.status === 'ApprovedAndExecuted' || proposal.status === 'approved_and_executed';
}
