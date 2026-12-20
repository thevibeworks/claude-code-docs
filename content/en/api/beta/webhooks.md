---
title: Webhooks
url: https://platform.claude.com/docs/en/api/beta/webhooks
---

# Webhooks

## Domain types

### Beta Webhook Agent Archived Event Data

- `BetaWebhookAgentArchivedEventData object`

  - `type: "agent.archived"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Created Event Data

- `BetaWebhookAgentCreatedEventData object`

  - `type: "agent.created"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Deleted Event Data

- `BetaWebhookAgentDeletedEventData object`

  - `type: "agent.deleted"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Updated Event Data

- `BetaWebhookAgentUpdatedEventData object`

  - `type: "agent.updated"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Archived Event Data

- `BetaWebhookDeploymentArchivedEventData object`

  - `type: "deployment.archived"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Created Event Data

- `BetaWebhookDeploymentCreatedEventData object`

  - `type: "deployment.created"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Deleted Event Data

- `BetaWebhookDeploymentDeletedEventData object`

  - `type: "deployment.deleted"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Paused Event Data

- `BetaWebhookDeploymentPausedEventData object`

  - `type: "deployment.paused"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Failed Event Data

- `BetaWebhookDeploymentRunFailedEventData object`

  - `type: "deployment_run.failed"`

  - `deployment_run_id: string`

    ID of the deployment run that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Started Event Data

- `BetaWebhookDeploymentRunStartedEventData object`

  - `type: "deployment_run.started"`

  - `deployment_run_id: string`

    ID of the deployment run that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Succeeded Event Data

- `BetaWebhookDeploymentRunSucceededEventData object`

  - `type: "deployment_run.succeeded"`

  - `deployment_run_id: string`

    ID of the deployment run that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Unpaused Event Data

- `BetaWebhookDeploymentUnpausedEventData object`

  - `type: "deployment.unpaused"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Updated Event Data

- `BetaWebhookDeploymentUpdatedEventData object`

  - `type: "deployment.updated"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Archived Event Data

- `BetaWebhookEnvironmentArchivedEventData object`

  - `type: "environment.archived"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Created Event Data

- `BetaWebhookEnvironmentCreatedEventData object`

  - `type: "environment.created"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Deleted Event Data

- `BetaWebhookEnvironmentDeletedEventData object`

  - `type: "environment.deleted"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Updated Event Data

- `BetaWebhookEnvironmentUpdatedEventData object`

  - `type: "environment.updated"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Event

