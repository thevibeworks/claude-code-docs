---
title: Webhooks
url: https://platform.claude.com/docs/en/api/java/beta/webhooks
---

# Webhooks

## Unwrap

`UnwrapWebhookEvent beta().webhooks().unwrap(unwrapParams)`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

### Parameters

- `UnwrapWebhookParams unwrapParams`

  - `String body`

    The body of the incoming webhook request, exactly as received: the signature is computed over these bytes.

  - `Headers headers`

    The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.

  - `Optional<String> secret`

    The webhook signing key. Defaults to the client's `webhookKey` option.

### Returns

- `class UnwrapWebhookEvent`

  - `JsonValue type = "event"`

    Object type. Always `event` for webhook payloads.

  - `String id`

    Unique event identifier for idempotency.

  - `OffsetDateTime createdAt`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `BetaWebhookEventData data`

    - `class BetaWebhookSessionCreatedEventData`

      - `JsonValue type = "session.created"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionPendingEventData`

      - `JsonValue type = "session.pending"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRunningEventData`

      - `JsonValue type = "session.running"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionIdledEventData`

      - `JsonValue type = "session.idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRequiresActionEventData`

      - `JsonValue type = "session.requires_action"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionArchivedEventData`

      - `JsonValue type = "session.archived"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionDeletedEventData`

      - `JsonValue type = "session.deleted"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRescheduledEventData`

      - `JsonValue type = "session.status_rescheduled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRunStartedEventData`

      - `JsonValue type = "session.status_run_started"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusIdledEventData`

      - `JsonValue type = "session.status_idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusTerminatedEventData`

      - `JsonValue type = "session.status_terminated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadCreatedEventData`

      - `JsonValue type = "session.thread_created"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadIdledEventData`

      - `JsonValue type = "session.thread_idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadTerminatedEventData`

      - `JsonValue type = "session.thread_terminated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `JsonValue type = "session.outcome_evaluation_ended"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCreatedEventData`

      - `JsonValue type = "vault.created"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultArchivedEventData`

      - `JsonValue type = "vault.archived"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultDeletedEventData`

      - `JsonValue type = "vault.deleted"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialCreatedEventData`

      - `JsonValue type = "vault_credential.created"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialArchivedEventData`

      - `JsonValue type = "vault_credential.archived"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialDeletedEventData`

      - `JsonValue type = "vault_credential.deleted"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialRefreshFailedEventData`

      - `JsonValue type = "vault_credential.refresh_failed"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionUpdatedEventData`

      - `JsonValue type = "session.updated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentCreatedEventData`

      - `JsonValue type = "agent.created"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentArchivedEventData`

      - `JsonValue type = "agent.archived"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentDeletedEventData`

      - `JsonValue type = "agent.deleted"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentPausedEventData`

      - `JsonValue type = "deployment.paused"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunFailedEventData`

      - `JsonValue type = "deployment_run.failed"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentCreatedEventData`

      - `JsonValue type = "deployment.created"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUpdatedEventData`

      - `JsonValue type = "deployment.updated"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUnpausedEventData`

      - `JsonValue type = "deployment.unpaused"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentUpdatedEventData`

      - `JsonValue type = "agent.updated"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentArchivedEventData`

      - `JsonValue type = "deployment.archived"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunStartedEventData`

      - `JsonValue type = "deployment_run.started"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentDeletedEventData`

      - `JsonValue type = "deployment.deleted"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunSucceededEventData`

      - `JsonValue type = "deployment_run.succeeded"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentCreatedEventData`

      - `JsonValue type = "environment.created"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentUpdatedEventData`

      - `JsonValue type = "environment.updated"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentArchivedEventData`

      - `JsonValue type = "environment.archived"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentDeletedEventData`

      - `JsonValue type = "environment.deleted"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreCreatedEventData`

      - `JsonValue type = "memory_store.created"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreArchivedEventData`

      - `JsonValue type = "memory_store.archived"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreDeletedEventData`

      - `JsonValue type = "memory_store.deleted"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionBudgetReachedEventData`

      - `JsonValue type = "session.budget_reached"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `JsonValue type = "user_profile.enforcement_action_opened"`

      - `String enforcementActionId`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile the enforcement action is on.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `JsonValue type = "user_profile.enforcement_action_resolved"`

      - `String enforcementActionId`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile the enforcement action is on.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `JsonValue type = "user_profile.program_status_updated"`

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile that triggered the event.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyFailedEventData`

      - `JsonValue type = "external_key.failed"`

      - `String externalKeyId`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyRecoveredEventData`

      - `JsonValue type = "external_key.recovered"`

      - `String externalKeyId`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageFailedEventData`

      - `JsonValue type = "external_storage.failed"`

      - `String externalStorageId`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageRecoveredEventData`

      - `JsonValue type = "external_storage.recovered"`

      - `String externalStorageId`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.core.UnwrapWebhookParams;
import com.anthropic.core.http.Headers;
import com.anthropic.models.beta.webhooks.UnwrapWebhookEvent;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        // Replace these with the raw body and the HTTP headers of the incoming webhook request.
        String body = "{\"type\":\"event\",\"id\":\"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0\",\"created_at\":\"2026-03-15T10:00:00Z\",\"data\":{\"type\":\"session.status_idled\"}}";
        Headers headers = Headers.builder()
            .put("webhook-id", "msg_0123456789")
            .put("webhook-timestamp", "1773568800")
            .put("webhook-signature", "v1,ZmFrZS1zaWduYXR1cmU=")
            .build();
        UnwrapWebhookParams params = UnwrapWebhookParams.builder()
            .body(body)
            .headers(headers)
            .build();
        UnwrapWebhookEvent event = client.beta().webhooks().unwrap(params);
    }
}
```

