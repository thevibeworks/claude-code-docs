---
title: Webhooks
url: https://platform.claude.com/docs/en/api/cli/beta/webhooks
---

# Webhooks

## Domain types

### Beta Webhook Agent Archived Event Data

- `beta_webhook_agent_archived_event_data: object`

  - `type: "agent.archived"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Created Event Data

- `beta_webhook_agent_created_event_data: object`

  - `type: "agent.created"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Deleted Event Data

- `beta_webhook_agent_deleted_event_data: object`

  - `type: "agent.deleted"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Agent Updated Event Data

- `beta_webhook_agent_updated_event_data: object`

  - `type: "agent.updated"`

  - `agent_id: string`

    ID of the agent that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Archived Event Data

- `beta_webhook_deployment_archived_event_data: object`

  - `type: "deployment.archived"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Created Event Data

- `beta_webhook_deployment_created_event_data: object`

  - `type: "deployment.created"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Deleted Event Data

- `beta_webhook_deployment_deleted_event_data: object`

  - `type: "deployment.deleted"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Paused Event Data

- `beta_webhook_deployment_paused_event_data: object`

  - `type: "deployment.paused"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Failed Event Data

- `beta_webhook_deployment_run_failed_event_data: object`

  - `type: "deployment_run.failed"`

  - `deployment_run_id: string`

    ID of the deployment run that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Started Event Data

- `beta_webhook_deployment_run_started_event_data: object`

  - `type: "deployment_run.started"`

  - `deployment_run_id: string`

    ID of the deployment run that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Run Succeeded Event Data

- `beta_webhook_deployment_run_succeeded_event_data: object`

  - `type: "deployment_run.succeeded"`

  - `deployment_run_id: string`

    ID of the deployment run that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Unpaused Event Data

- `beta_webhook_deployment_unpaused_event_data: object`

  - `type: "deployment.unpaused"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Deployment Updated Event Data

- `beta_webhook_deployment_updated_event_data: object`

  - `type: "deployment.updated"`

  - `deployment_id: string`

    ID of the deployment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Archived Event Data

- `beta_webhook_environment_archived_event_data: object`

  - `type: "environment.archived"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Created Event Data

- `beta_webhook_environment_created_event_data: object`

  - `type: "environment.created"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Deleted Event Data