- `BetaWebhookEvent object`

  - `type: "event"`

    Object type. Always `event` for webhook payloads.

  - `id: string`

    Unique event identifier for idempotency.

  - `created_at: string`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `data: BetaWebhookEventData`

    - `BetaWebhookSessionCreatedEventData object`

      - `type: "session.created"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionPendingEventData object`

      - `type: "session.pending"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionRunningEventData object`

      - `type: "session.running"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionIdledEventData object`

      - `type: "session.idled"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionRequiresActionEventData object`

      - `type: "session.requires_action"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionArchivedEventData object`

      - `type: "session.archived"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionDeletedEventData object`

      - `type: "session.deleted"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionStatusRescheduledEventData object`

      - `type: "session.status_rescheduled"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionStatusRunStartedEventData object`

      - `type: "session.status_run_started"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionStatusIdledEventData object`

      - `type: "session.status_idled"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionStatusTerminatedEventData object`

      - `type: "session.status_terminated"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionThreadCreatedEventData object`

      - `type: "session.thread_created"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `session_thread_id: string`

        ID of the session thread this event refers to.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionThreadIdledEventData object`

      - `type: "session.thread_idled"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `session_thread_id: string`

        ID of the session thread this event refers to.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionThreadTerminatedEventData object`

      - `type: "session.thread_terminated"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `session_thread_id: string`

        ID of the session thread this event refers to.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionOutcomeEvaluationEndedEventData object`

      - `type: "session.outcome_evaluation_ended"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookVaultCreatedEventData object`

      - `type: "vault.created"`

      - `organization_id: string`

      - `vault_id: string`

        ID of the vault that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookVaultArchivedEventData object`

      - `type: "vault.archived"`

      - `organization_id: string`

      - `vault_id: string`

        ID of the vault that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookVaultDeletedEventData object`

      - `type: "vault.deleted"`

      - `organization_id: string`

      - `vault_id: string`

        ID of the vault that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookVaultCredentialCreatedEventData object`

      - `type: "vault_credential.created"`

      - `organization_id: string`

      - `vault_credential_id: string`

        ID of the vault credential that triggered the event.

      - `vault_id: string`

        ID of the vault that owns this credential.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookVaultCredentialArchivedEventData object`

      - `type: "vault_credential.archived"`

      - `organization_id: string`

      - `vault_credential_id: string`

        ID of the vault credential that triggered the event.

      - `vault_id: string`

        ID of the vault that owns this credential.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookVaultCredentialDeletedEventData object`

      - `type: "vault_credential.deleted"`

      - `organization_id: string`

      - `vault_credential_id: string`

        ID of the vault credential that triggered the event.

      - `vault_id: string`

        ID of the vault that owns this credential.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookVaultCredentialRefreshFailedEventData object`

      - `type: "vault_credential.refresh_failed"`

      - `organization_id: string`

      - `vault_credential_id: string`

        ID of the vault credential that triggered the event.

      - `vault_id: string`

        ID of the vault that owns this credential.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionUpdatedEventData object`

      - `type: "session.updated"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookAgentCreatedEventData object`

      - `type: "agent.created"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookAgentArchivedEventData object`

      - `type: "agent.archived"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookAgentDeletedEventData object`

      - `type: "agent.deleted"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentPausedEventData object`

      - `type: "deployment.paused"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentRunFailedEventData object`

      - `type: "deployment_run.failed"`

      - `deployment_run_id: string`

        ID of the deployment run that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentCreatedEventData object`

      - `type: "deployment.created"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentUpdatedEventData object`

      - `type: "deployment.updated"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentUnpausedEventData object`

      - `type: "deployment.unpaused"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookAgentUpdatedEventData object`

      - `type: "agent.updated"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentArchivedEventData object`

      - `type: "deployment.archived"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentRunStartedEventData object`

      - `type: "deployment_run.started"`

      - `deployment_run_id: string`

        ID of the deployment run that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentDeletedEventData object`

      - `type: "deployment.deleted"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookDeploymentRunSucceededEventData object`

      - `type: "deployment_run.succeeded"`

      - `deployment_run_id: string`

        ID of the deployment run that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookEnvironmentCreatedEventData object`

      - `type: "environment.created"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookEnvironmentUpdatedEventData object`

      - `type: "environment.updated"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookEnvironmentArchivedEventData object`

      - `type: "environment.archived"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookEnvironmentDeletedEventData object`

      - `type: "environment.deleted"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookMemoryStoreCreatedEventData object`

      - `type: "memory_store.created"`

      - `memory_store_id: string`

        ID of the memory store that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookMemoryStoreArchivedEventData object`

      - `type: "memory_store.archived"`

      - `memory_store_id: string`

        ID of the memory store that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookMemoryStoreDeletedEventData object`

      - `type: "memory_store.deleted"`

      - `memory_store_id: string`

        ID of the memory store that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookSessionBudgetReachedEventData object`

      - `type: "session.budget_reached"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookUserProfileEnforcementActionOpenedEventData object`

      - `type: "user_profile.enforcement_action_opened"`

      - `enforcement_action_id: string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: string`

      - `user_profile_id: string`

        ID of the user profile the enforcement action is on.

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookUserProfileEnforcementActionResolvedEventData object`

      - `type: "user_profile.enforcement_action_resolved"`

      - `enforcement_action_id: string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: string`

      - `user_profile_id: string`

        ID of the user profile the enforcement action is on.

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookUserProfileProgramStatusUpdatedEventData object`

      - `type: "user_profile.program_status_updated"`

      - `organization_id: string`

      - `user_profile_id: string`

        ID of the user profile that triggered the event.

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookExternalKeyFailedEventData object`

      - `type: "external_key.failed"`

      - `external_key_id: string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookExternalKeyRecoveredEventData object`

      - `type: "external_key.recovered"`

      - `external_key_id: string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookExternalStorageFailedEventData object`

      - `type: "external_storage.failed"`

      - `external_storage_id: string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `BetaWebhookExternalStorageRecoveredEventData object`

      - `type: "external_storage.recovered"`

      - `external_storage_id: string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Beta Webhook Event Data