## Parse Unverified

`UnwrapWebhookEvent beta().webhooks().parseUnverified(body)`

Parses a webhook payload into an event without verifying its signature. Prefer `unwrap()` unless
you have already verified the signature yourself.

### Parameters

- `String body`

  The raw JSON body of the incoming webhook request.

### Returns

- `class UnwrapWebhookEvent`

  - `JsonValue type = "event"`

    Object type. Always `event` for webhook payloads.

  - `String id`

    Unique event identifier for idempotency.

  - `OffsetDateTime createdAt`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `BetaWebhookEventData data`

    - `class BetaWebhookSessionCreatedEventData`

      - `JsonValue type = "session.created"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionPendingEventData`

      - `JsonValue type = "session.pending"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRunningEventData`

      - `JsonValue type = "session.running"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionIdledEventData`

      - `JsonValue type = "session.idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRequiresActionEventData`

      - `JsonValue type = "session.requires_action"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionArchivedEventData`

      - `JsonValue type = "session.archived"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionDeletedEventData`

      - `JsonValue type = "session.deleted"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRescheduledEventData`

      - `JsonValue type = "session.status_rescheduled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRunStartedEventData`

      - `JsonValue type = "session.status_run_started"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusIdledEventData`

      - `JsonValue type = "session.status_idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusTerminatedEventData`

      - `JsonValue type = "session.status_terminated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadCreatedEventData`

      - `JsonValue type = "session.thread_created"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadIdledEventData`

      - `JsonValue type = "session.thread_idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadTerminatedEventData`

      - `JsonValue type = "session.thread_terminated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `JsonValue type = "session.outcome_evaluation_ended"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCreatedEventData`

      - `JsonValue type = "vault.created"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultArchivedEventData`

      - `JsonValue type = "vault.archived"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultDeletedEventData`

      - `JsonValue type = "vault.deleted"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialCreatedEventData`

      - `JsonValue type = "vault_credential.created"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialArchivedEventData`

      - `JsonValue type = "vault_credential.archived"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialDeletedEventData`

      - `JsonValue type = "vault_credential.deleted"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialRefreshFailedEventData`

      - `JsonValue type = "vault_credential.refresh_failed"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionUpdatedEventData`

      - `JsonValue type = "session.updated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentCreatedEventData`

      - `JsonValue type = "agent.created"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentArchivedEventData`

      - `JsonValue type = "agent.archived"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentDeletedEventData`

      - `JsonValue type = "agent.deleted"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentPausedEventData`

      - `JsonValue type = "deployment.paused"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunFailedEventData`

      - `JsonValue type = "deployment_run.failed"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentCreatedEventData`

      - `JsonValue type = "deployment.created"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUpdatedEventData`

      - `JsonValue type = "deployment.updated"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUnpausedEventData`

      - `JsonValue type = "deployment.unpaused"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentUpdatedEventData`

      - `JsonValue type = "agent.updated"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentArchivedEventData`

      - `JsonValue type = "deployment.archived"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunStartedEventData`

      - `JsonValue type = "deployment_run.started"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentDeletedEventData`

      - `JsonValue type = "deployment.deleted"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunSucceededEventData`

      - `JsonValue type = "deployment_run.succeeded"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentCreatedEventData`

      - `JsonValue type = "environment.created"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentUpdatedEventData`

      - `JsonValue type = "environment.updated"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentArchivedEventData`

      - `JsonValue type = "environment.archived"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentDeletedEventData`

      - `JsonValue type = "environment.deleted"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreCreatedEventData`

      - `JsonValue type = "memory_store.created"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreArchivedEventData`

      - `JsonValue type = "memory_store.archived"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreDeletedEventData`

      - `JsonValue type = "memory_store.deleted"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionBudgetReachedEventData`

      - `JsonValue type = "session.budget_reached"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `JsonValue type = "user_profile.enforcement_action_opened"`

      - `String enforcementActionId`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile the enforcement action is on.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `JsonValue type = "user_profile.enforcement_action_resolved"`

      - `String enforcementActionId`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile the enforcement action is on.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `JsonValue type = "user_profile.program_status_updated"`

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile that triggered the event.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyFailedEventData`

      - `JsonValue type = "external_key.failed"`

      - `String externalKeyId`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyRecoveredEventData`

      - `JsonValue type = "external_key.recovered"`

      - `String externalKeyId`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageFailedEventData`

      - `JsonValue type = "external_storage.failed"`

      - `String externalStorageId`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageRecoveredEventData`

      - `JsonValue type = "external_storage.recovered"`

      - `String externalStorageId`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.webhooks.UnwrapWebhookEvent;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        // Replace this with the raw body of the incoming webhook request.
        String body = "{\"type\":\"event\",\"id\":\"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0\",\"created_at\":\"2026-03-15T10:00:00Z\",\"data\":{\"type\":\"session.status_idled\"}}";
        UnwrapWebhookEvent event = client.beta().webhooks().parseUnverified(body);
    }
}
```

