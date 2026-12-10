---
title: List Deployments
url: https://platform.claude.com/docs/en/api/go/beta/deployments/list
---

# List Deployments

`client.Beta.Deployments.List(ctx, params) (*PageCursor[BetaManagedAgentsDeployment], error)`

**GET** `/v1/deployments`

List Deployments

## Parameters

- `params BetaDeploymentListParams`

  - `AgentID param.Opt[string] Optional` (query parameter)

    Filter by agent ID.

  - `CreatedAtGte param.Opt[Time] Optional` (query parameter)

    Return deployments created at or after this time (inclusive).

    format: date-time

  - `CreatedAtLte param.Opt[Time] Optional` (query parameter)

    Return deployments created at or before this time (inclusive).

    format: date-time

  - `IncludeArchived param.Opt[bool] Optional` (query parameter)

    When true, includes archived deployments. Default: false (exclude archived).

  - `Limit param.Opt[int64] Optional` (query parameter)

    Maximum results per page. Default 20, maximum 100.

    format: int32

  - `Page param.Opt[string] Optional` (query parameter)

    Opaque pagination cursor.

  - `Status BetaManagedAgentsDeploymentStatus Optional` (query parameter)

    Filter by status: `active` or `paused`. Omit for both. To include archived deployments, use `include_archived` instead; the two cannot be combined.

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

## Returns

