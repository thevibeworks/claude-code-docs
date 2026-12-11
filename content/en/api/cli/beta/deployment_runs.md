---
title: Deployment Runs
url: https://platform.claude.com/docs/en/api/cli/beta/deployment_runs
---

# Deployment Runs

## List Deployment Runs

`$ ant beta:deployment-runs list`

**GET** `/v1/deployment_runs`

List Deployment Runs

### Parameters

- `--created-at-gt: optional string` (query parameter)

  Return runs created strictly after this time (exclusive).

  format: date-time

- `--created-at-gte: optional string` (query parameter)

  Return runs created at or after this time (inclusive).

  format: date-time

- `--created-at-lt: optional string` (query parameter)

  Return runs created strictly before this time (exclusive).

  format: date-time

- `--created-at-lte: optional string` (query parameter)

  Return runs created at or before this time (inclusive).

  format: date-time

- `--deployment-id: optional string` (query parameter)

  Filter to a specific deployment. Omit to list across all deployments in the workspace. Filtering by a non-existent `deployment_id` returns 200 with empty data.

- `--has-error: optional boolean` (query parameter)

  Filter: true for runs with non-null `error`, false for runs with non-null `session_id`. Omit for all.

- `--limit: optional number` (query parameter)

  Maximum results per page. Default 20, maximum 1000.

  format: int32

- `--page: optional string` (query parameter)

  Opaque pagination cursor. Pass `next_page` from the previous response. Invalid or expired cursors return 400.

- `--trigger-type: optional BetaManagedAgentsTriggerType` (query parameter)

  Filter runs by what triggered them. Omit to return all runs.

  - `"schedule"`

    The run was fired by the deployment's cron schedule.

  - `"manual"`

    The run was started manually by creating a session directly against the deployment.

- `--beta: optional array of AnthropicBeta` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `--workspace-id: optional string` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `BetaManagedAgentsListDeploymentRunsData: object`

  Paginated list of deployment runs. Sorted by `created_at` descending (most recent first).

  - `data: array of BetaManagedAgentsDeploymentRun`

    List of deployment runs.

    - `type: "deployment_run"`

    - `id: string`

      Unique identifier for this run (`drun_...`).

    - `agent: object`

      Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

      - `type: "agent"`

      - `id: string`

      - `version: number`

        format: int32

    - `created_at: string`

      Time this run record was persisted.

      format: date-time

    - `deployment_id: string`

      ID of the deployment that produced this run.

    - `error: BetaManagedAgentsEnvironmentArchivedRunErrorObject or BetaManagedAgentsAgentArchivedRunErrorObject or BetaManagedAgentsEnvironmentNotFoundRunErrorObject or 13 more`

      Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

      - `beta_managed_agents_environment_archived_run_error_object: object`

        The deployment's environment was archived.

        - `type: "environment_archived_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_agent_archived_run_error_object: object`

        The deployment's agent was archived.

        - `type: "agent_archived_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_environment_not_found_run_error_object: object`

        The deployment's environment no longer exists.

        - `type: "environment_not_found_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_vault_not_found_run_error_object: object`

        A vault referenced by the deployment no longer exists.

        - `type: "vault_not_found_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_vault_archived_run_error_object: object`

        A vault referenced by the deployment is archived.

        - `type: "vault_archived_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_file_not_found_run_error_object: object`

        A file resource referenced by the deployment no longer exists.

        - `type: "file_not_found_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_memory_store_archived_run_error_object: object`

        A memory store referenced by the deployment is archived.

        - `type: "memory_store_archived_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_skill_not_found_run_error_object: object`

        A skill referenced by the deployment's agent no longer exists.

        - `type: "skill_not_found_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_session_resource_not_found_run_error_object: object`

        A referenced resource no longer exists and its kind was not reported.

        - `type: "session_resource_not_found_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_workspace_archived_run_error_object: object`

        The deployment's workspace was archived.

        - `type: "workspace_archived_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_organization_disabled_run_error_object: object`

        The deployment's organization is disabled.

        - `type: "organization_disabled_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_session_rate_limited_run_error_object: object`

        Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

        - `type: "session_rate_limited_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_session_creation_rejected_run_error_object: object`

        The session create request was rejected with a non-retryable validation error.

        - `type: "session_creation_rejected_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_unknown_run_error_object: object`

        An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

        - `type: "unknown_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_self_hosted_resources_unsupported_run_error_object: object`

        The deployment configures resources, but its environment is self-hosted and cannot mount them.

        - `type: "self_hosted_resources_unsupported_error"`

        - `message: string`

          Human-readable error description.

      - `beta_managed_agents_mcp_egress_blocked_run_error_object: object`

        An MCP server host used by the deployment's agent is blocked by the environment's network policy.

        - `type: "mcp_egress_blocked_error"`

        - `message: string`

          Human-readable error description.

    - `session_id: string`

      Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

    - `trigger_context: BetaManagedAgentsScheduleTriggerContext or BetaManagedAgentsManualTriggerContext`

      What triggered this run and trigger-specific metadata.

      - `beta_managed_agents_schedule_trigger_context: object`

        The run was fired by the deployment's cron schedule.

        - `type: "schedule"`

        - `scheduled_at: string`

          The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

          format: date-time

      - `beta_managed_agents_manual_trigger_context: object`

        The run was started manually by creating a session directly against the deployment.

        - `type: "manual"`

  - `next_page: optional string`

    Opaque cursor for the next page. Null when no more results.

