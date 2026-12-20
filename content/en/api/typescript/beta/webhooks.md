---
title: Webhooks
url: https://platform.claude.com/docs/en/api/typescript/beta/webhooks
---

# Webhooks

## Unwrap

- Signature: `client.beta.webhooks.unwrap(body: string, options: { headers: Record<string, string>; key?: string }): BetaWebhookEvent`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Replace these with the raw body and the HTTP headers of the incoming webhook request.
const body =
  '{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}';
const headers = {
  "webhook-id": "msg_0123456789",
  "webhook-timestamp": "1773568800",
  "webhook-signature": "v1,ZmFrZS1zaWduYXR1cmU="
};
const event = client.beta.webhooks.unwrap(body, { headers });

console.log(event);
```

### Parameters

```ts
// This page declares each type one time, in the first method that uses it.

/** The body of the incoming webhook request, exactly as received: the signature is computed over these bytes. */
body: string;

/**
 * - `headers: Record<string, string>`: The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.
 * - `key?: string`: The webhook signing key. Defaults to the client's `webhookKey` option.
 */
options: { headers: Record<string, string>; key?: string };
```

### Returns

```ts
interface BetaWebhookEvent {
  /** Object type. Always `event` for webhook payloads. */
  type: "event";
  /** Unique event identifier for idempotency. */
  id: string;
  /** RFC 3339 timestamp when the event occurred. */
  created_at: string; // format: date-time
  data: BetaWebhookEventData;
}
```

### Types

```ts
type BetaWebhookEventData = BetaWebhookSessionCreatedEventData | BetaWebhookSessionPendingEventData | BetaWebhookSessionRunningEventData | BetaWebhookSessionIdledEventData | BetaWebhookSessionRequiresActionEventData | BetaWebhookSessionArchivedEventData | BetaWebhookSessionDeletedEventData | BetaWebhookSessionStatusRescheduledEventData | BetaWebhookSessionStatusRunStartedEventData | BetaWebhookSessionStatusIdledEventData | BetaWebhookSessionStatusTerminatedEventData | BetaWebhookSessionThreadCreatedEventData | BetaWebhookSessionThreadIdledEventData | BetaWebhookSessionThreadTerminatedEventData | BetaWebhookSessionOutcomeEvaluationEndedEventData | BetaWebhookVaultCreatedEventData | BetaWebhookVaultArchivedEventData | BetaWebhookVaultDeletedEventData | BetaWebhookVaultCredentialCreatedEventData | BetaWebhookVaultCredentialArchivedEventData | BetaWebhookVaultCredentialDeletedEventData | BetaWebhookVaultCredentialRefreshFailedEventData | BetaWebhookSessionUpdatedEventData | BetaWebhookAgentCreatedEventData | BetaWebhookAgentArchivedEventData | BetaWebhookAgentDeletedEventData | BetaWebhookDeploymentPausedEventData | BetaWebhookDeploymentRunFailedEventData | BetaWebhookDeploymentCreatedEventData | BetaWebhookDeploymentUpdatedEventData | BetaWebhookDeploymentUnpausedEventData | BetaWebhookAgentUpdatedEventData | BetaWebhookDeploymentArchivedEventData | BetaWebhookDeploymentRunStartedEventData | BetaWebhookDeploymentDeletedEventData | BetaWebhookDeploymentRunSucceededEventData | BetaWebhookEnvironmentCreatedEventData | BetaWebhookEnvironmentUpdatedEventData | BetaWebhookEnvironmentArchivedEventData | BetaWebhookEnvironmentDeletedEventData | BetaWebhookMemoryStoreCreatedEventData | BetaWebhookMemoryStoreArchivedEventData | BetaWebhookMemoryStoreDeletedEventData | BetaWebhookSessionBudgetReachedEventData | BetaWebhookUserProfileEnforcementActionOpenedEventData | BetaWebhookUserProfileEnforcementActionResolvedEventData | BetaWebhookUserProfileProgramStatusUpdatedEventData | BetaWebhookExternalKeyFailedEventData | BetaWebhookExternalKeyRecoveredEventData | BetaWebhookExternalStorageFailedEventData | BetaWebhookExternalStorageRecoveredEventData;