- `type BetaManagedAgentsDeployment`

  A deployment is a configured instance of an agent — it binds the agent to everything needed to run it autonomously: an environment, credentials, initial events, and an optional schedule.

  - `Type Deployment`

  - `ID string`

    Unique identifier for this deployment.

  - `Agent BetaManagedAgentsAgentReference`

    Reference to the agent this deployment runs, resolved to a concrete version.

    - `Type Agent`

    - `ID string`

    - `Version int64`

      format: int32

  - `ArchivedAt Time`

    Time the deployment was archived. Null if not archived.

    format: date-time

  - `AsyncTools BetaManagedAgentsSessionAsyncToolsUnion`

    Whether the agent can keep working and respond to messages while its tool calls run. Applies to each session created from this deployment.

    - `type BetaManagedAgentsSessionAsyncToolsEnabled`

      The agent can keep working while its tool calls run.

      - `Type Enabled`

    - `type BetaManagedAgentsSessionAsyncToolsDisabled`

      The agent waits for the results of its tool calls before resuming work.

      - `Type Disabled`

  - `CreatedAt Time`

    Time the deployment was created.

    format: date-time

  - `Description string`

    Description of what the deployment does.

  - `EnvironmentID string`

    ID of the `environment` where sessions run.

  - `InitialEvents []BetaManagedAgentsDeploymentInitialEventUnion`

    Events sent to each session immediately after creation.

    - `type BetaManagedAgentsDeploymentUserMessageEvent`

      A user message sent to the session.

      - `Type UserMessage`

      - `Content []BetaManagedAgentsDeploymentUserMessageEventContentUnion`

        Array of content blocks for the user message.

        - `type BetaManagedAgentsTextBlock`

          Regular text content.

          - `Type Text`

          - `Text string`

            The text content.

            minLength: 1

        - `type BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

          - `Type Image`

          - `Source BetaManagedAgentsImageBlockSourceUnion`

            The source of the image data.

            - `type BetaManagedAgentsBase64ImageSource`

              Base64-encoded image data.

              - `Type Base64`

              - `Data string`

                Base64-encoded image data.

                minLength: 1

              - `MediaType string`

                MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

                minLength: 1

            - `type BetaManagedAgentsURLImageSource`

              Image referenced by URL.

              - `Type URL`

              - `URL string`

                URL of the image to fetch.

                minLength: 1

            - `type BetaManagedAgentsFileImageSource`

              Image referenced by file ID.

              - `Type File`

              - `FileID string`

                ID of a previously uploaded file.

                minLength: 1

        - `type BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

          - `Type Document`

          - `Source BetaManagedAgentsDocumentBlockSourceUnion`

            The source of the document data.

            - `type BetaManagedAgentsBase64DocumentSource`

              Base64-encoded document data.

              - `Type Base64`

              - `Data string`

                Base64-encoded document data.

                minLength: 1

              - `MediaType string`

                MIME type of the document (e.g., "application/pdf").

                minLength: 1

            - `type BetaManagedAgentsPlainTextDocumentSource`

              Plain text document content.

              - `Type Text`

              - `Data string`

                The plain text content.

                minLength: 1

              - `MediaType TextPlain`

                MIME type of the text content. Must be "text/plain".

            - `type BetaManagedAgentsURLDocumentSource`

              Document referenced by URL.

              - `Type URL`

              - `URL string`

                URL of the document to fetch.

                minLength: 1

            - `type BetaManagedAgentsFileDocumentSource`

              Document referenced by file ID.

              - `Type File`

              - `FileID string`

                ID of a previously uploaded file.

                minLength: 1

          - `Context string Optional`

            Additional context about the document for the model.

          - `Title string Optional`

            The title of the document.

        - `type BetaManagedAgentsRedactedBlock`

          Placeholder for content withheld by Anthropic model policy.

          - `Type Redacted`

    - `type BetaManagedAgentsDeploymentUserDefineOutcomeEvent`

      An outcome the agent should work toward. The agent begins work on receipt.

      - `Type UserDefineOutcome`

      - `Description string`

        What the agent should produce. This is the task specification.

      - `Rubric BetaManagedAgentsDeploymentUserDefineOutcomeEventRubricUnion`

        How to grade the outcome. Text or file reference.

        - `type BetaManagedAgentsFileRubric`

          Rubric referenced by a file uploaded via the Files API.

          - `Type File`

          - `FileID string`

            ID of the rubric file.

        - `type BetaManagedAgentsTextRubric`

          Rubric content provided inline as text.

          - `Type Text`

          - `Content string`

            Rubric content. Plain text or markdown — the grader treats it as freeform text.

      - `MaxIterations int64 Optional`

        Eval→revision cycles before giving up. Default 3, max 20.

        format: int32

    - `type BetaManagedAgentsDeploymentSystemMessageEvent`

      Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt.

      - `Type SystemMessage`

      - `Content []BetaManagedAgentsSystemContentBlock`

        System content blocks to append. Text-only.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

  - `Metadata map[string]string`

    Arbitrary key-value metadata. Maximum 16 pairs.

  - `Name string`

    Human-readable name.

  - `PausedReason BetaManagedAgentsDeploymentPausedReasonUnion`

    Why the deployment is `paused`. Non-null exactly when `status` is `paused`; null otherwise.

    - `type BetaManagedAgentsManualDeploymentPausedReason`

      The caller invoked the pause endpoint on the deployment.

      - `Type Manual`

    - `type BetaManagedAgentsErrorDeploymentPausedReason`

      A scheduled fire recorded a failed run whose error auto-pauses the deployment.

      - `Type Error`

      - `Error BetaManagedAgentsDeploymentPausedReasonErrorObjectUnion`

        The failed run's error.

        - `type BetaManagedAgentsEnvironmentArchivedDeploymentPausedReasonErrorObject`

          The deployment's environment was archived.

          - `Type EnvironmentArchivedError`

        - `type BetaManagedAgentsAgentArchivedDeploymentPausedReasonErrorObject`

          The deployment's agent was archived.

          - `Type AgentArchivedError`

        - `type BetaManagedAgentsEnvironmentNotFoundDeploymentPausedReasonErrorObject`

          The deployment's environment no longer exists.

          - `Type EnvironmentNotFoundError`

        - `type BetaManagedAgentsVaultNotFoundDeploymentPausedReasonErrorObject`

          A vault referenced by the deployment no longer exists.

          - `Type VaultNotFoundError`

        - `type BetaManagedAgentsFileNotFoundDeploymentPausedReasonErrorObject`

          A file resource referenced by the deployment no longer exists.

          - `Type FileNotFoundError`

        - `type BetaManagedAgentsSessionResourceNotFoundDeploymentPausedReasonErrorObject`

          A referenced resource no longer exists and its kind was not reported.

          - `Type SessionResourceNotFoundError`

        - `type BetaManagedAgentsWorkspaceArchivedDeploymentPausedReasonErrorObject`

          The deployment's workspace was archived.

          - `Type WorkspaceArchivedError`

        - `type BetaManagedAgentsOrganizationDisabledDeploymentPausedReasonErrorObject`

          The deployment's organization is disabled.

          - `Type OrganizationDisabledError`

        - `type BetaManagedAgentsMemoryStoreArchivedDeploymentPausedReasonErrorObject`

          A memory store referenced by the deployment is archived.

          - `Type MemoryStoreArchivedError`

        - `type BetaManagedAgentsSkillNotFoundDeploymentPausedReasonErrorObject`

          A skill referenced by the deployment's agent no longer exists.

          - `Type SkillNotFoundError`

        - `type BetaManagedAgentsVaultArchivedDeploymentPausedReasonErrorObject`

          A vault referenced by the deployment is archived.

          - `Type VaultArchivedError`

        - `type BetaManagedAgentsUnknownDeploymentPausedReasonErrorObject`

          An unrecognized error auto-paused the deployment. A fallback variant; matches a run whose `error.type` is `unknown_error`.

          - `Type UnknownError`

        - `type BetaManagedAgentsSelfHostedResourcesUnsupportedDeploymentPausedReasonErrorObject`

          The deployment configures resources, but its environment is self-hosted and cannot mount them.

          - `Type SelfHostedResourcesUnsupportedError`

        - `type BetaManagedAgentsMCPEgressBlockedDeploymentPausedReasonErrorObject`

          An MCP server host used by the deployment's agent is blocked by the environment's network policy.

          - `Type MCPEgressBlockedError`

  - `Resources []BetaManagedAgentsSessionResourceConfigUnion`

    Resources attached to sessions created from this deployment. Echoes the input minus write-only credentials.

    - `type BetaManagedAgentsGitHubRepositoryResourceConfig`

      A GitHub repository mounted into each session's container. The authorization token is write-only and never returned.

      - `Type GitHubRepository`

      - `URL string`

        Github URL of the repository

      - `Checkout BetaManagedAgentsGitHubRepositoryResourceConfigCheckoutUnion Optional`

        Branch or commit to check out. Defaults to the repository's default branch.

        - `type BetaManagedAgentsBranchCheckout`

          - `Type Branch`

          - `Name string`

            Branch name to check out.

            minLength: 1, maxLength: 255

        - `type BetaManagedAgentsCommitCheckout`

          - `Type Commit`

          - `Sha string`

            Full commit SHA to check out.

            minLength: 7, maxLength: 64, pattern: ^[0-9a-fA-F]+$

      - `MountPath string Optional`

        Mount path in the container. Defaults to `/workspace/<repo-name>`.

    - `type BetaManagedAgentsFileResourceConfig`

      A file mounted into each session's container.

      - `Type File`

      - `FileID string`

        ID of a previously uploaded file.

      - `MountPath string Optional`

        Mount path in the container. Defaults to `/mnt/session/uploads/<file_id>`.

    - `type BetaManagedAgentsMemoryStoreResourceConfig`

      A memory store attached to each session created from this deployment.

      - `Type MemoryStore`

      - `MemoryStoreID string`

        The memory store ID (memstore_...). Must belong to the caller's organization and workspace.

      - `Access BetaManagedAgentsMemoryStoreResourceConfigAccess Optional`

        Access mode for the mounted store. Defaults to `read_write`. `read_only` mounts the store as a read-only filesystem.

        - `const BetaManagedAgentsMemoryStoreResourceConfigAccessReadWrite BetaManagedAgentsMemoryStoreResourceConfigAccess = "read_write"`

        - `const BetaManagedAgentsMemoryStoreResourceConfigAccessReadOnly BetaManagedAgentsMemoryStoreResourceConfigAccess = "read_only"`

      - `Instructions string Optional`

        Per-attachment guidance for the agent on how to use this store. Rendered into the memory section of the system prompt. Max 4096 chars.

  - `Schedule BetaManagedAgentsSchedule`

    Recurring cron schedule. Presence enables scheduled execution; null means manual-only. Includes computed timestamps (next fire times, last run) on the cron variant.

    - `Type Cron`

    - `Expression string`

      5-field POSIX cron expression: minute hour day-of-month month day-of-week (e.g., "0 9 * * 1-5" for weekdays at 9am). Day-of-week is 0-7 where 0 and 7 both mean Sunday. Extended cron syntax - seconds or year fields, and the special characters L, W, #, and ? - is not supported, nor are predefined shortcuts (@daily).

      minLength: 1, maxLength: 256

    - `Timezone string`

      IANA timezone identifier (e.g., "America/Los_Angeles", "UTC").

      minLength: 1

    - `LastRunAt Time Optional`

      Time the most recent scheduled run actually started. Null until one completes; preserved after the deployment is archived. Manual runs do not update this.

      format: date-time

    - `UpcomingRunsAt []Time Optional`

      Up to 5 timestamps of upcoming cron occurrences. Non-empty for active and paused deployments (reflects what the schedule would do if unpaused); empty once the deployment is archived (`archived_at` set). Each fire is offset by a small per-schedule jitter, so a run will actually start at or shortly after its listed time.

  - `Status BetaManagedAgentsDeploymentStatus`

    Computed status of the deployment: `active` or `paused`. Archived deployments report `active` with `archived_at` set.

    - `const BetaManagedAgentsDeploymentStatusActive BetaManagedAgentsDeploymentStatus = "active"`

      The deployment is active and can run sessions. Archived deployments also report this status; check `archived_at` to distinguish them.

    - `const BetaManagedAgentsDeploymentStatusPaused BetaManagedAgentsDeploymentStatus = "paused"`

      The deployment is paused. Autonomous triggers are suppressed; manual runs are still permitted.

  - `UpdatedAt Time`

    Time the deployment was last updated.

    format: date-time

  - `VaultIDs []string`

    Vault IDs supplying stored credentials for sessions created from this deployment.

  - `Budget BetaManagedAgentsBudgetLimit Optional`

    Spend ceiling stamped onto each session created from this deployment. Absent when no budget is set.

    - `Type Limit`

    - `MaxListCost BetaMonetaryAmount`

      Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

      - `Amount string`

        Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

        maxLength: 19, pattern: ^(0|[1-9]\d*)$

      - `Currency BetaCurrency`

        Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