## Domain types

### Beta Webhook Agent Archived Event Data

- `class BetaWebhookAgentArchivedEventData`

  - `JsonValue type = "agent.archived"`

  - `String agentId`

    ID of the agent that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Created Event Data

- `class BetaWebhookAgentCreatedEventData`

  - `JsonValue type = "agent.created"`

  - `String agentId`

    ID of the agent that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Deleted Event Data

- `class BetaWebhookAgentDeletedEventData`

  - `JsonValue type = "agent.deleted"`

  - `String agentId`

    ID of the agent that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Updated Event Data

- `class BetaWebhookAgentUpdatedEventData`

  - `JsonValue type = "agent.updated"`

  - `String agentId`

    ID of the agent that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Archived Event Data

- `class BetaWebhookDeploymentArchivedEventData`

  - `JsonValue type = "deployment.archived"`

  - `String deploymentId`

    ID of the deployment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Created Event Data

- `class BetaWebhookDeploymentCreatedEventData`

  - `JsonValue type = "deployment.created"`

  - `String deploymentId`

    ID of the deployment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Deleted Event Data

- `class BetaWebhookDeploymentDeletedEventData`

  - `JsonValue type = "deployment.deleted"`

  - `String deploymentId`

    ID of the deployment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Paused Event Data

- `class BetaWebhookDeploymentPausedEventData`

  - `JsonValue type = "deployment.paused"`

  - `String deploymentId`

    ID of the deployment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Failed Event Data

