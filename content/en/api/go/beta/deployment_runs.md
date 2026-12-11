---
title: Deployment Runs
url: https://platform.claude.com/docs/en/api/go/beta/deployment_runs
---

# Deployment Runs

## List Deployment Runs

`client.Beta.DeploymentRuns.List(ctx, params) (*PageCursor[BetaManagedAgentsDeploymentRun], error)`

**GET** `/v1/deployment_runs`

List Deployment Runs

### Parameters

- `params BetaDeploymentRunListParams`

  - `CreatedAtGt param.Opt[Time] Optional` (query parameter)

    Return runs created strictly after this time (exclusive).

    format: date-time

  - `CreatedAtGte param.Opt[Time] Optional` (query parameter)

    Return runs created at or after this time (inclusive).

    format: date-time

  - `CreatedAtLt param.Opt[Time] Optional` (query parameter)

    Return runs created strictly before this time (exclusive).

    format: date-time

  - `CreatedAtLte param.Opt[Time] Optional` (query parameter)

    Return runs created at or before this time (inclusive).

    format: date-time

  - `DeploymentID param.Opt[string] Optional` (query parameter)

    Filter to a specific deployment. Omit to list across all deployments in the workspace. Filtering by a non-existent `deployment_id` returns 200 with empty data.

  - `HasError param.Opt[bool] Optional` (query parameter)

    Filter: true for runs with non-null `error`, false for runs with non-null `session_id`. Omit for all.

  - `Limit param.Opt[int64] Optional` (query parameter)

    Maximum results per page. Default 20, maximum 1000.

    format: int32

  - `Page param.Opt[string] Optional` (query parameter)

    Opaque pagination cursor. Pass `next_page` from the previous response. Invalid or expired cursors return 400.

  - `TriggerType BetaManagedAgentsTriggerType Optional` (query parameter)

    Filter runs by what triggered them. Omit to return all runs.

  - `Betas []AnthropicBeta Optional` (header parameter)

    This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

    - `const AnthropicBetaComputerUse2024_10_22 AnthropicBeta = "computer-use-2024-10-22"`

    - `const AnthropicBetaComputerUse2025_01_24 AnthropicBeta = "computer-use-2025-01-24"`

    - `const AnthropicBetaOutput128k2025_02_19 AnthropicBeta = "output-128k-2025-02-19"`

    - `const AnthropicBetaMCPClient2025_04_04 AnthropicBeta = "mcp-client-2025-04-04"`

    - `const AnthropicBetaMCPClient2025_11_20 AnthropicBeta = "mcp-client-2025-11-20"`

    - `const AnthropicBetaDevFullThinking2025_05_14 AnthropicBeta = "dev-full-thinking-2025-05-14"`

    - `const AnthropicBetaInterleavedThinking2025_05_14 AnthropicBeta = "interleaved-thinking-2025-05-14"`

    - `const AnthropicBetaCodeExecution2025_05_22 AnthropicBeta = "code-execution-2025-05-22"`

    - `const AnthropicBetaContext1m2025_08_07 AnthropicBeta = "context-1m-2025-08-07"`

    - `const AnthropicBetaContextManagement2025_06_27 AnthropicBeta = "context-management-2025-06-27"`

    - `const AnthropicBetaModelContextWindowExceeded2025_08_26 AnthropicBeta = "model-context-window-exceeded-2025-08-26"`

    - `const AnthropicBetaFastMode2026_02_01 AnthropicBeta = "fast-mode-2026-02-01"`

    - `const AnthropicBetaOutput300k2026_03_24 AnthropicBeta = "output-300k-2026-03-24"`

    - `const AnthropicBetaUserProfiles2026_03_24 AnthropicBeta = "user-profiles-2026-03-24"`

    - `const AnthropicBetaUserProfiles2026_08_18 AnthropicBeta = "user-profiles-2026-08-18"`

    - `const AnthropicBetaUserProfiles2026_09_04 AnthropicBeta = "user-profiles-2026-09-04"`

    - `const AnthropicBetaAdvisorTool2026_03_01 AnthropicBeta = "advisor-tool-2026-03-01"`

    - `const AnthropicBetaManagedAgents2026_04_01 AnthropicBeta = "managed-agents-2026-04-01"`

    - `const AnthropicBetaDreaming2026_04_21 AnthropicBeta = "dreaming-2026-04-21"`

    - `const AnthropicBetaThinkingTokenCount2026_05_13 AnthropicBeta = "thinking-token-count-2026-05-13"`

    - `const AnthropicBetaServerSideFallback2026_06_01 AnthropicBeta = "server-side-fallback-2026-06-01"`

    - `const AnthropicBetaServerSideFallback2026_07_01 AnthropicBeta = "server-side-fallback-2026-07-01"`

    - `const AnthropicBetaFallbackCredit2026_06_01 AnthropicBeta = "fallback-credit-2026-06-01"`

    - `const AnthropicBetaFallbackCredit2026_07_01 AnthropicBeta = "fallback-credit-2026-07-01"`

    - `const AnthropicBetaAgentMemory2026_07_22 AnthropicBeta = "agent-memory-2026-07-22"`

    - `const AnthropicBetaMidConversationToolChanges2026_07_01 AnthropicBeta = "mid-conversation-tool-changes-2026-07-01"`

    - `const AnthropicBetaCompact2026_01_12 AnthropicBeta = "compact-2026-01-12"`

    - `const AnthropicBetaComputerUse2025_11_24 AnthropicBeta = "computer-use-2025-11-24"`

    - `const AnthropicBetaMCPTunnels2026_06_22 AnthropicBeta = "mcp-tunnels-2026-06-22"`

    - `const AnthropicBetaStructuredOutputs2025_11_13 AnthropicBeta = "structured-outputs-2025-11-13"`

    - `const AnthropicBetaTaskBudgets2026_03_13 AnthropicBeta = "task-budgets-2026-03-13"`

    - `const AnthropicBetaThinkingDisplayUpdates2026_08_18 AnthropicBeta = "thinking-display-updates-2026-08-18"`

    - `const AnthropicBetaMidConversationOutputConfig2026_07_01 AnthropicBeta = "mid-conversation-output-config-2026-07-01"`

    - `const AnthropicBetaThinkingBindingControls2026_08_01 AnthropicBeta = "thinking-binding-controls-2026-08-01"`

    - `const AnthropicBetaMidConversationSystemClearAt2026_08_21 AnthropicBeta = "mid-conversation-system-clear-at-2026-08-21"`

    - `const AnthropicBetaCompact2026_09_04 AnthropicBeta = "compact-2026-09-04"`

    - `const AnthropicBetaInlineTools2026_09_15 AnthropicBeta = "inline-tools-2026-09-15"`

    - `const AnthropicBetaMCPClient2026_09_15 AnthropicBeta = "mcp-client-2026-09-15"`

    - `const AnthropicBetaCEPlugins2026_09_01 AnthropicBeta = "ce-plugins-2026-09-01"`

    - `const AnthropicBetaSpendLimitReads2026_09_26 AnthropicBeta = "spend-limit-reads-2026-09-26"`

    - `const AnthropicBetaTelemetryDestinations2026_08_11 AnthropicBeta = "telemetry-destinations-2026-08-11"`

    - `const AnthropicBetaWebhooks2026_10_07 AnthropicBeta = "webhooks-2026-10-07"`

    - `const AnthropicBetaAdminUserSignOut2026_10_08 AnthropicBeta = "admin-user-sign-out-2026-10-08"`

    - `const AnthropicBetaMessageThreads2026_08_12 AnthropicBeta = "message-threads-2026-08-12"`

    - `const AnthropicBetaAnalyticsUsageCost2026_08_24 AnthropicBeta = "analytics-usage-cost-2026-08-24"`

    - `const AnthropicBetaExperimentalClaudeTag2026_10_21 AnthropicBeta = "experimental-claude-tag-2026-10-21"`

    - `const AnthropicBetaAdminIPAllowlist2026_10_22 AnthropicBeta = "admin-ip-allowlist-2026-10-22"`

    - `const AnthropicBetaCEClaudeCodeManagedSettings2026_10_06 AnthropicBeta = "ce-claude-code-managed-settings-2026-10-06"`

    - `const AnthropicBetaCEConnectors2026_09_16 AnthropicBeta = "ce-connectors-2026-09-16"`

    - `const AnthropicBetaCEProjectTags2026_10_09 AnthropicBeta = "ce-project-tags-2026-10-09"`

    - `const AnthropicBetaEfs2026_10_01 AnthropicBeta = "efs-2026-10-01"`

    - `const AnthropicBetaGoogleManagedDataControls2026_09_01 AnthropicBeta = "google-managed-data-controls-2026-09-01"`

    - `const AnthropicBetaPlatformEFSAttestation2026_11_05 AnthropicBeta = "platform-efs-attestation-2026-11-05"`

    - `const AnthropicBetaUserProfilesBilling2026_10_01 AnthropicBeta = "user-profiles-billing-2026-10-01"`

    - `const AnthropicBetaMessageBatches2024_09_24 AnthropicBeta = "message-batches-2024-09-24"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaPromptCaching2024_07_31 AnthropicBeta = "prompt-caching-2024-07-31"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaPDFs2024_09_25 AnthropicBeta = "pdfs-2024-09-25"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaTokenCounting2024_11_01 AnthropicBeta = "token-counting-2024-11-01"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaTokenEfficientTools2025_02_19 AnthropicBeta = "token-efficient-tools-2025-02-19"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaFilesAPI2025_04_14 AnthropicBeta = "files-api-2025-04-14"`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `const AnthropicBetaExtendedCacheTTL2025_04_11 AnthropicBeta = "extended-cache-ttl-2025-04-11"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaSkills2025_10_02 AnthropicBeta = "skills-2025-10-02"`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `const AnthropicBetaCacheDiagnosis2026_04_07 AnthropicBeta = "cache-diagnosis-2026-04-07"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaCEUserManagement2026_07_13 AnthropicBeta = "ce-user-management-2026-07-13"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `WorkspaceID param.Opt[string] Optional` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `type BetaManagedAgentsDeploymentRun`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `Type DeploymentRun`

  - `ID string`

    Unique identifier for this run (`drun_...`).

  - `Agent BetaManagedAgentsAgentReference`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `Type Agent`

    - `ID string`

    - `Version int64`

      format: int32

  - `CreatedAt Time`

    Time this run record was persisted.

    format: date-time

  - `DeploymentID string`

    ID of the deployment that produced this run.

  - `Error BetaManagedAgentsDeploymentRunErrorUnion`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `type BetaManagedAgentsEnvironmentArchivedRunErrorObject`

      The deployment's environment was archived.

      - `Type EnvironmentArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsAgentArchivedRunErrorObject`

      The deployment's agent was archived.

      - `Type AgentArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsEnvironmentNotFoundRunErrorObject`

      The deployment's environment no longer exists.

      - `Type EnvironmentNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsVaultNotFoundRunErrorObject`

      A vault referenced by the deployment no longer exists.

      - `Type VaultNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsVaultArchivedRunErrorObject`

      A vault referenced by the deployment is archived.

      - `Type VaultArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsFileNotFoundRunErrorObject`

      A file resource referenced by the deployment no longer exists.

      - `Type FileNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsMemoryStoreArchivedRunErrorObject`

      A memory store referenced by the deployment is archived.

      - `Type MemoryStoreArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSkillNotFoundRunErrorObject`

      A skill referenced by the deployment's agent no longer exists.

      - `Type SkillNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionResourceNotFoundRunErrorObject`

      A referenced resource no longer exists and its kind was not reported.

      - `Type SessionResourceNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsWorkspaceArchivedRunErrorObject`

      The deployment's workspace was archived.

      - `Type WorkspaceArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsOrganizationDisabledRunErrorObject`

      The deployment's organization is disabled.

      - `Type OrganizationDisabledError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionRateLimitedRunErrorObject`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `Type SessionRateLimitedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionCreationRejectedRunErrorObject`

      The session create request was rejected with a non-retryable validation error.

      - `Type SessionCreationRejectedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsUnknownRunErrorObject`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `Type UnknownError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSelfHostedResourcesUnsupportedRunErrorObject`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `Type SelfHostedResourcesUnsupportedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsMCPEgressBlockedRunErrorObject`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `Type MCPEgressBlockedError`

      - `Message string`

        Human-readable error description.

  - `SessionID string`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `TriggerContext BetaManagedAgentsTriggerContextUnion`

    What triggered this run and trigger-specific metadata.

    - `type BetaManagedAgentsScheduleTriggerContext`

      The run was fired by the deployment's cron schedule.

      - `Type Schedule`

      - `ScheduledAt Time`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `type BetaManagedAgentsManualTriggerContext`

      The run was started manually by creating a session directly against the deployment.

      - `Type Manual`

### Example

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/option"
)

func main() {
	client := anthropic.NewClient(
		option.WithAPIKey("my-anthropic-api-key"),
	)
	page, err := client.Beta.DeploymentRuns.List(context.TODO(), anthropic.BetaDeploymentRunListParams{})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", page)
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

`client.Beta.DeploymentRuns.Get(ctx, deploymentRunID, query) (*BetaManagedAgentsDeploymentRun, error)`

**GET** `/v1/deployment_runs/{deployment_run_id}`

Get Deployment Run

### Parameters

- `deploymentRunID string` (path parameter)

  Unique identifier of the deployment run.

- `query BetaDeploymentRunGetParams`

  - `Betas []AnthropicBeta Optional` (header parameter)

    This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this header.

    - `const AnthropicBetaComputerUse2024_10_22 AnthropicBeta = "computer-use-2024-10-22"`

    - `const AnthropicBetaComputerUse2025_01_24 AnthropicBeta = "computer-use-2025-01-24"`

    - `const AnthropicBetaOutput128k2025_02_19 AnthropicBeta = "output-128k-2025-02-19"`

    - `const AnthropicBetaMCPClient2025_04_04 AnthropicBeta = "mcp-client-2025-04-04"`

    - `const AnthropicBetaMCPClient2025_11_20 AnthropicBeta = "mcp-client-2025-11-20"`

    - `const AnthropicBetaDevFullThinking2025_05_14 AnthropicBeta = "dev-full-thinking-2025-05-14"`

    - `const AnthropicBetaInterleavedThinking2025_05_14 AnthropicBeta = "interleaved-thinking-2025-05-14"`

    - `const AnthropicBetaCodeExecution2025_05_22 AnthropicBeta = "code-execution-2025-05-22"`

    - `const AnthropicBetaContext1m2025_08_07 AnthropicBeta = "context-1m-2025-08-07"`

    - `const AnthropicBetaContextManagement2025_06_27 AnthropicBeta = "context-management-2025-06-27"`

    - `const AnthropicBetaModelContextWindowExceeded2025_08_26 AnthropicBeta = "model-context-window-exceeded-2025-08-26"`

    - `const AnthropicBetaFastMode2026_02_01 AnthropicBeta = "fast-mode-2026-02-01"`

    - `const AnthropicBetaOutput300k2026_03_24 AnthropicBeta = "output-300k-2026-03-24"`

    - `const AnthropicBetaUserProfiles2026_03_24 AnthropicBeta = "user-profiles-2026-03-24"`

    - `const AnthropicBetaUserProfiles2026_08_18 AnthropicBeta = "user-profiles-2026-08-18"`

    - `const AnthropicBetaUserProfiles2026_09_04 AnthropicBeta = "user-profiles-2026-09-04"`

    - `const AnthropicBetaAdvisorTool2026_03_01 AnthropicBeta = "advisor-tool-2026-03-01"`

    - `const AnthropicBetaManagedAgents2026_04_01 AnthropicBeta = "managed-agents-2026-04-01"`

    - `const AnthropicBetaDreaming2026_04_21 AnthropicBeta = "dreaming-2026-04-21"`

    - `const AnthropicBetaThinkingTokenCount2026_05_13 AnthropicBeta = "thinking-token-count-2026-05-13"`

    - `const AnthropicBetaServerSideFallback2026_06_01 AnthropicBeta = "server-side-fallback-2026-06-01"`

    - `const AnthropicBetaServerSideFallback2026_07_01 AnthropicBeta = "server-side-fallback-2026-07-01"`

    - `const AnthropicBetaFallbackCredit2026_06_01 AnthropicBeta = "fallback-credit-2026-06-01"`

    - `const AnthropicBetaFallbackCredit2026_07_01 AnthropicBeta = "fallback-credit-2026-07-01"`

    - `const AnthropicBetaAgentMemory2026_07_22 AnthropicBeta = "agent-memory-2026-07-22"`

    - `const AnthropicBetaMidConversationToolChanges2026_07_01 AnthropicBeta = "mid-conversation-tool-changes-2026-07-01"`

    - `const AnthropicBetaCompact2026_01_12 AnthropicBeta = "compact-2026-01-12"`

    - `const AnthropicBetaComputerUse2025_11_24 AnthropicBeta = "computer-use-2025-11-24"`

    - `const AnthropicBetaMCPTunnels2026_06_22 AnthropicBeta = "mcp-tunnels-2026-06-22"`

    - `const AnthropicBetaStructuredOutputs2025_11_13 AnthropicBeta = "structured-outputs-2025-11-13"`

    - `const AnthropicBetaTaskBudgets2026_03_13 AnthropicBeta = "task-budgets-2026-03-13"`

    - `const AnthropicBetaThinkingDisplayUpdates2026_08_18 AnthropicBeta = "thinking-display-updates-2026-08-18"`

    - `const AnthropicBetaMidConversationOutputConfig2026_07_01 AnthropicBeta = "mid-conversation-output-config-2026-07-01"`

    - `const AnthropicBetaThinkingBindingControls2026_08_01 AnthropicBeta = "thinking-binding-controls-2026-08-01"`

    - `const AnthropicBetaMidConversationSystemClearAt2026_08_21 AnthropicBeta = "mid-conversation-system-clear-at-2026-08-21"`

    - `const AnthropicBetaCompact2026_09_04 AnthropicBeta = "compact-2026-09-04"`

    - `const AnthropicBetaInlineTools2026_09_15 AnthropicBeta = "inline-tools-2026-09-15"`

    - `const AnthropicBetaMCPClient2026_09_15 AnthropicBeta = "mcp-client-2026-09-15"`

    - `const AnthropicBetaCEPlugins2026_09_01 AnthropicBeta = "ce-plugins-2026-09-01"`

    - `const AnthropicBetaSpendLimitReads2026_09_26 AnthropicBeta = "spend-limit-reads-2026-09-26"`

    - `const AnthropicBetaTelemetryDestinations2026_08_11 AnthropicBeta = "telemetry-destinations-2026-08-11"`

    - `const AnthropicBetaWebhooks2026_10_07 AnthropicBeta = "webhooks-2026-10-07"`

    - `const AnthropicBetaAdminUserSignOut2026_10_08 AnthropicBeta = "admin-user-sign-out-2026-10-08"`

    - `const AnthropicBetaMessageThreads2026_08_12 AnthropicBeta = "message-threads-2026-08-12"`

    - `const AnthropicBetaAnalyticsUsageCost2026_08_24 AnthropicBeta = "analytics-usage-cost-2026-08-24"`

    - `const AnthropicBetaExperimentalClaudeTag2026_10_21 AnthropicBeta = "experimental-claude-tag-2026-10-21"`

    - `const AnthropicBetaAdminIPAllowlist2026_10_22 AnthropicBeta = "admin-ip-allowlist-2026-10-22"`

    - `const AnthropicBetaCEClaudeCodeManagedSettings2026_10_06 AnthropicBeta = "ce-claude-code-managed-settings-2026-10-06"`

    - `const AnthropicBetaCEConnectors2026_09_16 AnthropicBeta = "ce-connectors-2026-09-16"`

    - `const AnthropicBetaCEProjectTags2026_10_09 AnthropicBeta = "ce-project-tags-2026-10-09"`

    - `const AnthropicBetaEfs2026_10_01 AnthropicBeta = "efs-2026-10-01"`

    - `const AnthropicBetaGoogleManagedDataControls2026_09_01 AnthropicBeta = "google-managed-data-controls-2026-09-01"`

    - `const AnthropicBetaPlatformEFSAttestation2026_11_05 AnthropicBeta = "platform-efs-attestation-2026-11-05"`

    - `const AnthropicBetaUserProfilesBilling2026_10_01 AnthropicBeta = "user-profiles-billing-2026-10-01"`

    - `const AnthropicBetaMessageBatches2024_09_24 AnthropicBeta = "message-batches-2024-09-24"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaPromptCaching2024_07_31 AnthropicBeta = "prompt-caching-2024-07-31"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaPDFs2024_09_25 AnthropicBeta = "pdfs-2024-09-25"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaTokenCounting2024_11_01 AnthropicBeta = "token-counting-2024-11-01"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaTokenEfficientTools2025_02_19 AnthropicBeta = "token-efficient-tools-2025-02-19"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaFilesAPI2025_04_14 AnthropicBeta = "files-api-2025-04-14"`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14

    - `const AnthropicBetaExtendedCacheTTL2025_04_11 AnthropicBeta = "extended-cache-ttl-2025-04-11"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaSkills2025_10_02 AnthropicBeta = "skills-2025-10-02"`

      **Deprecated**: Sending this value selects the beta response shapes. Removing it moves you to the current shapes, so follow the migration steps: https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02

    - `const AnthropicBetaCacheDiagnosis2026_04_07 AnthropicBeta = "cache-diagnosis-2026-04-07"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

    - `const AnthropicBetaCEUserManagement2026_07_13 AnthropicBeta = "ce-user-management-2026-07-13"`

      **Deprecated**: This value is no longer needed. Remove it from your requests.

  - `WorkspaceID param.Opt[string] Optional` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `type BetaManagedAgentsDeploymentRun`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `Type DeploymentRun`

  - `ID string`

    Unique identifier for this run (`drun_...`).

  - `Agent BetaManagedAgentsAgentReference`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `Type Agent`

    - `ID string`

    - `Version int64`

      format: int32

  - `CreatedAt Time`

    Time this run record was persisted.

    format: date-time

  - `DeploymentID string`

    ID of the deployment that produced this run.

  - `Error BetaManagedAgentsDeploymentRunErrorUnion`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `type BetaManagedAgentsEnvironmentArchivedRunErrorObject`

      The deployment's environment was archived.

      - `Type EnvironmentArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsAgentArchivedRunErrorObject`

      The deployment's agent was archived.

      - `Type AgentArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsEnvironmentNotFoundRunErrorObject`

      The deployment's environment no longer exists.

      - `Type EnvironmentNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsVaultNotFoundRunErrorObject`

      A vault referenced by the deployment no longer exists.

      - `Type VaultNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsVaultArchivedRunErrorObject`

      A vault referenced by the deployment is archived.

      - `Type VaultArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsFileNotFoundRunErrorObject`

      A file resource referenced by the deployment no longer exists.

      - `Type FileNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsMemoryStoreArchivedRunErrorObject`

      A memory store referenced by the deployment is archived.

      - `Type MemoryStoreArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSkillNotFoundRunErrorObject`

      A skill referenced by the deployment's agent no longer exists.

      - `Type SkillNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionResourceNotFoundRunErrorObject`

      A referenced resource no longer exists and its kind was not reported.

      - `Type SessionResourceNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsWorkspaceArchivedRunErrorObject`

      The deployment's workspace was archived.

      - `Type WorkspaceArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsOrganizationDisabledRunErrorObject`

      The deployment's organization is disabled.

      - `Type OrganizationDisabledError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionRateLimitedRunErrorObject`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `Type SessionRateLimitedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionCreationRejectedRunErrorObject`

      The session create request was rejected with a non-retryable validation error.

      - `Type SessionCreationRejectedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsUnknownRunErrorObject`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `Type UnknownError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSelfHostedResourcesUnsupportedRunErrorObject`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `Type SelfHostedResourcesUnsupportedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsMCPEgressBlockedRunErrorObject`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `Type MCPEgressBlockedError`

      - `Message string`

        Human-readable error description.

  - `SessionID string`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `TriggerContext BetaManagedAgentsTriggerContextUnion`

    What triggered this run and trigger-specific metadata.

    - `type BetaManagedAgentsScheduleTriggerContext`

      The run was fired by the deployment's cron schedule.

      - `Type Schedule`

      - `ScheduledAt Time`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `type BetaManagedAgentsManualTriggerContext`

      The run was started manually by creating a session directly against the deployment.

      - `Type Manual`

