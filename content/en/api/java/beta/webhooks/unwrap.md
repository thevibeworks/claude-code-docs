---
title: Unwrap
url: https://platform.claude.com/docs/en/api/java/beta/webhooks/unwrap
---

# Unwrap

`UnwrapWebhookEvent beta().webhooks().unwrap(unwrapParams)`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

## Parameters

- `UnwrapWebhookParams unwrapParams`

  - `String body`

    The body of the incoming webhook request, exactly as received: the signature is computed over these bytes.

  - `Headers headers`

    The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.

  - `Optional<String> secret`

    The webhook signing key. Defaults to the client's `webhookKey` option.

## Returns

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

## Example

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
