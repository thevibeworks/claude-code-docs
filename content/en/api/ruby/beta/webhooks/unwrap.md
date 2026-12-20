---
title: Unwrap
url: https://platform.claude.com/docs/en/api/ruby/beta/webhooks/unwrap
---

# Unwrap

`beta.webhooks.unwrap(payload, headers:, key: @client.webhook_key) -> BetaWebhookEvent`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

## Parameters

- `payload: String`

  The body of the incoming webhook request, exactly as received: the signature is computed over these bytes.

- `headers: Hash<String, String>`

  The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.

- `key: optional String`

  The webhook signing key. Defaults to the client's `webhook_key` option.

## Returns

- `class BetaWebhookEvent`

  - `type: :event`

    Object type. Always `event` for webhook payloads.

  - `id: String`

    Unique event identifier for idempotency.

  - `created_at: Time`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `data: BetaWebhookEventData`

    - `class BetaWebhookSessionCreatedEventData`

      - `type: :"session.created"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionPendingEventData`

      - `type: :"session.pending"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRunningEventData`

      - `type: :"session.running"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionIdledEventData`

      - `type: :"session.idled"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRequiresActionEventData`

      - `type: :"session.requires_action"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionArchivedEventData`

      - `type: :"session.archived"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionDeletedEventData`

      - `type: :"session.deleted"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRescheduledEventData`

      - `type: :"session.status_rescheduled"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRunStartedEventData`

      - `type: :"session.status_run_started"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusIdledEventData`

      - `type: :"session.status_idled"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusTerminatedEventData`

      - `type: :"session.status_terminated"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadCreatedEventData`

      - `type: :"session.thread_created"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `session_thread_id: String`

        ID of the session thread this event refers to.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadIdledEventData`

      - `type: :"session.thread_idled"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `session_thread_id: String`

        ID of the session thread this event refers to.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadTerminatedEventData`

      - `type: :"session.thread_terminated"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `session_thread_id: String`

        ID of the session thread this event refers to.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `type: :"session.outcome_evaluation_ended"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCreatedEventData`

      - `type: :"vault.created"`

      - `organization_id: String`

      - `vault_id: String`

        ID of the vault that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultArchivedEventData`

      - `type: :"vault.archived"`

      - `organization_id: String`

      - `vault_id: String`

        ID of the vault that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultDeletedEventData`

      - `type: :"vault.deleted"`

      - `organization_id: String`

      - `vault_id: String`

        ID of the vault that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialCreatedEventData`

      - `type: :"vault_credential.created"`

      - `organization_id: String`

      - `vault_credential_id: String`

        ID of the vault credential that triggered the event.

      - `vault_id: String`

        ID of the vault that owns this credential.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialArchivedEventData`

      - `type: :"vault_credential.archived"`

      - `organization_id: String`

      - `vault_credential_id: String`

        ID of the vault credential that triggered the event.

      - `vault_id: String`

        ID of the vault that owns this credential.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialDeletedEventData`

      - `type: :"vault_credential.deleted"`

      - `organization_id: String`

      - `vault_credential_id: String`

        ID of the vault credential that triggered the event.

      - `vault_id: String`

        ID of the vault that owns this credential.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialRefreshFailedEventData`

      - `type: :"vault_credential.refresh_failed"`

      - `organization_id: String`

      - `vault_credential_id: String`

        ID of the vault credential that triggered the event.

      - `vault_id: String`

        ID of the vault that owns this credential.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionUpdatedEventData`

      - `type: :"session.updated"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentCreatedEventData`

      - `type: :"agent.created"`

      - `agent_id: String`

        ID of the agent that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentArchivedEventData`

      - `type: :"agent.archived"`

      - `agent_id: String`

        ID of the agent that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentDeletedEventData`

      - `type: :"agent.deleted"`

      - `agent_id: String`

        ID of the agent that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentPausedEventData`

      - `type: :"deployment.paused"`

      - `deployment_id: String`

        ID of the deployment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunFailedEventData`

      - `type: :"deployment_run.failed"`

      - `deployment_run_id: String`

        ID of the deployment run that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentCreatedEventData`

      - `type: :"deployment.created"`

      - `deployment_id: String`

        ID of the deployment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUpdatedEventData`

      - `type: :"deployment.updated"`

      - `deployment_id: String`

        ID of the deployment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUnpausedEventData`

      - `type: :"deployment.unpaused"`

      - `deployment_id: String`

        ID of the deployment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentUpdatedEventData`

      - `type: :"agent.updated"`

      - `agent_id: String`

        ID of the agent that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentArchivedEventData`

      - `type: :"deployment.archived"`

      - `deployment_id: String`

        ID of the deployment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunStartedEventData`

      - `type: :"deployment_run.started"`

      - `deployment_run_id: String`

        ID of the deployment run that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentDeletedEventData`

      - `type: :"deployment.deleted"`

      - `deployment_id: String`

        ID of the deployment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunSucceededEventData`

      - `type: :"deployment_run.succeeded"`

      - `deployment_run_id: String`

        ID of the deployment run that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentCreatedEventData`

      - `type: :"environment.created"`

      - `environment_id: String`

        ID of the environment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentUpdatedEventData`

      - `type: :"environment.updated"`

      - `environment_id: String`

        ID of the environment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentArchivedEventData`

      - `type: :"environment.archived"`

      - `environment_id: String`

        ID of the environment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentDeletedEventData`

      - `type: :"environment.deleted"`

      - `environment_id: String`

        ID of the environment that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreCreatedEventData`

      - `type: :"memory_store.created"`

      - `memory_store_id: String`

        ID of the memory store that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreArchivedEventData`

      - `type: :"memory_store.archived"`

      - `memory_store_id: String`

        ID of the memory store that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreDeletedEventData`

      - `type: :"memory_store.deleted"`

      - `memory_store_id: String`

        ID of the memory store that triggered the event.

      - `organization_id: String`

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionBudgetReachedEventData`

      - `type: :"session.budget_reached"`

      - `organization_id: String`

      - `session_id: String`

        ID of the session that triggered the event.

      - `workspace_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `type: :"user_profile.enforcement_action_opened"`

      - `enforcement_action_id: String`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: String`

      - `user_profile_id: String`

        ID of the user profile the enforcement action is on.

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `type: :"user_profile.enforcement_action_resolved"`

      - `enforcement_action_id: String`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: String`

      - `user_profile_id: String`

        ID of the user profile the enforcement action is on.

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `type: :"user_profile.program_status_updated"`

      - `organization_id: String`

      - `user_profile_id: String`

        ID of the user profile that triggered the event.

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyFailedEventData`

      - `type: :"external_key.failed"`

      - `external_key_id: String`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyRecoveredEventData`

      - `type: :"external_key.recovered"`

      - `external_key_id: String`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageFailedEventData`

      - `type: :"external_storage.failed"`

      - `external_storage_id: String`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageRecoveredEventData`

      - `type: :"external_storage.recovered"`

      - `external_storage_id: String`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: String`

      - `id: String`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

## Example

```ruby
require "anthropic"

anthropic = Anthropic::Client.new(api_key: "my-anthropic-api-key")

# Replace these with the raw body and the HTTP headers of the incoming webhook request.
payload = '{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}'
headers = {
  "webhook-id" => "msg_0123456789",
  "webhook-timestamp" => "1773568800",
  "webhook-signature" => "v1,ZmFrZS1zaWduYXR1cmU="
}
event = anthropic.beta.webhooks.unwrap(payload, headers: headers)

puts(event)
```