### Example

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/option"
)

func main() {
	client := anthropic.NewClient(
		option.WithAPIKey("my-anthropic-api-key"),
	)
	betaManagedAgentsDeploymentRun, err := client.Beta.DeploymentRuns.Get(
		context.TODO(),
		"deployment_run_id",
		anthropic.BetaDeploymentRunGetParams{},
	)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaManagedAgentsDeploymentRun.ID)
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

- `type BetaManagedAgentsAgentArchivedRunErrorObject`

  The deployment's agent was archived.

  - `Type AgentArchivedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Deployment Run

- `type BetaManagedAgentsDeploymentRun`

  A persistent, append-only record of a single deployment execution. Records session creation success or failure — no session lifecycle tracking.

  - `Type DeploymentRun`

  - `ID string`

    Unique identifier for this run (`drun_...`).

  - `Agent BetaManagedAgentsAgentReference`

    Snapshot of the agent at fire time. Always fully resolved — deployments pin agent + version.

    - `Type Agent`

    - `ID string`

    - `Version int64`

      format: int32

  - `CreatedAt Time`

    Time this run record was persisted.

    format: date-time

  - `DeploymentID string`

    ID of the deployment that produced this run.

  - `Error BetaManagedAgentsDeploymentRunErrorUnion`

    Populated on creation failure. Null on success. Exactly one of `session_id` or `error` is non-null.

    - `type BetaManagedAgentsEnvironmentArchivedRunErrorObject`

      The deployment's environment was archived.

      - `Type EnvironmentArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsAgentArchivedRunErrorObject`

      The deployment's agent was archived.

      - `Type AgentArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsEnvironmentNotFoundRunErrorObject`

      The deployment's environment no longer exists.

      - `Type EnvironmentNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsVaultNotFoundRunErrorObject`

      A vault referenced by the deployment no longer exists.

      - `Type VaultNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsVaultArchivedRunErrorObject`

      A vault referenced by the deployment is archived.

      - `Type VaultArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsFileNotFoundRunErrorObject`

      A file resource referenced by the deployment no longer exists.

      - `Type FileNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsMemoryStoreArchivedRunErrorObject`

      A memory store referenced by the deployment is archived.

      - `Type MemoryStoreArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSkillNotFoundRunErrorObject`

      A skill referenced by the deployment's agent no longer exists.

      - `Type SkillNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionResourceNotFoundRunErrorObject`

      A referenced resource no longer exists and its kind was not reported.

      - `Type SessionResourceNotFoundError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsWorkspaceArchivedRunErrorObject`

      The deployment's workspace was archived.

      - `Type WorkspaceArchivedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsOrganizationDisabledRunErrorObject`

      The deployment's organization is disabled.

      - `Type OrganizationDisabledError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionRateLimitedRunErrorObject`

      Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

      - `Type SessionRateLimitedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSessionCreationRejectedRunErrorObject`

      The session create request was rejected with a non-retryable validation error.

      - `Type SessionCreationRejectedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsUnknownRunErrorObject`

      An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

      - `Type UnknownError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsSelfHostedResourcesUnsupportedRunErrorObject`

      The deployment configures resources, but its environment is self-hosted and cannot mount them.

      - `Type SelfHostedResourcesUnsupportedError`

      - `Message string`

        Human-readable error description.

    - `type BetaManagedAgentsMCPEgressBlockedRunErrorObject`

      An MCP server host used by the deployment's agent is blocked by the environment's network policy.

      - `Type MCPEgressBlockedError`

      - `Message string`

        Human-readable error description.

  - `SessionID string`

    Populated on success. Null on creation failure. Exactly one of `session_id` or `error` is non-null.

  - `TriggerContext BetaManagedAgentsTriggerContextUnion`

    What triggered this run and trigger-specific metadata.

    - `type BetaManagedAgentsScheduleTriggerContext`

      The run was fired by the deployment's cron schedule.

      - `Type Schedule`

      - `ScheduledAt Time`

        The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

        format: date-time

    - `type BetaManagedAgentsManualTriggerContext`

      The run was started manually by creating a session directly against the deployment.

      - `Type Manual`

### Beta Managed Agents Environment Archived Run Error Object

- `type BetaManagedAgentsEnvironmentArchivedRunErrorObject`

  The deployment's environment was archived.

  - `Type EnvironmentArchivedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Environment Not Found Run Error Object