- `BetaWebhookEventData = BetaWebhookSessionCreatedEventData or BetaWebhookSessionPendingEventData or BetaWebhookSessionRunningEventData or 48 more`

  - `BetaWebhookSessionCreatedEventData object`

    - `type: "session.created"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionPendingEventData object`

    - `type: "session.pending"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionRunningEventData object`

    - `type: "session.running"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionIdledEventData object`

    - `type: "session.idled"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionRequiresActionEventData object`

    - `type: "session.requires_action"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionArchivedEventData object`

    - `type: "session.archived"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionDeletedEventData object`

    - `type: "session.deleted"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionStatusRescheduledEventData object`

    - `type: "session.status_rescheduled"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionStatusRunStartedEventData object`

    - `type: "session.status_run_started"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionStatusIdledEventData object`

    - `type: "session.status_idled"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionStatusTerminatedEventData object`

    - `type: "session.status_terminated"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionThreadCreatedEventData object`

    - `type: "session.thread_created"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `session_thread_id: string`

      ID of the session thread this event refers to.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionThreadIdledEventData object`

    - `type: "session.thread_idled"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `session_thread_id: string`

      ID of the session thread this event refers to.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionThreadTerminatedEventData object`

    - `type: "session.thread_terminated"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `session_thread_id: string`

      ID of the session thread this event refers to.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionOutcomeEvaluationEndedEventData object`

    - `type: "session.outcome_evaluation_ended"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookVaultCreatedEventData object`

    - `type: "vault.created"`

    - `organization_id: string`

    - `vault_id: string`

      ID of the vault that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookVaultArchivedEventData object`

    - `type: "vault.archived"`

    - `organization_id: string`

    - `vault_id: string`

      ID of the vault that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookVaultDeletedEventData object`

    - `type: "vault.deleted"`

    - `organization_id: string`

    - `vault_id: string`

      ID of the vault that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookVaultCredentialCreatedEventData object`

    - `type: "vault_credential.created"`

    - `organization_id: string`

    - `vault_credential_id: string`

      ID of the vault credential that triggered the event.

    - `vault_id: string`

      ID of the vault that owns this credential.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookVaultCredentialArchivedEventData object`

    - `type: "vault_credential.archived"`

    - `organization_id: string`

    - `vault_credential_id: string`

      ID of the vault credential that triggered the event.

    - `vault_id: string`

      ID of the vault that owns this credential.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookVaultCredentialDeletedEventData object`

    - `type: "vault_credential.deleted"`

    - `organization_id: string`

    - `vault_credential_id: string`

      ID of the vault credential that triggered the event.

    - `vault_id: string`

      ID of the vault that owns this credential.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookVaultCredentialRefreshFailedEventData object`

    - `type: "vault_credential.refresh_failed"`

    - `organization_id: string`

    - `vault_credential_id: string`

      ID of the vault credential that triggered the event.

    - `vault_id: string`

      ID of the vault that owns this credential.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionUpdatedEventData object`

    - `type: "session.updated"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookAgentCreatedEventData object`

    - `type: "agent.created"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookAgentArchivedEventData object`

    - `type: "agent.archived"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookAgentDeletedEventData object`

    - `type: "agent.deleted"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentPausedEventData object`

    - `type: "deployment.paused"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentRunFailedEventData object`

    - `type: "deployment_run.failed"`

    - `deployment_run_id: string`

      ID of the deployment run that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentCreatedEventData object`

    - `type: "deployment.created"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentUpdatedEventData object`

    - `type: "deployment.updated"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentUnpausedEventData object`

    - `type: "deployment.unpaused"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookAgentUpdatedEventData object`

    - `type: "agent.updated"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentArchivedEventData object`

    - `type: "deployment.archived"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentRunStartedEventData object`

    - `type: "deployment_run.started"`

    - `deployment_run_id: string`

      ID of the deployment run that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentDeletedEventData object`

    - `type: "deployment.deleted"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookDeploymentRunSucceededEventData object`

    - `type: "deployment_run.succeeded"`

    - `deployment_run_id: string`

      ID of the deployment run that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookEnvironmentCreatedEventData object`

    - `type: "environment.created"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookEnvironmentUpdatedEventData object`

    - `type: "environment.updated"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookEnvironmentArchivedEventData object`

    - `type: "environment.archived"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookEnvironmentDeletedEventData object`

    - `type: "environment.deleted"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookMemoryStoreCreatedEventData object`

    - `type: "memory_store.created"`

    - `memory_store_id: string`

      ID of the memory store that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookMemoryStoreArchivedEventData object`

    - `type: "memory_store.archived"`

    - `memory_store_id: string`

      ID of the memory store that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookMemoryStoreDeletedEventData object`

    - `type: "memory_store.deleted"`

    - `memory_store_id: string`

      ID of the memory store that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookSessionBudgetReachedEventData object`

    - `type: "session.budget_reached"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookUserProfileEnforcementActionOpenedEventData object`

    - `type: "user_profile.enforcement_action_opened"`

    - `enforcement_action_id: string`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `organization_id: string`

    - `user_profile_id: string`

      ID of the user profile the enforcement action is on.

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookUserProfileEnforcementActionResolvedEventData object`

    - `type: "user_profile.enforcement_action_resolved"`

    - `enforcement_action_id: string`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `organization_id: string`

    - `user_profile_id: string`

      ID of the user profile the enforcement action is on.

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookUserProfileProgramStatusUpdatedEventData object`

    - `type: "user_profile.program_status_updated"`

    - `organization_id: string`

    - `user_profile_id: string`

      ID of the user profile that triggered the event.

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookExternalKeyFailedEventData object`

    - `type: "external_key.failed"`

    - `external_key_id: string`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookExternalKeyRecoveredEventData object`

    - `type: "external_key.recovered"`

    - `external_key_id: string`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookExternalStorageFailedEventData object`

    - `type: "external_storage.failed"`

    - `external_storage_id: string`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `BetaWebhookExternalStorageRecoveredEventData object`

    - `type: "external_storage.recovered"`

    - `external_storage_id: string`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Failed Event Data

