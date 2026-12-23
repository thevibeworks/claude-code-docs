---
title: Events
url: https://platform.claude.com/docs/en/api/go/beta/sessions/events
---

# Events

See the [Amazon Bedrock version](/docs/en/api/go/beta/bedrock/sessions/events.md) of this page.

## List Events

`client.Beta.Sessions.Events.List(ctx, sessionID, params) (*PageCursor[BetaManagedAgentsSessionEventUnion], error)`

**GET** `/v1/sessions/{session_id}/events`

List Events

### Parameters

- `sessionID string` (path parameter)

- `params BetaSessionEventListParams`

  - `CreatedAtGt param.Opt[Time] Optional` (query parameter)

    Return events created after this time (exclusive). Compared against the event's `processed_at` value.

    format: date-time

  - `CreatedAtGte param.Opt[Time] Optional` (query parameter)

    Return events created at or after this time (inclusive). Compared against the event's `processed_at` value.

    format: date-time

  - `CreatedAtLt param.Opt[Time] Optional` (query parameter)

    Return events created before this time (exclusive). Compared against the event's `processed_at` value.

    format: date-time

  - `CreatedAtLte param.Opt[Time] Optional` (query parameter)

    Return events created at or before this time (inclusive). Compared against the event's `processed_at` value.

    format: date-time

  - `Limit param.Opt[int64] Optional` (query parameter)

    format: int32

  - `Order BetaSessionEventListParamsOrder Optional` (query parameter)

    Sort direction for results, ordered by the event's `processed_at`. Defaults to `asc` (chronological).

    - `const BetaSessionEventListParamsOrderAsc BetaSessionEventListParamsOrder = "asc"`

    - `const BetaSessionEventListParamsOrderDesc BetaSessionEventListParamsOrder = "desc"`

  - `Page param.Opt[string] Optional` (query parameter)

    Opaque pagination cursor from a previous response's `next_page`.

  - `Types []BetaManagedAgentsSessionEventType Optional` (query parameter)

    Filter by event type. Values match the `type` field on returned events (for example, `user.message` or `agent.tool_use`). Omit to return all event types.

    - `const BetaManagedAgentsSessionEventTypeUserMessage BetaManagedAgentsSessionEventType = "user.message"`

    - `const BetaManagedAgentsSessionEventTypeUserInterrupt BetaManagedAgentsSessionEventType = "user.interrupt"`

    - `const BetaManagedAgentsSessionEventTypeUserToolConfirmation BetaManagedAgentsSessionEventType = "user.tool_confirmation"`

    - `const BetaManagedAgentsSessionEventTypeUserCustomToolResult BetaManagedAgentsSessionEventType = "user.custom_tool_result"`

    - `const BetaManagedAgentsSessionEventTypeAgentCustomToolUse BetaManagedAgentsSessionEventType = "agent.custom_tool_use"`

    - `const BetaManagedAgentsSessionEventTypeAgentMessage BetaManagedAgentsSessionEventType = "agent.message"`

    - `const BetaManagedAgentsSessionEventTypeAgentThinking BetaManagedAgentsSessionEventType = "agent.thinking"`

    - `const BetaManagedAgentsSessionEventTypeAgentMCPToolUse BetaManagedAgentsSessionEventType = "agent.mcp_tool_use"`

    - `const BetaManagedAgentsSessionEventTypeAgentMCPToolResult BetaManagedAgentsSessionEventType = "agent.mcp_tool_result"`

    - `const BetaManagedAgentsSessionEventTypeAgentToolUse BetaManagedAgentsSessionEventType = "agent.tool_use"`

    - `const BetaManagedAgentsSessionEventTypeAgentToolResult BetaManagedAgentsSessionEventType = "agent.tool_result"`

    - `const BetaManagedAgentsSessionEventTypeAgentThreadMessageReceived BetaManagedAgentsSessionEventType = "agent.thread_message_received"`

    - `const BetaManagedAgentsSessionEventTypeAgentThreadMessageSent BetaManagedAgentsSessionEventType = "agent.thread_message_sent"`

    - `const BetaManagedAgentsSessionEventTypeAgentThreadContextCompacted BetaManagedAgentsSessionEventType = "agent.thread_context_compacted"`

    - `const BetaManagedAgentsSessionEventTypeSessionError BetaManagedAgentsSessionEventType = "session.error"`

    - `const BetaManagedAgentsSessionEventTypeSessionStatusRescheduled BetaManagedAgentsSessionEventType = "session.status_rescheduled"`

    - `const BetaManagedAgentsSessionEventTypeSessionStatusRunning BetaManagedAgentsSessionEventType = "session.status_running"`

    - `const BetaManagedAgentsSessionEventTypeSessionStatusIdle BetaManagedAgentsSessionEventType = "session.status_idle"`

    - `const BetaManagedAgentsSessionEventTypeSessionStatusTerminated BetaManagedAgentsSessionEventType = "session.status_terminated"`

    - `const BetaManagedAgentsSessionEventTypeSessionThreadCreated BetaManagedAgentsSessionEventType = "session.thread_created"`

    - `const BetaManagedAgentsSessionEventTypeSpanOutcomeEvaluationStart BetaManagedAgentsSessionEventType = "span.outcome_evaluation_start"`

    - `const BetaManagedAgentsSessionEventTypeSpanOutcomeEvaluationEnd BetaManagedAgentsSessionEventType = "span.outcome_evaluation_end"`

    - `const BetaManagedAgentsSessionEventTypeSpanModelRequestStart BetaManagedAgentsSessionEventType = "span.model_request_start"`

    - `const BetaManagedAgentsSessionEventTypeSpanModelRequestEnd BetaManagedAgentsSessionEventType = "span.model_request_end"`

    - `const BetaManagedAgentsSessionEventTypeSpanOutcomeEvaluationOngoing BetaManagedAgentsSessionEventType = "span.outcome_evaluation_ongoing"`

    - `const BetaManagedAgentsSessionEventTypeUserDefineOutcome BetaManagedAgentsSessionEventType = "user.define_outcome"`

    - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusRunning BetaManagedAgentsSessionEventType = "session.thread_status_running"`

    - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusIdle BetaManagedAgentsSessionEventType = "session.thread_status_idle"`

    - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusTerminated BetaManagedAgentsSessionEventType = "session.thread_status_terminated"`

    - `const BetaManagedAgentsSessionEventTypeUserToolResult BetaManagedAgentsSessionEventType = "user.tool_result"`

    - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusRescheduled BetaManagedAgentsSessionEventType = "session.thread_status_rescheduled"`

    - `const BetaManagedAgentsSessionEventTypeSessionUpdated BetaManagedAgentsSessionEventType = "session.updated"`

    - `const BetaManagedAgentsSessionEventTypeSystemMessage BetaManagedAgentsSessionEventType = "system.message"`

    - `const BetaManagedAgentsSessionEventTypeSessionUsage BetaManagedAgentsSessionEventType = "session.usage"`

    - `const BetaManagedAgentsSessionEventTypeWorkflowRunCreated BetaManagedAgentsSessionEventType = "workflow_run.created"`

    - `const BetaManagedAgentsSessionEventTypeWorkflowRunStatusRunning BetaManagedAgentsSessionEventType = "workflow_run.status_running"`

    - `const BetaManagedAgentsSessionEventTypeWorkflowRunStatusIdle BetaManagedAgentsSessionEventType = "workflow_run.status_idle"`

    - `const BetaManagedAgentsSessionEventTypeWorkflowRunStatusEnded BetaManagedAgentsSessionEventType = "workflow_run.status_ended"`

    - `const BetaManagedAgentsSessionEventTypeWorkflowRunError BetaManagedAgentsSessionEventType = "workflow_run.error"`

    - `const BetaManagedAgentsSessionEventTypeWorkflowRunPhaseStarted BetaManagedAgentsSessionEventType = "workflow_run.phase_started"`

    - `const BetaManagedAgentsSessionEventTypeWorkflowRunPhaseEnded BetaManagedAgentsSessionEventType = "workflow_run.phase_ended"`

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

    - `const AnthropicBetaMCPClient2026_11_21 AnthropicBeta = "mcp-client-2026-11-21"`

    - `const AnthropicBetaPlatformEFSAttestation2026_11_05 AnthropicBeta = "platform-efs-attestation-2026-11-05"`

    - `const AnthropicBetaResumption2026_10_08 AnthropicBeta = "resumption-2026-10-08"`

    - `const AnthropicBetaThinkingDisplayTitles2026_12_01 AnthropicBeta = "thinking-display-titles-2026-12-01"`

    - `const AnthropicBetaUserProfilesBilling2026_10_01 AnthropicBeta = "user-profiles-billing-2026-10-01"`

  - `WorkspaceID param.Opt[string] Optional` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `type BetaManagedAgentsSessionEventUnion interface{…}`

  Union type for all event types in a session.

  - `type BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `Type UserMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsUserMessageEventContentUnion`

      Array of content blocks comprising the user message.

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

    - `ProcessedAt Time Optional`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `type BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `Type UserInterrupt`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time Optional`

      Timestamp when the interrupt was processed.

      format: date-time

    - `SessionThreadID string Optional`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `type BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `Type UserToolConfirmation`

    - `ID string`

      Unique identifier for this event.

    - `Result BetaManagedAgentsUserToolConfirmationEventResult`

      The confirmation result: 'allow' or 'deny'.

      - `const BetaManagedAgentsUserToolConfirmationEventResultAllow BetaManagedAgentsUserToolConfirmationEventResult = "allow"`

      - `const BetaManagedAgentsUserToolConfirmationEventResultDeny BetaManagedAgentsUserToolConfirmationEventResult = "deny"`

    - `ToolUseID string`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `DenyMessage string Optional`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `ProcessedAt Time Optional`

      Timestamp when the confirmation was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `Type UserCustomToolResult`

    - `ID string`

      Unique identifier for this event.

    - `CustomToolUseID string`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `Content []BetaManagedAgentsUserCustomToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `Type SearchResult`

        - `Citations BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `Enabled bool`

            Whether citations are enabled for this search result.

        - `Content []BetaManagedAgentsSearchResultContent`

          Array of text content blocks from the search result.

          - `Type Text`

          - `Text string`

            The text content.

            minLength: 1

        - `Source string`

          The URL source of the search result.

          minLength: 1

        - `Title string`

          The title of the search result.

          minLength: 1

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `Type AgentCustomToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the custom tool being called.

    - `ProcessedAt Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `Type AlwaysAllow`

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `Type AlwaysAsk`

      - `type BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `Type Auto`

        - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

          The server's judgement for this invocation.

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `Type Allow`

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `Type Ask`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `Type Deny`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `Type AgentMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentMessageEventContentUnion`

      Array of text blocks comprising the agent response.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when this response was generated.

      format: date-time

  - `type BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `Type AgentThinking`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `type BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `Type AgentMCPToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `MCPServerName string`

      Name of the MCP server providing the tool.

    - `Name string`

      Name of the MCP tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `Type AgentMCPToolResult`

    - `ID string`

      Unique identifier for this event.

    - `MCPToolUseID string`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Content []BetaManagedAgentsAgentMCPToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `Type AgentToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the agent tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `Type AgentToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to.

    - `Content []BetaManagedAgentsAgentToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `Type AgentThreadMessageReceived`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageReceivedEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `FromSessionThreadID string`

      Public `sthr_` ID of the thread that sent the message.

    - `ProcessedAt Time`

      Timestamp when the message was received.

      format: date-time

    - `FromAgentName string Optional`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `type BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `Type AgentThreadMessageSent`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageSentEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when the message was sent.

      format: date-time

    - `ToSessionThreadID string`

      Public `sthr_` ID of the thread the message was sent to.

    - `ToAgentName string Optional`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `type BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `Type AgentThreadContextCompacted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when compaction was processed.

      format: date-time

  - `type BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `Type SessionError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsSessionErrorEventErrorUnion`

      - `type BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `Type UnknownError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsUnknownErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `Type Retrying`

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `Type Exhausted`

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `Type Terminal`

      - `type BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `Type ModelOverloadedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelOverloadedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `Type ModelRateLimitedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRateLimitedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `Type ModelRequestFailedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRequestFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `Type MCPConnectionFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed to connect.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPConnectionFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `Type MCPAuthenticationFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed authentication.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPAuthenticationFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `Type BillingError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsBillingErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `Type CredentialHostUnreachableError`

        - `CredentialID string`

          ID of the affected credential.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCredentialHostUnreachableErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `VaultID string`

          ID of the vault containing the affected credential.

      - `type BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type ToolUseLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsToolUseLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type CompactionLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCompactionLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `Type RepositoryAuthenticationError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryAuthenticationErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `Type RepositoryForbiddenError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryForbiddenErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `Type RepositoryNotFoundError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `Type RepositoryCheckoutError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCheckoutErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `Type RepositoryCloneError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCloneErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `Type MediaDownloadFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaDownloadFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `Type MediaProcessingFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaProcessingFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `Type ImageDimensionsTooLargeError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsImageDimensionsTooLargeErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `Type FileNotFoundError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsFileNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `Type MediaRejectedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaRejectedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `ProcessedAt Time`

      Timestamp when the error occurred.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `Type SessionStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `Type SessionStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `Type SessionStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `Type Refusal`

      - `Category BetaManagedAgentsSessionRefusalStopDetailsCategory`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCyber BetaManagedAgentsSessionRefusalStopDetailsCategory = "cyber"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryBio BetaManagedAgentsSessionRefusalStopDetailsCategory = "bio"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryFrontierLLM BetaManagedAgentsSessionRefusalStopDetailsCategory = "frontier_llm"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryReasoningExtraction BetaManagedAgentsSessionRefusalStopDetailsCategory = "reasoning_extraction"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryGeneralHarms BetaManagedAgentsSessionRefusalStopDetailsCategory = "general_harms"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCryptanalysis BetaManagedAgentsSessionRefusalStopDetailsCategory = "cryptanalysis"`

      - `Explanation string`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `StopReason BetaManagedAgentsSessionStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `Type EndTurn`

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `Type RequiresAction`

        - `EventIDs []string`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `Type RetriesExhausted`

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `Type BudgetReached`

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `Type Refusal`

  - `type BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `Type SessionStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `Type SessionThreadCreated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the callable agent the thread runs.

    - `ProcessedAt Time`

      Timestamp when the thread was created.

      format: date-time

    - `SessionThreadID string`

      Public `sthr_` ID of the newly created thread.

    - `WorkflowRunID string`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `type BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `Type SpanOutcomeEvaluationStart`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `Type SpanOutcomeEvaluationEnd`

    - `ID string`

      Unique identifier for this event.

    - `Explanation string`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeEvaluationStartID string`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `Result string`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `Usage BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `CacheCreationInputTokens int64`

        Tokens used to create prompt cache in this request.

        format: int32

      - `CacheReadInputTokens int64`

        Tokens read from prompt cache in this request.

        format: int32

      - `InputTokens int64`

        Input tokens consumed by this request.

        format: int32

      - `OutputTokens int64`

        Output tokens generated by this request.

        format: int32

      - `Speed BetaManagedAgentsSpanModelUsageSpeed Optional`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `const BetaManagedAgentsSpanModelUsageSpeedStandard BetaManagedAgentsSpanModelUsageSpeed = "standard"`

        - `const BetaManagedAgentsSpanModelUsageSpeedFast BetaManagedAgentsSpanModelUsageSpeed = "fast"`

  - `type BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `Type SpanModelRequestStart`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the model request started.

      format: date-time

  - `type BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `Type SpanModelRequestEnd`

    - `ID string`

      Unique identifier for this event.

    - `IsError bool`

      Whether the model request resulted in an error.

    - `ModelRequestStartID string`

      The id of the corresponding `span.model_request_start` event.

    - `ModelUsage BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `ProcessedAt Time`

      Timestamp when the model request completed.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `Type SpanOutcomeEvaluationOngoing`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `type BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `Type UserDefineOutcome`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      What the agent should produce. Copied from the input event.

    - `MaxIterations int64`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `OutcomeID string`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `ProcessedAt Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `Rubric BetaManagedAgentsUserDefineOutcomeEventRubricUnion`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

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

  - `type BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `Type SessionDeleted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the session was deleted.

      format: date-time

  - `type BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that started running.

  - `type BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that went idle.

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `StopReason BetaManagedAgentsSessionThreadStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `type BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that terminated.

  - `type BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `Type UserToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `Content []BetaManagedAgentsUserToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that is retrying.

  - `type BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `Type SessionUpdated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the update was applied.

      format: date-time

    - `Agent BetaManagedAgentsSessionAgent Optional`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `Type Agent`

      - `ID string`

      - `Description string`

      - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `type BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `Type AWSRole`

          - `RoleARN string`

            The IAM role's ARN.

        - `type BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `Type ServiceAccount`

      - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

        - `Type URL`

        - `Name string`

        - `URL string`

      - `Model BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `ID BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `const BetaManagedAgentsModelClaudeOpus5_6 BetaManagedAgentsModel = "claude-opus-5-6"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeSonnet5_6 BetaManagedAgentsModel = "claude-sonnet-5-6"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5_2 BetaManagedAgentsModel = "claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `const BetaManagedAgentsModelClaudeHaiku5_5 BetaManagedAgentsModel = "claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `const BetaManagedAgentsModelClaudeSonnet5_5 BetaManagedAgentsModel = "claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeOpus5_5 BetaManagedAgentsModel = "claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeFable5_1 BetaManagedAgentsModel = "claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `const BetaManagedAgentsModelClaudeSonnet5 BetaManagedAgentsModel = "claude-sonnet-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5 BetaManagedAgentsModel = "claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `const BetaManagedAgentsModelClaudeOpus5 BetaManagedAgentsModel = "claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_8 BetaManagedAgentsModel = "claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_7 BetaManagedAgentsModel = "claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_6 BetaManagedAgentsModel = "claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeSonnet4_6 BetaManagedAgentsModel = "claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `const BetaManagedAgentsModelClaudeHaiku4_5 BetaManagedAgentsModel = "claude-haiku-4-5"`

          - `const BetaManagedAgentsModelClaudeHaiku4_5_20251001 BetaManagedAgentsModel = "claude-haiku-4-5-20251001"`

          - `const BetaManagedAgentsModelClaudeOpus4_5 BetaManagedAgentsModel = "claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_5_20251101 BetaManagedAgentsModel = "claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `Effort BetaManagedAgentsModelConfigEffortUnion Optional`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `type BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `Type Low`

          - `type BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `Type Medium`

          - `type BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `Type High`

          - `type BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `Type Xhigh`

          - `type BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `Type Max`

        - `InferenceGeo string Optional`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `Speed BetaManagedAgentsModelConfigSpeed Optional`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `const BetaManagedAgentsModelConfigSpeedStandard BetaManagedAgentsModelConfigSpeed = "standard"`

          - `const BetaManagedAgentsModelConfigSpeedFast BetaManagedAgentsModelConfigSpeed = "fast"`

      - `Multiagent BetaManagedAgentsSessionMultiagentUnion`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `type BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `Type Coordinator`

          - `Agents []BetaManagedAgentsSessionMultiagentCoordinatorAgentUnion`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `type BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `Type Agent`

              - `ID string`

              - `Description string`

              - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Type URL`

                - `Name string`

                - `URL string`

              - `Model BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `Name string`

              - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `type BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `Type Anthropic`

                  - `SkillID string`

                  - `Version string`

                - `type BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `Type Custom`

                  - `SkillID string`

                  - `Version string`

              - `System string`

              - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `type BetaManagedAgentsAgentToolset20260401`

                  - `Type AgentToolset20260401`

                  - `Configs []BetaManagedAgentsAgentToolConfigUnion`

                    - `type BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `Type Bash`

                      - `Enabled bool`

                      - `Name Bash`

                      - `PermissionPolicy BetaManagedAgentsBashToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `Type AlwaysAllow`

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `Type AlwaysAsk`

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `Type Auto`

                    - `type BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `Type Edit`

                      - `Enabled bool`

                      - `Name Edit`

                      - `PermissionPolicy BetaManagedAgentsEditToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `Type Read`

                      - `Enabled bool`

                      - `Name Read`

                      - `PermissionPolicy BetaManagedAgentsReadToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `Type Write`

                      - `Enabled bool`

                      - `Name Write`

                      - `PermissionPolicy BetaManagedAgentsWriteToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `Type Glob`

                      - `Enabled bool`

                      - `Name Glob`

                      - `PermissionPolicy BetaManagedAgentsGlobToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `Type Grep`

                      - `Enabled bool`

                      - `Name Grep`

                      - `PermissionPolicy BetaManagedAgentsGrepToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `Type WebFetch`

                      - `Enabled bool`

                      - `Name WebFetch`

                      - `PermissionPolicy BetaManagedAgentsWebFetchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `URLSources BetaManagedAgentsWebFetchURLSources`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `ClientToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `Type All`

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `Type None`

                          - `type BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `Type Only`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `type BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `Type Except`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `ServerToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `UserInput BetaManagedAgentsWebFetchURLSourceUserInputUnion`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `MaxContentTokens int64 Optional`

                        format: int32

                    - `type BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `Type WebSearch`

                      - `Enabled bool`

                      - `Name WebSearch`

                      - `PermissionPolicy BetaManagedAgentsWebSearchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `UserLocation BetaManagedAgentsUserLocation Optional`

                        Approximate user location for search result localization.

                        - `Type Approximate`

                          Location precision. Only "approximate" is supported.

                        - `City string Optional`

                          City name.

                          minLength: 1, maxLength: 255

                        - `Country string Optional`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `Region string Optional`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `Timezone string Optional`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `DefaultConfig BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsAgentToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `type BetaManagedAgentsMCPToolset`

                  - `Type MCPToolset`

                  - `Configs []BetaManagedAgentsMCPToolConfig`

                    - `Enabled bool`

                    - `Name string`

                    - `PermissionPolicy BetaManagedAgentsMCPToolConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `DefaultConfig BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsMCPToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `MCPServerName string`

                - `type BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `Type Custom`

                  - `Description string`

                  - `InputSchema BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `Type Object`

                    - `Properties map[string]any Optional`

                    - `Required []string Optional`

                  - `Name string`

                  - `PermissionPolicy BetaManagedAgentsCustomToolPermissionPolicyUnion Optional`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `type BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `type BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `type BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `Version int64`

                format: int32

            - `type BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `Type Advisor`

              - `Model string`

                The advisor model id.

        - `type BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `Type Multiagent20261001`

          - `Advisor BetaManagedAgentsMultiagentAdvisorUnion`

            Whether the session's primary thread can consult an advisor model.

            - `type BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `Type Enabled`

              - `Model string`

                The advisor model id.

            - `type BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `Type Disabled`

          - `Subagents BetaManagedAgentsSessionMultiagentSubagentsUnion`

            Whether the agent can spawn session threads.

            - `type BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `type BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `Type Enabled`

                - `type BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `Type Disabled`

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `Type Disabled`

          - `Workflows BetaManagedAgentsSessionMultiagentWorkflowsUnion`

            Whether the agent can start workflow runs.

            - `type BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether a run's plan can define inline agents, which are not saved.

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `Type Disabled`

      - `Name string`

      - `Skills []BetaManagedAgentsSessionAgentSkillUnion`

        - `type BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `type BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `System string`

      - `Tools []BetaManagedAgentsSessionAgentToolUnion`

        - `type BetaManagedAgentsAgentToolset20260401`

        - `type BetaManagedAgentsMCPToolset`

        - `type BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `Version int64`

        format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `Type Limit`

      - `MaxListCost BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `Amount string`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `Currency BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `Metadata map[string]string Optional`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `Title string Optional`

      The session's new title. Present only when the update changed it.

  - `type BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `Type SystemMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsSystemContentBlock`

      System content blocks. Text-only.

      - `Type Text`

      - `Text string`

        The text content.

        minLength: 1

    - `ProcessedAt Time Optional`

      Timestamp when this system message was processed.

      format: date-time

  - `type BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `Type SessionUsage`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `Usage BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `ActiveSeconds float64 Optional`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `CacheCreation BetaManagedAgentsCacheCreationUsage Optional`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `Ephemeral1hInputTokens int64 Optional`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `Ephemeral5mInputTokens int64 Optional`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `CacheReadInputTokens int64 Optional`

        Total tokens read from prompt cache.

        format: int64

      - `InputTokens int64 Optional`

        Total input tokens consumed across all turns.

        format: int64

      - `ListCost BetaMonetaryAmount Optional`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `OutputTokens int64 Optional`

        Total output tokens generated across all turns.

        format: int64

      - `ServerToolUse BetaManagedAgentsServerToolUsage Optional`

        Cumulative server-executed tool usage across all turns.

        - `WebFetchRequests int64 Optional`

          Number of server-executed web fetch requests.

          format: int32

        - `WebSearchRequests int64 Optional`

          Number of server-executed web search requests.

          format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `type BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `Type WorkflowRunCreated`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `Name string`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `Phases []BetaManagedAgentsWorkflowRunPhase`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `ID string`

        Unique identifier for the phase.

      - `Description string`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `Name string`

        Name that the agent gave the phase, passed on as written.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `Type WorkflowRunStatusEnded`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Result BetaManagedAgentsWorkflowRunResultUnion`

      How the run ended.

      - `type BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `Type Completed`

      - `type BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `Type Error`

        - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

          Why the run did not finish.

          - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `Type TimeoutError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `Type ProgramError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `Type UnknownError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `Type ThreadLimitError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `Type MaxWorkflowRunsError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `Type Stopped`

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `Type WorkflowRunPhaseStarted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `Type WorkflowRunPhaseEnded`

    - `ID string`

      Unique identifier for this event.

    - `PhaseStartedID string`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `Type WorkflowRunStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `Type WorkflowRunStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `Type WorkflowRunError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

      Why the run did not finish, or was not created.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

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
	page, err := client.Beta.Sessions.Events.List(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventListParams{},
	)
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
      "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
      "content": [
        {
          "text": "Where is my order #1234?",
          "type": "text"
        }
      ],
      "type": "user.message",
      "processed_at": "2026-03-15T10:00:00Z"
    },
    {
      "id": "sevt_011CZkZHPq1jCdq5mbRTjiVn",
      "content": [
        {
          "text": "Let me look up order #1234 for you.",
          "type": "text"
        }
      ],
      "processed_at": "2026-03-15T10:00:00Z",
      "type": "agent.message"
    }
  ],
  "next_page": "page_MjAyNS0wNS0xNFQwMDowMDowMFo="
}
```

### Example (Claude Platform on AWS)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/aws"
)

func main() {
	client, err := aws.NewClient(context.TODO(), aws.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	page, err := client.Beta.Sessions.Events.List(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventListParams{},
	)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", page)
}
```

