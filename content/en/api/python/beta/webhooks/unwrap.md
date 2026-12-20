---
title: Unwrap
url: https://platform.claude.com/docs/en/api/python/beta/webhooks/unwrap
---

# Unwrap

`beta.webhooks.unwrap(payload, headers, key) -> BetaWebhookEvent`

Verifies the webhook signature from the `webhook-id`, `webhook-timestamp` and `webhook-signature`
headers using your webhook signing key, then parses the payload into an event. Fails if the
signature is missing or invalid.

## Parameters

- `payload: str`

  The body of the incoming webhook request, exactly as received: the signature is computed over these bytes.

- `headers: Mapping[str, str]`

  The HTTP headers of the incoming webhook request. Verification reads `webhook-id`, `webhook-timestamp` and `webhook-signature`.

- `key: Optional[Union[str, bytes]]`

  The webhook signing key. Defaults to the client's `webhook_key` option.

## Returns

- `class BetaWebhookEvent`

  - `type: Literal["event"]`

    Object type. Always `event` for webhook payloads.

  - `id: str`

    Unique event identifier for idempotency.

  - `created_at: datetime`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `data: BetaWebhookEventData`

    - `class BetaWebhookSessionCreatedEventData`

      - `type: Literal["session.created"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionPendingEventData`

      - `type: Literal["session.pending"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRunningEventData`

      - `type: Literal["session.running"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionIdledEventData`

      - `type: Literal["session.idled"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionRequiresActionEventData`

      - `type: Literal["session.requires_action"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionArchivedEventData`

      - `type: Literal["session.archived"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionDeletedEventData`

      - `type: Literal["session.deleted"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRescheduledEventData`

      - `type: Literal["session.status_rescheduled"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusRunStartedEventData`

      - `type: Literal["session.status_run_started"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusIdledEventData`

      - `type: Literal["session.status_idled"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionStatusTerminatedEventData`

      - `type: Literal["session.status_terminated"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadCreatedEventData`

      - `type: Literal["session.thread_created"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `session_thread_id: str`

        ID of the session thread this event refers to.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadIdledEventData`

      - `type: Literal["session.thread_idled"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `session_thread_id: str`

        ID of the session thread this event refers to.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionThreadTerminatedEventData`

      - `type: Literal["session.thread_terminated"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `session_thread_id: str`

        ID of the session thread this event refers to.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionOutcomeEvaluationEndedEventData`

      - `type: Literal["session.outcome_evaluation_ended"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCreatedEventData`

      - `type: Literal["vault.created"]`

      - `organization_id: str`

      - `vault_id: str`

        ID of the vault that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultArchivedEventData`

      - `type: Literal["vault.archived"]`

      - `organization_id: str`

      - `vault_id: str`

        ID of the vault that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultDeletedEventData`

      - `type: Literal["vault.deleted"]`

      - `organization_id: str`

      - `vault_id: str`

        ID of the vault that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialCreatedEventData`

      - `type: Literal["vault_credential.created"]`

      - `organization_id: str`

      - `vault_credential_id: str`

        ID of the vault credential that triggered the event.

      - `vault_id: str`

        ID of the vault that owns this credential.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialArchivedEventData`

      - `type: Literal["vault_credential.archived"]`

      - `organization_id: str`

      - `vault_credential_id: str`

        ID of the vault credential that triggered the event.

      - `vault_id: str`

        ID of the vault that owns this credential.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialDeletedEventData`

      - `type: Literal["vault_credential.deleted"]`

      - `organization_id: str`

      - `vault_credential_id: str`

        ID of the vault credential that triggered the event.

      - `vault_id: str`

        ID of the vault that owns this credential.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookVaultCredentialRefreshFailedEventData`

      - `type: Literal["vault_credential.refresh_failed"]`

      - `organization_id: str`

      - `vault_credential_id: str`

        ID of the vault credential that triggered the event.

      - `vault_id: str`

        ID of the vault that owns this credential.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionUpdatedEventData`

      - `type: Literal["session.updated"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentCreatedEventData`

      - `type: Literal["agent.created"]`

      - `agent_id: str`

        ID of the agent that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentArchivedEventData`

      - `type: Literal["agent.archived"]`

      - `agent_id: str`

        ID of the agent that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentDeletedEventData`

      - `type: Literal["agent.deleted"]`

      - `agent_id: str`

        ID of the agent that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentPausedEventData`

      - `type: Literal["deployment.paused"]`

      - `deployment_id: str`

        ID of the deployment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunFailedEventData`

      - `type: Literal["deployment_run.failed"]`

      - `deployment_run_id: str`

        ID of the deployment run that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentCreatedEventData`

      - `type: Literal["deployment.created"]`

      - `deployment_id: str`

        ID of the deployment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUpdatedEventData`

      - `type: Literal["deployment.updated"]`

      - `deployment_id: str`

        ID of the deployment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentUnpausedEventData`

      - `type: Literal["deployment.unpaused"]`

      - `deployment_id: str`

        ID of the deployment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookAgentUpdatedEventData`

      - `type: Literal["agent.updated"]`

      - `agent_id: str`

        ID of the agent that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentArchivedEventData`

      - `type: Literal["deployment.archived"]`

      - `deployment_id: str`

        ID of the deployment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunStartedEventData`

      - `type: Literal["deployment_run.started"]`

      - `deployment_run_id: str`

        ID of the deployment run that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentDeletedEventData`

      - `type: Literal["deployment.deleted"]`

      - `deployment_id: str`

        ID of the deployment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookDeploymentRunSucceededEventData`

      - `type: Literal["deployment_run.succeeded"]`

      - `deployment_run_id: str`

        ID of the deployment run that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentCreatedEventData`

      - `type: Literal["environment.created"]`

      - `environment_id: str`

        ID of the environment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentUpdatedEventData`

      - `type: Literal["environment.updated"]`

      - `environment_id: str`

        ID of the environment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentArchivedEventData`

      - `type: Literal["environment.archived"]`

      - `environment_id: str`

        ID of the environment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookEnvironmentDeletedEventData`

      - `type: Literal["environment.deleted"]`

      - `environment_id: str`

        ID of the environment that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreCreatedEventData`

      - `type: Literal["memory_store.created"]`

      - `memory_store_id: str`

        ID of the memory store that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreArchivedEventData`

      - `type: Literal["memory_store.archived"]`

      - `memory_store_id: str`

        ID of the memory store that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookMemoryStoreDeletedEventData`

      - `type: Literal["memory_store.deleted"]`

      - `memory_store_id: str`

        ID of the memory store that triggered the event.

      - `organization_id: str`

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookSessionBudgetReachedEventData`

      - `type: Literal["session.budget_reached"]`

      - `organization_id: str`

      - `session_id: str`

        ID of the session that triggered the event.

      - `workspace_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionOpenedEventData`

      - `type: Literal["user_profile.enforcement_action_opened"]`

      - `enforcement_action_id: str`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: str`

      - `user_profile_id: str`

        ID of the user profile the enforcement action is on.

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileEnforcementActionResolvedEventData`

      - `type: Literal["user_profile.enforcement_action_resolved"]`

      - `enforcement_action_id: str`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: str`

      - `user_profile_id: str`

        ID of the user profile the enforcement action is on.

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookUserProfileProgramStatusUpdatedEventData`

      - `type: Literal["user_profile.program_status_updated"]`

      - `organization_id: str`

      - `user_profile_id: str`

        ID of the user profile that triggered the event.

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyFailedEventData`

      - `type: Literal["external_key.failed"]`

      - `external_key_id: str`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalKeyRecoveredEventData`

      - `type: Literal["external_key.recovered"]`

      - `external_key_id: str`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageFailedEventData`

      - `type: Literal["external_storage.failed"]`

      - `external_storage_id: str`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `class BetaWebhookExternalStorageRecoveredEventData`

      - `type: Literal["external_storage.recovered"]`

      - `external_storage_id: str`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: str`

      - `id: str`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

## Example

```python
import os
from anthropic import Anthropic

client = Anthropic(
    api_key=os.environ.get(
        "ANTHROPIC_API_KEY"
    ),  # This is the default and can be omitted
)
# Replace these with the raw body and the HTTP headers of the incoming webhook request.
payload = '{"type":"event","id":"whe_0f1e2d3c4b5a69788796a5b4c3d2e1f0","created_at":"2026-03-15T10:00:00Z","data":{"type":"session.status_idled"}}'
headers = {
    "webhook-id": "msg_0123456789",
    "webhook-timestamp": "1773568800",
    "webhook-signature": "v1,ZmFrZS1zaWduYXR1cmU=",
}
event = client.beta.webhooks.unwrap(
    payload,
    headers=headers,
)
print(event)
```