## Example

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
	page, err := client.Beta.Deployments.List(context.TODO(), anthropic.BetaDeploymentListParams{})
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", page)
}
```

### Response (200)

```json
{
  "data": [
    {
      "id": "depl_011CZkZcDH3vPqd7xnEfwTai",
      "agent": {
        "id": "agent_011CZkYpogX7uDKUyvBTophP",
        "type": "agent",
        "version": 1
      },
      "archived_at": null,
      "async_tools": {
        "type": "disabled"
      },
      "created_at": "2026-03-15T10:00:00Z",
      "description": "Compiles yesterday's orders into a report every weekday morning.",
      "environment_id": "env_011CZkZ9X2dpNyB7HsEFoRfW",
      "initial_events": [
        {
          "content": [
            {
              "text": "Compile yesterday's orders into report.md.",
              "type": "text"
            }
          ],
          "type": "user.message"
        }
      ],
      "metadata": {},
      "name": "Daily order report",
      "paused_reason": null,
      "resources": [],
      "schedule": {
        "expression": "0 9 * * 1-5",
        "timezone": "America/Los_Angeles",
        "type": "cron",
        "last_run_at": "2026-03-16T16:00:09Z",
        "upcoming_runs_at": [
          "2026-03-17T16:00:00Z",
          "2026-03-18T16:00:00Z"
        ]
      },
      "status": "active",
      "type": "deployment",
      "updated_at": "2026-03-15T10:00:00Z",
      "vault_ids": [
        "vlt_011CZkZDLs7fYzm1hXNPeRjv"
      ],
      "budget": {
        "max_list_cost": {
          "amount": "2500",
          "currency": "USD"
        },
        "type": "limit"
      }
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```