- `class BetaWebhookDeploymentRunFailedEventData`

  - `JsonValue type = "deployment_run.failed"`

  - `String deploymentRunId`

    ID of the deployment run that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Started Event Data

- `class BetaWebhookDeploymentRunStartedEventData`

  - `JsonValue type = "deployment_run.started"`

  - `String deploymentRunId`

    ID of the deployment run that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Succeeded Event Data

- `class BetaWebhookDeploymentRunSucceededEventData`

  - `JsonValue type = "deployment_run.succeeded"`

  - `String deploymentRunId`

    ID of the deployment run that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Unpaused Event Data

- `class BetaWebhookDeploymentUnpausedEventData`

  - `JsonValue type = "deployment.unpaused"`

  - `String deploymentId`

    ID of the deployment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Updated Event Data

- `class BetaWebhookDeploymentUpdatedEventData`

  - `JsonValue type = "deployment.updated"`

  - `String deploymentId`

    ID of the deployment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Archived Event Data

- `class BetaWebhookEnvironmentArchivedEventData`

  - `JsonValue type = "environment.archived"`

  - `String environmentId`

    ID of the environment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Created Event Data

- `class BetaWebhookEnvironmentCreatedEventData`

  - `JsonValue type = "environment.created"`

  - `String environmentId`

    ID of the environment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Deleted Event Data

- `class BetaWebhookEnvironmentDeletedEventData`

  - `JsonValue type = "environment.deleted"`

  - `String environmentId`

    ID of the environment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Updated Event Data

- `class BetaWebhookEnvironmentUpdatedEventData`

  - `JsonValue type = "environment.updated"`

  - `String environmentId`

    ID of the environment that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Event