### Example

```bash
ant beta:deployment-runs list
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "id",
      "agent": {
        "id": "agent_011CZkYqphY8vELVzwCUpqiQ",
        "type": "agent",
        "version": 1
      },
      "created_at": "2019-12-27T18:11:19.117Z",
      "deployment_id": "deployment_id",
      "error": {
        "message": "message",
        "type": "environment_archived_error"
      },
      "session_id": "session_id",
      "trigger_context": {
        "scheduled_at": "2019-12-27T18:11:19.117Z",
        "type": "schedule"
      },
      "type": "deployment_run"
    }
  ],
  "next_page": "next_page"
}
```

## Get Deployment Run

`$ ant beta:deployment-runs retrieve`

**GET** `/v1/deployment_runs/{deployment_run_id}`

Get Deployment Run

### Parameters

- `--deployment-run-id: string` (path parameter)

  Unique identifier of the deployment run.

- `--beta: optional array of AnthropicBeta` (header parameter)

  This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

  - `"computer-use-2024-10-22"`

  - `"computer-use-2025-01-24"`

  - `"output-128k-2025-02-19"`

  - `"mcp-client-2025-04-04"`

  - `"mcp-client-2025-11-20"`

  - `"dev-full-thinking-2025-05-14"`

  - `"interleaved-thinking-2025-05-14"`

  - `"code-execution-2025-05-22"`

  - `"context-1m-2025-08-07"`

  - `"context-management-2025-06-27"`

  - `"model-context-window-exceeded-2025-08-26"`

  - `"fast-mode-2026-02-01"`

  - `"output-300k-2026-03-24"`

  - `"user-profiles-2026-03-24"`

  - `"user-profiles-2026-08-18"`

  - `"user-profiles-2026-09-04"`

  - `"advisor-tool-2026-03-01"`

  - `"managed-agents-2026-04-01"`

  - `"dreaming-2026-04-21"`

  - `"thinking-token-count-2026-05-13"`

  - `"server-side-fallback-2026-06-01"`

  - `"server-side-fallback-2026-07-01"`

  - `"fallback-credit-2026-06-01"`

  - `"fallback-credit-2026-07-01"`

  - `"agent-memory-2026-07-22"`

  - `"mid-conversation-tool-changes-2026-07-01"`

  - `"compact-2026-01-12"`

  - `"computer-use-2025-11-24"`

  - `"mcp-tunnels-2026-06-22"`

  - `"structured-outputs-2025-11-13"`

  - `"task-budgets-2026-03-13"`

  - `"thinking-display-updates-2026-08-18"`

  - `"mid-conversation-output-config-2026-07-01"`

  - `"thinking-binding-controls-2026-08-01"`

  - `"mid-conversation-system-clear-at-2026-08-21"`

  - `"compact-2026-09-04"`

  - `"inline-tools-2026-09-15"`

  - `"mcp-client-2026-09-15"`

  - `"ce-plugins-2026-09-01"`

  - `"spend-limit-reads-2026-09-26"`

  - `"telemetry-destinations-2026-08-11"`

  - `"webhooks-2026-10-07"`

  - `"admin-user-sign-out-2026-10-08"`

  - `"message-threads-2026-08-12"`

  - `"analytics-usage-cost-2026-08-24"`

  - `"experimental-claude-tag-2026-10-21"`

  - `"admin-ip-allowlist-2026-10-22"`

  - `"ce-claude-code-managed-settings-2026-10-06"`

  - `"ce-connectors-2026-09-16"`

  - `"ce-project-tags-2026-10-09"`

  - `"efs-2026-10-01"`

  - `"google-managed-data-controls-2026-09-01"`

  - `"platform-efs-attestation-2026-11-05"`

  - `"user-profiles-billing-2026-10-01"`

  - `"message-batches-2024-09-24"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"prompt-caching-2024-07-31"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"pdfs-2024-09-25"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-counting-2024-11-01"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"token-efficient-tools-2025-02-19"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"files-api-2025-04-14"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

  - `"extended-cache-ttl-2025-04-11"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"skills-2025-10-02"`

    **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

  - `"cache-diagnosis-2026-04-07"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `"ce-user-management-2026-07-13"`

    **Deprecated**: This value is no longer needed. Remove it from your requests.