### Example (Google Cloud, Anthropic managed)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/googlecloud"
)

func main() {
	client, err := googlecloud.NewClient(context.TODO(), googlecloud.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	page, err := client.Beta.Sessions.Events.List(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventListParams{},
	)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", page)
}
```

## Send Events

`client.Beta.Sessions.Events.Send(ctx, sessionID, params) (*BetaManagedAgentsSendSessionEvents, error)`

**POST** `/v1/sessions/{session_id}/events`

Send Events

### Parameters

- `sessionID string` (path parameter)

- `params BetaSessionEventSendParams`

  - `Events []BetaManagedAgentsEventParamsUnion`

    Events to send to the `session`.

    - `type BetaManagedAgentsUserMessageEventParams`

      Parameters for sending a user message to the session.

      - `Type UserMessage`

      - `Content []BetaManagedAgentsUserMessageEventParamsContentUnion`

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

    - `type BetaManagedAgentsUserInterruptEventParams`

      Parameters for sending an interrupt to pause the agent.

      - `Type UserInterrupt`

      - `SessionThreadID string Optional`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

    - `type BetaManagedAgentsUserToolConfirmationEventParams`

      Parameters for confirming or denying a tool execution request.

      - `Type UserToolConfirmation`

      - `Result BetaManagedAgentsUserToolConfirmationEventParamsResult`

        The confirmation result: 'allow' or 'deny'.

        - `const BetaManagedAgentsUserToolConfirmationEventParamsResultAllow BetaManagedAgentsUserToolConfirmationEventParamsResult = "allow"`

        - `const BetaManagedAgentsUserToolConfirmationEventParamsResultDeny BetaManagedAgentsUserToolConfirmationEventParamsResult = "deny"`

      - `ToolUseID string`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

        minLength: 1, maxLength: 128

      - `DenyMessage string Optional`

        Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

        maxLength: 10000

    - `type BetaManagedAgentsUserCustomToolResultEventParams`

      Parameters for providing the result of a custom tool execution.

      - `Type UserCustomToolResult`

      - `CustomToolUseID string`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

        minLength: 1, maxLength: 128

      - `Content []BetaManagedAgentsUserCustomToolResultEventParamsContentUnion Optional`

        The result content returned by the tool.

        - `type BetaManagedAgentsTextBlock`

          Regular text content.

        - `type BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `type BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

          - `Type SearchResult`

          - `Citations BetaManagedAgentsSearchResultCitations`

            Citation settings for this search result.

            - `Enabled bool`

              Whether citations are enabled for this search result.

          - `Content []BetaManagedAgentsSearchResultContent`

            Array of text content blocks from the search result.

            - `Type Text`

            - `Text string`

              The text content.

              minLength: 1

          - `Source string`

            The URL source of the search result.

            minLength: 1

          - `Title string`

            The title of the search result.

            minLength: 1

      - `IsError bool Optional`

        Whether the tool execution resulted in an error.

    - `type BetaManagedAgentsUserDefineOutcomeEventParams`

      Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

      - `Type UserDefineOutcome`

      - `Description string`

        What the agent should produce. This is the task specification.

      - `Rubric BetaManagedAgentsUserDefineOutcomeEventParamsRubricUnion`

        How to grade the outcome. Text or file reference.

        - `type BetaManagedAgentsFileRubricParams`

          Rubric referenced by a file uploaded via the Files API.

          - `Type File`

          - `FileID string`

            ID of the rubric file.

        - `type BetaManagedAgentsTextRubricParams`

          Rubric content provided inline as text.

          - `Type Text`

          - `Content string`

            Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

            maxLength: 262144

      - `MaxIterations int64 Optional`

        Eval→revision cycles before giving up. Default 3, max 20.

        format: int32

    - `type BetaManagedAgentsUserToolResultEventParams`

      Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

      - `Type UserToolResult`

      - `ToolUseID string`

        The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

        minLength: 1, maxLength: 128

      - `Content []BetaManagedAgentsUserToolResultEventParamsContentUnion Optional`

        The result content returned by the tool.

        - `type BetaManagedAgentsTextBlock`

          Regular text content.

        - `type BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `type BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

      - `IsError bool Optional`

        Whether the tool execution resulted in an error.

    - `type BetaManagedAgentsSystemMessageEventParams`

      Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

      - `Type SystemMessage`

      - `Content []BetaManagedAgentsSystemContentBlockParam`

        System content blocks to append. Text-only.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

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

    - `const AnthropicBetaMCPClient2026_11_21 AnthropicBeta = "mcp-client-2026-11-21"`

    - `const AnthropicBetaPlatformEFSAttestation2026_11_05 AnthropicBeta = "platform-efs-attestation-2026-11-05"`

    - `const AnthropicBetaResumption2026_10_08 AnthropicBeta = "resumption-2026-10-08"`

    - `const AnthropicBetaThinkingDisplayTitles2026_12_01 AnthropicBeta = "thinking-display-titles-2026-12-01"`

    - `const AnthropicBetaUserProfilesBilling2026_10_01 AnthropicBeta = "user-profiles-billing-2026-10-01"`

  - `WorkspaceID param.Opt[string] Optional` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `type BetaManagedAgentsSendSessionEvents`

  Events that were successfully sent to the session.

  - `Data []BetaManagedAgentsSendSessionEventsDataUnion Optional`

    Sent events

    - `type BetaManagedAgentsUserMessageEvent`

      A user message event in the session conversation.

      - `Type UserMessage`

      - `ID string`

        Unique identifier for this event.

      - `Content []BetaManagedAgentsUserMessageEventContentUnion`

        Array of content blocks comprising the user message.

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

      - `ProcessedAt Time Optional`

        Timestamp when the agent finished processing this message.

        format: date-time

    - `type BetaManagedAgentsUserInterruptEvent`

      An interrupt event that pauses agent execution and returns control to the user.

      - `Type UserInterrupt`

      - `ID string`

        Unique identifier for this event.

      - `ProcessedAt Time Optional`

        Timestamp when the interrupt was processed.

        format: date-time

      - `SessionThreadID string Optional`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

    - `type BetaManagedAgentsUserToolConfirmationEvent`

      A tool confirmation event that approves or denies a pending tool execution.

      - `Type UserToolConfirmation`

      - `ID string`

        Unique identifier for this event.

      - `Result BetaManagedAgentsUserToolConfirmationEventResult`

        The confirmation result: 'allow' or 'deny'.

        - `const BetaManagedAgentsUserToolConfirmationEventResultAllow BetaManagedAgentsUserToolConfirmationEventResult = "allow"`

        - `const BetaManagedAgentsUserToolConfirmationEventResultDeny BetaManagedAgentsUserToolConfirmationEventResult = "deny"`

      - `ToolUseID string`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `DenyMessage string Optional`

        Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

        maxLength: 10000

      - `ProcessedAt Time Optional`

        Timestamp when the confirmation was processed.

        format: date-time

      - `SessionThreadID string Optional`

        Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

    - `type BetaManagedAgentsUserCustomToolResultEvent`

      Event sent by the client providing the result of a custom tool execution.

      - `Type UserCustomToolResult`

      - `ID string`

        Unique identifier for this event.

      - `CustomToolUseID string`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `Content []BetaManagedAgentsUserCustomToolResultEventContentUnion Optional`

        The result content returned by the tool.

        - `type BetaManagedAgentsTextBlock`

          Regular text content.

        - `type BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `type BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

          - `Type SearchResult`

          - `Citations BetaManagedAgentsSearchResultCitations`

            Citation settings for this search result.

            - `Enabled bool`

              Whether citations are enabled for this search result.

          - `Content []BetaManagedAgentsSearchResultContent`

            Array of text content blocks from the search result.

            - `Type Text`

            - `Text string`

              The text content.

              minLength: 1

          - `Source string`

            The URL source of the search result.

            minLength: 1

          - `Title string`

            The title of the search result.

            minLength: 1

      - `IsError bool Optional`

        Whether the tool execution resulted in an error.

      - `ProcessedAt Time Optional`

        Timestamp when this result was processed.

        format: date-time

      - `SessionThreadID string Optional`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `type BetaManagedAgentsUserDefineOutcomeEvent`

      Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

      - `Type UserDefineOutcome`

      - `ID string`

        Unique identifier for this event.

      - `Description string`

        What the agent should produce. Copied from the input event.

      - `MaxIterations int64`

        Evaluate-then-revise cycles before giving up. Default 3, max 20.

        format: int32

      - `OutcomeID string`

        Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

      - `ProcessedAt Time`

        Timestamp when the outcome was accepted.

        format: date-time

      - `Rubric BetaManagedAgentsUserDefineOutcomeEventRubricUnion`

        How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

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

    - `type BetaManagedAgentsUserToolResultEvent`

      Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

      - `Type UserToolResult`

      - `ID string`

        Unique identifier for this event.

      - `ToolUseID string`

        The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      - `Content []BetaManagedAgentsUserToolResultEventContentUnion Optional`

        The result content returned by the tool.

        - `type BetaManagedAgentsTextBlock`

          Regular text content.

        - `type BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `type BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

      - `IsError bool Optional`

        Whether the tool execution resulted in an error.

      - `ProcessedAt Time Optional`

        Timestamp when this result was processed.

        format: date-time

      - `SessionThreadID string Optional`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `type BetaManagedAgentsSystemMessageEvent`

      A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

      - `Type SystemMessage`

      - `ID string`

        Unique identifier for this event.

      - `Content []BetaManagedAgentsSystemContentBlock`

        System content blocks. Text-only.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

      - `ProcessedAt Time Optional`

        Timestamp when this system message was processed.

        format: date-time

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
	betaManagedAgentsSendSessionEvents, err := client.Beta.Sessions.Events.Send(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventSendParams{
			Events: []anthropic.BetaManagedAgentsEventParamsUnion{{
				OfUserMessage: &anthropic.BetaManagedAgentsUserMessageEventParams{
					Content: []anthropic.BetaManagedAgentsUserMessageEventParamsContentUnion{{
						OfText: &anthropic.BetaManagedAgentsTextBlockParam{
							Text: "Where is my order #1234?",
						},
					}},
				},
			}},
		},
	)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaManagedAgentsSendSessionEvents.Data)
}
```

#### Response (200)

```json
{
  "data": [
    {
      "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
      "content": [
        {
          "text": "Where is my order #1234?",
          "type": "text"
        }
      ],
      "type": "user.message",
      "processed_at": "2026-03-15T10:00:00Z"
    }
  ]
}
```

### Example (Claude Platform on AWS)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/aws"
)

func main() {
	client, err := aws.NewClient(context.TODO(), aws.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	betaManagedAgentsSendSessionEvents, err := client.Beta.Sessions.Events.Send(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventSendParams{
			Events: []anthropic.BetaManagedAgentsEventParamsUnion{{
				OfUserMessage: &anthropic.BetaManagedAgentsUserMessageEventParams{
					Content: []anthropic.BetaManagedAgentsUserMessageEventParamsContentUnion{{
						OfText: &anthropic.BetaManagedAgentsTextBlockParam{
							Text: "Where is my order #1234?",
						},
					}},
				},
			}},
		},
	)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaManagedAgentsSendSessionEvents.Data)
}
```

### Example (Google Cloud, Anthropic managed)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/googlecloud"
)

func main() {
	client, err := googlecloud.NewClient(context.TODO(), googlecloud.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	betaManagedAgentsSendSessionEvents, err := client.Beta.Sessions.Events.Send(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventSendParams{
			Events: []anthropic.BetaManagedAgentsEventParamsUnion{{
				OfUserMessage: &anthropic.BetaManagedAgentsUserMessageEventParams{
					Content: []anthropic.BetaManagedAgentsUserMessageEventParamsContentUnion{{
						OfText: &anthropic.BetaManagedAgentsTextBlockParam{
							Text: "Where is my order #1234?",
						},
					}},
				},
			}},
		},
	)
	if err != nil {
		panic(err.Error())
	}
	fmt.Printf("%+v\n", betaManagedAgentsSendSessionEvents.Data)
}
```

## Stream Events

`client.Beta.Sessions.Events.StreamEvents(ctx, sessionID, params) *ssestream.Stream[BetaManagedAgentsStreamSessionEventsUnion]`

**GET** `/v1/sessions/{session_id}/events/stream`

Stream Events

### Parameters

- `sessionID string` (path parameter)

- `params BetaSessionEventStreamParams`

  - `EventDeltas []BetaManagedAgentsDeltaType Optional` (query parameter)

    When set, this connection also receives streaming deltas (`event_start`, `event_delta`) while an event is being produced, before the event itself arrives. Deltas are best-effort; when the final event is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no final event — its terminal `span.model_request_end` closes the preview. Accepts one or more event types to preview and may be repeated: `agent.message` streams `content_delta` fragments; `agent.thinking` is start-only — a signal that the agent has begun extended thinking, concluded by the `agent.thinking` event itself. Only previews of the requested event types are sent.

    - `const BetaManagedAgentsDeltaTypeAgentMessage BetaManagedAgentsDeltaType = "agent.message"`

    - `const BetaManagedAgentsDeltaTypeAgentThinking BetaManagedAgentsDeltaType = "agent.thinking"`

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

    - `const AnthropicBetaMCPClient2026_11_21 AnthropicBeta = "mcp-client-2026-11-21"`

    - `const AnthropicBetaPlatformEFSAttestation2026_11_05 AnthropicBeta = "platform-efs-attestation-2026-11-05"`

    - `const AnthropicBetaResumption2026_10_08 AnthropicBeta = "resumption-2026-10-08"`

    - `const AnthropicBetaThinkingDisplayTitles2026_12_01 AnthropicBeta = "thinking-display-titles-2026-12-01"`

    - `const AnthropicBetaUserProfilesBilling2026_10_01 AnthropicBeta = "user-profiles-billing-2026-10-01"`

  - `WorkspaceID param.Opt[string] Optional` (header parameter)

    Optional header to select the Workspace for this request. The value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).

    Only needed for credentials that can act on more than one Workspace. A credential that belongs to a specific Workspace may omit it; if sent, it must match that Workspace.

### Returns