- `BetaWebhookExternalKeyFailedEventData object`

  - `type: "external_key.failed"`

  - `external_key_id: string`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Recovered Event Data

- `BetaWebhookExternalKeyRecoveredEventData object`

  - `type: "external_key.recovered"`

  - `external_key_id: string`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Failed Event Data

- `BetaWebhookExternalStorageFailedEventData object`

  - `type: "external_storage.failed"`

  - `external_storage_id: string`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Recovered Event Data

- `BetaWebhookExternalStorageRecoveredEventData object`

  - `type: "external_storage.recovered"`

  - `external_storage_id: string`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Archived Event Data

- `BetaWebhookMemoryStoreArchivedEventData object`

  - `type: "memory_store.archived"`

  - `memory_store_id: string`

    ID of the memory store that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Created Event Data

- `BetaWebhookMemoryStoreCreatedEventData object`

  - `type: "memory_store.created"`

  - `memory_store_id: string`

    ID of the memory store that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Deleted Event Data

- `BetaWebhookMemoryStoreDeletedEventData object`

  - `type: "memory_store.deleted"`

  - `memory_store_id: string`

    ID of the memory store that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Archived Event Data

- `BetaWebhookSessionArchivedEventData object`

  - `type: "session.archived"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Budget Reached Event Data

- `BetaWebhookSessionBudgetReachedEventData object`

  - `type: "session.budget_reached"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Created Event Data

- `BetaWebhookSessionCreatedEventData object`

  - `type: "session.created"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Deleted Event Data

- `BetaWebhookSessionDeletedEventData object`

  - `type: "session.deleted"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Idled Event Data

- `BetaWebhookSessionIdledEventData object`

  - `type: "session.idled"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Outcome Evaluation Ended Event Data

- `BetaWebhookSessionOutcomeEvaluationEndedEventData object`

  - `type: "session.outcome_evaluation_ended"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Pending Event Data