- `beta_webhook_environment_deleted_event_data: object`

  - `type: "environment.deleted"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Environment Updated Event Data

- `beta_webhook_environment_updated_event_data: object`

  - `type: "environment.updated"`

  - `environment_id: string`

    ID of the environment that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Event

- `beta_webhook_event: object`

  - `type: "event"`

    Object type. Always `event` for webhook payloads.

  - `id: string`

    Unique event identifier for idempotency.

  - `created_at: string`

    RFC 3339 timestamp when the event occurred.

    format: date-time

  - `data: BetaWebhookSessionCreatedEventData or BetaWebhookSessionPendingEventData or BetaWebhookSessionRunningEventData or 48 more`

    - `beta_webhook_session_created_event_data: object`

      - `type: "session.created"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_pending_event_data: object`

      - `type: "session.pending"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_running_event_data: object`

      - `type: "session.running"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_idled_event_data: object`

      - `type: "session.idled"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_requires_action_event_data: object`

      - `type: "session.requires_action"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_archived_event_data: object`

      - `type: "session.archived"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_deleted_event_data: object`

      - `type: "session.deleted"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_status_rescheduled_event_data: object`

      - `type: "session.status_rescheduled"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_status_run_started_event_data: object`

      - `type: "session.status_run_started"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_status_idled_event_data: object`

      - `type: "session.status_idled"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_status_terminated_event_data: object`

      - `type: "session.status_terminated"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_thread_created_event_data: object`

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

    - `beta_webhook_session_thread_idled_event_data: object`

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

    - `beta_webhook_session_thread_terminated_event_data: object`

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

    - `beta_webhook_session_outcome_evaluation_ended_event_data: object`

      - `type: "session.outcome_evaluation_ended"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_vault_created_event_data: object`

      - `type: "vault.created"`

      - `organization_id: string`

      - `vault_id: string`

        ID of the vault that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_vault_archived_event_data: object`

      - `type: "vault.archived"`

      - `organization_id: string`

      - `vault_id: string`

        ID of the vault that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_vault_deleted_event_data: object`

      - `type: "vault.deleted"`

      - `organization_id: string`

      - `vault_id: string`

        ID of the vault that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_vault_credential_created_event_data: object`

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

    - `beta_webhook_vault_credential_archived_event_data: object`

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

    - `beta_webhook_vault_credential_deleted_event_data: object`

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

    - `beta_webhook_vault_credential_refresh_failed_event_data: object`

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

    - `beta_webhook_session_updated_event_data: object`

      - `type: "session.updated"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_agent_created_event_data: object`

      - `type: "agent.created"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_agent_archived_event_data: object`

      - `type: "agent.archived"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_agent_deleted_event_data: object`

      - `type: "agent.deleted"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_paused_event_data: object`

      - `type: "deployment.paused"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_run_failed_event_data: object`

      - `type: "deployment_run.failed"`

      - `deployment_run_id: string`

        ID of the deployment run that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_created_event_data: object`

      - `type: "deployment.created"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_updated_event_data: object`

      - `type: "deployment.updated"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_unpaused_event_data: object`

      - `type: "deployment.unpaused"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_agent_updated_event_data: object`

      - `type: "agent.updated"`

      - `agent_id: string`

        ID of the agent that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_archived_event_data: object`

      - `type: "deployment.archived"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_run_started_event_data: object`

      - `type: "deployment_run.started"`

      - `deployment_run_id: string`

        ID of the deployment run that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_deleted_event_data: object`

      - `type: "deployment.deleted"`

      - `deployment_id: string`

        ID of the deployment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_deployment_run_succeeded_event_data: object`

      - `type: "deployment_run.succeeded"`

      - `deployment_run_id: string`

        ID of the deployment run that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_environment_created_event_data: object`

      - `type: "environment.created"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_environment_updated_event_data: object`

      - `type: "environment.updated"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_environment_archived_event_data: object`

      - `type: "environment.archived"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_environment_deleted_event_data: object`

      - `type: "environment.deleted"`

      - `environment_id: string`

        ID of the environment that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_memory_store_created_event_data: object`

      - `type: "memory_store.created"`

      - `memory_store_id: string`

        ID of the memory store that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_memory_store_archived_event_data: object`

      - `type: "memory_store.archived"`

      - `memory_store_id: string`

        ID of the memory store that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_memory_store_deleted_event_data: object`

      - `type: "memory_store.deleted"`

      - `memory_store_id: string`

        ID of the memory store that triggered the event.

      - `organization_id: string`

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_session_budget_reached_event_data: object`

      - `type: "session.budget_reached"`

      - `organization_id: string`

      - `session_id: string`

        ID of the session that triggered the event.

      - `workspace_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_user_profile_enforcement_action_opened_event_data: object`

      - `type: "user_profile.enforcement_action_opened"`

      - `enforcement_action_id: string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: string`

      - `user_profile_id: string`

        ID of the user profile the enforcement action is on.

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_user_profile_enforcement_action_resolved_event_data: object`

      - `type: "user_profile.enforcement_action_resolved"`

      - `enforcement_action_id: string`

        ID (`enac_...`) of the enforcement action that was opened or resolved.

      - `organization_id: string`

      - `user_profile_id: string`

        ID of the user profile the enforcement action is on.

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_user_profile_program_status_updated_event_data: object`

      - `type: "user_profile.program_status_updated"`

      - `organization_id: string`

      - `user_profile_id: string`

        ID of the user profile that triggered the event.

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_external_key_failed_event_data: object`

      - `type: "external_key.failed"`

      - `external_key_id: string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_external_key_recovered_event_data: object`

      - `type: "external_key.recovered"`

      - `external_key_id: string`

        ID (`ekey_...`) of the external key that stopped working or works again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_external_storage_failed_event_data: object`

      - `type: "external_storage.failed"`

      - `external_storage_id: string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

    - `beta_webhook_external_storage_recovered_event_data: object`

      - `type: "external_storage.recovered"`

      - `external_storage_id: string`

        ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

      - `organization_id: string`

      - `id: string`

        **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

        ID of the resource named by the prefix of `type`.

### Beta Webhook Event Data