- `type BetaManagedAgentsStreamSessionEventsUnion interface{…}`

  Server-sent event in the session stream.

  - `type BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `Type UserMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsUserMessageEventContentUnion`

      Array of content blocks comprising the user message.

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

    - `ProcessedAt Time Optional`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `type BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `Type UserInterrupt`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time Optional`

      Timestamp when the interrupt was processed.

      format: date-time

    - `SessionThreadID string Optional`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `type BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `Type UserToolConfirmation`

    - `ID string`

      Unique identifier for this event.

    - `Result BetaManagedAgentsUserToolConfirmationEventResult`

      The confirmation result: 'allow' or 'deny'.

      - `const BetaManagedAgentsUserToolConfirmationEventResultAllow BetaManagedAgentsUserToolConfirmationEventResult = "allow"`

      - `const BetaManagedAgentsUserToolConfirmationEventResultDeny BetaManagedAgentsUserToolConfirmationEventResult = "deny"`

    - `ToolUseID string`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `DenyMessage string Optional`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `ProcessedAt Time Optional`

      Timestamp when the confirmation was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `Type UserCustomToolResult`

    - `ID string`

      Unique identifier for this event.

    - `CustomToolUseID string`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `Content []BetaManagedAgentsUserCustomToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `Type SearchResult`

        - `Citations BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `Enabled bool`

            Whether citations are enabled for this search result.

        - `Content []BetaManagedAgentsSearchResultContent`

          Array of text content blocks from the search result.

          - `Type Text`

          - `Text string`

            The text content.

            minLength: 1

        - `Source string`

          The URL source of the search result.

          minLength: 1

        - `Title string`

          The title of the search result.

          minLength: 1

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `Type AgentCustomToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the custom tool being called.

    - `ProcessedAt Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `Type AlwaysAllow`

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `Type AlwaysAsk`

      - `type BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `Type Auto`

        - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

          The server's judgement for this invocation.

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `Type Allow`

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `Type Ask`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `Type Deny`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `Type AgentMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentMessageEventContentUnion`

      Array of text blocks comprising the agent response.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when this response was generated.

      format: date-time

  - `type BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `Type AgentThinking`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `type BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `Type AgentMCPToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `MCPServerName string`

      Name of the MCP server providing the tool.

    - `Name string`

      Name of the MCP tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `Type AgentMCPToolResult`

    - `ID string`

      Unique identifier for this event.

    - `MCPToolUseID string`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Content []BetaManagedAgentsAgentMCPToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `Type AgentToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the agent tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `Type AgentToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to.

    - `Content []BetaManagedAgentsAgentToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `Type AgentThreadMessageReceived`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageReceivedEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `FromSessionThreadID string`

      Public `sthr_` ID of the thread that sent the message.

    - `ProcessedAt Time`

      Timestamp when the message was received.

      format: date-time

    - `FromAgentName string Optional`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `type BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `Type AgentThreadMessageSent`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageSentEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when the message was sent.

      format: date-time

    - `ToSessionThreadID string`

      Public `sthr_` ID of the thread the message was sent to.

    - `ToAgentName string Optional`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `type BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `Type AgentThreadContextCompacted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when compaction was processed.

      format: date-time

  - `type BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `Type SessionError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsSessionErrorEventErrorUnion`

      - `type BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `Type UnknownError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsUnknownErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `Type Retrying`

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `Type Exhausted`

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `Type Terminal`

      - `type BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `Type ModelOverloadedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelOverloadedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `Type ModelRateLimitedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRateLimitedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `Type ModelRequestFailedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRequestFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `Type MCPConnectionFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed to connect.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPConnectionFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `Type MCPAuthenticationFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed authentication.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPAuthenticationFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `Type BillingError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsBillingErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `Type CredentialHostUnreachableError`

        - `CredentialID string`

          ID of the affected credential.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCredentialHostUnreachableErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `VaultID string`

          ID of the vault containing the affected credential.

      - `type BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type ToolUseLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsToolUseLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type CompactionLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCompactionLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `Type RepositoryAuthenticationError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryAuthenticationErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `Type RepositoryForbiddenError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryForbiddenErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `Type RepositoryNotFoundError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `Type RepositoryCheckoutError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCheckoutErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `Type RepositoryCloneError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCloneErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `Type MediaDownloadFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaDownloadFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `Type MediaProcessingFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaProcessingFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `Type ImageDimensionsTooLargeError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsImageDimensionsTooLargeErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `Type FileNotFoundError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsFileNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `Type MediaRejectedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaRejectedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `ProcessedAt Time`

      Timestamp when the error occurred.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `Type SessionStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `Type SessionStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `Type SessionStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `Type Refusal`

      - `Category BetaManagedAgentsSessionRefusalStopDetailsCategory`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCyber BetaManagedAgentsSessionRefusalStopDetailsCategory = "cyber"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryBio BetaManagedAgentsSessionRefusalStopDetailsCategory = "bio"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryFrontierLLM BetaManagedAgentsSessionRefusalStopDetailsCategory = "frontier_llm"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryReasoningExtraction BetaManagedAgentsSessionRefusalStopDetailsCategory = "reasoning_extraction"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryGeneralHarms BetaManagedAgentsSessionRefusalStopDetailsCategory = "general_harms"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCryptanalysis BetaManagedAgentsSessionRefusalStopDetailsCategory = "cryptanalysis"`

      - `Explanation string`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `StopReason BetaManagedAgentsSessionStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `Type EndTurn`

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `Type RequiresAction`

        - `EventIDs []string`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `Type RetriesExhausted`

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `Type BudgetReached`

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `Type Refusal`

  - `type BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `Type SessionStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `Type SessionThreadCreated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the callable agent the thread runs.

    - `ProcessedAt Time`

      Timestamp when the thread was created.

      format: date-time

    - `SessionThreadID string`

      Public `sthr_` ID of the newly created thread.

    - `WorkflowRunID string`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `type BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `Type SpanOutcomeEvaluationStart`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `Type SpanOutcomeEvaluationEnd`

    - `ID string`

      Unique identifier for this event.

    - `Explanation string`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeEvaluationStartID string`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `Result string`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `Usage BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `CacheCreationInputTokens int64`

        Tokens used to create prompt cache in this request.

        format: int32

      - `CacheReadInputTokens int64`

        Tokens read from prompt cache in this request.

        format: int32

      - `InputTokens int64`

        Input tokens consumed by this request.

        format: int32

      - `OutputTokens int64`

        Output tokens generated by this request.

        format: int32

      - `Speed BetaManagedAgentsSpanModelUsageSpeed Optional`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `const BetaManagedAgentsSpanModelUsageSpeedStandard BetaManagedAgentsSpanModelUsageSpeed = "standard"`

        - `const BetaManagedAgentsSpanModelUsageSpeedFast BetaManagedAgentsSpanModelUsageSpeed = "fast"`

  - `type BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `Type SpanModelRequestStart`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the model request started.

      format: date-time

  - `type BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `Type SpanModelRequestEnd`

    - `ID string`

      Unique identifier for this event.

    - `IsError bool`

      Whether the model request resulted in an error.

    - `ModelRequestStartID string`

      The id of the corresponding `span.model_request_start` event.

    - `ModelUsage BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `ProcessedAt Time`

      Timestamp when the model request completed.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `Type SpanOutcomeEvaluationOngoing`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `type BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `Type UserDefineOutcome`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      What the agent should produce. Copied from the input event.

    - `MaxIterations int64`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `OutcomeID string`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `ProcessedAt Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `Rubric BetaManagedAgentsUserDefineOutcomeEventRubricUnion`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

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

  - `type BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `Type SessionDeleted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the session was deleted.

      format: date-time

  - `type BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that started running.

  - `type BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that went idle.

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `StopReason BetaManagedAgentsSessionThreadStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `type BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that terminated.

  - `type BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `Type UserToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `Content []BetaManagedAgentsUserToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that is retrying.

  - `type BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `Type SessionUpdated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the update was applied.

      format: date-time

    - `Agent BetaManagedAgentsSessionAgent Optional`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `Type Agent`

      - `ID string`

      - `Description string`

      - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `type BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `Type AWSRole`

          - `RoleARN string`

            The IAM role's ARN.

        - `type BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `Type ServiceAccount`

      - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

        - `Type URL`

        - `Name string`

        - `URL string`

      - `Model BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `ID BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `const BetaManagedAgentsModelClaudeOpus5_6 BetaManagedAgentsModel = "claude-opus-5-6"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeSonnet5_6 BetaManagedAgentsModel = "claude-sonnet-5-6"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5_2 BetaManagedAgentsModel = "claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `const BetaManagedAgentsModelClaudeHaiku5_5 BetaManagedAgentsModel = "claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `const BetaManagedAgentsModelClaudeSonnet5_5 BetaManagedAgentsModel = "claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeOpus5_5 BetaManagedAgentsModel = "claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeFable5_1 BetaManagedAgentsModel = "claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `const BetaManagedAgentsModelClaudeSonnet5 BetaManagedAgentsModel = "claude-sonnet-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5 BetaManagedAgentsModel = "claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `const BetaManagedAgentsModelClaudeOpus5 BetaManagedAgentsModel = "claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_8 BetaManagedAgentsModel = "claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_7 BetaManagedAgentsModel = "claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_6 BetaManagedAgentsModel = "claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeSonnet4_6 BetaManagedAgentsModel = "claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `const BetaManagedAgentsModelClaudeHaiku4_5 BetaManagedAgentsModel = "claude-haiku-4-5"`

          - `const BetaManagedAgentsModelClaudeHaiku4_5_20251001 BetaManagedAgentsModel = "claude-haiku-4-5-20251001"`

          - `const BetaManagedAgentsModelClaudeOpus4_5 BetaManagedAgentsModel = "claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_5_20251101 BetaManagedAgentsModel = "claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `Effort BetaManagedAgentsModelConfigEffortUnion Optional`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `type BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `Type Low`

          - `type BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `Type Medium`

          - `type BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `Type High`

          - `type BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `Type Xhigh`

          - `type BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `Type Max`

        - `InferenceGeo string Optional`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `Speed BetaManagedAgentsModelConfigSpeed Optional`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `const BetaManagedAgentsModelConfigSpeedStandard BetaManagedAgentsModelConfigSpeed = "standard"`

          - `const BetaManagedAgentsModelConfigSpeedFast BetaManagedAgentsModelConfigSpeed = "fast"`

      - `Multiagent BetaManagedAgentsSessionMultiagentUnion`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `type BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `Type Coordinator`

          - `Agents []BetaManagedAgentsSessionMultiagentCoordinatorAgentUnion`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `type BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `Type Agent`

              - `ID string`

              - `Description string`

              - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Type URL`

                - `Name string`

                - `URL string`

              - `Model BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `Name string`

              - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `type BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `Type Anthropic`

                  - `SkillID string`

                  - `Version string`

                - `type BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `Type Custom`

                  - `SkillID string`

                  - `Version string`

              - `System string`

              - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `type BetaManagedAgentsAgentToolset20260401`

                  - `Type AgentToolset20260401`

                  - `Configs []BetaManagedAgentsAgentToolConfigUnion`

                    - `type BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `Type Bash`

                      - `Enabled bool`

                      - `Name Bash`

                      - `PermissionPolicy BetaManagedAgentsBashToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `Type AlwaysAllow`

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `Type AlwaysAsk`

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `Type Auto`

                    - `type BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `Type Edit`

                      - `Enabled bool`

                      - `Name Edit`

                      - `PermissionPolicy BetaManagedAgentsEditToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `Type Read`

                      - `Enabled bool`

                      - `Name Read`

                      - `PermissionPolicy BetaManagedAgentsReadToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `Type Write`

                      - `Enabled bool`

                      - `Name Write`

                      - `PermissionPolicy BetaManagedAgentsWriteToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `Type Glob`

                      - `Enabled bool`

                      - `Name Glob`

                      - `PermissionPolicy BetaManagedAgentsGlobToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `Type Grep`

                      - `Enabled bool`

                      - `Name Grep`

                      - `PermissionPolicy BetaManagedAgentsGrepToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `Type WebFetch`

                      - `Enabled bool`

                      - `Name WebFetch`

                      - `PermissionPolicy BetaManagedAgentsWebFetchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `URLSources BetaManagedAgentsWebFetchURLSources`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `ClientToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `Type All`

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `Type None`

                          - `type BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `Type Only`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `type BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `Type Except`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `ServerToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `UserInput BetaManagedAgentsWebFetchURLSourceUserInputUnion`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `MaxContentTokens int64 Optional`

                        format: int32

                    - `type BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `Type WebSearch`

                      - `Enabled bool`

                      - `Name WebSearch`

                      - `PermissionPolicy BetaManagedAgentsWebSearchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `UserLocation BetaManagedAgentsUserLocation Optional`

                        Approximate user location for search result localization.

                        - `Type Approximate`

                          Location precision. Only "approximate" is supported.

                        - `City string Optional`

                          City name.

                          minLength: 1, maxLength: 255

                        - `Country string Optional`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `Region string Optional`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `Timezone string Optional`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `DefaultConfig BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsAgentToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `type BetaManagedAgentsMCPToolset`

                  - `Type MCPToolset`

                  - `Configs []BetaManagedAgentsMCPToolConfig`

                    - `Enabled bool`

                    - `Name string`

                    - `PermissionPolicy BetaManagedAgentsMCPToolConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `DefaultConfig BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsMCPToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `MCPServerName string`

                - `type BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `Type Custom`

                  - `Description string`

                  - `InputSchema BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `Type Object`

                    - `Properties map[string]any Optional`

                    - `Required []string Optional`

                  - `Name string`

                  - `PermissionPolicy BetaManagedAgentsCustomToolPermissionPolicyUnion Optional`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `type BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `type BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `type BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `Version int64`

                format: int32

            - `type BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `Type Advisor`

              - `Model string`

                The advisor model id.

        - `type BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `Type Multiagent20261001`

          - `Advisor BetaManagedAgentsMultiagentAdvisorUnion`

            Whether the session's primary thread can consult an advisor model.

            - `type BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `Type Enabled`

              - `Model string`

                The advisor model id.

            - `type BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `Type Disabled`

          - `Subagents BetaManagedAgentsSessionMultiagentSubagentsUnion`

            Whether the agent can spawn session threads.

            - `type BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `type BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `Type Enabled`

                - `type BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `Type Disabled`

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `Type Disabled`

          - `Workflows BetaManagedAgentsSessionMultiagentWorkflowsUnion`

            Whether the agent can start workflow runs.

            - `type BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether a run's plan can define inline agents, which are not saved.

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `Type Disabled`

      - `Name string`

      - `Skills []BetaManagedAgentsSessionAgentSkillUnion`

        - `type BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `type BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `System string`

      - `Tools []BetaManagedAgentsSessionAgentToolUnion`

        - `type BetaManagedAgentsAgentToolset20260401`

        - `type BetaManagedAgentsMCPToolset`

        - `type BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `Version int64`

        format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `Type Limit`

      - `MaxListCost BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `Amount string`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `Currency BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `Metadata map[string]string Optional`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `Title string Optional`

      The session's new title. Present only when the update changed it.

  - `type BetaManagedAgentsStartEvent`

    Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `Type EventStart`

    - `Event BetaManagedAgentsStartEventPreviewUnion`

      The previewed event's type and id. The event type determines which delta types the preview's event_delta events carry: agent.message events stream content_delta fragments; agent.thinking previews are start-only — no deltas follow, and the buffered agent.thinking with the same id concludes them.

      - `type BetaManagedAgentsAgentMessagePreview`

        - `Type AgentMessage`

        - `ID string`

          The id the buffered agent.message will carry if it is emitted. Matches the event_id on this preview's event_delta events.

      - `type BetaManagedAgentsAgentThinkingPreview`

        - `Type AgentThinking`

        - `ID string`

          The id the buffered agent.thinking will carry if it is emitted. Start-only — no event_delta events follow.

  - `type BetaManagedAgentsDeltaEvent`

    An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `Type EventDelta`

    - `Delta BetaManagedAgentsDeltaContent`

      One fragment of the previewed event. The delta type is named for the previewed event's field it streams into: agent.message events stream content_delta fragments, each a partial element of the content array.

      - `Type ContentDelta`

      - `Content BetaManagedAgentsTextBlock`

        A partial element of the content array at index, typed like the element itself — the same shape the buffered agent.message carries in content.

      - `Index int64 Optional`

        Which entry in the previewed event's content array this fragment lands in. Insert content as that entry when the index is new; append to the existing entry otherwise.

    - `EventID string`

      The id of the event being previewed. Matches event.id on the corresponding event_start and the buffered event that reconciles the preview.

  - `type BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `Type SystemMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsSystemContentBlock`

      System content blocks. Text-only.

      - `Type Text`

      - `Text string`

        The text content.

        minLength: 1

    - `ProcessedAt Time Optional`

      Timestamp when this system message was processed.

      format: date-time

  - `type BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `Type SessionUsage`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `Usage BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `ActiveSeconds float64 Optional`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `CacheCreation BetaManagedAgentsCacheCreationUsage Optional`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `Ephemeral1hInputTokens int64 Optional`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `Ephemeral5mInputTokens int64 Optional`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `CacheReadInputTokens int64 Optional`

        Total tokens read from prompt cache.

        format: int64

      - `InputTokens int64 Optional`

        Total input tokens consumed across all turns.

        format: int64

      - `ListCost BetaMonetaryAmount Optional`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `OutputTokens int64 Optional`

        Total output tokens generated across all turns.

        format: int64

      - `ServerToolUse BetaManagedAgentsServerToolUsage Optional`

        Cumulative server-executed tool usage across all turns.

        - `WebFetchRequests int64 Optional`

          Number of server-executed web fetch requests.

          format: int32

        - `WebSearchRequests int64 Optional`

          Number of server-executed web search requests.

          format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `type BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `Type WorkflowRunCreated`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `Name string`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `Phases []BetaManagedAgentsWorkflowRunPhase`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `ID string`

        Unique identifier for the phase.

      - `Description string`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `Name string`

        Name that the agent gave the phase, passed on as written.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `Type WorkflowRunStatusEnded`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Result BetaManagedAgentsWorkflowRunResultUnion`

      How the run ended.

      - `type BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `Type Completed`

      - `type BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `Type Error`

        - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

          Why the run did not finish.

          - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `Type TimeoutError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `Type ProgramError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `Type UnknownError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `Type ThreadLimitError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `Type MaxWorkflowRunsError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `Type Stopped`

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `Type WorkflowRunPhaseStarted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `Type WorkflowRunPhaseEnded`

    - `ID string`

      Unique identifier for this event.

    - `PhaseStartedID string`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `Type WorkflowRunStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `Type WorkflowRunStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `Type WorkflowRunError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

      Why the run did not finish, or was not created.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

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
	stream := client.Beta.Sessions.Events.StreamEvents(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventStreamParams{},
	)
	for stream.Next() {
		fmt.Printf("%+v\n", stream.Current())
	}
	err := stream.Err()
	if err != nil {
		panic(err.Error())
	}
}
```

#### Response (200)

```json
{
  "id": "sevt_011CZkZGPp1iBcp4kaQSihUm",
  "content": [
    {
      "text": "Where is my order #1234?",
      "type": "text"
    }
  ],
  "type": "user.message",
  "processed_at": "2026-03-15T10:00:00Z"
}
```

### Example (Claude Platform on AWS)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/aws"
)

func main() {
	client, err := aws.NewClient(context.TODO(), aws.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	stream := client.Beta.Sessions.Events.StreamEvents(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventStreamParams{},
	)
	for stream.Next() {
		fmt.Printf("%+v\n", stream.Current())
	}
	err = stream.Err()
	if err != nil {
		panic(err.Error())
	}
}
```

### Example (Google Cloud, Anthropic managed)

```go
package main

import (
	"context"
	"fmt"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/googlecloud"
)

func main() {
	client, err := googlecloud.NewClient(context.TODO(), googlecloud.ClientConfig{})
	if err != nil {
		panic(err.Error())
	}
	stream := client.Beta.Sessions.Events.StreamEvents(
		context.TODO(),
		"sesn_011CZkZAtmR3yMPDzynEDxu7",
		anthropic.BetaSessionEventStreamParams{},
	)
	for stream.Next() {
		fmt.Printf("%+v\n", stream.Current())
	}
	err = stream.Err()
	if err != nil {
		panic(err.Error())
	}
}
```

## Domain types

### Beta Managed Agents Agent Auto Evaluated Permission

- `type BetaManagedAgentsAgentAutoEvaluatedPermissionUnion interface{…}`

  The server's per-invocation judgement under the auto permission policy. Its type always equals the event's top-level evaluated_permission. Open union: clients must tolerate unknown variants.

  - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

    The server judged the invocation safe to execute without client approval.

    - `Type Allow`

  - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

    The server reached no judgement; the invocation is held for client approval.

    - `Type Ask`

    - `ReasonCode string`

      The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

      maxLength: 64

  - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

    The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

    - `Type Deny`

    - `ReasonCode string`

      The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

      maxLength: 64

### Beta Managed Agents Agent Auto Evaluated Permission Allow

- `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

  The server judged the invocation safe to execute without client approval.

  - `Type Allow`

### Beta Managed Agents Agent Auto Evaluated Permission Ask

- `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

  The server reached no judgement; the invocation is held for client approval.

  - `Type Ask`

  - `ReasonCode string`

    The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

    maxLength: 64

### Beta Managed Agents Agent Auto Evaluated Permission Deny

- `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

  The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

  - `Type Deny`

  - `ReasonCode string`

    The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

    maxLength: 64

### Beta Managed Agents Agent Custom Tool Use Event

- `type BetaManagedAgentsAgentCustomToolUseEvent`

  Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

  - `Type AgentCustomToolUse`

  - `ID string`

    Unique identifier for this event.

  - `Input map[string]any`

    Input parameters for the tool call.

  - `Name string`

    Name of the custom tool being called.

  - `ProcessedAt Time`

    Timestamp when this tool use was processed.

    format: date-time

  - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

    The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

    - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

    - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

    - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

  - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

    Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

    - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

      The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

      - `Type AlwaysAllow`

    - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

      The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

      - `Type AlwaysAsk`

    - `type BetaManagedAgentsAgentToolEvaluationAuto`

      The resolved permission_policy was auto: the server judged this invocation individually.

      - `Type Auto`

      - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

        The server's judgement for this invocation.

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

          The server judged the invocation safe to execute without client approval.

          - `Type Allow`

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

          The server reached no judgement; the invocation is held for client approval.

          - `Type Ask`

          - `ReasonCode string`

            The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

            maxLength: 64

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

          The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

          - `Type Deny`

          - `ReasonCode string`

            The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

            maxLength: 64

  - `SessionThreadID string Optional`

    When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

### Beta Managed Agents Agent Evaluated Permission

- `type BetaManagedAgentsAgentEvaluatedPermission string`

  - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

  - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

  - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

### Beta Managed Agents Agent MCP Tool Result Event

- `type BetaManagedAgentsAgentMCPToolResultEvent`

  Event representing the result of an MCP tool execution.

  - `Type AgentMCPToolResult`

  - `ID string`

    Unique identifier for this event.

  - `MCPToolUseID string`

    The id of the `agent.mcp_tool_use` event this result corresponds to.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `Content []BetaManagedAgentsAgentMCPToolResultEventContentUnion Optional`

    The result content returned by the tool.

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

    - `type BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `Type SearchResult`

      - `Citations BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `Enabled bool`

          Whether citations are enabled for this search result.

      - `Content []BetaManagedAgentsSearchResultContent`

        Array of text content blocks from the search result.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

      - `Source string`

        The URL source of the search result.

        minLength: 1

      - `Title string`

        The title of the search result.

        minLength: 1

  - `IsError bool Optional`

    Whether the tool execution resulted in an error.

### Beta Managed Agents Agent MCP Tool Use Event

- `type BetaManagedAgentsAgentMCPToolUseEvent`

  Event emitted when the agent invokes a tool provided by an MCP server.

  - `Type AgentMCPToolUse`

  - `ID string`

    Unique identifier for this event.

  - `Input map[string]any`

    Input parameters for the tool call.

  - `MCPServerName string`

    Name of the MCP server providing the tool.

  - `Name string`

    Name of the MCP tool being used.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

    The evaluated permission policy for this tool invocation.

    - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

    - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

    - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

  - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

    Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

      The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

      - `Type AlwaysAllow`

    - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

      The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

      - `Type AlwaysAsk`

    - `type BetaManagedAgentsAgentToolEvaluationAuto`

      The resolved permission_policy was auto: the server judged this invocation individually.

      - `Type Auto`

      - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

        The server's judgement for this invocation.

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

          The server judged the invocation safe to execute without client approval.

          - `Type Allow`

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

          The server reached no judgement; the invocation is held for client approval.

          - `Type Ask`

          - `ReasonCode string`

            The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

            maxLength: 64

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

          The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

          - `Type Deny`

          - `ReasonCode string`

            The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

            maxLength: 64

  - `SessionThreadID string Optional`

    When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

### Beta Managed Agents Agent Message Event

- `type BetaManagedAgentsAgentMessageEvent`

  An agent response event in the session conversation.

  - `Type AgentMessage`

  - `ID string`

    Unique identifier for this event.

  - `Content []BetaManagedAgentsAgentMessageEventContentUnion`

    Array of text blocks comprising the agent response.

    - `type BetaManagedAgentsTextBlock`

      Regular text content.

      - `Type Text`

      - `Text string`

        The text content.

        minLength: 1

    - `type BetaManagedAgentsRedactedBlock`

      Placeholder for content withheld by Anthropic model policy.

      - `Type Redacted`

  - `ProcessedAt Time`

    Timestamp when this response was generated.

    format: date-time

### Beta Managed Agents Agent Thinking Event

- `type BetaManagedAgentsAgentThinkingEvent`

  Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

  - `Type AgentThinking`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when this thinking was produced.

    format: date-time

### Beta Managed Agents Agent Thread Context Compacted Event

- `type BetaManagedAgentsAgentThreadContextCompactedEvent`

  Indicates that context compaction (summarization) occurred during the session.

  - `Type AgentThreadContextCompacted`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when compaction was processed.

    format: date-time

### Beta Managed Agents Agent Thread Message Received Event

- `type BetaManagedAgentsAgentThreadMessageReceivedEvent`

  Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

  - `Type AgentThreadMessageReceived`

  - `ID string`

    Unique identifier for this event.

  - `Content []BetaManagedAgentsAgentThreadMessageReceivedEventContentUnion`

    Message content blocks.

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

  - `FromSessionThreadID string`

    Public `sthr_` ID of the thread that sent the message.

  - `ProcessedAt Time`

    Timestamp when the message was received.

    format: date-time

  - `FromAgentName string Optional`

    Name of the callable agent this message came from. Absent when received from the primary agent.

### Beta Managed Agents Agent Thread Message Sent Event

- `type BetaManagedAgentsAgentThreadMessageSentEvent`

  Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

  - `Type AgentThreadMessageSent`

  - `ID string`

    Unique identifier for this event.

  - `Content []BetaManagedAgentsAgentThreadMessageSentEventContentUnion`

    Message content blocks.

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

  - `ProcessedAt Time`

    Timestamp when the message was sent.

    format: date-time

  - `ToSessionThreadID string`

    Public `sthr_` ID of the thread the message was sent to.

  - `ToAgentName string Optional`

    Name of the callable agent this message was sent to. Absent when sent to the primary agent.

### Beta Managed Agents Agent Tool Evaluation

- `type BetaManagedAgentsAgentToolEvaluationUnion interface{…}`

  Names the resolved permission_policy that produced evaluated_permission, and under auto carries the judgement. Open union: clients must tolerate unknown variants.

  - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

    The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

    - `Type AlwaysAllow`

  - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

    The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

    - `Type AlwaysAsk`

  - `type BetaManagedAgentsAgentToolEvaluationAuto`

    The resolved permission_policy was auto: the server judged this invocation individually.

    - `Type Auto`

    - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

      The server's judgement for this invocation.

      - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

        The server judged the invocation safe to execute without client approval.

        - `Type Allow`

      - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

        The server reached no judgement; the invocation is held for client approval.

        - `Type Ask`

        - `ReasonCode string`

          The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

          maxLength: 64

      - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

        The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

        - `Type Deny`

        - `ReasonCode string`

          The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

          maxLength: 64

### Beta Managed Agents Agent Tool Evaluation Always Allow

- `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

  The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

  - `Type AlwaysAllow`

### Beta Managed Agents Agent Tool Evaluation Always Ask

- `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

  The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

  - `Type AlwaysAsk`

### Beta Managed Agents Agent Tool Evaluation Auto

- `type BetaManagedAgentsAgentToolEvaluationAuto`

  The resolved permission_policy was auto: the server judged this invocation individually.

  - `Type Auto`

  - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

    The server's judgement for this invocation.

    - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

      The server judged the invocation safe to execute without client approval.

      - `Type Allow`

    - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

      The server reached no judgement; the invocation is held for client approval.

      - `Type Ask`

      - `ReasonCode string`

        The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

        maxLength: 64

    - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

      The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

      - `Type Deny`

      - `ReasonCode string`

        The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

        maxLength: 64

### Beta Managed Agents Agent Tool Result Event

- `type BetaManagedAgentsAgentToolResultEvent`

  Event representing the result of an agent tool execution.

  - `Type AgentToolResult`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `ToolUseID string`

    The id of the `agent.tool_use` event this result corresponds to.

  - `Content []BetaManagedAgentsAgentToolResultEventContentUnion Optional`

    The result content returned by the tool.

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

    - `type BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `Type SearchResult`

      - `Citations BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `Enabled bool`

          Whether citations are enabled for this search result.

      - `Content []BetaManagedAgentsSearchResultContent`

        Array of text content blocks from the search result.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

      - `Source string`

        The URL source of the search result.

        minLength: 1

      - `Title string`

        The title of the search result.

        minLength: 1

  - `IsError bool Optional`

    Whether the tool execution resulted in an error.

### Beta Managed Agents Agent Tool Use Event

- `type BetaManagedAgentsAgentToolUseEvent`

  Event emitted when the agent invokes a built-in agent tool.

  - `Type AgentToolUse`

  - `ID string`

    Unique identifier for this event.

  - `Input map[string]any`

    Input parameters for the tool call.

  - `Name string`

    Name of the agent tool being used.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

    The evaluated permission policy for this tool invocation.

    - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

    - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

    - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

  - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

    Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

      The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

      - `Type AlwaysAllow`

    - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

      The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

      - `Type AlwaysAsk`

    - `type BetaManagedAgentsAgentToolEvaluationAuto`

      The resolved permission_policy was auto: the server judged this invocation individually.

      - `Type Auto`

      - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

        The server's judgement for this invocation.

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

          The server judged the invocation safe to execute without client approval.

          - `Type Allow`

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

          The server reached no judgement; the invocation is held for client approval.

          - `Type Ask`

          - `ReasonCode string`

            The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

            maxLength: 64

        - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

          The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

          - `Type Deny`

          - `ReasonCode string`

            The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

            maxLength: 64

  - `SessionThreadID string Optional`

    When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

### Beta Managed Agents Base64 Document Source

- `type BetaManagedAgentsBase64DocumentSource`

  Base64-encoded document data.

  - `Type Base64`

  - `Data string`

    Base64-encoded document data.

    minLength: 1

  - `MediaType string`

    MIME type of the document (e.g., "application/pdf").

    minLength: 1

### Beta Managed Agents Base64 Image Source

- `type BetaManagedAgentsBase64ImageSource`

  Base64-encoded image data.

  - `Type Base64`

  - `Data string`

    Base64-encoded image data.

    minLength: 1

  - `MediaType string`

    MIME type of the image (e.g., "image/png", "image/jpeg", "image/gif", "image/webp").

    minLength: 1

### Beta Managed Agents Billing Error Object

- `type BetaManagedAgentsBillingErrorObject`

  The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

  - `Type BillingError`

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsBillingErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Compaction Limit Reached Error Object

- `type BetaManagedAgentsCompactionLimitReachedErrorObject`

  The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

  - `Type CompactionLimitReachedError`

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsCompactionLimitReachedErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Credential Host Unreachable Error Object

- `type BetaManagedAgentsCredentialHostUnreachableErrorObject`

  An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

  - `Type CredentialHostUnreachableError`

  - `CredentialID string`

    ID of the affected credential.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsCredentialHostUnreachableErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

  - `VaultID string`

    ID of the vault containing the affected credential.

### Beta Managed Agents Document Block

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

### Beta Managed Agents Event Params

- `type BetaManagedAgentsEventParamsUnion interface{…}`

  Union type for event parameters that can be sent to a session.

  - `type BetaManagedAgentsUserMessageEventParams`

    Parameters for sending a user message to the session.

    - `Type UserMessage`

    - `Content []BetaManagedAgentsUserMessageEventParamsContentUnion`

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

  - `type BetaManagedAgentsUserInterruptEventParams`

    Parameters for sending an interrupt to pause the agent.

    - `Type UserInterrupt`

    - `SessionThreadID string Optional`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `type BetaManagedAgentsUserToolConfirmationEventParams`

    Parameters for confirming or denying a tool execution request.

    - `Type UserToolConfirmation`

    - `Result BetaManagedAgentsUserToolConfirmationEventParamsResult`

      The confirmation result: 'allow' or 'deny'.

      - `const BetaManagedAgentsUserToolConfirmationEventParamsResultAllow BetaManagedAgentsUserToolConfirmationEventParamsResult = "allow"`

      - `const BetaManagedAgentsUserToolConfirmationEventParamsResultDeny BetaManagedAgentsUserToolConfirmationEventParamsResult = "deny"`

    - `ToolUseID string`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `DenyMessage string Optional`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

  - `type BetaManagedAgentsUserCustomToolResultEventParams`

    Parameters for providing the result of a custom tool execution.

    - `Type UserCustomToolResult`

    - `CustomToolUseID string`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      minLength: 1, maxLength: 128

    - `Content []BetaManagedAgentsUserCustomToolResultEventParamsContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `Type SearchResult`

        - `Citations BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `Enabled bool`

            Whether citations are enabled for this search result.

        - `Content []BetaManagedAgentsSearchResultContent`

          Array of text content blocks from the search result.

          - `Type Text`

          - `Text string`

            The text content.

            minLength: 1

        - `Source string`

          The URL source of the search result.

          minLength: 1

        - `Title string`

          The title of the search result.

          minLength: 1

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsUserDefineOutcomeEventParams`

    Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

    - `Type UserDefineOutcome`

    - `Description string`

      What the agent should produce. This is the task specification.

    - `Rubric BetaManagedAgentsUserDefineOutcomeEventParamsRubricUnion`

      How to grade the outcome. Text or file reference.

      - `type BetaManagedAgentsFileRubricParams`

        Rubric referenced by a file uploaded via the Files API.

        - `Type File`

        - `FileID string`

          ID of the rubric file.

      - `type BetaManagedAgentsTextRubricParams`

        Rubric content provided inline as text.

        - `Type Text`

        - `Content string`

          Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

          maxLength: 262144

    - `MaxIterations int64 Optional`

      Eval→revision cycles before giving up. Default 3, max 20.

      format: int32

  - `type BetaManagedAgentsUserToolResultEventParams`

    Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `Type UserToolResult`

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      minLength: 1, maxLength: 128

    - `Content []BetaManagedAgentsUserToolResultEventParamsContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsSystemMessageEventParams`

    Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

    - `Type SystemMessage`

    - `Content []BetaManagedAgentsSystemContentBlockParam`

      System content blocks to append. Text-only.

      - `Type Text`

      - `Text string`

        The text content.

        minLength: 1