- `BetaWebhookSessionPendingEventData object`

  - `type: "session.pending"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Requires Action Event Data

- `BetaWebhookSessionRequiresActionEventData object`

  - `type: "session.requires_action"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Running Event Data

- `BetaWebhookSessionRunningEventData object`

  - `type: "session.running"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Idled Event Data

- `BetaWebhookSessionStatusIdledEventData object`

  - `type: "session.status_idled"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Rescheduled Event Data

- `BetaWebhookSessionStatusRescheduledEventData object`

  - `type: "session.status_rescheduled"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Run Started Event Data

- `BetaWebhookSessionStatusRunStartedEventData object`

  - `type: "session.status_run_started"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Terminated Event Data

- `BetaWebhookSessionStatusTerminatedEventData object`

  - `type: "session.status_terminated"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Created Event Data

- `BetaWebhookSessionThreadCreatedEventData object`

  - `type: "session.thread_created"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `session_thread_id: string`

    ID of the session thread this event refers to.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Idled Event Data

- `BetaWebhookSessionThreadIdledEventData object`

  - `type: "session.thread_idled"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `session_thread_id: string`

    ID of the session thread this event refers to.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Terminated Event Data

- `BetaWebhookSessionThreadTerminatedEventData object`

  - `type: "session.thread_terminated"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `session_thread_id: string`

    ID of the session thread this event refers to.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Updated Event Data

- `BetaWebhookSessionUpdatedEventData object`

  - `type: "session.updated"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Opened Event Data

- `BetaWebhookUserProfileEnforcementActionOpenedEventData object`

  - `type: "user_profile.enforcement_action_opened"`

  - `enforcement_action_id: string`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `organization_id: string`

  - `user_profile_id: string`

    ID of the user profile the enforcement action is on.

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Resolved Event Data

- `BetaWebhookUserProfileEnforcementActionResolvedEventData object`

  - `type: "user_profile.enforcement_action_resolved"`

  - `enforcement_action_id: string`

    ID (`enac_...`) of the enforcement action that was opened or resolved.

  - `organization_id: string`

  - `user_profile_id: string`

    ID of the user profile the enforcement action is on.

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Program Status Updated Event Data

- `BetaWebhookUserProfileProgramStatusUpdatedEventData object`

  - `type: "user_profile.program_status_updated"`

  - `organization_id: string`

  - `user_profile_id: string`

    ID of the user profile that triggered the event.

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Archived Event Data

- `BetaWebhookVaultArchivedEventData object`

  - `type: "vault.archived"`

  - `organization_id: string`

  - `vault_id: string`

    ID of the vault that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Created Event Data

- `BetaWebhookVaultCreatedEventData object`

  - `type: "vault.created"`

  - `organization_id: string`

  - `vault_id: string`

    ID of the vault that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Archived Event Data

- `BetaWebhookVaultCredentialArchivedEventData object`

  - `type: "vault_credential.archived"`

  - `organization_id: string`

  - `vault_credential_id: string`

    ID of the vault credential that triggered the event.

  - `vault_id: string`

    ID of the vault that owns this credential.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Created Event Data

- `BetaWebhookVaultCredentialCreatedEventData object`

  - `type: "vault_credential.created"`

  - `organization_id: string`

  - `vault_credential_id: string`

    ID of the vault credential that triggered the event.

  - `vault_id: string`

    ID of the vault that owns this credential.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Deleted Event Data

- `BetaWebhookVaultCredentialDeletedEventData object`

  - `type: "vault_credential.deleted"`

  - `organization_id: string`

  - `vault_credential_id: string`

    ID of the vault credential that triggered the event.

  - `vault_id: string`

    ID of the vault that owns this credential.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Refresh Failed Event Data

- `BetaWebhookVaultCredentialRefreshFailedEventData object`

  - `type: "vault_credential.refresh_failed"`

  - `organization_id: string`

  - `vault_credential_id: string`

    ID of the vault credential that triggered the event.

  - `vault_id: string`

    ID of the vault that owns this credential.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Deleted Event Data

- `BetaWebhookVaultDeletedEventData object`

  - `type: "vault.deleted"`

  - `organization_id: string`

  - `vault_id: string`

    ID of the vault that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.
