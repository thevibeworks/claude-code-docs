---
title: Deployment Runs
url: https://platform.claude.com/docs/en/api/java/beta/deployment_runs
---

# Deployment Runs

## List Deployment Runs

`DeploymentRunListPage beta().deploymentRuns().list(params = DeploymentRunListParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/deployment_runs`

List Deployment Runs

### Parameters

- `DeploymentRunListParams params`

  - `Optional<OffsetDateTime> createdAtGt` (query parameter)

    Return runs created strictly after this time (exclusive).

    format: date-time

  - `Optional<OffsetDateTime> createdAtGte` (query parameter)

    Return runs created at or after this time (inclusive).

    format: date-time

  - `Optional<OffsetDateTime> createdAtLt` (query parameter)

    Return runs created strictly before this time (exclusive).

    format: date-time

  - `Optional<OffsetDateTime> createdAtLte` (query parameter)

    Return runs created at or before this time (inclusive).

    format: date-time

  - `Optional<String> deploymentId` (query parameter)

    Filter to a specific deployment. Omit to list across all deployments in the workspace. Filtering by a non-existent `deployment_id` returns 200 with empty data.

  - `Optional<Boolean> hasError` (query parameter)

    Filter: true for runs with non-null `error`, false for runs with non-null `session_id`. Omit for all.

  - `Optional<Integer> limit` (query parameter)

    Maximum results per page. Default 20, maximum 1000.

    format: int32

  - `Optional<String> page` (query parameter)

    Opaque pagination cursor. Pass `next_page` from the previous response. Invalid or expired cursors return 400.

  - `Optional<BetaManagedAgentsTriggerType> triggerType` (query parameter)

    Filter runs by what triggered them. Omit to return all runs.

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

    - `COMPUTER_USE_2024_10_22("computer-use-2024-10-22")`

    - `COMPUTER_USE_2025_01_24("computer-use-2025-01-24")`

    - `OUTPUT_128K_2025_02_19("output-128k-2025-02-19")`

    - `MCP_CLIENT_2025_04_04("mcp-client-2025-04-04")`

    - `MCP_CLIENT_2025_11_20("mcp-client-2025-11-20")`

    - `DEV_FULL_THINKING_2025_05_14("dev-full-thinking-2025-05-14")`

    - `INTERLEAVED_THINKING_2025_05_14("interleaved-thinking-2025-05-14")`

    - `CODE_EXECUTION_2025_05_22("code-execution-2025-05-22")`

    - `CONTEXT_1M_2025_08_07("context-1m-2025-08-07")`

    - `CONTEXT_MANAGEMENT_2025_06_27("context-management-2025-06-27")`

    - `MODEL_CONTEXT_WINDOW_EXCEEDED_2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FAST_MODE_2026_02_01("fast-mode-2026-02-01")`

    - `OUTPUT_300K_2026_03_24("output-300k-2026-03-24")`

    - `USER_PROFILES_2026_03_24("user-profiles-2026-03-24")`

    - `USER_PROFILES_2026_08_18("user-profiles-2026-08-18")`

    - `USER_PROFILES_2026_09_04("user-profiles-2026-09-04")`

    - `ADVISOR_TOOL_2026_03_01("advisor-tool-2026-03-01")`

    - `MANAGED_AGENTS_2026_04_01("managed-agents-2026-04-01")`

    - `DREAMING_2026_04_21("dreaming-2026-04-21")`

    - `THINKING_TOKEN_COUNT_2026_05_13("thinking-token-count-2026-05-13")`

    - `SERVER_SIDE_FALLBACK_2026_06_01("server-side-fallback-2026-06-01")`

    - `SERVER_SIDE_FALLBACK_2026_07_01("server-side-fallback-2026-07-01")`

    - `FALLBACK_CREDIT_2026_06_01("fallback-credit-2026-06-01")`

    - `FALLBACK_CREDIT_2026_07_01("fallback-credit-2026-07-01")`

    - `AGENT_MEMORY_2026_07_22("agent-memory-2026-07-22")`

    - `MID_CONVERSATION_TOOL_CHANGES_2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `COMPACT_2026_01_12("compact-2026-01-12")`

    - `COMPUTER_USE_2025_11_24("computer-use-2025-11-24")`

    - `MCP_TUNNELS_2026_06_22("mcp-tunnels-2026-06-22")`

    - `STRUCTURED_OUTPUTS_2025_11_13("structured-outputs-2025-11-13")`

    - `TASK_BUDGETS_2026_03_13("task-budgets-2026-03-13")`

    - `THINKING_DISPLAY_UPDATES_2026_08_18("thinking-display-updates-2026-08-18")`

    - `MID_CONVERSATION_OUTPUT_CONFIG_2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `THINKING_BINDING_CONTROLS_2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MID_CONVERSATION_SYSTEM_CLEAR_AT_2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `COMPACT_2026_09_04("compact-2026-09-04")`

    - `INLINE_TOOLS_2026_09_15("inline-tools-2026-09-15")`

    - `MCP_CLIENT_2026_09_15("mcp-client-2026-09-15")`

    - `CE_PLUGINS_2026_09_01("ce-plugins-2026-09-01")`

    - `SPEND_LIMIT_READS_2026_09_26("spend-limit-reads-2026-09-26")`

    - `TELEMETRY_DESTINATIONS_2026_08_11("telemetry-destinations-2026-08-11")`

    - `WEBHOOKS_2026_10_07("webhooks-2026-10-07")`

    - `ADMIN_USER_SIGN_OUT_2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MESSAGE_THREADS_2026_08_12("message-threads-2026-08-12")`

    - `ANALYTICS_USAGE_COST_2026_08_24("analytics-usage-cost-2026-08-24")`

    - `EXPERIMENTAL_CLAUDE_TAG_2026_10_21("experimental-claude-tag-2026-10-21")`

    - `ADMIN_IP_ALLOWLIST_2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CE_CLAUDE_CODE_MANAGED_SETTINGS_2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CE_CONNECTORS_2026_09_16("ce-connectors-2026-09-16")`

    - `CE_PROJECT_TAGS_2026_10_09("ce-project-tags-2026-10-09")`

    - `EFS_2026_10_01("efs-2026-10-01")`

    - `GOOGLE_MANAGED_DATA_CONTROLS_2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PLATFORM_EFS_ATTESTATION_2026_11_05("platform-efs-attestation-2026-11-05")`

    - `USER_PROFILES_BILLING_2026_10_01("user-profiles-billing-2026-10-01")`

    - `MESSAGE_BATCHES_2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PROMPT_CACHING_2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PDFS_2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TOKEN_COUNTING_2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TOKEN_EFFICIENT_TOOLS_2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FILES_API_2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `EXTENDED_CACHE_TTL_2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `SKILLS_2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CACHE_DIAGNOSIS_2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CE_USER_MANAGEMENT_2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaManagedAgentsDeploymentRun`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `JsonValue type = "deployment_run"`

  - `String id`

    Unique identifier for this run (`drun_...`).

  - `BetaManagedAgentsAgentReference agent`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `JsonValue type = "agent"`

    - `String id`

    - `int version`

      format: int32

  - `OffsetDateTime createdAt`

    Time this run record was persisted.

    format: date-time

  - `String deploymentId`

    ID of the deployment that produced this run.

  - `Optional<Error> error`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `class BetaManagedAgentsEnvironmentArchivedRunError`

      The deployment's environment was archived.

      - `JsonValue type = "environment_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsAgentArchivedRunError`

      The deployment's agent was archived.

      - `JsonValue type = "agent_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsEnvironmentNotFoundRunError`

      The deployment's environment no longer exists.

      - `JsonValue type = "environment_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsVaultNotFoundRunError`

      A vault referenced by the deployment no longer exists.

      - `JsonValue type = "vault_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsVaultArchivedRunError`

      A vault referenced by the deployment is archived.

      - `JsonValue type = "vault_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsFileNotFoundRunError`

      A file resource referenced by the deployment no longer exists.

      - `JsonValue type = "file_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsMemoryStoreArchivedRunError`

      A memory store referenced by the deployment is archived.

      - `JsonValue type = "memory_store_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSkillNotFoundRunError`

      A skill referenced by the deployment's agent no longer exists.

      - `JsonValue type = "skill_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionResourceNotFoundRunError`

      A referenced resource no longer exists and its kind was not reported.

      - `JsonValue type = "session_resource_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsWorkspaceArchivedRunError`

      The deployment's workspace was archived.

      - `JsonValue type = "workspace_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsOrganizationDisabledRunError`

      The deployment's organization is disabled.

      - `JsonValue type = "organization_disabled_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionRateLimitedRunError`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `JsonValue type = "session_rate_limited_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionCreationRejectedRunError`

      The session create request was rejected with a non-retryable validation error.

      - `JsonValue type = "session_creation_rejected_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsUnknownRunError`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `JsonValue type = "unknown_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSelfHostedResourcesUnsupportedRunError`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `JsonValue type = "self_hosted_resources_unsupported_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsMcpEgressBlockedRunError`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `JsonValue type = "mcp_egress_blocked_error"`

      - `String message`

        Human-readable error description.

  - `Optional<String> sessionId`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `BetaManagedAgentsTriggerContext triggerContext`

    What triggered this run and trigger-specific metadata.

    - `class BetaManagedAgentsScheduleTriggerContext`

      The run was fired by the deployment's cron schedule.

      - `JsonValue type = "schedule"`

      - `OffsetDateTime scheduledAt`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `class BetaManagedAgentsManualTriggerContext`

      The run was started manually by creating a session directly against the deployment.

      - `JsonValue type = "manual"`

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.deploymentruns.DeploymentRunListPage;
import com.anthropic.models.beta.deploymentruns.DeploymentRunListParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        DeploymentRunListPage page = client.beta().deploymentRuns().list();
    }
}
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