### Beta Managed Agents File Document Source

- `type BetaManagedAgentsFileDocumentSource`

  Document referenced by file ID.

  - `Type File`

  - `FileID string`

    ID of a previously uploaded file.

    minLength: 1

### Beta Managed Agents File Image Source

- `type BetaManagedAgentsFileImageSource`

  Image referenced by file ID.

  - `Type File`

  - `FileID string`

    ID of a previously uploaded file.

    minLength: 1

### Beta Managed Agents File Not Found Error Object

- `type BetaManagedAgentsFileNotFoundErrorObject`

  The agent went on without an image or document, because its File no longer exists or the session cannot access it.

  - `Type FileNotFoundError`

  - `ContentIndex int64`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `EventID string`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsFileNotFoundErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents File Rubric

- `type BetaManagedAgentsFileRubric`

  Rubric referenced by a file uploaded via the Files API.

  - `Type File`

  - `FileID string`

    ID of the rubric file.

### Beta Managed Agents File Rubric Params

- `type BetaManagedAgentsFileRubricParams`

  Rubric referenced by a file uploaded via the Files API.

  - `Type File`

  - `FileID string`

    ID of the rubric file.

### Beta Managed Agents Image Block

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

### Beta Managed Agents Image Dimensions Too Large Error Object

- `type BetaManagedAgentsImageDimensionsTooLargeErrorObject`

  The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

  - `Type ImageDimensionsTooLargeError`

  - `ContentIndex int64`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `EventID string`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsImageDimensionsTooLargeErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Max Workflow Runs Workflow Run Error Object

- `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

  No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

  - `Type MaxWorkflowRunsError`

  - `Message string`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents MCP Authentication Failed Error Object

- `type BetaManagedAgentsMCPAuthenticationFailedErrorObject`

  Authentication to an MCP server failed.

  - `Type MCPAuthenticationFailedError`

  - `MCPServerName string`

    Name of the MCP server that failed authentication.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsMCPAuthenticationFailedErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents MCP Connection Failed Error Object

- `type BetaManagedAgentsMCPConnectionFailedErrorObject`

  Failed to connect to an MCP server.

  - `Type MCPConnectionFailedError`

  - `MCPServerName string`

    Name of the MCP server that failed to connect.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsMCPConnectionFailedErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Media Download Failed Error Object

- `type BetaManagedAgentsMediaDownloadFailedErrorObject`

  The agent went on without an image or document, because its URL could not be downloaded.

  - `Type MediaDownloadFailedError`

  - `ContentIndex int64`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `EventID string`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsMediaDownloadFailedErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Media Processing Failed Error Object

- `type BetaManagedAgentsMediaProcessingFailedErrorObject`

  The agent went on without an image or document, because its content could not be read.

  - `Type MediaProcessingFailedError`

  - `ContentIndex int64`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `EventID string`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsMediaProcessingFailedErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Media Rejected Error Object

- `type BetaManagedAgentsMediaRejectedErrorObject`

  The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

  - `Type MediaRejectedError`

  - `ContentIndex int64`

    The block's zero-based position in that event's `content`. Null when the position is not known.

    format: int32

  - `EventID string`

    The `id` of the event whose `content` holds the block. Null when the event is not known.

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsMediaRejectedErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the content block.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Model Overloaded Error Object

- `type BetaManagedAgentsModelOverloadedErrorObject`

  The model is currently overloaded. Emitted after automatic retries are exhausted.

  - `Type ModelOverloadedError`

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsModelOverloadedErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Model Rate Limited Error Object

- `type BetaManagedAgentsModelRateLimitedErrorObject`

  The model request was rate-limited.

  - `Type ModelRateLimitedError`

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsModelRateLimitedErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Model Request Failed Error Object

- `type BetaManagedAgentsModelRequestFailedErrorObject`

  A model request failed for a reason other than overload or rate-limiting.

  - `Type ModelRequestFailedError`

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsModelRequestFailedErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Plain Text Document Source

- `type BetaManagedAgentsPlainTextDocumentSource`

  Plain text document content.

  - `Type Text`

  - `Data string`

    The plain text content.

    minLength: 1

  - `MediaType TextPlain`

    MIME type of the text content. Must be "text/plain".

### Beta Managed Agents Program Workflow Run Error Object

- `type BetaManagedAgentsProgramWorkflowRunErrorObject`

  The plan, a program that the agent wrote, failed, or the server refused it.

  - `Type ProgramError`

  - `Message string`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Redacted Block

- `type BetaManagedAgentsRedactedBlock`

  Placeholder for content withheld by Anthropic model policy.

  - `Type Redacted`

### Beta Managed Agents Repository Authentication Error Object

- `type BetaManagedAgentsRepositoryAuthenticationErrorObject`

  The repository host rejected the credentials, or required credentials and received none.

  - `Type RepositoryAuthenticationError`

  - `Message string`

    Human-readable error description.

  - `RepositoryURL string`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `RetryStatus BetaManagedAgentsRepositoryAuthenticationErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Repository Checkout Error Object

- `type BetaManagedAgentsRepositoryCheckoutErrorObject`

  The requested branch or commit does not exist in the repository.

  - `Type RepositoryCheckoutError`

  - `Message string`

    Human-readable error description.

  - `RepositoryURL string`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `RetryStatus BetaManagedAgentsRepositoryCheckoutErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Repository Clone Error Object

- `type BetaManagedAgentsRepositoryCloneErrorObject`

  The repository could not be cloned.

  - `Type RepositoryCloneError`

  - `Message string`

    Human-readable error description.

  - `RepositoryURL string`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `RetryStatus BetaManagedAgentsRepositoryCloneErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Repository Forbidden Error Object