interface BetaWebhookSessionCreatedEventData {
  type: "session.created";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionPendingEventData {
  type: "session.pending";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionRunningEventData {
  type: "session.running";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionIdledEventData {
  type: "session.idled";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionRequiresActionEventData {
  type: "session.requires_action";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionArchivedEventData {
  type: "session.archived";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionDeletedEventData {
  type: "session.deleted";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionStatusRescheduledEventData {
  type: "session.status_rescheduled";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionStatusRunStartedEventData {
  type: "session.status_run_started";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionStatusIdledEventData {
  type: "session.status_idled";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionStatusTerminatedEventData {
  type: "session.status_terminated";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionThreadCreatedEventData {
  type: "session.thread_created";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  /** ID of the session thread this event refers to. */
  session_thread_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionThreadIdledEventData {
  type: "session.thread_idled";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  /** ID of the session thread this event refers to. */
  session_thread_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionThreadTerminatedEventData {
  type: "session.thread_terminated";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  /** ID of the session thread this event refers to. */
  session_thread_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionOutcomeEvaluationEndedEventData {
  type: "session.outcome_evaluation_ended";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookVaultCreatedEventData {
  type: "vault.created";
  organization_id: string;
  /** ID of the vault that triggered the event. */
  vault_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookVaultArchivedEventData {
  type: "vault.archived";
  organization_id: string;
  /** ID of the vault that triggered the event. */
  vault_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookVaultDeletedEventData {
  type: "vault.deleted";
  organization_id: string;
  /** ID of the vault that triggered the event. */
  vault_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookVaultCredentialCreatedEventData {
  type: "vault_credential.created";
  organization_id: string;
  /** ID of the vault credential that triggered the event. */
  vault_credential_id: string;
  /** ID of the vault that owns this credential. */
  vault_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookVaultCredentialArchivedEventData {
  type: "vault_credential.archived";
  organization_id: string;
  /** ID of the vault credential that triggered the event. */
  vault_credential_id: string;
  /** ID of the vault that owns this credential. */
  vault_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookVaultCredentialDeletedEventData {
  type: "vault_credential.deleted";
  organization_id: string;
  /** ID of the vault credential that triggered the event. */
  vault_credential_id: string;
  /** ID of the vault that owns this credential. */
  vault_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookVaultCredentialRefreshFailedEventData {
  type: "vault_credential.refresh_failed";
  organization_id: string;
  /** ID of the vault credential that triggered the event. */
  vault_credential_id: string;
  /** ID of the vault that owns this credential. */
  vault_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionUpdatedEventData {
  type: "session.updated";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookAgentCreatedEventData {
  type: "agent.created";
  /** ID of the agent that triggered the event. */
  agent_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookAgentArchivedEventData {
  type: "agent.archived";
  /** ID of the agent that triggered the event. */
  agent_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookAgentDeletedEventData {
  type: "agent.deleted";
  /** ID of the agent that triggered the event. */
  agent_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentPausedEventData {
  type: "deployment.paused";
  /** ID of the deployment that triggered the event. */
  deployment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentRunFailedEventData {
  type: "deployment_run.failed";
  /** ID of the deployment run that triggered the event. */
  deployment_run_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentCreatedEventData {
  type: "deployment.created";
  /** ID of the deployment that triggered the event. */
  deployment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentUpdatedEventData {
  type: "deployment.updated";
  /** ID of the deployment that triggered the event. */
  deployment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentUnpausedEventData {
  type: "deployment.unpaused";
  /** ID of the deployment that triggered the event. */
  deployment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookAgentUpdatedEventData {
  type: "agent.updated";
  /** ID of the agent that triggered the event. */
  agent_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentArchivedEventData {
  type: "deployment.archived";
  /** ID of the deployment that triggered the event. */
  deployment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentRunStartedEventData {
  type: "deployment_run.started";
  /** ID of the deployment run that triggered the event. */
  deployment_run_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentDeletedEventData {
  type: "deployment.deleted";
  /** ID of the deployment that triggered the event. */
  deployment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookDeploymentRunSucceededEventData {
  type: "deployment_run.succeeded";
  /** ID of the deployment run that triggered the event. */
  deployment_run_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookEnvironmentCreatedEventData {
  type: "environment.created";
  /** ID of the environment that triggered the event. */
  environment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookEnvironmentUpdatedEventData {
  type: "environment.updated";
  /** ID of the environment that triggered the event. */
  environment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookEnvironmentArchivedEventData {
  type: "environment.archived";
  /** ID of the environment that triggered the event. */
  environment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookEnvironmentDeletedEventData {
  type: "environment.deleted";
  /** ID of the environment that triggered the event. */
  environment_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookMemoryStoreCreatedEventData {
  type: "memory_store.created";
  /** ID of the memory store that triggered the event. */
  memory_store_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookMemoryStoreArchivedEventData {
  type: "memory_store.archived";
  /** ID of the memory store that triggered the event. */
  memory_store_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookMemoryStoreDeletedEventData {
  type: "memory_store.deleted";
  /** ID of the memory store that triggered the event. */
  memory_store_id: string;
  organization_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookSessionBudgetReachedEventData {
  type: "session.budget_reached";
  organization_id: string;
  /** ID of the session that triggered the event. */
  session_id: string;
  workspace_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookUserProfileEnforcementActionOpenedEventData {
  type: "user_profile.enforcement_action_opened";
  /** ID (`enac_...`) of the enforcement action that was opened or resolved. */
  enforcement_action_id: string;
  organization_id: string;
  /** ID of the user profile the enforcement action is on. */
  user_profile_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookUserProfileEnforcementActionResolvedEventData {
  type: "user_profile.enforcement_action_resolved";
  /** ID (`enac_...`) of the enforcement action that was opened or resolved. */
  enforcement_action_id: string;
  organization_id: string;
  /** ID of the user profile the enforcement action is on. */
  user_profile_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookUserProfileProgramStatusUpdatedEventData {
  type: "user_profile.program_status_updated";
  organization_id: string;
  /** ID of the user profile that triggered the event. */
  user_profile_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookExternalKeyFailedEventData {
  type: "external_key.failed";
  /** ID (`ekey_...`) of the external key that stopped working or works again. */
  external_key_id: string;
  organization_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookExternalKeyRecoveredEventData {
  type: "external_key.recovered";
  /** ID (`ekey_...`) of the external key that stopped working or works again. */
  external_key_id: string;
  organization_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookExternalStorageFailedEventData {
  type: "external_storage.failed";
  /** ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again. */
  external_storage_id: string;
  organization_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}

interface BetaWebhookExternalStorageRecoveredEventData {
  type: "external_storage.recovered";
  /** ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again. */
  external_storage_id: string;
  organization_id: string;
  /**
   * ID of the resource named by the prefix of `type`.
   * @deprecated Use the field named for the event's resource instead, such as `session_id` on a session event.
   */
  id: string;
}
```

## Parse Unverified

- Signature: `client.beta.webhooks.parseUnverified(body: string): BetaWebhookEvent`

Parses a webhook payload into an event without verifying its signature. Prefer `unwrap()` unless
you have already verified the signature yourself.

### Example request

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env["ANTHROPIC_API_KEY"] // This is the default and can be omitted
});

// Replace this with the raw body of the incoming webhook request.
const body =
  '{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}';
const event = client.beta.webhooks.parseUnverified(body);

console.log(event);
```

### Parameters

```ts
/** The raw JSON body of the incoming webhook request. */
body: string;
```