`BetaManagedAgentsDeploymentRun beta().deploymentRuns().retrieve(params = DeploymentRunRetrieveParams.none(), requestOptions = RequestOptions.none())`

**GET** `/v1/deployment_runs/{deployment_run_id}`

Get Deployment Run

### Parameters

- `DeploymentRunRetrieveParams params`

  - `Optional<String> deploymentRunId` (path parameter)

    Unique identifier of the deployment run.

  - `Optional<List<AnthropicBeta>> betas` (header parameter)

    This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

    - `COMPUTER_USE_2024_10_22("computer-use-2024-10-22")`

    - `COMPUTER_USE_2025_01_24("computer-use-2025-01-24")`

    - `OUTPUT_128K_2025_02_19("output-128k-2025-02-19")`

    - `MCP_CLIENT_2025_04_04("mcp-client-2025-04-04")`

    - `MCP_CLIENT_2025_11_20("mcp-client-2025-11-20")`

    - `DEV_FULL_THINKING_2025_05_14("dev-full-thinking-2025-05-14")`

    - `INTERLEAVED_THINKING_2025_05_14("interleaved-thinking-2025-05-14")`

    - `CODE_EXECUTION_2025_05_22("code-execution-2025-05-22")`

    - `CONTEXT_1M_2025_08_07("context-1m-2025-08-07")`

    - `CONTEXT_MANAGEMENT_2025_06_27("context-management-2025-06-27")`

    - `MODEL_CONTEXT_WINDOW_EXCEEDED_2025_08_26("model-context-window-exceeded-2025-08-26")`

    - `FAST_MODE_2026_02_01("fast-mode-2026-02-01")`

    - `OUTPUT_300K_2026_03_24("output-300k-2026-03-24")`

    - `USER_PROFILES_2026_03_24("user-profiles-2026-03-24")`

    - `USER_PROFILES_2026_08_18("user-profiles-2026-08-18")`

    - `USER_PROFILES_2026_09_04("user-profiles-2026-09-04")`

    - `ADVISOR_TOOL_2026_03_01("advisor-tool-2026-03-01")`

    - `MANAGED_AGENTS_2026_04_01("managed-agents-2026-04-01")`

    - `DREAMING_2026_04_21("dreaming-2026-04-21")`

    - `THINKING_TOKEN_COUNT_2026_05_13("thinking-token-count-2026-05-13")`

    - `SERVER_SIDE_FALLBACK_2026_06_01("server-side-fallback-2026-06-01")`

    - `SERVER_SIDE_FALLBACK_2026_07_01("server-side-fallback-2026-07-01")`

    - `FALLBACK_CREDIT_2026_06_01("fallback-credit-2026-06-01")`

    - `FALLBACK_CREDIT_2026_07_01("fallback-credit-2026-07-01")`

    - `AGENT_MEMORY_2026_07_22("agent-memory-2026-07-22")`

    - `MID_CONVERSATION_TOOL_CHANGES_2026_07_01("mid-conversation-tool-changes-2026-07-01")`

    - `COMPACT_2026_01_12("compact-2026-01-12")`

    - `COMPUTER_USE_2025_11_24("computer-use-2025-11-24")`

    - `MCP_TUNNELS_2026_06_22("mcp-tunnels-2026-06-22")`

    - `STRUCTURED_OUTPUTS_2025_11_13("structured-outputs-2025-11-13")`

    - `TASK_BUDGETS_2026_03_13("task-budgets-2026-03-13")`

    - `THINKING_DISPLAY_UPDATES_2026_08_18("thinking-display-updates-2026-08-18")`

    - `MID_CONVERSATION_OUTPUT_CONFIG_2026_07_01("mid-conversation-output-config-2026-07-01")`

    - `THINKING_BINDING_CONTROLS_2026_08_01("thinking-binding-controls-2026-08-01")`

    - `MID_CONVERSATION_SYSTEM_CLEAR_AT_2026_08_21("mid-conversation-system-clear-at-2026-08-21")`

    - `COMPACT_2026_09_04("compact-2026-09-04")`

    - `INLINE_TOOLS_2026_09_15("inline-tools-2026-09-15")`

    - `MCP_CLIENT_2026_09_15("mcp-client-2026-09-15")`

    - `CE_PLUGINS_2026_09_01("ce-plugins-2026-09-01")`

    - `SPEND_LIMIT_READS_2026_09_26("spend-limit-reads-2026-09-26")`

    - `TELEMETRY_DESTINATIONS_2026_08_11("telemetry-destinations-2026-08-11")`

    - `WEBHOOKS_2026_10_07("webhooks-2026-10-07")`

    - `ADMIN_USER_SIGN_OUT_2026_10_08("admin-user-sign-out-2026-10-08")`

    - `MESSAGE_THREADS_2026_08_12("message-threads-2026-08-12")`

    - `ANALYTICS_USAGE_COST_2026_08_24("analytics-usage-cost-2026-08-24")`

    - `EXPERIMENTAL_CLAUDE_TAG_2026_10_21("experimental-claude-tag-2026-10-21")`

    - `ADMIN_IP_ALLOWLIST_2026_10_22("admin-ip-allowlist-2026-10-22")`

    - `CE_CLAUDE_CODE_MANAGED_SETTINGS_2026_10_06("ce-claude-code-managed-settings-2026-10-06")`

    - `CE_CONNECTORS_2026_09_16("ce-connectors-2026-09-16")`

    - `CE_PROJECT_TAGS_2026_10_09("ce-project-tags-2026-10-09")`

    - `EFS_2026_10_01("efs-2026-10-01")`

    - `GOOGLE_MANAGED_DATA_CONTROLS_2026_09_01("google-managed-data-controls-2026-09-01")`

    - `PLATFORM_EFS_ATTESTATION_2026_11_05("platform-efs-attestation-2026-11-05")`

    - `USER_PROFILES_BILLING_2026_10_01("user-profiles-billing-2026-10-01")`

    - `MESSAGE_BATCHES_2024_09_24("message-batches-2024-09-24")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PROMPT_CACHING_2024_07_31("prompt-caching-2024-07-31")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `PDFS_2024_09_25("pdfs-2024-09-25")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TOKEN_COUNTING_2024_11_01("token-counting-2024-11-01")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `TOKEN_EFFICIENT_TOOLS_2025_02_19("token-efficient-tools-2025-02-19")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `FILES_API_2025_04_14("files-api-2025-04-14")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `EXTENDED_CACHE_TTL_2025_04_11("extended-cache-ttl-2025-04-11")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `SKILLS_2025_10_02("skills-2025-10-02")`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `CACHE_DIAGNOSIS_2026_04_07("cache-diagnosis-2026-04-07")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `CE_USER_MANAGEMENT_2026_07_13("ce-user-management-2026-07-13")`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `Optional<String> workspaceId` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `class BetaManagedAgentsDeploymentRun`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `JsonValue type = "deployment_run"`

  - `String id`

    Unique identifier for this run (`drun_...`).

  - `BetaManagedAgentsAgentReference agent`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `JsonValue type = "agent"`

    - `String id`

    - `int version`

      format: int32

  - `OffsetDateTime createdAt`

    Time this run record was persisted.

    format: date-time

  - `String deploymentId`

    ID of the deployment that produced this run.

  - `Optional<Error> error`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `class BetaManagedAgentsEnvironmentArchivedRunError`

      The deployment's environment was archived.

      - `JsonValue type = "environment_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsAgentArchivedRunError`

      The deployment's agent was archived.

      - `JsonValue type = "agent_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsEnvironmentNotFoundRunError`

      The deployment's environment no longer exists.

      - `JsonValue type = "environment_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsVaultNotFoundRunError`

      A vault referenced by the deployment no longer exists.

      - `JsonValue type = "vault_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsVaultArchivedRunError`

      A vault referenced by the deployment is archived.

      - `JsonValue type = "vault_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsFileNotFoundRunError`

      A file resource referenced by the deployment no longer exists.

      - `JsonValue type = "file_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsMemoryStoreArchivedRunError`

      A memory store referenced by the deployment is archived.

      - `JsonValue type = "memory_store_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSkillNotFoundRunError`

      A skill referenced by the deployment's agent no longer exists.

      - `JsonValue type = "skill_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionResourceNotFoundRunError`

      A referenced resource no longer exists and its kind was not reported.

      - `JsonValue type = "session_resource_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsWorkspaceArchivedRunError`

      The deployment's workspace was archived.

      - `JsonValue type = "workspace_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsOrganizationDisabledRunError`

      The deployment's organization is disabled.

      - `JsonValue type = "organization_disabled_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionRateLimitedRunError`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `JsonValue type = "session_rate_limited_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionCreationRejectedRunError`

      The session create request was rejected with a non-retryable validation error.

      - `JsonValue type = "session_creation_rejected_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsUnknownRunError`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `JsonValue type = "unknown_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSelfHostedResourcesUnsupportedRunError`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `JsonValue type = "self_hosted_resources_unsupported_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsMcpEgressBlockedRunError`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `JsonValue type = "mcp_egress_blocked_error"`

      - `String message`

        Human-readable error description.

  - `Optional<String> sessionId`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `BetaManagedAgentsTriggerContext triggerContext`

    What triggered this run and trigger-specific metadata.

    - `class BetaManagedAgentsScheduleTriggerContext`

      The run was fired by the deployment's cron schedule.

      - `JsonValue type = "schedule"`

      - `OffsetDateTime scheduledAt`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `class BetaManagedAgentsManualTriggerContext`

      The run was started manually by creating a session directly against the deployment.

      - `JsonValue type = "manual"`