- `type BetaManagedAgentsEnvironmentNotFoundRunErrorObject`

  The deployment's environment no longer exists.

  - `Type EnvironmentNotFoundError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents File Not Found Run Error Object

- `type BetaManagedAgentsFileNotFoundRunErrorObject`

  A file resource referenced by the deployment no longer exists.

  - `Type FileNotFoundError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Manual Trigger Context

- `type BetaManagedAgentsManualTriggerContext`

  The run was started manually by creating a session directly against the deployment.

  - `Type Manual`

### Beta Managed Agents MCP Egress Blocked Run Error Object

- `type BetaManagedAgentsMCPEgressBlockedRunErrorObject`

  An MCP server host used by the deployment's agent is blocked by the environment's network policy.

  - `Type MCPEgressBlockedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Memory Store Archived Run Error Object

- `type BetaManagedAgentsMemoryStoreArchivedRunErrorObject`

  A memory store referenced by the deployment is archived.

  - `Type MemoryStoreArchivedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Organization Disabled Run Error Object

- `type BetaManagedAgentsOrganizationDisabledRunErrorObject`

  The deployment's organization is disabled.

  - `Type OrganizationDisabledError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Schedule Trigger Context

- `type BetaManagedAgentsScheduleTriggerContext`

  The run was fired by the deployment's cron schedule.

  - `Type Schedule`

  - `ScheduledAt Time`

    The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

    format: date-time

### Beta Managed Agents Self Hosted Resources Unsupported Run Error Object

- `type BetaManagedAgentsSelfHostedResourcesUnsupportedRunErrorObject`

  The deployment configures resources, but its environment is self-hosted and cannot mount them.

  - `Type SelfHostedResourcesUnsupportedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Session Creation Rejected Run Error Object