- `type BetaManagedAgentsRepositoryForbiddenErrorObject`

  The repository host refused access to the repository.

  - `Type RepositoryForbiddenError`

  - `Message string`

    Human-readable error description.

  - `RepositoryURL string`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `RetryStatus BetaManagedAgentsRepositoryForbiddenErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Repository Not Found Error Object

- `type BetaManagedAgentsRepositoryNotFoundErrorObject`

  The repository host reported the repository as not found.

  - `Type RepositoryNotFoundError`

  - `Message string`

    Human-readable error description.

  - `RepositoryURL string`

    URL of the repository that could not be cloned. Null when it could not be identified.

  - `RetryStatus BetaManagedAgentsRepositoryNotFoundErrorObjectRetryStatusUnion`

    What the client should do next. Always `retrying`: the session keeps running without the repository.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Retry Status Exhausted

- `type BetaManagedAgentsRetryStatusExhausted`

  This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

  - `Type Exhausted`

### Beta Managed Agents Retry Status Retrying

- `type BetaManagedAgentsRetryStatusRetrying`

  The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

  - `Type Retrying`

### Beta Managed Agents Retry Status Terminal

- `type BetaManagedAgentsRetryStatusTerminal`

  The session encountered a terminal error and will transition to `terminated` state.

  - `Type Terminal`

### Beta Managed Agents Search Result Block

- `type BetaManagedAgentsSearchResultBlock`

  A block containing a web search result.

  - `Type SearchResult`

  - `Citations BetaManagedAgentsSearchResultCitations`

    Citation settings for this search result.

    - `Enabled bool`

      Whether citations are enabled for this search result.

  - `Content []BetaManagedAgentsSearchResultContent`

    Array of text content blocks from the search result.

    - `Type Text`

    - `Text string`

      The text content.

      minLength: 1

  - `Source string`

    The URL source of the search result.

    minLength: 1

  - `Title string`

    The title of the search result.

    minLength: 1

### Beta Managed Agents Search Result Citations

- `type BetaManagedAgentsSearchResultCitations`

  Citation settings for a search result.

  - `Enabled bool`

    Whether citations are enabled for this search result.

### Beta Managed Agents Search Result Content

- `type BetaManagedAgentsSearchResultContent`

  Text content within a search result.

  - `Type Text`

  - `Text string`

    The text content.

    minLength: 1

### Beta Managed Agents Send Session Events

- `type BetaManagedAgentsSendSessionEvents`

  Events that were successfully sent to the session.

  - `Data []BetaManagedAgentsSendSessionEventsDataUnion Optional`

    Sent events

    - `type BetaManagedAgentsUserMessageEvent`

      A user message event in the session conversation.

      - `Type UserMessage`

      - `ID string`

        Unique identifier for this event.

      - `Content []BetaManagedAgentsUserMessageEventContentUnion`

        Array of content blocks comprising the user message.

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

      - `ProcessedAt Time Optional`

        Timestamp when the agent finished processing this message.

        format: date-time

    - `type BetaManagedAgentsUserInterruptEvent`

      An interrupt event that pauses agent execution and returns control to the user.

      - `Type UserInterrupt`

      - `ID string`

        Unique identifier for this event.

      - `ProcessedAt Time Optional`

        Timestamp when the interrupt was processed.

        format: date-time

      - `SessionThreadID string Optional`

        If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

    - `type BetaManagedAgentsUserToolConfirmationEvent`

      A tool confirmation event that approves or denies a pending tool execution.

      - `Type UserToolConfirmation`

      - `ID string`

        Unique identifier for this event.

      - `Result BetaManagedAgentsUserToolConfirmationEventResult`

        The confirmation result: 'allow' or 'deny'.

        - `const BetaManagedAgentsUserToolConfirmationEventResultAllow BetaManagedAgentsUserToolConfirmationEventResult = "allow"`

        - `const BetaManagedAgentsUserToolConfirmationEventResultDeny BetaManagedAgentsUserToolConfirmationEventResult = "deny"`

      - `ToolUseID string`

        The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `DenyMessage string Optional`

        Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

        maxLength: 10000

      - `ProcessedAt Time Optional`

        Timestamp when the confirmation was processed.

        format: date-time

      - `SessionThreadID string Optional`

        Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

    - `type BetaManagedAgentsUserCustomToolResultEvent`

      Event sent by the client providing the result of a custom tool execution.

      - `Type UserCustomToolResult`

      - `ID string`

        Unique identifier for this event.

      - `CustomToolUseID string`

        The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

      - `Content []BetaManagedAgentsUserCustomToolResultEventContentUnion Optional`

        The result content returned by the tool.

        - `type BetaManagedAgentsTextBlock`

          Regular text content.

        - `type BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `type BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

          - `Type SearchResult`

          - `Citations BetaManagedAgentsSearchResultCitations`

            Citation settings for this search result.

            - `Enabled bool`

              Whether citations are enabled for this search result.

          - `Content []BetaManagedAgentsSearchResultContent`

            Array of text content blocks from the search result.

            - `Type Text`

            - `Text string`

              The text content.

              minLength: 1

          - `Source string`

            The URL source of the search result.

            minLength: 1

          - `Title string`

            The title of the search result.

            minLength: 1

      - `IsError bool Optional`

        Whether the tool execution resulted in an error.

      - `ProcessedAt Time Optional`

        Timestamp when this result was processed.

        format: date-time

      - `SessionThreadID string Optional`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `type BetaManagedAgentsUserDefineOutcomeEvent`

      Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

      - `Type UserDefineOutcome`

      - `ID string`

        Unique identifier for this event.

      - `Description string`

        What the agent should produce. Copied from the input event.

      - `MaxIterations int64`

        Evaluate-then-revise cycles before giving up. Default 3, max 20.

        format: int32

      - `OutcomeID string`

        Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

      - `ProcessedAt Time`

        Timestamp when the outcome was accepted.

        format: date-time

      - `Rubric BetaManagedAgentsUserDefineOutcomeEventRubricUnion`

        How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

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

    - `type BetaManagedAgentsUserToolResultEvent`

      Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

      - `Type UserToolResult`

      - `ID string`

        Unique identifier for this event.

      - `ToolUseID string`

        The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

      - `Content []BetaManagedAgentsUserToolResultEventContentUnion Optional`

        The result content returned by the tool.

        - `type BetaManagedAgentsTextBlock`

          Regular text content.

        - `type BetaManagedAgentsImageBlock`

          Image content specified directly as base64 data or as a reference via a URL.

        - `type BetaManagedAgentsDocumentBlock`

          Document content, either specified directly as base64 data, as text, or as a reference via a URL.

        - `type BetaManagedAgentsSearchResultBlock`

          A block containing a web search result.

      - `IsError bool Optional`

        Whether the tool execution resulted in an error.

      - `ProcessedAt Time Optional`

        Timestamp when this result was processed.

        format: date-time

      - `SessionThreadID string Optional`

        Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

    - `type BetaManagedAgentsSystemMessageEvent`

      A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

      - `Type SystemMessage`

      - `ID string`

        Unique identifier for this event.

      - `Content []BetaManagedAgentsSystemContentBlock`

        System content blocks. Text-only.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

      - `ProcessedAt Time Optional`

        Timestamp when this system message was processed.

        format: date-time

### Beta Managed Agents Session Budget Reached

- `type BetaManagedAgentsSessionBudgetReached`

  The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

  - `Type BudgetReached`

### Beta Managed Agents Session Deleted Event

- `type BetaManagedAgentsSessionDeletedEvent`

  Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

  - `Type SessionDeleted`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when the session was deleted.

    format: date-time

### Beta Managed Agents Session End Turn

- `type BetaManagedAgentsSessionEndTurn`

  The agent completed its turn naturally and is ready for the next user message.

  - `Type EndTurn`

### Beta Managed Agents Session Error Event

- `type BetaManagedAgentsSessionErrorEvent`

  An error event indicating a problem occurred during session execution.

  - `Type SessionError`

  - `ID string`

    Unique identifier for this event.

  - `Error BetaManagedAgentsSessionErrorEventErrorUnion`

    - `type BetaManagedAgentsUnknownErrorObject`

      An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

      - `Type UnknownError`

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsUnknownErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `Type Retrying`

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `Type Exhausted`

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

          - `Type Terminal`

    - `type BetaManagedAgentsModelOverloadedErrorObject`

      The model is currently overloaded. Emitted after automatic retries are exhausted.

      - `Type ModelOverloadedError`

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsModelOverloadedErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsModelRateLimitedErrorObject`

      The model request was rate-limited.

      - `Type ModelRateLimitedError`

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsModelRateLimitedErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsModelRequestFailedErrorObject`

      A model request failed for a reason other than overload or rate-limiting.

      - `Type ModelRequestFailedError`

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsModelRequestFailedErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsMCPConnectionFailedErrorObject`

      Failed to connect to an MCP server.

      - `Type MCPConnectionFailedError`

      - `MCPServerName string`

        Name of the MCP server that failed to connect.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsMCPConnectionFailedErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsMCPAuthenticationFailedErrorObject`

      Authentication to an MCP server failed.

      - `Type MCPAuthenticationFailedError`

      - `MCPServerName string`

        Name of the MCP server that failed authentication.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsMCPAuthenticationFailedErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsBillingErrorObject`

      The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

      - `Type BillingError`

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsBillingErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsCredentialHostUnreachableErrorObject`

      An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

      - `Type CredentialHostUnreachableError`

      - `CredentialID string`

        ID of the affected credential.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsCredentialHostUnreachableErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

      - `VaultID string`

        ID of the vault containing the affected credential.

    - `type BetaManagedAgentsToolUseLimitReachedErrorObject`

      The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

      - `Type ToolUseLimitReachedError`

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsToolUseLimitReachedErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsCompactionLimitReachedErrorObject`

      The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

      - `Type CompactionLimitReachedError`

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsCompactionLimitReachedErrorObjectRetryStatusUnion`

        What the client should do next.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsRepositoryAuthenticationErrorObject`

      The repository host rejected the credentials, or required credentials and received none.

      - `Type RepositoryAuthenticationError`

      - `Message string`

        Human-readable error description.

      - `RepositoryURL string`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `RetryStatus BetaManagedAgentsRepositoryAuthenticationErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsRepositoryForbiddenErrorObject`

      The repository host refused access to the repository.

      - `Type RepositoryForbiddenError`

      - `Message string`

        Human-readable error description.

      - `RepositoryURL string`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `RetryStatus BetaManagedAgentsRepositoryForbiddenErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsRepositoryNotFoundErrorObject`

      The repository host reported the repository as not found.

      - `Type RepositoryNotFoundError`

      - `Message string`

        Human-readable error description.

      - `RepositoryURL string`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `RetryStatus BetaManagedAgentsRepositoryNotFoundErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsRepositoryCheckoutErrorObject`

      The requested branch or commit does not exist in the repository.

      - `Type RepositoryCheckoutError`

      - `Message string`

        Human-readable error description.

      - `RepositoryURL string`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `RetryStatus BetaManagedAgentsRepositoryCheckoutErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsRepositoryCloneErrorObject`

      The repository could not be cloned.

      - `Type RepositoryCloneError`

      - `Message string`

        Human-readable error description.

      - `RepositoryURL string`

        URL of the repository that could not be cloned. Null when it could not be identified.

      - `RetryStatus BetaManagedAgentsRepositoryCloneErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the repository.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsMediaDownloadFailedErrorObject`

      The agent went on without an image or document, because its URL could not be downloaded.

      - `Type MediaDownloadFailedError`

      - `ContentIndex int64`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `EventID string`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsMediaDownloadFailedErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsMediaProcessingFailedErrorObject`

      The agent went on without an image or document, because its content could not be read.

      - `Type MediaProcessingFailedError`

      - `ContentIndex int64`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `EventID string`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsMediaProcessingFailedErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsImageDimensionsTooLargeErrorObject`

      The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

      - `Type ImageDimensionsTooLargeError`

      - `ContentIndex int64`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `EventID string`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsImageDimensionsTooLargeErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsFileNotFoundErrorObject`

      The agent went on without an image or document, because its File no longer exists or the session cannot access it.

      - `Type FileNotFoundError`

      - `ContentIndex int64`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `EventID string`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsFileNotFoundErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

    - `type BetaManagedAgentsMediaRejectedErrorObject`

      The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

      - `Type MediaRejectedError`

      - `ContentIndex int64`

        The block's zero-based position in that event's `content`. Null when the position is not known.

        format: int32

      - `EventID string`

        The `id` of the event whose `content` holds the block. Null when the event is not known.

      - `Message string`

        Human-readable error description.

      - `RetryStatus BetaManagedAgentsMediaRejectedErrorObjectRetryStatusUnion`

        What the client should do next. Always `retrying`: the session keeps running without the content block.

        - `type BetaManagedAgentsRetryStatusRetrying`

          The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

        - `type BetaManagedAgentsRetryStatusExhausted`

          This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

        - `type BetaManagedAgentsRetryStatusTerminal`

          The session encountered a terminal error and will transition to `terminated` state.

  - `ProcessedAt Time`

    Timestamp when the error occurred.

    format: date-time

### Beta Managed Agents Session Event

- `type BetaManagedAgentsSessionEventUnion interface{…}`

  Union type for all event types in a session.

  - `type BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `Type UserMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsUserMessageEventContentUnion`

      Array of content blocks comprising the user message.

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

    - `ProcessedAt Time Optional`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `type BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `Type UserInterrupt`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time Optional`

      Timestamp when the interrupt was processed.

      format: date-time

    - `SessionThreadID string Optional`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `type BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `Type UserToolConfirmation`

    - `ID string`

      Unique identifier for this event.

    - `Result BetaManagedAgentsUserToolConfirmationEventResult`

      The confirmation result: 'allow' or 'deny'.

      - `const BetaManagedAgentsUserToolConfirmationEventResultAllow BetaManagedAgentsUserToolConfirmationEventResult = "allow"`

      - `const BetaManagedAgentsUserToolConfirmationEventResultDeny BetaManagedAgentsUserToolConfirmationEventResult = "deny"`

    - `ToolUseID string`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `DenyMessage string Optional`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `ProcessedAt Time Optional`

      Timestamp when the confirmation was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `Type UserCustomToolResult`

    - `ID string`

      Unique identifier for this event.

    - `CustomToolUseID string`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `Content []BetaManagedAgentsUserCustomToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `Type SearchResult`

        - `Citations BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `Enabled bool`

            Whether citations are enabled for this search result.

        - `Content []BetaManagedAgentsSearchResultContent`

          Array of text content blocks from the search result.

          - `Type Text`

          - `Text string`

            The text content.

            minLength: 1

        - `Source string`

          The URL source of the search result.

          minLength: 1

        - `Title string`

          The title of the search result.

          minLength: 1

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `Type AgentCustomToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the custom tool being called.

    - `ProcessedAt Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `Type AlwaysAllow`

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `Type AlwaysAsk`

      - `type BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `Type Auto`

        - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

          The server's judgement for this invocation.

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `Type Allow`

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `Type Ask`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `Type Deny`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `Type AgentMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentMessageEventContentUnion`

      Array of text blocks comprising the agent response.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when this response was generated.

      format: date-time

  - `type BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `Type AgentThinking`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `type BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `Type AgentMCPToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `MCPServerName string`

      Name of the MCP server providing the tool.

    - `Name string`

      Name of the MCP tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `Type AgentMCPToolResult`

    - `ID string`

      Unique identifier for this event.

    - `MCPToolUseID string`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Content []BetaManagedAgentsAgentMCPToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `Type AgentToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the agent tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `Type AgentToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to.

    - `Content []BetaManagedAgentsAgentToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `Type AgentThreadMessageReceived`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageReceivedEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `FromSessionThreadID string`

      Public `sthr_` ID of the thread that sent the message.

    - `ProcessedAt Time`

      Timestamp when the message was received.

      format: date-time

    - `FromAgentName string Optional`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `type BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `Type AgentThreadMessageSent`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageSentEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when the message was sent.

      format: date-time

    - `ToSessionThreadID string`

      Public `sthr_` ID of the thread the message was sent to.

    - `ToAgentName string Optional`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `type BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `Type AgentThreadContextCompacted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when compaction was processed.

      format: date-time

  - `type BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `Type SessionError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsSessionErrorEventErrorUnion`

      - `type BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `Type UnknownError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsUnknownErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `Type Retrying`

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `Type Exhausted`

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `Type Terminal`

      - `type BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `Type ModelOverloadedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelOverloadedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `Type ModelRateLimitedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRateLimitedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `Type ModelRequestFailedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRequestFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `Type MCPConnectionFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed to connect.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPConnectionFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `Type MCPAuthenticationFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed authentication.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPAuthenticationFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `Type BillingError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsBillingErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `Type CredentialHostUnreachableError`

        - `CredentialID string`

          ID of the affected credential.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCredentialHostUnreachableErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `VaultID string`

          ID of the vault containing the affected credential.

      - `type BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type ToolUseLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsToolUseLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type CompactionLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCompactionLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `Type RepositoryAuthenticationError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryAuthenticationErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `Type RepositoryForbiddenError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryForbiddenErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `Type RepositoryNotFoundError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `Type RepositoryCheckoutError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCheckoutErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `Type RepositoryCloneError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCloneErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `Type MediaDownloadFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaDownloadFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `Type MediaProcessingFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaProcessingFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `Type ImageDimensionsTooLargeError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsImageDimensionsTooLargeErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `Type FileNotFoundError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsFileNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `Type MediaRejectedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaRejectedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `ProcessedAt Time`

      Timestamp when the error occurred.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `Type SessionStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `Type SessionStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `Type SessionStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `Type Refusal`

      - `Category BetaManagedAgentsSessionRefusalStopDetailsCategory`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCyber BetaManagedAgentsSessionRefusalStopDetailsCategory = "cyber"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryBio BetaManagedAgentsSessionRefusalStopDetailsCategory = "bio"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryFrontierLLM BetaManagedAgentsSessionRefusalStopDetailsCategory = "frontier_llm"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryReasoningExtraction BetaManagedAgentsSessionRefusalStopDetailsCategory = "reasoning_extraction"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryGeneralHarms BetaManagedAgentsSessionRefusalStopDetailsCategory = "general_harms"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCryptanalysis BetaManagedAgentsSessionRefusalStopDetailsCategory = "cryptanalysis"`

      - `Explanation string`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `StopReason BetaManagedAgentsSessionStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `Type EndTurn`

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `Type RequiresAction`

        - `EventIDs []string`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `Type RetriesExhausted`

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `Type BudgetReached`

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `Type Refusal`

  - `type BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `Type SessionStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `Type SessionThreadCreated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the callable agent the thread runs.

    - `ProcessedAt Time`

      Timestamp when the thread was created.

      format: date-time

    - `SessionThreadID string`

      Public `sthr_` ID of the newly created thread.

    - `WorkflowRunID string`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `type BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `Type SpanOutcomeEvaluationStart`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `Type SpanOutcomeEvaluationEnd`

    - `ID string`

      Unique identifier for this event.

    - `Explanation string`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeEvaluationStartID string`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `Result string`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `Usage BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `CacheCreationInputTokens int64`

        Tokens used to create prompt cache in this request.

        format: int32

      - `CacheReadInputTokens int64`

        Tokens read from prompt cache in this request.

        format: int32

      - `InputTokens int64`

        Input tokens consumed by this request.

        format: int32

      - `OutputTokens int64`

        Output tokens generated by this request.

        format: int32

      - `Speed BetaManagedAgentsSpanModelUsageSpeed Optional`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `const BetaManagedAgentsSpanModelUsageSpeedStandard BetaManagedAgentsSpanModelUsageSpeed = "standard"`

        - `const BetaManagedAgentsSpanModelUsageSpeedFast BetaManagedAgentsSpanModelUsageSpeed = "fast"`

  - `type BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `Type SpanModelRequestStart`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the model request started.

      format: date-time

  - `type BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `Type SpanModelRequestEnd`

    - `ID string`

      Unique identifier for this event.

    - `IsError bool`

      Whether the model request resulted in an error.

    - `ModelRequestStartID string`

      The id of the corresponding `span.model_request_start` event.

    - `ModelUsage BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `ProcessedAt Time`

      Timestamp when the model request completed.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `Type SpanOutcomeEvaluationOngoing`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `type BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `Type UserDefineOutcome`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      What the agent should produce. Copied from the input event.

    - `MaxIterations int64`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `OutcomeID string`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `ProcessedAt Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `Rubric BetaManagedAgentsUserDefineOutcomeEventRubricUnion`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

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

  - `type BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `Type SessionDeleted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the session was deleted.

      format: date-time

  - `type BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that started running.

  - `type BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that went idle.

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `StopReason BetaManagedAgentsSessionThreadStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `type BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that terminated.

  - `type BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `Type UserToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `Content []BetaManagedAgentsUserToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that is retrying.

  - `type BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `Type SessionUpdated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the update was applied.

      format: date-time

    - `Agent BetaManagedAgentsSessionAgent Optional`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `Type Agent`

      - `ID string`

      - `Description string`

      - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `type BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `Type AWSRole`

          - `RoleARN string`

            The IAM role's ARN.

        - `type BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `Type ServiceAccount`

      - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

        - `Type URL`

        - `Name string`

        - `URL string`

      - `Model BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `ID BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `const BetaManagedAgentsModelClaudeOpus5_6 BetaManagedAgentsModel = "claude-opus-5-6"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeSonnet5_6 BetaManagedAgentsModel = "claude-sonnet-5-6"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5_2 BetaManagedAgentsModel = "claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `const BetaManagedAgentsModelClaudeHaiku5_5 BetaManagedAgentsModel = "claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `const BetaManagedAgentsModelClaudeSonnet5_5 BetaManagedAgentsModel = "claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeOpus5_5 BetaManagedAgentsModel = "claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeFable5_1 BetaManagedAgentsModel = "claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `const BetaManagedAgentsModelClaudeSonnet5 BetaManagedAgentsModel = "claude-sonnet-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5 BetaManagedAgentsModel = "claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `const BetaManagedAgentsModelClaudeOpus5 BetaManagedAgentsModel = "claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_8 BetaManagedAgentsModel = "claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_7 BetaManagedAgentsModel = "claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_6 BetaManagedAgentsModel = "claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeSonnet4_6 BetaManagedAgentsModel = "claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `const BetaManagedAgentsModelClaudeHaiku4_5 BetaManagedAgentsModel = "claude-haiku-4-5"`

          - `const BetaManagedAgentsModelClaudeHaiku4_5_20251001 BetaManagedAgentsModel = "claude-haiku-4-5-20251001"`

          - `const BetaManagedAgentsModelClaudeOpus4_5 BetaManagedAgentsModel = "claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_5_20251101 BetaManagedAgentsModel = "claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `Effort BetaManagedAgentsModelConfigEffortUnion Optional`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `type BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `Type Low`

          - `type BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `Type Medium`

          - `type BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `Type High`

          - `type BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `Type Xhigh`

          - `type BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `Type Max`

        - `InferenceGeo string Optional`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `Speed BetaManagedAgentsModelConfigSpeed Optional`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `const BetaManagedAgentsModelConfigSpeedStandard BetaManagedAgentsModelConfigSpeed = "standard"`

          - `const BetaManagedAgentsModelConfigSpeedFast BetaManagedAgentsModelConfigSpeed = "fast"`

      - `Multiagent BetaManagedAgentsSessionMultiagentUnion`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `type BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `Type Coordinator`

          - `Agents []BetaManagedAgentsSessionMultiagentCoordinatorAgentUnion`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `type BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `Type Agent`

              - `ID string`

              - `Description string`

              - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Type URL`

                - `Name string`

                - `URL string`

              - `Model BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `Name string`

              - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `type BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `Type Anthropic`

                  - `SkillID string`

                  - `Version string`

                - `type BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `Type Custom`

                  - `SkillID string`

                  - `Version string`

              - `System string`

              - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `type BetaManagedAgentsAgentToolset20260401`

                  - `Type AgentToolset20260401`

                  - `Configs []BetaManagedAgentsAgentToolConfigUnion`

                    - `type BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `Type Bash`

                      - `Enabled bool`

                      - `Name Bash`

                      - `PermissionPolicy BetaManagedAgentsBashToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `Type AlwaysAllow`

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `Type AlwaysAsk`

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `Type Auto`

                    - `type BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `Type Edit`

                      - `Enabled bool`

                      - `Name Edit`

                      - `PermissionPolicy BetaManagedAgentsEditToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `Type Read`

                      - `Enabled bool`

                      - `Name Read`

                      - `PermissionPolicy BetaManagedAgentsReadToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `Type Write`

                      - `Enabled bool`

                      - `Name Write`

                      - `PermissionPolicy BetaManagedAgentsWriteToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `Type Glob`

                      - `Enabled bool`

                      - `Name Glob`

                      - `PermissionPolicy BetaManagedAgentsGlobToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `Type Grep`

                      - `Enabled bool`

                      - `Name Grep`

                      - `PermissionPolicy BetaManagedAgentsGrepToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `Type WebFetch`

                      - `Enabled bool`

                      - `Name WebFetch`

                      - `PermissionPolicy BetaManagedAgentsWebFetchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `URLSources BetaManagedAgentsWebFetchURLSources`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `ClientToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `Type All`

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `Type None`

                          - `type BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `Type Only`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `type BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `Type Except`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `ServerToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `UserInput BetaManagedAgentsWebFetchURLSourceUserInputUnion`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `MaxContentTokens int64 Optional`

                        format: int32

                    - `type BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `Type WebSearch`

                      - `Enabled bool`

                      - `Name WebSearch`

                      - `PermissionPolicy BetaManagedAgentsWebSearchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `UserLocation BetaManagedAgentsUserLocation Optional`

                        Approximate user location for search result localization.

                        - `Type Approximate`

                          Location precision. Only "approximate" is supported.

                        - `City string Optional`

                          City name.

                          minLength: 1, maxLength: 255

                        - `Country string Optional`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `Region string Optional`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `Timezone string Optional`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `DefaultConfig BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsAgentToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `type BetaManagedAgentsMCPToolset`

                  - `Type MCPToolset`

                  - `Configs []BetaManagedAgentsMCPToolConfig`

                    - `Enabled bool`

                    - `Name string`

                    - `PermissionPolicy BetaManagedAgentsMCPToolConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `DefaultConfig BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsMCPToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `MCPServerName string`

                - `type BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `Type Custom`

                  - `Description string`

                  - `InputSchema BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `Type Object`

                    - `Properties map[string]any Optional`

                    - `Required []string Optional`

                  - `Name string`

                  - `PermissionPolicy BetaManagedAgentsCustomToolPermissionPolicyUnion Optional`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `type BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `type BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `type BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `Version int64`

                format: int32

            - `type BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `Type Advisor`

              - `Model string`

                The advisor model id.

        - `type BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `Type Multiagent20261001`

          - `Advisor BetaManagedAgentsMultiagentAdvisorUnion`

            Whether the session's primary thread can consult an advisor model.

            - `type BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `Type Enabled`

              - `Model string`

                The advisor model id.

            - `type BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `Type Disabled`

          - `Subagents BetaManagedAgentsSessionMultiagentSubagentsUnion`

            Whether the agent can spawn session threads.

            - `type BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `type BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `Type Enabled`

                - `type BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `Type Disabled`

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `Type Disabled`

          - `Workflows BetaManagedAgentsSessionMultiagentWorkflowsUnion`

            Whether the agent can start workflow runs.

            - `type BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether a run's plan can define inline agents, which are not saved.

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `Type Disabled`

      - `Name string`

      - `Skills []BetaManagedAgentsSessionAgentSkillUnion`

        - `type BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `type BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `System string`

      - `Tools []BetaManagedAgentsSessionAgentToolUnion`

        - `type BetaManagedAgentsAgentToolset20260401`

        - `type BetaManagedAgentsMCPToolset`

        - `type BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `Version int64`

        format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `Type Limit`

      - `MaxListCost BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `Amount string`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `Currency BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `Metadata map[string]string Optional`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `Title string Optional`

      The session's new title. Present only when the update changed it.

  - `type BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `Type SystemMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsSystemContentBlock`

      System content blocks. Text-only.

      - `Type Text`

      - `Text string`

        The text content.

        minLength: 1

    - `ProcessedAt Time Optional`

      Timestamp when this system message was processed.

      format: date-time

  - `type BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `Type SessionUsage`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `Usage BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `ActiveSeconds float64 Optional`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `CacheCreation BetaManagedAgentsCacheCreationUsage Optional`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `Ephemeral1hInputTokens int64 Optional`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `Ephemeral5mInputTokens int64 Optional`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `CacheReadInputTokens int64 Optional`

        Total tokens read from prompt cache.

        format: int64

      - `InputTokens int64 Optional`

        Total input tokens consumed across all turns.

        format: int64

      - `ListCost BetaMonetaryAmount Optional`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `OutputTokens int64 Optional`

        Total output tokens generated across all turns.

        format: int64

      - `ServerToolUse BetaManagedAgentsServerToolUsage Optional`

        Cumulative server-executed tool usage across all turns.

        - `WebFetchRequests int64 Optional`

          Number of server-executed web fetch requests.

          format: int32

        - `WebSearchRequests int64 Optional`

          Number of server-executed web search requests.

          format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `type BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `Type WorkflowRunCreated`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `Name string`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `Phases []BetaManagedAgentsWorkflowRunPhase`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `ID string`

        Unique identifier for the phase.

      - `Description string`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `Name string`

        Name that the agent gave the phase, passed on as written.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `Type WorkflowRunStatusEnded`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Result BetaManagedAgentsWorkflowRunResultUnion`

      How the run ended.

      - `type BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `Type Completed`

      - `type BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `Type Error`

        - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

          Why the run did not finish.

          - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `Type TimeoutError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `Type ProgramError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `Type UnknownError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `Type ThreadLimitError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `Type MaxWorkflowRunsError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `Type Stopped`

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `Type WorkflowRunPhaseStarted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `Type WorkflowRunPhaseEnded`

    - `ID string`

      Unique identifier for this event.

    - `PhaseStartedID string`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `Type WorkflowRunStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `Type WorkflowRunStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `Type WorkflowRunError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

      Why the run did not finish, or was not created.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Beta Managed Agents Session Event Type

- `type BetaManagedAgentsSessionEventType string`

  The `type` of a session event.

  - `const BetaManagedAgentsSessionEventTypeUserMessage BetaManagedAgentsSessionEventType = "user.message"`

  - `const BetaManagedAgentsSessionEventTypeUserInterrupt BetaManagedAgentsSessionEventType = "user.interrupt"`

  - `const BetaManagedAgentsSessionEventTypeUserToolConfirmation BetaManagedAgentsSessionEventType = "user.tool_confirmation"`

  - `const BetaManagedAgentsSessionEventTypeUserCustomToolResult BetaManagedAgentsSessionEventType = "user.custom_tool_result"`

  - `const BetaManagedAgentsSessionEventTypeAgentCustomToolUse BetaManagedAgentsSessionEventType = "agent.custom_tool_use"`

  - `const BetaManagedAgentsSessionEventTypeAgentMessage BetaManagedAgentsSessionEventType = "agent.message"`

  - `const BetaManagedAgentsSessionEventTypeAgentThinking BetaManagedAgentsSessionEventType = "agent.thinking"`

  - `const BetaManagedAgentsSessionEventTypeAgentMCPToolUse BetaManagedAgentsSessionEventType = "agent.mcp_tool_use"`

  - `const BetaManagedAgentsSessionEventTypeAgentMCPToolResult BetaManagedAgentsSessionEventType = "agent.mcp_tool_result"`

  - `const BetaManagedAgentsSessionEventTypeAgentToolUse BetaManagedAgentsSessionEventType = "agent.tool_use"`

  - `const BetaManagedAgentsSessionEventTypeAgentToolResult BetaManagedAgentsSessionEventType = "agent.tool_result"`

  - `const BetaManagedAgentsSessionEventTypeAgentThreadMessageReceived BetaManagedAgentsSessionEventType = "agent.thread_message_received"`

  - `const BetaManagedAgentsSessionEventTypeAgentThreadMessageSent BetaManagedAgentsSessionEventType = "agent.thread_message_sent"`

  - `const BetaManagedAgentsSessionEventTypeAgentThreadContextCompacted BetaManagedAgentsSessionEventType = "agent.thread_context_compacted"`

  - `const BetaManagedAgentsSessionEventTypeSessionError BetaManagedAgentsSessionEventType = "session.error"`

  - `const BetaManagedAgentsSessionEventTypeSessionStatusRescheduled BetaManagedAgentsSessionEventType = "session.status_rescheduled"`

  - `const BetaManagedAgentsSessionEventTypeSessionStatusRunning BetaManagedAgentsSessionEventType = "session.status_running"`

  - `const BetaManagedAgentsSessionEventTypeSessionStatusIdle BetaManagedAgentsSessionEventType = "session.status_idle"`

  - `const BetaManagedAgentsSessionEventTypeSessionStatusTerminated BetaManagedAgentsSessionEventType = "session.status_terminated"`

  - `const BetaManagedAgentsSessionEventTypeSessionThreadCreated BetaManagedAgentsSessionEventType = "session.thread_created"`

  - `const BetaManagedAgentsSessionEventTypeSpanOutcomeEvaluationStart BetaManagedAgentsSessionEventType = "span.outcome_evaluation_start"`

  - `const BetaManagedAgentsSessionEventTypeSpanOutcomeEvaluationEnd BetaManagedAgentsSessionEventType = "span.outcome_evaluation_end"`

  - `const BetaManagedAgentsSessionEventTypeSpanModelRequestStart BetaManagedAgentsSessionEventType = "span.model_request_start"`

  - `const BetaManagedAgentsSessionEventTypeSpanModelRequestEnd BetaManagedAgentsSessionEventType = "span.model_request_end"`

  - `const BetaManagedAgentsSessionEventTypeSpanOutcomeEvaluationOngoing BetaManagedAgentsSessionEventType = "span.outcome_evaluation_ongoing"`

  - `const BetaManagedAgentsSessionEventTypeUserDefineOutcome BetaManagedAgentsSessionEventType = "user.define_outcome"`

  - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusRunning BetaManagedAgentsSessionEventType = "session.thread_status_running"`

  - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusIdle BetaManagedAgentsSessionEventType = "session.thread_status_idle"`

  - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusTerminated BetaManagedAgentsSessionEventType = "session.thread_status_terminated"`

  - `const BetaManagedAgentsSessionEventTypeUserToolResult BetaManagedAgentsSessionEventType = "user.tool_result"`

  - `const BetaManagedAgentsSessionEventTypeSessionThreadStatusRescheduled BetaManagedAgentsSessionEventType = "session.thread_status_rescheduled"`

  - `const BetaManagedAgentsSessionEventTypeSessionUpdated BetaManagedAgentsSessionEventType = "session.updated"`

  - `const BetaManagedAgentsSessionEventTypeSystemMessage BetaManagedAgentsSessionEventType = "system.message"`

  - `const BetaManagedAgentsSessionEventTypeSessionUsage BetaManagedAgentsSessionEventType = "session.usage"`

  - `const BetaManagedAgentsSessionEventTypeWorkflowRunCreated BetaManagedAgentsSessionEventType = "workflow_run.created"`

  - `const BetaManagedAgentsSessionEventTypeWorkflowRunStatusRunning BetaManagedAgentsSessionEventType = "workflow_run.status_running"`

  - `const BetaManagedAgentsSessionEventTypeWorkflowRunStatusIdle BetaManagedAgentsSessionEventType = "workflow_run.status_idle"`

  - `const BetaManagedAgentsSessionEventTypeWorkflowRunStatusEnded BetaManagedAgentsSessionEventType = "workflow_run.status_ended"`

  - `const BetaManagedAgentsSessionEventTypeWorkflowRunError BetaManagedAgentsSessionEventType = "workflow_run.error"`

  - `const BetaManagedAgentsSessionEventTypeWorkflowRunPhaseStarted BetaManagedAgentsSessionEventType = "workflow_run.phase_started"`

  - `const BetaManagedAgentsSessionEventTypeWorkflowRunPhaseEnded BetaManagedAgentsSessionEventType = "workflow_run.phase_ended"`

### Beta Managed Agents Session Refusal

- `type BetaManagedAgentsSessionRefusal`

  The turn ended because the model's response was refused, for example by a safety classifier.

  - `Type Refusal`

### Beta Managed Agents Session Refusal Stop Details

- `type BetaManagedAgentsSessionRefusalStopDetails`

  Structured information about a refusal.

  - `Type Refusal`

  - `Category BetaManagedAgentsSessionRefusalStopDetailsCategory`

    The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

    - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCyber BetaManagedAgentsSessionRefusalStopDetailsCategory = "cyber"`

    - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryBio BetaManagedAgentsSessionRefusalStopDetailsCategory = "bio"`

    - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryFrontierLLM BetaManagedAgentsSessionRefusalStopDetailsCategory = "frontier_llm"`

    - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryReasoningExtraction BetaManagedAgentsSessionRefusalStopDetailsCategory = "reasoning_extraction"`

    - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryGeneralHarms BetaManagedAgentsSessionRefusalStopDetailsCategory = "general_harms"`

    - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCryptanalysis BetaManagedAgentsSessionRefusalStopDetailsCategory = "cryptanalysis"`

  - `Explanation string`

    Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

### Beta Managed Agents Session Requires Action

- `type BetaManagedAgentsSessionRequiresAction`

  The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

  - `Type RequiresAction`

  - `EventIDs []string`

    The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

### Beta Managed Agents Session Retries Exhausted

- `type BetaManagedAgentsSessionRetriesExhausted`

  The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

  - `Type RetriesExhausted`

### Beta Managed Agents Session Status Idle Event