### Example

```java
package com.anthropic.example;

import com.anthropic.client.AnthropicClient;
import com.anthropic.client.okhttp.AnthropicOkHttpClient;
import com.anthropic.models.beta.deploymentruns.BetaManagedAgentsDeploymentRun;
import com.anthropic.models.beta.deploymentruns.DeploymentRunRetrieveParams;

public final class Main {
    private Main() {}

    public static void main(String[] args) {
        AnthropicClient client = AnthropicOkHttpClient.fromEnv();

        BetaManagedAgentsDeploymentRun betaManagedAgentsDeploymentRun = client.beta().deploymentRuns().retrieve("deployment_run_id");
    }
}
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

- `class BetaManagedAgentsAgentArchivedRunError`

  The deployment's agent was archived.

  - `JsonValue type = "agent_archived_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Deployment Run

- `class BetaManagedAgentsDeploymentRun`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `JsonValue type = "deployment_run"`

  - `String id`

    Unique identifier for this run (`drun_...`).

  - `BetaManagedAgentsAgentReference agent`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `JsonValue type = "agent"`

    - `String id`

    - `int version`

      format: int32

  - `OffsetDateTime createdAt`

    Time this run record was persisted.

    format: date-time

  - `String deploymentId`

    ID of the deployment that produced this run.

  - `Optional<Error> error`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `class BetaManagedAgentsEnvironmentArchivedRunError`

      The deployment's environment was archived.

      - `JsonValue type = "environment_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsAgentArchivedRunError`

      The deployment's agent was archived.

      - `JsonValue type = "agent_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsEnvironmentNotFoundRunError`

      The deployment's environment no longer exists.

      - `JsonValue type = "environment_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsVaultNotFoundRunError`

      A vault referenced by the deployment no longer exists.

      - `JsonValue type = "vault_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsVaultArchivedRunError`

      A vault referenced by the deployment is archived.

      - `JsonValue type = "vault_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsFileNotFoundRunError`

      A file resource referenced by the deployment no longer exists.

      - `JsonValue type = "file_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsMemoryStoreArchivedRunError`

      A memory store referenced by the deployment is archived.

      - `JsonValue type = "memory_store_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSkillNotFoundRunError`

      A skill referenced by the deployment's agent no longer exists.

      - `JsonValue type = "skill_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionResourceNotFoundRunError`

      A referenced resource no longer exists and its kind was not reported.

      - `JsonValue type = "session_resource_not_found_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsWorkspaceArchivedRunError`

      The deployment's workspace was archived.

      - `JsonValue type = "workspace_archived_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsOrganizationDisabledRunError`

      The deployment's organization is disabled.

      - `JsonValue type = "organization_disabled_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionRateLimitedRunError`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `JsonValue type = "session_rate_limited_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSessionCreationRejectedRunError`

      The session create request was rejected with a non-retryable validation error.

      - `JsonValue type = "session_creation_rejected_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsUnknownRunError`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `JsonValue type = "unknown_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsSelfHostedResourcesUnsupportedRunError`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `JsonValue type = "self_hosted_resources_unsupported_error"`

      - `String message`

        Human-readable error description.

    - `class BetaManagedAgentsMcpEgressBlockedRunError`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `JsonValue type = "mcp_egress_blocked_error"`

      - `String message`

        Human-readable error description.

  - `Optional<String> sessionId`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `BetaManagedAgentsTriggerContext triggerContext`

    What triggered this run and trigger-specific metadata.

    - `class BetaManagedAgentsScheduleTriggerContext`

      The run was fired by the deployment's cron schedule.

      - `JsonValue type = "schedule"`

      - `OffsetDateTime scheduledAt`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `class BetaManagedAgentsManualTriggerContext`

      The run was started manually by creating a session directly against the deployment.

      - `JsonValue type = "manual"`