- `beta_webhook_event_data: BetaWebhookSessionCreatedEventData or BetaWebhookSessionPendingEventData or BetaWebhookSessionRunningEventData or 48 more`

  - `beta_webhook_session_created_event_data: object`

    - `type: "session.created"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_pending_event_data: object`

    - `type: "session.pending"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_running_event_data: object`

    - `type: "session.running"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_idled_event_data: object`

    - `type: "session.idled"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_requires_action_event_data: object`

    - `type: "session.requires_action"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_archived_event_data: object`

    - `type: "session.archived"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_deleted_event_data: object`

    - `type: "session.deleted"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_status_rescheduled_event_data: object`

    - `type: "session.status_rescheduled"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_status_run_started_event_data: object`

    - `type: "session.status_run_started"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_status_idled_event_data: object`

    - `type: "session.status_idled"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_status_terminated_event_data: object`

    - `type: "session.status_terminated"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_thread_created_event_data: object`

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

  - `beta_webhook_session_thread_idled_event_data: object`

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

  - `beta_webhook_session_thread_terminated_event_data: object`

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

  - `beta_webhook_session_outcome_evaluation_ended_event_data: object`

    - `type: "session.outcome_evaluation_ended"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_vault_created_event_data: object`

    - `type: "vault.created"`

    - `organization_id: string`

    - `vault_id: string`

      ID of the vault that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_vault_archived_event_data: object`

    - `type: "vault.archived"`

    - `organization_id: string`

    - `vault_id: string`

      ID of the vault that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_vault_deleted_event_data: object`

    - `type: "vault.deleted"`

    - `organization_id: string`

    - `vault_id: string`

      ID of the vault that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_vault_credential_created_event_data: object`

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

  - `beta_webhook_vault_credential_archived_event_data: object`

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

  - `beta_webhook_vault_credential_deleted_event_data: object`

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

  - `beta_webhook_vault_credential_refresh_failed_event_data: object`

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

  - `beta_webhook_session_updated_event_data: object`

    - `type: "session.updated"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_agent_created_event_data: object`

    - `type: "agent.created"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_agent_archived_event_data: object`

    - `type: "agent.archived"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_agent_deleted_event_data: object`

    - `type: "agent.deleted"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_paused_event_data: object`

    - `type: "deployment.paused"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_run_failed_event_data: object`

    - `type: "deployment_run.failed"`

    - `deployment_run_id: string`

      ID of the deployment run that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_created_event_data: object`

    - `type: "deployment.created"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_updated_event_data: object`

    - `type: "deployment.updated"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_unpaused_event_data: object`

    - `type: "deployment.unpaused"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_agent_updated_event_data: object`

    - `type: "agent.updated"`

    - `agent_id: string`

      ID of the agent that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_archived_event_data: object`

    - `type: "deployment.archived"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_run_started_event_data: object`

    - `type: "deployment_run.started"`

    - `deployment_run_id: string`

      ID of the deployment run that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_deleted_event_data: object`

    - `type: "deployment.deleted"`

    - `deployment_id: string`

      ID of the deployment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_deployment_run_succeeded_event_data: object`

    - `type: "deployment_run.succeeded"`

    - `deployment_run_id: string`

      ID of the deployment run that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_environment_created_event_data: object`

    - `type: "environment.created"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_environment_updated_event_data: object`

    - `type: "environment.updated"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_environment_archived_event_data: object`

    - `type: "environment.archived"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_environment_deleted_event_data: object`

    - `type: "environment.deleted"`

    - `environment_id: string`

      ID of the environment that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_memory_store_created_event_data: object`

    - `type: "memory_store.created"`

    - `memory_store_id: string`

      ID of the memory store that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_memory_store_archived_event_data: object`

    - `type: "memory_store.archived"`

    - `memory_store_id: string`

      ID of the memory store that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_memory_store_deleted_event_data: object`

    - `type: "memory_store.deleted"`

    - `memory_store_id: string`

      ID of the memory store that triggered the event.

    - `organization_id: string`

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_session_budget_reached_event_data: object`

    - `type: "session.budget_reached"`

    - `organization_id: string`

    - `session_id: string`

      ID of the session that triggered the event.

    - `workspace_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_user_profile_enforcement_action_opened_event_data: object`

    - `type: "user_profile.enforcement_action_opened"`

    - `enforcement_action_id: string`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `organization_id: string`

    - `user_profile_id: string`

      ID of the user profile the enforcement action is on.

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_user_profile_enforcement_action_resolved_event_data: object`

    - `type: "user_profile.enforcement_action_resolved"`

    - `enforcement_action_id: string`

      ID (`enac_...`) of the enforcement action that was opened or resolved.

    - `organization_id: string`

    - `user_profile_id: string`

      ID of the user profile the enforcement action is on.

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_user_profile_program_status_updated_event_data: object`

    - `type: "user_profile.program_status_updated"`

    - `organization_id: string`

    - `user_profile_id: string`

      ID of the user profile that triggered the event.

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_external_key_failed_event_data: object`

    - `type: "external_key.failed"`

    - `external_key_id: string`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_external_key_recovered_event_data: object`

    - `type: "external_key.recovered"`

    - `external_key_id: string`

      ID (`ekey_...`) of the external key that stopped working or works again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_external_storage_failed_event_data: object`

    - `type: "external_storage.failed"`

    - `external_storage_id: string`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

  - `beta_webhook_external_storage_recovered_event_data: object`

    - `type: "external_storage.recovered"`

    - `external_storage_id: string`

      ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

    - `organization_id: string`

    - `id: string`

      **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

      ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Failed Event Data

- `beta_webhook_external_key_failed_event_data: object`

  - `type: "external_key.failed"`

  - `external_key_id: string`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Key Recovered Event Data

- `beta_webhook_external_key_recovered_event_data: object`

  - `type: "external_key.recovered"`

  - `external_key_id: string`

    ID (`ekey_...`) of the external key that stopped working or works again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Failed Event Data

- `beta_webhook_external_storage_failed_event_data: object`

  - `type: "external_storage.failed"`

  - `external_storage_id: string`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook External Storage Recovered Event Data

- `beta_webhook_external_storage_recovered_event_data: object`

  - `type: "external_storage.recovered"`

  - `external_storage_id: string`

    ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check or passes it again.

  - `organization_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Archived Event Data