- `class UnwrapWebhookEvent`

  - `JsonValue type = "event"`

    Object type. Always `event` for webhook payloads.

  - `String id`

    Unique event identifier for idempotency.

  - `OffsetDateTime createdAt`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `BetaWebhookEventData data`

    - `class BetaWebhookSessionCreatedEventData`

      - `JsonValue type = "session.created"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionPendingEventData`

      - `JsonValue type = "session.pending"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRunningEventData`

      - `JsonValue type = "session.running"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionIdledEventData`

      - `JsonValue type = "session.idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRequiresActionEventData`

      - `JsonValue type = "session.requires_action"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionArchivedEventData`

      - `JsonValue type = "session.archived"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionDeletedEventData`

      - `JsonValue type = "session.deleted"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRescheduledEventData`

      - `JsonValue type = "session.status_rescheduled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRunStartedEventData`

      - `JsonValue type = "session.status_run_started"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusIdledEventData`

      - `JsonValue type = "session.status_idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusTerminatedEventData`

      - `JsonValue type = "session.status_terminated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadCreatedEventData`

      - `JsonValue type = "session.thread_created"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadIdledEventData`

      - `JsonValue type = "session.thread_idled"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadTerminatedEventData`

      - `JsonValue type = "session.thread_terminated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String sessionThreadId`

        ID of the session thread this event refers to.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `JsonValue type = "session.outcome_evaluation_ended"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCreatedEventData`

      - `JsonValue type = "vault.created"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultArchivedEventData`

      - `JsonValue type = "vault.archived"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultDeletedEventData`

      - `JsonValue type = "vault.deleted"`

      - `String organizationId`

      - `String vaultId`

        ID of the vault that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialCreatedEventData`

      - `JsonValue type = "vault_credential.created"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialArchivedEventData`

      - `JsonValue type = "vault_credential.archived"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialDeletedEventData`

      - `JsonValue type = "vault_credential.deleted"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialRefreshFailedEventData`

      - `JsonValue type = "vault_credential.refresh_failed"`

      - `String organizationId`

      - `String vaultCredentialId`

        ID of the vault credential that triggered the event.

      - `String vaultId`

        ID of the vault that owns this credential.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionUpdatedEventData`

      - `JsonValue type = "session.updated"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentCreatedEventData`

      - `JsonValue type = "agent.created"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentArchivedEventData`

      - `JsonValue type = "agent.archived"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentDeletedEventData`

      - `JsonValue type = "agent.deleted"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentPausedEventData`

      - `JsonValue type = "deployment.paused"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunFailedEventData`

      - `JsonValue type = "deployment_run.failed"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentCreatedEventData`

      - `JsonValue type = "deployment.created"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUpdatedEventData`

      - `JsonValue type = "deployment.updated"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUnpausedEventData`

      - `JsonValue type = "deployment.unpaused"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentUpdatedEventData`

      - `JsonValue type = "agent.updated"`

      - `String agentId`

        ID of the agent that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentArchivedEventData`

      - `JsonValue type = "deployment.archived"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunStartedEventData`

      - `JsonValue type = "deployment_run.started"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentDeletedEventData`

      - `JsonValue type = "deployment.deleted"`

      - `String deploymentId`

        ID of the deployment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunSucceededEventData`

      - `JsonValue type = "deployment_run.succeeded"`

      - `String deploymentRunId`

        ID of the deployment run that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentCreatedEventData`

      - `JsonValue type = "environment.created"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentUpdatedEventData`

      - `JsonValue type = "environment.updated"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentArchivedEventData`

      - `JsonValue type = "environment.archived"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentDeletedEventData`

      - `JsonValue type = "environment.deleted"`

      - `String environmentId`

        ID of the environment that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreCreatedEventData`

      - `JsonValue type = "memory_store.created"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreArchivedEventData`

      - `JsonValue type = "memory_store.archived"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreDeletedEventData`

      - `JsonValue type = "memory_store.deleted"`

      - `String memoryStoreId`

        ID of the memory store that triggered the event.

      - `String organizationId`

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionBudgetReachedEventData`

      - `JsonValue type = "session.budget_reached"`

      - `String organizationId`

      - `String sessionId`

        ID of the session that triggered the event.

      - `String workspaceId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `JsonValue type = "user_profile.enforcement_action_opened"`

      - `String enforcementActionId`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile the enforcement action is on.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `JsonValue type = "user_profile.enforcement_action_resolved"`

      - `String enforcementActionId`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile the enforcement action is on.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `JsonValue type = "user_profile.program_status_updated"`

      - `String organizationId`

      - `String userProfileId`

        ID of the user profile that triggered the event.

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyFailedEventData`

      - `JsonValue type = "external_key.failed"`

      - `String externalKeyId`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyRecoveredEventData`

      - `JsonValue type = "external_key.recovered"`

      - `String externalKeyId`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageFailedEventData`

      - `JsonValue type = "external_storage.failed"`

      - `String externalStorageId`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageRecoveredEventData`

      - `JsonValue type = "external_storage.recovered"`

      - `String externalStorageId`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `String organizationId`

      - `String id`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Beta Webhook Event Data