- `type BetaManagedAgentsSessionCreationRejectedRunErrorObject`

  The session create request was rejected with a non-retryable validation error.

  - `Type SessionCreationRejectedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Session Rate Limited Run Error Object

- `type BetaManagedAgentsSessionRateLimitedRunErrorObject`

  Session creation was rejected due to rate limiting. The schedule keeps firing; subsequent runs may succeed.

  - `Type SessionRateLimitedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Session Resource Not Found Run Error Object

- `type BetaManagedAgentsSessionResourceNotFoundRunErrorObject`

  A referenced resource no longer exists and its kind was not reported.

  - `Type SessionResourceNotFoundError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Skill Not Found Run Error Object

- `type BetaManagedAgentsSkillNotFoundRunErrorObject`

  A skill referenced by the deployment's agent no longer exists.

  - `Type SkillNotFoundError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Trigger Context

- `type BetaManagedAgentsTriggerContextUnion interface{…}`

  Describes what triggered a deployment run, with trigger-specific metadata.

  - `type BetaManagedAgentsScheduleTriggerContext`

    The run was fired by the deployment's cron schedule.

    - `Type Schedule`

    - `ScheduledAt Time`

      The UTC instant at which the cron expression matched in the configured timezone, before jitter is applied. At most one run is recorded per (`deployment_id`, `scheduled_at`) pair.

      format: date-time

  - `type BetaManagedAgentsManualTriggerContext`

    The run was started manually by creating a session directly against the deployment.

    - `Type Manual`

