import { describe, expect, it } from 'vitest';
import {
  EXECUTION_UNCONFIRMED_MESSAGE,
  UNAVAILABLE_VAULT_STATUS,
  VAULT_UNAVAILABLE_MESSAGE,
  isBackendExecutionConfirmed,
} from './securityTruth';

describe('security truth guards', () => {
  it('represents an unavailable vault without secrets or an active backend', () => {
    expect(UNAVAILABLE_VAULT_STATUS).toEqual({
      locked: true,
      active_vault: 'Unavailable',
      cipher: 'Unavailable',
      secrets_count: 0,
    });
    expect(VAULT_UNAVAILABLE_MESSAGE).toContain('No secrets were loaded');
  });

  it('accepts only backend-confirmed execution statuses', () => {
    expect(isBackendExecutionConfirmed({ status: 'ApprovedAndExecuted' })).toBe(true);
    expect(isBackendExecutionConfirmed({ status: 'approved_and_executed' })).toBe(true);
    expect(isBackendExecutionConfirmed({ status: 'PendingApproval' })).toBe(false);
    expect(isBackendExecutionConfirmed({ status: 'Rejected' })).toBe(false);
    expect(isBackendExecutionConfirmed({ status: 'NotExecuted' })).toBe(false);
  });

  it('keeps the user-facing execution failure message explicit', () => {
    expect(EXECUTION_UNCONFIRMED_MESSAGE).toContain('did not confirm execution');
    expect(EXECUTION_UNCONFIRMED_MESSAGE).toContain('remains unchanged');
  });
});