- `--workspace-id: optional string` (header parameter)

  Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

  Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `beta_managed_agents_deployment_run: object`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `type: "deployment_run"`

  - `id: string`

    Unique identifier for this run (`drun_...`).

  - `agent: object`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `type: "agent"`

    - `id: string`

    - `version: number`

      format: int32

  - `created_at: string`

    Time this run record was persisted.

    format: date-time

  - `deployment_id: string`

    ID of the deployment that produced this run.

  - `error: BetaManagedAgentsEnvironmentArchivedRunErrorObject or BetaManagedAgentsAgentArchivedRunErrorObject or BetaManagedAgentsEnvironmentNotFoundRunErrorObject or 13 more`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `beta_managed_agents_environment_archived_run_error_object: object`

      The deployment's environment was archived.

      - `type: "environment_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_agent_archived_run_error_object: object`

      The deployment's agent was archived.

      - `type: "agent_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_environment_not_found_run_error_object: object`

      The deployment's environment no longer exists.

      - `type: "environment_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_vault_not_found_run_error_object: object`

      A vault referenced by the deployment no longer exists.

      - `type: "vault_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_vault_archived_run_error_object: object`

      A vault referenced by the deployment is archived.

      - `type: "vault_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_file_not_found_run_error_object: object`

      A file resource referenced by the deployment no longer exists.

      - `type: "file_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_memory_store_archived_run_error_object: object`

      A memory store referenced by the deployment is archived.

      - `type: "memory_store_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_skill_not_found_run_error_object: object`

      A skill referenced by the deployment's agent no longer exists.

      - `type: "skill_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_session_resource_not_found_run_error_object: object`

      A referenced resource no longer exists and its kind was not reported.

      - `type: "session_resource_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_workspace_archived_run_error_object: object`

      The deployment's workspace was archived.

      - `type: "workspace_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_organization_disabled_run_error_object: object`

      The deployment's organization is disabled.

      - `type: "organization_disabled_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_session_rate_limited_run_error_object: object`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `type: "session_rate_limited_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_session_creation_rejected_run_error_object: object`

      The session create request was rejected with a non-retryable validation error.

      - `type: "session_creation_rejected_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_unknown_run_error_object: object`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `type: "unknown_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_self_hosted_resources_unsupported_run_error_object: object`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `type: "self_hosted_resources_unsupported_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_mcp_egress_blocked_run_error_object: object`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `type: "mcp_egress_blocked_error"`

      - `message: string`

        Human-readable error description.

  - `session_id: string`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `trigger_context: BetaManagedAgentsScheduleTriggerContext or BetaManagedAgentsManualTriggerContext`

    What triggered this run and trigger-specific metadata.

    - `beta_managed_agents_schedule_trigger_context: object`

      The run was fired by the deployment's cron schedule.

      - `type: "schedule"`

      - `scheduled_at: string`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `beta_managed_agents_manual_trigger_context: object`

      The run was started manually by creating a session directly against the deployment.

      - `type: "manual"`