- `class BetaWebhookEventData: union`

  - `class BetaWebhookSessionCreatedEventData`

    - `JsonValue type = "session.created"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionPendingEventData`

    - `JsonValue type = "session.pending"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionRunningEventData`

    - `JsonValue type = "session.running"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionIdledEventData`

    - `JsonValue type = "session.idled"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionRequiresActionEventData`

    - `JsonValue type = "session.requires_action"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionArchivedEventData`

    - `JsonValue type = "session.archived"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionDeletedEventData`

    - `JsonValue type = "session.deleted"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusRescheduledEventData`

    - `JsonValue type = "session.status_rescheduled"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusRunStartedEventData`

    - `JsonValue type = "session.status_run_started"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusIdledEventData`

    - `JsonValue type = "session.status_idled"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionStatusTerminatedEventData`

    - `JsonValue type = "session.status_terminated"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionThreadCreatedEventData`

    - `JsonValue type = "session.thread_created"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String sessionThreadId`

      ID of the session thread this event refers to.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionThreadIdledEventData`

    - `JsonValue type = "session.thread_idled"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String sessionThreadId`

      ID of the session thread this event refers to.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionThreadTerminatedEventData`

    - `JsonValue type = "session.thread_terminated"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String sessionThreadId`

      ID of the session thread this event refers to.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

    - `JsonValue type = "session.outcome_evaluation_ended"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCreatedEventData`

    - `JsonValue type = "vault.created"`

    - `String organizationId`

    - `String vaultId`

      ID of the vault that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultArchivedEventData`

    - `JsonValue type = "vault.archived"`

    - `String organizationId`

    - `String vaultId`

      ID of the vault that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultDeletedEventData`

    - `JsonValue type = "vault.deleted"`

    - `String organizationId`

    - `String vaultId`

      ID of the vault that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialCreatedEventData`

    - `JsonValue type = "vault_credential.created"`

    - `String organizationId`

    - `String vaultCredentialId`

      ID of the vault credential that triggered the event.

    - `String vaultId`

      ID of the vault that owns this credential.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialArchivedEventData`

    - `JsonValue type = "vault_credential.archived"`

    - `String organizationId`

    - `String vaultCredentialId`

      ID of the vault credential that triggered the event.

    - `String vaultId`

      ID of the vault that owns this credential.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialDeletedEventData`

    - `JsonValue type = "vault_credential.deleted"`

    - `String organizationId`

    - `String vaultCredentialId`

      ID of the vault credential that triggered the event.

    - `String vaultId`

      ID of the vault that owns this credential.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookVaultCredentialRefreshFailedEventData`

    - `JsonValue type = "vault_credential.refresh_failed"`

    - `String organizationId`

    - `String vaultCredentialId`

      ID of the vault credential that triggered the event.

    - `String vaultId`

      ID of the vault that owns this credential.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionUpdatedEventData`

    - `JsonValue type = "session.updated"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentCreatedEventData`

    - `JsonValue type = "agent.created"`

    - `String agentId`

      ID of the agent that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentArchivedEventData`

    - `JsonValue type = "agent.archived"`

    - `String agentId`

      ID of the agent that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentDeletedEventData`

    - `JsonValue type = "agent.deleted"`

    - `String agentId`

      ID of the agent that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentPausedEventData`

    - `JsonValue type = "deployment.paused"`

    - `String deploymentId`

      ID of the deployment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentRunFailedEventData`

    - `JsonValue type = "deployment_run.failed"`

    - `String deploymentRunId`

      ID of the deployment run that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentCreatedEventData`

    - `JsonValue type = "deployment.created"`

    - `String deploymentId`

      ID of the deployment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentUpdatedEventData`

    - `JsonValue type = "deployment.updated"`

    - `String deploymentId`

      ID of the deployment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentUnpausedEventData`

    - `JsonValue type = "deployment.unpaused"`

    - `String deploymentId`

      ID of the deployment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookAgentUpdatedEventData`

    - `JsonValue type = "agent.updated"`

    - `String agentId`

      ID of the agent that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentArchivedEventData`

    - `JsonValue type = "deployment.archived"`

    - `String deploymentId`

      ID of the deployment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentRunStartedEventData`

    - `JsonValue type = "deployment_run.started"`

    - `String deploymentRunId`

      ID of the deployment run that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentDeletedEventData`

    - `JsonValue type = "deployment.deleted"`

    - `String deploymentId`

      ID of the deployment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookDeploymentRunSucceededEventData`

    - `JsonValue type = "deployment_run.succeeded"`

    - `String deploymentRunId`

      ID of the deployment run that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentCreatedEventData`

    - `JsonValue type = "environment.created"`

    - `String environmentId`

      ID of the environment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentUpdatedEventData`

    - `JsonValue type = "environment.updated"`

    - `String environmentId`

      ID of the environment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentArchivedEventData`

    - `JsonValue type = "environment.archived"`

    - `String environmentId`

      ID of the environment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookEnvironmentDeletedEventData`

    - `JsonValue type = "environment.deleted"`

    - `String environmentId`

      ID of the environment that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookMemoryStoreCreatedEventData`

    - `JsonValue type = "memory_store.created"`

    - `String memoryStoreId`

      ID of the memory store that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookMemoryStoreArchivedEventData`

    - `JsonValue type = "memory_store.archived"`

    - `String memoryStoreId`

      ID of the memory store that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookMemoryStoreDeletedEventData`

    - `JsonValue type = "memory_store.deleted"`

    - `String memoryStoreId`

      ID of the memory store that triggered the event.

    - `String organizationId`

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookSessionBudgetReachedEventData`

    - `JsonValue type = "session.budget_reached"`

    - `String organizationId`

    - `String sessionId`

      ID of the session that triggered the event.

    - `String workspaceId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

    - `JsonValue type = "user_profile.enforcement_action_opened"`

    - `String enforcementActionId`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `String organizationId`

    - `String userProfileId`

      ID of the user profile the enforcement action is on.

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

    - `JsonValue type = "user_profile.enforcement_action_resolved"`

    - `String enforcementActionId`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `String organizationId`

    - `String userProfileId`

      ID of the user profile the enforcement action is on.

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

    - `JsonValue type = "user_profile.program_status_updated"`

    - `String organizationId`

    - `String userProfileId`

      ID of the user profile that triggered the event.

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalKeyFailedEventData`

    - `JsonValue type = "external_key.failed"`

    - `String externalKeyId`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `String organizationId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalKeyRecoveredEventData`

    - `JsonValue type = "external_key.recovered"`

    - `String externalKeyId`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `String organizationId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalStorageFailedEventData`

    - `JsonValue type = "external_storage.failed"`

    - `String externalStorageId`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `String organizationId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `class BetaWebhookExternalStorageRecoveredEventData`

    - `JsonValue type = "external_storage.recovered"`

    - `String externalStorageId`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `String organizationId`

    - `String id`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Failed Event Data