- `type BetaManagedAgentsSessionStatusIdleEvent`

  Indicates the agent has paused and is awaiting user input.

  - `Type SessionStatusIdle`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp of status change.

    format: date-time

  - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

    Structured information about why the session stopped. `null` when there is nothing more to report.

    - `Type Refusal`

    - `Category BetaManagedAgentsSessionRefusalStopDetailsCategory`

      The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCyber BetaManagedAgentsSessionRefusalStopDetailsCategory = "cyber"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryBio BetaManagedAgentsSessionRefusalStopDetailsCategory = "bio"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryFrontierLLM BetaManagedAgentsSessionRefusalStopDetailsCategory = "frontier_llm"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryReasoningExtraction BetaManagedAgentsSessionRefusalStopDetailsCategory = "reasoning_extraction"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryGeneralHarms BetaManagedAgentsSessionRefusalStopDetailsCategory = "general_harms"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCryptanalysis BetaManagedAgentsSessionRefusalStopDetailsCategory = "cryptanalysis"`

    - `Explanation string`

      Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

  - `StopReason BetaManagedAgentsSessionStatusIdleEventStopReasonUnion`

    - `type BetaManagedAgentsSessionEndTurn`

      The agent completed its turn naturally and is ready for the next user message.

      - `Type EndTurn`

    - `type BetaManagedAgentsSessionRequiresAction`

      The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `Type RequiresAction`

      - `EventIDs []string`

        The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

    - `type BetaManagedAgentsSessionRetriesExhausted`

      The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `Type RetriesExhausted`

    - `type BetaManagedAgentsSessionBudgetReached`

      The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `Type BudgetReached`

    - `type BetaManagedAgentsSessionRefusal`

      The turn ended because the model's response was refused, for example by a safety classifier.

      - `Type Refusal`

### Beta Managed Agents Session Status Rescheduled Event

- `type BetaManagedAgentsSessionStatusRescheduledEvent`

  Indicates the session is recovering from an error state and is rescheduled for execution.

  - `Type SessionStatusRescheduled`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp of status change.

    format: date-time

### Beta Managed Agents Session Status Running Event

- `type BetaManagedAgentsSessionStatusRunningEvent`

  Indicates the session is actively running and the agent is working.

  - `Type SessionStatusRunning`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp of status change.

    format: date-time

### Beta Managed Agents Session Status Terminated Event

- `type BetaManagedAgentsSessionStatusTerminatedEvent`

  Indicates the session has terminated, either due to an error or completion.

  - `Type SessionStatusTerminated`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp of status change.

    format: date-time

### Beta Managed Agents Session Thread Created Event

- `type BetaManagedAgentsSessionThreadCreatedEvent`

  Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

  - `Type SessionThreadCreated`

  - `ID string`

    Unique identifier for this event.

  - `AgentName string`

    Name of the callable agent the thread runs.

  - `ProcessedAt Time`

    Timestamp when the thread was created.

    format: date-time

  - `SessionThreadID string`

    Public `sthr_` ID of the newly created thread.

  - `WorkflowRunID string`

    Identifier of the workflow run that created the thread, or `null` for any other thread.

### Beta Managed Agents Session Thread Status Idle Event

- `type BetaManagedAgentsSessionThreadStatusIdleEvent`

  A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `Type SessionThreadStatusIdle`

  - `ID string`

    Unique identifier for this event.

  - `AgentName string`

    Name of the agent the thread runs.

  - `ProcessedAt Time`

    Timestamp of the status transition.

    format: date-time

  - `SessionThreadID string`

    Public sthr_ ID of the thread that went idle.

  - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

    Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `Type Refusal`

    - `Category BetaManagedAgentsSessionRefusalStopDetailsCategory`

      The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCyber BetaManagedAgentsSessionRefusalStopDetailsCategory = "cyber"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryBio BetaManagedAgentsSessionRefusalStopDetailsCategory = "bio"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryFrontierLLM BetaManagedAgentsSessionRefusalStopDetailsCategory = "frontier_llm"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryReasoningExtraction BetaManagedAgentsSessionRefusalStopDetailsCategory = "reasoning_extraction"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryGeneralHarms BetaManagedAgentsSessionRefusalStopDetailsCategory = "general_harms"`

      - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCryptanalysis BetaManagedAgentsSessionRefusalStopDetailsCategory = "cryptanalysis"`

    - `Explanation string`

      Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

  - `StopReason BetaManagedAgentsSessionThreadStatusIdleEventStopReasonUnion`

    - `type BetaManagedAgentsSessionEndTurn`

      The agent completed its turn naturally and is ready for the next user message.

      - `Type EndTurn`

    - `type BetaManagedAgentsSessionRequiresAction`

      The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `Type RequiresAction`

      - `EventIDs []string`

        The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

    - `type BetaManagedAgentsSessionRetriesExhausted`

      The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `Type RetriesExhausted`

    - `type BetaManagedAgentsSessionBudgetReached`

      The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `Type BudgetReached`

    - `type BetaManagedAgentsSessionRefusal`

      The turn ended because the model's response was refused, for example by a safety classifier.

      - `Type Refusal`

### Beta Managed Agents Session Thread Status Rescheduled Event

- `type BetaManagedAgentsSessionThreadStatusRescheduledEvent`

  A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `Type SessionThreadStatusRescheduled`

  - `ID string`

    Unique identifier for this event.

  - `AgentName string`

    Name of the agent the thread runs.

  - `ProcessedAt Time`

    Timestamp of the status transition.

    format: date-time

  - `SessionThreadID string`

    Public sthr_ ID of the thread that is retrying.

### Beta Managed Agents Session Thread Status Running Event

- `type BetaManagedAgentsSessionThreadStatusRunningEvent`

  A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `Type SessionThreadStatusRunning`

  - `ID string`

    Unique identifier for this event.

  - `AgentName string`

    Name of the agent the thread runs.

  - `ProcessedAt Time`

    Timestamp of the status transition.

    format: date-time

  - `SessionThreadID string`

    Public sthr_ ID of the thread that started running.

### Beta Managed Agents Session Thread Status Terminated Event

- `type BetaManagedAgentsSessionThreadStatusTerminatedEvent`

  A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

  - `Type SessionThreadStatusTerminated`

  - `ID string`

    Unique identifier for this event.

  - `AgentName string`

    Name of the agent the thread runs.

  - `ProcessedAt Time`

    Timestamp of the status transition.

    format: date-time

  - `SessionThreadID string`

    Public sthr_ ID of the thread that terminated.

### Beta Managed Agents Session Usage Snapshot

- `type BetaManagedAgentsSessionUsageSnapshot`

  Point-in-time snapshot of a session's cumulative usage.

  - `ActiveSeconds float64 Optional`

    Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

    format: double

  - `CacheCreation BetaManagedAgentsCacheCreationUsage Optional`

    Tokens used to create prompt cache entries, broken down by cache TTL.

    - `Ephemeral1hInputTokens int64 Optional`

      Tokens used to create 1-hour ephemeral cache entries.

      format: int64

    - `Ephemeral5mInputTokens int64 Optional`

      Tokens used to create 5-minute ephemeral cache entries.

      format: int64

  - `CacheReadInputTokens int64 Optional`

    Total tokens read from prompt cache.

    format: int64

  - `InputTokens int64 Optional`

    Total input tokens consumed across all turns.

    format: int64

  - `ListCost BetaMonetaryAmount Optional`

    Cumulative list cost of the session across all turns, priced at public list rates.

    - `Amount string`

      Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

      maxLength: 19, pattern: ^(0|[1-9]\d*)$

    - `Currency BetaCurrency`

      Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

  - `OutputTokens int64 Optional`

    Total output tokens generated across all turns.

    format: int64

  - `ServerToolUse BetaManagedAgentsServerToolUsage Optional`

    Cumulative server-executed tool usage across all turns.

    - `WebFetchRequests int64 Optional`

      Number of server-executed web fetch requests.

      format: int32

    - `WebSearchRequests int64 Optional`

      Number of server-executed web search requests.

      format: int32

### Beta Managed Agents Span Model Request End Event

- `type BetaManagedAgentsSpanModelRequestEndEvent`

  Emitted when a model request completes.

  - `Type SpanModelRequestEnd`

  - `ID string`

    Unique identifier for this event.

  - `IsError bool`

    Whether the model request resulted in an error.

  - `ModelRequestStartID string`

    The id of the corresponding `span.model_request_start` event.

  - `ModelUsage BetaManagedAgentsSpanModelUsage`

    Token usage for this model request.

    - `CacheCreationInputTokens int64`

      Tokens used to create prompt cache in this request.

      format: int32

    - `CacheReadInputTokens int64`

      Tokens read from prompt cache in this request.

      format: int32

    - `InputTokens int64`

      Input tokens consumed by this request.

      format: int32

    - `OutputTokens int64`

      Output tokens generated by this request.

      format: int32

    - `Speed BetaManagedAgentsSpanModelUsageSpeed Optional`

      Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

      - `const BetaManagedAgentsSpanModelUsageSpeedStandard BetaManagedAgentsSpanModelUsageSpeed = "standard"`

      - `const BetaManagedAgentsSpanModelUsageSpeedFast BetaManagedAgentsSpanModelUsageSpeed = "fast"`

  - `ProcessedAt Time`

    Timestamp when the model request completed.

    format: date-time

### Beta Managed Agents Span Model Request Start Event

- `type BetaManagedAgentsSpanModelRequestStartEvent`

  Emitted when a model request is initiated by the agent.

  - `Type SpanModelRequestStart`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when the model request started.

    format: date-time

### Beta Managed Agents Span Model Usage

- `type BetaManagedAgentsSpanModelUsage`

  Token usage for a single model request.

  - `CacheCreationInputTokens int64`

    Tokens used to create prompt cache in this request.

    format: int32

  - `CacheReadInputTokens int64`

    Tokens read from prompt cache in this request.

    format: int32

  - `InputTokens int64`

    Input tokens consumed by this request.

    format: int32

  - `OutputTokens int64`

    Output tokens generated by this request.

    format: int32

  - `Speed BetaManagedAgentsSpanModelUsageSpeed Optional`

    Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

    - `const BetaManagedAgentsSpanModelUsageSpeedStandard BetaManagedAgentsSpanModelUsageSpeed = "standard"`

    - `const BetaManagedAgentsSpanModelUsageSpeedFast BetaManagedAgentsSpanModelUsageSpeed = "fast"`

### Beta Managed Agents Span Outcome Evaluation End Event

- `type BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

  Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

  - `Type SpanOutcomeEvaluationEnd`

  - `ID string`

    Unique identifier for this event.

  - `Explanation string`

    Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

  - `Iteration int64`

    0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

    format: int32

  - `OutcomeEvaluationStartID string`

    The id of the corresponding `span.outcome_evaluation_start` event.

  - `OutcomeID string`

    The `outc_` ID of the outcome being evaluated.

  - `ProcessedAt Time`

    Timestamp when outcome evaluation ended.

    format: date-time

  - `Result string`

    Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

  - `Usage BetaManagedAgentsSpanModelUsage`

    Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

    - `CacheCreationInputTokens int64`

      Tokens used to create prompt cache in this request.

      format: int32

    - `CacheReadInputTokens int64`

      Tokens read from prompt cache in this request.

      format: int32

    - `InputTokens int64`

      Input tokens consumed by this request.

      format: int32

    - `OutputTokens int64`

      Output tokens generated by this request.

      format: int32

    - `Speed BetaManagedAgentsSpanModelUsageSpeed Optional`

      Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

      - `const BetaManagedAgentsSpanModelUsageSpeedStandard BetaManagedAgentsSpanModelUsageSpeed = "standard"`

      - `const BetaManagedAgentsSpanModelUsageSpeedFast BetaManagedAgentsSpanModelUsageSpeed = "fast"`

### Beta Managed Agents Span Outcome Evaluation Ongoing Event

- `type BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

  Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

  - `Type SpanOutcomeEvaluationOngoing`

  - `ID string`

    Unique identifier for this event.

  - `Iteration int64`

    0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

    format: int32

  - `OutcomeID string`

    The `outc_` ID of the outcome being evaluated.

  - `ProcessedAt Time`

    Timestamp when this heartbeat was emitted.

    format: date-time

### Beta Managed Agents Span Outcome Evaluation Start Event

- `type BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

  Emitted when an outcome evaluation cycle begins.

  - `Type SpanOutcomeEvaluationStart`

  - `ID string`

    Unique identifier for this event.

  - `Iteration int64`

    0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

    format: int32

  - `OutcomeID string`

    The `outc_` ID of the outcome being evaluated.

  - `ProcessedAt Time`

    Timestamp when outcome evaluation started.

    format: date-time

### Beta Managed Agents Stream Session Events