- `beta_webhook_memory_store_archived_event_data: object`

  - `type: "memory_store.archived"`

  - `memory_store_id: string`

    ID of the memory store that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Created Event Data

- `beta_webhook_memory_store_created_event_data: object`

  - `type: "memory_store.created"`

  - `memory_store_id: string`

    ID of the memory store that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Memory Store Deleted Event Data

- `beta_webhook_memory_store_deleted_event_data: object`

  - `type: "memory_store.deleted"`

  - `memory_store_id: string`

    ID of the memory store that triggered the event.

  - `organization_id: string`

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Archived Event Data

- `beta_webhook_session_archived_event_data: object`

  - `type: "session.archived"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Budget Reached Event Data

- `beta_webhook_session_budget_reached_event_data: object`

  - `type: "session.budget_reached"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Created Event Data

- `beta_webhook_session_created_event_data: object`

  - `type: "session.created"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Deleted Event Data

- `beta_webhook_session_deleted_event_data: object`

  - `type: "session.deleted"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Idled Event Data

- `beta_webhook_session_idled_event_data: object`

  - `type: "session.idled"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Outcome Evaluation Ended Event Data

- `beta_webhook_session_outcome_evaluation_ended_event_data: object`

  - `type: "session.outcome_evaluation_ended"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Pending Event Data

- `beta_webhook_session_pending_event_data: object`

  - `type: "session.pending"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Requires Action Event Data

- `beta_webhook_session_requires_action_event_data: object`

  - `type: "session.requires_action"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Running Event Data

- `beta_webhook_session_running_event_data: object`

  - `type: "session.running"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Idled Event Data

- `beta_webhook_session_status_idled_event_data: object`

  - `type: "session.status_idled"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Rescheduled Event Data

- `beta_webhook_session_status_rescheduled_event_data: object`

  - `type: "session.status_rescheduled"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Run Started Event Data

- `beta_webhook_session_status_run_started_event_data: object`

  - `type: "session.status_run_started"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Status Terminated Event Data

- `beta_webhook_session_status_terminated_event_data: object`

  - `type: "session.status_terminated"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Session Thread Created Event Data

- `beta_webhook_session_thread_created_event_data: object`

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

- `beta_webhook_session_thread_idled_event_data: object`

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

- `beta_webhook_session_thread_terminated_event_data: object`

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

- `beta_webhook_session_updated_event_data: object`

  - `type: "session.updated"`

  - `organization_id: string`

  - `session_id: string`

    ID of the session that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook User Profile Enforcement Action Opened Event Data

- `beta_webhook_user_profile_enforcement_action_opened_event_data: object`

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

- `beta_webhook_user_profile_enforcement_action_resolved_event_data: object`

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

- `beta_webhook_user_profile_program_status_updated_event_data: object`

  - `type: "user_profile.program_status_updated"`

  - `organization_id: string`

  - `user_profile_id: string`

    ID of the user profile that triggered the event.

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Archived Event Data

- `beta_webhook_vault_archived_event_data: object`

  - `type: "vault.archived"`

  - `organization_id: string`

  - `vault_id: string`

    ID of the vault that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Created Event Data

- `beta_webhook_vault_created_event_data: object`

  - `type: "vault.created"`

  - `organization_id: string`

  - `vault_id: string`

    ID of the vault that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.

### Beta Webhook Vault Credential Archived Event Data

- `beta_webhook_vault_credential_archived_event_data: object`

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

- `beta_webhook_vault_credential_created_event_data: object`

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

- `beta_webhook_vault_credential_deleted_event_data: object`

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

- `beta_webhook_vault_credential_refresh_failed_event_data: object`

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

- `beta_webhook_vault_deleted_event_data: object`

  - `type: "vault.deleted"`

  - `organization_id: string`

  - `vault_id: string`

    ID of the vault that triggered the event.

  - `workspace_id: string`

  - `id: string`

    **Deprecated**: Use the field named for the event's resource instead, such as `session_id` on a session event.

    ID of the resource named by the prefix of `type`.