### Beta Managed Agents Environment Archived Run Error Object

- `class BetaManagedAgentsEnvironmentArchivedRunError`

  The deployment's environment was archived.

  - `JsonValue type = "environment_archived_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Environment Not Found Run Error Object

- `class BetaManagedAgentsEnvironmentNotFoundRunError`

  The deployment's environment no longer exists.

  - `JsonValue type = "environment_not_found_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents File Not Found Run Error Object

- `class BetaManagedAgentsFileNotFoundRunError`

  A file resource referenced by the deployment no longer exists.

  - `JsonValue type = "file_not_found_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Manual Trigger Context

- `class BetaManagedAgentsManualTriggerContext`

  The run was started manually by creating a session directly against the deployment.

  - `JsonValue type = "manual"`

### Beta Managed Agents MCP Egress Blocked Run Error Object

- `class BetaManagedAgentsMcpEgressBlockedRunError`

  An MCP server host used by the deployment's agent is blocked by the environment's network policy.

  - `JsonValue type = "mcp_egress_blocked_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Memory Store Archived Run Error Object

- `class BetaManagedAgentsMemoryStoreArchivedRunError`

  A memory store referenced by the deployment is archived.

  - `JsonValue type = "memory_store_archived_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Organization Disabled Run Error Object

- `class BetaManagedAgentsOrganizationDisabledRunError`

  The deployment's organization is disabled.

  - `JsonValue type = "organization_disabled_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Schedule Trigger Context