### Example

```bash
ant beta:deployment-runs retrieve \
  --deployment-run-id deployment_run_id
```

#### Response (200)

```json
{
  "id": "id",
  "agent": {
    "id": "agent_011CZkYqphY8vELVzwCUpqiQ",
    "type": "agent",
    "version": 1
  },
  "created_at": "2019-12-27T18:11:19.117Z",
  "deployment_id": "deployment_id",
  "error": {
    "message": "message",
    "type": "environment_archived_error"
  },
  "session_id": "session_id",
  "trigger_context": {
    "scheduled_at": "2019-12-27T18:11:19.117Z",
    "type": "schedule"
  },
  "type": "deployment_run"
}
```

## Domain types

### Beta Managed Agents Agent Archived Run Error Object

- `beta_managed_agents_agent_archived_run_error_object: object`

  The deployment's agent was archived.

  - `type: "agent_archived_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Deployment Run

- `beta_managed_agents_deployment_run: object`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `type: "deployment_run"`

  - `id: string`

    Unique identifier for this run (`drun_...`).

  - `agent: object`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `type: "agent"`

    - `id: string`

    - `version: number`

      format: int32

  - `created_at: string`

    Time this run record was persisted.

    format: date-time

  - `deployment_id: string`

    ID of the deployment that produced this run.

  - `error: BetaManagedAgentsEnvironmentArchivedRunErrorObject or BetaManagedAgentsAgentArchivedRunErrorObject or BetaManagedAgentsEnvironmentNotFoundRunErrorObject or 13 more`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `beta_managed_agents_environment_archived_run_error_object: object`

      The deployment's environment was archived.

      - `type: "environment_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_agent_archived_run_error_object: object`

      The deployment's agent was archived.

      - `type: "agent_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_environment_not_found_run_error_object: object`

      The deployment's environment no longer exists.

      - `type: "environment_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_vault_not_found_run_error_object: object`

      A vault referenced by the deployment no longer exists.

      - `type: "vault_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_vault_archived_run_error_object: object`

      A vault referenced by the deployment is archived.

      - `type: "vault_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_file_not_found_run_error_object: object`

      A file resource referenced by the deployment no longer exists.

      - `type: "file_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_memory_store_archived_run_error_object: object`

      A memory store referenced by the deployment is archived.

      - `type: "memory_store_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_skill_not_found_run_error_object: object`

      A skill referenced by the deployment's agent no longer exists.

      - `type: "skill_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_session_resource_not_found_run_error_object: object`

      A referenced resource no longer exists and its kind was not reported.

      - `type: "session_resource_not_found_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_workspace_archived_run_error_object: object`

      The deployment's workspace was archived.

      - `type: "workspace_archived_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_organization_disabled_run_error_object: object`

      The deployment's organization is disabled.

      - `type: "organization_disabled_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_session_rate_limited_run_error_object: object`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `type: "session_rate_limited_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_session_creation_rejected_run_error_object: object`

      The session create request was rejected with a non-retryable validation error.

      - `type: "session_creation_rejected_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_unknown_run_error_object: object`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `type: "unknown_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_self_hosted_resources_unsupported_run_error_object: object`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `type: "self_hosted_resources_unsupported_error"`

      - `message: string`

        Human-readable error description.

    - `beta_managed_agents_mcp_egress_blocked_run_error_object: object`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `type: "mcp_egress_blocked_error"`

      - `message: string`

        Human-readable error description.

  - `session_id: string`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `trigger_context: BetaManagedAgentsScheduleTriggerContext or BetaManagedAgentsManualTriggerContext`

    What triggered this run and trigger-specific metadata.

    - `beta_managed_agents_schedule_trigger_context: object`

      The run was fired by the deployment's cron schedule.

      - `type: "schedule"`

      - `scheduled_at: string`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `beta_managed_agents_manual_trigger_context: object`

      The run was started manually by creating a session directly against the deployment.

      - `type: "manual"`

### Beta Managed Agents Environment Archived Run Error Object