- `class BetaWebhookExternalKeyFailedEventData`

  - `JsonValue type = "external_key.failed"`

  - `String externalKeyId`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `String organizationId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Recovered Event Data

- `class BetaWebhookExternalKeyRecoveredEventData`

  - `JsonValue type = "external_key.recovered"`

  - `String externalKeyId`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `String organizationId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Failed Event Data

- `class BetaWebhookExternalStorageFailedEventData`

  - `JsonValue type = "external_storage.failed"`

  - `String externalStorageId`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `String organizationId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Recovered Event Data

- `class BetaWebhookExternalStorageRecoveredEventData`

  - `JsonValue type = "external_storage.recovered"`

  - `String externalStorageId`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `String organizationId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Archived Event Data

- `class BetaWebhookMemoryStoreArchivedEventData`

  - `JsonValue type = "memory_store.archived"`

  - `String memoryStoreId`

    ID of the memory store that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Created Event Data

- `class BetaWebhookMemoryStoreCreatedEventData`

  - `JsonValue type = "memory_store.created"`

  - `String memoryStoreId`

    ID of the memory store that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Deleted Event Data

- `class BetaWebhookMemoryStoreDeletedEventData`

  - `JsonValue type = "memory_store.deleted"`

  - `String memoryStoreId`

    ID of the memory store that triggered the event.

  - `String organizationId`

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Archived Event Data

- `class BetaWebhookSessionArchivedEventData`

  - `JsonValue type = "session.archived"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Budget Reached Event Data

- `class BetaWebhookSessionBudgetReachedEventData`

  - `JsonValue type = "session.budget_reached"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Created Event Data

- `class BetaWebhookSessionCreatedEventData`

  - `JsonValue type = "session.created"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Deleted Event Data

- `class BetaWebhookSessionDeletedEventData`

  - `JsonValue type = "session.deleted"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Idled Event Data

- `class BetaWebhookSessionIdledEventData`

  - `JsonValue type = "session.idled"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Outcome Evaluation Ended Event Data

- `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

  - `JsonValue type = "session.outcome_evaluation_ended"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Pending Event Data

- `class BetaWebhookSessionPendingEventData`

  - `JsonValue type = "session.pending"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Requires Action Event Data