### Beta Managed Agents Trigger Type

- `type BetaManagedAgentsTriggerType string`

  What triggered a deployment run.

  - `const BetaManagedAgentsTriggerTypeSchedule BetaManagedAgentsTriggerType = "schedule"`

    The run was fired by the deployment's cron schedule.

  - `const BetaManagedAgentsTriggerTypeManual BetaManagedAgentsTriggerType = "manual"`

    The run was started manually by creating a session directly against the deployment.

### Beta Managed Agents Unknown Run Error Object

- `type BetaManagedAgentsUnknownRunErrorObject`

  An unknown or unexpected error caused the run to fail. A fallback variant; clients that do not recognize a new error type can match on message alone.

  - `Type UnknownError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Vault Archived Run Error Object

- `type BetaManagedAgentsVaultArchivedRunErrorObject`

  A vault referenced by the deployment is archived.

  - `Type VaultArchivedError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Vault Not Found Run Error Object

- `type BetaManagedAgentsVaultNotFoundRunErrorObject`

  A vault referenced by the deployment no longer exists.

  - `Type VaultNotFoundError`

  - `Message string`

    Human-readable error description.

### Beta Managed Agents Workspace Archived Run Error Object

- `type BetaManagedAgentsWorkspaceArchivedRunErrorObject`

  The deployment's workspace was archived.

  - `Type WorkspaceArchivedError`

  - `Message string`

    Human-readable error description.