- `type BetaManagedAgentsStreamSessionEventsUnion interface{…}`

  Server-sent event in the session stream.

  - `type BetaManagedAgentsUserMessageEvent`

    A user message event in the session conversation.

    - `Type UserMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsUserMessageEventContentUnion`

      Array of content blocks comprising the user message.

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

    - `ProcessedAt Time Optional`

      Timestamp when the agent finished processing this message.

      format: date-time

  - `type BetaManagedAgentsUserInterruptEvent`

    An interrupt event that pauses agent execution and returns control to the user.

    - `Type UserInterrupt`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time Optional`

      Timestamp when the interrupt was processed.

      format: date-time

    - `SessionThreadID string Optional`

      If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

  - `type BetaManagedAgentsUserToolConfirmationEvent`

    A tool confirmation event that approves or denies a pending tool execution.

    - `Type UserToolConfirmation`

    - `ID string`

      Unique identifier for this event.

    - `Result BetaManagedAgentsUserToolConfirmationEventResult`

      The confirmation result: 'allow' or 'deny'.

      - `const BetaManagedAgentsUserToolConfirmationEventResultAllow BetaManagedAgentsUserToolConfirmationEventResult = "allow"`

      - `const BetaManagedAgentsUserToolConfirmationEventResultDeny BetaManagedAgentsUserToolConfirmationEventResult = "deny"`

    - `ToolUseID string`

      The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `DenyMessage string Optional`

      Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

      maxLength: 10000

    - `ProcessedAt Time Optional`

      Timestamp when the confirmation was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsUserCustomToolResultEvent`

    Event sent by the client providing the result of a custom tool execution.

    - `Type UserCustomToolResult`

    - `ID string`

      Unique identifier for this event.

    - `CustomToolUseID string`

      The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    - `Content []BetaManagedAgentsUserCustomToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

        - `Type SearchResult`

        - `Citations BetaManagedAgentsSearchResultCitations`

          Citation settings for this search result.

          - `Enabled bool`

            Whether citations are enabled for this search result.

        - `Content []BetaManagedAgentsSearchResultContent`

          Array of text content blocks from the search result.

          - `Type Text`

          - `Text string`

            The text content.

            minLength: 1

        - `Source string`

          The URL source of the search result.

          minLength: 1

        - `Title string`

          The title of the search result.

          minLength: 1

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsAgentCustomToolUseEvent`

    Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.

    - `Type AgentCustomToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the custom tool being called.

    - `ProcessedAt Time`

      Timestamp when this tool use was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The server's permission decision for this call. allow: the call waits for the client to run the tool and send `user.custom_tool_result`. ask: the call waits for a `user.tool_confirmation` naming this event's id; if the client allows the call, it then runs the tool and sends `user.custom_tool_result` for the same id, and no new `agent.custom_tool_use` event comes for it. deny: the call is not for the client to run; the server closes it with an error result itself, and any result the client sends for this id has no effect. Can be absent, for example on events recorded before custom tools carried a permission policy. An absent value is not a decision, and the server may have refused the call: run such a call only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If `evaluated_permission` is present, do not wait for an idle event.

      - `const BetaManagedAgentsAgentEvaluatedPermissionAllow BetaManagedAgentsAgentEvaluatedPermission = "allow"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionAsk BetaManagedAgentsAgentEvaluatedPermission = "ask"`

      - `const BetaManagedAgentsAgentEvaluatedPermissionDeny BetaManagedAgentsAgentEvaluatedPermission = "deny"`

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent when evaluated_permission is absent, and when the server refused the call before any policy applied (for example, the tool was removed from the session); such a refusal has evaluated_permission deny.

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAllow`

        The resolved permission_policy was always_allow; accompanies evaluated_permission "allow".

        - `Type AlwaysAllow`

      - `type BetaManagedAgentsAgentToolEvaluationAlwaysAsk`

        The resolved permission_policy was always_ask; accompanies evaluated_permission "ask".

        - `Type AlwaysAsk`

      - `type BetaManagedAgentsAgentToolEvaluationAuto`

        The resolved permission_policy was auto: the server judged this invocation individually.

        - `Type Auto`

        - `EvaluatedPermission BetaManagedAgentsAgentAutoEvaluatedPermissionUnion`

          The server's judgement for this invocation.

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAllow`

            The server judged the invocation safe to execute without client approval.

            - `Type Allow`

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionAsk`

            The server reached no judgement; the invocation is held for client approval.

            - `Type Ask`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms, for client branching and audit rather than end-user display. Open registry; currently "indeterminate" (no judgement was reached). Clients must tolerate values outside this set.

              maxLength: 64

          - `type BetaManagedAgentsAgentAutoEvaluatedPermissionDeny`

            The server judged the invocation high-risk, or reached no judgement and did not hold it for client approval (for example, because the organization is out of credits or has reached a spend limit): it is not executed, and an error tool result is appended in its place.

            - `Type Deny`

            - `ReasonCode string`

              The judgement's grounds in registry-bound terms. Open registry; currently "high_risk" (judged high-risk; the call does not run) and "indeterminate" (no judgement was reached; the call does not run). Clients must tolerate values outside this set.

              maxLength: 64

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its custom tool use on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMessageEvent`

    An agent response event in the session conversation.

    - `Type AgentMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentMessageEventContentUnion`

      Array of text blocks comprising the agent response.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when this response was generated.

      format: date-time

  - `type BetaManagedAgentsAgentThinkingEvent`

    Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.

    - `Type AgentThinking`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this thinking was produced.

      format: date-time

  - `type BetaManagedAgentsAgentMCPToolUseEvent`

    Event emitted when the agent invokes a tool provided by an MCP server.

    - `Type AgentMCPToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `MCPServerName string`

      Name of the MCP server providing the tool.

    - `Name string`

      Name of the MCP tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentMCPToolResultEvent`

    Event representing the result of an MCP tool execution.

    - `Type AgentMCPToolResult`

    - `ID string`

      Unique identifier for this event.

    - `MCPToolUseID string`

      The id of the `agent.mcp_tool_use` event this result corresponds to.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Content []BetaManagedAgentsAgentMCPToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentToolUseEvent`

    Event emitted when the agent invokes a built-in agent tool.

    - `Type AgentToolUse`

    - `ID string`

      Unique identifier for this event.

    - `Input map[string]any`

      Input parameters for the tool call.

    - `Name string`

      Name of the agent tool being used.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `EvaluatedPermission BetaManagedAgentsAgentEvaluatedPermission Optional`

      The evaluated permission policy for this tool invocation.

    - `Evaluation BetaManagedAgentsAgentToolEvaluationUnion Optional`

      Which resolved permission_policy produced evaluated_permission: always_allow, always_ask, or auto (with the server's per-invocation judgement). Absent only when the server refused the call before any policy applied (for example, the named tool is not enabled in the session); such a refusal has evaluated_permission deny. An event recorded before this field existed reads as the arm its evaluated_permission implies (always_allow for allow, always_ask for ask).

    - `SessionThreadID string Optional`

      When set, this event was cross-posted from a subagent's thread to surface its permission request on the primary thread's stream. Empty on the thread's own events. Informational only: the server routes the matching `user.tool_confirmation` or `user.tool_result` by `tool_use_id`, so clients do not send it back.

  - `type BetaManagedAgentsAgentToolResultEvent`

    Event representing the result of an agent tool execution.

    - `Type AgentToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to.

    - `Content []BetaManagedAgentsAgentToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

  - `type BetaManagedAgentsAgentThreadMessageReceivedEvent`

    Delivery event written to the target thread's input stream when an agent-to-agent message arrives.

    - `Type AgentThreadMessageReceived`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageReceivedEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `FromSessionThreadID string`

      Public `sthr_` ID of the thread that sent the message.

    - `ProcessedAt Time`

      Timestamp when the message was received.

      format: date-time

    - `FromAgentName string Optional`

      Name of the callable agent this message came from. Absent when received from the primary agent.

  - `type BetaManagedAgentsAgentThreadMessageSentEvent`

    Observability event emitted to the sender's output stream when an agent-to-agent message is sent.

    - `Type AgentThreadMessageSent`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsAgentThreadMessageSentEventContentUnion`

      Message content blocks.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsRedactedBlock`

        Placeholder for content withheld by Anthropic model policy.

    - `ProcessedAt Time`

      Timestamp when the message was sent.

      format: date-time

    - `ToSessionThreadID string`

      Public `sthr_` ID of the thread the message was sent to.

    - `ToAgentName string Optional`

      Name of the callable agent this message was sent to. Absent when sent to the primary agent.

  - `type BetaManagedAgentsAgentThreadContextCompactedEvent`

    Indicates that context compaction (summarization) occurred during the session.

    - `Type AgentThreadContextCompacted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when compaction was processed.

      format: date-time

  - `type BetaManagedAgentsSessionErrorEvent`

    An error event indicating a problem occurred during session execution.

    - `Type SessionError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsSessionErrorEventErrorUnion`

      - `type BetaManagedAgentsUnknownErrorObject`

        An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

        - `Type UnknownError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsUnknownErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

            - `Type Retrying`

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

            - `Type Exhausted`

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

            - `Type Terminal`

      - `type BetaManagedAgentsModelOverloadedErrorObject`

        The model is currently overloaded. Emitted after automatic retries are exhausted.

        - `Type ModelOverloadedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelOverloadedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRateLimitedErrorObject`

        The model request was rate-limited.

        - `Type ModelRateLimitedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRateLimitedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsModelRequestFailedErrorObject`

        A model request failed for a reason other than overload or rate-limiting.

        - `Type ModelRequestFailedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsModelRequestFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPConnectionFailedErrorObject`

        Failed to connect to an MCP server.

        - `Type MCPConnectionFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed to connect.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPConnectionFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMCPAuthenticationFailedErrorObject`

        Authentication to an MCP server failed.

        - `Type MCPAuthenticationFailedError`

        - `MCPServerName string`

          Name of the MCP server that failed authentication.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMCPAuthenticationFailedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsBillingErrorObject`

        The caller's organization or workspace cannot make model requests — out of credits or spend limit reached. Retrying with the same credentials will not succeed; the caller must resolve the billing state.

        - `Type BillingError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsBillingErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCredentialHostUnreachableErrorObject`

        An `environment_variable` credential's `auth.networking.allowed_hosts` includes a host the environment's network policy does not permit.

        - `Type CredentialHostUnreachableError`

        - `CredentialID string`

          ID of the affected credential.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCredentialHostUnreachableErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

        - `VaultID string`

          ID of the vault containing the affected credential.

      - `type BetaManagedAgentsToolUseLimitReachedErrorObject`

        The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type ToolUseLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsToolUseLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsCompactionLimitReachedErrorObject`

        The turn stopped because the context was compacted the maximum number of times in a row without the model producing a message or a tool call, not because a request failed. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

        - `Type CompactionLimitReachedError`

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsCompactionLimitReachedErrorObjectRetryStatusUnion`

          What the client should do next.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryAuthenticationErrorObject`

        The repository host rejected the credentials, or required credentials and received none.

        - `Type RepositoryAuthenticationError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryAuthenticationErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryForbiddenErrorObject`

        The repository host refused access to the repository.

        - `Type RepositoryForbiddenError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryForbiddenErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryNotFoundErrorObject`

        The repository host reported the repository as not found.

        - `Type RepositoryNotFoundError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCheckoutErrorObject`

        The requested branch or commit does not exist in the repository.

        - `Type RepositoryCheckoutError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCheckoutErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsRepositoryCloneErrorObject`

        The repository could not be cloned.

        - `Type RepositoryCloneError`

        - `Message string`

          Human-readable error description.

        - `RepositoryURL string`

          URL of the repository that could not be cloned. Null when it could not be identified.

        - `RetryStatus BetaManagedAgentsRepositoryCloneErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the repository.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaDownloadFailedErrorObject`

        The agent went on without an image or document, because its URL could not be downloaded.

        - `Type MediaDownloadFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaDownloadFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaProcessingFailedErrorObject`

        The agent went on without an image or document, because its content could not be read.

        - `Type MediaProcessingFailedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaProcessingFailedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsImageDimensionsTooLargeErrorObject`

        The agent went on without an image, because its width or height is over the limit. The limit is lower on a model request with many images.

        - `Type ImageDimensionsTooLargeError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsImageDimensionsTooLargeErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsFileNotFoundErrorObject`

        The agent went on without an image or document, because its File no longer exists or the session cannot access it.

        - `Type FileNotFoundError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsFileNotFoundErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

      - `type BetaManagedAgentsMediaRejectedErrorObject`

        The agent went on without an image or document, because a model request was rejected for a cause that has no type of its own. The image or document may be fine.

        - `Type MediaRejectedError`

        - `ContentIndex int64`

          The block's zero-based position in that event's `content`. Null when the position is not known.

          format: int32

        - `EventID string`

          The `id` of the event whose `content` holds the block. Null when the event is not known.

        - `Message string`

          Human-readable error description.

        - `RetryStatus BetaManagedAgentsMediaRejectedErrorObjectRetryStatusUnion`

          What the client should do next. Always `retrying`: the session keeps running without the content block.

          - `type BetaManagedAgentsRetryStatusRetrying`

            The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

          - `type BetaManagedAgentsRetryStatusExhausted`

            This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

          - `type BetaManagedAgentsRetryStatusTerminal`

            The session encountered a terminal error and will transition to `terminated` state.

    - `ProcessedAt Time`

      Timestamp when the error occurred.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRescheduledEvent`

    Indicates the session is recovering from an error state and is rescheduled for execution.

    - `Type SessionStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusRunningEvent`

    Indicates the session is actively running and the agent is working.

    - `Type SessionStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionStatusIdleEvent`

    Indicates the agent has paused and is awaiting user input.

    - `Type SessionStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the session stopped. `null` when there is nothing more to report.

      - `Type Refusal`

      - `Category BetaManagedAgentsSessionRefusalStopDetailsCategory`

        The policy category that triggered the refusal, or `null` when there is no named category. New values can be added over time.

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCyber BetaManagedAgentsSessionRefusalStopDetailsCategory = "cyber"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryBio BetaManagedAgentsSessionRefusalStopDetailsCategory = "bio"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryFrontierLLM BetaManagedAgentsSessionRefusalStopDetailsCategory = "frontier_llm"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryReasoningExtraction BetaManagedAgentsSessionRefusalStopDetailsCategory = "reasoning_extraction"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryGeneralHarms BetaManagedAgentsSessionRefusalStopDetailsCategory = "general_harms"`

        - `const BetaManagedAgentsSessionRefusalStopDetailsCategoryCryptanalysis BetaManagedAgentsSessionRefusalStopDetailsCategory = "cryptanalysis"`

      - `Explanation string`

        Human-readable explanation of the refusal, or `null` when none is available. The wording can change, so do not parse it.

    - `StopReason BetaManagedAgentsSessionStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

        - `Type EndTurn`

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

        - `Type RequiresAction`

        - `EventIDs []string`

          The ids of events the agent is blocked on. Resolving fewer than all re-emits `session.status_idle` with the remainder. If the session has `async_tools` enabled, it can go to `running` first, and the next idle event can list other ids. Several idle events can list the same id, so execute each call only once.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

        - `Type RetriesExhausted`

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

        - `Type BudgetReached`

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

        - `Type Refusal`

  - `type BetaManagedAgentsSessionStatusTerminatedEvent`

    Indicates the session has terminated, either due to an error or completion.

    - `Type SessionStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp of status change.

      format: date-time

  - `type BetaManagedAgentsSessionThreadCreatedEvent`

    Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.

    - `Type SessionThreadCreated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the callable agent the thread runs.

    - `ProcessedAt Time`

      Timestamp when the thread was created.

      format: date-time

    - `SessionThreadID string`

      Public `sthr_` ID of the newly created thread.

    - `WorkflowRunID string`

      Identifier of the workflow run that created the thread, or `null` for any other thread.

  - `type BetaManagedAgentsSpanOutcomeEvaluationStartEvent`

    Emitted when an outcome evaluation cycle begins.

    - `Type SpanOutcomeEvaluationStart`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation after the first revision; etc.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation started.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationEndEvent`

    Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.

    - `Type SpanOutcomeEvaluationEnd`

    - `ID string`

      Unique identifier for this event.

    - `Explanation string`

      Human-readable explanation of the verdict. For `needs_revision`, describes which criteria failed and why.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeEvaluationStartID string`

      The id of the corresponding `span.outcome_evaluation_start` event.

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when outcome evaluation ended.

      format: date-time

    - `Result string`

      Evaluation verdict. 'satisfied': criteria met, session goes idle. 'needs_revision': criteria not met, another revision cycle follows. 'max_iterations_reached': evaluation budget exhausted with criteria still unmet — one final acknowledgment turn follows before the session goes idle, but no further evaluation runs. 'failed': grader determined the rubric does not apply to the deliverables. 'interrupted': user sent an interrupt while evaluation was in progress.

    - `Usage BetaManagedAgentsSpanModelUsage`

      Aggregate token usage for this evaluation cycle. Sums across all grader model requests within the cycle.

      - `CacheCreationInputTokens int64`

        Tokens used to create prompt cache in this request.

        format: int32

      - `CacheReadInputTokens int64`

        Tokens read from prompt cache in this request.

        format: int32

      - `InputTokens int64`

        Input tokens consumed by this request.

        format: int32

      - `OutputTokens int64`

        Output tokens generated by this request.

        format: int32

      - `Speed BetaManagedAgentsSpanModelUsageSpeed Optional`

        Inference speed tier this request actually ran at. Mirrors `usage.speed` on /v1/messages. Only present when the fast-mode beta is active.

        - `const BetaManagedAgentsSpanModelUsageSpeedStandard BetaManagedAgentsSpanModelUsageSpeed = "standard"`

        - `const BetaManagedAgentsSpanModelUsageSpeedFast BetaManagedAgentsSpanModelUsageSpeed = "fast"`

  - `type BetaManagedAgentsSpanModelRequestStartEvent`

    Emitted when a model request is initiated by the agent.

    - `Type SpanModelRequestStart`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the model request started.

      format: date-time

  - `type BetaManagedAgentsSpanModelRequestEndEvent`

    Emitted when a model request completes.

    - `Type SpanModelRequestEnd`

    - `ID string`

      Unique identifier for this event.

    - `IsError bool`

      Whether the model request resulted in an error.

    - `ModelRequestStartID string`

      The id of the corresponding `span.model_request_start` event.

    - `ModelUsage BetaManagedAgentsSpanModelUsage`

      Token usage for this model request.

    - `ProcessedAt Time`

      Timestamp when the model request completed.

      format: date-time

  - `type BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent`

    Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.

    - `Type SpanOutcomeEvaluationOngoing`

    - `ID string`

      Unique identifier for this event.

    - `Iteration int64`

      0-indexed revision cycle, matching the corresponding `span.outcome_evaluation_start`.

      format: int32

    - `OutcomeID string`

      The `outc_` ID of the outcome being evaluated.

    - `ProcessedAt Time`

      Timestamp when this heartbeat was emitted.

      format: date-time

  - `type BetaManagedAgentsUserDefineOutcomeEvent`

    Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

    - `Type UserDefineOutcome`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      What the agent should produce. Copied from the input event.

    - `MaxIterations int64`

      Evaluate-then-revise cycles before giving up. Default 3, max 20.

      format: int32

    - `OutcomeID string`

      Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

    - `ProcessedAt Time`

      Timestamp when the outcome was accepted.

      format: date-time

    - `Rubric BetaManagedAgentsUserDefineOutcomeEventRubricUnion`

      How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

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

  - `type BetaManagedAgentsSessionDeletedEvent`

    Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.

    - `Type SessionDeleted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the session was deleted.

      format: date-time

  - `type BetaManagedAgentsSessionThreadStatusRunningEvent`

    A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that started running.

  - `type BetaManagedAgentsSessionThreadStatusIdleEvent`

    A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that went idle.

    - `StopDetails BetaManagedAgentsSessionRefusalStopDetails`

      Structured information about why the thread stopped. `null` when there is nothing more to report.

    - `StopReason BetaManagedAgentsSessionThreadStatusIdleEventStopReasonUnion`

      - `type BetaManagedAgentsSessionEndTurn`

        The agent completed its turn naturally and is ready for the next user message.

      - `type BetaManagedAgentsSessionRequiresAction`

        The agent is idle waiting on one or more blocking user-input events (tool confirmation, custom tool result, etc.). Resolving all of them transitions the session back to running. If the session has `async_tools` enabled, it can also go back to running after some of them are resolved, after an accepted `user.message`, or with no input from the client.

      - `type BetaManagedAgentsSessionRetriesExhausted`

        The turn ended because repeated errors exhausted the retry budget or an error escalated to `retry_status: 'exhausted'`.

      - `type BetaManagedAgentsSessionBudgetReached`

        The agent stopped because the session's tracked list cost reached its budget, or because its usage includes a model with no list price (which the budget cannot measure). Raise the budget to continue — or, if raising is rejected because a model has no list price, remove the budget.

      - `type BetaManagedAgentsSessionRefusal`

        The turn ended because the model's response was refused, for example by a safety classifier.

  - `type BetaManagedAgentsSessionThreadStatusTerminatedEvent`

    A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusTerminated`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that terminated.

  - `type BetaManagedAgentsUserToolResultEvent`

    Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

    - `Type UserToolResult`

    - `ID string`

      Unique identifier for this event.

    - `ToolUseID string`

      The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    - `Content []BetaManagedAgentsUserToolResultEventContentUnion Optional`

      The result content returned by the tool.

      - `type BetaManagedAgentsTextBlock`

        Regular text content.

      - `type BetaManagedAgentsImageBlock`

        Image content specified directly as base64 data or as a reference via a URL.

      - `type BetaManagedAgentsDocumentBlock`

        Document content, either specified directly as base64 data, as text, or as a reference via a URL.

      - `type BetaManagedAgentsSearchResultBlock`

        A block containing a web search result.

    - `IsError bool Optional`

      Whether the tool execution resulted in an error.

    - `ProcessedAt Time Optional`

      Timestamp when this result was processed.

      format: date-time

    - `SessionThreadID string Optional`

      Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

  - `type BetaManagedAgentsSessionThreadStatusRescheduledEvent`

    A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.

    - `Type SessionThreadStatusRescheduled`

    - `ID string`

      Unique identifier for this event.

    - `AgentName string`

      Name of the agent the thread runs.

    - `ProcessedAt Time`

      Timestamp of the status transition.

      format: date-time

    - `SessionThreadID string`

      Public sthr_ ID of the thread that is retrying.

  - `type BetaManagedAgentsSessionUpdatedEvent`

    Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.

    - `Type SessionUpdated`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the update was applied.

      format: date-time

    - `Agent BetaManagedAgentsSessionAgent Optional`

      The session's effective agent configuration after the update. Present only when the update changed `agent` (tools or mcp_servers); when present it is the full materialised snapshot, not a diff.

      - `Type Agent`

      - `ID string`

      - `Description string`

      - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

        Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

        - `type BetaManagedAgentsAWSRoleExecutionIdentity`

          An AWS IAM role principal as returned in API responses.

          - `Type AWSRole`

          - `RoleARN string`

            The IAM role's ARN.

        - `type BetaManagedAgentsServiceAccountExecutionIdentity`

          The Anthropic-managed service account as returned in API responses.

          - `Type ServiceAccount`

      - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

        - `Type URL`

        - `Name string`

        - `URL string`

      - `Model BetaManagedAgentsModelConfig`

        Model identifier and configuration.

        - `ID BetaManagedAgentsModel`

          The model that will power your agent.

          See [models](https://docs.anthropic.com/en/docs/models-overview) for additional details and options.

          - `const BetaManagedAgentsModelClaudeOpus5_6 BetaManagedAgentsModel = "claude-opus-5-6"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeSonnet5_6 BetaManagedAgentsModel = "claude-sonnet-5-6"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5_2 BetaManagedAgentsModel = "claude-fable-5-2"`

            Built for the most ambitious work in coding, enterprise workflows, and the sciences

          - `const BetaManagedAgentsModelClaudeHaiku5_5 BetaManagedAgentsModel = "claude-haiku-5-5"`

            Fastest model for high-volume, real-time tasks

          - `const BetaManagedAgentsModelClaudeSonnet5_5 BetaManagedAgentsModel = "claude-sonnet-5-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeOpus5_5 BetaManagedAgentsModel = "claude-opus-5-5"`

            Powerful intelligence for coding, knowledge work, and long-running agents

          - `const BetaManagedAgentsModelClaudeFable5_1 BetaManagedAgentsModel = "claude-fable-5-1"`

            Frontier intelligence for ambitious tasks across coding, scientific discovery, and enterprise workflows

          - `const BetaManagedAgentsModelClaudeSonnet5 BetaManagedAgentsModel = "claude-sonnet-5"`

            Efficient model for coding and agents

          - `const BetaManagedAgentsModelClaudeFable5 BetaManagedAgentsModel = "claude-fable-5"`

            Next generation of intelligence for the hardest knowledge work and coding problems

          - `const BetaManagedAgentsModelClaudeOpus5 BetaManagedAgentsModel = "claude-opus-5"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_8 BetaManagedAgentsModel = "claude-opus-4-8"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_7 BetaManagedAgentsModel = "claude-opus-4-7"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_6 BetaManagedAgentsModel = "claude-opus-4-6"`

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeSonnet4_6 BetaManagedAgentsModel = "claude-sonnet-4-6"`

            Best combination of speed and intelligence

          - `const BetaManagedAgentsModelClaudeHaiku4_5 BetaManagedAgentsModel = "claude-haiku-4-5"`

          - `const BetaManagedAgentsModelClaudeHaiku4_5_20251001 BetaManagedAgentsModel = "claude-haiku-4-5-20251001"`

          - `const BetaManagedAgentsModelClaudeOpus4_5 BetaManagedAgentsModel = "claude-opus-4-5"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

          - `const BetaManagedAgentsModelClaudeOpus4_5_20251101 BetaManagedAgentsModel = "claude-opus-4-5-20251101"`

            **Deprecated**: Will reach end-of-life on January 22, 2027. Please migrate to claude-opus-5-5. Visit https://docs.anthropic.com/en/docs/resources/model-deprecations for more information.

            Powerful intelligence for long-running agents and coding

        - `Effort BetaManagedAgentsModelConfigEffortUnion Optional`

          How hard Claude works on each inference call. One of `low`, `medium`, `high`, `xhigh`, `max`. Always present; resolved to the per-model default at save time when not supplied.

          - `type BetaManagedAgentsEffortLow`

            Low effort. Favors latency over reasoning depth.

            - `Type Low`

          - `type BetaManagedAgentsEffortMedium`

            Medium effort. Balances latency and reasoning depth.

            - `Type Medium`

          - `type BetaManagedAgentsEffortHigh`

            High effort. Favors reasoning depth.

            - `Type High`

          - `type BetaManagedAgentsEffortXhigh`

            Extra-high effort. Not all models accept this level.

            - `Type Xhigh`

          - `type BetaManagedAgentsEffortMax`

            Maximum effort. Favors reasoning depth over latency.

            - `Type Max`

        - `InferenceGeo string Optional`

          Geographic region for model inference. When unset, requests fall through to the workspace's default_inference_geo.

        - `Speed BetaManagedAgentsModelConfigSpeed Optional`

          Inference speed mode. `fast` provides significantly faster output token generation at premium pricing. Defaults to `standard`. Not all models support `fast`; invalid combinations are rejected at create time.

          - `const BetaManagedAgentsModelConfigSpeedStandard BetaManagedAgentsModelConfigSpeed = "standard"`

          - `const BetaManagedAgentsModelConfigSpeedFast BetaManagedAgentsModelConfigSpeed = "fast"`

      - `Multiagent BetaManagedAgentsSessionMultiagentUnion`

        Resolved multiagent orchestration configuration. Null when the agent is single-threaded.

        - `type BetaManagedAgentsSessionMultiagentCoordinator`

          Resolved coordinator topology with full agent definitions for each roster member.

          - `Type Coordinator`

          - `Agents []BetaManagedAgentsSessionMultiagentCoordinatorAgentUnion`

            Full `agent` definitions the coordinator may spawn as session threads.

            - `type BetaManagedAgentsSessionThreadAgent`

              Resolved `agent` definition for a single `session_thread`. Snapshot of the agent at thread creation time. The multiagent roster is not repeated here; read it from `Session.agent`.

              - `Type Agent`

              - `ID string`

              - `Description string`

              - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

              - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Type URL`

                - `Name string`

                - `URL string`

              - `Model BetaManagedAgentsModelConfig`

                Model identifier and configuration.

              - `Name string`

              - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `type BetaManagedAgentsAnthropicSkill`

                  A resolved Anthropic-managed skill.

                  - `Type Anthropic`

                  - `SkillID string`

                  - `Version string`

                - `type BetaManagedAgentsCustomSkill`

                  A resolved user-created custom skill.

                  - `Type Custom`

                  - `SkillID string`

                  - `Version string`

              - `System string`

              - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `type BetaManagedAgentsAgentToolset20260401`

                  - `Type AgentToolset20260401`

                  - `Configs []BetaManagedAgentsAgentToolConfigUnion`

                    - `type BetaManagedAgentsBashToolConfig`

                      Configuration for the bash tool.

                      - `Type Bash`

                      - `Enabled bool`

                      - `Name Bash`

                      - `PermissionPolicy BetaManagedAgentsBashToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                          - `Type AlwaysAllow`

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                          - `Type AlwaysAsk`

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                          - `Type Auto`

                    - `type BetaManagedAgentsEditToolConfig`

                      Configuration for the edit tool.

                      - `Type Edit`

                      - `Enabled bool`

                      - `Name Edit`

                      - `PermissionPolicy BetaManagedAgentsEditToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsReadToolConfig`

                      Configuration for the read tool.

                      - `Type Read`

                      - `Enabled bool`

                      - `Name Read`

                      - `PermissionPolicy BetaManagedAgentsReadToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWriteToolConfig`

                      Configuration for the write tool.

                      - `Type Write`

                      - `Enabled bool`

                      - `Name Write`

                      - `PermissionPolicy BetaManagedAgentsWriteToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGlobToolConfig`

                      Configuration for the glob tool.

                      - `Type Glob`

                      - `Enabled bool`

                      - `Name Glob`

                      - `PermissionPolicy BetaManagedAgentsGlobToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsGrepToolConfig`

                      Configuration for the grep tool.

                      - `Type Grep`

                      - `Enabled bool`

                      - `Name Grep`

                      - `PermissionPolicy BetaManagedAgentsGrepToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                    - `type BetaManagedAgentsWebFetchToolConfig`

                      Configuration for the web_fetch tool.

                      - `Type WebFetch`

                      - `Enabled bool`

                      - `Name WebFetch`

                      - `PermissionPolicy BetaManagedAgentsWebFetchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `URLSources BetaManagedAgentsWebFetchURLSources`

                        Which sources contribute URLs the tool may fetch, always in the object form. Null when not set, which allows every source.

                        - `ClientToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which custom tools' results contribute URLs that may be fetched. Null when not set, which allows every custom tool's results.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                            - `Type All`

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                            - `Type None`

                          - `type BetaManagedAgentsWebFetchURLSourceOnly`

                            Only the named tools' results contribute URLs that may be fetched.

                            - `Type Only`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "none" to allow no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                          - `type BetaManagedAgentsWebFetchURLSourceExcept`

                            Every tool's results contribute URLs that may be fetched, except the named tools' results.

                            - `Type Except`

                            - `Tools []BetaManagedAgentsWebFetchURLSourceToolReference`

                              The tools whose results do not contribute. Between 1 and 128 entries, each with a different name. An empty list is rejected; use "all" to leave out no tool's results.

                              - `Type ToolReference`

                                Must be "tool_reference".

                              - `Name string`

                                Name of the tool. Compared exactly, so upper and lower case letters are different.

                                minLength: 1, maxLength: 128

                        - `ServerToolResults BetaManagedAgentsWebFetchURLSourceToolFilterUnion`

                          Which of the web_search and web_fetch tools' results contribute URLs that may be fetched. Null when not set, which allows both.

                        - `UserInput BetaManagedAgentsWebFetchURLSourceUserInputUnion`

                          Whether URLs in the text of user messages may be fetched. Null when not set, which allows them.

                          - `type BetaManagedAgentsWebFetchURLSourceAll`

                            Every URL from this source may be fetched. This is the default.

                          - `type BetaManagedAgentsWebFetchURLSourceNone`

                            This source contributes no URLs that may be fetched.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `MaxContentTokens int64 Optional`

                        format: int32

                    - `type BetaManagedAgentsWebSearchToolConfig`

                      Configuration for the web_search tool.

                      - `Type WebSearch`

                      - `Enabled bool`

                      - `Name WebSearch`

                      - `PermissionPolicy BetaManagedAgentsWebSearchToolConfigPermissionPolicyUnion`

                        Permission policy for tool execution.

                        - `type BetaManagedAgentsAlwaysAllowPolicy`

                          Tool calls are automatically approved without user confirmation.

                        - `type BetaManagedAgentsAlwaysAskPolicy`

                          Tool calls require user confirmation before execution.

                        - `type BetaManagedAgentsAutoPolicy`

                          The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                      - `AllowedDomains []string Optional`

                      - `BlockedDomains []string Optional`

                      - `UserLocation BetaManagedAgentsUserLocation Optional`

                        Approximate user location for search result localization.

                        - `Type Approximate`

                          Location precision. Only "approximate" is supported.

                        - `City string Optional`

                          City name.

                          minLength: 1, maxLength: 255

                        - `Country string Optional`

                          Two-letter ISO 3166-1 country code, uppercase.

                          pattern: ^[A-Z]{2}$

                        - `Region string Optional`

                          Region or state name.

                          minLength: 1, maxLength: 255

                        - `Timezone string Optional`

                          IANA timezone identifier, e.g. "America/Los_Angeles".

                          minLength: 1, maxLength: 255

                  - `DefaultConfig BetaManagedAgentsAgentToolsetDefaultConfig`

                    Resolved default configuration for agent tools.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsAgentToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                - `type BetaManagedAgentsMCPToolset`

                  - `Type MCPToolset`

                  - `Configs []BetaManagedAgentsMCPToolConfig`

                    - `Enabled bool`

                    - `Name string`

                    - `PermissionPolicy BetaManagedAgentsMCPToolConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `DefaultConfig BetaManagedAgentsMCPToolsetDefaultConfig`

                    Resolved default configuration for all tools from an MCP server.

                    - `Enabled bool`

                    - `PermissionPolicy BetaManagedAgentsMCPToolsetDefaultConfigPermissionPolicyUnion`

                      Permission policy for tool execution.

                      - `type BetaManagedAgentsAlwaysAllowPolicy`

                        Tool calls are automatically approved without user confirmation.

                      - `type BetaManagedAgentsAlwaysAskPolicy`

                        Tool calls require user confirmation before execution.

                      - `type BetaManagedAgentsAutoPolicy`

                        The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

                  - `MCPServerName string`

                - `type BetaManagedAgentsCustomTool`

                  A custom tool as returned in API responses.

                  - `Type Custom`

                  - `Description string`

                  - `InputSchema BetaManagedAgentsCustomToolInputSchema`

                    JSON Schema for custom tool input parameters.

                    - `Type Object`

                    - `Properties map[string]any Optional`

                    - `Required []string Optional`

                  - `Name string`

                  - `PermissionPolicy BetaManagedAgentsCustomToolPermissionPolicyUnion Optional`

                    Permission policy for this tool. Can be absent when none was set, which means always_allow.

                    - `type BetaManagedAgentsAlwaysAllowPolicy`

                      Tool calls are automatically approved without user confirmation.

                    - `type BetaManagedAgentsAlwaysAskPolicy`

                      Tool calls require user confirmation before execution.

                    - `type BetaManagedAgentsAutoPolicy`

                      The server decides each tool call individually: it judges, from the tool, its input, and the session content so far, whether the call is safe to execute or high-risk, and evaluates it to allow when judged safe and to deny when judged high-risk. A call the server cannot reach a judgement on evaluates to ask, or for some causes to deny, for example when the organization is out of credits or has reached a spend limit.

              - `Version int64`

                format: int32

            - `type BetaManagedAgentsAdvisor`

              Platform advisor roster entry: a model the session's primary thread may consult mid-turn.

              - `Type Advisor`

              - `Model string`

                The advisor model id.

        - `type BetaManagedAgentsSessionMultiagent20261001`

          Resolved multiagent configuration with three members, as copied to the `session` at creation.

          - `Type Multiagent20261001`

          - `Advisor BetaManagedAgentsMultiagentAdvisorUnion`

            Whether the session's primary thread can consult an advisor model.

            - `type BetaManagedAgentsMultiagentAdvisorEnabled`

              The session's primary thread can consult `model` mid-turn.

              - `Type Enabled`

              - `Model string`

                The advisor model id.

            - `type BetaManagedAgentsMultiagentAdvisorDisabled`

              The agent has no advisor.

              - `Type Disabled`

          - `Subagents BetaManagedAgentsSessionMultiagentSubagentsUnion`

            Whether the agent can spawn session threads.

            - `type BetaManagedAgentsSessionMultiagentSubagentsEnabled`

              The agent can spawn session threads.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether the agent can define inline agents, which are not saved, when it spawns session threads.

                - `type BetaManagedAgentsMultiagentInlineAgentsEnabled`

                  The agent can define inline agents.

                  - `Type Enabled`

                - `type BetaManagedAgentsMultiagentInlineAgentsDisabled`

                  The agent cannot define inline agents.

                  - `Type Disabled`

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that this agent can spawn as session threads.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentSubagentsDisabled`

              The agent cannot spawn session threads.

              - `Type Disabled`

          - `Workflows BetaManagedAgentsSessionMultiagentWorkflowsUnion`

            Whether the agent can start workflow runs.

            - `type BetaManagedAgentsSessionMultiagentWorkflowsEnabled`

              The agent can start workflow runs.

              - `Type Enabled`

              - `InlineAgents BetaManagedAgentsMultiagentInlineAgentsUnion`

                Whether a run's plan can define inline agents, which are not saved.

              - `PredefinedAgents []BetaManagedAgentsSessionThreadAgent`

                Full `agent` definitions of the predefined agents, which are saved agents that a run's plan can use.

                - `Type Agent`

                - `ID string`

                - `Description string`

                - `ExecutionIdentity BetaManagedAgentsExecutionIdentityUnion`

                  Execution principal snapshotted from the agent at session creation. Always present; `{"type": "service_account"}` when runs carry no customer-named principal.

                - `MCPServers []BetaManagedAgentsMCPServerURLDefinition`

                - `Model BetaManagedAgentsModelConfig`

                  Model identifier and configuration.

                - `Name string`

                - `Skills []BetaManagedAgentsSessionThreadAgentSkillUnion`

                - `System string`

                - `Tools []BetaManagedAgentsSessionThreadAgentToolUnion`

                - `Version int64`

                  format: int32

            - `type BetaManagedAgentsMultiagentWorkflowsDisabled`

              The agent cannot start workflow runs.

              - `Type Disabled`

      - `Name string`

      - `Skills []BetaManagedAgentsSessionAgentSkillUnion`

        - `type BetaManagedAgentsAnthropicSkill`

          A resolved Anthropic-managed skill.

        - `type BetaManagedAgentsCustomSkill`

          A resolved user-created custom skill.

      - `System string`

      - `Tools []BetaManagedAgentsSessionAgentToolUnion`

        - `type BetaManagedAgentsAgentToolset20260401`

        - `type BetaManagedAgentsMCPToolset`

        - `type BetaManagedAgentsCustomTool`

          A custom tool as returned in API responses.

      - `Version int64`

        format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's budget after the update: the new budget when set or replaced, or null when the update removed it. Present only when the update changed the budget.

      - `Type Limit`

      - `MaxListCost BetaMonetaryAmount`

        Maximum list cost the session may accrue. List price is used regardless of any negotiated discount, so the cap fires at or before the actual charge.

        - `Amount string`

          Amount in minor units of the currency, as an integer decimal string with no leading zeros: "2500" is $25.00 and "50" is fifty cents. A string rather than a number so no float rounding is ever applied.

          maxLength: 19, pattern: ^(0|[1-9]\d*)$

        - `Currency BetaCurrency`

          Uppercase ISO-4217 currency code. `USD` is the only currency currently supported; the accepted set is closed and grows only when a new currency is priced.

    - `Metadata map[string]string Optional`

      The session's full metadata bag after the update. Present when the update set non-empty metadata; absent when metadata was unchanged or cleared to empty.

    - `Title string Optional`

      The session's new title. Present only when the update changed it.

  - `type BetaManagedAgentsStartEvent`

    Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `Type EventStart`

    - `Event BetaManagedAgentsStartEventPreviewUnion`

      The previewed event's type and id. The event type determines which delta types the preview's event_delta events carry: agent.message events stream content_delta fragments; agent.thinking previews are start-only — no deltas follow, and the buffered agent.thinking with the same id concludes them.

      - `type BetaManagedAgentsAgentMessagePreview`

        - `Type AgentMessage`

        - `ID string`

          The id the buffered agent.message will carry if it is emitted. Matches the event_id on this preview's event_delta events.

      - `type BetaManagedAgentsAgentThinkingPreview`

        - `Type AgentThinking`

        - `ID string`

          The id the buffered agent.thinking will carry if it is emitted. Start-only — no event_delta events follow.

  - `type BetaManagedAgentsDeltaEvent`

    An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.

    - `Type EventDelta`

    - `Delta BetaManagedAgentsDeltaContent`

      One fragment of the previewed event. The delta type is named for the previewed event's field it streams into: agent.message events stream content_delta fragments, each a partial element of the content array.

      - `Type ContentDelta`

      - `Content BetaManagedAgentsTextBlock`

        A partial element of the content array at index, typed like the element itself — the same shape the buffered agent.message carries in content.

      - `Index int64 Optional`

        Which entry in the previewed event's content array this fragment lands in. Insert content as that entry when the index is new; append to the existing entry otherwise.

    - `EventID string`

      The id of the event being previewed. Matches event.id on the corresponding event_start and the buffered event that reconciles the preview.

  - `type BetaManagedAgentsSystemMessageEvent`

    A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.

    - `Type SystemMessage`

    - `ID string`

      Unique identifier for this event.

    - `Content []BetaManagedAgentsSystemContentBlock`

      System content blocks. Text-only.

      - `Type Text`

      - `Text string`

        The text content.

        minLength: 1

    - `ProcessedAt Time Optional`

      Timestamp when this system message was processed.

      format: date-time

  - `type BetaManagedAgentsSessionUsageEvent`

    Periodic snapshot of the session's cumulative usage and tracked list cost.

    - `Type SessionUsage`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when the snapshot was taken.

      format: date-time

    - `Usage BetaManagedAgentsSessionUsageSnapshot`

      The session's cumulative usage at the snapshot time.

      - `ActiveSeconds float64 Optional`

        Cumulative time in seconds during which the session had at least one thread in running status. Overlapping activity from concurrent threads is counted once. This is the duration the session's runtime cost is priced on.

        format: double

      - `CacheCreation BetaManagedAgentsCacheCreationUsage Optional`

        Tokens used to create prompt cache entries, broken down by cache TTL.

        - `Ephemeral1hInputTokens int64 Optional`

          Tokens used to create 1-hour ephemeral cache entries.

          format: int64

        - `Ephemeral5mInputTokens int64 Optional`

          Tokens used to create 5-minute ephemeral cache entries.

          format: int64

      - `CacheReadInputTokens int64 Optional`

        Total tokens read from prompt cache.

        format: int64

      - `InputTokens int64 Optional`

        Total input tokens consumed across all turns.

        format: int64

      - `ListCost BetaMonetaryAmount Optional`

        Cumulative list cost of the session across all turns, priced at public list rates.

      - `OutputTokens int64 Optional`

        Total output tokens generated across all turns.

        format: int64

      - `ServerToolUse BetaManagedAgentsServerToolUsage Optional`

        Cumulative server-executed tool usage across all turns.

        - `WebFetchRequests int64 Optional`

          Number of server-executed web fetch requests.

          format: int32

        - `WebSearchRequests int64 Optional`

          Number of server-executed web search requests.

          format: int32

    - `Budget BetaManagedAgentsBudgetLimit Optional`

      The session's configured budget at the snapshot time, or null when the session has no budget.

  - `type BetaManagedAgentsWorkflowRunCreatedEvent`

    A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

    - `Type WorkflowRunCreated`

    - `ID string`

      Unique identifier for this event.

    - `Description string`

      Description that the agent gave the run, passed on as written, or `null` if it gave none.

    - `Name string`

      Name that the agent gave the run, passed on as written, or a name that the server assigned.

    - `Phases []BetaManagedAgentsWorkflowRunPhase`

      The phases that the run's plan declares, in the plan's order. Can be empty.

      - `ID string`

        Unique identifier for the phase.

      - `Description string`

        Description that the agent gave the phase, passed on as written, or `null` if it gave none.

      - `Name string`

        Name that the agent gave the phase, passed on as written.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusEndedEvent`

    A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

    - `Type WorkflowRunStatusEnded`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `Result BetaManagedAgentsWorkflowRunResultUnion`

      How the run ended.

      - `type BetaManagedAgentsWorkflowRunResultCompleted`

        The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

        - `Type Completed`

      - `type BetaManagedAgentsWorkflowRunResultErrorObject`

        The run failed or reached its time limit.

        - `Type Error`

        - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

          Why the run did not finish.

          - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

            The run reached its time limit.

            - `Type TimeoutError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

            The plan, a program that the agent wrote, failed, or the server refused it.

            - `Type ProgramError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

            A failure that has no type of its own.

            - `Type UnknownError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

            The run exceeded the limit on the number of threads that a run can create.

            - `Type ThreadLimitError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

          - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

            No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

            - `Type MaxWorkflowRunsError`

            - `Message string`

              Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsWorkflowRunResultStopped`

        The agent stopped the run.

        - `Type Stopped`

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunPhaseStartedEvent`

    A workflow run's plan entered a phase.

    - `Type WorkflowRunPhaseStarted`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunPhaseEndedEvent`

    A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

    - `Type WorkflowRunPhaseEnded`

    - `ID string`

      Unique identifier for this event.

    - `PhaseStartedID string`

      Identifier of the `workflow_run.phase_started` event that opened the phase.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

    - `WorkflowRunPhaseID string`

      Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

  - `type BetaManagedAgentsWorkflowRunStatusRunningEvent`

    A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

    - `Type WorkflowRunStatusRunning`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunStatusIdleEvent`

    A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

    - `Type WorkflowRunStatusIdle`

    - `ID string`

      Unique identifier for this event.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `type BetaManagedAgentsWorkflowRunErrorEvent`

    A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

    - `Type WorkflowRunError`

    - `ID string`

      Unique identifier for this event.

    - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

      Why the run did not finish, or was not created.

    - `ProcessedAt Time`

      Timestamp when this event was processed.

      format: date-time

    - `WorkflowRunID string`

      Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Beta Managed Agents System Message Event Params

- `type BetaManagedAgentsSystemMessageEventParams`

  Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.

  - `Type SystemMessage`

  - `Content []BetaManagedAgentsSystemContentBlockParam`

    System content blocks to append. Text-only.

    - `Type Text`

    - `Text string`

      The text content.

      minLength: 1

### Beta Managed Agents Text Block

- `type BetaManagedAgentsTextBlock`

  Regular text content.

  - `Type Text`

  - `Text string`

    The text content.

    minLength: 1

### Beta Managed Agents Text Rubric

- `type BetaManagedAgentsTextRubric`

  Rubric content provided inline as text.

  - `Type Text`

  - `Content string`

    Rubric content. Plain text or markdown — the grader treats it as freeform text.

### Beta Managed Agents Text Rubric Params

- `type BetaManagedAgentsTextRubricParams`

  Rubric content provided inline as text.

  - `Type Text`

  - `Content string`

    Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

    maxLength: 262144

### Beta Managed Agents Thread Limit Workflow Run Error Object

- `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

  The run exceeded the limit on the number of threads that a run can create.

  - `Type ThreadLimitError`

  - `Message string`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Timeout Workflow Run Error Object

- `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

  The run reached its time limit.

  - `Type TimeoutError`

  - `Message string`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Tool Use Limit Reached Error Object

- `type BetaManagedAgentsToolUseLimitReachedErrorObject`

  The turn stopped at one of two limits on tool use, not because a request failed. One limit is on tool-use rounds (one model response that calls tools, plus running those tools, is one round). The other is on model responses in a row that each request a single tool call and are cut off by the model's output or context limit before the call is complete. None of those calls runs. `message` states the limit that applied. The thread goes idle with `stop_reason: retries_exhausted` (a child thread then terminates); the next `user.message` starts a new turn. If the session has `async_tools` enabled, the thread can stay `running` first. It can also go idle with `requires_action`, without terminating, if a tool call still waits on the client.

  - `Type ToolUseLimitReachedError`

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsToolUseLimitReachedErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Unknown Error Object

- `type BetaManagedAgentsUnknownErrorObject`

  An unknown or unexpected error occurred during session execution. A fallback variant; clients that don't recognize a new error code can match on `retry_status` and `message` alone.

  - `Type UnknownError`

  - `Message string`

    Human-readable error description.

  - `RetryStatus BetaManagedAgentsUnknownErrorObjectRetryStatusUnion`

    What the client should do next.

    - `type BetaManagedAgentsRetryStatusRetrying`

      The server is retrying automatically. Client should wait; the same error type may fire again as retrying, then once as exhausted when the retry budget runs out.

      - `Type Retrying`

    - `type BetaManagedAgentsRetryStatusExhausted`

      This turn is dead and the session returns to idle. Client may send a new prompt. User messages that the agent has not yet read stay queued for a later turn. If the session has `async_tools` enabled, it can stay `running` with no time limit. The client can send a new prompt before it goes idle, which can end open tool calls. It can also go idle with `requires_action` if a tool call still waits on the client.

      - `Type Exhausted`

    - `type BetaManagedAgentsRetryStatusTerminal`

      The session encountered a terminal error and will transition to `terminated` state.

      - `Type Terminal`

### Beta Managed Agents Unknown Workflow Run Error Object

- `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

  A failure that has no type of its own.

  - `Type UnknownError`

  - `Message string`

    Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents URL Document Source

- `type BetaManagedAgentsURLDocumentSource`

  Document referenced by URL.

  - `Type URL`

  - `URL string`

    URL of the document to fetch.

    minLength: 1

### Beta Managed Agents URL Image Source

- `type BetaManagedAgentsURLImageSource`

  Image referenced by URL.

  - `Type URL`

  - `URL string`

    URL of the image to fetch.

    minLength: 1

### Beta Managed Agents User Custom Tool Result Event

- `type BetaManagedAgentsUserCustomToolResultEvent`

  Event sent by the client providing the result of a custom tool execution.

  - `Type UserCustomToolResult`

  - `ID string`

    Unique identifier for this event.

  - `CustomToolUseID string`

    The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

  - `Content []BetaManagedAgentsUserCustomToolResultEventContentUnion Optional`

    The result content returned by the tool.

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

    - `type BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `Type SearchResult`

      - `Citations BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `Enabled bool`

          Whether citations are enabled for this search result.

      - `Content []BetaManagedAgentsSearchResultContent`

        Array of text content blocks from the search result.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

      - `Source string`

        The URL source of the search result.

        minLength: 1

      - `Title string`

        The title of the search result.

        minLength: 1

  - `IsError bool Optional`

    Whether the tool execution resulted in an error.

  - `ProcessedAt Time Optional`

    Timestamp when this result was processed.

    format: date-time

  - `SessionThreadID string Optional`

    Set by the server to the subagent thread this result was routed to. Omitted when it was routed to the primary thread.

### Beta Managed Agents User Custom Tool Result Event Params

- `type BetaManagedAgentsUserCustomToolResultEventParams`

  Parameters for providing the result of a custom tool execution.

  - `Type UserCustomToolResult`

  - `CustomToolUseID string`

    The id of the `agent.custom_tool_use` event this result corresponds to. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    minLength: 1, maxLength: 128

  - `Content []BetaManagedAgentsUserCustomToolResultEventParamsContentUnion Optional`

    The result content returned by the tool.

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

    - `type BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `Type SearchResult`

      - `Citations BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `Enabled bool`

          Whether citations are enabled for this search result.

      - `Content []BetaManagedAgentsSearchResultContent`

        Array of text content blocks from the search result.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

      - `Source string`

        The URL source of the search result.

        minLength: 1

      - `Title string`

        The title of the search result.

        minLength: 1

  - `IsError bool Optional`

    Whether the tool execution resulted in an error.

### Beta Managed Agents User Define Outcome Event

- `type BetaManagedAgentsUserDefineOutcomeEvent`

  Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.

  - `Type UserDefineOutcome`

  - `ID string`

    Unique identifier for this event.

  - `Description string`

    What the agent should produce. Copied from the input event.

  - `MaxIterations int64`

    Evaluate-then-revise cycles before giving up. Default 3, max 20.

    format: int32

  - `OutcomeID string`

    Server-generated `outc_` ID for this outcome. Referenced by `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.

  - `ProcessedAt Time`

    Timestamp when the outcome was accepted.

    format: date-time

  - `Rubric BetaManagedAgentsUserDefineOutcomeEventRubricUnion`

    How to grade the outcome. File rubrics are currently resolved to their text content; clients should handle both variants.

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

### Beta Managed Agents User Define Outcome Event Params

- `type BetaManagedAgentsUserDefineOutcomeEventParams`

  Parameters for defining an outcome the agent should work toward. The agent begins work on receipt.

  - `Type UserDefineOutcome`

  - `Description string`

    What the agent should produce. This is the task specification.

  - `Rubric BetaManagedAgentsUserDefineOutcomeEventParamsRubricUnion`

    How to grade the outcome. Text or file reference.

    - `type BetaManagedAgentsFileRubricParams`

      Rubric referenced by a file uploaded via the Files API.

      - `Type File`

      - `FileID string`

        ID of the rubric file.

    - `type BetaManagedAgentsTextRubricParams`

      Rubric content provided inline as text.

      - `Type Text`

      - `Content string`

        Rubric content. Plain text or markdown — the grader treats it as freeform text. Maximum 262144 characters.

        maxLength: 262144

  - `MaxIterations int64 Optional`

    Eval→revision cycles before giving up. Default 3, max 20.

    format: int32

### Beta Managed Agents User Interrupt Event

- `type BetaManagedAgentsUserInterruptEvent`

  An interrupt event that pauses agent execution and returns control to the user.

  - `Type UserInterrupt`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time Optional`

    Timestamp when the interrupt was processed.

    format: date-time

  - `SessionThreadID string Optional`

    If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

### Beta Managed Agents User Interrupt Event Params

- `type BetaManagedAgentsUserInterruptEventParams`

  Parameters for sending an interrupt to pause the agent.

  - `Type UserInterrupt`

  - `SessionThreadID string Optional`

    If absent, interrupts every non-archived thread in a multiagent session (or the primary alone in a single-agent session). If present, interrupts only the named thread.

### Beta Managed Agents User Message Event

- `type BetaManagedAgentsUserMessageEvent`

  A user message event in the session conversation.

  - `Type UserMessage`

  - `ID string`

    Unique identifier for this event.

  - `Content []BetaManagedAgentsUserMessageEventContentUnion`

    Array of content blocks comprising the user message.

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

  - `ProcessedAt Time Optional`

    Timestamp when the agent finished processing this message.

    format: date-time

### Beta Managed Agents User Message Event Params

- `type BetaManagedAgentsUserMessageEventParams`

  Parameters for sending a user message to the session.

  - `Type UserMessage`

  - `Content []BetaManagedAgentsUserMessageEventParamsContentUnion`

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

### Beta Managed Agents User Tool Confirmation Event

- `type BetaManagedAgentsUserToolConfirmationEvent`

  A tool confirmation event that approves or denies a pending tool execution.

  - `Type UserToolConfirmation`

  - `ID string`

    Unique identifier for this event.

  - `Result BetaManagedAgentsUserToolConfirmationEventResult`

    The confirmation result: 'allow' or 'deny'.

    - `const BetaManagedAgentsUserToolConfirmationEventResultAllow BetaManagedAgentsUserToolConfirmationEventResult = "allow"`

    - `const BetaManagedAgentsUserToolConfirmationEventResultDeny BetaManagedAgentsUserToolConfirmationEventResult = "deny"`

  - `ToolUseID string`

    The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

  - `DenyMessage string Optional`

    Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

    maxLength: 10000

  - `ProcessedAt Time Optional`

    Timestamp when the confirmation was processed.

    format: date-time

  - `SessionThreadID string Optional`

    Set by the server to the subagent thread this confirmation was routed to. Omitted when it was routed to the primary thread.

### Beta Managed Agents User Tool Confirmation Event Params

- `type BetaManagedAgentsUserToolConfirmationEventParams`

  Parameters for confirming or denying a tool execution request.

  - `Type UserToolConfirmation`

  - `Result BetaManagedAgentsUserToolConfirmationEventParamsResult`

    The confirmation result: 'allow' or 'deny'.

    - `const BetaManagedAgentsUserToolConfirmationEventParamsResultAllow BetaManagedAgentsUserToolConfirmationEventParamsResult = "allow"`

    - `const BetaManagedAgentsUserToolConfirmationEventParamsResultDeny BetaManagedAgentsUserToolConfirmationEventParamsResult = "deny"`

  - `ToolUseID string`

    The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use` event this confirmation answers. That event has `evaluated_permission` `ask`. Answer as soon as it arrives. A `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field can also list the id, but that event can come much later, or never.

    minLength: 1, maxLength: 128

  - `DenyMessage string Optional`

    Optional message providing context for a 'deny' decision. Only allowed when result is 'deny'.

    maxLength: 10000

### Beta Managed Agents User Tool Result Event Params

- `type BetaManagedAgentsUserToolResultEventParams`

  Parameters for providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.

  - `Type UserToolResult`

  - `ToolUseID string`

    The id of the `agent.tool_use` event this result corresponds to, which can be found in the last `session.status_idle` [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list?sdk_languages=go#beta_managed_agents_session_requires_action.event_ids) `stop_reason.event_ids` field. If the session has `async_tools` enabled, the session may never enter the idle state, so watch for `agent.tool_use` events and not session status. Run a call only if its `evaluated_permission` is `allow`, or after a `user.tool_confirmation` allows it.

    minLength: 1, maxLength: 128

  - `Content []BetaManagedAgentsUserToolResultEventParamsContentUnion Optional`

    The result content returned by the tool.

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

    - `type BetaManagedAgentsSearchResultBlock`

      A block containing a web search result.

      - `Type SearchResult`

      - `Citations BetaManagedAgentsSearchResultCitations`

        Citation settings for this search result.

        - `Enabled bool`

          Whether citations are enabled for this search result.

      - `Content []BetaManagedAgentsSearchResultContent`

        Array of text content blocks from the search result.

        - `Type Text`

        - `Text string`

          The text content.

          minLength: 1

      - `Source string`

        The URL source of the search result.

        minLength: 1

      - `Title string`

        The title of the search result.

        minLength: 1

  - `IsError bool Optional`

    Whether the tool execution resulted in an error.

### Beta Managed Agents Workflow Run Created Event

- `type BetaManagedAgentsWorkflowRunCreatedEvent`

  A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.

  - `Type WorkflowRunCreated`

  - `ID string`

    Unique identifier for this event.

  - `Description string`

    Description that the agent gave the run, passed on as written, or `null` if it gave none.

  - `Name string`

    Name that the agent gave the run, passed on as written, or a name that the server assigned.

  - `Phases []BetaManagedAgentsWorkflowRunPhase`

    The phases that the run's plan declares, in the plan's order. Can be empty.

    - `ID string`

      Unique identifier for the phase.

    - `Description string`

      Description that the agent gave the phase, passed on as written, or `null` if it gave none.

    - `Name string`

      Name that the agent gave the phase, passed on as written.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `WorkflowRunID string`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

### Beta Managed Agents Workflow Run Error Event

- `type BetaManagedAgentsWorkflowRunErrorEvent`

  A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.

  - `Type WorkflowRunError`

  - `ID string`

    Unique identifier for this event.

  - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

    Why the run did not finish, or was not created.

    - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

      The run reached its time limit.

      - `Type TimeoutError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

      The plan, a program that the agent wrote, failed, or the server refused it.

      - `Type ProgramError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

      A failure that has no type of its own.

      - `Type UnknownError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

      The run exceeded the limit on the number of threads that a run can create.

      - `Type ThreadLimitError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

      No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

      - `Type MaxWorkflowRunsError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `WorkflowRunID string`

    Identifier of the run that met the error, or `null` when the error kept a run from being created.

### Beta Managed Agents Workflow Run Error Object

- `type BetaManagedAgentsWorkflowRunErrorObjectUnion interface{…}`

  Why a workflow run did not finish, or was not created. More types may be added. On `workflow_run.status_ended`, for a `type` you do not recognize, rely on the event's `result.type`.

  - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

    The run reached its time limit.

    - `Type TimeoutError`

    - `Message string`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

    The plan, a program that the agent wrote, failed, or the server refused it.

    - `Type ProgramError`

    - `Message string`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

    A failure that has no type of its own.

    - `Type UnknownError`

    - `Message string`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

    The run exceeded the limit on the number of threads that a run can create.

    - `Type ThreadLimitError`

    - `Message string`

      Short explanation written by the server. It never contains content from the run or its agents.

  - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

    No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

    - `Type MaxWorkflowRunsError`

    - `Message string`

      Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Workflow Run Phase

- `type BetaManagedAgentsWorkflowRunPhase`

  A phase that a workflow run's plan declares.

  - `ID string`

    Unique identifier for the phase.

  - `Description string`

    Description that the agent gave the phase, passed on as written, or `null` if it gave none.

  - `Name string`

    Name that the agent gave the phase, passed on as written.

### Beta Managed Agents Workflow Run Phase Ended Event

- `type BetaManagedAgentsWorkflowRunPhaseEndedEvent`

  A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.

  - `Type WorkflowRunPhaseEnded`

  - `ID string`

    Unique identifier for this event.

  - `PhaseStartedID string`

    Identifier of the `workflow_run.phase_started` event that opened the phase.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `WorkflowRunID string`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `WorkflowRunPhaseID string`

    Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

### Beta Managed Agents Workflow Run Phase Started Event

- `type BetaManagedAgentsWorkflowRunPhaseStartedEvent`

  A workflow run's plan entered a phase.

  - `Type WorkflowRunPhaseStarted`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `WorkflowRunID string`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

  - `WorkflowRunPhaseID string`

    Identifier of the phase, as in `phases` on the run's `workflow_run.created` event.

### Beta Managed Agents Workflow Run Result

- `type BetaManagedAgentsWorkflowRunResultUnion interface{…}`

  How a workflow run ended.

  - `type BetaManagedAgentsWorkflowRunResultCompleted`

    The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

    - `Type Completed`

  - `type BetaManagedAgentsWorkflowRunResultErrorObject`

    The run failed or reached its time limit.

    - `Type Error`

    - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

      Why the run did not finish.

      - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

        The run reached its time limit.

        - `Type TimeoutError`

        - `Message string`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

        The plan, a program that the agent wrote, failed, or the server refused it.

        - `Type ProgramError`

        - `Message string`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

        A failure that has no type of its own.

        - `Type UnknownError`

        - `Message string`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

        The run exceeded the limit on the number of threads that a run can create.

        - `Type ThreadLimitError`

        - `Message string`

          Short explanation written by the server. It never contains content from the run or its agents.

      - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

        No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

        - `Type MaxWorkflowRunsError`

        - `Message string`

          Short explanation written by the server. It never contains content from the run or its agents.

  - `type BetaManagedAgentsWorkflowRunResultStopped`

    The agent stopped the run.

    - `Type Stopped`

### Beta Managed Agents Workflow Run Result Completed

- `type BetaManagedAgentsWorkflowRunResultCompleted`

  The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

  - `Type Completed`

### Beta Managed Agents Workflow Run Result Error Object

- `type BetaManagedAgentsWorkflowRunResultErrorObject`

  The run failed or reached its time limit.

  - `Type Error`

  - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

    Why the run did not finish.

    - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

      The run reached its time limit.

      - `Type TimeoutError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

      The plan, a program that the agent wrote, failed, or the server refused it.

      - `Type ProgramError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

      A failure that has no type of its own.

      - `Type UnknownError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

      The run exceeded the limit on the number of threads that a run can create.

      - `Type ThreadLimitError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

      No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

      - `Type MaxWorkflowRunsError`

      - `Message string`

        Short explanation written by the server. It never contains content from the run or its agents.

### Beta Managed Agents Workflow Run Result Stopped

- `type BetaManagedAgentsWorkflowRunResultStopped`

  The agent stopped the run.

  - `Type Stopped`

### Beta Managed Agents Workflow Run Status Ended Event

- `type BetaManagedAgentsWorkflowRunStatusEndedEvent`

  A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.

  - `Type WorkflowRunStatusEnded`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `Result BetaManagedAgentsWorkflowRunResultUnion`

    How the run ended.

    - `type BetaManagedAgentsWorkflowRunResultCompleted`

      The run's plan, a program that the agent wrote, finished. This does not say whether the work succeeded.

      - `Type Completed`

    - `type BetaManagedAgentsWorkflowRunResultErrorObject`

      The run failed or reached its time limit.

      - `Type Error`

      - `Error BetaManagedAgentsWorkflowRunErrorObjectUnion`

        Why the run did not finish.

        - `type BetaManagedAgentsTimeoutWorkflowRunErrorObject`

          The run reached its time limit.

          - `Type TimeoutError`

          - `Message string`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `type BetaManagedAgentsProgramWorkflowRunErrorObject`

          The plan, a program that the agent wrote, failed, or the server refused it.

          - `Type ProgramError`

          - `Message string`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `type BetaManagedAgentsUnknownWorkflowRunErrorObject`

          A failure that has no type of its own.

          - `Type UnknownError`

          - `Message string`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `type BetaManagedAgentsThreadLimitWorkflowRunErrorObject`

          The run exceeded the limit on the number of threads that a run can create.

          - `Type ThreadLimitError`

          - `Message string`

            Short explanation written by the server. It never contains content from the run or its agents.

        - `type BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject`

          No run was created, because the session was at its limit of open workflow runs, which are runs that have not ended. Only `workflow_run.error` carries this type.

          - `Type MaxWorkflowRunsError`

          - `Message string`

            Short explanation written by the server. It never contains content from the run or its agents.

    - `type BetaManagedAgentsWorkflowRunResultStopped`

      The agent stopped the run.

      - `Type Stopped`

  - `WorkflowRunID string`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

### Beta Managed Agents Workflow Run Status Idle Event

- `type BetaManagedAgentsWorkflowRunStatusIdleEvent`

  A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.

  - `Type WorkflowRunStatusIdle`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `WorkflowRunID string`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.

### Beta Managed Agents Workflow Run Status Running Event

- `type BetaManagedAgentsWorkflowRunStatusRunningEvent`

  A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.

  - `Type WorkflowRunStatusRunning`

  - `ID string`

    Unique identifier for this event.

  - `ProcessedAt Time`

    Timestamp when this event was processed.

    format: date-time

  - `WorkflowRunID string`

    Identifier of the run. The same value is on all of the run's `workflow_run.*` events.