- `beta_managed_agents_environment_archived_run_error_object: object`

  The deployment's environment was archived.

  - `type: "environment_archived_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Environment Not Found Run Error Object

- `beta_managed_agents_environment_not_found_run_error_object: object`

  The deployment's environment no longer exists.

  - `type: "environment_not_found_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents File Not Found Run Error Object

- `beta_managed_agents_file_not_found_run_error_object: object`

  A file resource referenced by the deployment no longer exists.

  - `type: "file_not_found_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Manual Trigger Context

- `beta_managed_agents_manual_trigger_context: object`

  The run was started manually by creating a session directly against the deployment.

  - `type: "manual"`

### Beta Managed Agents MCP Egress Blocked Run Error Object

- `beta_managed_agents_mcp_egress_blocked_run_error_object: object`

  An MCP server host used by the deployment's agent is blocked by the environment's network policy.

  - `type: "mcp_egress_blocked_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Memory Store Archived Run Error Object

- `beta_managed_agents_memory_store_archived_run_error_object: object`

  A memory store referenced by the deployment is archived.

  - `type: "memory_store_archived_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Organization Disabled Run Error Object

- `beta_managed_agents_organization_disabled_run_error_object: object`

  The deployment's organization is disabled.

  - `type: "organization_disabled_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Schedule Trigger Context

- `beta_managed_agents_schedule_trigger_context: object`

  The run was fired by the deployment's cron schedule.

  - `type: "schedule"`

  - `scheduled_at: string`

    The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

    format: date-time

### Beta Managed Agents Self Hosted Resources Unsupported Run Error Object

- `beta_managed_agents_self_hosted_resources_unsupported_run_error_object: object`

  The deployment configures resources, but its environment is self-hosted and cannot mount them.

  - `type: "self_hosted_resources_unsupported_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Session Creation Rejected Run Error Object

- `beta_managed_agents_session_creation_rejected_run_error_object: object`

  The session create request was rejected with a non-retryable validation error.

  - `type: "session_creation_rejected_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Session Rate Limited Run Error Object

- `beta_managed_agents_session_rate_limited_run_error_object: object`

  Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

  - `type: "session_rate_limited_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Session Resource Not Found Run Error Object

- `beta_managed_agents_session_resource_not_found_run_error_object: object`

  A referenced resource no longer exists and its kind was not reported.

  - `type: "session_resource_not_found_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Skill Not Found Run Error Object

- `beta_managed_agents_skill_not_found_run_error_object: object`

  A skill referenced by the deployment's agent no longer exists.

  - `type: "skill_not_found_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Trigger Context

- `beta_managed_agents_trigger_context: BetaManagedAgentsScheduleTriggerContext or BetaManagedAgentsManualTriggerContext`

  Describes what triggered a deployment run, with trigger-specific metadata.

  - `beta_managed_agents_schedule_trigger_context: object`

    The run was fired by the deployment's cron schedule.

    - `type: "schedule"`

    - `scheduled_at: string`

      The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

      format: date-time

  - `beta_managed_agents_manual_trigger_context: object`

    The run was started manually by creating a session directly against the deployment.

    - `type: "manual"`

### Beta Managed Agents Trigger Type

- `beta_managed_agents_trigger_type: "schedule" or "manual"`

  What triggered a deployment run.

  - `"schedule"`

    The run was fired by the deployment's cron schedule.

  - `"manual"`

    The run was started manually by creating a session directly against the deployment.

### Beta Managed Agents Unknown Run Error Object

- `beta_managed_agents_unknown_run_error_object: object`

  An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

  - `type: "unknown_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Vault Archived Run Error Object

- `beta_managed_agents_vault_archived_run_error_object: object`

  A vault referenced by the deployment is archived.

  - `type: "vault_archived_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Vault Not Found Run Error Object

- `beta_managed_agents_vault_not_found_run_error_object: object`

  A vault referenced by the deployment no longer exists.

  - `type: "vault_not_found_error"`

  - `message: string`

    Human-readable error description.

### Beta Managed Agents Workspace Archived Run Error Object

- `beta_managed_agents_workspace_archived_run_error_object: object`

  The deployment's workspace was archived.

  - `type: "workspace_archived_error"`

  - `message: string`

    Human-readable error description.