- `class BetaWebhookSessionRequiresActionEventData`

  - `JsonValue type = "session.requires_action"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Running Event Data

- `class BetaWebhookSessionRunningEventData`

  - `JsonValue type = "session.running"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Idled Event Data

- `class BetaWebhookSessionStatusIdledEventData`

  - `JsonValue type = "session.status_idled"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Rescheduled Event Data

- `class BetaWebhookSessionStatusRescheduledEventData`

  - `JsonValue type = "session.status_rescheduled"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Run Started Event Data

- `class BetaWebhookSessionStatusRunStartedEventData`

  - `JsonValue type = "session.status_run_started"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Terminated Event Data

- `class BetaWebhookSessionStatusTerminatedEventData`

  - `JsonValue type = "session.status_terminated"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Created Event Data

- `class BetaWebhookSessionThreadCreatedEventData`

  - `JsonValue type = "session.thread_created"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String sessionThreadId`

    ID of the session thread this event refers to.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Idled Event Data

- `class BetaWebhookSessionThreadIdledEventData`

  - `JsonValue type = "session.thread_idled"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String sessionThreadId`

    ID of the session thread this event refers to.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Terminated Event Data

- `class BetaWebhookSessionThreadTerminatedEventData`

  - `JsonValue type = "session.thread_terminated"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String sessionThreadId`

    ID of the session thread this event refers to.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Updated Event Data

- `class BetaWebhookSessionUpdatedEventData`

  - `JsonValue type = "session.updated"`

  - `String organizationId`

  - `String sessionId`

    ID of the session that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Opened Event Data

- `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

  - `JsonValue type = "user_profile.enforcement_action_opened"`

  - `String enforcementActionId`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `String organizationId`

  - `String userProfileId`

    ID of the user profile the enforcement action is on.

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Resolved Event Data

- `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

  - `JsonValue type = "user_profile.enforcement_action_resolved"`

  - `String enforcementActionId`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `String organizationId`

  - `String userProfileId`

    ID of the user profile the enforcement action is on.

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Program Status Updated Event Data

- `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

  - `JsonValue type = "user_profile.program_status_updated"`

  - `String organizationId`

  - `String userProfileId`

    ID of the user profile that triggered the event.

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Archived Event Data

- `class BetaWebhookVaultArchivedEventData`

  - `JsonValue type = "vault.archived"`

  - `String organizationId`

  - `String vaultId`

    ID of the vault that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Created Event Data

- `class BetaWebhookVaultCreatedEventData`

  - `JsonValue type = "vault.created"`

  - `String organizationId`

  - `String vaultId`

    ID of the vault that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Archived Event Data

- `class BetaWebhookVaultCredentialArchivedEventData`

  - `JsonValue type = "vault_credential.archived"`

  - `String organizationId`

  - `String vaultCredentialId`

    ID of the vault credential that triggered the event.

  - `String vaultId`

    ID of the vault that owns this credential.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Created Event Data

- `class BetaWebhookVaultCredentialCreatedEventData`

  - `JsonValue type = "vault_credential.created"`

  - `String organizationId`

  - `String vaultCredentialId`

    ID of the vault credential that triggered the event.

  - `String vaultId`

    ID of the vault that owns this credential.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Deleted Event Data

- `class BetaWebhookVaultCredentialDeletedEventData`

  - `JsonValue type = "vault_credential.deleted"`

  - `String organizationId`

  - `String vaultCredentialId`

    ID of the vault credential that triggered the event.

  - `String vaultId`

    ID of the vault that owns this credential.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Refresh Failed Event Data

- `class BetaWebhookVaultCredentialRefreshFailedEventData`

  - `JsonValue type = "vault_credential.refresh_failed"`

  - `String organizationId`

  - `String vaultCredentialId`

    ID of the vault credential that triggered the event.

  - `String vaultId`

    ID of the vault that owns this credential.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Deleted Event Data

- `class BetaWebhookVaultDeletedEventData`

  - `JsonValue type = "vault.deleted"`

  - `String organizationId`

  - `String vaultId`

    ID of the vault that triggered the event.

  - `String workspaceId`

  - `String id`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.