- `class BetaManagedAgentsScheduleTriggerContext`

  The run was fired by the deployment's cron schedule.

  - `JsonValue type = "schedule"`

  - `OffsetDateTime scheduledAt`

    The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

    format: date-time

### Beta Managed Agents Self Hosted Resources Unsupported Run Error Object

- `class BetaManagedAgentsSelfHostedResourcesUnsupportedRunError`

  The deployment configures resources, but its environment is self-hosted and cannot mount them.

  - `JsonValue type = "self_hosted_resources_unsupported_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Session Creation Rejected Run Error Object

- `class BetaManagedAgentsSessionCreationRejectedRunError`

  The session create request was rejected with a non-retryable validation error.

  - `JsonValue type = "session_creation_rejected_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Session Rate Limited Run Error Object

- `class BetaManagedAgentsSessionRateLimitedRunError`

  Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

  - `JsonValue type = "session_rate_limited_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Session Resource Not Found Run Error Object

- `class BetaManagedAgentsSessionResourceNotFoundRunError`

  A referenced resource no longer exists and its kind was not reported.

  - `JsonValue type = "session_resource_not_found_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Skill Not Found Run Error Object

- `class BetaManagedAgentsSkillNotFoundRunError`

  A skill referenced by the deployment's agent no longer exists.

  - `JsonValue type = "skill_not_found_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Trigger Context

- `class BetaManagedAgentsTriggerContext: union`

  Describes what triggered a deployment run, with trigger-specific metadata.

  - `class BetaManagedAgentsScheduleTriggerContext`

    The run was fired by the deployment's cron schedule.

    - `JsonValue type = "schedule"`

    - `OffsetDateTime scheduledAt`

      The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

      format: date-time

  - `class BetaManagedAgentsManualTriggerContext`

    The run was started manually by creating a session directly against the deployment.

    - `JsonValue type = "manual"`

### Beta Managed Agents Trigger Type

- `enum BetaManagedAgentsTriggerType`

  What triggered a deployment run.

  - `SCHEDULE("schedule")`

    The run was fired by the deployment's cron schedule.

  - `MANUAL("manual")`

    The run was started manually by creating a session directly against the deployment.

### Beta Managed Agents Unknown Run Error Object

- `class BetaManagedAgentsUnknownRunError`

  An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

  - `JsonValue type = "unknown_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Vault Archived Run Error Object

- `class BetaManagedAgentsVaultArchivedRunError`

  A vault referenced by the deployment is archived.

  - `JsonValue type = "vault_archived_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Vault Not Found Run Error Object

- `class BetaManagedAgentsVaultNotFoundRunError`

  A vault referenced by the deployment no longer exists.

  - `JsonValue type = "vault_not_found_error"`

  - `String message`

    Human-readable error description.

### Beta Managed Agents Workspace Archived Run Error Object

- `class BetaManagedAgentsWorkspaceArchivedRunError`

  The deployment's workspace was archived.

  - `JsonValue type = "workspace_archived_error"`

  - `String message`

    Human-readable error description.
